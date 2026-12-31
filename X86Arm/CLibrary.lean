import Std.Data.HashMap

/-!
# The C library

The functions of the C library that a translated program can call, with the adapters that `x86arm` prints for them;
`runtime/x86_library.s` is behind those. This is a list written by hand, of functions of glibc and libgcc whose arguments
and results have the same meaning on both machines, bit by bit. No theorem speaks of it: `Lib.Implemented`
(`X86Arm/Library.lean`) is what it has to fulfil.

What is not here, and why:
- `sin`, `exp`, `log`, `pow` and most of `libm`: nobody promises the last bits of their results, and glibc has other ones on
  the two machines. What is here is exact: it is rounded once, or not at all. `libm/` has musl's C for the others, compiled
  to x86-64 assembly, which is translated along with the program, so that both machines run the same instructions;
- `lrint`, `lround`, `ilogb`: another answer on AArch64 for a number that has none; `isnan` and its kin: another number for
  "true"; `fmin`, `fmax`, `fma`: another NaN or another zero;
- `long double`: 80 bits on x86-64 and 128 on AArch64;
- `stat`, `fcntl`, `ioctl`, `wchar_t`: other structures or other numbers on AArch64;
- `pthread_create` and others that take a function: the library would call translated code as if it were
  AArch64 code. `qsort`, `bsearch`, `signal` and `sigaction` have a way back, in `runtime/x86_library.c`, and so have
  `atexit`, `on_exit`, `at_quick_exit` and `__cxa_atexit`;
- `sigaltstack`: the handlers of signals get a stack of their own there, so it would have no effect.

`setjmp` and `longjmp` are not functions of the library here at all: `runtime/x86_setjmp.s` has them for the registers
of translated code.
-/

namespace X86Arm.CLibrary

/-- At most six arguments that are integers or pointers and eight that are `float` or `double`, and a result of at most 128
bits. -/
def direct : List String := ("
  abort abs access aligned_alloc asctime asctime_r atoi atol atoll bcmp bcopy bzero calloc chdir chmod clearerr
  clearerr_unlocked clock clock_getres clock_gettime close creat creat64 ctime ctime_r div dup dup2 execv execve
  execvp explicit_bzero fclose fdopen feof feof_unlocked ferror ferror_unlocked fflush fflush_unlocked ffs
  ffsl ffsll fgetc fgetc_unlocked fgets fileno fmemopen fopen fork fputc fputc_unlocked fputs fputs_unlocked fread
  fread_unlocked free freopen fseek fseeko fsync ftell ftello ftruncate fwrite fwrite_unlocked getc getc_unlocked
  getchar getchar_unlocked getcwd getdelim getegid getentropy getenv geteuid getgid getline getopt getpagesize
  getpid getppid getrandom gettimeofday getuid gmtime gmtime_r index isalnum isalpha isatty isblank iscntrl isdigit
  isgraph islower isprint ispunct isspace isupper isxdigit kill labs ldiv link llabs lldiv localtime localtime_r
  lseek malloc memccpy memchr memcmp memcpy memmem memmove mempcpy memrchr memset mkdir mkdtemp mkstemp mktime
  nanosleep open_memstream pclose perror pipe popen posix_memalign pread putc putc_unlocked putchar
  putchar_unlocked putenv puts pwrite rand rand_r random rawmemchr read readlink realloc reallocarray
  realpath remove rename rewind rindex rmdir secure_getenv setbuf setenv setlinebuf setlocale setvbuf sleep srand
  srandom stpcpy stpncpy strcasecmp strcasestr strcat strchr strchrnul strcmp strcoll strcpy strcspn strdup
  strerror strerror_r strftime strlcat strlcpy strlen strncasecmp strncat strncmp strncpy strndup strnlen strpbrk
  strrchr strsep strsignal strspn strstr strtok strtok_r strtol strtoll strtoul strtoull strxfrm symlink system
  time timegm tmpfile tolower toupper truncate umask ungetc unlink unsetenv usleep wait waitpid write _Exit
  __assert_fail __chk_fail __ctype_b_loc __ctype_get_mb_cur_max __ctype_tolower_loc __ctype_toupper_loc __divmodti4 __divti3
  __errno_location __explicit_bzero_chk __fgets_chk __fread_chk __getcwd_chk __isoc23_strtol __isoc23_strtoll
  __isoc23_strtoul __isoc23_strtoull __memcpy_chk __memmove_chk __mempcpy_chk __memset_chk __modti3 __overflow
  __paritydi2 __popcountdi2 __pread_chk __read_chk __readlink_chk __realpath_chk __stpcpy_chk __stpncpy_chk
  __strcat_chk __strcpy_chk __strlcat_chk __strlcpy_chk __strncat_chk __strncpy_chk __udivmodti4 __udivti3 __uflow __umodti3
  atof strtod strtof difftime drand48 lrand48 mrand48 srand48
  floor floorf ceil ceilf trunc truncf round roundf rint rintf nearbyint nearbyintf fabs fabsf copysign copysignf
  ldexp ldexpf scalbn scalbnf scalbln scalblnf frexp frexpf modf modff
  _exit fopen64 freopen64 fseeko64 ftello64 ftruncate64 truncate64 lseek64 mkstemp64 pread64 pwrite64 tmpfile64 __pread64_chk
  localeconv flockfile ftrylockfile funlockfile
  sigemptyset sigfillset sigaddset sigdelset sigismember sigprocmask sigpending sigsuspend raise alarm pause
  ".splitToList (·.isWhitespace)).filter (· != "")

/-- `printf` and its kin, with the number of arguments before the `...`. -/
def variadic : List (String × Nat) :=
  [("printf", 1), ("fprintf", 2), ("dprintf", 2), ("sprintf", 2),
   ("snprintf", 3), ("asprintf", 2), ("scanf", 1), ("fscanf", 2),
   ("sscanf", 2), ("__isoc99_scanf", 1), ("__isoc99_fscanf", 2), ("__isoc99_sscanf", 2),
   ("__isoc23_scanf", 1), ("__isoc23_fscanf", 2), ("__isoc23_sscanf", 2), ("__printf_chk", 2),
   ("__fprintf_chk", 3), ("__dprintf_chk", 3), ("__sprintf_chk", 4), ("__snprintf_chk", 5),
   ("__asprintf_chk", 3)]

/-- `__printf_chk` to `__vprintf_chk`: the same function with a `va_list`. -/
def withList (n : String) : String :=
  match ["__isoc99_", "__isoc23_", "__"].find? fun p => n.startsWith p with
  | some p => p ++ "v" ++ (n.drop p.length).toString
  | none => "v" ++ n

/-- Functions with a version of their own in `runtime/x86_library.c`. -/
def special : List (String × String) :=
  [("qsort", "x86_qsort"), ("bsearch", "x86_bsearch"), ("open", "x86_open"), ("open64", "x86_open"),
   ("__open_2", "x86_open"), ("__open64_2", "x86_open"), ("signal", "x86_signal"), ("sigaction", "x86_sigaction"),
   ("exit", "x86_exit"), ("quick_exit", "x86_quick_exit"), ("atexit", "x86_atexit"), ("on_exit", "x86_on_exit"),
   ("at_quick_exit", "x86_at_quick_exit"), ("__cxa_atexit", "x86_cxa_atexit")]

/-- `setjmp` and `longjmp`, with the whole adapter: `runtime/x86_setjmp.s` has them for the registers of translated code.
The function `setjmp` saves the signal mask, as in glibc, where the macro `setjmp` is `_setjmp`, which does not. -/
def jumps : List (String × List String) :=
  [("_setjmp", ["mov x6, #0", "b x86_sigsetjmp"]), ("setjmp", ["mov x6, #1", "b x86_sigsetjmp"]),
   ("__sigsetjmp", ["b x86_sigsetjmp"]), ("longjmp", ["b x86_longjmp"]), ("_longjmp", ["b x86_longjmp"]),
   ("siglongjmp", ["b x86_longjmp"]), ("__longjmp_chk", ["b x86_longjmp_chk"])]

/-- Functions of one or two numbers for which there may be no answer: how many, and whether they are `double`. -/
def math : List (String × Nat × Bool) :=
  [("sqrt", 1, true), ("sqrtf", 1, false), ("fmod", 2, true), ("fmodf", 2, false)]

/-- Variables of the library. -/
def variables : List String :=
  ["stdin", "stdout", "stderr", "environ", "__environ", "optarg", "optind", "opterr", "optopt",
   "program_invocation_name", "program_invocation_short_name"]

/-- The adapter for the function `n`: what it does for `x16`, `x17` and where it goes on. -/
def adapters : Std.HashMap String (List String) := Id.run do
  let load (f : String) := [s!"adrp x16, :got:{f}", s!"ldr x16, [x16, :got_lo12:{f}]"]
  let mut m : Std.HashMap String (List String) := {}
  for n in direct do m := m.insert n (load n ++ ["b x86_library"])
  for (n, f) in special do m := m.insert n (load f ++ ["b x86_library"])
  for (n, code) in jumps do m := m.insert n code
  for (n, k, double) in math do
    m := m.insert n (load n ++ (if k == 1 then ["fmov d1, d0"] else []) ++ [if double then "b x86_math_d" else "b x86_math_s"])
  for (n, k) in variadic do
    m := m.insert n (load (withList n) ++ [s!"mov x17, #{k}", "b x86_variadic"])
    m := m.insert (withList n) (load (withList n) ++ [s!"mov x17, #{k}", "b x86_va_list"])
  -- `Main.lean` reads the instruction `ud2`, a fault, as a jump here: `udf` is the fault of AArch64, also with SIGILL
  m := m.insert "ud2" ["udf #0"]
  return m

/-- The label that stands for the function in the translation. C has no names with a dot, so it is not the program's. -/
def label (n : String) : String := "x86." ++ n

end X86Arm.CLibrary
