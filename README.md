# x86-to-arm

A translator from x86-64 assembly to AArch64 (64-bit ARM) assembly, written in Lean 4, with a Lean proof that the
translation keeps the meaning of the program.

The point of the proof: whatever has been proved about an x86-64 program carries over to its ARM translation. You do not
have to prove the program again, and you do not have to trust the translator.

## Status

| Part | Status |
|---|---|
| The translator, `translate` | works, for the instructions listed below; it refuses everything else |
| Its proof, `translate_sound` | **proved** for every program that it accepts, by Lean's kernel, with the usual three axioms and no `sorry` |
| First use: [Doppio](https://github.com/leanprover/doppio), a verified Lean proof checker in x86-64 assembly | translated as a whole, start code and system calls included, to `bin/doppio-arm`. **There is a theorem about the bytes of that file** (`doppio_arm_sound`) |
| Use on other programs | **not yet from the command line.** `x86arm` reads assembly in the form that Doppio's files have, and always adds Doppio's start code. In Lean, `translate` and its theorem take any program |
| Run on real ARM hardware | not done, only under `qemu-aarch64` |

The code comes from the folder `arm/` of `Oren-H/multithreaded-doppio`, at commit `9a07eb77`. It was written there to port
Doppio to ARM.

## What is proved

**About the translator** (`X86Arm/Program.lean`). Let `translate` turn an x86-64 program into an AArch64 program. Start
both at the same label with the same registers and memory. If the x86-64 program, on every path, runs without a fault and
reaches a state with some property, then so does the AArch64 program, touching no other memory. `translate_returns` is the
version for a function call. The exact statement has one twist, two placements of the x86-64 program in memory;
[`PROOF.md`](PROOF.md) explains it.

**About Doppio** (`X86ArmTheorem/Final.lean`). Every run of `bin/doppio-arm` comes to its end, and exits with 0 only for a
file that [con-leche](https://github.com/leanprover/con-leche), Doppio's specification, accepts. This is about the bytes
of the finished file, so the printer, the assembler and the linker need no trust either. It holds for the file with the
SHA-256 `105c20dc77386869042ccac8e9c55ed018a51e3e53a44c1ffd850c4ea1b1eea8` and for no other.

**What you still have to trust**: the semantics of the two instruction sets in
[Kraken](https://github.com/AeneasVerif/kraken); Lean's kernel; and, for the theorem about the binary, a decoder and a
contract of Linux on ARM that are written here and that nobody else has reviewed. The proof covers one thread. The list is
in [`PROOF.md`](PROOF.md#what-is-taken-for-granted).

## What it translates

64-bit code with general-purpose registers:

- `mov`, `movzx` (from 8 and 16 bits), `movsxd` (32 to 64 bits), `lea`, `push`, `pop`, `xchg`, `bswap`, `setcc`, `cmovcc`
- `add`, `sub`, `adc`, `sbb`, `inc`, `dec`, `neg`, `not`, `and`, `or`, `xor`, `cmp`, `test`, `shl`, `shr`, `sar`
- `imul` with a register as its result, 64-bit `mul`, 32- and 64-bit `div`, `bsr`
- `jmp` and `jcc` to a label, `call` of a label, `ret`, and data

Many of these only in some widths, or only where certain flags are not used afterwards. `trOp` and `trDir` in
[`X86Arm/Translate.lean`](X86Arm/Translate.lean) are the exact list.

Not translated: SSE and AVX, jumps and calls through a register or memory, the parity flag, the registers `ah` to `dh`,
signed division, rotations, atomic instructions. A program that contains one of these is refused as a whole, never
translated wrongly.

## Getting started

You need [elan](https://github.com/leanprover/elan) (it installs the right Lean by itself) and, unless you are on an ARM
machine, `binutils-aarch64-linux-gnu` and `qemu-user`. The build downloads Doppio, con-leche and Kraken, about 330 MB.

```bash
lake build                      # the translator and its proof
bash build.sh                   # translate Doppio, assemble and link it, check the bytes: bin/doppio-arm
qemu-aarch64 bin/doppio-arm FILE.ndjson      # run it on a Lean export
```

Tests and larger checks:

```bash
python3 decode_test.py          # compare the ARM decoder with the GNU assembler
python3 test.py FOLDER          # compare doppio-arm with Doppio on every .ndjson file of FOLDER; on ARM give --emu ''
bash check_text.sh              # is the translated text the one that Doppio's theorem is about?
bash kernel.sh                  # Lean's kernel checks that doppio-arm holds the translation; 16 GB of memory
python3 kernel/test.py          # and refuses binaries with a changed bit
bash kernel.sh --theorem        # the theorem about doppio-arm, with Doppio's own theorem as its premise
bash kernel.sh --release        # the same without a premise: builds Doppio's whole proof, about 7 hours and 32 GB of swap
```

## What is where

| Path | Content |
|---|---|
| `X86Arm/` | the translator (`Translate.lean`), its proof (`Program.lean` and what it imports), whole processes, the bytes of a program file (`Bytes/`), the check by Lean's kernel (`Kernel/`) |
| `X86ArmRelease/` | the same for Doppio, with con-leche's meaning of "accept" |
| `X86ArmTheorem/` | the theorem about the file `bin/doppio-arm` |
| `Main.lean` | the command-line program `x86arm` |
| `kernel/`, `start/` | the generator of the kernel's check, the linker script |
| [`PROOF.md`](PROOF.md) | how the translation works, every theorem, what is trusted, what is tested |

Doppio itself is not copied here. Lake fetches it at a fixed commit, and the scripts read its files in
`.lake/packages/doppio`.

## Where this could go

None of this is started.

1. **Set the translator free of Doppio.** The core of the proof (up to `Program.lean`) uses Doppio only through one import
   of `X86Arm/Statement.lean`. Splitting that file would give a library that depends on Kraken
   alone. A trial copy, with only the first part of that file, compiled, `translate_sound` included.
2. **A command line for any program**: read an assembly file, translate it, print it, without Doppio's start code.
3. **More instructions**, the ones listed above as missing, each with its proof.
4. **A run on real ARM hardware**, and measurements of speed.
5. **A second look at what is trusted**: the decoder and the contract of Linux on ARM.

## Licence

Apache License 2.0 (`LICENSE`), as Doppio, on whose definitions and text parts of this code build.
