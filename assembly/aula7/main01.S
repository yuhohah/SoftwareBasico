.section .rodata

string1: .string "'a' maior do que 'b'\n"

string2: .string "Valor de 'b': %d\n"


.data

    .globl a
    .align 1
a: .byte 97

    .globl b
    .align 1
b: .byte 105

.text
.globl main
main:
    pushq %rbp
    movq %rsp, %rbp

    # Ordem dos registradores => di, si, dx, cx
    movb a, %dil
    movb b, %sil

    call maximo

    movl %edx, %eax

    movsbl a, %edi
    cmpl %edi, %edx
    jne endif

    movq $string1, %rdi
    movl $0, %eax
    call printf

    jmp endelse
    endif:

    movq $string2, %rdi
    movsbl b, %esi
    movl $0, %eax

    call printf
    endelse:

    movl $0, %eax  # return 0
    
    leave
    ret