format ELF64 executable

macro write msg, msgSize
{
    mov rax, 1
    mov rdi, 1
    mov rsi, msg
    mov rdx, msgSize
    syscall
}

segment readable executable ; .code
    write msg, msgSize
    write msg, msgSize
    write msg, msgSize

    mov rax, 60
    mov rdi, 0
    syscall
    
segment readable writeable ; .text
    msg db "Hello World!"
    msgSize = $-msg