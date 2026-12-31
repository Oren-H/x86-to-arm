# x86-to-arm

A translator from x86-64 to AArch64 assembly in Lean 4, with a Lean proof that it keeps the meaning of a program, and a
command line for it. The goal is a general tool: nothing here is about one particular program.

It was written for the ARM port of Doppio. That port, with its own copy of the translator, stays in `arm/` of
`Oren-H/multithreaded-doppio`. Do not bring Doppio back as a dependency: this project needs Kraken alone.

## Read first

| File | For |
|---|---|
| `README.md` | status, what is translated and what is not, an example, ideas for the next steps |
| `PROOF.md` | how the translation works, the theorems, what is outside them |
| `ATOMICS.md` | atomic instructions, and why programs with threads must be refused |
| `X86Arm/Translate.lean` | the translator itself, about 1130 lines |

## Structure

- `X86Arm/`, in the order of the imports: `Bits`, `Micro` (the emitted instructions), `Float`, `Elems` (elements of vectors of integers) and
  `Machine` (the two machines with floating point and vectors; `V` are the emitted instructions on vector registers), `Access`, `MicroSound` (what they
  do), `Translate`, `XVal`, `Fetch`, `Flags`, `Compute`, `Ops`, `Ops2`, `Moves`, `MulDiv`, `SignedDiv`, `WideMul`, `Narrow`,
  `NarrowCarry`, `SmallDiv`, `Rotate`, `BitOps`, `Strings` (one kind of operation after the other), `Op` (`trOp_sim`), `Quiet` (what they
  leave alone), `Parity` (the parity flag of integers, `trInt_sim`), `Vec`, `FloatSound`, `FloatCode`, `FloatOps` (floating point), `ElemSound`, `IntOps` (vectors of integers, `trFp_sim`), `Run`, `Layout`, `Place`, `Control`, `Indirect` (jumps and calls
  through registers and memory, and the data), `Atomic`, `AtomicSound`, `AtomicOps` (`lock` instructions, `trAtomic_sim`), `Loop` (`rep`), `Program` (`translate_sound`, the main theorem),
  `WholeProgram` (`translateProgram_returns`, about what the command line runs), `Library`
  (`translateProgram_returns_lib`, about programs that call a library).
- **Checked, so not trusted**: `X86Arm/Annotate.lean`, which finds the live flags. `translate` refuses a wrong annotation.
- **Trusted, and the theorems stand on it**: `X86Arm/Float.lean`, `X86Arm/Elems.lean`, `X86Arm/Machine.lean` and `X86Arm/Atomic.lean`, our semantics of the
  atomic instructions and of those for floating point and on vectors of integers on both machines, as Kraken has none. After a change run `tests/float_model.py`.
- **Trusted, though no theorem speaks of it**: `Main.lean`, `X86Arm/FloatText.lean` and `X86Arm/AtomicText.lean` (read and print assembly text), `X86Arm/CLibrary.lean` (the
  functions of the C library that may be called, and their adapters) and all of `runtime/`. A bug there gives a wrong
  program with a right proof. Keep them small, and test changes.
- `x86arm`: the script that builds and runs the program.
- `libm/`: musl's `sin`, `exp`, `pow` and their kin, compiled to x86-64 assembly by `libm/build.py` from `libm/src`, which a
  program is translated along with (`./x86arm prog.s libm/*.s`), as glibc's last bits differ on ARM. The `.s` files are
  checked in; the program for x86-64 is linked with the same ones. A new function there needs a line in `tests/programs/mathlib.c`.

## Rules

- `translate` refuses what it does not know (`none`). Never let it guess: a wrong translation is the one unacceptable
  failure, a refusal is always allowed. The same goes for the reader in `Main.lean`: what it does not know is an error with
  the line. It skips only what has no meaning for the program (symbol types and sizes, `.cfi_*`, notes, alignment of code).
- No `sorry`, and no axioms beyond `propext`, `Quot.sound` and `Classical.choice`. So no `native_decide`, and no
  `bv_decide`: it uses native axioms. The end of `WholeProgram.lean` prints the axioms of the main theorems.
- A new instruction needs all of: the case in `trOp` or `trDir`; its flags in `uses` and `keeps` (`Annotate.lean`); its
  simulation proof (`trOp_sim` in `Op.lean` joins them); if it emits an instruction that is new, `M` and its proof in
  `Micro.lean` and `MicroSound.lean`; a test in a `.s` file of `tests/` and in `tests/driver.c` that uses its result and its flags; and
  the list in `README.md`. If it was an example in `tests/refused/`, take that out. A folder
  there is one program of several files.
  Its parity flag is refused until the operation is in `parityReg`, with its case in `op_parity` (`Parity.lean`) and in `tests/parity.py`.
- A new instruction for floating point or on vectors needs instead: its semantics in `Machine.lean` (`Elems.lean` for vectors of integers), and `V` and its semantics if it emits a new one;
  the case in `trFp`; its proof in `FloatOps.lean` or `IntOps.lean` (`trFp_sim`); reading and printing in `FloatText.lean`; a line in the lists of
  `tests/float_model.py` (x86-64) or `tests/FloatModel.lean` (AArch64) and of `tests/floats.py`; and the list in `README.md`.
- An atomic instruction has to become one instruction with one access to memory. A load and a store with a gap between them would
  pass every proof here, and is wrong: a handler of a signal can run in the gap. `trAtomic` is the only place that emits them.
- Threads, and memory shared between processes (`mmap`, `shmget`, `vfork`), stay refused: `ATOMICS.md`.
- A new function of the C library goes into a list of `X86Arm/CLibrary.lean`, and only if every argument, result, flag
  number and structure is the same on x86-64 and AArch64 Linux. If one is not, or if it takes a function, it needs code of
  its own in `runtime/x86_library.c`. Add a call of it to `tests/programs/`. When in doubt leave it out: then `x86arm`
  refuses the program.
- Never call something verified unless Lean has checked the theorem. A program that calls the C library is right *under the
  assumption* `Lib.Implemented`: always say so.
- Keep the status table of `README.md` up to date.

## Commands

```bash
lake build                        # the translator, its proof, the program; two minutes from nothing
./x86arm FILE.s ... [-o OUT.s]    # translate
python3 tests/run.py              # the tests, a minute; --compile makes the .s files of the C files anew
python3 tests/float_model.py      # our semantics of floating point against processors, 20 seconds
python3 tests/run_zlib.py         # zlib before and after translation, two minutes; downloads it; --vectors lets gcc use vectors
python3 tests/run_lua.py          # Lua and its test suite before and after translation, a minute; downloads them
python3 tests/floats.py           # makes tests/floats.s and tests/floats.h
python3 tests/small.py            # makes tests/small.s
python3 tests/parity.py           # makes tests/parity.s and tests/parity.h
python3 tests/atomics.py          # makes tests/atomics.s and tests/atomics.h
python3 tests/mutate_runtime.py   # would the tests notice a bug in runtime/? a quarter of an hour, less with JOBS=4; after a change there. FILE ... for some
```

Setup: `elan` (it installs the Lean of `lean-toolchain`), and
`apt-get install gcc-aarch64-linux-gnu libc6-dev-arm64-cross qemu-user`. In a cloud session none of them is preinstalled.
