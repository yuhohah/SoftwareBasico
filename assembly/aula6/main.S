.section .rodata

    .align 1
str: .string "Hello"

.data

    .globl val
    .align 4
val: .int 432

    .globl age
    .align 2
age: .short 4

    .globl r
    .align 4
r: .int 0

    .globl err
    .align 8
err: .quad 2048


.text
.globl main
main:
    pushq %rbp
    movq %rsp, %rbp

    # sum(ponteiro, int, short, ponteiro)
    # Ordem dos registradores => di, si, dx, cx
    movq $str, %rdi
    movl val, %esi
    movw age, %dx
    movq $r, %rcx

    # Retorno fica no ax, como é int eax
    call sum

    # val = eax
    movl %eax, val


    # show(long, int, int)
    movq err, %rdi
    movl val, %esi
    movl r, %edx

    call show

    # return 0
    movl $0, %eax

    leave
    ret