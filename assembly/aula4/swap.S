.data

        .globl last
        .align 8
last:      .quad 0

        .globl values
        .align 8
values:   .quad 50, -10, 60, -20, 70


.text


.globl sum
sum:
pushq %rbp
movq %rsp, %rbp

movl $4, %edx # j = 4

beginwhile:
movl $0, %ecx # int i
cmpl %edx, %ecx
jge endwhile

movq $values, %r8
movslq %ecx, %r9
movslq %edx, %r10
imulq $8, %r9
imulq $8, %r10
addq %r8, %r9

movq ($values), %r11

movq ----, ($values)

movq %r11, 


# movq $nums, %r8
# movslq %ecx, %r9
# imulq $4, %r9
# addq %r8, %r9
# movl (%r9), %eax
# addl %eax, s

incl %ecx
subl $1, %edx

jmp beginwhile
endwhile:

movq 

leave
ret


