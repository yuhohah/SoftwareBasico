.data
		# char c = -20
		.globl	even
		.align	4
even:	.int	0
		# int i = -256
		.globl	odd
		.align 	4
odd:	.int	0

        .globl letters
        .align 1
letters: .string "abcdefghij"

.text
.globl ex02
ex02:
	pushq %rbp
	movq %rsp, %rbp

    # %eax = count = 0
    movl $0, %esi

    beginwhile:
    movq $letters, %r8
    movl %esi, %r9d
    addq %r8, %r9 # r9 = letters + 1
    movb (%r9), %bl
    cmpb $0, %bl
    je endwhile
    

    # se vet[i] > max
    # max <= vet[i]
    movl %esi, %edx
    inc %esi

    movq $letters, %r8
    movl %edx, %r9d
    addq %r8, %r9 # r9 = letters + 1
    movb (%r9), %bl

    test $1, %bl
    je endif

    incl odd

    jmp endelse
    endif:
	
    # i++
    incl even
    endelse:

    jmp beginwhile
    endwhile:

	leave
	ret