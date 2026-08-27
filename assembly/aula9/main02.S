.data

    .globl v1
    .align 2
v1: .short 1,2

    .globl v2
    .align 8
v2: .quad 1, 2, 3

.text
.globl main
main:
    pushq %rbp
    movq %rsp, %rbp
    subq $16, %rsp

    movl $0, %r8d
    for1:
    cmpl $2, %r8d
    jge endfor1

    movq %r8, -8(%rbp)

    movq $(v1), %rdi
    movl %r8d, %esi

    call aux

    movq -8(%rbp), %r8

    incl %r8d

    jmp for1
    endfor1:

    movl $0, %eax

    leave
    ret

.globl aux
aux:
    pushq %rbp
    movq %rsp, %rbp

    subq $32, %rsp
    movq %rbx, -8(%rbp)

    movl $2, %ebx
    for:
    cmpl $0, %ebx
    jl endfor


    movq %rdi, -16(%rbp)
    movq %rsi, -24(%rbp)

    movq $v2, %rdx
    movl %ebx, %ecx

    call sum
    
    movq -16(%rbp), %rdi
    movq -24(%rbp), %rsi

    decl %ebx
    jmp for

    endfor:

    movq -8(%rbp), %rbp
    leave 
    ret