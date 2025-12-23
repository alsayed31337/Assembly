macro atoi digits
{
    mov ax, digits
    call str2int
}

macro itoa digits
{
    mov al, digits
    call int2str
}