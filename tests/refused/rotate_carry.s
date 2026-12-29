.globl f
f:
    cmpq %rdi, %rsi
    rclq $1, %rax
    ret
