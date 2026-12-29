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
| The command line, `x86arm` | works on GNU assembly with AT&T operands, also on what gcc writes with the options below. Reading and printing assembly text is tested, **not proved** |
| Real ARM hardware | not tried; tested under `qemu-aarch64` |

The largest program it has translated is the checker of [Doppio](https://github.com/leanprover/doppio), 449 files with
626 thousand directives, in about a minute.

## What is proved

`translateProgram_returns` in [`X86Arm/WholeProgram.lean`](X86Arm/WholeProgram.lean), about the function that the command
line runs. Call a function of the x86-64 program and the same one of the AArch64 program, with the same registers and
memory, and with the direction flag of x86-64 clear, as its calling convention wants it. If the x86-64 call, on every path, returns without a fault, and its result has some property, then the AArch64
call returns as well, its result has the same property, and it touches no other memory.

The exact statement has one twist, two placements of the x86-64 program in memory; [`PROOF.md`](PROOF.md) explains it.

**What you still have to trust:**

- the semantics of both instruction sets in [Kraken](https://github.com/AeneasVerif/kraken), and Lean's kernel;
- `Main.lean`, which reads and prints assembly text, and the assembler and linker after it;
- `runtime/x86_call.s`, if you call the translated functions through it.

The proof covers one thread, and memory that nobody else writes.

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

**Calling translated code.** It keeps x86-64's calling convention, on ARM registers: `rax`, `rcx`, `rdx`, `rbx`, `rsp`,
`rbp`, `rsi`, `rdi`, `r8` to `r15` are `x0` to `x15`, in this order, and the return address lies on the stack at `x4`. So
ARM code cannot call it directly. `x86_call` does the change, with a stack of its own for the translated code.

## What it translates

- `mov`, `movzx`, `movsx` (also as `movslq`, `movswl` and so on), `cltq`, `cwtl`, `cbtw`, `lea`, `push`, `pop`, `xchg`,
  `bswap`, `setcc`, `cmovcc`
- `add`, `sub`, `adc`, `sbb`, `inc`, `dec`, `neg`, `not`, `and`, `or`, `xor`, `cmp`, `test`, `shl`, `shr`, `sar`
- `rol`, `ror`, where the carry and overflow flags are not used afterwards, and `rorx`
- `imul` with one, two or three operands and `mul`, where the carry and overflow flags are not used afterwards (of 16
  bits only `imul` with two or three operands)
- `bsr`, `bsf`, `tzcnt` (also as `rep bsf`); `bt`, `bts`, `btr` and `btc` of a register, where the only flag used
  afterwards is the carry of `bt`
- `movs` and `stos`, once or with `rep`, going up; `cld`
- 32- and 64-bit `div` and `idiv` (the 64-bit ones become about 450 instructions, as ARM cannot divide 128 bits by 64),
  `cltd`, `cqto`
- `jmp` and `jcc` to a label, `call` of a label, `jmp` and `call` through a register or memory (`jmp *%rax`,
  `call *8(%rdi)`), `ret`, `leave`
- operands in memory through registers, or at a label with or without an offset (`t(%rip)`, `t+8(%rip)`)
- numbers, strings, addresses of labels (`.quad f`, `.quad t+8`) and differences of two labels (`.long .L4-.L2`, 4 or 8
  bytes) in `.rodata` and `.data`, zeros in `.bss` and by `.comm`. So static data works, arrays of strings and of
  functions, and the jump tables that gcc makes for a `switch`

Many of these only in some widths, or only where certain flags are not used afterwards. `trOp` and `trDir` in
[`X86Arm/Translate.lean`](X86Arm/Translate.lean) are the exact list.

Not translated: SSE and AVX, absolute addresses in instructions (use `%rip`), the parity flag, the registers
`ah` to `dh`, division of 8 and 16 bits, rotations through the carry (`rcl`, `rcr`), atomic instructions, system calls.
Gaps that code from gcc runs into: SSE, for floating point; `divb` and `idivw` (some divisions of `char` and `short`); `ah`
(some divisions of a `signed char` by a constant, and `__builtin_parity`); `lock` (atomic variables); and debug
information (`-g`). A program that contains something that is not translated is refused as a whole, with the file and the
line.

All functions that are called have to be in the files given. A label without `.globl` belongs to its file, as for the GNU
tools: where files share a name, such as gcc's `.L4`, `x86arm` gives each of these labels a new one (`.L4.2`). Two
`.globl` of one name are an error, and so is a name that could mean the labels of several other files.

## Tests

```bash
python3 tests/run.py      # 20 seconds
```

calls about 190 functions, compiled and hand-written, 469 thousand times, on x86-64 and translated under qemu, and compares the
answers. It also checks that the programs in `tests/refused/` are refused. The x86-64 machine needs BMI1 and BMI2, for `tzcnt` and `rorx`.

## What is where

| Path | Content |
|---|---|
| `X86Arm/Translate.lean` | the translator |
| `X86Arm/Program.lean`, `X86Arm/WholeProgram.lean` | the main theorems; the other files in `X86Arm/` lead up to them |
| `Main.lean`, `x86arm` | the command line |
| `runtime/x86_call.s` | calls a translated function from ARM code |
| [`PROOF.md`](PROOF.md) | how the translation and the proof work |

## Where this could go

None of this is started, apart from the instructions listed above.

1. **More of what compilers write**: the gaps listed above first, then SSE, each with its proof.
2. **A theorem about the bytes of the finished file**, so that the printer, the assembler and the linker need no trust.
   This exists for one program, the Doppio port (below), but is written with Doppio's definitions.
3. **System calls**, also there.
4. **A run on real ARM hardware**, and measurements of speed.

## Where it comes from

This was written to port Doppio, a verified proof checker in x86-64 assembly, to ARM. That port is in the folder `arm/` of
`Oren-H/multithreaded-doppio`, with a theorem about the bytes of the ARM binary. It has its own copy of the translator. The
first commits here still contain the whole port.

## Licence

Apache License 2.0 (`LICENSE`).
