macro indexOf string, character
{
    ; rax: returned value
    ; rbx: string
    ; rcx: character
    mov rbx, string
    mov rcx, character
    call indexOf
}