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
        add di, [drawbase]
        pop cx
        pop ax
        ret

putcell:
        push bp
        mov bp, sp
        push es
        push ax
        push bx
        push di
        mov ax, cs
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
        mov ax, cs
        mov es, ax
        mov ax, [bp+10]
        mov bx, [bp+8]
        call calcoffset
        mov si, [bp+4]
        mov ah, [bp+6]
        cld
printstr_next:
        lodsb
        or al, al
        jz printstr_done
        stosw
        jmp printstr_next
printstr_done:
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
        mov ax, cs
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
        mov ax, cs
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
        mov ax, cs
        mov es, ax
        pop ax
        call calcoffset
        cld
        mov ah, dh
        mov al, [si]
        stosw
        sub cx, 2
        jcxz hline_right
        mov al, [si+1]
hline_mid:
        stosw
        loop hline_mid
hline_right:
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
drawbox_rows:
        or di, di
        jz drawbox_bottom
        inc ax
        add si, 3
        call hline
        sub si, 3
        dec di
        jmp drawbox_rows
drawbox_bottom:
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

copybg:
        push ax
        push ds
        push es
        push si
        push di
        push cx
        mov ax, cs
        mov es, ax
        mov ds, ax
        mov si, bgarr
        mov di, bufarr
        mov cx, 2000
        cld
        rep movsw
        pop cx
        pop di
        pop si
        pop es
        pop ds
        pop ax
        ret

copyscreen:
        push ax
        push ds
        push es
        push si
        push di
        push cx
        mov ax, cs
        mov ds, ax
        mov si, bufarr
        mov ax, 0xB800
        mov es, ax
        xor di, di
        mov cx, 2000
        cld
        rep movsw
        pop cx
        pop di
        pop si
        pop es
        pop ds
        pop ax
        ret

cellpos:
        push bx
        xor ah, ah
        mov bx, ax
        shl bx, 1
        shl bx, 1
        shl bx, 1
        mov al, [cells+bx+1]   ; CELL_COL
        xor ah, ah
        mov cx, ax
        mov al, [cells+bx+0]   ; CELL_ROW
        xor ah, ah
        mov dx, ax
        pop bx
        ret

tilecell:
        push bx
        xor ah, ah
        mov bx, ax
        mov al, [tilechar+bx]
        cmp bx, 0   ; TL_H
        jne tilecell_notflat
        test cl, 1
        jz tilecell_done
        mov al, 0xD8
        jmp tilecell_done
tilecell_notflat:
        cmp bx, 1   ; TL_V
        jne tilecell_done
        test dl, 1
        jz tilecell_done
        mov al, 0xD7
tilecell_done:
        mov ah, 0x60   ; A_TRACK
        pop bx
        ret

tilerun:
        push bp
        mov bp, sp
        push ax
        push bx
        push cx
        push dx
        push si
        push di
        mov si, [bp+14]
        mov di, [bp+12]
        mov bx, [bp+10]
tilerun_next:
        mov cx, di
        mov dx, si
        mov ax, [bp+8]
        call tilecell
        push dx
        push cx
        push ax
        call putcell
        add si, [bp+6]
        add di, [bp+4]
        dec bx
        jnz tilerun_next
        pop di
        pop si
        pop dx
        pop cx
        pop bx
        pop ax
        pop bp
        ret 12

drawgrass:
        push ax
        push bx
        push cx
        push dx
        push di
        push es
        mov ax, cs
        mov es, ax
        mov word [grassseed], 0x2F6B
        mov di, [drawbase]
        mov cx, 2000
        cld
drawgrass_cell:
        mov ax, [grassseed]
        mov bx, 25173
        mul bx
        add ax, 13849
        mov [grassseed], ax
        mov al, ah
        and al, 15
        xor ah, ah
        mov bx, ax
        mov al, [grasschars+bx]
        mov ah, 0x2A   ; A_GRASS
        stosw
        loop drawgrass_cell
        pop es
        pop di
        pop dx
        pop cx
        pop bx
        pop ax
        ret

drawtrees:
        push ax
        push si
        xor si, si
drawtrees_tree:
        mov al, [treetab+si]
        cmp al, 0xFF
        je drawtrees_done
        xor ah, ah
        push ax
        mov al, [treetab+si+1]
        xor ah, ah
        push ax
        mov ax, si
        shr ax, 1
        and al, 1
        add al, 5
        mov ah, 0x2A   ; A_GRASS
        push ax
        call putcell
        add si, 2
        jmp drawtrees_tree
drawtrees_done:
        pop si
        pop ax
        ret

drawscenery:
        push ax
        push bx
        push cx
        push dx
        call drawgrass
        call drawtrees
        mov ax, 18
        mov bx, 71
        mov cx, 7
        mov dx, 0x19F7
        call fillrow
        inc ax
        call fillrow
        inc ax
        call fillrow
        pop dx
        pop cx
        pop bx
        pop ax
        ret

drawtunnel:
        push ax
        push bx
        push cx
        push dx
        mov bx, 10
        mov cx, 3
        dec ax
        mov dx, 0x28DC
        call fillrow
        inc ax
        mov dx, 0x0020
        call fillrow
        inc ax
        mov dx, 0x28DF
        call fillrow
        pop dx
        pop cx
        pop bx
        pop ax
        ret

drawbuilding:
        push bp
        mov bp, sp
        push ax
        push bx
        push cx
        push dx
        mov bx, [bp+6]
        mov ah, [stationcap+bx]
        mov al, 0xDC
        mov dx, ax
        mov ax, [bp+8]
        dec ax
        mov bx, 66   ; STCOL
        mov cx, 3
        call fillrow
        mov bx, [bp+6]
        mov ah, [stationcap+bx]
        mov al, 0xDF
        mov dx, ax
        mov ax, [bp+8]
        inc ax
        mov bx, 66   ; STCOL
        mov cx, 3
        call fillrow
        mov bx, [bp+6]
        mov ah, [stationbody+bx]
        mov al, 0x20
        mov dx, ax
        mov ax, [bp+8]
        mov bx, 66+1   ; STCOL
        mov cx, 2
        call fillrow
        push word [bp+8]
        mov ax, 66   ; STCOL
        push ax
        mov bx, [bp+6]
        mov ah, [stationbody+bx]
        mov al, [bp+4]
        push ax
        call putcell
        push word [bp+8]
        mov ax, 66+3   ; STCOL
        push ax
        mov bx, [bp+6]
        mov ah, [stationcap+bx]
        mov al, 0xDD
        push ax
        call putcell
        pop dx
        pop cx
        pop bx
        pop ax
        pop bp
        ret 6

drawstatic:
        push ax
        push bx
        push cx
        push dx
        push si
        mov word [drawbase], bgarr
        call drawscenery
        mov ax, 9
        call drawtunnel
        mov ax, 18
        call drawtunnel
        xor si, si
drawstatic_cells:
        mov bx, si
        shl bx, 1
        shl bx, 1
        shl bx, 1
        mov cl, [cells+bx+1]   ; CELL_COL
        xor ch, ch
        mov dl, [cells+bx+0]   ; CELL_ROW
        xor dh, dh
        mov al, [cells+bx+6]   ; CELL_TILE
        cmp al, 0xFF   ; TL_NONE
        je drawstatic_nextcell
        call tilecell
        push dx
        push cx
        push ax
        call putcell
drawstatic_nextcell:
        inc si
        cmp si, 227   ; CELLCOUNT
        jb drawstatic_cells
        xor si, si
drawstatic_badge:
        mov al, [switchcell+si]
        call cellpos
        push dx
        push cx
        mov ax, si
        add ax, '1'
        mov ah, 0x70   ; A_BADGE
        push ax
        call putcell
        inc si
        cmp si, 4
        jb drawstatic_badge
        xor si, si
drawstatic_station:
        mov al, [stationcell+si]
        call cellpos
        mov bl, [stationletter+si]
        sub bl, 'A'
        xor bh, bh
        push dx
        push bx
        mov al, [stationletter+si]
        xor ah, ah
        push ax
        call drawbuilding
        inc si
        cmp si, 5
        jb drawstatic_station
        xor ax, ax
        xor bx, bx
        mov cx, 80
        mov dx, 0x6020
        call fillrow
        mov ax, 1
        mov dx, 0x26DF
        call fillrow
        pop si
        pop dx
        pop cx
        pop bx
        pop ax
        ret

drawsignals:
        push ax
        push bx
        push cx
        push dx
        push si
        push di
        xor si, si
drawsignals_switch:
        mov al, [switchcell+si]
        xor ah, ah
        mov bx, ax
        shl bx, 1
        shl bx, 1
        shl bx, 1
        xor di, di
drawsignals_route:
        mov al, [cells+bx+2+di]   ; CELL_NEXT0
        call cellpos
        push dx
        push cx
        mov al, [swstate+si]
        xor ah, ah
        cmp ax, di
        mov ax, 0x6C07
        jne drawsignals_lamp
        mov ax, 0x6A07
drawsignals_lamp:
        push ax
        call putcell
        inc di
        cmp di, 2
        jb drawsignals_route
        inc si
        cmp si, 4
        jb drawsignals_switch
        pop di
        pop si
        pop dx
        pop cx
        pop bx
        pop ax
        ret

drawflashes:
        push ax
        push bx
        push cx
        push dx
        push si
        xor si, si
drawflashes_next:
        cmp byte [stflash+si], 0
        je drawflashes_skip
        mov al, [stationcell+si]
        call cellpos
        mov bx, cx
        mov ax, dx
        push ax
        push bx
        inc bx
        mov cx, 2
        mov dx, 0x7020
        call fillrow
        cmp byte [stflashbad+si], 0
        mov ax, 0x7458
        jne drawflashes_put
        mov ax, 0x72FB
drawflashes_put:
        push ax
        call putcell
drawflashes_skip:
        inc si
        cmp si, 5
        jb drawflashes_next
        pop si
        pop dx
        pop cx
        pop bx
        pop ax
        ret

drawtrains:
        push ax
        push bx
        push cx
        push dx
        push si
        xor si, si
drawtrains_train:
        mov al, [trcell+si]
        cmp al, 0xFF   ; NOTRAIN
        je drawtrains_next
        call cellpos
        push dx
        push cx
        mov bl, [trdest+si]
        sub bl, 'A'
        xor bh, bh
        mov ah, [stationbody+bx]
        mov al, [trdest+si]
        push ax
        call putcell
drawtrains_next:
        inc si
        cmp si, 8   ; MAXTRAINS
        jb drawtrains_train
        pop si
        pop dx
        pop cx
        pop bx
        pop ax
        ret

drawhud:
        push ax
        push bx
        push dx
        push si
        mov ax, [seconds]
        mov bl, 60
        div bl
        mov dx, ax
        mov ax, 0
        push ax
        mov ax, 10
        push ax
        mov ax, 0x6F
        push ax
        mov al, dl
        xor ah, ah
        push ax
        call print2d
        mov ax, 0
        push ax
        mov ax, 12
        push ax
        mov ax, 0x6F3A
        push ax
        call putcell
        mov ax, 0
        push ax
        mov ax, 13
        push ax
        mov ax, 0x6F
        push ax
        mov al, dh
        xor ah, ah
        push ax
        call print2d
        mov ax, 0
        push ax
        mov ax, 36
        push ax
        mov ax, 0x6AFB
        push ax
        call putcell
        mov ax, 0
        push ax
        mov ax, 38
        push ax
        mov ax, 0x6F
        push ax
        push word [score]
        call print2d
        mov ax, 0
        push ax
        mov ax, 40
        push ax
        mov ax, 0x682F
        push ax
        call putcell
        mov ax, 0
        push ax
        mov ax, 41
        push ax
        mov ax, 0x68
        push ax
        mov al, [wintarget]
        xor ah, ah
        push ax
        call print2d
        mov ax, 5   ; MAXMISTAKES
        sub ax, [mistakes]
        jns drawhud_hok
        xor ax, ax
drawhud_hok:
        mov bx, ax
        xor si, si
drawhud_heart:
        mov ax, 0
        push ax
        mov ax, si
        shl ax, 1
        add ax, 60
        push ax
        mov ax, 0x6C03
        cmp si, bx
        jb drawhud_show
        mov ax, 0x6803
drawhud_show:
        push ax
        call putcell
        inc si
        cmp si, 5   ; MAXMISTAKES
        jb drawhud_heart
        pop si
        pop dx
        pop bx
        pop ax
        ret

renderframe:
        push ax
        call copybg
        mov word [drawbase], bufarr
        call drawsignals
        call drawflashes
        call drawtrains
        call drawhud
        call copyscreen
        pop ax
        ret

menuscreen:
        push bx
        push cx
        push dx
        push si
        push di
        mov word [drawbase], bufarr
        call drawscenery
        mov ax, 12
        call drawtunnel
        mov ax, 12
        push ax
        mov ax, 13
        push ax
        mov ax, 6
        push ax
        mov ax, 0   ; TL_H
        push ax
        mov ax, 0
        push ax
        mov ax, 1
        push ax
        call tilerun
        mov ax, 12
        push ax
        mov ax, 19
        push ax
        mov ax, 1
        push ax
        mov ax, 5   ; TL_NSW
        push ax
        mov ax, 0
        push ax
        mov ax, 0
        push ax
        call tilerun
        mov ax, 8
        push ax
        mov ax, 19
        push ax
        mov ax, 4
        push ax
        mov ax, 1   ; TL_V
        push ax
        mov ax, 1
        push ax
        mov ax, 0
        push ax
        call tilerun
        mov ax, 7
        push ax
        mov ax, 19
        push ax
        mov ax, 1
        push ax
        mov ax, 2   ; TL_SE
        push ax
        mov ax, 0
        push ax
        mov ax, 0
        push ax
        call tilerun
        mov ax, 7
        push ax
        mov ax, 20
        push ax
        mov ax, 46
        push ax
        mov ax, 0   ; TL_H
        push ax
        mov ax, 0
        push ax
        mov ax, 1
        push ax
        call tilerun
        mov ax, 13
        push ax
        mov ax, 19
        push ax
        mov ax, 4
        push ax
        mov ax, 1   ; TL_V
        push ax
        mov ax, 1
        push ax
        mov ax, 0
        push ax
        call tilerun
        mov ax, 17
        push ax
        mov ax, 19
        push ax
        mov ax, 1
        push ax
        mov ax, 3   ; TL_NE
        push ax
        mov ax, 0
        push ax
        mov ax, 0
        push ax
        call tilerun
        mov ax, 17
        push ax
        mov ax, 20
        push ax
        mov ax, 46
        push ax
        mov ax, 0   ; TL_H
        push ax
        mov ax, 0
        push ax
        mov ax, 1
        push ax
        call tilerun
        mov ax, 11
        push ax
        mov ax, 19
        push ax
        mov ax, 0x6A07
        push ax
        call putcell
        mov ax, 13
        push ax
        mov ax, 19
        push ax
        mov ax, 0x6C07
        push ax
        call putcell
        mov ax, 12
        push ax
        mov ax, 15
        push ax
        mov ax, 0x4F41
        push ax
        call putcell
        mov ax, 7
        push ax
        mov ax, 0
        push ax
        mov ax, '1'
        push ax
        call drawbuilding
        mov ax, 17
        push ax
        mov ax, 1
        push ax
        mov ax, '2'
        push ax
        call drawbuilding
        mov ax, 3
        push ax
        mov ax, 22
        push ax
        mov ax, 3
        push ax
        mov ax, 36
        push ax
        mov ax, 0x6E
        push ax
        mov ax, boxdouble
        push ax
        call drawbox
        mov ax, 19
        push ax
        mov ax, 22
        push ax
        mov ax, 3
        push ax
        mov ax, 36
        push ax
        mov ax, 0x6E
        push ax
        mov ax, boxdouble
        push ax
        call drawbox
        mov ax, 4
        push ax
        mov ax, 28
        push ax
        mov ax, 0x6E
        push ax
        mov ax, strkey1
        push ax
        call printstr
        mov ax, 4
        push ax
        mov ax, 31
        push ax
        mov ax, 0x6F
        push ax
        mov ax, strsingle
        push ax
        call printstr
        mov ax, 20
        push ax
        mov ax, 28
        push ax
        mov ax, 0x6E
        push ax
        mov ax, strkey2
        push ax
        call printstr
        mov ax, 20
        push ax
        mov ax, 31
        push ax
        mov ax, 0x6F
        push ax
        mov ax, strcoop
        push ax
        call printstr
        call copyscreen
menuscreen_wait:
        call getkey
        cmp al, 0x02   ; SC_1
        je menuscreen_single
        cmp al, 0x03   ; SC_2
        je menuscreen_coop
        cmp al, 0x01   ; SC_ESC
        jne menuscreen_wait
        xor al, al
        jmp menuscreen_exit
menuscreen_single:
        mov al, 1
        jmp menuscreen_exit
menuscreen_coop:
        mov al, 2
menuscreen_exit:
        pop di
        pop si
        pop dx
        pop cx
        pop bx
        ret

resultscreen:
        push ax
        call flushkeys
        mov word [drawbase], bufarr
        mov ax, 8
        push ax
        mov ax, 24
        push ax
        mov ax, 7
        push ax
        mov ax, 32
        push ax
        mov ax, 0x6E
        push ax
        mov ax, boxdouble
        push ax
        call drawbox
        cmp byte [result], 1
        jne resultscreen_lose
        mov ax, 10
        push ax
        mov ax, 36
        push ax
        mov ax, 0x6A
        push ax
        mov ax, strwin
        push ax
        call printstr
        jmp resultscreen_options
resultscreen_lose:
        mov ax, 10
        push ax
        mov ax, 35
        push ax
        mov ax, 0x6C
        push ax
        mov ax, strlose
        push ax
        call printstr
resultscreen_options:
        mov ax, 12
        push ax
        mov ax, 28
        push ax
        mov ax, 0x6F
        push ax
        mov ax, stropts
        push ax
        call printstr
        call copyscreen
        pop ax
resultscreen_wait:
        call getkey
        cmp al, 0x13   ; SC_R
        je resultscreen_replay
        cmp al, 0x01   ; SC_ESC
        jne resultscreen_wait
        xor al, al
        ret
resultscreen_replay:
        mov al, 1
        ret

tilechar:       db 0xCD, 0xBA, 0xC9, 0xC8, 0xCC, 0xB9, 0xCA, 0xCB
stationbody:    db 0x4F, 0x1F, 0x3F, 0x5F
stationcap:     db 0x24, 0x21, 0x23, 0x25
grasschars:     db ' ', ',', ' ', ' ', '.', ' ', ' ', '"', ' ', ' ', 0x27, ' ', ' ', '`', ' ', '.'

treetab:        db 3, 3, 5, 7, 8, 2, 12, 6, 15, 3, 20, 5, 23, 8, 23, 2, 14, 8, 4, 14
                db 3, 74, 6, 77, 10, 72, 14, 75, 11, 77, 15, 72, 23, 73, 3, 68, 24, 77
                db 3, 30, 4, 50, 3, 60, 7, 28, 8, 44, 7, 58, 11, 42, 10, 55, 12, 60
                db 15, 28, 14, 38, 15, 58, 18, 35, 19, 50, 18, 60, 20, 28
                db 23, 30, 23, 50, 24, 62, 22, 45
                db 0xFF

boxdouble:      db 0xC9, 0xCD, 0xBB, 0xBA, ' ', 0xBA, 0xC8, 0xCD, 0xBC

strkey1:        db '1', 0
strkey2:        db '2', 0
strsingle:      db 'SINGLE PLAYER', 0
strcoop:        db 'TWO PLAYER CO-OP', 0
strwin:         db 'YOU WIN', 0
strlose:        db 'GAME OVER', 0
stropts:        db 'R  REPLAY     ESC  EXIT', 0
