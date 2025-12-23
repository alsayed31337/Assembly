str2int:
    push rbx
    push rcx
    
    mov bx, ax
    xor ax, ax
    mov cx, 10
    mov al, bl
    sub ax, 0x30
    mul cx
    xor cx, cx
    mov cl, bh
    sub cl, 0x30
    add ax, cx

    pop rcx
    pop rbx
    ret

int2str:
    push rdx
    push rcx
    xor dx, dx
    xor ah, ah

    mov cx, 10d
    div cx
    add al, 0x30
    mov ah, dl
    add ah, 0x30

    pop rcx
    pop rdx
    ret