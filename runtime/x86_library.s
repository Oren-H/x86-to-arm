// The way from translated code to functions of the AArch64 C library. Written by hand; it belongs to what
// `Lib.Implemented` in X86Arm/Library.lean assumes.
//
// `x86arm` prints an adapter for each function of the C library that a program uses. The adapter for `strlen` is the label
// `x86.strlen`; it puts the address of `strlen` into x16 and jumps to one of the three entries here:
//
//   x86_library   a function with at most six arguments, integers or pointers
//   x86_variadic  a function with `...`, such as printf. x16 is the function that takes a va_list instead (vprintf), and
//                 x17 the number of the arguments before the `...`
//   x86_va_list   a function that takes a va_list, after x17 other arguments
//
// Translated code passes arguments in x7, x6, x2, x1, x8, x9 (rdi, rsi, rdx, rcx, r8, r9), then on its stack at x4 above
// the return address. It wants x3, x4, x5, x12 to x15 (rbx, rsp, rbp, r12 to r15) back as they were. The result goes to
// x0 and, of 128 bits, also to x2 (rax, rdx). `sp` is the stack of the AArch64 code and has nothing of the program's.
    .text
    .balign 4

    // the registers to keep, in the first 80 bytes of the frame
    .macro enter size
    stp x29, x30, [sp, #-\size]!
    mov x29, sp
    stp x3, x4, [sp, #16]
    stp x5, x12, [sp, #32]
    stp x13, x14, [sp, #48]
    str x15, [sp, #64]
    .endm

    // back to the address on the stack at x4, as `ret` of x86-64 does
    .macro leave size
    mov x2, x1
    ldp x3, x4, [sp, #16]
    ldp x5, x12, [sp, #32]
    ldp x13, x14, [sp, #48]
    ldr x15, [sp, #64]
    ldp x29, x30, [sp], #\size
    ldr x30, [x4], #8
    ret
    .endm

    .globl x86_library
    .type x86_library, %function
x86_library:
    enter 80
    mov x0, x7
    mov x3, x1
    mov x1, x6
    add x6, x4, #8          // for x86_library.c: the stack of the caller
    mov x4, x8
    mov x5, x9
    blr x16
    leave 80
    .size x86_library, . - x86_library

    // The frame of the other two: at 80 the six registers of the arguments, at 128 the va_list of AArch64, at 160 the
    // arguments of the call. That va_list is
    //   0 stack, 8 end of the saved x registers, 16 end of the saved v registers,
    //   24 and 28 the next ones, as distances from these ends; 0 means that they are used up and the stack comes.
    // Arguments on the stack have eight bytes each on both machines, so it can point to where x86-64 has them.
    .macro arguments
    enter 208
    stp x7, x6, [sp, #80]
    stp x2, x1, [sp, #96]
    stp x8, x9, [sp, #112]
    stp x7, x6, [sp, #160]
    stp x2, x1, [sp, #176]
    stp x8, x9, [sp, #192]
    .endm

    .globl x86_variadic
    .type x86_variadic, %function
x86_variadic:
    arguments
    add x9, x4, #8
    add x10, sp, #128       // behind the six registers
    stp x9, x10, [sp, #128]
    str xzr, [sp, #144]
    lsl w9, w17, #3
    sub w9, w9, #48
    stp w9, wzr, [sp, #152]
    b 1f
    .size x86_variadic, . - x86_variadic

    // That va_list of x86-64 is
    //   0 and 4 the next saved register for integers and for floating point, as distances from the start of the area,
    //   8 stack, 16 the area: six registers of 8 bytes, eight of 16
    .globl x86_va_list
    .type x86_va_list, %function
x86_va_list:
    arguments
    add x9, sp, #160
    ldr x9, [x9, x17, lsl #3]
    ldp w10, w11, [x9]
    ldp x12, x13, [x9, #8]
    sub w10, w10, #48
    sub w11, w11, #176
    add x14, x13, #48
    add x15, x13, #176
    stp x12, x14, [sp, #128]
    str x15, [sp, #144]
    stp w10, w11, [sp, #152]
1:  add x9, sp, #160
    add x10, sp, #128
    str x10, [x9, x17, lsl #3]
    ldp x0, x1, [sp, #160]
    ldp x2, x3, [sp, #176]
    ldp x4, x5, [sp, #192]
    blr x16
    leave 208
    .size x86_va_list, . - x86_va_list
    .section .note.GNU-stack,"",%progbits
