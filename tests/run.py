#!/usr/bin/env python3
"""tests/run.py: test x86arm from the assembly text to the running program. Tests, not proofs.

1. The files of `sources` are translated and linked with driver.c for AArch64. That program and the one with
   the original assembly on x86-64 have to print the same.
2. Every file of tests/refused has to be refused, with a message that names the file.

Needs gcc for both machines (CC_X86, CC_ARM); RUN_X86 and RUN_ARM are the commands that run a program for each, by
default nothing and qemu-aarch64. `--compile` first makes compiled.s from compiled.c anew, and signed_c.s too."""
import concurrent.futures, os, pathlib, subprocess, sys, tempfile

here = pathlib.Path(__file__).resolve().parent
env = os.environ.get
CC_X86, CC_ARM = env("CC_X86", "x86_64-linux-gnu-gcc"), env("CC_ARM", "aarch64-linux-gnu-gcc")
RUN_X86, RUN_ARM = env("RUN_X86", "").split(), env("RUN_ARM", "qemu-aarch64").split()
FLAGS = ("-S -O2 -fpie -mgeneral-regs-only -fcf-protection=none -fno-asynchronous-unwind-tables -fno-jump-tables "
         "-fno-stack-protector").split()
compiled = ["compiled", "signed_c"]
sources = [here / "compiled.s", here / "hand.s", here / "signed_c.s", here / "signed.s"]


def x86arm(files, out):
    return subprocess.run([here.parent / "x86arm", *files, "-o", out], capture_output=True, text=True)


def refused(f, d):
    r = x86arm([f], os.path.join(d, f.stem + ".out"))
    return f.stem, r.returncode == 1 and (f.name in r.stderr or "caller" in r.stderr), r.stderr.strip()


if "--compile" in sys.argv:
    for name in compiled:
        subprocess.run([CC_X86, *FLAGS, "-o", name + ".s", name + ".c"], check=True, cwd=here)
        # all files are one program, so the labels that gcc numbers have to differ
        text = here / (name + ".s")
        if name != "compiled": text.write_text(text.read_text().replace(".L", ".L" + name + "_"))
with tempfile.TemporaryDirectory() as d:
    r = x86arm(sources, d + "/arm.s")
    if r.returncode:
        sys.exit("not translated: " + r.stderr)
    subprocess.run([CC_X86, "-O1", "-o", d + "/x86", here / "driver.c", *sources, "-z", "noexecstack"], check=True)
    subprocess.run([CC_ARM, "-O1", "-DARM", "-static", "-o", d + "/arm", here / "driver.c", d + "/arm.s",
                    here.parent / "runtime/x86_call.s"], check=True)
    a = subprocess.run([*RUN_X86, d + "/x86"], capture_output=True, text=True, check=True).stdout.splitlines()
    b = subprocess.run([*RUN_ARM, d + "/arm"], capture_output=True, text=True).stdout.splitlines()
    wrong = [(x, y) for x, y in zip(a, b) if x != y]
    for x, y in wrong[:10]:
        print(f"DIFFERENT x86-64: {x}\n          AArch64: {y}")
    same = a == b
    print(f"{len(a)} answers on x86-64, {len(b)} on AArch64: " + ("all the same" if same else f"{len(wrong)} DIFFERENT"))
    with concurrent.futures.ThreadPoolExecutor(4) as pool:
        results = list(pool.map(lambda f: refused(f, d), sorted((here / "refused").glob("*.s"))))
    for name, ok, message in results:
        print(("refused  " if ok else "NOT REFUSED AS IT SHOULD BE  ") + f"{name}: {message}")
sys.exit(0 if same and all(ok for _, ok, _ in results) else 1)
