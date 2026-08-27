.section .rodata

.data

.text
.globl fat
fat:
    pushq %rbp
    movq %rsp, %rbp
    subq $16, %rsp      # ALOCAR NA PILHA

    cmpl $0, %edi
    jle endif

    movq %rdi, -8(%rbp)     # SALVAR 

    subl $1, %edi
   

    call fat

    movq -8(%rbp), %rdi     # RECUPERAR
    imull %edi, %eax

    leave
    ret

    endif:


    movl $1, %eax  # return 0
    
    leave
    ret