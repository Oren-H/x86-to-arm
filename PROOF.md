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
- What `translate` does not know, it refuses: its answer is `none`.
- `translateProgram` (`X86Arm/WholeProgram.lean`) is `translate` with a list of entries, the labels where a caller may
  come in. There no flag may be live. `Main.lean` runs it on the files that it has read.

## What is proved

Lean checks these with the axioms `propext`, `Quot.sound` and `Classical.choice`, without `sorry`; the build prints the
axioms of the last three.

| Theorem | File | Says |
|---|---|---|
| `M.sound` | `MicroSound.lean` | what each emitted instruction does, from Kraken's AArch64 semantics |
| `trOp_sim` | `Op.lean` | the code for each x86-64 operation other than jumps, calls and returns does what the operation does |
| `translate_sound` | `Program.lean` | the main theorem, about runs of whole programs |
| `translate_returns` | `Program.lean` | the same for a call that returns |
| `translateProgram_returns` | `WholeProgram.lean` | the same for what the command line runs, at every entry |

**`translateProgram_returns`, in words.** Let `translateProgram` turn `p` into `q`, and let `q` lie anywhere in memory,
with four bytes for each instruction. Then there are two placements of `p` in memory such that: if the x86-64 program,
called at an entry in either placement, gets back to the return address with `Q` of its registers and memory, on every
path, without a fault, and touching only the memory in `Rd` and `Wr`, then the AArch64 program, called with the same
registers and memory, gets back to the return address with `Q` as well, on every path, without a fault, touching only
`Rd` and `Wr`, and running nothing but its own instructions.

The definitions to read: `Rel` (`Fetch.lean`), the same registers and memory on both sides; `stepX` and `stepA`
(`Run.lean`), one step with every access checked; `Four` and `Inside` (`Layout.lean`).

**Why two placements?** An x86-64 program can compute with addresses, and jump to any address by a `ret`. At a place
where a flag is live, the AArch64 code may only be entered by the jumps that `translate` has seen. So such a place gets
an address in the x86-64 placement that means nothing on AArch64, moved by one byte in one placement and by two in the
other. A computed jump to it goes wrong in one of the two, and then that run shows what is to be proved. This costs
nothing for a program that has been proved right wherever it lies in memory.

**Labels without live flags have the same address on both sides** (`translate_sound` says so). Only such labels can be
used as addresses, so a pointer to data is the same number in both programs.

## From the theorem to a running program

The theorem is about `q`, a list of directives. These steps are outside it:

1. **Reading.** `Main.lean` makes `p` of the files: the code of all files, then `.rodata`, `.data` and `.bss`, with an
   `.align` between each two, for which a placement may take any size. So the linker may move the sections apart, but has
   to keep this order, as it does by default. Instructions go through Kraken's parser. Alignments inside the code are left
   out, as they only move it, and so are symbol types and sizes. `cltq` is read as `movslq %eax, %rax`.
2. **Printing** `q` as text, mostly with Kraken's printer.
3. **The assembler and the linker.** The code has to be smaller than 128 MB, the reach of a branch. For a branch that does
   not reach, the linker would put in code of its own.
4. **The caller**, `runtime/x86_call.s`: written by hand.

## What is taken for granted

1. **The machines**: that a processor does what Kraken's semantics says. It covers one thread and memory that nobody else
   writes.
2. **Lean's kernel** and the three axioms.
3. For a program made with `x86arm`: the four steps above.

## What is tested

`tests/run.py` runs 16 functions on both machines (AArch64 under qemu) and compares about 24 thousand answers. With a
changed instruction put into the translation by hand, the answers differed, except where the changed result was not used.
Of Doppio's checker, 626 thousand directives, `x86arm` makes the same instructions and data as the earlier program that
the port was built with, whose output ran on the 238 files of the Lean Kernel Arena with the same answers as the original.

Not tested: a real ARM machine, speed.
