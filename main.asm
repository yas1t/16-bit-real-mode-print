[org 0x7c00]
bits 16

%define TEXT_BUFF 0xB800
%define COL 0x3f

start:
    cli
    mov ax, 0
    mov ds, ax

    mov ss, ax
    mov sp, ax
    sti

    mov ax, TEXT_BUFF ; mem area for
    mov es, ax

    mov bx, 0
    call clear

    mov dx, 0x0000
    call mv_cursor

    mov bx, 0
    mov si, msg
    call print_str
loop:
    jmp loop

clear:
    cmp bx, 4000 ; 80 x 25
    je .clear_done
    mov byte [es:bx], ' '
    inc bx
    mov byte [es:bx], COL
    inc bx
    jmp clear
.clear_done:
    ret

mv_cursor:
    mov ah, 0x02  ; cursor pos func
    mov bh, 0     ; page 0

    int 0x10
    ret

print_str:
.l_print_str:
    lodsb
    test al, al
    je .print_str_done

    mov [es:bx], al
    inc bx
    mov byte [es:bx], COL
    inc bx

    jmp .l_print_str
.print_str_done:
    ret

msg db "hello bruh", 0xa, 0

times 510 - ($ - $$) db 0
dw 0xAA55
