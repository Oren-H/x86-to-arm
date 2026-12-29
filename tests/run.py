#!/usr/bin/env python3
"""tests/run.py: test x86arm from the assembly text to the running program. Tests, not proofs.

1. The files in `sources` are translated as one program and linked with driver.c for AArch64. That program and the one
   with the original assembly on x86-64, where gcc links the files, have to print the same.
2. Every file of tests/refused has to be refused, with a message that names the file. A folder there is one program.

Needs gcc for both machines (CC_X86, CC_ARM); RUN_X86 and RUN_ARM are the commands that run a program for each, by
default nothing and qemu-aarch64. `--compile` first makes the .s files of the C files anew."""
import concurrent.futures, os, pathlib, subprocess, sys, tempfile

here = pathlib.Path(__file__).resolve().parent
env = os.environ.get
CC_X86, CC_ARM = env("CC_X86", "x86_64-linux-gnu-gcc"), env("CC_ARM", "aarch64-linux-gnu-gcc")
RUN_X86, RUN_ARM = env("RUN_X86", "").split(), env("RUN_ARM", "qemu-aarch64").split()
FLAGS = ("-S -O2 -fpie -mgeneral-regs-only -fcf-protection=none -fno-asynchronous-unwind-tables "
         "-fno-stack-protector").split()
c_files = "compiled", "signed_c", "wide_c", "narrow_c", "switches", "files_a", "files_b"
compiled = {name: [name + ".c"] for name in c_files}
compiled["narrow_O0"] = ["-O0", "-DNAME(f)=f##_O0", "narrow_c.c"]   # what follows FLAGS
compiled["static_c"] = ["-DNAME(f)=f", "-DSTART=1", "static_c.c"]
compiled["pointers_c"] = ["-DNAME(f)=f", "-DSTART=1", "pointers_c.c"]
compiled["pointers_Os"] = ["-Os", "-DNAME(f)=f##_Os", "-DSTART=25", "pointers_c.c"]
compiled["static_O0"] = ["-O0", "-DNAME(f)=f##_O0", "-DSTART=-9", "static_c.c"]
for name, level in ("strings_c", ""), ("strings_O0", "_O0"), ("strings_Os", "_Os"):
    compiled[name] = ["-" + (level[1:] or "O2"), f"-DNAME(f)=f##{level}" if level else "-DNAME(f)=f", "strings_c.c"]
sources = [here / f"{n}.s"
           for n in ("hand", "rotate", "tables", "signed", "wide", "narrow", "bind_a", "bind_b", "statics", "pointers",
                     "strings", *compiled)]


def x86arm(files, out):
    return subprocess.run([here.parent / "x86arm", *files, "-o", out], capture_output=True, text=True)


def refused(f, d):
    r = x86arm(sorted(f.glob("*.s")) if f.is_dir() else [f], os.path.join(d, f.stem + ".out"))
    return f.stem, r.returncode == 1 and (f.name in r.stderr or "caller" in r.stderr), r.stderr.strip()


if "--compile" in sys.argv:
    for name, options in compiled.items():
        subprocess.run([CC_X86, *FLAGS, "-o", name + ".s", *options], check=True, cwd=here)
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
        results = list(pool.map(lambda f: refused(f, d), sorted((here / "refused").iterdir())))
    for name, ok, message in results:
        print(("refused  " if ok else "NOT REFUSED AS IT SHOULD BE  ") + f"{name}: {message}")
sys.exit(0 if same and all(ok for _, ok, _ in results) else 1)
