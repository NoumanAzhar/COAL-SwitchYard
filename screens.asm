initsystem:
        push ax
        push bx
        push cx
        push es
        mov ax, 0x0003
        int 0x10
        mov ax, 0x1003
        xor bl, bl
        int 0x10
        mov ah, 0x01
        mov cx, 0x2000
        int 0x10
        xor ax, ax
        mov es, ax
        mov ax, [es:0x046C]
        mov [seed], ax
        call hookvectors
        pop es
        pop cx
        pop bx
        pop ax
        ret

shutdown:
        call unhookvectors
        mov ax, 0x1003
        mov bl, 1
        int 0x10
        mov ax, 0x0003
        int 0x10
        mov ah, 0x09
        mov dx, strbye
        int 0x21
        mov ax, 0x4C00
        int 0x21

menuscreen:
        push bx
        push cx
        push dx
        push si
        call clearscreen
        pushi 3
        pushi 18
        pushi 5
        pushi 44
        pushi 0x0B
        pushi boxdouble
        call drawbox
        print 5, 30, 0x0F, strtitle
        print 9, 13, 0x07, strsub
        print 12, 28, 0x0F, strmenu1
        print 14, 28, 0x0F, strmenu2
        print 16, 28, 0x0F, strmenu3
        print 22, 9, 0x08, strmenukeys
        mov ax, 19
        mov bx, 24
        mov cx, 32
        mov dx, 0x07CD
        call fillrow
        xor si, si
.letters:
        pushi 19
        mov ax, si
        mov cl, 3
        shl ax, cl
        add ax, 27
        push ax
        mov ax, si
        add al, 'A'
        mov ah, [stationattr+si]
        push ax
        call putcell
        inc si
        cmp si, 4
        jb .letters
.wait:
        call getkey
        cmp al, SC_1
        je .single
        cmp al, SC_2
        je .coop
        cmp al, SC_ESC
        jne .wait
        xor al, al
        jmp .exit
.single:
        mov al, 1
        jmp .exit
.coop:
        mov al, 2
.exit:
        pop si
        pop dx
        pop cx
        pop bx
        ret

resultscreen:
        push bx
        push cx
        push dx
        push si
        push di
        call flushkeys
        mov di, 0x0A
        mov si, strwin
        mov bx, 24
        cmp byte [result], 1
        je .show
        mov di, 0x0C
        mov si, strlose
        mov bx, 25
.show:
        pushi 7
        pushi 18
        pushi 10
        pushi 44
        push di
        pushi boxdouble
        call drawbox
        pushi 8
        push bx
        push di
        push si
        call printstr
        print 10, 24, 0x07, strres1
        pushi 10
        pushi 46
        pushi 0x0F
        push word [score]
        call print2d
        print 11, 24, 0x07, strres2
        pushi 11
        pushi 46
        pushi 0x0F
        push word [mistakes]
        call print2d
        print 12, 24, 0x07, strres3
        mov ax, [seconds]
        mov bl, 60
        div bl
        mov dx, ax
        pushi 12
        pushi 46
        pushi 0x0F
        mov al, dl
        xor ah, ah
        push ax
        call print2d
        putc 12, 48, 0x0F3A
        pushi 12
        pushi 49
        pushi 0x0F
        mov al, dh
        xor ah, ah
        push ax
        call print2d
        print 14, 21, 0x0E, strres4
.wait:
        call getkey
        cmp al, SC_R
        je .replay
        cmp al, SC_M
        je .menu
        cmp al, SC_ESC
        jne .wait
        xor al, al
        jmp .exit
.replay:
        mov al, 1
        jmp .exit
.menu:
        mov al, 2
.exit:
        pop di
        pop si
        pop dx
        pop cx
        pop bx
        ret
