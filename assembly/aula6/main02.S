.section .rodata

    .align 4
LEN: .int 4

    .align 4
LIM: .int 10

.data

    .globl i
    .align 4
i: .int 0

    .globl bias
    .align 8
bias: .quad 256

    .globl vet
    .align 1
vet: .bit 12, 3, 20, 8


.text
.globl main
main:
    pushq %rbp
    movq %rsp, %rbp

    # ebx = 0
    movl i, %ebx

    beginfor:
    cmpl LEN, %ebx    #i >= LEN
    jge endfor

    # vet[i]
    mov $vet, %r8
    movl %ebx, %r9d
    incl $1, $r9
    addq %r8, %r9


    # mov
    movq %r9, %rdi
    movl LIM, %esi
    movq bias, %rdx

    call filtro

    # bias = filtro
    movq %eax, bias

    # i++
    incl %ebx

    jmp beginfor
    endfor:

    # return 0
    movl $0, %eax


    leave
    ret