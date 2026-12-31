#!/usr/bin/env python3
"""tests/run_lua.py: does the Lua interpreter work the same after translation? A test, not a proof.

Downloads the release 5.4.8 of Lua and its test suite, checks their SHA-256, compiles the interpreter with -O2, translates
it along with libm/, musl's math, and runs the test suite (all.lua, in its portable form `_port=true`) with the original
on x86-64 and with the translation under qemu. Both have to pass it and print the same, apart from times, the seeds of
random numbers, which the suite draws itself, and what depends on them.

  python3 tests/run_lua.py [--source lua-5.4.8.tar.gz] [--tests lua-5.4.8-tests.tar.gz] [--levels O2,O0]

Needs what tests/run.py needs, and the net if there is no --source. The interpreter is compiled for POSIX without
dlopen and readline (-DLUA_USE_POSIX), and with -fno-builtin-fmod -fno-builtin-fmodf: without that gcc computes fmod with
the x87 unit, which is not translated."""
import argparse, concurrent.futures, hashlib, io, os, pathlib, re, shutil, subprocess, sys, tarfile, tempfile, time
import urllib.request

here = pathlib.Path(__file__).resolve().parent
SOURCE = ("https://www.lua.org/ftp/lua-5.4.8.tar.gz", "4f18ddae154e793e46eeab727c59ef1c0c0c2b744e7b94219710d76f530629ae")
TESTS = ("https://www.lua.org/tests/lua-5.4.8-tests.tar.gz", "9581d5a7c39ffbf29b8ccde2709083c380f7bbddbd968dcb15712d2f2e33f4e5")
env = os.environ.get
CC_X86, CC_ARM = env("CC_X86", "x86_64-linux-gnu-gcc"), env("CC_ARM", "aarch64-linux-gnu-gcc")
RUN_X86, RUN_ARM = env("RUN_X86", "").split(), env("RUN_ARM", "qemu-aarch64").split()
FLAGS = ("-S -std=gnu99 -fpie -fcf-protection=none -fno-asynchronous-unwind-tables -fno-stack-protector "
         "-fno-builtin-fmod -fno-builtin-fmodf -DLUA_COMPAT_5_3 -DLUA_USE_POSIX").split()
# lines that differ from run to run: times, seeds, the random tests, which run for a given time, and a random number
NOISE = re.compile(r"random seeds|random range in|msec|time:|wall time|test done on|time difference|memory|short-circuit optimizations \(")

options = argparse.ArgumentParser(description="Lua, before and after translation")
options.add_argument("--source", help="the archive lua-5.4.8.tar.gz, instead of a download")
options.add_argument("--tests", help="the archive lua-5.4.8-tests.tar.gz, instead of a download")
options.add_argument("--levels", default="O2")
options = options.parse_args()


def archive(given, url, sha256):
    if given:
        data = pathlib.Path(given).read_bytes()
    else:
        try:
            data = urllib.request.urlopen(url, timeout=60).read()
        except OSError as e:
            sys.exit(f"{url}: {e}; --source and --tests take archives")
    if hashlib.sha256(data).hexdigest() != sha256:
        sys.exit(f"this is not {url.rsplit('/', 1)[1]}: another SHA-256")
    return data


def check(command, **more):
    r = subprocess.run(command, capture_output=True, text=True, **more)
    if r.returncode:
        raise RuntimeError(f"{command[0]}: {r.stderr[-1500:]}")


def build(source, d, level, pool):
    """The interpreter for both machines, in d/level/x86/lua and d/level/arm/lua."""
    b = d / level
    for part in "s", "x86", "arm":
        (b / part).mkdir(parents=True)
    sources = [c for c in sorted((source / "src").glob("*.c")) if c.name != "luac.c"]
    files = [b / "s" / (c.stem + ".s") for c in sources]
    list(pool.map(lambda j: check([CC_X86, *FLAGS, "-" + level, "-o", j[1], j[0]]), zip(sources, files)))
    check([CC_X86, "-z", "noexecstack", "-o", b / "x86" / "lua", *files, *libm, "-lm"])
    check([here.parent / "x86arm", *files, *libm, "-o", b / "arm" / "lua.s"])
    check([CC_ARM, "-O1", "-static", "-o", b / "arm" / "lua", b / "arm" / "lua.s", *runtime, "-lm"])


def run(d, tests, level, machine):
    """The test suite, in a copy of its folder of its own: status, output and time."""
    w = d / level / (machine + "-tests")
    shutil.copytree(tests, w)
    started = time.time()
    r = subprocess.run([*(RUN_X86 if machine == "x86" else RUN_ARM), d / level / machine / "lua", "-e", "_port=true", "all.lua"],
                       cwd=w, capture_output=True, text=True, timeout=1800)
    return r.returncode, r.stdout + r.stderr, time.time() - started


started = time.time()
runtime = [*sorted((here.parent / "runtime").glob("*.s")), *sorted((here.parent / "runtime").glob("*.c"))]
libm = sorted((here.parent / "libm").glob("*.s"))
wrong = 0
with tempfile.TemporaryDirectory() as d, concurrent.futures.ThreadPoolExecutor(os.cpu_count()) as pool:
    d = pathlib.Path(d)
    for given, (url, sha256) in (options.source, SOURCE), (options.tests, TESTS):
        with tarfile.open(fileobj=io.BytesIO(archive(given, url, sha256))) as t:
            t.extractall(d, filter="data")
    source, tests = d / "lua-5.4.8", d / "lua-5.4.8-tests"
    levels = options.levels.split(",")
    for level in levels:
        build(source, d, level, pool)
    print(f"Lua 5.4.8 with libm/, translated for {', '.join('-' + l for l in levels)}, in {time.time() - started:.0f} seconds", flush=True)
    for level in levels:
        x, a = pool.map(lambda m: run(d, tests, level, m), ("x86", "arm"))
        lines = [[l for l in out.splitlines() if not NOISE.search(l)] for out in (x[1], a[1])]
        differ = [(u, v) for u, v in zip(*lines) if u != v]
        if x[0] or a[0] or "final OK" not in x[1] or "final OK" not in a[1] or lines[0] != lines[1]:
            wrong += 1
            print(f"-{level}: DIFFERENT OR FAILED: status {x[0]} and {a[0]}, first difference {differ[:1]}, "
                  f"last lines {x[1].strip().splitlines()[-1:]} and {a[1].strip().splitlines()[-1:]}")
        else:
            print(f"-{level}: the test suite passes on both machines, with the same output apart from times: "
                  f"{x[2]:.0f} seconds on x86-64, {a[2]:.0f} under {RUN_ARM[0] if RUN_ARM else 'the processor'}")
print(f"{'all the same' if not wrong else f'{wrong} WRONG'}, {time.time() - started:.0f} seconds")
sys.exit(1 if wrong else 0)
