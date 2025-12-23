macro write msg, msgSize, STDType
{
        mov rax, SYSFunc_write
        mov rdi, STDType
        mov rdx, msgSize
        lea rsi, [msg]
        syscall
}

macro read buf, size
{
        mov rax, SYSFunc_read
        mov rdi, 1
        lea rsi, [buf]
        mov rdx, size
        syscall
}

macro exit code
{
    mov rdi, code
    mov rax, SYSFunc_exit
    syscall
}