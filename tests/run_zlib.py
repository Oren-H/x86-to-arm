#!/usr/bin/env python3
"""tests/run_zlib.py: does the compression library zlib work the same after translation? A test, not a proof.

Downloads the release 1.3.1 of zlib, checks its SHA-256, compiles it with -O0, -O2, -O3 and -Os together with each of four
programs, translates that, and runs both versions. They have to agree on what they print, on the files that they write and
on their exit status. The programs are zlib's own tests, `example`, `infcover` and `minigzip`, and run_zlib.c, which goes
through formats, levels, damaged data and larger amounts. What `run_zlib round` and `minigzip` compress is also given to
Python's zlib, which is not a translation.

  python3 tests/run_zlib.py [--source zlib-1.3.1.tar.gz] [--levels O2,Os] [--vectors]

With --vectors gcc may use the vector registers.
Needs what tests/run.py needs, and the net if there is no --source."""
import argparse, concurrent.futures, hashlib, io, os, pathlib, random, re, subprocess, sys, tarfile, tempfile, time, zlib
import urllib.request

here = pathlib.Path(__file__).resolve().parent
URLS = ("https://github.com/madler/zlib/releases/download/v1.3.1/zlib-1.3.1.tar.gz",
        "https://zlib.net/fossils/zlib-1.3.1.tar.gz")
SHA256 = "9a93b2b7dfdac77ceba5a558a580e74667dd6fede4585b91eefb60f03b72df23"
env = os.environ.get
CC_X86, CC_ARM = env("CC_X86", "x86_64-linux-gnu-gcc"), env("CC_ARM", "aarch64-linux-gnu-gcc")
RUN_X86, RUN_ARM = env("RUN_X86", "").split(), env("RUN_ARM", "qemu-aarch64").split()
FLAGS = ("-S -fpie -mgeneral-regs-only -fcf-protection=none -fno-asynchronous-unwind-tables -fno-stack-protector "
         "-DHAVE_UNISTD_H -DHAVE_STDARG_H").split()

options = argparse.ArgumentParser(description="zlib, before and after translation")
options.add_argument("--source", help="the archive zlib-1.3.1.tar.gz, instead of a download")
options.add_argument("--levels", default="O0,O2,O3,Os")
options.add_argument("--vectors", action="store_true", help="let gcc use the vector registers")
options = options.parse_args()
if options.vectors:
    FLAGS.remove("-mgeneral-regs-only")


def archive():
    if options.source:
        data = pathlib.Path(options.source).read_bytes()
    else:
        for url in URLS:
            try:
                data = urllib.request.urlopen(url, timeout=60).read()
                break
            except OSError as e:
                print(f"{url}: {e}", file=sys.stderr)
        else:
            sys.exit("zlib cannot be downloaded; --source takes an archive")
    if hashlib.sha256(data).hexdigest() != SHA256:
        sys.exit("this is not the release 1.3.1 of zlib: another SHA-256")
    return data


def inputs(source, d):
    """Files of different kinds, the same in every run."""
    r = random.Random(1)
    text = (source / "deflate.c").read_bytes()
    files = {"empty": b"", "one": b"x", "short": b"hello, hello, hello!", "text": text, "changes": (source / "ChangeLog").read_bytes(),
             "pdf": (source / "zlib.3.pdf").read_bytes(), "zeros": bytes(1000000), "noise": r.randbytes(300000),
             "bytes": bytes(range(256)) * 40, "few": bytes(r.choices(b"ab\0\xff", (90, 5, 4, 1), k=200000)),
             "mixed": b"".join(r.choice((r.randbytes(r.randrange(3000)), text[(a := r.randrange(len(text))):a + r.randrange(9000)],
                                         bytes([r.randrange(256)]) * r.randrange(70000))) for _ in range(60))}
    (d / "in").mkdir()
    for name, data in files.items():
        (d / "in" / name).write_bytes(data)
    return files


def check(command, **more):
    r = subprocess.run(command, capture_output=True, text=True, **more)
    if r.returncode:
        raise RuntimeError(f"{command[0]}: {r.stderr[-1000:]}")


def build(source, d, level, name, c):
    """The program `name` with all of zlib, for both machines, in d/level/x86 and d/level/arm."""
    b = d / level
    files = [b / "s" / (f.stem + ".s") for f in library] + [b / "s" / (name + ".s")]
    check([CC_X86, *FLAGS, "-" + level, "-I", source, "-o", files[-1], c])
    check([CC_X86, "-z", "noexecstack", "-o", b / "x86" / name, *files])
    check([here.parent / "x86arm", *files, "-o", b / "arm" / (name + ".s")])
    check([CC_ARM, "-O1", "-static", "-o", b / "arm" / name, b / "arm" / (name + ".s"), *runtime])


def run(d, level, machine, name, args, data, damaged):
    """Runs it in a folder of its own: output, messages, status, and the files that it leaves."""
    with tempfile.TemporaryDirectory(dir=d) as w:
        w = pathlib.Path(w)
        os.link(d / level / machine / name, w / name)   # both by the same name, as it is in their messages
        os.symlink(d / "in", w / "in")
        if damaged is not None:
            (w / "file.gz").write_bytes(damaged)
        r = subprocess.run([*(RUN_X86 if machine == "x86" else RUN_ARM), "./" + name, *args], input=data, cwd=w,
                           capture_output=True, timeout=600)
        return r.returncode, r.stdout, r.stderr, {f.name: f.read_bytes() for f in w.iterdir() if f.name not in (name, "in")}


def unpacks(data, bits, want):
    """Does Python's zlib find the input again?"""
    z = zlib.decompressobj(bits)
    return z.decompress(data) + z.flush() == want and z.eof and not z.unused_data


def verdict(name, args, data, x, a, files):
    """What is wrong, for the results x on x86-64 and a on AArch64."""
    parts = "status", "output", "messages", "files"
    differ = [p for p, u, v in zip(parts, x, a) if u != v]
    if differ:
        return f"DIFFERENT {', '.join(differ)}: status {x[0]} and {a[0]}, messages {x[2][-150:]!r} and {a[2][-150:]!r}"
    status, out, messages, _ = a
    if name != "minigzip":
        if status:
            return f"status {status} on both machines: {messages[-200:]!r}"
    if args[:1] == ["rest"] and b"WRONG" in out:
        return "WRONG on both machines"
    if args[:1] == ["round"]:
        want, at, seen = files[args[1][3:]], 0, 0
        for line in messages.decode().splitlines()[:-1]:
            r, bits, _, size = map(int, line.split()[:4])
            if r == 0:
                if not unpacks(out[at:at + size], bits, want):
                    return f"Python does not unpack the result of: {line}"
                at += size
                seen += 1
        if at != len(out) or seen != 46:
            return f"{seen} results, {at} of {len(out)} bytes"
    if name == "minigzip" and data is not None and "-d" not in args and not unpacks(out, 31, data):
        return "Python does not unpack the result"
    return None


started = time.time()
runtime = [*sorted((here.parent / "runtime").glob("*.s")), *sorted((here.parent / "runtime").glob("*.c"))]
wrong = 0
with tempfile.TemporaryDirectory() as d, concurrent.futures.ThreadPoolExecutor(os.cpu_count()) as pool:
    d = pathlib.Path(d)
    with tarfile.open(fileobj=io.BytesIO(archive())) as t:
        t.extractall(d, filter="data")
    source = d / "zlib-1.3.1"
    files = inputs(source, d)
    library = sorted(source.glob("*.c"))
    programs = {**{n: source / "test" / (n + ".c") for n in ("example", "infcover", "minigzip")}, "run_zlib": here / "run_zlib.c"}
    levels = options.levels.split(",")
    for level in levels:
        for part in "s", "x86", "arm":
            (d / level / part).mkdir(parents=True)
    check([here.parent / "x86arm", source / "../in/empty", "-o", d / "nothing"])   # builds it, once
    list(pool.map(lambda j: check([CC_X86, *FLAGS, "-" + j[0], "-o", d / j[0] / "s" / (j[1].stem + ".s"), j[1]]),
                  [(l, f) for l in levels for f in library]))
    list(pool.map(lambda j: build(source, d, *j), [(l, n, c) for l in levels for n, c in programs.items()]))
    print(f"zlib 1.3.1 with {len(programs)} programs, translated for {', '.join('-' + l for l in levels)}{' with vectors' * options.vectors}", flush=True)

    r, gz = random.Random(2), zlib.compressobj(6, zlib.DEFLATED, 31)
    gz = gz.compress(files["text"]) + gz.flush()
    bad = [gz[:r.randrange(len(gz))] for _ in range(4)]
    for _ in range(8):
        b = bytearray(gz)
        b[r.randrange(len(gz))] ^= 1 << r.randrange(8)
        bad.append(bytes(b))
    tests = {"zlib's test program example": [("example", [], None, None)],
             "zlib's test program infcover": [("infcover", [], None, None)],
             "zlib's test program minigzip": [("minigzip", o, i, None) for i in files.values() for o in ([], ["-1"], ["-9"], ["-r"])]
             + [("minigzip", ["-d"], z, None) for z in (gz, gz + gz, gz + b"junk", files["text"], b"")],
             "minigzip with damaged files": [("minigzip", ["-d", "file.gz"], None, z) for z in bad],
             "round trips, 23 settings a file, with and without flushes": [("run_zlib", ["round", "in/" + n], None, None) for n in files],
             "damaged data": [("run_zlib", ["damage", "in/" + n, k], None, None) for n, k in
                              (("short", "1500"), ("bytes", "1000"), ("text", "250"), ("pdf", "400"))],
             "the other functions": [("run_zlib", ["rest", "in/" + n], None, None) for n in ("short", "bytes", "text", "mixed", "few")],
             "32 million bytes": [("run_zlib", ["big", "32"], None, None)],
             "checksums": [("run_zlib", ["sums"], None, None)]}
    jobs = {(what, level, i): [pool.submit(run, d, level, m, *test) for m in ("x86", "arm")]
            for what, list_ in tests.items() for level in levels for i, test in enumerate(list_)}
    errors = set()
    for what, list_ in tests.items():
        for level in levels:
            bad = []
            for i, test in enumerate(list_):
                x, a = (j.result() for j in jobs[what, level, i])
                message = verdict(*test[:3], x, a, files)
                if message:
                    bad.append(f"{' '.join(test[1])}: {message}")
                if test[1][:1] == ["damage"]:
                    errors.update(re.findall(rb": -3 (.*?) at ", x[1]))
            wrong += len(bad)
            print(f"{what} -{level}: " + (f"{len(list_)} runs, the same on both machines" if not bad else "; ".join(bad[:3])), flush=True)
    print(f"the damaged data led to {len(errors)} different error messages of zlib")
print(f"{'all the same' if not wrong else f'{wrong} WRONG'}, {time.time() - started:.0f} seconds")
sys.exit(1 if wrong else 0)
