.data

        .globl s
        .align 4
s:      .int 0

        .globl nums
        .align 4
nums:   .int 65, -105, 111, 34


.text


.globl sum
sum:
pushq %rbp
movq %rsp, %rbp

movl $0, %ecx

beginwhile:
cmpl $4, %ecx
jge endwhile

movq $nums, %r8
movslq %ecx, %r9
imulq $4, %r9
addq %r8, %r9
movl (%r9), %eax
addl %eax, s

incl %ecx

jmp beginwhile
endwhile:

leave
ret


