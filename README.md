# x86-to-arm

A translator from x86-64 assembly to AArch64 (64-bit ARM) assembly, written in Lean 4, with a Lean proof that the
translation keeps the meaning of the program.

The point of the proof: whatever has been proved about an x86-64 program carries over to its ARM translation. You do not
have to prove the program again, and you do not have to trust the translator.

```bash
./x86arm FILE.s ... [-o OUT.s]
```

## Status

| Part | Status |
|---|---|
| The translation, `translate` | works, for the instructions listed below; it refuses everything else |
| Its proof, `translate_sound` and `translateProgram_returns` | **proved** for every program that it accepts, checked by Lean, with the usual three axioms and no `sorry` |
| Programs that call the C library, `translateProgram_returns_lib` | **proved under an assumption**: that the ARM library behind its adapters does what the x86-64 library does |
| `float` and `double`, and vectors of integers: the SSE2 instructions that gcc uses for them | **proved** as the rest, but on a semantics of these instructions that is **our own**: Kraken has none. It is compared with an x86-64 processor and with qemu for AArch64 (`tests/float_model.py`), not with ARM hardware |
| `lock` instructions, for programs with one thread | **proved**, on a semantics of our own as above: what they compute. That no handler of a signal sees the middle of one is **not in the theorem**: it rests on the architecture, as each becomes one atomic instruction, which needs ARMv8.1. Threads are refused: [`ATOMICS.md`](ATOMICS.md) says why |
| The adapters to 386 functions of the C library, `runtime/` and `X86Arm/CLibrary.lean` | written by hand and tested, **not proved** |
| `sin`, `exp`, `pow`, `erf`, `tgamma`, the Bessel functions and their kin, `libm/` | musl's C for them, compiled to x86-64 assembly and **translated along with the program**, so that both machines run the same instructions and the theorem covers them like the rest of the program. That they are accurate is musl's word and a test against glibc, **not proved** |
| The command line, `x86arm` | works on GNU assembly with AT&T operands, also on what gcc writes with the options below. Reading and printing assembly text is tested, **not proved** |
| Real ARM hardware | not tried; tested under `qemu-aarch64` |

The largest program it has translated is the checker of [Doppio](https://github.com/leanprover/doppio), 449 files with
626 thousand directives, in about a minute. The compression library zlib 1.3.1, compiled by gcc with `-O0`, `-O2`, `-O3` or
`-Os`, runs under qemu with the same results as on x86-64, in its own test programs and in ours (`tests/run_zlib.py`), also
where gcc may use vectors. The interpreter of Lua 5.4.8, translated along with `libm/`, passes its own test suite under
qemu with the same output as on x86-64 (`tests/run_lua.py`).

## What is proved

`translateProgram_returns` in [`X86Arm/WholeProgram.lean`](X86Arm/WholeProgram.lean), about the function that the command
line runs. Call a function of the x86-64 program and the same one of the AArch64 program, with the same registers and
memory, and with the direction flag of x86-64 clear, as its calling convention wants it. If the x86-64 call, on every path, returns without a fault, and its result has some property, then the AArch64
call returns as well, its result has the same property, and it touches no other memory.

The exact statement has one twist, two placements of the x86-64 program in memory; [`PROOF.md`](PROOF.md) explains it.

**What you still have to trust:**

- the semantics of both instruction sets in [Kraken](https://github.com/AeneasVerif/kraken), and Lean's kernel;
- for the instructions on vector registers: `X86Arm/Float.lean`, `X86Arm/Elems.lean` and `X86Arm/Machine.lean`, our semantics
  of them on both machines. They take the processor as it is when a program starts: rounding to nearest, denormal numbers kept. The flags
  that record an inexact result or a division by zero (`fetestexcept`) are not in it;
- for `lock` instructions: `X86Arm/Atomic.lean`, our semantics of them on both machines, and that the ones of ARMv8.1 are atomic;
- `Main.lean`, `X86Arm/FloatText.lean` and `X86Arm/AtomicText.lean`, which read and print assembly text, and the assembler and linker after it;
- `runtime/x86_call.s`, if you call the translated functions through it;
- for a program that calls the C library: that library, on both machines, `X86Arm/CLibrary.lean` and the rest of
  `runtime/`. The theorem for such programs, `translateProgram_returns_lib` in
  [`X86Arm/Library.lean`](X86Arm/Library.lean), takes as an assumption that each function does the same on both machines.

The proof covers one thread, and memory that nobody else writes. So do not call translated functions from AArch64 code that
shares their memory with another thread or process: plain loads and stores do not keep x86-64's order (`ATOMICS.md`).
Nor does it speak of handlers of signals. One can come in the middle of what was one instruction: if a handler and the program both change
`n` with `addl $1, n(%rip)`, without `lock`, a change can be lost that x86-64 keeps. Use atomic variables there.

## Getting started

You need [elan](https://github.com/leanprover/elan), which installs the right Lean by itself. For the example and the
tests, also `gcc`, `gcc-aarch64-linux-gnu`, `libc6-dev-arm64-cross` and `qemu-user`. The first run builds the translator,
in a minute or two.

```bash
cat > gcd.c <<'END'
unsigned long gcd(unsigned long a, unsigned long b) { while (b) { unsigned long t = a % b; a = b; b = t; } return a; }
END
cat > main.c <<'END'
#include <stdint.h>
#include <stdio.h>
uint64_t x86_call(void *f, void *stack_top, const uint64_t args[6]);
extern void gcd(void);
static _Alignas(16) char stack[65536];
int main(void) { printf("%lu\n", x86_call(gcd, stack + sizeof stack, (uint64_t[6]){84, 36})); }
END

gcc -S -O2 -fpie -mgeneral-regs-only -fcf-protection=none -fno-asynchronous-unwind-tables -fno-stack-protector \
    gcd.c -o gcd.s
./x86arm gcd.s -o gcd-arm.s
aarch64-linux-gnu-gcc -static main.c gcd-arm.s runtime/x86_call.s -o gcd
qemu-aarch64 ./gcd        # 12
```

**A whole program.** If a file has a `main`, link the translation with everything in `runtime/`:

```bash
cat > sort.c <<'END'
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
static int compare(const void *a, const void *b) { return strcmp(*(char *const *)a, *(char *const *)b); }
int main(int argc, char **argv) {
  qsort(argv + 1, argc - 1, sizeof *argv, compare);
  for (int i = 1; i < argc; i++) printf("%d %s\n", i, argv[i]);
}
END

gcc -S -O2 -fpie -mgeneral-regs-only -fcf-protection=none -fno-asynchronous-unwind-tables -fno-stack-protector \
    sort.c -o sort.s
./x86arm sort.s -o sort-arm.s
aarch64-linux-gnu-gcc -static sort-arm.s runtime/*.[cs] -o sort
qemu-aarch64 ./sort pear apple fig        # 1 apple, 2 fig, 3 pear
```

Also `-static-pie` and `-no-pie` work. Without any of them the linker refuses a program that uses a variable of the
library, such as `stdout`. `main` gets a stack of 8 MB.

**Floating point and vectors.** Leave out `-mgeneral-regs-only` for a file with `float` or `double`, and link with `-lm`. With
that option gcc cannot use the registers for them. Without it gcc also uses vectors, for loops over integers too (`-O2`, more
with `-O3`); these are translated. So are the intrinsics of `emmintrin.h` that stand for the instructions listed below. Do not
let gcc use more than SSE2, which is all it uses without an option such as `-mavx2` or `-march=native`. Do not use `-ffast-math`: it makes gcc write approximations (`rsqrtss`), which are refused, as ARM has other ones. Add
`-fno-builtin-fmod -fno-builtin-fmodf` to a program that uses `fmod`: gcc computes it with the x87 unit (`fprem`), which is
refused.

**`sin`, `exp`, `pow` and their kin.** These are not in the list of the library: nobody promises their last bits, and glibc
computes them in another way on ARM. [`libm/`](libm/) has musl's C for them, compiled to x86-64 assembly. Translate it along
with the program, and link the x86-64 program with the same files, so that both machines run the same instructions:

```bash
./x86arm prog.s libm/*.s -o prog-arm.s
gcc prog.s libm/*.s -lm -o prog          # the same program on x86-64, for a comparison
```

`libm/build.py` makes these `.s` files anew from `libm/src`.

**Calling translated code.** It keeps x86-64's calling convention, on ARM registers: `rax`, `rcx`, `rdx`, `rbx`, `rsp`,
`rbp`, `rsi`, `rdi`, `r8` to `r15` are `x0` to `x15`, in this order, `xmm0` to `xmm15` are `v0` to `v15`, and the return address lies on the stack at `x4`. So
ARM code cannot call it directly. `x86_call` does the change, with a stack of its own for the translated code.

## What it translates

- `mov`, `movzx`, `movsx` (also as `movslq`, `movswl` and so on), `cltq`, `cwtl`, `cbtw`, `lea`, `push`, `pop`, `xchg`,
  `bswap`, `setcc`, `cmovcc`, also with the registers `ah` to `dh`
- `add`, `sub`, `adc`, `sbb`, `inc`, `dec`, `neg`, `not`, `and`, `or`, `xor`, `cmp`, `test`, `shl`, `shr`, `sar`; after an
  `adc` or `sbb` of 8 or 16 bits the zero flag must not be used
- the parity flag of an integer (`jp`, `jnp`, `setp`, `cmovp` and so on, as gcc writes them for `__builtin_parity`), after `add`, `sub`, `adc`,
  `sbb`, `and`, `or`, `xor`, `inc`, `dec`, `neg` and shifts by a number, of any width and with the result in a register, and after
  `cmp` and `test`; no other flag of the same operation may be used
- `rol`, `ror`, where the carry and overflow flags are not used afterwards, and `rorx`
- `mul`, also with the test for an overflow that follows it in `calloc` and the like (`jo`; not for 8 bits); `imul` with
  one, two or three operands, where the carry and overflow flags are not used afterwards. Of 16 bits only `imul` with
  two or three operands
- `bsr`, `bsf`, `tzcnt` (also as `rep bsf`); `bt`, `bts`, `btr` and `btc` of a register, where the only flag used
  afterwards is the carry of `bt`
- `movs` and `stos`, once or with `rep`, going up; `cld`
- `div` and `idiv` (the 64-bit ones become about 450 instructions, as ARM cannot divide 128 bits by 64), `cwtd`, `cltd`,
  `cqto`
- `jmp` and `jcc` to a label, `call` of a label, `jmp` and `call` through a register or memory (`jmp *%rax`,
  `call *8(%rdi)`), `ret`, `leave`
- `ud2`, a fault on both machines; gcc writes it, after a store to the address 0, where it has proved that a null pointer
  is used
- operands in memory through registers, at a label with or without an offset (`t(%rip)`, `t+8(%rip)`), or at a number
  alone (`movl $0, 0`)
- numbers, strings, addresses of labels (`.quad f`, `.quad t+8`) and differences of two labels (`.long .L4-.L2`, 4 or 8
  bytes) in `.rodata` and `.data`, zeros in `.bss` and by `.comm`. So static data works, arrays of strings and of
  functions, and the jump tables that gcc makes for a `switch`
- floating point, `float` and `double`, one number (`ss`, `sd`) or a vector of them (`ps`, `pd`): `add`, `sub`, `mul`, `div`,
  `sqrt`, `min`, `max`, `cmp` with its eight conditions; `ucomis`, `comis` and what follows them, also `jp`, `setp` and
  `cmovp`; `cvtss2sd`, `cvtsd2ss`, `cvtsi2ss`, `cvtsi2sd`, `cvttss2si`, `cvttsd2si`, `cvtss2si`, `cvtsd2si`. NaNs come out
  with the bits that they have on x86-64
- moves of vector registers: `movss`, `movsd`, `movd`, `movq`, `movaps`, `movapd`, `movdqa`, `movups`, `movupd`, `movdqu`,
  `movlps`, `movhps`, `movlpd`, `movhpd`, `movlhps`, `movhlps`, `movmskps`, `movmskpd`; `shufps`, `shufpd`, `pshufd`, `unpck` and
  `punpck` of 32 and 64 bits; `and`, `andn`, `or`, `xor` on them under all their names
- vectors of integers, the operations of SSE2: `padd`, `psub`, also with saturation (`padds`, `paddus`, `psubs`, `psubus`);
  `pmullw`, `pmulhw`, `pmulhuw`, `pmuludq`, `pmaddwd`; `pminub`, `pmaxub`, `pminsw`, `pmaxsw`, `pavg`, `psadbw`; `pcmpeq`,
  `pcmpgt`; `psll`, `psrl`, `psra` by a number or a register, `pslldq`, `psrldq`; `punpck` of 8 and 16 bits, `packsswb`,
  `packssdw`, `packuswb`; `pshuflw`, `pshufhw`, `pinsrw`, `pextrw`, `pmovmskb`; and the conversions of vectors `cvtdq2ps`,
  `cvtdq2pd`, `cvtps2dq`, `cvtpd2dq`, `cvttps2dq`, `cvttpd2dq`, `cvtps2pd`, `cvtpd2ps`
- atomic instructions on aligned memory, for one thread: `lock` with `add`, `sub`, `and`, `or`, `xor`, `inc`, `dec`, `not`, `xadd`, `cmpxchg`, and
  with `bts`, `btr`, `btc` and a constant number of the bit; `xchg` with memory; `mfence`. That covers what gcc 13 writes for
  C11 atomics of up to 8 bytes. The translation then needs a processor with ARMv8.1
- calls of the C library: the functions listed in [`X86Arm/CLibrary.lean`](X86Arm/CLibrary.lean), among them those for
  strings, memory, files, `printf` and `scanf` with all their relatives, `qsort` and `bsearch`, `strtod`, `sqrt`, `floor`,
  `fmod` and others of `libm` whose results are exact, `signal` and `sigaction`, whose handlers are translated code;
  `atexit`, `on_exit`, `at_quick_exit` and `__cxa_atexit`, whose handlers are, too;
  `setjmp` and `longjmp`, written for translated code in `runtime/x86_setjmp.s`; and the variables
  `stdin`, `stdout`, `stderr`, `environ`, `optarg` and a few more
- `sin`, `cos`, `tan`, `sincos`, `asin`, `acos`, `atan`, `atan2`, `sinh`, `cosh`, `tanh`, `asinh`, `acosh`, `atanh`, `exp`,
  `exp2`, `expm1`, `log`, `log2`, `log10`, `log1p`, `pow`, `cbrt`, `hypot`, `erf`, `erfc`, `tgamma`, `lgamma`, `lgamma_r`,
  `j0`, `j1`, `jn`, `y0`, `y1`, `yn` and their versions for `float`, as translated code: the files of [`libm/`](libm/),
  musl's, given along with the program

Many of these only in some widths, or only where certain flags are not used afterwards. `trOp` and `trDir` in
[`X86Arm/Translate.lean`](X86Arm/Translate.lean) are the exact list.

Not translated: vector instructions newer than SSE2 (SSE3 to SSE4, AVX), those of MMX, the x87 unit (`long double`, and
`fmod` without `-fno-builtin-fmod`), changes of the rounding mode, the address of a label without `%rip` (`movq t(,%rax,8), %rax`), the parity flag of an integer together with other flags or of a result in memory, rotations through the carry (`rcl`, `rcr`), `lock` with `neg`, `adc`, `sbb`, `cmpxchg16b` or a bit whose number is in a register, `xadd` and `cmpxchg` without `lock`,
system calls. Gaps that code from gcc runs into: debug information (`-g`). Of the C library: `fma`, `fmin`, `fmax`,
`lrint`, `ilogb` and `long double`, whose NaNs, zeros or sizes differ on ARM, `stat`, `fcntl`, `ioctl`, wide characters, whose data or numbers differ on ARM, and
what takes a function other than `qsort`, `bsearch`, `signal`, `sigaction`, `atexit` and its kin (such as threads). A program that contains something
that is not translated is refused as a whole, with the file and the line.

All functions that are called have to be in the files given or in that list. A program cannot define a `.globl` with a name
from the list. A label without `.globl` belongs to its file, as for the GNU
tools: where files share a name, such as gcc's `.L4`, `x86arm` gives each of these labels a new one (`.L4.2`). Two
`.globl` of one name are an error, and so is a name that could mean the labels of several other files.

## Tests

```bash
python3 tests/run.py      # a minute
```

calls about 1250 functions, compiled and hand-written, on x86-64 and translated under qemu, and compares their 1.3 million
answers. It does the same with the output of eight whole programs that use the C library, among them one with `setjmp`,
signals and faults, one with the handlers of `atexit` and its kin, one where a handler of a signal changes the atomic variables that the program is changing, and one that calls every function of `libm/` on 13000 numbers, whose results also have to be within 4
units of the last place of glibc's (Python's `math`), or of an integral and the Wronskian for the Bessel functions, which
Python does not have, and links a call of every function in the list. It also checks that the programs in `tests/refused/` are refused. The x86-64 machine needs BMI1 and BMI2, for `tzcnt` and `rorx`.

```bash
python3 tests/float_model.py      # 20 seconds
```

compares our semantics of the instructions on vector registers, on which their proof stands, with an x86-64 processor and
with qemu for AArch64: 343 instructions of x86-64 and 408 of AArch64 with 400 inputs each, most of them at the edges, such as
NaNs, the smallest numbers and halfway cases. The same for 160 and 93 atomic instructions, with their memory and flags. On an ARM machine, `RUN_ARM=` runs the AArch64 part on the processor itself.

```bash
python3 tests/run_zlib.py      # two minutes
```

downloads the release 1.3.1 of [zlib](https://zlib.net), checks its SHA-256, and runs it before and after translation:
zlib's three test programs, all levels, strategies and formats on 11 files of different kinds, thousands of damaged files,
32 million bytes in one stream, and every function of its interface. What the translation compresses is also unpacked with
Python's zlib. `--source zlib-1.3.1.tar.gz` takes an archive instead of the download, `--levels O2` only one level,
and `--vectors` lets gcc use the vector registers.

```bash
python3 tests/run_lua.py      # a minute
```

downloads the release 5.4.8 of [Lua](https://www.lua.org) and its test suite, checks their SHA-256, compiles the
interpreter with `-O2`, translates it along with `libm/`, and runs the suite with the original and with the translation:
both have to pass it and print the same, apart from times and the seeds of random numbers. `--source` and `--tests` take
the archives instead of the downloads, and `--levels O2,O0` more settings of gcc.

```bash
python3 tests/mutate_runtime.py      # a quarter of an hour; JOBS=4 for four at a time
```

asks whether these tests would notice a bug in the hand-written code in `runtime/`, of which no theorem speaks: it leaves out
one instruction at a time, or changes one place in the C code, and runs the test programs with that, isolated from the machine
with `unshare`. It fails if a change is not noticed that is not on its list of those that cannot be, each with the reason.

## What is where

| Path | Content |
|---|---|
| `X86Arm/Translate.lean` | the translator |
| `X86Arm/Program.lean`, `X86Arm/WholeProgram.lean` | the main theorems; the other files in `X86Arm/` lead up to them |
| `X86Arm/Atomic.lean` | our semantics of atomic instructions; `AtomicSound` and `AtomicOps` are the proof about them |
| `X86Arm/Float.lean`, `X86Arm/Elems.lean`, `X86Arm/Machine.lean` | our semantics of the instructions for floating point and on vectors of integers; the other files `Float...`, `ElemSound`, `IntOps`, `Vec` and `Quiet` are the proof about them |
| `Main.lean`, `X86Arm/FloatText.lean`, `X86Arm/AtomicText.lean`, `x86arm` | the command line |
| `X86Arm/Library.lean` | the theorem about programs that call a library |
| `X86Arm/CLibrary.lean`, `runtime/x86_library.s`, `runtime/x86_library.c` | the functions of the C library, and the way to them |
| `runtime/x86_setjmp.s` | `setjmp` and `longjmp` for translated code |
| `libm/` | musl's `sin`, `exp`, `pow` and their kin, compiled to x86-64 assembly, to translate along with a program; `libm/src` is the C, `libm/build.py` compiles it |
| `runtime/x86_call.s`, `runtime/x86_start.c` | call a translated function from ARM code, and start a translated `main` |
| [`PROOF.md`](PROOF.md) | how the translation and the proof work |
| [`ATOMICS.md`](ATOMICS.md) | atomic instructions, and why programs with threads are refused |

## Where this could go

None of this is started, apart from the instructions listed above.

1. **More of what compilers write**: the gaps listed above, each with its proof.
2. **A theorem about the bytes of the finished file**, so that the printer, the assembler and the linker need no trust.
   This exists for one program, the Doppio port (below), but is written with Doppio's definitions.
3. **System calls**, also there.
4. **A run on real ARM hardware**, and measurements of speed.

## Where it comes from

This was written to port Doppio, a verified proof checker in x86-64 assembly, to ARM. That port is in the folder `arm/` of
`Oren-H/multithreaded-doppio`, with a theorem about the bytes of the ARM binary. It has its own copy of the translator. The
first commits here still contain the whole port.

## Licence

Apache License 2.0 (`LICENSE`). The C in `libm/src` is musl's, under the MIT licence, with parts by Sun Microsystems and Arm
Limited under their own permissive terms: `libm/COPYRIGHT`, and the notices in the files.
