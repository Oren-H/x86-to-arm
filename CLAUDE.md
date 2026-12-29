# x86-to-arm

A translator from x86-64 to AArch64 assembly in Lean 4, with a Lean proof that it keeps the meaning of a program. Its first
use is Doppio, a verified proof checker: `bin/doppio-arm` is its translation, and there is a theorem about that file.

The code was moved here from `arm/` of `Oren-H/multithreaded-doppio` (commit `9a07eb77`). The goal now is to build it up
into a project of its own.

## Read first

| File | For |
|---|---|
| `README.md` | status, what is translated and what is not, commands, ideas for the next steps |
| `PROOF.md` | how the translation works, every theorem and its file, what is trusted, what is tested |
| `X86Arm/Translate.lean` | the translator itself, about 500 lines |

## Structure

- **The core**, in the order of the imports: `Bits`, `Micro` (the emitted instructions), `Access`, `MicroSound` (what they
  do), `Translate`, `XVal`, `Fetch`, `Flags`, `Compute`, `Ops`, `Ops2`, `Moves`, `MulDiv` (one kind of operation after the
  other), `Op` (`trOp_sim`), `Run`, `Statement`, `Place`, `Control`, `Program` (`translate_sound`, the main theorem).
- **Doppio's program**: `Image`, `Joined`, `Checker` (its two calls); `System`, `RunOs`, `Fill`, `Routine`, `Memory`,
  `Process`, `Joint` (the whole process with system calls); `Bytes/` (the bytes of a program file); `Kernel/` (the same
  check in parts, for Lean's kernel); `X86ArmRelease/` (with con-leche's meaning of ACCEPT); `X86ArmTheorem/` (the theorem).
- **Not trusted, no proof needed**: `Main.lean`, `X86Arm/Kernel/Annotate.lean`, `X86Arm/Kernel/Write.lean`, all scripts.
  What they make is checked by `translate` or by the kernel.
- **Trusted, so nothing proves them right**: `X86Arm/Bytes/Decode.lean`, `X86Arm/Bytes/Process.lean`,
  `X86Arm/System.lean`. Change them only with a reason from the ARM manual or the Linux sources, and say so in the commit.
- **Doppio is a dependency, not a copy.** Lake puts it in `.lake/packages/doppio` at the commit in `lakefile.toml`, and with
  it Kraken and con-leche at the commits that it pins. "The release" in comments and in `PROOF.md` means that Doppio. Never
  edit files there.

## Rules

- `translate` refuses what it does not know (`none`). Never let it guess: a wrong translation is the one unacceptable
  failure, a refusal is always allowed.
- No `sorry`, and no axioms beyond `propext`, `Quot.sound` and `Classical.choice`. So no `native_decide`, and no
  `bv_decide`: it uses native axioms. Check a new main theorem with `#print axioms`.
- A new instruction needs all of: the case in `trOp` or `trDir`, its simulation proof (`trOp_sim` in `Op.lean` joins them),
  and, if it emits an instruction that is new, `M` and its proof in `Micro.lean` and `MicroSound.lean` and its bytes in
  `Decode.lean`. Then `lake build`, `build.sh` and `decode_test.py`.
- **`doppio_arm_sound` is about one file**, the one with the SHA-256 `105c20dc…`. A change that makes `build.sh` give
  another file leaves it without a theorem, until `kernel.sh --release` has run for the new one. Say so in the README and
  PROOF.md at once.
- Never call something verified unless Lean has checked the theorem. Keep apart what was run here and what was run before
  the move.
- Raising the pinned commit of Doppio changes the translated text: `kernel/CheckerText/Version37.lean` (path, name,
  SHA-256), `check_text.sh` and `kernel.sh` name it. All checks have to run again.
- Keep the status table of `README.md` and `PROOF.md` up to date.

## Commands

```bash
lake build                       # the translator and its proof; the first time with Kraken
bash build.sh                    # translate Doppio, link it, check the bytes: bin/doppio-arm (not tracked by git), 45 seconds
python3 decode_test.py           # compare the decoder with the GNU assembler, 15 seconds; after build.sh
python3 test.py FOLDER           # compare with Doppio under qemu-aarch64, 20 seconds; on ARM give --emu ''
bash check_text.sh               # is the translated text the one of the release's theorem? 4 minutes
lake build X86ArmRelease.Witness X86ArmRelease.File X86ArmRelease.Headline   # with con-leche's definitions and models
bash kernel.sh                   # Lean's kernel checks the bytes of doppio-arm, 10 minutes, 16 GB; after build.sh
python3 kernel/test.py           # the kernel refuses changed binaries, 20 seconds; after kernel.sh
bash kernel.sh --theorem         # and doppio_arm_of, 15 minutes
bash kernel.sh --release         # and doppio_arm_sound: hours, see below
```

Setup: `elan` (it installs the Lean of `lean-toolchain`), and `apt-get install binutils-aarch64-linux-gnu qemu-user`. In a
cloud session none of them is preinstalled.

`kernel.sh --release` builds Doppio's whole proof: about 7 hours, 17 GB of disk and 32 GB of swap. Do not start it unasked.

Test files for `test.py`: the Lean Kernel Arena archive, 238 files,
`https://arena.lean-lang.org/round/2026-12/lean-arena-tests.tar.gz`, SHA-256
`9eed60df0425cd93b7b672c507441d21734119e40ea448f524046a93ad7354d2`.
