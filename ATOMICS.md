# Atomic instructions and threads

A note on what the translator needs for them. `lock` instructions are translated, for one thread; the rest of this is a plan. The steps are at the end.

## In short

- **A program with threads must stay refused.** x86-64 keeps the order of memory accesses nearly as written, AArch64 does
  not, and nothing in the assembly tells an `atomic_load` from any other `mov`. So with threads the translation of the plain
  `mov` would be wrong, not only that of the `lock` instructions.
- **With one thread, `lock` instructions are translated and proved** (`trAtomic`): there they mean what they mean without `lock`. What the theorem does
  not say, that no handler of a signal sees the middle of one, comes from using one instruction of AArch64 for the access.
- **What a program accepted today can observe:**
  - *A `main` with its own process: not the order of memory.* It has no way to share memory. See "Ways to share memory".
  - ***Translated functions called from AArch64 code with `x86_call`: yes, if that code has threads or shared memory.***
    `x86arm` cannot see the caller. A queue between two threads that uses only `memory_order_acquire` and
    `memory_order_release` has no `lock` in it, is translated without a word, and **is wrong on ARM**.
  - ***Handlers of signals: not the order, but something close to it.*** An `addl $1, n(%rip)` without `lock` is one
    instruction on x86-64, so no signal comes in its middle. Its translation is a load, an addition and a store. If a
    handler changes `n` between them, that change is lost. This was seen under qemu: 18 and 96 lost of 832 and 1358 signals. C does not
    promise anything for such an `n`, but the x86-64 program works.

## What gcc writes

gcc 13.3 for x86-64, `-O2`, for an `_Atomic int i`. Other widths differ in the letter at the end.

| C11 | order | x86-64 |
|---|---|---|
| `atomic_load` | all | `movl i(%rip), %eax` |
| `atomic_store` | `relaxed`, `release` | `movl %edi, i(%rip)` |
| `atomic_store` | `seq_cst` | `xchgl i(%rip), %edi`, locked without a prefix |
| `atomic_exchange`, `atomic_flag_test_and_set` | all | `xchg` |
| `atomic_fetch_add`, `atomic_fetch_sub` | all | `lock xaddl %eax, i(%rip)` |
| the same, result not used | all | `lock addl`, `lock subl`; `lock incl`, `lock decl` with `-Os` |
| `atomic_fetch_or`, `and`, `xor`, result not used, or only compared with 0 | all | `lock orl`, `lock andl`, `lock xorl`, and `sete` |
| the same with one bit, a constant, that is tested | all | `lock btsl $3, i(%rip)`, `lock btrl`, `lock btcl`, and `setc` |
| the same, result used in another way | all | a loop with `lock cmpxchgl %ecx, i(%rip)` and `jne` |
| `atomic_compare_exchange` | all | `lock cmpxchgl`, and `sete` or `jne` |
| `atomic_thread_fence` | `seq_cst` | `lock orq $0, (%rsp)`; `mfence` with `-Os` |
| `atomic_thread_fence` | others | nothing |
| `atomic_signal_fence` | all | nothing |

So the order that the C program asked for is gone. Only `seq_cst` stores and fences can be seen.

## What the theorem says today

`translateProgram_returns` is about one machine with one memory. `stepX` runs a whole x86-64 instruction as one step, and `AllP` asks
that every access is inside memory that the program owns (`nonmem_load`, `nonmem_store` and `nonmem_rmw` of Kraken are `False` there). The relation
`RelV` says that both machines have the *same* memory, where a block of AArch64 instructions starts and ends. Three things
follow:

1. Nobody else writes the memory, so there is no order to observe. The barriers of AArch64 do nothing in Kraken's semantics for
   the same reason.
2. Nothing is said about the inside of a block. A handler of a signal, or another thread, can see memory there.
3. A proof about `lock addl` would be the same as one about `addl`. The theorem holds for a load and a store with a gap between
   them, so **atomicity cannot come from the theorem**. It has to come from the choice of instructions.

## The order of memory

x86-64 has TSO: each thread's accesses are seen in the order of the program, except that a load may come before an earlier store.
AArch64 may exchange any two accesses to different addresses that do not depend on each other. Ways to get TSO:

| | load | store | needs | |
|---|---|---|---|---|
| A | `ldr`, `dmb ishld` | `dmb ishst`, `str` | ARMv8.0 | works for every size, address and register. A barrier for each access, so the slowest |
| B | `ldar` | `stlr` | ARMv8.0 | stronger than TSO: also keeps an `ldar` after an earlier `stlr`. Only `[x0]` as the address, so often one more instruction |
| C | `ldapr` | `stlr` | `FEAT_LRCPC`, in all ARMv8.3 | exactly the order of TSO. The address as in B |
| D | `ldapur` | `stlur` | `FEAT_LRCPC2`, in all ARMv8.4 | as C, with an offset of 9 bits |
| E | `ldr` | `str` | a processor in a TSO mode, such as Apple's | nothing to do, but it is not part of the architecture, and Linux has no common way to ask for it |

- **Alignment.** x86-64 allows any address for a `mov`. `ldar`, `ldapr` and `stlr` fault on an address that is not
  aligned, before `FEAT_LSE2` (in all ARMv8.4) always, with it if the access crosses a multiple of 16 bytes. The translator cannot
  see which addresses are aligned. So B to D need a test of the address, or A for the rest.
- **Vector registers.** B to D have no form for them before `FEAT_LRCPC3`, a recent option. A is left.
- **The stack.** Most loads and stores of `-O0` code go there, and need no order if no other thread has the address. That cannot be seen in
  the assembly either.
- **The cost** was not measured. There is no ARM machine here, and qemu says nothing about it. The table is in the order that the
  number and kind of the barriers suggest.
- **Locked instructions** are full barriers on x86-64. So are `ldaddal`, `swpal` and their kin (`FEAT_LSE`, in all ARMv8.1), as they are both
  acquire and release, but not a loop with `ldaxr` and `stlxr`: there a later load may still come before the store. That needs a `dmb ish` as well. So
  does a `casal` that fails, as it then stores nothing.

## Atomicity

| | needs | for the proof |
|---|---|---|
| `ldaddal`, `ldclral`, `ldsetal`, `ldeoral`, `swpal`, `casal` | ARMv8.1 | one instruction with one result |
| a loop of `ldaxr`, `stlxr`, `cbnz` | ARMv8.0 | the machine needs a monitor, and the `stlxr` may fail for no reason. The theorem says that every path ends, which is false for a loop that may fail for ever. So the semantics would have to say that it fails only where it must, and that is not what the architecture says |

A signal between `ldaxr` and `stlxr` is safe: the return from the kernel clears the monitor.

Both need an aligned address, where x86-64 allows any, slowly. C11 aligns its atomic objects.

## Ways to share memory

From the list in `X86Arm/CLibrary.lean`:

- **Threads**: `pthread_create`, `thrd_create` and `clone` are not on it, so they are refused. Neither is `timer_create` or `aio_read`, which may
  start a thread.
- **`fork`** is on it, but a child has a copy of the memory. There is no `mmap`, `shmget`, `shm_open` or `vfork`, and no system call
  of the program's own. **None of these may be added** before the order of memory is settled.
- **Files and pipes** (`read`, `write`, `waitpid`): the kernel copies the bytes and orders them.
- **`signal`, `sigaction`**: a handler runs in the same thread. A processor sees its own accesses in order, so the order is no question. The
  inside of a block is, as said above.
- **`x86_call`**: the memory of the AArch64 program around it, with all that this shares.

## What a theorem about threads would need

1. **A semantics of one thread that shows its accesses** to shared memory, and takes any value for a load. Kraken's effects `nonmem_load`,
   `nonmem_store` and `nonmem_rmw` are this already, and its README wants models of weak memory to be made of them. But its x86-64 has no `lock`,
   `xadd` or `cmpxchg`, and its `add` to memory is a load and a store. `X86Arm/Atomic.lean` has these for one thread, and its `lock add` is Kraken's
   `add`: that would have to become one `nonmem_rmw`. Its AArch64 has `dmb`, but no `ldar`, `stlr`, `ldapr` or exclusive or atomic access.
2. **Two models of memory**: which executions, with their accesses and the order in which they are seen, are possible on each machine. x86-TSO is
   a few lines. The one of AArch64 is longer, above all with accesses of different sizes that overlap, for which there is less agreement. Both would be
   ours, and trusted.
3. **A theorem that the accesses match**: for each execution of the translation one of the x86-64 program with the same values. For
   whole accesses of one size this is known and short: with A or C every pair that TSO orders is ordered on AArch64.
4. **Another proof of every instruction that touches memory.** `Rel` has the whole memory in it, the same on both sides. It would have to be
   the owned memory and a list of accesses. The proofs about registers and flags (`Flags`, `Compute`, `MulDiv`, and most others) could stay, the
   frame around them (`Run`, `Control`, `Loop`, `Program`, `Library`) not.
5. **Two placements for all threads at once**, and an end of the runs that is not "it returns".
6. **The library**: `Lib.Implemented` for `pthread_create`, `pthread_mutex_lock` and the rest, with functions of the program that run at the
   same time, a stack for each, and `runtime/` without static data (`handlers` in `x86_library.c`).

This is another project than the one here, not an extension of it.

## Recommended order

1. **Done**: `lock` instructions for one thread, with `ldaddal` and its kin, and a proof of their sequential meaning. Threads stay refused.
2. **Done**: `README.md` says that functions called with `x86_call` must not share memory with another thread or process.
3. Decide about an `addl $1, n(%rip)` that a handler interrupts. Such an address may be unaligned, so `ldaddal` is no answer for all of
   them. A way is a handler in `runtime/` that sees by the address where it came in, and lets the block start again.
4. If threads are wanted: first the mapping A, or C with A for vectors and unaligned addresses, behind an option and without a theorem, on a real ARM
   machine, with litmus tests. It shows the cost. A program that needs it is better compiled from its source for ARM, if there is one.
5. Only then the semantics and the theorem above, starting with one access size.
