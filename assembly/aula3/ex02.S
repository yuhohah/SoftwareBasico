.section .rodata
.data

    .globl a
    .align 4
a:  .int 0

    .globl b
    .align 4
b:  .int 2

.text
.globl ex02

ex02:
pushq %rbp
movq %rsp, %rbp

movl a, %eax
movl b, %ecx

cmpl $0, %eax
je end_if


cmpl $5, %ecx
jge end_if2

movl b, %edx
imull %eax, %edx

movl a, %ebx
salq $1, %rbx
addl %edx, %ebx
movl %ebx, b
jmp end_if
end_if2:

xorq $0x1F, %rcx
movl %ecx, a

end_if:

leave
ret