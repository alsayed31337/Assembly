;; TODO:
;; write until null byte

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

macro open filename, flag ;, mode
{
        mov rdi, filename
        mov rsi, flag
        mov rax, SYSFunc_open
        ; mov rdx, mode
        syscall
}

macro readFile fd, buf, size
{
        mov rdi, fd
        lea rsi, [buf]
        mov rdx, size
        mov rax, SYSFunc_read
        syscall
}


macro exit code
{
    mov rdi, code
    mov rax, SYSFunc_exit
    syscall
}