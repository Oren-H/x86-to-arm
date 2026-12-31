#!/usr/bin/env python3
"""tests/mutate_runtime.py [-v] [FILE ...]: would the tests notice a bug in the runtime, of which no theorem speaks?

Makes one small change at a time to the files of runtime/, or to those named (such as x86_setjmp.s). In the .s files it
leaves out each instruction in turn, one of a macro in all uses of the macro; in x86_library.c it does each replacement of
the list `changes`, and stops if the source no longer has the text of one. The programs of tests/run.py, translated once,
are linked with the changed runtime, with and without -static and with its stack at another place, and run under qemu, one after the other until one does not do
the same as on x86-64: then the change is noticed. Prints the changes that no program noticed, with -v the others too, and
ends with 0 if these are the ones in `harmless`, whose difference no program can show, here at least. A quarter of an hour.

A changed runtime can call `kill` or `unlink` with anything. So every program, also without a change, runs in namespaces
of its own (`unshare`: processes, mounts, network, IPC), where it sees no process of the machine, on a file system that can
only be read, apart from an empty /tmp of its own, with at most 30 processes, and, for root, as a user that nobody else is.
Without that nothing is run.

Needs what tests/run.py needs, and unshare, setpriv and prlimit of util-linux. CC_X86 and CC_ARM as there; JOBS is how many
changes are tried at the same time, 2 if it is not set."""
import concurrent.futures, itertools, os, pathlib, re, subprocess, sys, tempfile, time

here = pathlib.Path(__file__).resolve().parent
# run.py does its work when it is imported; its first part are the definitions: the programs and how to translate them
definitions, rest = (here / "run.py").read_text().split('\nif "--compile" in sys.argv:')
run_py = {"__file__": str(here / "run.py"), "__name__": "run"}
exec(compile(definitions, "run.py", "exec"), run_py)
CC_X86, CC_ARM, RUN_ARM, programs = (run_py[n] for n in ("CC_X86", "CC_ARM", "RUN_ARM", "programs"))
sources, x86arm = run_py["sources"], run_py["x86arm"]
low = "-DX86_STACK_AT=0x10000000"   # the stack of the program below the other one, as on Linux and not under qemu
links = "-static", "-no-pie", low   # as run.py links the programs
libm = sorted((here.parent / "libm").glob("*.s"))
files = {f.name: f for f in sorted((here.parent / "runtime").iterdir()) if f.suffix in (".s", ".c")}

# In x86_library.c: a text that is there once, and what comes in its place.
changes = [
    # qsort and bsearch
    ("(void *)((stack - 8) & -16ul)", "(void *)(stack & -16ul)"),
    ("(void *)((stack - 8) & -16ul)", "(void *)(stack - 8)"),
    ("(uint64_t)a, (uint64_t)b}", "(uint64_t)b, (uint64_t)a}"),
    ("size_t mid = low + (n - low) / 2;", "size_t mid = low;"),
    ("low = mid + 1;", "low = mid + 2;"),
    ("if (r < 0) n = mid;", "if (r < 0) n = mid - 1;"),
    # open
    ("{040000, O_DIRECT}, ", "{040000, 0}, "),
    ("{0100000, 0400000 /* O_LARGEFILE */}", "{0100000, 0}"),
    ("{0200000, O_DIRECTORY}", "{0200000, 0}"),
    ("{0400000, O_NOFOLLOW}", "{0400000, 0}"),
    ("flags & ~0740000", "flags"),
    ("open(path, f, mode)", "open(path, f, 0)"),
    # x86_longjmp_fail
    ("  if (write(2, message, sizeof message - 1) < 0) { /* nothing to be done */ }\n", ""),
    ("write(2, message, sizeof message - 1)", "write(1, message, sizeof message - 1)"),
    ("write(2, message, sizeof message - 1)", "write(2, message, sizeof message)"),
    ("\n  abort();\n", "\n"),
    ("\n  abort();\n", "\n  _exit(1);\n"),
    # relay
    ("char stack[1 << 18]", "char stack[1 << 11]"),
    ("_Alignas(16) char stack[1 << 18]", "static _Alignas(16) char stack[1 << 18]"),
    ("handlers[sig];\n  (void)context;", "handlers[SIGUSR1];\n  (void)context;"),
    ("if (h) x86_call", "if (!h) x86_call"),
    ("if (h) x86_call", "x86_call"),
    ("x86_call((void *)h, stack + sizeof stack,", "x86_call((void *)h, stack + sizeof stack - 8,"),
    ("{(uint64_t)sig, (uint64_t)info, 0}", "{0, (uint64_t)info, 0}"),
    ("{(uint64_t)sig, (uint64_t)info, 0}", "{(uint64_t)sig, 0, 0}"),
    ("{(uint64_t)sig, (uint64_t)info, 0}", "{(uint64_t)sig, (uint64_t)info, (uint64_t)context}"),
    # x86_sigaction
    ("  if (sig < 1 || sig > 64) { errno = EINVAL; return -1; }\n", ""),
    ("if (sig < 1 || sig > 64) { errno = EINVAL; return -1; }", "if (sig < 1 || sig > 64) return -1;"),
    ("if (sig < 1 || sig > 64) { errno = EINVAL; return -1; }", "if (sig < 1 || sig > 64) { errno = EINVAL; return 0; }"),
    ("if (sig < 1 || sig > 64) { errno = EINVAL; return -1; }", "if (sig < 0 || sig > 64) { errno = EINVAL; return -1; }"),
    ("if (sig < 1 || sig > 64) { errno = EINVAL; return -1; }", "if (sig < 1 || sig > 65) { errno = EINVAL; return -1; }"),
    ("if (sig < 1 || sig > 64) { errno = EINVAL; return -1; }", "if (sig < 1 || sig > 63) { errno = EINVAL; return -1; }"),
    ("if (act && act->sa_handler != SIG_DFL && ", "if (act->sa_handler != SIG_DFL && "),
    ("act->sa_handler != SIG_DFL && act->sa_handler != SIG_IGN", "act->sa_handler != SIG_IGN"),
    ("act->sa_handler != SIG_DFL && act->sa_handler != SIG_IGN", "act->sa_handler != SIG_DFL"),
    ("    mine = *act;\n", "    mine = (struct sigaction){.sa_flags = act->sa_flags};\n"),
    ("    mine = *act;\n", "    mine = *act; mine.sa_flags = 0;\n"),
    ("    mine.sa_sigaction = relay;\n", ""),
    ("    mine.sa_flags |= SA_SIGINFO;\n", ""),
    ("    a = &mine;\n", ""),
    ("*was)(int, siginfo_t *, void *) = handlers[sig]", "*was)(int, siginfo_t *, void *) = 0"),
    ("was_flags = flags[sig]", "was_flags = 0"),
    ("was_set = set[sig]", "was_set = 0"),
    ("was_set = set[sig]", "was_set = 1"),
    ("if (act) { handlers[sig] = a == &mine ? act->sa_sigaction : 0; ", "if (act) { handlers[sig] = act->sa_sigaction; "),
    ("if (act) { handlers[sig] = a == &mine ? act->sa_sigaction : 0; ", "if (act) { "),
    ("if (act) { handlers[sig] = ", "if (act) { if (a == &mine) handlers[sig] = "),
    (" flags[sig] = act->sa_flags;", ""),
    (" set[sig] = 1;", ""),
    ("if (act) { handlers", "{ if (!act) act = &(struct sigaction){0}; handlers"),
    ("if (sigaction(sig, a, &before)) {", "if (!sigaction(sig, a, &before)) {"),
    ("if (sigaction(sig, a, &before)) {", "if (sigaction(sig, a, &before), 0) {"),
    (" handlers[sig] = was; flags", " flags"),
    (" flags[sig] = was_flags;", ""),
    (" set[sig] = was_set;", ""),
    ("set[sig] = was_set; return -1;", "set[sig] = was_set; return 0;"),
    ("  if (old) {\n", "  {\n"),
    ("    *old = before;\n", ""),
    ("    if (before.sa_sigaction == relay) old->sa_sigaction = was;\n", ""),
    ("    if (before.sa_sigaction == relay) old->sa_sigaction = was;\n", "    old->sa_sigaction = was;\n"),
    ("if (before.sa_sigaction == relay || (before.sa_handler == SIG_DFL && was)) old->sa_flags", "old->sa_flags"),
    ("if (before.sa_sigaction == relay || (before.sa_handler == SIG_DFL && was)) ", "if (before.sa_sigaction == relay) "),
    ("if (before.sa_sigaction == relay || (before.sa_handler == SIG_DFL && was)) ", "if (before.sa_handler == SIG_DFL && was) "),
    ("(before.sa_handler == SIG_DFL && was)", "before.sa_handler == SIG_DFL"),
    ("(before.sa_handler == SIG_DFL && was)", "was"),
    ("old->sa_flags = was_flags;", ";"),
    ("    if (was_set) old->sa_flags |= 0x04000000;\n", ""),
    ("if (was_set) old->sa_flags |= 0x04000000;", "old->sa_flags |= 0x04000000;"),
    # x86_signal
    ("  if (sig < 1 || sig > 64 || handler == SIG_ERR) { errno = EINVAL; return SIG_ERR; }\n", ""),
    ("if (sig < 1 || sig > 64 || handler == SIG_ERR) { errno = EINVAL; return SIG_ERR; }",
     "if (sig < 1 || sig > 64) { errno = EINVAL; return SIG_ERR; }"),
    ("if (sig < 1 || sig > 64 || handler == SIG_ERR) { errno = EINVAL; return SIG_ERR; }",
     "if (sig < 1 || sig > 64 || handler == SIG_ERR) return SIG_ERR;"),
    ("if (sig < 1 || sig > 64 || handler == SIG_ERR) { errno = EINVAL; return SIG_ERR; }",
     "if (sig < 1 || sig > 64 || handler == SIG_ERR) { errno = EINVAL; return 0; }"),
    ("  sa.sa_handler = (void (*)(int))handler;\n", "  sa.sa_handler = SIG_DFL;\n"),
    ("sa.sa_flags = SA_RESTART;", "sa.sa_flags = 0;"),
    ("sa.sa_flags = SA_RESTART;", "sa.sa_flags = SA_RESTART | SA_NODEFER;"),
    ("sa.sa_flags = SA_RESTART;", "sa.sa_flags = SA_RESTART | SA_RESETHAND;"),
    ("  sigemptyset(&sa.sa_mask);\n", "  sigfillset(&sa.sa_mask);\n"),
    ("  sigaddset(&sa.sa_mask, sig);\n", ""),
    ("if (x86_sigaction(sig, &sa, &old) < 0) return SIG_ERR;", "x86_sigaction(sig, &sa, &old);"),
    ("return (void *)old.sa_handler;", "return 0;"),
    # atexit and its kin
    ("top = (stack - 8) & -16ul;", "top = stack - 8;"),
    ("top > (uint64_t)x86_stack_low && ", ""),
    (" && top <= (uint64_t)x86_stack_high", ""),
    ("  leave_from(stack);\n  exit(status);", "  exit(status);"),
    ("  leave_from(stack);\n  exit(status);", "  leave_from(stack);\n  exit(0);"),
    ("  leave_from(stack);\n  quick_exit(status);", "  quick_exit(status);"),
    ("  leave_from(stack);\n  quick_exit(status);", "  leave_from(stack);\n  quick_exit(0);"),
    ("  leave_from(stack);\n  quick_exit(status);", "  leave_from(stack);\n  exit(status);"),
    ("char *top = x86_exit_stack,", "char *top = 0,"),
    ("char *top = x86_exit_stack,", "char *top = x86_stack_high,"),
    ("size_t size = 8 << 20,", "size_t size = 1 << 14,"),
    (" || mprotect(room, guard, PROT_NONE)", ""),
    ("top = room + guard + size;", "top = room + guard + size - 8;"),
    ("uint64_t s = (uint32_t)status;", "uint64_t s = 0;"),
    ("h->status_first ? ", "!h->status_first ? "),
    ("(uint64_t[6]){s, h->arg}", "(uint64_t[6]){s}"),
    ("(uint64_t[6]){h->arg, s}", "(uint64_t[6]){0, s}"),
    ("(uint64_t[6]){h->arg, s}", "(uint64_t[6]){h->arg}"),
    ("  if (room) munmap(room, guard + size);\n", ""),
    ("library_on_exit(f ? at_exit_relay : 0, h)", "library_on_exit(at_exit_relay, h)"),
    ("  if (!f) return library_cxa_atexit(0, 0, 0);\n", ""),
    ("x86_atexit(void *f) { return x86_cxa_atexit(f, 0); }", "x86_atexit(void *f) { return 0; }"),
    ("  quick = h->next;\n", ""),
    ("f ? quick_relay : 0", "quick_relay"),
    ("  h->next = quick;\n", ""),
    ("  quick = h;\n", ""),
]

# The changes that no program can notice here, as they are printed below, without the line, and why
frame = "nothing here uses the frame pointer"
other_library = "sigprocmask of this glibc happens to leave the register alone, though it need not"
rest = "Linux has 8 bytes of the mask and nothing reads the others"
same_flags = "flags[sig] is always what the kernel has, but for SA_SIGINFO with a handler"
harmless = {
    # x86_call.s and x86_library.s
    "x86_call: mov x29, sp": frame,
    "x86_call: ldp x8, x9, [x10, #32]": "nothing that is called this way has a fifth argument",
    "enter: mov x29, sp": frame,
    "x86_library: mov x5, x9": "no function that the tests call has six arguments",
    # x86_setjmp.s
    "x86_sigsetjmp: cbz x17, 1f": "saves a mask that the 0 at 72 says is not there",
    "x86_sigsetjmp: mov x29, sp": frame,
    "x86_sigsetjmp: mov w0, #2": "sigprocmask does not look at it when there is no new mask",
    "x86_sigsetjmp: ldr x7, [sp, #16]": other_library,
    "x86_sigsetjmp: ldr x15, [x7, #48]": other_library,
    "x86_longjmp: mov x29, sp": frame,
    **{f"x86_longjmp: stp xzr, xzr, [x1, #{n}]": rest for n in range(16, 128, 16)},
    "x86_longjmp: ldp x7, x6, [sp, #16]": other_library,
    "x86_longjmp: ldp x29, x30, [sp], #160": "sp is loaded right after it, and x29 and x30 are not used",
    # x86_library.c
    "{0100000, 0400000 /* O_LARGEFILE */} -> {0100000, 0}": "the kernel sets it by itself on machines of 64 bits",
    "if (h) x86_call -> x86_call": "only a signal in the middle of x86_sigaction gets there without a handler",
    "{(uint64_t)sig, (uint64_t)info, 0} -> {(uint64_t)sig, (uint64_t)info, (uint64_t)context}":
        "x86-64 has a third argument, so the machines cannot be compared in this; the 0 is deliberate",
    "if (sig < 1 || sig > 64) { errno = EINVAL; return -1; } -> if (sig < 0 || sig > 64) { errno = EINVAL; return -1; }":
        "the library refuses 0 too",
    "if (sig < 1 || sig > 64) { errno = EINVAL; return -1; } -> if (sig < 1 || sig > 65) { errno = EINVAL; return -1; }":
        "the library refuses 65 too, and what is written behind the arrays is put back",
    "mine.sa_flags |= SA_SIGINFO; -> nothing": "only a handler that did not ask for the siginfo_t goes without",
    "if (act) { handlers[sig] = a == &mine ? act->sa_sigaction : 0; -> if (act) { handlers[sig] = act->sa_sigaction;":
        "SIG_IGN is stored, which no signal and no query looks up",
    "if (act) { handlers[sig] = -> if (act) { if (a == &mine) handlers[sig] =": "an old handler stays, but " + same_flags,
    "handlers[sig] = was; flags -> flags": "only signals that cannot have a handler fail, so nothing looks it up",
    "flags[sig] = was_flags; -> nothing": "only signals that cannot have a handler fail, and `was` is 0 for these",
    "if (before.sa_sigaction == relay || (before.sa_handler == SIG_DFL && was)) old->sa_flags -> old->sa_flags": same_flags,
    "(before.sa_handler == SIG_DFL && was) -> before.sa_handler == SIG_DFL": same_flags,
    "(before.sa_handler == SIG_DFL && was) -> was": same_flags,
    "|| mprotect(room, guard, PROT_NONE) -> nothing": "only a handler that needs more than 8 MB gets there",
    "if (room) munmap(room, guard + size); -> nothing": "the memory stays until the program ends, which is soon",
}


def changed(name):
    """The changes of a file: what each is called, and the text of the file with it."""
    text = files[name].read_text()
    if name.endswith(".c"):
        for old, new in changes if name == "x86_library.c" else []:
            if text.count(old) != 1:
                sys.exit(f"{name} has this {text.count(old)} times and not once, so `changes` is out of date: {old!r}")
            line = text[:text.index(old.strip())].count("\n") + 1
            yield f"{name}:{line}", " ".join(f"{old} -> {new.strip() or 'nothing'}".split()), text.replace(old, new)
        return
    lines, macros, function = text.splitlines(keepends=True), re.findall(r"\.macro (\w+)", text), ""
    for i, line in enumerate(lines):
        if m := re.match(r"\s*\.macro (\w+)|([A-Za-z_]\w*):", line):
            function = m[1] or m[2]
        m = re.fullmatch(r"(\s*(?:[\w\\]+:)?\s*)([^\s./][^/]*?)?(\s*(?://.*)?\n)", line)
        if not m:
            if not line.lstrip().startswith((".", "//")):
                sys.exit(f"{name}:{i + 1} is not understood: {line!r}")
        elif m[2] and m[2].split()[0] not in macros:   # the label, if there is one, stays
            yield f"{name}:{i + 1}", f"{function}: {m[2]}", "".join([*lines[:i], m[1] + m[3], *lines[i + 1:]])


# The shell is the first process of the namespace; as root it is out of reach for the program. The limit of processes counts
# all those of a user, so each run is another user: a change that forks without end must not make the run beside it fail.
root = os.geteuid() == 0
UNSHARE = ["unshare", *([] if root else ["--map-root-user"]), "--pid", "--fork", "--kill-child", "--mount-proc", "--net", "--ipc"]
INSIDE = """exec 3< "$1" && shift && mount -t tmpfs -o size=64m,mode=1777 none /tmp && cat <&3 > /tmp/program && exec 3<&- &&
chmod 755 /tmp/program && mount -o remount,ro,bind / && cd /tmp || { echo ISOLATION FAILED >&2; exit 125; }
""" + ('setpriv --reuid="$RUN_AS" --regid="$RUN_AS" --clear-groups ' if root else "") + """prlimit --core=0 --nproc=30 \\
--fsize=200000000 "$@"
status=$?
exit $status"""
users = itertools.count(1000000 + os.getpid() % 100000 * 10000)   # others for a second copy of this script at the same time


def isolated(program, command, text, seconds):
    """What a program prints, and its status, or None after so many seconds."""
    with tempfile.TemporaryFile() as out, tempfile.TemporaryFile() as err:   # not a pipe: a program can print without end
        try:
            r = subprocess.run([*UNSHARE, "sh", "-c", INSIDE, "sh", program, *command], input=text.encode(), stdout=out, stderr=err,
                               timeout=seconds, env={"PATH": os.environ["PATH"], "X86ARM_TEST": "yes",
                                                     "RUN_AS": str(next(users)), "QEMU_LD_PREFIX": "/usr/aarch64-linux-gnu"})
        except subprocess.TimeoutExpired:
            return None
        out.seek(0), err.seek(0)
        out, err = out.read(), err.read()
        if b"ISOLATION FAILED" in err or r.returncode and err.startswith((b"unshare: ", b"setpriv: ", b"prlimit: ")):
            sys.exit("cannot isolate a program, so nothing is run: " + err.decode())
        return out, err, r.returncode


def check_isolation():
    r = subprocess.run([*UNSHARE, "sh", "-c", INSIDE, "sh", "/bin/true", "sh", "-c", """echo $(ps -e -o pid= | wc -l) $$
        touch /tmp/x && echo tmp; for d in / /usr /var/tmp "$0"; do touch "$d/x86arm-isolation" 2> /dev/null && echo "wrote $d"; done
        kill -9 -1; echo alone""", str(here)], capture_output=True, text=True, env={**os.environ, "RUN_AS": str(next(users))})
    if r.returncode or not re.fullmatch(r"[2-9] \d\ntmp\nalone\n", r.stdout):
        sys.exit(f"cannot isolate a program (unshare), so nothing is run: {r.stdout}{r.stderr}")


def compile_arm(source, out, *options):
    return subprocess.run([CC_ARM, "-O1", "-c", *options, "-o", out, source], capture_output=True, text=True)


def link_arm(out, link, d, objects):
    """Links with the runtime, whose x86_start.c has the place of the stack."""
    if link == low:
        link, objects = "-static", [f"{d}/low.o" if o == f"{d}/x86_start.c.o" else o for o in objects]
    subprocess.run([CC_ARM, link, "-o", out, *objects, "-lm"], check=True)


def noticed(d, name, text):
    """The program that notices this text in the place of a file of the runtime, and how, or None."""
    with tempfile.TemporaryDirectory(dir=d) as own:
        source, changed_object = f"{own}/{name}", f"{own}/changed.o"
        pathlib.Path(source).write_text(text)
        r = compile_arm(source, changed_object)
        if r.returncode:
            sys.exit(f"{name} with a change is not even assembled or compiled: {r.stderr}")
        objects = [changed_object if n == name else f"{d}/{n}.o" for n in files]
        # first the program that is about this file
        first = {"x86_setjmp.s": "jumps", "x86_library.c": ("jumps", "exits")}.get(name, "calls")
        order = sorted(cases, key=lambda p: (not p.startswith(first), took[p]))
        for p, link in ((p, l) for p in order for l in links):
            link_arm(own + "/program", link, d, [*cases[p]["objects"], *objects])
            for seconds in 5 + 10 * took[p], 40 + 40 * took[p]:   # the second time to be sure that it does not end
                got = isolated(own + "/program", [*RUN_ARM, "/tmp/program", *cases[p]["args"]], cases[p]["input"], seconds)
                if got:
                    break
            want = cases[p]["want"]
            if got != want:
                return f"{p} {link}", "does not end" if got is None else f"status {got[2]}" if got[2] != want[2] else "output"


names = [a for a in sys.argv[1:] if a != "-v"] or [n for n in files if n.endswith(".s") or n == "x86_library.c"]
if unknown := set(names) - set(files):
    sys.exit(f"not in runtime/: {', '.join(unknown)}")
todo = {n: list(changed(n)) for n in names}
check_isolation()
cases, took = {}, {}   # by the name of a program: its objects, arguments and input, and what it does on x86-64; seconds
with tempfile.TemporaryDirectory() as d:
    def prepare(name, inputs, args, text, driver):
        r = x86arm(inputs, f"{d}/{name}.s")
        if r.returncode:
            sys.exit(f"{name} is not translated: {r.stderr}")
        r = compile_arm(f"{d}/{name}.s", f"{d}/{name}.o")
        if r.returncode:
            sys.exit(r.stderr)
        objects = [f"{d}/{name}.o"]
        if driver:
            subprocess.run([CC_ARM, "-O1", "-DARM", "-c", "-o", d + "/main.o", driver], check=True)
            objects.append(d + "/main.o")
        subprocess.run([CC_X86, "-O1", "-o", f"{d}/{name}_x86", *([driver] if driver else []), *inputs, "-z", "noexecstack", "-lm"],
                       check=True)
        want = isolated(f"{d}/{name}_x86", ["/tmp/program", *args], text, 300)
        if not want or not want[0]:
            sys.exit(f"{name} on x86-64: {want}")
        cases[name] = {"objects": objects, "args": args, "input": text, "want": want}
        took[name] = 30

    with concurrent.futures.ThreadPoolExecutor(int(os.environ.get("JOBS", 2))) as pool:
        for n, f in files.items():
            if compile_arm(f, f"{d}/{n}.o").returncode:
                sys.exit(f"{n} is not assembled or compiled")
        compile_arm(files["x86_start.c"], f"{d}/low.o", low).check_returncode()
        jobs = [pool.submit(prepare, f"{p}_{level}", [here / f"programs/{p}_{level}.s", *(libm if p in run_py["with_libm"] else [])],
                            *programs[p], None) for p in programs for level in run_py["levels"]]
        jobs.append(pool.submit(prepare, "driver", sources, [], "", here / "driver.c"))
        for j in jobs:
            j.result()
        for p, link in ((p, l) for p in cases for l in links):   # without a change they have to pass
            link_arm(d + "/program", link, d, [*cases[p]["objects"], *(f"{d}/{n}.o" for n in files)])
            start = time.time()
            got = isolated(d + "/program", [*RUN_ARM, "/tmp/program", *cases[p]["args"]], cases[p]["input"], 300)
            took[p] = time.time() - start
            if got != cases[p]["want"]:
                sys.exit(f"{p} {link} is not the same on both machines without a change of the runtime; tests/run.py says more")
        print(f"{len(cases)} programs are the same on both machines without a change")
        ok = True
        for name in names:
            results = list(pool.map(lambda c: noticed(d, name, c[2]), todo[name]))
            for (where, what, _), r in zip(todo[name], results):
                if r and "-v" in sys.argv:
                    print(f"noticed  {where}: {what}: {r[0]}, {r[1]}")
                elif not r:
                    print(f"as expected  {where}: {what}: {harmless[what]}" if what in harmless else f"NOT NOTICED  {where}: {what}")
                if r and what in harmless:
                    print(f"NOTICED, so it is not harmless  {where}: {what}: {r[0]}, {r[1]}")
                ok = ok and bool(r) != (what in harmless)
            left = results.count(None)
            print(f"{name}: {len(results)} changes, {len(results) - left} noticed, {left} not", flush=True)
sys.exit(0 if ok else 1)
