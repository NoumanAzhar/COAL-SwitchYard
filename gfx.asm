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
        push dx
        mov dx, 0x3DA          ; wait for the start of vertical retrace to avoid tearing
copyscreen_w1:
        in al, dx
        test al, 8
        jnz copyscreen_w1
copyscreen_w2:
        in al, dx
        test al, 8
        jz copyscreen_w2
        mov ax, cs
        mov ds, ax
        mov si, bufarr
        mov ax, 0xB800
        mov es, ax
        xor di, di
        mov cx, 2000
        cld
        rep movsw
        pop dx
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

; ---------------------------------------------------------------------------
; Game screen graphics (text mode 80x25, video memory 0xB800 only)
;   row 0      HUD: TIME | SCORE | hearts on black
;   row 1      double yellow rule
;   rows 2-24  grass field, yellow frame on the left and bottom, river on the right
; Track layout (row, column):
;   spine columns 14-15 (rows 5-22), entries at rows 9 and 19 (columns 3-14),
;   stations A,B,C,D,D at rows 5,8,13,16,22 (columns 68-71)
; ---------------------------------------------------------------------------

drawgrass:
        push ax
        push cx
        push di
        push es
        mov ax, cs
        mov es, ax
        mov di, [drawbase]
        mov ax, 0x2220          ; green on green, blank
        mov cx, 2000
        cld
        rep stosw
        pop es
        pop di
        pop cx
        pop ax
        ret

setfont:                        ; text mode stays 80x25 at 0xB800; four unused characters get thin strips
        push ax
        push bx
        push cx
        push dx
        push bp
        push es
        mov ax, cs
        mov es, ax
        mov bp, trackfont
        mov ax, 0x1100          ; INT 10h AX=1100h: load user character bitmaps
        mov bx, 0x1000          ; 16 bytes per character, block 0
        mov cx, 7
        mov dx, 0xD0            ; characters 0xD0..0xD6 (0xC0-0xDF keep their 9th pixel column joined)
        int 0x10
        pop es
        pop bp
        pop dx
        pop cx
        pop bx
        pop ax
        ret

setpalette:                     ; text mode stays 80x25 at 0xB800; only colour 5 is redefined
        push ax
        push bx
        push cx
        push dx
        mov ax, 0x1010          ; INT 10h AX=1010h: set one DAC colour register
        mov bx, 5               ; attribute colour 5 (magenta) becomes dark green
        xor dh, dh              ; red
        mov ch, 24              ; green
        xor cl, cl              ; blue
        int 0x10
        pop dx
        pop cx
        pop bx
        pop ax
        ret

drawscenery:
        push ax
        push bx
        push cx
        push dx
        push si
        call drawgrass
        mov ax, 24
        xor bx, bx
        mov cx, 80
        mov dx, 0x0720          ; black margin under the field
        call fillrow
        mov ax, 2
drawscenery_river:
        mov bx, 72
        mov cx, 1
        mov dx, 0x7020          ; grey river bank
        call fillrow
        mov bx, 73
        mov cx, 7
        mov dx, 0x1720          ; blue water
        call fillrow
        inc ax
        cmp ax, 24
        jb drawscenery_river
        mov ax, 2
drawscenery_left:
        xor bx, bx
        mov cx, 1
        mov dx, 0x2EDD          ; yellow frame, left side (left half block)
        call fillrow
        inc ax
        cmp ax, 23
        jb drawscenery_left
        xor bx, bx              ; ax = 23: frame along the bottom of the field
        mov cx, 72
        mov dx, 0x2EDC          ; lower half block
        call fillrow
        mov ax, 2
drawscenery_dash:
        mov bx, 74
        mov dx, 0x19C4          ; light blue ripple marks every 5 rows
        call wordat
        mov bx, 77
        call wordat
        add ax, 5
        cmp ax, 23
        jb drawscenery_dash
        mov si, tufts
drawscenery_tuft:
        mov al, [si]
        cmp al, 0xFF
        je drawscenery_tuftdone
        xor ah, ah              ; ax = row
        mov bl, [si+1]
        xor bh, bh              ; bx = column
        mov dx, 0x2A22          ; light green grass tuft
        call wordat
        add si, 2
        jmp drawscenery_tuft
drawscenery_tuftdone:
        mov si, bushes
drawscenery_bush:
        mov al, [si]
        cmp al, 0xFF
        je drawscenery_bushdone
        xor ah, ah              ; ax = row of the light top
        mov bl, [si+1]
        xor bh, bh              ; bx = left column of the wide dark base
        inc bx
        mov cx, 3
        mov dx, 0x2ADC          ; light green top
        call fillrow
        dec bx
        inc ax
        mov cx, 5
        mov dx, 0x5020          ; solid dark green base (colour 5 = dark green, see setpalette)
        call fillrow
        add si, 2
        jmp drawscenery_bush
drawscenery_bushdone:
        mov ax, 3
        mov bx, 1
        call drawpine           ; tree directly above tunnel 1 (rows 3-6)
        mov ax, 19
        mov bx, 1
        call drawpine           ; tree directly below tunnel 2 (rows 19-22)
        pop si
        pop dx
        pop cx
        pop bx
        pop ax
        ret

drawtunnel:                     ; ax = row of the entry track; thin grey outline, black opening
        push ax
        push bx
        push cx
        push dx
        mov bx, 1
        mov cx, 2
        dec ax
        mov dx, 0x28D3          ; thin roof (strip along the bottom of the row above)
        call fillrow
        inc ax
        mov dx, 0x08D5          ; thin left wall on black
        call wordat
        inc bx
        mov dx, 0x08D6          ; thin right wall on black
        call wordat
        dec bx
        inc ax
        mov dx, 0x28D4          ; thin floor (strip along the top of the row below)
        call fillrow
        pop dx
        pop cx
        pop bx
        pop ax
        ret

drawbuilding:                   ; params: row, station index, letter. One black row centred on the track, thin grey caps.
        push bp
        mov bp, sp
        push ax
        push bx
        push cx
        push dx
        mov ax, [bp+8]
        dec ax
        mov bx, 68              ; station column (box is columns 68-70, column 71 stays grass)
        mov cx, 3
        mov dx, 0x27D3          ; thin grey cap above the box
        call fillrow
        inc ax
        mov dx, 0x0F20          ; black body
        call fillrow
        inc ax
        mov dx, 0x27D4          ; thin grey cap below the box (strip along the top of the row)
        call fillrow
        push word [bp+8]
        mov ax, 69
        push ax
        mov ah, 0x0F            ; white letter on black
        mov al, [bp+4]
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
        call setpalette
        call setfont
        call drawscenery
        mov ax, 8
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
        cmp al, 1      ; TL_V: spine, two columns wide
        je drawstatic_spine
        push dx
        push cx
        mov ax, 0x6ED0          ; horizontal track glyph: yellow rails and sleepers on brown
        push ax
        call putcell
        jmp drawstatic_nextcell
drawstatic_spine:
        push dx
        push cx
        mov ax, 0x6ED2          ; right half of the spine (glyph)
        push ax
        call putcell
        dec cx
        push dx
        push cx
        mov ax, 0x6ED1          ; left half of the spine (glyph)
        push ax
        call putcell
drawstatic_nextcell:
        inc si
        cmp si, 255   ; CELLCOUNT
        jb drawstatic_cells
        xor si, si
drawstatic_badge:
        mov al, [switchcell+si]
        call cellpos
        mov ax, dx
        mov bx, cx
        push ax                 ; row, column for the digit
        push bx
        dec bx
        mov cx, 2
        mov dx, 0x0F20          ; black switch box, two columns wide
        call fillrow
        mov ax, si
        add ax, '1'
        mov ah, 0x0F            ; white digit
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
        mov dx, 0x0F20          ; HUD bar: black
        call fillrow
        mov ax, 1
        mov dx, 0x0ECD          ; double yellow rule under the HUD
        call fillrow
        xor ax, ax
        mov bx, 8
        mov dx, 0x0F
        mov si, strtime
        call strat
        mov bx, 34
        mov si, strscore
        call strat
        mov bx, 26
        mov dx, 0x0EB3          ; yellow separators
        call wordat
        mov bx, 53
        call wordat
        pop si
        pop dx
        pop cx
        pop bx
        pop ax
        ret

drawsignals:                    ; white arrow on the first cell of each switch's selected route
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
        shl bx, 1               ; bx = record of the switch cell
        mov al, [swstate+si]
        xor ah, ah
        mov di, ax
        mov al, [cells+bx+2+di] ; CELL_NEXT0 + selected route
        xor ah, ah
        mov di, ax
        shl di, 1
        shl di, 1
        shl di, 1               ; di = record of the next cell
        mov dl, [cells+di+0]    ; CELL_ROW
        xor dh, dh
        mov cl, [cells+di+1]    ; CELL_COL
        xor ch, ch
        mov al, 0x10            ; right arrow
        cmp dl, [cells+bx+0]
        je drawsignals_put
        mov al, 0x1F            ; down arrow
        ja drawsignals_put
        mov al, 0x1E            ; up arrow
drawsignals_put:
        mov ah, 0x6F            ; white on brown
        push dx
        push cx
        push ax
        call putcell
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
        mov cx, 3
        mov dx, 0x7020          ; grey flash over the station box
        call fillrow
        push ax
        inc bx
        push bx
        cmp byte [stflashbad+si], 0
        mov ax, 0x7458          ; red X: wrong station
        jne drawflashes_put
        mov ax, 0x72FB          ; green tick: delivered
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

drawtrains:                     ; black box with the destination letter
        push ax
        push bx
        push cx
        push dx
        push si
        xor si, si
drawtrains_pad:                 ; pass 1: black padding beside every train
        mov al, [trcell+si]
        cmp al, 0xFF   ; NOTRAIN
        je drawtrains_padnext
        call cellpos
        mov ax, dx
        mov bx, cx
        dec bx
        mov dx, 0x0F20
        call wordat             ; left padding
        mov bl, [trcell+si]
        xor bh, bh
        shl bx, 1
        shl bx, 1
        shl bx, 1
        cmp byte [cells+bx+6], 0   ; only horizontal track gets right padding
        jne drawtrains_padnext
        mov bx, cx
        inc bx
        call wordat
drawtrains_padnext:
        inc si
        cmp si, 8   ; MAXTRAINS
        jb drawtrains_pad
        xor si, si
drawtrains_letter:              ; pass 2: letters, so neighbouring trains never hide each other
        mov al, [trcell+si]
        cmp al, 0xFF   ; NOTRAIN
        je drawtrains_next
        call cellpos
        push dx
        push cx
        mov ah, 0x0F
        mov al, [trdest+si]
        push ax
        call putcell
drawtrains_next:
        inc si
        cmp si, 8   ; MAXTRAINS
        jb drawtrains_letter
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
        mov dx, ax              ; dl = minutes, dh = seconds
        xor ax, ax
        push ax
        mov ax, 14
        push ax
        mov ax, 0x0F
        push ax
        mov al, dl
        xor ah, ah
        push ax
        call print2d            ; minutes
        xor ax, ax
        push ax
        mov ax, 16
        push ax
        mov ax, 0x0F3A
        push ax
        call putcell            ; colon
        xor ax, ax
        push ax
        mov ax, 17
        push ax
        mov ax, 0x0F
        push ax
        mov al, dh
        xor ah, ah
        push ax
        call print2d            ; seconds
        xor ax, ax
        push ax
        mov ax, 41
        push ax
        mov ax, 0x0F
        push ax
        push word [score]
        call print2d            ; score
        xor ax, ax
        push ax
        mov ax, 43
        push ax
        mov ax, 0x0F2F
        push ax
        call putcell            ; slash
        xor ax, ax
        push ax
        mov ax, 44
        push ax
        mov ax, 0x0F
        push ax
        mov al, [wintarget]
        xor ah, ah
        push ax
        call print2d            ; deliveries needed to win
        mov ax, 5
        sub ax, [mistakes]
        jns drawhud_hok
        xor ax, ax
drawhud_hok:
        mov bx, ax              ; bx = hearts left
        xor si, si
drawhud_heart:
        xor ax, ax
        push ax
        mov ax, si
        shl ax, 1
        add ax, 62
        push ax
        mov ax, 0x0C03          ; red heart
        cmp si, bx
        jb drawhud_show
        mov ax, 0x0803          ; lost heart: dark grey
drawhud_show:
        push ax
        call putcell
        inc si
        cmp si, 5
        jb drawhud_heart
        pop si
        pop dx
        pop bx
        pop ax
        ret

drawpine:                       ; ax=row, bx=left column of a 5 wide pine tree on grass
        push ax
        push bx
        push cx
        push dx
        inc bx
        inc bx
        mov cx, 1
        mov dx, 0x2A1E          ; light green triangles
        call fillrow
        inc ax
        dec bx
        mov cx, 3
        call fillrow
        inc ax
        dec bx
        mov cx, 5
        call fillrow
        inc ax
        inc bx
        inc bx
        mov dx, 0x26DB          ; brown trunk
        call wordat
        pop dx
        pop cx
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

strat:                          ; ax=row, bx=column, dx=attribute (low byte), si=string
        push ax
        push bx
        push dx
        push si
        call printstr
        ret

wordat:                         ; ax=row, bx=column, dx=character + attribute word
        push ax
        push bx
        push dx
        call putcell
        ret

drawtree:                       ; ax=row, bx=left column of a 5 wide tree
        push ax
        push bx
        push cx
        push dx
        inc bx
        inc bx
        mov cx, 1
        mov dx, 0x0A1E          ; light green triangles
        call fillrow
        inc ax
        dec bx
        mov cx, 3
        call fillrow
        inc ax
        dec bx
        mov cx, 5
        call fillrow
        inc ax
        inc bx
        inc bx
        mov dx, 0x06DB          ; brown trunk
        call wordat
        pop dx
        pop cx
        pop bx
        pop ax
        ret

drawlight:                      ; ax=row, bx=centre column, dx=top lamp word, si=bottom lamp word
        push ax
        push bx
        push cx
        push dx
        push di
        mov di, ax
        push dx
        dec bx
        mov cx, 3
        mov dx, 0x7020          ; grey housing
        call fillrow
        inc ax
        call fillrow
        inc bx
        pop dx
        mov ax, di
        call wordat             ; top lamp
        mov dx, si
        inc ax
        call wordat             ; bottom lamp
        mov dx, 0x08DB          ; post
        mov cx, 5
drawlight_post:
        inc ax
        call wordat
        loop drawlight_post
        mov dx, 0x07DC          ; base
        dec bx
        mov cx, 3
        inc ax
        call fillrow
        pop di
        pop dx
        pop cx
        pop bx
        pop ax
        ret

drawmenustatic:
        push ax
        push bx
        push cx
        push dx
        push si
        xor ax, ax
        push ax                 ; row 0
        push ax                 ; column 0
        mov ax, 25
        push ax                 ; height
        mov ax, 80
        push ax                 ; width
        mov ax, 0x0E
        push ax                 ; yellow on black
        mov ax, boxdouble
        push ax
        call drawbox            ; frame around the whole screen
        mov ax, 5
        mov bx, 30
        mov dx, 0x0E
        mov si, strtitle
        call strat
        mov bx, 3
        mov cx, 25
        mov dx, 0x0ECD          ; rail
        call fillrow
        mov bx, 51
        call fillrow
        mov ax, 7
        mov bx, 26
        mov dx, 0x0B
        mov si, strsub
        call strat
        mov ax, 10
        push ax
        mov ax, 22
        push ax
        mov ax, 7
        push ax
        mov ax, 36
        push ax
        mov ax, 0x0E
        push ax
        mov ax, boxdouble
        push ax
        call drawbox            ; menu box
        mov ax, 19
        mov bx, 34
        mov dx, 0x0B
        mov si, strpress
        call strat
        mov bx, 3
        mov cx, 29
        mov dx, 0x0ECD
        call fillrow
        mov bx, 47
        call fillrow
        mov ax, 11
        mov bx, 3
        call drawtree
        mov bx, 72
        call drawtree
        mov ax, 14
        mov bx, 14
        call drawtree
        mov bx, 61
        call drawtree
        mov ax, 11
        mov bx, 10
        mov dx, 0x7C07          ; red lamp
        mov si, 0x7807          ; lamp off
        call drawlight
        mov bx, 69
        mov dx, 0x7A07          ; green lamp
        mov si, 0x7207
        call drawlight
        pop si
        pop dx
        pop cx
        pop bx
        pop ax
        ret

drawmenuopts:
        push ax
        push bx
        push cx
        push dx
        push si
        push di
        xor si, si              ; si = option number 0 or 1
drawmenuopts_next:
        mov al, [menusel]
        xor ah, ah
        mov dx, 0x0F20          ; not selected: white on black
        cmp ax, si
        jne drawmenuopts_row
        mov dx, 0x1E20          ; selected: yellow on blue
drawmenuopts_row:
        mov ax, si
        shl ax, 1
        add ax, 12
        mov di, ax              ; di = screen row of this option
        mov bx, 24
        mov cx, 32
        call fillrow            ; bar behind the option
        cmp dh, 0x1E
        jne drawmenuopts_digit
        mov ax, di
        mov bx, 25
        push dx
        mov dx, 0x1E10          ; arrow
        call wordat
        pop dx
drawmenuopts_digit:
        mov ax, si
        add al, '1'
        mov ah, dh
        push dx
        mov dx, ax
        mov ax, di
        mov bx, 29
        call wordat
        pop dx
        mov dl, dh              ; dl = attribute for the text
        mov ax, strsingle
        or si, si
        jz drawmenuopts_text
        mov ax, strcoop
drawmenuopts_text:
        push si
        mov si, ax
        mov ax, di
        mov bx, 32
        call strat
        pop si
        inc si
        cmp si, 2
        jb drawmenuopts_next
        pop di
        pop si
        pop dx
        pop cx
        pop bx
        pop ax
        ret

menuscreen:
        push bx
        push cx
        push dx
        push si
        push di
        mov word [drawbase], bufarr
        call drawmenustatic
        mov byte [menusel], 0
menuscreen_show:
        call drawmenuopts
        call copyscreen
menuscreen_wait:
        call getkey
        cmp al, 0x02            ; key 1 starts single player at once
        je menuscreen_one
        cmp al, 0x03            ; key 2 starts multiplayer at once
        je menuscreen_two
        cmp al, 0x1C            ; ENTER starts the highlighted mode
        je menuscreen_go
        cmp al, 0x01            ; ESC leaves the program
        je menuscreen_quit
        cmp al, 0x48            ; arrow up highlights single player
        je menuscreen_first
        cmp al, 0x50            ; arrow down highlights multiplayer
        jne menuscreen_wait
        mov byte [menusel], 1
        jmp menuscreen_show
menuscreen_first:
        mov byte [menusel], 0
        jmp menuscreen_show
menuscreen_one:
        mov al, 1
        jmp menuscreen_exit
menuscreen_two:
        mov al, 2
        jmp menuscreen_exit
menuscreen_go:
        mov al, [menusel]
        inc al                  ; 1 = single player, 2 = co-op
        jmp menuscreen_exit
menuscreen_quit:
        xor al, al
menuscreen_exit:
        pop di
        pop si
        pop dx
        pop cx
        pop bx
        ret

; ---------------------------------------------------------------
; Shared two-option popup (pause menu and win/lose screen).
; Set cbtitle/cbtcol/cbtattr/cbopt1/cbopt2/cbkey1/cbkey2/cbesc first.
; Returns al = 0 for option 1, al = 1 for option 2.
; Keys: UP/DOWN to highlight, ENTER to choose, hotkeys, ESC = cbesc.
; ---------------------------------------------------------------
drawchoicebox:
        push ax
        push bx
        push cx
        push dx
        push si
        push di
        mov word [drawbase], bufarr
        mov ax, 8
        push ax
        mov ax, 24
        push ax
        mov ax, 8
        push ax
        mov ax, 32
        push ax
        mov ax, 0x1E
        push ax
        mov ax, boxdouble
        push ax
        call drawbox
        mov ax, 10
        push ax
        mov ax, [cbtcol]
        push ax
        mov ax, [cbtattr]
        push ax
        mov ax, [cbtitle]
        push ax
        call printstr
        xor di, di
drawchoicebox_next:
        mov dx, 0x1F20          ; not selected: white on the box's blue
        cmp [cbsel], di
        jne drawchoicebox_row
        mov dx, 0x7020          ; selected: black on light grey bar
drawchoicebox_row:
        mov ax, di
        add ax, 12
        mov bx, 25
        mov cx, 30
        call fillrow            ; bar behind the option
        cmp dh, 0x70
        jne drawchoicebox_text
        push dx
        mov ax, di
        add ax, 12
        mov bx, 27
        mov dx, 0x7010          ; arrow
        call wordat
        pop dx
drawchoicebox_text:
        mov dl, dh              ; dl = attribute for the text
        mov si, [cbopt1]
        or di, di
        jz drawchoicebox_print
        mov si, [cbopt2]
drawchoicebox_print:
        mov ax, di
        add ax, 12
        mov bx, 30
        call strat
        inc di
        cmp di, 2
        jb drawchoicebox_next
        pop di
        pop si
        pop dx
        pop cx
        pop bx
        pop ax
        ret

choicemenu:
        call flushkeys
        mov word [cbsel], 0
choicemenu_show:
        call drawchoicebox
        call copyscreen
choicemenu_wait:
        call getkey
        cmp al, 0x48            ; arrow up
        je choicemenu_up
        cmp al, 0x50            ; arrow down
        je choicemenu_down
        cmp al, 0x1C            ; ENTER
        je choicemenu_enter
        cmp al, [cbkey1]        ; hotkey for option 1
        je choicemenu_pick0
        cmp al, [cbkey2]        ; hotkey for option 2
        je choicemenu_pick1
        cmp al, 0x01            ; ESC
        jne choicemenu_wait
        mov al, [cbesc]
        xor ah, ah
        ret
choicemenu_up:
        mov word [cbsel], 0
        jmp choicemenu_show
choicemenu_down:
        mov word [cbsel], 1
        jmp choicemenu_show
choicemenu_enter:
        mov ax, [cbsel]
        ret
choicemenu_pick0:
        xor ax, ax
        ret
choicemenu_pick1:
        mov ax, 1
        ret

; al = 0 resume, 1 back to main menu
pausescreen:
        mov word [cbtitle], strpaused
        mov word [cbtcol], 37
        mov word [cbtattr], 0x1E
        mov word [cbopt1], stropresume
        mov word [cbopt2], stropmenu
        mov byte [cbkey1], 0x13   ; R
        mov byte [cbkey2], 0x32   ; M
        mov byte [cbesc], 0       ; ESC again = resume
        call choicemenu
        ret

; al = 1 replay, 0 back to main menu
resultscreen:
        cmp byte [result], 1
        jne resultscreen_lose
        mov word [cbtitle], strwin
        mov word [cbtcol], 36
        mov word [cbtattr], 0x1A
        jmp resultscreen_go
resultscreen_lose:
        mov word [cbtitle], strlose
        mov word [cbtcol], 35
        mov word [cbtattr], 0x1C
resultscreen_go:
        mov word [cbopt1], stropreplay
        mov word [cbopt2], stropmenu
        mov byte [cbkey1], 0x13   ; R
        mov byte [cbkey2], 0x32   ; M
        mov byte [cbesc], 1       ; ESC = menu
        call choicemenu
        xor al, 1                 ; 0 -> 1 (replay), 1 -> 0 (menu)
        ret

cbtitle:        dw 0
cbtcol:         dw 0
cbtattr:        dw 0
cbopt1:         dw 0
cbopt2:         dw 0
cbsel:          dw 0
cbkey1:         db 0
cbkey2:         db 0
cbesc:          db 0
strpaused:      db 'PAUSED', 0
stropresume:    db 'RESUME', 0
stropreplay:    db 'REPLAY', 0
stropmenu:      db 'MENU', 0

tufts:          db 3, 12, 2, 37, 5, 31, 6, 55, 9, 66, 10, 6, 14, 37, 16, 11, 17, 45, 17, 56, 19, 65, 22, 29, 22, 41, 0xFF
trackfont:      db 0xFF, 0xFF, 0x18, 0x18, 0x18, 0x18, 0x18, 0x18, 0x18, 0x18, 0x18, 0x18, 0x18, 0x18, 0xFF, 0xFF   ; 0xD0 horizontal track: rails top and bottom, sleepers
                db 0xC0, 0xC0, 0xC0, 0xFF, 0xFF, 0xC0, 0xC0, 0xC0, 0xC0, 0xC0, 0xC0, 0xFF, 0xFF, 0xC0, 0xC0, 0xC0   ; 0xD1 vertical track, left half: rail on the left, sleepers
                db 0x01, 0x01, 0x01, 0xFF, 0xFF, 0x01, 0x01, 0x01, 0x01, 0x01, 0x01, 0xFF, 0xFF, 0x01, 0x01, 0x01   ; 0xD2 vertical track, right half: rail on the right, sleepers
                db 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0xFF, 0xFF, 0xFF   ; 0xD3 strip along the bottom
                db 0xFF, 0xFF, 0xFF, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0   ; 0xD4 strip along the top
                db 0xE0, 0xE0, 0xE0, 0xE0, 0xE0, 0xE0, 0xE0, 0xE0, 0xE0, 0xE0, 0xE0, 0xE0, 0xE0, 0xE0, 0xE0, 0xE0   ; 0xD5 strip on the left
                db 0x03, 0x03, 0x03, 0x03, 0x03, 0x03, 0x03, 0x03, 0x03, 0x03, 0x03, 0x03, 0x03, 0x03, 0x03, 0x03   ; 0xD6 strip on the right
bushes:         db 5, 20, 5, 59, 9, 41, 11, 3, 16, 29, 19, 50, 0xFF

boxdouble:      db 0xC9, 0xCD, 0xBB, 0xBA, ' ', 0xBA, 0xC8, 0xCD, 0xBC

strtitle:       db 'S W I T C H Y A R D', 0
strsub:         db 0xC4, 0xC4, ' TRAIN ROUTE MANAGEMENT ', 0xC4, 0xC4, 0
strpress:       db 'PRESS ENTER', 0
strscore:       db 'SCORE:', 0
strmist:        db 'MISTAKES:', 0
strtime:        db 'TIME:', 0
strsingle:      db 'SINGLE PLAYER', 0
strcoop:        db 'MULTIPLAYER', 0
strwin:         db 'YOU WIN', 0
strlose:        db 'GAME OVER', 0
