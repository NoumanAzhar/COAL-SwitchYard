; cell record (8 bytes): row, col, next0, next1, switch#, station letter, tile, station index
; tile codes: 0=H 1=V 2=SE 3=NE 4=NSE 5=NSW 6=NEW 7=EWS 0xFF=none
cells:
        db 9, 13, 1, 0xFF, 0, 0, 0, 0
        db 9, 14, 2, 0xFF, 0, 0, 0, 0
        db 9, 15, 3, 0xFF, 0, 0, 0, 0
        db 9, 16, 4, 0xFF, 0, 0, 0, 0
        db 9, 17, 5, 0xFF, 0, 0, 0, 0
        db 9, 18, 6, 0xFF, 0, 0, 0, 0
        db 9, 19, 7, 57, 1, 0, 5, 0
        db 8, 19, 8, 0xFF, 0, 0, 1, 0
        db 7, 19, 9, 0xFF, 0, 0, 1, 0
        db 6, 19, 10, 0xFF, 0, 0, 2, 0
        db 6, 20, 11, 0xFF, 0, 0, 0, 0
        db 6, 21, 12, 0xFF, 0, 0, 0, 0
        db 6, 22, 13, 0xFF, 0, 0, 0, 0
        db 6, 23, 14, 0xFF, 0, 0, 0, 0
        db 6, 24, 15, 0xFF, 0, 0, 0, 0
        db 6, 25, 16, 0xFF, 0, 0, 0, 0
        db 6, 26, 17, 0xFF, 0, 0, 0, 0
        db 6, 27, 18, 0xFF, 0, 0, 0, 0
        db 6, 28, 19, 0xFF, 0, 0, 0, 0
        db 6, 29, 20, 0xFF, 0, 0, 0, 0
        db 6, 30, 21, 0xFF, 0, 0, 0, 0
        db 6, 31, 22, 0xFF, 0, 0, 0, 0
        db 6, 32, 23, 0xFF, 0, 0, 0, 0
        db 6, 33, 24, 0xFF, 0, 0, 0, 0
        db 6, 34, 25, 0xFF, 0, 0, 0, 0
        db 6, 35, 26, 0xFF, 0, 0, 0, 0
        db 6, 36, 27, 0xFF, 0, 0, 0, 0
        db 6, 37, 28, 0xFF, 0, 0, 0, 0
        db 6, 38, 29, 0xFF, 0, 0, 0, 0
        db 6, 39, 30, 0xFF, 0, 0, 0, 0
        db 6, 40, 31, 0xFF, 0, 0, 0, 0
        db 6, 41, 32, 0xFF, 0, 0, 0, 0
        db 6, 42, 33, 0xFF, 0, 0, 0, 0
        db 6, 43, 34, 0xFF, 0, 0, 0, 0
        db 6, 44, 35, 0xFF, 0, 0, 0, 0
        db 6, 45, 36, 0xFF, 0, 0, 0, 0
        db 6, 46, 37, 0xFF, 0, 0, 0, 0
        db 6, 47, 38, 0xFF, 0, 0, 0, 0
        db 6, 48, 39, 0xFF, 0, 0, 0, 0
        db 6, 49, 40, 0xFF, 0, 0, 0, 0
        db 6, 50, 41, 0xFF, 0, 0, 0, 0
        db 6, 51, 42, 0xFF, 0, 0, 0, 0
        db 6, 52, 43, 0xFF, 0, 0, 0, 0
        db 6, 53, 44, 0xFF, 0, 0, 0, 0
        db 6, 54, 45, 0xFF, 0, 0, 0, 0
        db 6, 55, 46, 0xFF, 0, 0, 0, 0
        db 6, 56, 47, 0xFF, 0, 0, 0, 0
        db 6, 57, 48, 0xFF, 0, 0, 0, 0
        db 6, 58, 49, 0xFF, 0, 0, 0, 0
        db 6, 59, 50, 0xFF, 0, 0, 0, 0
        db 6, 60, 51, 0xFF, 0, 0, 0, 0
        db 6, 61, 52, 0xFF, 0, 0, 0, 0
        db 6, 62, 53, 0xFF, 0, 0, 0, 0
        db 6, 63, 54, 0xFF, 0, 0, 0, 0
        db 6, 64, 55, 0xFF, 0, 0, 0, 0
        db 6, 65, 56, 0xFF, 0, 0, 0, 0
        db 6, 66, 0xFF, 0xFF, 0, 'A', 0xFF, 0
        db 10, 19, 58, 0xFF, 0, 0, 1, 0
        db 11, 19, 59, 0xFF, 0, 0, 1, 0
        db 12, 19, 60, 0xFF, 0, 0, 1, 0
        db 13, 19, 61, 0xFF, 0, 0, 4, 0
        db 13, 20, 62, 0xFF, 0, 0, 0, 0
        db 13, 21, 63, 0xFF, 0, 0, 0, 0
        db 13, 22, 64, 0xFF, 0, 0, 0, 0
        db 13, 23, 65, 0xFF, 0, 0, 0, 0
        db 13, 24, 66, 0xFF, 0, 0, 0, 0
        db 13, 25, 67, 0xFF, 0, 0, 0, 0
        db 13, 26, 68, 0xFF, 0, 0, 0, 0
        db 13, 27, 69, 0xFF, 0, 0, 0, 0
        db 13, 28, 70, 0xFF, 0, 0, 0, 0
        db 13, 29, 71, 0xFF, 0, 0, 0, 0
        db 13, 30, 72, 0xFF, 0, 0, 0, 0
        db 13, 31, 73, 0xFF, 0, 0, 0, 0
        db 13, 32, 74, 0xFF, 0, 0, 0, 0
        db 13, 33, 75, 0xFF, 0, 0, 0, 0
        db 13, 34, 76, 0xFF, 0, 0, 0, 0
        db 13, 35, 77, 112, 3, 0, 6, 0
        db 12, 35, 78, 0xFF, 0, 0, 1, 0
        db 11, 35, 79, 0xFF, 0, 0, 1, 0
        db 10, 35, 80, 0xFF, 0, 0, 1, 0
        db 9, 35, 81, 0xFF, 0, 0, 2, 0
        db 9, 36, 82, 0xFF, 0, 0, 0, 0
        db 9, 37, 83, 0xFF, 0, 0, 0, 0
        db 9, 38, 84, 0xFF, 0, 0, 0, 0
        db 9, 39, 85, 0xFF, 0, 0, 0, 0
        db 9, 40, 86, 0xFF, 0, 0, 0, 0
        db 9, 41, 87, 0xFF, 0, 0, 0, 0
        db 9, 42, 88, 0xFF, 0, 0, 0, 0
        db 9, 43, 89, 0xFF, 0, 0, 0, 0
        db 9, 44, 90, 0xFF, 0, 0, 0, 0
        db 9, 45, 91, 0xFF, 0, 0, 0, 0
        db 9, 46, 92, 0xFF, 0, 0, 0, 0
        db 9, 47, 93, 0xFF, 0, 0, 0, 0
        db 9, 48, 94, 0xFF, 0, 0, 0, 0
        db 9, 49, 95, 0xFF, 0, 0, 0, 0
        db 9, 50, 96, 0xFF, 0, 0, 0, 0
        db 9, 51, 97, 0xFF, 0, 0, 0, 0
        db 9, 52, 98, 0xFF, 0, 0, 0, 0
        db 9, 53, 99, 0xFF, 0, 0, 0, 0
        db 9, 54, 100, 0xFF, 0, 0, 0, 0
        db 9, 55, 101, 0xFF, 0, 0, 0, 0
        db 9, 56, 102, 0xFF, 0, 0, 0, 0
        db 9, 57, 103, 0xFF, 0, 0, 0, 0
        db 9, 58, 104, 0xFF, 0, 0, 0, 0
        db 9, 59, 105, 0xFF, 0, 0, 0, 0
        db 9, 60, 106, 0xFF, 0, 0, 0, 0
        db 9, 61, 107, 0xFF, 0, 0, 0, 0
        db 9, 62, 108, 0xFF, 0, 0, 0, 0
        db 9, 63, 109, 0xFF, 0, 0, 0, 0
        db 9, 64, 110, 0xFF, 0, 0, 0, 0
        db 9, 65, 111, 0xFF, 0, 0, 0, 0
        db 9, 66, 0xFF, 0xFF, 0, 'B', 0xFF, 1
        db 13, 36, 113, 0xFF, 0, 0, 0, 0
        db 13, 37, 114, 0xFF, 0, 0, 0, 0
        db 13, 38, 115, 0xFF, 0, 0, 0, 0
        db 13, 39, 116, 0xFF, 0, 0, 0, 0
        db 13, 40, 117, 0xFF, 0, 0, 0, 0
        db 13, 41, 118, 0xFF, 0, 0, 0, 0
        db 13, 42, 119, 0xFF, 0, 0, 0, 0
        db 13, 43, 120, 0xFF, 0, 0, 0, 0
        db 13, 44, 121, 0xFF, 0, 0, 0, 0
        db 13, 45, 122, 0xFF, 0, 0, 0, 0
        db 13, 46, 123, 143, 4, 0, 7, 0
        db 13, 47, 124, 0xFF, 0, 0, 0, 0
        db 13, 48, 125, 0xFF, 0, 0, 0, 0
        db 13, 49, 126, 0xFF, 0, 0, 0, 0
        db 13, 50, 127, 0xFF, 0, 0, 0, 0
        db 13, 51, 128, 0xFF, 0, 0, 0, 0
        db 13, 52, 129, 0xFF, 0, 0, 0, 0
        db 13, 53, 130, 0xFF, 0, 0, 0, 0
        db 13, 54, 131, 0xFF, 0, 0, 0, 0
        db 13, 55, 132, 0xFF, 0, 0, 0, 0
        db 13, 56, 133, 0xFF, 0, 0, 0, 0
        db 13, 57, 134, 0xFF, 0, 0, 0, 0
        db 13, 58, 135, 0xFF, 0, 0, 0, 0
        db 13, 59, 136, 0xFF, 0, 0, 0, 0
        db 13, 60, 137, 0xFF, 0, 0, 0, 0
        db 13, 61, 138, 0xFF, 0, 0, 0, 0
        db 13, 62, 139, 0xFF, 0, 0, 0, 0
        db 13, 63, 140, 0xFF, 0, 0, 0, 0
        db 13, 64, 141, 0xFF, 0, 0, 0, 0
        db 13, 65, 142, 0xFF, 0, 0, 0, 0
        db 13, 66, 0xFF, 0xFF, 0, 'C', 0xFF, 2
        db 14, 46, 144, 0xFF, 0, 0, 1, 0
        db 15, 46, 145, 0xFF, 0, 0, 1, 0
        db 16, 46, 146, 0xFF, 0, 0, 3, 0
        db 16, 47, 147, 0xFF, 0, 0, 0, 0
        db 16, 48, 148, 0xFF, 0, 0, 0, 0
        db 16, 49, 149, 0xFF, 0, 0, 0, 0
        db 16, 50, 150, 0xFF, 0, 0, 0, 0
        db 16, 51, 151, 0xFF, 0, 0, 0, 0
        db 16, 52, 152, 0xFF, 0, 0, 0, 0
        db 16, 53, 153, 0xFF, 0, 0, 0, 0
        db 16, 54, 154, 0xFF, 0, 0, 0, 0
        db 16, 55, 155, 0xFF, 0, 0, 0, 0
        db 16, 56, 156, 0xFF, 0, 0, 0, 0
        db 16, 57, 157, 0xFF, 0, 0, 0, 0
        db 16, 58, 158, 0xFF, 0, 0, 0, 0
        db 16, 59, 159, 0xFF, 0, 0, 0, 0
        db 16, 60, 160, 0xFF, 0, 0, 0, 0
        db 16, 61, 161, 0xFF, 0, 0, 0, 0
        db 16, 62, 162, 0xFF, 0, 0, 0, 0
        db 16, 63, 163, 0xFF, 0, 0, 0, 0
        db 16, 64, 164, 0xFF, 0, 0, 0, 0
        db 16, 65, 165, 0xFF, 0, 0, 0, 0
        db 16, 66, 0xFF, 0xFF, 0, 'D', 0xFF, 3
        db 18, 13, 167, 0xFF, 0, 0, 0, 0
        db 18, 14, 168, 0xFF, 0, 0, 0, 0
        db 18, 15, 169, 0xFF, 0, 0, 0, 0
        db 18, 16, 170, 0xFF, 0, 0, 0, 0
        db 18, 17, 171, 0xFF, 0, 0, 0, 0
        db 18, 18, 172, 0xFF, 0, 0, 0, 0
        db 18, 19, 173, 223, 2, 0, 5, 0
        db 19, 19, 174, 0xFF, 0, 0, 1, 0
        db 20, 19, 175, 0xFF, 0, 0, 1, 0
        db 21, 19, 176, 0xFF, 0, 0, 3, 0
        db 21, 20, 177, 0xFF, 0, 0, 0, 0
        db 21, 21, 178, 0xFF, 0, 0, 0, 0
        db 21, 22, 179, 0xFF, 0, 0, 0, 0
        db 21, 23, 180, 0xFF, 0, 0, 0, 0
        db 21, 24, 181, 0xFF, 0, 0, 0, 0
        db 21, 25, 182, 0xFF, 0, 0, 0, 0
        db 21, 26, 183, 0xFF, 0, 0, 0, 0
        db 21, 27, 184, 0xFF, 0, 0, 0, 0
        db 21, 28, 185, 0xFF, 0, 0, 0, 0
        db 21, 29, 186, 0xFF, 0, 0, 0, 0
        db 21, 30, 187, 0xFF, 0, 0, 0, 0
        db 21, 31, 188, 0xFF, 0, 0, 0, 0
        db 21, 32, 189, 0xFF, 0, 0, 0, 0
        db 21, 33, 190, 0xFF, 0, 0, 0, 0
        db 21, 34, 191, 0xFF, 0, 0, 0, 0
        db 21, 35, 192, 0xFF, 0, 0, 0, 0
        db 21, 36, 193, 0xFF, 0, 0, 0, 0
        db 21, 37, 194, 0xFF, 0, 0, 0, 0
        db 21, 38, 195, 0xFF, 0, 0, 0, 0
        db 21, 39, 196, 0xFF, 0, 0, 0, 0
        db 21, 40, 197, 0xFF, 0, 0, 0, 0
        db 21, 41, 198, 0xFF, 0, 0, 0, 0
        db 21, 42, 199, 0xFF, 0, 0, 0, 0
        db 21, 43, 200, 0xFF, 0, 0, 0, 0
        db 21, 44, 201, 0xFF, 0, 0, 0, 0
        db 21, 45, 202, 0xFF, 0, 0, 0, 0
        db 21, 46, 203, 0xFF, 0, 0, 0, 0
        db 21, 47, 204, 0xFF, 0, 0, 0, 0
        db 21, 48, 205, 0xFF, 0, 0, 0, 0
        db 21, 49, 206, 0xFF, 0, 0, 0, 0
        db 21, 50, 207, 0xFF, 0, 0, 0, 0
        db 21, 51, 208, 0xFF, 0, 0, 0, 0
        db 21, 52, 209, 0xFF, 0, 0, 0, 0
        db 21, 53, 210, 0xFF, 0, 0, 0, 0
        db 21, 54, 211, 0xFF, 0, 0, 0, 0
        db 21, 55, 212, 0xFF, 0, 0, 0, 0
        db 21, 56, 213, 0xFF, 0, 0, 0, 0
        db 21, 57, 214, 0xFF, 0, 0, 0, 0
        db 21, 58, 215, 0xFF, 0, 0, 0, 0
        db 21, 59, 216, 0xFF, 0, 0, 0, 0
        db 21, 60, 217, 0xFF, 0, 0, 0, 0
        db 21, 61, 218, 0xFF, 0, 0, 0, 0
        db 21, 62, 219, 0xFF, 0, 0, 0, 0
        db 21, 63, 220, 0xFF, 0, 0, 0, 0
        db 21, 64, 221, 0xFF, 0, 0, 0, 0
        db 21, 65, 222, 0xFF, 0, 0, 0, 0
        db 21, 66, 0xFF, 0xFF, 0, 'D', 0xFF, 4
        db 17, 19, 224, 0xFF, 0, 0, 1, 0
        db 16, 19, 225, 0xFF, 0, 0, 1, 0
        db 15, 19, 226, 0xFF, 0, 0, 1, 0
        db 14, 19, 60, 0xFF, 0, 0, 1, 0


entrycell:      db 0, 166
switchcell:     db 6, 172, 76, 122
stationcell:    db 56, 111, 142, 165, 222
stationletter:  db 'A', 'B', 'C', 'D', 'D'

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
        jnz kbdisr_release
        cmp byte [cs:keystate+bx], 0
        jne kbdisr_eoi
        mov byte [cs:keystate+bx], 1
        mov bx, [cs:kbtail]
        mov [cs:kbbuf+bx], al
        inc bx
        and bx, 15
        cmp bx, [cs:kbhead]
        je kbdisr_eoi
        mov [cs:kbtail], bx
        jmp kbdisr_eoi
kbdisr_release:
        mov byte [cs:keystate+bx], 0
kbdisr_eoi:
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
        je getkeynb_empty
        mov al, [kbbuf+bx]
        inc bx
        and bx, 15
        mov [kbhead], bx
        jmp getkeynb_done
getkeynb_empty:
        xor al, al
getkeynb_done:
        pop bx
        ret

getkey:
getkey_try:
        call getkeynb
        or al, al
        jnz getkey_got
        jmp getkey_try
getkey_got:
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
keyhandler_next:
        call getkeynb
        or al, al
        jz keyhandler_done
        cmp al, 0x01   ; SC_ESC
        jne keyhandler_lookup
        mov byte [quitflag], 1
        jmp keyhandler_done
keyhandler_lookup:
        mov si, [keytab]
keyhandler_scan:
        mov ah, [si]
        cmp ah, 0xFF
        je keyhandler_next
        cmp ah, al
        je keyhandler_found
        add si, 2
        jmp keyhandler_scan
keyhandler_found:
        mov bl, [si+1]
        xor bh, bh
        xor byte [swstate+bx], 1
        mov byte [dirty], 1
        jmp keyhandler_next
keyhandler_done:
        pop si
        pop bx
        pop ax
        ret

random:
        push bx
        push dx
        mov ax, [seed]
        mov bx, 25173
        mul bx
        add ax, 13849
        mov [seed], ax
        mov al, ah
        xor ah, ah
        xor dx, dx
        div cx
        mov ax, dx
        pop dx
        pop bx
        ret

setupmode:
        mov [gamemode], al
        cmp al, 1
        jne setupmode_coop
        mov byte [wintarget], 10   ; WINSINGLE
        mov byte [speedtarget], 6   ; SPEEDSINGLE
        mov word [keytab], keysingle
        ret
setupmode_coop:
        mov byte [wintarget], 20   ; WINCOOP
        mov byte [speedtarget], 12   ; SPEEDCOOP
        mov word [keytab], keycoop
        ret

resetgame:
        push ax
        push cx
        push di
        push es
        mov ax, cs
        mov es, ax
        mov di, statebegin
        mov cx, stateend-statebegin
        xor al, al
        cld
        rep stosb
        mov di, trcell
        mov cx, 8   ; MAXTRAINS
        mov al, 0xFF   ; NOTRAIN
        rep stosb
        mov word [moveinterval], 7   ; BASEINTERVAL
        mov byte [spawncount], 10   ; SPAWNEVERY
        mov byte [dirty], 1
        mov ax, [tickcount]
        mov [lastseen], ax
        xor [seed], ax
        call flushkeys
        pop es
        pop di
        pop cx
        pop ax
        ret

clearclaims:
        push es
        push ax
        push cx
        push di
        mov ax, cs
        mov es, ax
        mov di, claim
        mov cx, 256
        xor al, al
        cld
        rep stosb
        pop di
        pop cx
        pop ax
        pop es
        ret

rebuildocc:
        push es
        push ax
        push cx
        push di
        push si
        mov ax, cs
        mov es, ax
        mov di, occ
        mov cx, 256
        xor al, al
        cld
        rep stosb
        xor si, si
rebuildocc_train:
        mov al, [trcell+si]
        cmp al, 0xFF   ; NOTRAIN
        je rebuildocc_next
        xor ah, ah
        mov di, ax
        mov byte [occ+di], 1
rebuildocc_next:
        inc si
        cmp si, 8   ; MAXTRAINS
        jb rebuildocc_train
        pop si
        pop di
        pop cx
        pop ax
        pop es
        ret

nextcell:
        push bx
        push di
        xor ah, ah
        mov bx, ax
        shl bx, 1
        shl bx, 1
        shl bx, 1
        mov al, [cells+bx+4]   ; CELL_SWITCH
        or al, al
        jz nextcell_plain
        dec al
        xor ah, ah
        mov di, ax
        mov al, [swstate+di]
        xor ah, ah
        mov di, ax
        mov al, [cells+bx+2+di]   ; CELL_NEXT0
        jmp nextcell_done
nextcell_plain:
        mov al, [cells+bx+2]   ; CELL_NEXT0
nextcell_done:
        pop di
        pop bx
        ret

planmoves:
        push ax
        push si
        push di
        xor si, si
planmoves_train:
        mov al, [trcell+si]
        mov [trnew+si], al
        cmp al, 0xFF   ; NOTRAIN
        je planmoves_next
        call nextcell
        xor ah, ah
        mov di, ax
        cmp byte [occ+di], 0
        jne planmoves_next
        cmp byte [claim+di], 0
        jne planmoves_next
        mov byte [claim+di], 1
        mov [trnew+si], al
planmoves_next:
        inc si
        cmp si, 8   ; MAXTRAINS
        jb planmoves_train
        pop di
        pop si
        pop ax
        ret

checkspeed:
        push ax
        cmp byte [speedapplied], 0
        jne checkspeed_done
        mov al, [speedtarget]
        xor ah, ah
        cmp [score], ax
        jb checkspeed_done
        mov ax, [moveinterval]
        shr ax, 1
        jnz checkspeed_store
        mov ax, 1
checkspeed_store:
        mov [moveinterval], ax
        mov byte [speedapplied], 1
checkspeed_done:
        pop ax
        ret

checkend:
        push ax
        cmp byte [result], 0
        jne checkend_done
        cmp word [mistakes], 5   ; MAXMISTAKES
        jb checkend_notlost
        mov byte [result], 2
        jmp checkend_done
checkend_notlost:
        mov al, [wintarget]
        xor ah, ah
        cmp [score], ax
        jb checkend_done
        mov byte [result], 1
checkend_done:
        pop ax
        ret

arrive:
        push ax
        push di
        cmp byte [result], 0
        jne arrive_gone
        mov al, [cells+bx+7]   ; CELL_SIDX
        xor ah, ah
        mov di, ax
        mov byte [stflash+di], 8   ; FLASHTICKS
        mov al, [trdest+si]
        cmp al, dl
        jne arrive_wrong
        mov byte [stflashbad+di], 0
        inc word [score]
        call checkspeed
        jmp arrive_gone
arrive_wrong:
        mov byte [stflashbad+di], 1
        inc word [mistakes]
arrive_gone:
        mov byte [trcell+si], 0xFF   ; NOTRAIN
        call checkend
        pop di
        pop ax
        ret

applymoves:
        push ax
        push bx
        push dx
        push si
        xor si, si
applymoves_train:
        mov al, [trcell+si]
        cmp al, 0xFF   ; NOTRAIN
        je applymoves_next
        mov ah, [trnew+si]
        cmp ah, al
        je applymoves_next
        mov [trcell+si], ah
        mov al, ah
        xor ah, ah
        mov bx, ax
        shl bx, 1
        shl bx, 1
        shl bx, 1
        mov dl, [cells+bx+5]   ; CELL_STATION
        or dl, dl
        jz applymoves_next
        call arrive
applymoves_next:
        inc si
        cmp si, 8   ; MAXTRAINS
        jb applymoves_train
        pop si
        pop dx
        pop bx
        pop ax
        ret

spawntrain:
        push ax
        push bx
        push cx
        push si
        push di
        xor si, si
spawntrain_find:
        cmp byte [trcell+si], 0xFF   ; NOTRAIN
        je spawntrain_gotslot
        inc si
        cmp si, 8   ; MAXTRAINS
        jb spawntrain_find
        jmp spawntrain_done
spawntrain_gotslot:
        mov cx, 2
        call random
        mov bx, ax
        mov al, [entrycell+bx]
        xor ah, ah
        mov di, ax
        cmp byte [occ+di], 0
        je spawntrain_free
        xor bx, 1
        mov al, [entrycell+bx]
        xor ah, ah
        mov di, ax
        cmp byte [occ+di], 0
        jne spawntrain_done
spawntrain_free:
        or bx, bx
        jnz spawntrain_second
        mov cx, 4
        call random
        add al, 'A'
        jmp spawntrain_set
spawntrain_second:
        mov cx, 3
        call random
        add al, 'B'
spawntrain_set:
        mov [trdest+si], al
        mov ax, di
        mov [trcell+si], al
        mov byte [occ+di], 1
spawntrain_done:
        pop di
        pop si
        pop cx
        pop bx
        pop ax
        ret

updatetrains:
        call clearclaims
        call planmoves
        call applymoves
        call rebuildocc
        inc byte [spawncount]
        cmp byte [spawncount], 10   ; SPAWNEVERY
        jb updatetrains_done
        mov byte [spawncount], 0
        call spawntrain
updatetrains_done:
        ret

advancetime:
        push ax
        push cx
        push dx
        mov ax, bx
        mov cx, 10
        mul cx
        add [timeacc], ax
advancetime_sec:
        cmp word [timeacc], 182
        jb advancetime_done
        sub word [timeacc], 182
        inc word [seconds]
        jmp advancetime_sec
advancetime_done:
        pop dx
        pop cx
        pop ax
        ret

decflash:
        push si
        xor si, si
decflash_next:
        cmp byte [stflash+si], 0
        je decflash_skip
        dec byte [stflash+si]
decflash_skip:
        inc si
        cmp si, 5
        jb decflash_next
        pop si
        ret
