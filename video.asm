calcoffset:
        push ax
        push cx
        mov di, ax
        mov cl, 4
        shl di, cl
        mov cl, 6
        shl ax, cl
        add di, ax
        add di, bx
        shl di, 1
        pop cx
        pop ax
        ret

clearscreen:
        push es
        push ax
        push cx
        push di
        mov ax, VIDEOSEG
        mov es, ax
        xor di, di
        mov cx, 2000
        mov ax, 0x0720
        cld
        rep stosw
        pop di
        pop cx
        pop ax
        pop es
        ret

putcell:
        push bp
        mov bp, sp
        push es
        push ax
        push bx
        push di
        mov ax, VIDEOSEG
        mov es, ax
        mov ax, [bp+8]
        mov bx, [bp+6]
        call calcoffset
        mov ax, [bp+4]
        mov [es:di], ax
        pop di
        pop bx
        pop ax
        pop es
        pop bp
        ret 6

printstr:
        push bp
        mov bp, sp
        push es
        push ax
        push bx
        push si
        push di
        mov ax, VIDEOSEG
        mov es, ax
        mov ax, [bp+10]
        mov bx, [bp+8]
        call calcoffset
        mov si, [bp+4]
        mov ah, [bp+6]
        cld
.next:
        lodsb
        or al, al
        jz .done
        stosw
        jmp .next
.done:
        pop di
        pop si
        pop bx
        pop ax
        pop es
        pop bp
        ret 8

print2d:
        push bp
        mov bp, sp
        push es
        push ax
        push bx
        push di
        mov ax, VIDEOSEG
        mov es, ax
        mov ax, [bp+10]
        mov bx, [bp+8]
        call calcoffset
        mov ax, [bp+4]
        mov bl, 10
        div bl
        add ax, 0x3030
        mov bx, ax
        mov ah, [bp+6]
        mov al, bl
        stosw
        mov al, bh
        stosw
        pop di
        pop bx
        pop ax
        pop es
        pop bp
        ret 8

fillrow:
        push es
        push ax
        push cx
        push di
        push ax
        mov ax, VIDEOSEG
        mov es, ax
        pop ax
        call calcoffset
        mov ax, dx
        cld
        rep stosw
        pop di
        pop cx
        pop ax
        pop es
        ret

hline:
        push ax
        push cx
        push di
        push es
        push ax
        mov ax, VIDEOSEG
        mov es, ax
        pop ax
        call calcoffset
        cld
        mov ah, dh
        mov al, [si]
        stosw
        sub cx, 2
        jcxz .right
        mov al, [si+1]
.mid:
        stosw
        loop .mid
.right:
        mov al, [si+2]
        stosw
        pop es
        pop di
        pop cx
        pop ax
        ret

drawbox:
        push bp
        mov bp, sp
        push ax
        push bx
        push cx
        push dx
        push si
        push di
        mov ax, [bp+14]
        mov bx, [bp+12]
        mov cx, [bp+8]
        mov dh, [bp+6]
        mov si, [bp+4]
        mov di, [bp+10]
        sub di, 2
        call hline
.rows:
        or di, di
        jz .bottom
        inc ax
        add si, 3
        call hline
        sub si, 3
        dec di
        jmp .rows
.bottom:
        inc ax
        add si, 6
        call hline
        pop di
        pop si
        pop dx
        pop cx
        pop bx
        pop ax
        pop bp
        ret 12
