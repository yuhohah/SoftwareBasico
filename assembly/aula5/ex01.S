.data
		# char c = -20
		.globl	max
		.align	2
max:	.short	0
		# int i = -256
		.globl	vet
		.align 	2
vet:	.short	50, 10, 67, 42

.text
.globl ex01
ex01:
	pushq %rbp
	movq %rsp, %rbp

    # movb i, %al
    # char i -> al
    # for(i = 0; i < 4; i++)
    movb $0, %al

    beginfor:
    cmpb $4, %al
    jge endfor

    # $vet -> r8 (endereco -> registrador)
    movq $vet, %r8 
    # i -> r9 (byte -> quad)
    movsbq %al, %r9
    # byte vs quantidade (i * tamanho)
    imulq $2, %r9
    # r8 = vet[i] 
    addq %r8, %r9 # r9 = $vet + 1

    # ax = vet[i]
    movw (%r9), %bx
    

    # se vet[i] > max
    # max <= vet[i]
    cmpw max, %bx
    jle endif

    # max = vet[i]
    movw %bx, max
    endif:
	
    # i++
    incb %al

    jmp beginfor
    endfor:

	leave
	ret