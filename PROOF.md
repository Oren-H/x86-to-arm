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
- **Shifts of 8 and 16 bits** (`Narrow.lean`) are 32-bit shifts of the operand, extended with its sign for `sar`, else
  with zeros.
- **`rep movs` and `rep stos`** (`Strings.lean`, `Loop.lean`) are one instruction on x86-64 and a loop here: a block with a
  `cbz` over it and a `cbnz` back to its start, both by a distance and not to a label. The number of rounds is fixed at
  the start, and the proof goes by induction on it. x86-64 goes down in memory if the direction flag is set. AArch64 has no
  such flag, so `Rel` says that it is clear, and `std`, which would set it, is refused.
- **One bit** (`BitOps.lean`). `bsf` and `tzcnt` count the zeros at the other end of the reversed number. `bt` moves its bit
  to the top of a register with zeros below it, and a subtraction from 0 then borrows if it is 1.
- What `translate` does not know, it refuses: its answer is `none`.
- `translateProgram` (`X86Arm/WholeProgram.lean`) is `translate` with a list of entries, the labels where a caller may
  come in. There no flag may be live. `Main.lean` runs it on the files that it has read.

## What is proved

Lean checks these with the axioms `propext`, `Quot.sound` and `Classical.choice`, without `sorry`; the build prints the
axioms of `cltd_exact` and `cqto_exact` and of the last three.

| Theorem | File | Says |
|---|---|---|
| `M.sound` | `MicroSound.lean` | what each emitted instruction does, from Kraken's AArch64 semantics |
| `trOp_sim` | `Op.lean` | the code for each x86-64 operation other than jumps, calls and returns does what the operation does |
| `cltd_exact`, `cqto_exact` | `SignedDiv.lean` | the instructions that `Main.lean` puts for `cltd` and `cqto` set `edx` or `rdx` to the sign and change nothing else |
| `data_place` | `Indirect.lean` | where the data of the AArch64 program is in memory, that of the x86-64 program is as well, in both placements |
| `translate_sound` | `Program.lean` | the main theorem, about runs of whole programs |
| `translate_returns` | `Program.lean` | the same for a call that returns |
| `translateProgram_returns` | `WholeProgram.lean` | the same for what the command line runs, at every entry |

**`translateProgram_returns`, in words.** Let `translateProgram` turn `p` into `q`, and let `q` lie anywhere in memory,
with four bytes for each instruction. Then there are two placements of `p` in memory such that: if the x86-64 program,
called at an entry in either placement, gets back to the return address with `Q` of its registers and memory, on every
path, without a fault, and touching only the memory in `Rd` and `Wr`, then the AArch64 program, called with the same
registers and memory, gets back to the return address with `Q` as well, on every path, without a fault, touching only
`Rd` and `Wr`, and running nothing but its own instructions. Also, in any memory that has the data of `q` in it, the data
of `p` is there too, for both placements.

The definitions to read: `Rel` (`Fetch.lean`), the same registers and memory on both sides, and x86-64's direction flag
clear, which its calling convention asks of every caller; `stepX` and `stepA`
(`Run.lean`), one step with every access checked; `DataX` and `DataA`
(`Indirect.lean`), the data of a program is in memory; `Four` and `Inside` (`Layout.lean`).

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
   to keep this order, as it does by default. Instructions go through Kraken's parser. Alignments inside the code are left
   out, as they only move it, and so are symbol types and sizes. `cltq`, `cwtl` and `cbtw` are read as `movslq %eax, %rax`,
   `movswl %ax, %eax` and `movsbw %al, %ax`. Kraken does
   not have `cltd` and `cqto`; they are read as three and six instructions that change no flag (`cltd_exact`,
   `cqto_exact`). Its parser has no `*` before the target of an indirect jump or call: `Main.lean` takes it away, only
   before a register or a memory operand with one, and also a `notrack`. gcc's `8+t(%rip)` is read as `t+8(%rip)`, the
   only order that the parser knows. `leave` is read as `movq %rbp, %rsp` and `popq %rbp`. `rep bsf` is read as `tzcnt`,
   which has the same bytes: a processor without BMI1 does a `bsf` there, which differs for a source of 0 and in the flags,
   so none may be used after it. What `.comm` defines comes after the whole `.bss`, as the GNU linker does it. It
   belongs to its file after a `.local`, else it counts as a label with `.globl`; two of one name are an error, where the
   linker would merge them.

   Where several files have a label of the same name, those without `.globl` get new names, in the definition and in every
   use (`definitions`, `meant`, `bindLabels`). The program then checks that the labels of each changed directive are the
   intended ones, and that the way back leads to the original. That each name means the right label is not proved.
2. **Printing** `q` as text, mostly with Kraken's printer.
3. **The assembler, the linker and the loader.** The code has to be smaller than 128 MB, the reach of a branch. For a branch that does
   not reach, the linker would put in code of its own.
4. **The caller**, `runtime/x86_call.s`: written by hand.

## What is taken for granted

1. **The machines**: that a processor does what Kraken's semantics says. It covers one thread and memory that nobody else
   writes.
2. **Lean's kernel** and the three axioms.
3. For a program made with `x86arm`: the four steps above.

## What is tested

`tests/run.py` runs about 190 functions on both machines (AArch64 under qemu) and compares 469 thousand answers. Changed
instructions put into the translation by hand were noticed nearly always; those that were not and that somebody looked at
made no difference to a result.
Of Doppio's checker, 626 thousand directives, `x86arm` makes the same instructions and data as the earlier program that
the port was built with, whose output ran on the 238 files of the Lean Kernel Arena with the same answers as the original.

Not tested: a real ARM machine, speed.
