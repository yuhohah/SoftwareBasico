.section .rodata

fmt: .string "Iteração %d, v = %d\n"

.data

    .globl i
    .align 4
i: .int 0

    .globl v
    .align 2
v: .word 0

    .globl vetA
    .align 2
vetA: .word 28, 42, 16, 23, 47

    .globl vetB
    .align 4
vetB: .int 0, 0, 0, 0, 0

.text
.globl main
main:
    pushq %rbp
    movq %rsp, %rbp


    while:
    movl i, %ebp
    cmpl $5, %ebp
    jge endwhile

    # vetA[i]
    movq $vetA, %r8
    movslq %ebp, %r9
    imulq $2, %r9
    addq %r8, %r9

    # v = vetA[i] << 2;
    movw (%r9), %sp
    shl $2, %sp
    

    # printf("Iteração %d, v = %d\n", i, (int)v);
    movq $fmt, %rdi
    movl i, %esi
    movswl %sp, %edx
    movl $0, %eax

    call printf

    # &vetB[i]
    movq $vetB, %r8
    movslq %ebp, %r9
    imulq $4, %r9
    addq %r8, %r9

    # process(i, v, &vetB[i]);
    movl i, %edi
    movw %sp, %si
    movq %r9, %rdx

    call process

    # i ++
    incl i
    jmp while
    endwhile:

    # show(vetB, 5);
    movq $vetB, %rdi
    movq $5, %rsi

    call show

    movl $0, %eax  # return 0
    
    leave
    ret