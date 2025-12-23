macro setCursor xPos, yPos
{
    mov word [rsp - 2], 0x5B1B
    write rsp - 2, 2, 1, 1
    write xPos, 2, 1, 1
    mov byte [rsp - 1], ";"
    write rsp - 1, 1, 1, 1
    write yPos, 2, 1, 1
    mov byte [rsp - 1], "H"
    write rsp - 1, 1, 1, 1
}
