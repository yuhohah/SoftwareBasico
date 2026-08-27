.section .rodata
.data

    .globl a
    .align 4
a:  .int 30

    .globl b
    .align 4
b:  .int 45

    .globl c
    .align 4
c:  .int -60

    .globl d
    .align 4
d:  .int 25


.text
.globl ex01



ex01:
pushq %rbp
movq %rsp, %rbp


movl a, %eax
movl b, %ecx
movl c, %edx
movl d, %edi


cmpl %ecx, %eax
jle end_if

notl %edx
movl %edx, c

imull $3, %edx
movl %edx, d

end_if:

cmpl %ecx, %eax
jg end_if2

addl %eax, %ecx
movl c, %edx
imull %ecx, %edx
movl %edx, c

movl $1024, d

end_if2:

leave
ret