// setjmp and longjmp for translated code. Written by hand; no theorem speaks of it.
//
// The setjmp of the C library saves the registers of AArch64 code, which mean nothing to translated code: its registers
// are those of x86-64 (runtime/x86_library.s says where), its return address lies on its own stack at x4, and the stack
// pointer `sp` belongs to the AArch64 code around it, x86_call and the library, whose frames a longjmp out of a
// comparison of qsort or out of a handler of a signal has to leave as well. So the `jmp_buf`, 200 bytes on x86-64, gets
//    0  x3, x4, x5, x12, x13, x14, x15: rbx, rsp, rbp and r12 to r15, which a function keeps; rsp as it is at the call
//   56  the return address, from the stack at x4
//   64  sp
//   72  1 if the signal mask was saved, else 0
//   80  the signal mask, the 8 bytes of it that Linux has
// The layout of glibc is not kept: it is private to glibc, which hides the addresses in it.
//
// Arguments come in x7 and x6 (rdi, rsi), the result goes to x0 (rax). A function of the AArch64 library, such as
// sigprocmask, keeps none of the registers above, so they are stored first and loaded again after it.
    .text
    .balign 4

    // int __sigsetjmp(jmp_buf env, int savemask); the adapters of _setjmp and setjmp set savemask to 0 and 1
    .globl x86_sigsetjmp
    .type x86_sigsetjmp, %function
x86_sigsetjmp:
    stp x3, x4, [x7]
    stp x5, x12, [x7, #16]
    stp x13, x14, [x7, #32]
    ldr x16, [x4]
    stp x15, x16, [x7, #48]
    mov x16, sp
    cmp w6, #0
    cset x17, ne
    stp x16, x17, [x7, #64]
    cbz x17, 1f
    // sigprocmask(SIG_SETMASK, NULL, &mask), with a sigset_t of 128 bytes on the stack
    stp x29, x30, [sp, #-160]!
    mov x29, sp
    str x7, [sp, #16]
    mov w0, #2
    mov x1, #0
    add x2, sp, #32
    bl sigprocmask
    ldr x7, [sp, #16]
    ldr x16, [sp, #32]
    str x16, [x7, #80]
    ldp x29, x30, [sp], #160
    ldp x3, x4, [x7]
    ldp x5, x12, [x7, #16]
    ldp x13, x14, [x7, #32]
    ldr x15, [x7, #48]
1:  mov x0, #0
    ldr x30, [x4], #8
    ret
    .size x86_sigsetjmp, . - x86_sigsetjmp

    // void longjmp(jmp_buf env, int val), also _longjmp and siglongjmp: the signal mask comes back if it was saved
    .globl x86_longjmp
    .type x86_longjmp, %function
x86_longjmp:
    ldr x16, [x7, #72]
    cbz x16, 1f
    // sigprocmask(SIG_SETMASK, &mask, NULL)
    stp x29, x30, [sp, #-160]!
    mov x29, sp
    stp x7, x6, [sp, #16]
    add x1, sp, #32
    ldr x16, [x7, #80]
    stp x16, xzr, [x1]
    stp xzr, xzr, [x1, #16]
    stp xzr, xzr, [x1, #32]
    stp xzr, xzr, [x1, #48]
    stp xzr, xzr, [x1, #64]
    stp xzr, xzr, [x1, #80]
    stp xzr, xzr, [x1, #96]
    stp xzr, xzr, [x1, #112]
    mov w0, #2
    mov x2, #0
    bl sigprocmask
    ldp x7, x6, [sp, #16]
    ldp x29, x30, [sp], #160
1:  ldp x3, x4, [x7]
    ldp x5, x12, [x7, #16]
    ldp x13, x14, [x7, #32]
    ldp x15, x16, [x7, #48]
    ldr x17, [x7, #64]
    mov sp, x17
    add x4, x4, #8          // past the return address, as the return from setjmp left it
    cmp w6, #0
    csinc w0, w6, wzr, ne   // val, or 1 for 0
    br x16
    .size x86_longjmp, . - x86_longjmp

    // void __longjmp_chk(jmp_buf env, int val): longjmp with the check of glibc that the frame of the setjmp has not
    // returned, which is where rsp was then is not below where it is now. That says something only of two places on one
    // stack, and here a handler of a signal has a stack of its own, above or below the program's, and a handler of
    // atexit may have one. What shows which calls still run is `sp`: translated code leaves it alone, and each call of
    // translated code by the library, of a handler or a comparison, has it lower. So
    //   sp then < sp now: the setjmp was in such a call that has returned. Refused
    //   sp then = sp now: both in the same call, so on one stack, and the places are compared
    //   sp then > sp now: from such a call out of it. The places are compared if both are on the stack that x86_start.c
    //     made, where a comparison of qsort runs too. Else the jump is allowed, also in the rare case that glibc refuses:
    //     from a comparison to a function that has returned, both in one handler
    .globl x86_longjmp_chk
    .type x86_longjmp_chk, %function
x86_longjmp_chk:
    ldr x16, [x7, #64]
    mov x17, sp
    cmp x17, x16
    ldr x16, [x7, #8]
    b.hi 2f
    b.eq 1f
    adrp x17, x86_stack_low
    ldr x17, [x17, #:lo12:x86_stack_low]
    cmp x16, x17
    b.lo x86_longjmp
    adrp x17, x86_stack_high
    ldr x17, [x17, #:lo12:x86_stack_high]
    cmp x4, x17
    b.hi x86_longjmp
1:  cmp x4, x16
    b.ls x86_longjmp
2:  bl x86_longjmp_fail     // in x86_library.c; does not return
    .size x86_longjmp_chk, . - x86_longjmp_chk
    .section .note.GNU-stack,"",%progbits
