drawscene:
        push ax
        push bx
        push cx
        push dx
        push si
        push di
        call clearscreen
        mov ax, 1
.backdrop:
        xor bx, bx
        mov cx, 61
        mov dx, 0x08FA
        call fillrow
        inc ax
        cmp ax, 17
        jbe .backdrop
        xor ax, ax
        xor bx, bx
        mov cx, 80
        mov dx, 0x1F20
        call fillrow
        mov ax, 24
        mov dx, 0x7020
        call fillrow
        print 0, 30, 0x1F, strtitle
        print 24, 1, 0x70, strfooter
        print 5, 1, 0x6F, strentry1
        print 11, 1, 0x6F, strentry2
        print 2, 25, 0x03, strlabela
        print 15, 25, 0x03, strlabeld
        print 7, 20, 0x03, strlabels
        print 4, 40, 0x03, strlabelb
        xor si, si
.caps:
        mov al, [stationrow+si]
        xor ah, ah
        push ax
        pushi 59
        mov al, 0xDB
        mov ah, [capattr+si]
        push ax
        call putcell
        inc si
        cmp si, 5
        jb .caps
        pushi 2
        pushi 62
        pushi 15
        pushi 17
        pushi 0x03
        pushi boxsingle
        call drawbox
        print 3, 64, 0x0B, strmode
        print 5, 64, 0x0B, strscore
        print 6, 64, 0x0B, strmist
        print 7, 64, 0x0B, strtime
        print 8, 64, 0x0B, strspeed
        print 9, 64, 0x0B, strtrains
        print 11, 64, 0x0B, strswitch
        putc 5, 75, 0x072F
        putc 6, 75, 0x072F
        putc 7, 75, 0x0F3A
        mov si, strsingle
        mov di, strkeys1
        cmp byte [gamemode], 1
        je .modeset
        mov si, strcoop
        mov di, strkeys2
.modeset:
        pushi 3
        pushi 71
        pushi 0x0E
        push si
        call printstr
        pushi 21
        pushi 2
        pushi 0x0F
        push di
        call printstr
        print 19, 2, 0x07, strhelp1
        print 20, 2, 0x07, strhelp2
        pop di
        pop si
        pop dx
        pop cx
        pop bx
        pop ax
        ret

renderframe:
        call drawtrack
        call drawroutes
        call drawtrains
        call drawhud
        ret

stationlook:
        push ax
        push di
        mov al, [cells+bx+CELL_STATION]
        sub al, 'A'
        xor ah, ah
        mov di, ax
        mov dh, [stationattr+di]
        mov dl, [cells+bx+CELL_STATION]
        mov al, [cells+bx+CELL_SIDX]
        xor ah, ah
        mov di, ax
        cmp byte [stflash+di], 0
        je .done
        cmp byte [stflashbad+di], 0
        jne .bad
        mov dh, ATTR_FLASHOK
        jmp .done
.bad:
        mov dh, ATTR_FLASHBAD
        mov dl, 'X'
.done:
        pop di
        pop ax
        ret

drawtrack:
        push ax
        push bx
        push dx
        push si
        xor si, si
.cell:
        mov bx, si
        shl bx, 1
        shl bx, 1
        shl bx, 1
        mov al, [cells+bx+CELL_ROW]
        xor ah, ah
        push ax
        mov al, [cells+bx+CELL_COL]
        xor ah, ah
        push ax
        mov dl, [cells+bx+CELL_GLYPH]
        mov dh, ATTR_TRACK
        cmp byte [cells+bx+CELL_SWITCH], 0
        je .notswitch
        mov dh, ATTR_SWITCH
        jmp .emit
.notswitch:
        cmp byte [cells+bx+CELL_STATION], 0
        je .emit
        call stationlook
.emit:
        push dx
        call putcell
        inc si
        cmp si, CELLCOUNT
        jb .cell
        pop si
        pop dx
        pop bx
        pop ax
        ret

drawcellattr:
        push ax
        push bx
        push dx
        mov dx, ax
        xor ah, ah
        mov bx, ax
        shl bx, 1
        shl bx, 1
        shl bx, 1
        mov al, [cells+bx+CELL_ROW]
        xor ah, ah
        push ax
        mov al, [cells+bx+CELL_COL]
        xor ah, ah
        push ax
        mov dl, [cells+bx+CELL_GLYPH]
        push dx
        call putcell
        pop dx
        pop bx
        pop ax
        ret

drawroutes:
        push ax
        push bx
        push cx
        push si
        push di
        xor si, si
.switch:
        mov al, [switchcell+si]
        xor ah, ah
        mov bx, ax
        shl bx, 1
        shl bx, 1
        shl bx, 1
        xor di, di
.route:
        mov ah, ATTR_ROUTEOFF
        mov cl, [swstate+si]
        xor ch, ch
        cmp cx, di
        jne .gotattr
        mov ah, ATTR_ROUTEON
.gotattr:
        mov al, [cells+bx+CELL_NEXT0+di]
        call drawcellattr
        push bx
        mov bl, al
        xor bh, bh
        shl bx, 1
        shl bx, 1
        shl bx, 1
        mov al, [cells+bx+CELL_NEXT0]
        pop bx
        call drawcellattr
        inc di
        cmp di, 2
        jb .route
        inc si
        cmp si, 4
        jb .switch
        pop di
        pop si
        pop cx
        pop bx
        pop ax
        ret

drawtrains:
        push ax
        push bx
        push dx
        push si
        xor si, si
.train:
        mov al, [trcell+si]
        cmp al, NOTRAIN
        je .next
        xor ah, ah
        mov bx, ax
        shl bx, 1
        shl bx, 1
        shl bx, 1
        mov al, [cells+bx+CELL_ROW]
        xor ah, ah
        push ax
        mov al, [cells+bx+CELL_COL]
        xor ah, ah
        push ax
        mov dl, [trdest+si]
        mov bl, dl
        sub bl, 'A'
        xor bh, bh
        mov dh, [stationattr+bx]
        push dx
        call putcell
.next:
        inc si
        cmp si, MAXTRAINS
        jb .train
        pop si
        pop dx
        pop bx
        pop ax
        ret

drawhud:
        push ax
        push bx
        push cx
        push dx
        push si
        pushi 5
        pushi 73
        pushi 0x0F
        push word [score]
        call print2d
        pushi 5
        pushi 76
        pushi 0x07
        mov al, [wintarget]
        xor ah, ah
        push ax
        call print2d
        pushi 6
        pushi 73
        pushi 0x0C
        push word [mistakes]
        call print2d
        pushi 6
        pushi 76
        pushi 0x07
        pushi MAXMISTAKES
        call print2d
        mov ax, [seconds]
        mov bl, 60
        div bl
        mov dx, ax
        pushi 7
        pushi 73
        pushi 0x0F
        mov al, dl
        xor ah, ah
        push ax
        call print2d
        pushi 7
        pushi 76
        pushi 0x0F
        mov al, dh
        xor ah, ah
        push ax
        call print2d
        pushi 8
        pushi 71
        pushi 0x0E
        mov ax, strnormal
        cmp byte [speedapplied], 0
        je .speedset
        mov ax, strfast
.speedset:
        push ax
        call printstr
        xor bx, bx
        xor si, si
.count:
        cmp byte [trcell+si], NOTRAIN
        je .skip
        inc bx
.skip:
        inc si
        cmp si, MAXTRAINS
        jb .count
        pushi 9
        pushi 73
        pushi 0x0F
        push bx
        call print2d
        xor si, si
.sw:
        mov al, [swrow+si]
        xor ah, ah
        push ax
        mov al, [swcol+si]
        xor ah, ah
        push ax
        pushi 0x0E
        mov bl, [swstate+si]
        xor bh, bh
        mov ax, si
        shl ax, 1
        add ax, bx
        mov cl, 3
        shl ax, cl
        add ax, swlabel
        push ax
        call printstr
        inc si
        cmp si, 4
        jb .sw
        pop si
        pop dx
        pop cx
        pop bx
        pop ax
        ret
