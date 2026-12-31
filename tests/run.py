#!/usr/bin/env python3
"""tests/run.py: test x86arm from the assembly text to the running program. Tests, not proofs.

1. The files in `sources` are translated as one program and linked with driver.c for AArch64. That program and the one
   with the original assembly on x86-64, where gcc links the files, have to print the same.
2. The programs in tests/programs, which have a `main` and call the C library, have to print the same on both machines
   and end with the same status. There they are linked with and without `-static`, and with
   the program's stack low in memory. One of them, mathlib, is translated and
   linked with libm/, musl's math; its results also have to be close to those of Python's math, which is glibc's. A
   program that uses every function of X86Arm/CLibrary.lean has to be translated and linked; it does not run.
3. Every file of tests/refused has to be refused, with a message that names the file. A folder there is one program.

Needs gcc for both machines (CC_X86, CC_ARM); RUN_X86 and RUN_ARM are the commands that run a program for each, by
default nothing and qemu-aarch64. `--compile` first makes the .s files of the C files anew."""
import concurrent.futures, math, os, pathlib, re, struct, subprocess, sys, tempfile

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
for name, level in ("parity_c", ""), ("parity_O0", "_O0"), ("parity_Os", "_Os"):
    compiled[name] = ["-" + (level[1:] or "O2"), f"-DNAME(f)=f##{level}" if level else "-DNAME(f)=f", "parity_c.c"]
for name, level in ("floats_c", ""), ("floats_O0", "_O0"), ("floats_Os", "_Os"):
    compiled[name] = ["-" + (level[1:] or "O2"), f"-DNAME(f)=f##{level}" if level else "-DNAME(f)=f", "floats_c.c"]
for name, level in ("atomics_c", ""), ("atomics_O0", "_O0"), ("atomics_Os", "_Os"):
    compiled[name] = ["-" + (level[1:] or "O2"), f"-DNAME(f)=f##{level}" if level else "-DNAME(f)=f", "atomics_c.c"]
compiled["vectors_c"] = ["-O3", "-DNAME(f)=f", "vectors_c.c"]
programs = {"words": (["12"], (here / "programs/words.c").read_text()), "calls": (["one", "two"], ""),
            "format": ([], "1 2 3,4;5x 77 end word"),
            "numbers": ([], "3.5 -1.25 1e3 2.5 0.1 7 -0 1e-3 0x1p4 12.75 stop 6.5"),
            "jumps": ([], ""), "exits": ([], ""), "signals": ([], ""),
            "mathlib": ([], "")}   # their arguments and their input
with_libm = {"mathlib"}   # linked with libm/*.s on both machines
levels = "O0", "O2"
for name in programs:
    for level in levels:
        compiled[f"programs/{name}_{level}"] = ["-" + level, *(["-fno-builtin"] if name in ("numbers", "mathlib") else []),
                                                f"programs/{name}.c"]
sources = [here / f"{n}.s"
           for n in ("hand", "rotate", "tables", "signed", "wide", "narrow", "bind_a", "bind_b", "statics", "pointers",
                     "strings", "small", "parity", "floats", "atomics", *(c for c in compiled if "/" not in c))]


def x86arm(files, out):
    return subprocess.run([here.parent / "x86arm", *files, "-o", out], capture_output=True, text=True)


def refused(f, d):
    r = x86arm(sorted(f.glob("*.s")) if f.is_dir() else [f], os.path.join(d, f.stem + ".out"))
    return f.stem, r.returncode == 1 and (f.name in r.stderr or "caller" in r.stderr), r.stderr.strip()


def close_to_python(output):
    """Lines `f(x) = y` and `f(x, y) = z` of mathlib whose result is not within 4 units of the last place of Python's, or,
    for the Bessel functions, which Python does not have, of an integral for J and the Wronskian for Y."""
    def key(v, f):   # the bits of v as a number of that format, in the order of the numbers
        u, = struct.unpack("<Q" if f == "d" else "<I", struct.pack("<" + f, v))
        return -(u & (1 << (63 if f == "d" else 31)) - 1) if u >> (63 if f == "d" else 31) else u

    def as_float(v):
        try:
            return struct.unpack("<f", struct.pack("<f", v))[0]
        except OverflowError:
            return math.copysign(math.inf, v)

    def bessel_j(n, x):   # (1/2pi) of the integral of cos(n t - x sin t) over a period: the trapezoid is exact in the limit
        return sum(math.cos(n * t - x * math.sin(t)) for t in (2 * math.pi * k / 1024 for k in range(1024))) / 1024

    doubles = ("sin cos tan asin acos atan sinh cosh tanh asinh acosh atanh exp exp2 expm1 log log2 log10 log1p cbrt erf erfc "
               "tgamma lgamma j0 j1 y0 y1 atan2 pow hypot jn yn").split()
    wrong, bessel = [], {}
    for line in output.splitlines():
        m = re.fullmatch(r"(\w+)\((-?\d+|[^,)]*)(?:, ([^)]*))?\) = (\S+)", line)
        if not m:
            continue
        name, x, y, z = m.groups()
        name, f = (name[:-1], "f") if name.endswith("f") and name[:-1] in doubles else (name, "d")   # erff is erf of floats
        order = int(x) if y is not None and re.fullmatch(r"-?\d+", x) else None   # jn(n, x)
        if order is not None:
            x, y = y, None
        x, z = (float.fromhex(v.replace("-nan", "nan")) for v in (x, z))
        if y is not None:
            y = float.fromhex(y.replace("-nan", "nan"))
        if name in ("j0", "j1", "y0", "y1", "jn", "yn"):
            bessel[name[0], int(name[1]) if order is None else order, x, f] = z
            continue
        try:
            want = getattr(math, {"tgamma": "gamma"}.get(name, name))(x) if y is None else getattr(math, name)(x, y)
        except (ValueError, OverflowError):
            if math.isfinite(z):
                wrong.append(line + ": Python refuses it")
            continue
        if f == "f":   # rounded to a float, as the function of floats gives one
            want = as_float(want)
        if math.isnan(z) or math.isnan(want) or math.isinf(z) or math.isinf(want):
            if not (math.isnan(z) and math.isnan(want) or z == want):
                wrong.append(f"{line}, Python {want.hex()}")
        elif abs(key(z, f) - key(want, f)) > 4 and not (name == "lgamma" and abs(z - want) < 1e-15):
            wrong.append(f"{line}, Python {want.hex()}")   # Python's lgamma loses its last digits near its zeros 1 and 2
    for (kind, n, x, f), z in bessel.items():
        if not (math.isfinite(z) and abs(x) <= 200):
            continue
        if kind == "j":
            want = bessel_j(n, x)
            if f == "f":
                want = as_float(want)
            if abs(z - want) > (1e-13 if f == "d" else 1e-6) * max(1, abs(want)):
                wrong.append(f"{kind}{n}({x.hex()}) = {z.hex()}, the integral gives {want.hex()}")
        else:
            j, j1, y1 = bessel.get(("j", n, x, f)), bessel.get(("j", n + 1, x, f)), bessel.get(("y", n + 1, x, f))
            if x > 0 and None not in (j, j1, y1) and math.isfinite(j1) and math.isfinite(y1):
                w = j1 * z - j * y1   # J(n+1) Y(n) - J(n) Y(n+1) = 2 / (pi x)
                if abs(w - 2 / (math.pi * x)) > (1e-9 if f == "d" else 1e-4) * 2 / (math.pi * x):
                    wrong.append(f"{kind}{n}({x.hex()}) = {z.hex()}: the Wronskian with J gives {w:.17g}, not {2 / (math.pi * x):.17g}")
    return wrong[:3] if wrong else []


checked = {"mathlib": close_to_python}   # what else has to hold of the output on x86-64


def program(name, level, d):
    """What differs between the machines, for each way to link."""
    s, base, (args, text) = here / f"programs/{name}_{level}.s", f"{d}/{name}_{level}", programs[name]
    files = [s, *(libm if name in with_libm else [])]

    def run(command):
        r = subprocess.run([*command, *args], input=text, capture_output=True, text=True, timeout=60, cwd=tempfile.mkdtemp(dir=d),
                           env={**os.environ, "X86ARM_TEST": "yes", "QEMU_LD_PREFIX": "/usr/aarch64-linux-gnu"})
        return r.stdout, r.stderr, r.returncode
    subprocess.run([CC_X86, "-o", base + "_x86", *files, "-z", "noexecstack", "-lm"], check=True)
    r = x86arm(files, base + "_arm.s")
    if r.returncode:
        return ["not translated: " + r.stderr]
    want = run([*RUN_X86, base + "_x86"])
    wrong = [] if want[0] else ["prints nothing on x86-64"]
    if name in checked:
        wrong += checked[name](want[0])
    for link in "-static", "-no-pie", "-DX86_STACK_AT=0x10000000":   # the last has the program's stack below the other one
        subprocess.run([CC_ARM, "-O1", *(["-static"] if link[1] == "D" else []), link, "-o", base + link, base + "_arm.s", *runtime, "-lm"], check=True)
        got = run([*RUN_ARM, base + link])
        if name == "signals" and RUN_ARM == ["qemu-aarch64"] and got == want:
            # else a signal comes only between the blocks of instructions that qemu translates at once
            got = run([*RUN_ARM, "-one-insn-per-tb", base + link])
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
        flags = [f for f in FLAGS if not re.search("floats|numbers|vectors|mathlib", name) or f != "-mgeneral-regs-only"]
        subprocess.run([CC_X86, *flags, "-o", name + ".s", *options], check=True, cwd=here)
runtime = [*sorted((here.parent / "runtime").glob("*.s")), *sorted((here.parent / "runtime").glob("*.c"))]
libm = sorted((here.parent / "libm").glob("*.s"))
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
