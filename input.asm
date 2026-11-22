timerisr:
        inc word [cs:tickcount]
        jmp far [cs:oldtimer]

kbdisr:
        push ax
        push bx
        in al, 0x60
        xor ah, ah
        mov bx, ax
        and bx, 0x7F
        test al, 0x80
        jnz .release
        cmp byte [cs:keystate+bx], 0
        jne .eoi
        mov byte [cs:keystate+bx], 1
        mov bx, [cs:kbtail]
        mov [cs:kbbuf+bx], al
        inc bx
        and bx, 15
        cmp bx, [cs:kbhead]
        je .eoi
        mov [cs:kbtail], bx
        jmp .eoi
.release:
        mov byte [cs:keystate+bx], 0
.eoi:
        mov al, 0x20
        out 0x20, al
        pop bx
        pop ax
        iret

hookvectors:
        push ax
        push es
        xor ax, ax
        mov es, ax
        mov ax, [es:8*4]
        mov [oldtimer], ax
        mov ax, [es:8*4+2]
        mov [oldtimer+2], ax
        mov ax, [es:9*4]
        mov [oldkbd], ax
        mov ax, [es:9*4+2]
        mov [oldkbd+2], ax
        cli
        mov word [es:8*4], timerisr
        mov [es:8*4+2], cs
        mov word [es:9*4], kbdisr
        mov [es:9*4+2], cs
        sti
        pop es
        pop ax
        ret

unhookvectors:
        push ax
        push es
        xor ax, ax
        mov es, ax
        cli
        mov ax, [oldtimer]
        mov [es:8*4], ax
        mov ax, [oldtimer+2]
        mov [es:8*4+2], ax
        mov ax, [oldkbd]
        mov [es:9*4], ax
        mov ax, [oldkbd+2]
        mov [es:9*4+2], ax
        sti
        pop es
        pop ax
        ret

getkeynb:
        push bx
        mov bx, [kbhead]
        cmp bx, [kbtail]
        je .empty
        mov al, [kbbuf+bx]
        inc bx
        and bx, 15
        mov [kbhead], bx
        jmp .done
.empty:
        xor al, al
.done:
        pop bx
        ret

getkey:
.try:
        call getkeynb
        or al, al
        jnz .got
        hlt
        jmp .try
.got:
        ret

flushkeys:
        push ax
        mov ax, [kbtail]
        mov [kbhead], ax
        pop ax
        ret

keyhandler:
        push ax
        push bx
        push si
.next:
        call getkeynb
        or al, al
        jz .done
        cmp al, SC_ESC
        jne .lookup
        mov byte [quitflag], 1
        jmp .done
.lookup:
        mov si, [keytab]
.scan:
        mov ah, [si]
        cmp ah, 0xFF
        je .next
        cmp ah, al
        je .found
        add si, 2
        jmp .scan
.found:
        mov bl, [si+1]
        xor bh, bh
        xor byte [swstate+bx], 1
        mov byte [dirty], 1
        jmp .next
.done:
        pop si
        pop bx
        pop ax
        ret
