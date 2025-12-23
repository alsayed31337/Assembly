;; TODO:
;; write until null byte

macro write msg, msgSize, STDType, count
{
        mov rax, SYSFunc_write
        if count = 0
                mov rdi, STDType
        end if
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

macro readFd buf, size
{
        mov rax, SYSFunc_read
        mov rdi, 0
        mov rcx, buf
        mov rdx, size
        syscall
}

macro open filename, flags, mode
{
        mov rax, SYSFunc_open
        mov rdi, filename
        mov rsi, flags
        mov rdx, mode
        syscall
}

macro readFile fd, buf, size
{
        mov rax, SYSFunc_read
        mov rdi, fd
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