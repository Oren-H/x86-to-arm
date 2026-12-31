# The translation and its proof

`README.md` is the short version.

## How the translation works

- `translate` (`X86Arm/Translate.lean`) turns each x86-64 directive into a block of AArch64 directives. x86-64's registers
  are `x0` to `x15`, `rsp` is `x4` and not `sp`, because the processor checks the alignment of `sp`; `x16`, `x17`, `x19`,
  `x20`, `x21` are scratch.
- **Flags.** The program comes with an annotation: the flags that are still needed (live) before each directive and at each
  label. `analyse` (`X86Arm/Annotate.lean`) finds it and need not be trusted: `translate` checks it, and computes only what
  is live. After a subtraction AArch64's carry is the opposite of x86-64's. That form is kept everywhere, so after an
  addition a live carry is inverted.
- **Calls** push the return address to the stack at `x4`, as x86-64 does, and `ret` takes it from there.
- **Jumps and calls through a register or memory** go to the address that is there, as `ret` does. No flag is kept, so a
  label with a live flag cannot be the target: its address cannot be taken, neither by `lea` nor in a table.
- **Rotations** (`Rotate.lean`). AArch64 rotates 32 and 64 bits, and only to the right, so a rotation to the left by `n`
  becomes one to the right by the width less `n`. For 8 and 16 bits a scratch register is filled with copies of the operand
  first. The code touches no flag, so `zf` and `sf` go through a rotation, as in x86-64. `cf` and `of` must not be live
  after `rol` and `ror`.
- **Signed division** (`SignedDiv.lean`). 32 bits: AArch64's 64-bit `sdiv`. 64 bits: the absolute values of the 128-bit
  dividend and of the divisor, the unsigned division bit by bit, then the signs.
- **Products of twice the width** (`WideMul.lean`). 64 bits: one instruction for each half. 32 and 8 bits: one product of
  the extended operands holds both halves.
  Of `mul`, `cf` and `of` say that the upper half is not 0; if they are live, `mulFlags` subtracts from 0 a number that is
  the smallest one with a sign, or 0. Only the first has a borrow and an overflow.
- **`ah` to `dh`** (`Fetch.lean`) are read by a shift and written by a `bfm` into bits 8 to 15.
- **Division of 8 and 16 bits** (`SmallDiv.lean`) is a 32-bit one. x86-64 faults if the quotient does not fit, so nothing
  has to be shown for that case.
- **Carries of 8 and 16 bits** (`NarrowCarry.lean`). The operands go to the top of a 32-bit register, where carry, sign and
  overflow are those of the narrow operation. `adc` is an `sbb` of the complement. After a borrow from below, the bits
  under the result are ones, so the zero flag is wrong and must not be live.
- **Shifts of 8 and 16 bits** (`Narrow.lean`) are 32-bit shifts of the operand, extended with its sign for `sar`, else
  with zeros.
- **`rep movs` and `rep stos`** (`Strings.lean`, `Loop.lean`) are one instruction on x86-64 and a loop here: a block with a
  `cbz` over it and a `cbnz` back to its start, both by a distance and not to a label. The number of rounds is fixed at
  the start, and the proof goes by induction on it. x86-64 goes down in memory if the direction flag is set. AArch64 has no
  such flag, so `Rel` says that it is clear, and `std`, which would set it, is refused.
- **One bit** (`BitOps.lean`). `bsf` and `tzcnt` count the zeros at the other end of the reversed number. `bt` moves its bit
  to the top of a register with zeros below it, and a subtraction from 0 then borrows if it is 1.
- **The parity flag of an integer** (`trPar`; `Parity.lean`). It says whether the low 8 bits of a result have an even number of
  ones, and AArch64 has none. Where it is live, the operation is translated as if no flag were, and then `parityCode` folds the
  byte of the result to 4 bits and looks these up in a constant, `0x9669`, which has a bit for each of the 16 numbers. That bit goes
  to the top of a register, and a subtraction from 0 then overflows if it is 1: so V holds the flag, as after a comparison of floating point,
  and instructions that write no flag may follow and overwrite the result. This writes the other flags, which must not be
  live. The result is taken from its register after the operation, for `cmp` and `test` from scratch; one in memory is refused.
- **Floating point** (`trFp`; `FloatCode.lean`, `FloatOps.lean`). `xmm0` to `xmm15` are `v0` to `v15`, and `v16` to `v19` are
  scratch. The numbers that `fadd` and the others compute are the same on both machines; what differs is:
  - *NaNs.* An operation without an answer, such as `0 / 0`, gives a NaN with a sign on x86-64 and one without on AArch64, so
    the code sets the sign where the result is a NaN and no operand is one (`nanSign`). Of two NaNs x86-64 takes the first,
    AArch64 a signalling one before a quiet one. So where the first operand is a NaN, the second is replaced by it before
    the operation.
  - *One number of a vector.* `addsd` keeps the upper half of its destination, `fadd d0` clears it. The result is made in a
    scratch register and put in place by an `ins`. A load clears the rest on both.
  - *`min` and `max`* are a comparison and a choice on x86-64, with the second operand for equal ones and for NaNs. The
    code is that comparison and a `bsl`, not `fmin`.
  - *Comparisons.* `ucomisd` tells by the parity flag that one operand is a NaN. `fcmp`, and a `fccmp` that changes the flags of
    that case only, give Z and C as they are kept for x86-64's `zf` and `cf`, and V for `pf`. So the annotation has a flag
    `pf`, which is only ever live between such a comparison, or `parityCode`, and its uses; instructions between them may write no flag.
    x86-64 clears `sf` and `of`, which this code does not show: they must not be live.
  - *Conversions to integers* with no answer give `0x80000000` or `0x8000000000000000` on x86-64, the nearest integer or 0 on
    AArch64. The code detects that case and puts x86-64's number.
- **Vectors of integers** (`intCode`, `vshiftCode`, `gatherCode`; `Elems.lean`, `ElemSound.lean`, `IntOps.lean`). Most operations
  on elements are one instruction on both machines, `paddw` and `add v.8h`. What differs is:
  - *Shifts.* x86-64 shifts all elements by one count of 64 bits, and a count beyond their size gives zeros, or copies of the
    sign. `ushl` and `sshl` take a signed count of 8 bits from each element, to the left, or to the right if it is negative.
    The code makes the count at most 127, which is beyond every size, copies it to all elements, and negates it for a right shift.
  - *Products.* `pmulhw`, `pmuludq` and `pmaddwd` are the long products of the low and the high halves, of which `uzp1`, `uzp2` or
    `addp` take the parts. `psadbw` is `uabd` and three additions of neighbours.
  - *`pmovmskb`*, a bit for each byte, has no counterpart: the code keeps one bit of each byte, and three times shifts
    and ORs neighbours together, until each half of the register has its eight bits in one byte.
  - *Conversions to integers* give the number `0x80000000` where there is no answer, as above, for each element by itself.
  - The destination may be the source. So the code makes in scratch registers what it needs after it has written the destination.
- **Atomic instructions** (`trAtomic`; `Atomic.lean`, `AtomicSound.lean`, `AtomicOps.lean`). `lock addl` is a `ldaddal`, which brings the old value,
  and then the flags are computed from that as those of an `add` of registers. A subtraction adds the negated number, `and` clears the bits
  of the complement (`ldclral`), `lock cmpxchg` is a `casal` and a comparison. Memory is touched once, by one instruction. `inc` and
  `dec` are refused where the carry is needed after them, as it would have to go through the other flags. A `lock` instruction, and a `xchg`
  with memory, needs an aligned address: x86-64 allows others, ARMv8.1 faults on them. The semantics has the fault on both machines, so
  the theorem says nothing about a program that does this.
- What `translate` does not know, it refuses: its answer is `none`.
- `translateProgram` (`X86Arm/WholeProgram.lean`) is `translate` with a list of entries, the labels where a caller may
  come in. There no flag may be live. `Main.lean` runs it on the files that it has read.

## What is proved

Lean checks these with the axioms `propext`, `Quot.sound` and `Classical.choice`, without `sorry`; the build prints the
axioms of the three `..._exact` and of the last four.

| Theorem | File | Says |
|---|---|---|
| `M.sound` | `MicroSound.lean` | what each emitted instruction does, from Kraken's AArch64 semantics |
| `ins_sound` | `Vec.lean` | the same for the instructions on vector registers, from our semantics in `Machine.lean` |
| `trFp_sim` | `IntOps.lean` | the code for each x86-64 instruction for floating point or on a vector of integers does what the instruction does |
| `Amo.sound`, `trAtomic_sim` | `AtomicSound.lean`, `AtomicOps.lean` | what each emitted atomic instruction does, and that the code for each `lock` instruction computes what the instruction does |
| `op_quiet` | `Quiet.lean` | the operations on integers change no vector register, and those of `keepsStatus` no flag |
| `trOp_sim` | `Op.lean` | the code for each x86-64 operation other than jumps, calls and returns does what the operation does |
| `trInt_sim` | `Parity.lean` | the same with the parity flag, which `trPar` computes where it is live |
| `cwtd_exact`, `cltd_exact`, `cqto_exact` | `SmallDiv.lean`, `SignedDiv.lean` | the instructions that `Main.lean` puts for `cwtd`, `cltd` and `cqto` set `dx`, `edx` or `rdx` to the sign and change nothing else |
| `data_place` | `Indirect.lean` | where the data of the AArch64 program is in memory, that of the x86-64 program is as well, in both placements |
| `translate_sound` | `Program.lean` | the main theorem, about runs of whole programs |
| `translate_returns` | `Program.lean` | the same for a call that returns |
| `translateProgram_returns` | `WholeProgram.lean` | the same for what the command line runs, at every entry |
| `translateProgram_returns_lib` | `Library.lean` | the same for a program that calls a library, if the library fulfils `Lib.Implemented` |

**`translateProgram_returns`, in words.** Let `translateProgram` turn `p` into `q`, and let `q` lie anywhere in memory,
with four bytes for each instruction. Then there are two placements of `p` in memory such that: if the x86-64 program,
called at an entry in either placement, gets back to the return address with `Q` of its registers and memory, on every
path, without a fault, and touching only the memory in `Rd` and `Wr`, then the AArch64 program, called with the same
registers and memory, gets back to the return address with `Q` as well, on every path, without a fault, touching only
`Rd` and `Wr`, and running nothing but its own instructions. Also, in any memory that has the data of `q` in it, the data
of `p` is there too, for both placements.

The definitions to read: `RelV` (`Run.lean`), the same registers and memory on both sides, also `xmm0` to `xmm15`, with `Rel`
(`Fetch.lean`) in it, which also says that x86-64's direction flag is clear, as its calling convention asks of every caller;
`Float.lean` and `Machine.lean`, the two machines: Kraken's, and our instructions for floating point; `stepX` and `stepA`
(`Run.lean`), one step with every access checked; `DataX` and `DataA`
(`Indirect.lean`), the data of a program is in memory; `Four` and `Inside` (`Layout.lean`). The return address has to lie
outside the program, `¬ Inside q ra`. `Inside` means the bytes of its instructions and data, not the room that an
`.align` leaves: the linker puts other code there, between `.text` and `.rodata`, such as the caller.

**`translateProgram_returns_lib`, in words.** The program may also call functions at addresses outside of it. `Lib` says
what the x86-64 library does there: what a function needs, and which registers, memory and *world* it may leave. The
world is anything outside registers and memory, such as what has been printed. **`Lib.Implemented` is the assumption**: from
a state with the same registers and memory, the AArch64 library with its adapters ends as the x86-64 library may end, goes
on at the same address, and leaves the same world. Then the whole program does as well. This is not proved of any library.
What it asks of the real one: a function gives the same results on both machines, up to what C leaves open; it keeps the
registers that x86-64 wants kept; its own memory counts as memory of both programs. For `qsort` and `bsearch`, which
call back into the program, the assumption includes those calls.

**The semantics of floating point and of vectors of integers is our own.** Kraken has the vector registers of x86-64, but no instruction for one number
in them, and nothing of this for AArch64. `Machine.lean` puts such instructions beside Kraken's (`XInstr`, `AIns`); for an
instruction of Kraken's a step is still Kraken's. The values are those of the model of IEEE 754 that comes with Lean
(`Float.Model`), computed on bits and never by the processor that runs Lean; the bits of NaNs, and which numbers are in range
for an integer, are written out in `Float.lean` for each machine. It assumes the state in which Linux starts a program: rounding to nearest,
no trap, denormal numbers kept. It leaves out the exception flags in `MXCSR` and `FPSR`. An instruction that would change
that state (`ldmxcsr`) is refused, but the library could (`fesetround`, not on the list). The operations on vectors of integers
are in `Elems.lean`, each written element by element as the manuals of Intel and ARM give it.

**Atomic instructions, also our own semantics** (`Atomic.lean`), as Kraken has no `lock`, `xadd` or `cmpxchg` and none of ARMv8.1's. A
`lock` before an operation of Kraken's means that operation, at an aligned address. The theorem says what one thread computes, and no more:
it would hold as well for a load and a store with a gap between them. That a handler of a signal sees memory before or after such an
instruction, never in its middle, is **not proved**. It follows from the architecture, if each `lock` instruction becomes one atomic
instruction, and that is to be read in `trAtomic`. [`ATOMICS.md`](ATOMICS.md) has the rest, also why there are no threads.

**Why two placements?** An x86-64 program can compute with addresses, and jump to any address by a `ret`. At a place
where a flag is live, the AArch64 code may only be entered by the jumps that `translate` has seen. So such a place gets
an address in the x86-64 placement that means nothing on AArch64, moved by one byte in one placement and by two in the
other. A computed jump to it goes wrong in one of the two, and then that run shows what is to be proved. This costs
nothing for a program that has been proved right wherever it lies in memory.

**Labels without live flags have the same address on both sides** (`translate_sound` says so). Only such labels can be
used as addresses, so a pointer to data is the same number in both programs.

**Labels in data.** For the same reason the address of such a label (`.quad f`), or a difference of two of them, is the same
number in both programs.
The semantics does not put data into memory: the theorems take the memory as it is, the same for both. They do say that if
the data of `q` is in it (`DataA`), so is the data of `p` (`DataX`), at the same addresses. That is what a proof about `p`
needs to know about its tables. The numbers are those of the placements that the theorem chooses, not those in an x86-64
object file, where the code has other sizes. That these bytes get into memory belongs to the steps below: the assembler
and the linker put them into the file, and in a position-independent program the loader adds the place of the program to
each address.

## From the theorem to a running program

The theorem is about `q`, a list of directives. These steps are outside it:

1. **Reading.** `Main.lean` makes `p` of the files: the code of all files, then `.rodata`, `.data` and `.bss`, with an
   `.align` between each two, for which a placement may take any size. So the linker may move the sections apart, but has
   to keep this order, as it does by default. Instructions go through Kraken's parser, those on vector registers
   through `floatItem` (`FloatText.lean`), and atomic ones through `atomicItem` (`AtomicText.lean`), with Kraken's parser for their addresses. gcc's `.set .LC1,.LC0+4`, for a constant that is a
   part of another one, is read as if each `.LC1(%rip)` were `.LC0+4(%rip)`. Alignments inside the code are left
   out, as they only move it, and so are symbol types and sizes. `cltq`, `cwtl` and `cbtw` are read as `movslq %eax, %rax`,
   `movswl %ax, %eax` and `movsbw %al, %ax`. Kraken does
   not have `cwtd`, `cltd` and `cqto`; they are read as two, three and six instructions that change no flag (`cwtd_exact`,
   `cltd_exact`, `cqto_exact`). Its parser has no `*` before the target of an indirect jump or call: `Main.lean` takes it away, only
   before a register or a memory operand with one, and also a `notrack`. gcc's `8+t(%rip)` is read as `t+8(%rip)`, the
   only order that the parser knows. `leave` is read as `movq %rbp, %rsp` and `popq %rbp`. `rep bsf` is read as `tzcnt`,
   which has the same bytes: a processor without BMI1 does a `bsf` there, which differs for a source of 0 and in the flags,
   so none may be used after it. `ud2`, which gcc writes after a store to the address 0 where it has proved that a null
   pointer is used, is read as a jump to `x86.ud2`, a function of the library that never returns; its adapter is `udf #0`,
   the fault of AArch64, and both end the program with SIGILL. `.hidden`, `.internal` and `.protected` only say how the
   dynamic linker may see a label, and are left out. What `.comm` defines comes after the whole `.bss`, as the GNU linker does it. It
   belongs to its file after a `.local`, else it counts as a label with `.globl`; two of one name are an error, where the
   linker would merge them.

   Where several files have a label of the same name, those without `.globl` get new names, in the definition and in every
   use (`definitions`, `meant`, `bindLabels`). The program then checks that the labels of each changed directive are the
   intended ones, and that the way back leads to the original. That each name means the right label is not proved.
2. **Printing** `q` as text, mostly with Kraken's printer, and with `showV` (`FloatText.lean`) for vector registers and `showAmo` (`AtomicText.lean`) for atomic
   instructions; if there is one of ARMv8.1, `.arch_extension lse` stands at the top.
3. **The assembler, the linker and the loader.** The code has to be smaller than 128 MB, the reach of a branch. For a branch that does
   not reach, the linker would put in code of its own.
4. **The caller**, `runtime/x86_call.s`: written by hand. For a `main`, which gets the name `x86.main`, also
   `runtime/x86_start.c`, with a `main` of its own that makes a stack and calls that one.
5. **The C library.** `call strlen` is read as a call of `x86.strlen`, and `x86arm` prints an adapter with this name in
   front of the code. It takes the address of the ARM `strlen` from the GOT and jumps to `x86_library`
   (`runtime/x86_library.s`), which puts the arguments where ARM has them, calls, and restores the registers. Functions
   with `...` go to the version with a `va_list` (`vprintf`), as the two machines pass those arguments differently, and a
   `va_list` of x86-64 is rewritten as one of ARM. Numbers of floating point are in the same registers on both sides. `sqrt` and
   `fmod` go through `x86_math_d`, which gives a new NaN the sign that it has on x86-64. `runtime/x86_library.c` has `qsort` and `bsearch`, whose comparison is
   translated code, `open`, four of whose flags have other numbers, and `signal` and `sigaction`: the library gets a handler
   of its own, which calls the translated one on a stack of its own, as the program's stack at `x4` may be in use by the
   library at that moment, where x86-64 runs the handler on the stack of the program. The handlers of `atexit`, `on_exit`,
   `at_quick_exit` and `__cxa_atexit` are registered one by one with the library, which keeps their order. They run on
   the program's stack below the call of `exit`, as on x86-64, or on a new one of 8 MB if `exit` is called on another
   stack, such as that of a handler of a signal. The theorem does not speak of them: they run after `main` has returned or
   in a call of `exit`, which does not return. `setjmp` and `longjmp` are not the
   library's at all here, as its own would save the registers of AArch64 code: `runtime/x86_setjmp.s` saves those of
   translated code, its return address and the stack pointer `sp` of the AArch64 code around it, so that a `longjmp` out
   of a comparison of `qsort` or out of a handler leaves the frames of the library as well. In `Lib`, `longjmp` is a function
   that goes on at the address that `setjmp` saved, the same number in both programs, as no flag is live after a call;
   what `setjmp` leaves in the `jmp_buf` differs between the machines, so a `Lib` for them leaves those bytes open and keeps
   what was saved in the world `W`. A signal is outside the theorem, which has no events between the steps. That a function on the list of `CLibrary.lean` means
   the same on both machines is a judgement made by hand. A name that is neither defined nor on the list is an error.
   `movq x@GOTPCREL(%rip), r` is read as `leaq x(%rip), r`, and a call or jump through it as a direct one.

## What is taken for granted

1. **The machines**: that a processor does what Kraken's semantics says, and ours for the vector registers and the atomic instructions, and that the latter are atomic. It covers one thread and memory that nobody else
   writes.
2. **Lean's kernel** and the three axioms.
3. For a program made with `x86arm`: the steps above, and `Lib.Implemented` if it calls the C library.

## What is tested

`tests/run.py` runs about 1250 functions on both machines (AArch64 under qemu) and compares 1.3 million answers, and the
output of eight programs that use the C library, one of them with `setjmp` and `longjmp` out of a comparison of `qsort` and
out of a handler of a signal, with signals, and with faults in a child process, one with handlers of `atexit` and its kin at every way to end, one where a handler changes the atomic variables that the program is changing, and one that calls every function of `libm/`,
musl's `sin`, `exp`, `pow`, `erf`, `tgamma`, the Bessel functions and their kin translated along with it, on 13000 numbers at the edges and at random: the results
have to be the same in every bit on the two machines, and within 4 units of the last place of glibc's, or, for the Bessel functions, close to an integral for J and to the Wronskian for Y. Changed instructions put into the translation by hand were noticed nearly
always; those that were not and that somebody looked at made no difference to a result.

`tests/mutate_runtime.py` asks the same about `runtime/`, of which no theorem speaks: it leaves out each single instruction of the
`.s` files in turn, and makes 106 small changes to `x86_library.c`, and runs the test programs with that. Not noticed were four of the 96
instructions of `x86_library.s` and `x86_call.s`, two frame pointers and twice the last arguments, which no function on the
list and none in the tests has; 15 of the 75 of `x86_setjmp.s`; and 15 of the 106 changes. The script has the reason for each. Most
make no difference at all. Three instructions load registers again that `sigprocmask` may lose but that this glibc
does not, and a handler gets no third argument, where x86-64 has one, so these the tests cannot check.

`tests/float_model.py` compares `Float.lean`, `Elems.lean` and `Machine.lean` with an x86-64 processor and with qemu, one instruction
at a time. With 1200 inputs for each of 343 instructions of x86-64 and 408 of AArch64 there was no difference. The same for 160 atomic instructions of x86-64 and 93 of AArch64, with their memory. Random C functions with floating point, compiled
with five settings of gcc, gave 1.2 million answers, the same before and after translation; that was done once, and is not in `tests/`.
So was a run of `tests/vectors_c.c`, loops over integers and SSE2 intrinsics, compiled in four more ways than the `-O3` of `tests/run.py`.

`tests/programs/signals.c` changes atomic variables while a child process sends signals whose handler changes them too, and counts what is
lost: nothing. `run.py` also runs it with qemu's `-one-insn-per-tb`, as qemu otherwise lets a signal in only between its blocks of
instructions. There a load and a store in place of `ldaddal` lost about 100 of 3000 changes, and `swpal`, `casal` and `ldeoral` replaced in this way
were noticed too.

`tests/run_zlib.py` does the same with zlib 1.3.1, compiled with `-O0`, `-O2`, `-O3` and `-Os`: the results, messages,
files and exit status of zlib's own test programs, and of `tests/run_zlib.c` with many settings, inputs and damaged files,
are the same on both machines. With `--vectors` gcc may use vectors in it; that was run with `-O2` and `-O3`.
`tests/run_lua.py` does the same with the interpreter of Lua 5.4.8, translated along with `libm/`: it passes its own test
suite on both machines, with the same output apart from times and the seeds of random numbers.
Of Doppio's checker, 626 thousand directives, `x86arm` makes the same instructions and data as the earlier program that
the port was built with, whose output ran on the 238 files of the Lean Kernel Arena with the same answers as the original.

Not tested: a real ARM machine, speed.
