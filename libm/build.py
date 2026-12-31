#!/usr/bin/env python3
"""Compiles the sources in libm/src, musl's, into x86-64 assembly: one file NAME.s in libm/ for each NAME.c.

x86arm translates these files along with a program (./x86arm prog.s libm/*.s -o prog-arm.s), so that the program computes
sin, exp, pow and their kin with the same instructions on both machines. They are checked in: another gcc gives other,
equally right, files, and the program linked on x86-64 for a comparison has to use the same ones.

The options are those of the README, without -mgeneral-regs-only, as this is floating point, and with -fno-math-errno,
which lets gcc write sqrt and fabs as the instructions, exact on both machines, instead of calls."""
import pathlib, subprocess, sys

HERE = pathlib.Path(__file__).resolve().parent
FLAGS = ["-S", "-O2", "-fpie", "-fcf-protection=none", "-fno-asynchronous-unwind-tables",
         "-fno-stack-protector", "-fno-math-errno"]

def build(verbose=True):
    sources = sorted((HERE / "src").glob("*.c"))
    for c in sources:
        subprocess.run(["gcc", *FLAGS, "-include", str(HERE / "src" / "fp_arch.h"), str(c), "-o", str(HERE / (c.stem + ".s"))],
                       check=True)
    if verbose:
        print(f"{len(sources)} files of libm compiled into {HERE}")
    return [HERE / (c.stem + ".s") for c in sources]

if __name__ == "__main__":
    build()
