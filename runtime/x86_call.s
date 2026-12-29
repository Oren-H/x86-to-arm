// x86_call: call a translated function from AArch64 code.
//
//   uint64_t x86_call(void *f, void *stack_top, const uint64_t args[6]);
//
// Translated code keeps x86-64's calling convention, on the registers that `gpr` in X86Arm/Translate.lean names: the
// arguments are in x7, x6, x2, x1, x8, x9 (rdi, rsi, rdx, rcx, r8, r9), the stack pointer is x4 and not sp, the return
// address lies on that stack, and the answer comes back in x0 (rax). `stack_top` is the end of a memory area for that
// stack, a multiple of 16. Written by hand; no theorem speaks of it.
    .text
    .balign 4
    .globl x86_call
    .type x86_call, %function
x86_call:
    // x19 to x21 are scratch for translated code, x30 is the return address
    stp x29, x30, [sp, #-48]!
    mov x29, sp
    stp x19, x20, [sp, #16]
    str x21, [sp, #32]
    mov x16, x0
    mov x4, x1
    mov x10, x2
    ldp x7, x6, [x10]
    ldp x2, x1, [x10, #16]
    ldp x8, x9, [x10, #32]
    adr x17, 1f
    str x17, [x4, #-8]!
    br x16
1:  ldr x21, [sp, #32]
    ldp x19, x20, [sp, #16]
    ldp x29, x30, [sp], #48
    ret
    .size x86_call, . - x86_call
    .section .note.GNU-stack,"",%progbits
