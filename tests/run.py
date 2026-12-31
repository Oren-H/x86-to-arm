#!/usr/bin/env python3
"""tests/run.py: test x86arm from the assembly text to the running program. Tests, not proofs.

1. The files in `sources` are translated as one program and linked with driver.c for AArch64. That program and the one
   with the original assembly on x86-64, where gcc links the files, have to print the same.
2. The programs in tests/programs, which have a `main` and call the C library, have to print the same on both machines
   and end with the same status. There they are linked with and without `-static`. A program that uses every function of
   X86Arm/CLibrary.lean has to be translated and linked; it does not run.
3. Every file of tests/refused has to be refused, with a message that names the file. A folder there is one program.

Needs gcc for both machines (CC_X86, CC_ARM); RUN_X86 and RUN_ARM are the commands that run a program for each, by
default nothing and qemu-aarch64. `--compile` first makes the .s files of the C files anew."""
import concurrent.futures, os, pathlib, re, subprocess, sys, tempfile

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
for name, level in ("small_c", ""), ("small_O0", "_O0"), ("small_Os", "_Os"):
    compiled[name] = ["-" + (level[1:] or "O2"), f"-DNAME(f)=f##{level}" if level else "-DNAME(f)=f", "small_c.c"]
for name, level in ("floats_c", ""), ("floats_O0", "_O0"), ("floats_Os", "_Os"):
    compiled[name] = ["-" + (level[1:] or "O2"), f"-DNAME(f)=f##{level}" if level else "-DNAME(f)=f", "floats_c.c"]
compiled["vectors_c"] = ["-O3", "-DNAME(f)=f", "vectors_c.c"]
programs = {"words": (["12"], (here / "programs/words.c").read_text()), "calls": (["one", "two"], ""),
            "format": ([], "1 2 3,4;5x 77 end word"),
            "numbers": ([], "3.5 -1.25 1e3 2.5 0.1 7 -0 1e-3 0x1p4 12.75 stop 6.5"),
            "jumps": ([], "")}   # their arguments and their input
levels = "O0", "O2"
for name in programs:
    for level in levels:
        compiled[f"programs/{name}_{level}"] = ["-" + level, *(["-fno-builtin"] if name == "numbers" else []), f"programs/{name}.c"]
sources = [here / f"{n}.s"
           for n in ("hand", "rotate", "tables", "signed", "wide", "narrow", "bind_a", "bind_b", "statics", "pointers",
                     "strings", "small", "floats", *(c for c in compiled if "/" not in c))]


def x86arm(files, out):
    return subprocess.run([here.parent / "x86arm", *files, "-o", out], capture_output=True, text=True)


def refused(f, d):
    r = x86arm(sorted(f.glob("*.s")) if f.is_dir() else [f], os.path.join(d, f.stem + ".out"))
    return f.stem, r.returncode == 1 and (f.name in r.stderr or "caller" in r.stderr), r.stderr.strip()


def program(name, level, d):
    """What differs between the machines, for each way to link."""
    s, base, (args, text) = here / f"programs/{name}_{level}.s", f"{d}/{name}_{level}", programs[name]

    def run(command):
        r = subprocess.run([*command, *args], input=text, capture_output=True, text=True, timeout=60, cwd=tempfile.mkdtemp(dir=d),
                           env={**os.environ, "X86ARM_TEST": "yes", "QEMU_LD_PREFIX": "/usr/aarch64-linux-gnu"})
        return r.stdout, r.stderr, r.returncode
    subprocess.run([CC_X86, "-o", base + "_x86", s, "-z", "noexecstack", "-lm"], check=True)
    r = x86arm([s], base + "_arm.s")
    if r.returncode:
        return ["not translated: " + r.stderr]
    want = run([*RUN_X86, base + "_x86"])
    wrong = [] if want[0] else ["prints nothing on x86-64"]
    for link in "-static", "-no-pie":
        subprocess.run([CC_ARM, "-O1", link, "-o", base + link, base + "_arm.s", *runtime, "-lm"], check=True)
        got = run([*RUN_ARM, base + link])
        if got != want:
            lines = [(x, y) for x, y in zip((want[0] + want[1]).splitlines(), (got[0] + got[1]).splitlines()) if x != y]
            wrong.append(f"{link}: status {want[2]} and {got[2]}, first difference {lines[:1]}")
    return wrong


def whole_library(d):
    """Uses each function of the list once."""
    text = (here.parent / "X86Arm/CLibrary.lean").read_text()
    names = re.search(r'def direct .*?"(.*?)"', text, re.S)[1].split()
    names += re.findall(r'\("(\w+)", "x86_\w+"\)', text)
    names += re.findall(r'\("(\w+)", \["', text)
    names += re.findall(r'\("(\w+)", \d, (?:true|false)\)', text)
    for n, _ in re.findall(r'\("(\w+)", (\d)\)', text):
        p = re.match("__isoc99_|__isoc23_|__|", n)[0]
        names += [n, p + "v" + n[len(p):]]
    pathlib.Path(d + "/all.s").write_text(".text\n.globl main\nmain:\n" + "".join(f"    call {n}@PLT\n" for n in names) +
                                          "    ret\n.data\n" + "".join(f"    .quad {n}\n" for n in names))
    r = x86arm([d + "/all.s"], d + "/all_arm.s")
    if not r.returncode:
        r = subprocess.run([CC_ARM, "-static", "-o", d + "/all", d + "/all_arm.s", *runtime, "-lm"], capture_output=True, text=True)
    return len(names), r.returncode, r.stderr


if "--compile" in sys.argv:
    for name, options in compiled.items():
        flags = [f for f in FLAGS if not re.search("floats|numbers|vectors", name) or f != "-mgeneral-regs-only"]
        subprocess.run([CC_X86, *flags, "-o", name + ".s", *options], check=True, cwd=here)
runtime = [*sorted((here.parent / "runtime").glob("*.s")), *sorted((here.parent / "runtime").glob("*.c"))]
ok = True
with tempfile.TemporaryDirectory() as d:
    r = x86arm(sources, d + "/arm.s")
    if r.returncode:
        sys.exit("not translated: " + r.stderr)
    subprocess.run([CC_X86, "-O1", "-o", d + "/x86", here / "driver.c", *sources, "-z", "noexecstack", "-lm"], check=True)
    subprocess.run([CC_ARM, "-O1", "-DARM", "-static", "-o", d + "/arm", here / "driver.c", d + "/arm.s", *runtime, "-lm"],
                   check=True)
    a = subprocess.run([*RUN_X86, d + "/x86"], capture_output=True, text=True, check=True).stdout.splitlines()
    b = subprocess.run([*RUN_ARM, d + "/arm"], capture_output=True, text=True).stdout.splitlines()
    wrong = [(x, y) for x, y in zip(a, b) if x != y]
    for x, y in wrong[:10]:
        print(f"DIFFERENT x86-64: {x}\n          AArch64: {y}")
    same = a == b
    print(f"{len(a)} answers on x86-64, {len(b)} on AArch64: " + ("all the same" if same else f"{len(wrong)} DIFFERENT"))
    with concurrent.futures.ThreadPoolExecutor(4) as pool:
        jobs = {(n, l): pool.submit(program, n, l, d) for n in programs for l in levels}
        number, status, message = pool.submit(whole_library, d).result()
        for (n, l), job in jobs.items():
            wrong = job.result()
            ok = ok and not wrong
            print(f"program {n} -{l}: " + ("the same on both machines" if not wrong else "DIFFERENT " + "; ".join(wrong)))
        ok = ok and status == 0
        print(f"{number} functions of the C library: " + (message[-600:] if status else "all have an adapter that links"))
        results = list(pool.map(lambda f: refused(f, d), sorted((here / "refused").iterdir())))
    for name, refused, message in results:
        print(("refused  " if refused else "NOT REFUSED AS IT SHOULD BE  ") + f"{name}: {message}")
sys.exit(0 if same and ok and all(ok for _, ok, _ in results) else 1)
