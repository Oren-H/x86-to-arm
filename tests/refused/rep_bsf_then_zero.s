.text
.globl f
f:
    # zf is another flag on older processors
    rep bsfq %rdi, %rax
    sete    %al
    ret
