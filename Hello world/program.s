.intel_syntax noprefix
.global _start
_start:

mov BYTE PTR [rsp], 'H'
mov BYTE PTR [rsp+1], 'e'
mov BYTE PTR [rsp+2], 'l'
mov BYTE PTR [rsp+3], 'l'
mov BYTE PTR [rsp+4], 'o'
mov BYTE PTR [rsp+5], ','
mov BYTE PTR [rsp+6], ' '
mov BYTE PTR [rsp+7], 'w'
mov BYTE PTR [rsp+8], 'o'
mov BYTE PTR [rsp+9], 'r'
mov BYTE PTR [rsp+10], 'l'
mov BYTE PTR [rsp+11], 'd'
mov BYTE PTR [rsp+12], '!'
mov BYTE PTR [rsp+13], '\n'
mov BYTE PTR [rsp+14], 0


mov rdi, 1      ; file descriptor
mov rsi, rsp    ; string memory address
mov rdx, 14     ; number of characters to write
mov rax, 1      ; syscall number of write
syscall

mov rdi, 0      ; exit code
mov rax, 60     ; syscall number of exit
syscall
