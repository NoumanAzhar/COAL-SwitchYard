; cell record (8 bytes): row, col, next0, next1, switch#, station letter, tile, station index
; tile codes: 0=horizontal track, 1=vertical spine (drawn two columns wide), 0xFF=none (station)
; 255 cells in total
cells:
        ; Entry 1 track (row 9) and switch 1
        db 8, 3, 1, 0xFF, 0, 0, 0, 0
        db 8, 4, 2, 0xFF, 0, 0, 0, 0
        db 8, 5, 3, 0xFF, 0, 0, 0, 0
        db 8, 6, 4, 0xFF, 0, 0, 0, 0
        db 8, 7, 5, 0xFF, 0, 0, 0, 0
        db 8, 8, 6, 0xFF, 0, 0, 0, 0
        db 8, 9, 7, 0xFF, 0, 0, 0, 0
        db 8, 10, 8, 0xFF, 0, 0, 0, 0
        db 8, 11, 9, 0xFF, 0, 0, 0, 0
        db 8, 12, 10, 0xFF, 0, 0, 0, 0
        db 8, 13, 11, 0xFF, 0, 0, 0, 0
        db 8, 14, 12, 0xFF, 0, 0, 0, 0
        db 8, 15, 13, 70, 1, 0, 1, 0
        ; Switch 1 up: spine to row 5, then direct route to station A
        db 7, 15, 14, 0xFF, 0, 0, 1, 0
        db 6, 15, 15, 0xFF, 0, 0, 1, 0
        db 5, 15, 16, 0xFF, 0, 0, 1, 0
        db 4, 15, 17, 0xFF, 0, 0, 1, 0
        db 4, 16, 18, 0xFF, 0, 0, 0, 0
        db 4, 17, 19, 0xFF, 0, 0, 0, 0
        db 4, 18, 20, 0xFF, 0, 0, 0, 0
        db 4, 19, 21, 0xFF, 0, 0, 0, 0
        db 4, 20, 22, 0xFF, 0, 0, 0, 0
        db 4, 21, 23, 0xFF, 0, 0, 0, 0
        db 4, 22, 24, 0xFF, 0, 0, 0, 0
        db 4, 23, 25, 0xFF, 0, 0, 0, 0
        db 4, 24, 26, 0xFF, 0, 0, 0, 0
        db 4, 25, 27, 0xFF, 0, 0, 0, 0
        db 4, 26, 28, 0xFF, 0, 0, 0, 0
        db 4, 27, 29, 0xFF, 0, 0, 0, 0
        db 4, 28, 30, 0xFF, 0, 0, 0, 0
        db 4, 29, 31, 0xFF, 0, 0, 0, 0
        db 4, 30, 32, 0xFF, 0, 0, 0, 0
        db 4, 31, 33, 0xFF, 0, 0, 0, 0
        db 4, 32, 34, 0xFF, 0, 0, 0, 0
        db 4, 33, 35, 0xFF, 0, 0, 0, 0
        db 4, 34, 36, 0xFF, 0, 0, 0, 0
        db 4, 35, 37, 0xFF, 0, 0, 0, 0
        db 4, 36, 38, 0xFF, 0, 0, 0, 0
        db 4, 37, 39, 0xFF, 0, 0, 0, 0
        db 4, 38, 40, 0xFF, 0, 0, 0, 0
        db 4, 39, 41, 0xFF, 0, 0, 0, 0
        db 4, 40, 42, 0xFF, 0, 0, 0, 0
        db 4, 41, 43, 0xFF, 0, 0, 0, 0
        db 4, 42, 44, 0xFF, 0, 0, 0, 0
        db 4, 43, 45, 0xFF, 0, 0, 0, 0
        db 4, 44, 46, 0xFF, 0, 0, 0, 0
        db 4, 45, 47, 0xFF, 0, 0, 0, 0
        db 4, 46, 48, 0xFF, 0, 0, 0, 0
        db 4, 47, 49, 0xFF, 0, 0, 0, 0
        db 4, 48, 50, 0xFF, 0, 0, 0, 0
        db 4, 49, 51, 0xFF, 0, 0, 0, 0
        db 4, 50, 52, 0xFF, 0, 0, 0, 0
        db 4, 51, 53, 0xFF, 0, 0, 0, 0
        db 4, 52, 54, 0xFF, 0, 0, 0, 0
        db 4, 53, 55, 0xFF, 0, 0, 0, 0
        db 4, 54, 56, 0xFF, 0, 0, 0, 0
        db 4, 55, 57, 0xFF, 0, 0, 0, 0
        db 4, 56, 58, 0xFF, 0, 0, 0, 0
        db 4, 57, 59, 0xFF, 0, 0, 0, 0
        db 4, 58, 60, 0xFF, 0, 0, 0, 0
        db 4, 59, 61, 0xFF, 0, 0, 0, 0
        db 4, 60, 62, 0xFF, 0, 0, 0, 0
        db 4, 61, 63, 0xFF, 0, 0, 0, 0
        db 4, 62, 64, 0xFF, 0, 0, 0, 0
        db 4, 63, 65, 0xFF, 0, 0, 0, 0
        db 4, 64, 66, 0xFF, 0, 0, 0, 0
        db 4, 65, 67, 0xFF, 0, 0, 0, 0
        db 4, 66, 68, 0xFF, 0, 0, 0, 0
        db 4, 67, 69, 0xFF, 0, 0, 0, 0
        db 4, 68, 0xFF, 0xFF, 0, 'A', 0xFF, 0
        ; Switch 1 down: shared track, junction at row 13
        db 9, 15, 71, 0xFF, 0, 0, 1, 0
        db 10, 15, 72, 0xFF, 0, 0, 1, 0
        db 11, 15, 73, 0xFF, 0, 0, 1, 0
        db 12, 15, 74, 0xFF, 0, 0, 1, 0
        ; Shared track (row 13) to switch 3
        db 12, 16, 75, 0xFF, 0, 0, 0, 0
        db 12, 17, 76, 0xFF, 0, 0, 0, 0
        db 12, 18, 77, 0xFF, 0, 0, 0, 0
        db 12, 19, 78, 0xFF, 0, 0, 0, 0
        db 12, 20, 79, 0xFF, 0, 0, 0, 0
        db 12, 21, 80, 0xFF, 0, 0, 0, 0
        db 12, 22, 81, 0xFF, 0, 0, 0, 0
        db 12, 23, 82, 0xFF, 0, 0, 0, 0
        db 12, 24, 83, 0xFF, 0, 0, 0, 0
        db 12, 25, 84, 0xFF, 0, 0, 0, 0
        db 12, 26, 85, 0xFF, 0, 0, 0, 0
        db 12, 27, 86, 0xFF, 0, 0, 0, 0
        db 12, 28, 87, 0xFF, 0, 0, 0, 0
        db 12, 29, 88, 0xFF, 0, 0, 0, 0
        db 12, 30, 89, 0xFF, 0, 0, 0, 0
        db 12, 31, 90, 0xFF, 0, 0, 0, 0
        db 12, 32, 91, 0xFF, 0, 0, 0, 0
        db 12, 33, 92, 0xFF, 0, 0, 0, 0
        db 12, 34, 93, 0xFF, 0, 0, 0, 0
        db 12, 35, 94, 0xFF, 0, 0, 0, 0
        db 12, 36, 95, 0xFF, 0, 0, 0, 0
        db 12, 37, 96, 132, 3, 0, 1, 0
        ; Switch 3 up: exit to station B
        db 11, 37, 97, 0xFF, 0, 0, 1, 0
        db 10, 37, 98, 0xFF, 0, 0, 1, 0
        db 9, 37, 99, 0xFF, 0, 0, 1, 0
        db 8, 37, 100, 0xFF, 0, 0, 1, 0
        db 7, 37, 101, 0xFF, 0, 0, 1, 0
        db 7, 38, 102, 0xFF, 0, 0, 0, 0
        db 7, 39, 103, 0xFF, 0, 0, 0, 0
        db 7, 40, 104, 0xFF, 0, 0, 0, 0
        db 7, 41, 105, 0xFF, 0, 0, 0, 0
        db 7, 42, 106, 0xFF, 0, 0, 0, 0
        db 7, 43, 107, 0xFF, 0, 0, 0, 0
        db 7, 44, 108, 0xFF, 0, 0, 0, 0
        db 7, 45, 109, 0xFF, 0, 0, 0, 0
        db 7, 46, 110, 0xFF, 0, 0, 0, 0
        db 7, 47, 111, 0xFF, 0, 0, 0, 0
        db 7, 48, 112, 0xFF, 0, 0, 0, 0
        db 7, 49, 113, 0xFF, 0, 0, 0, 0
        db 7, 50, 114, 0xFF, 0, 0, 0, 0
        db 7, 51, 115, 0xFF, 0, 0, 0, 0
        db 7, 52, 116, 0xFF, 0, 0, 0, 0
        db 7, 53, 117, 0xFF, 0, 0, 0, 0
        db 7, 54, 118, 0xFF, 0, 0, 0, 0
        db 7, 55, 119, 0xFF, 0, 0, 0, 0
        db 7, 56, 120, 0xFF, 0, 0, 0, 0
        db 7, 57, 121, 0xFF, 0, 0, 0, 0
        db 7, 58, 122, 0xFF, 0, 0, 0, 0
        db 7, 59, 123, 0xFF, 0, 0, 0, 0
        db 7, 60, 124, 0xFF, 0, 0, 0, 0
        db 7, 61, 125, 0xFF, 0, 0, 0, 0
        db 7, 62, 126, 0xFF, 0, 0, 0, 0
        db 7, 63, 127, 0xFF, 0, 0, 0, 0
        db 7, 64, 128, 0xFF, 0, 0, 0, 0
        db 7, 65, 129, 0xFF, 0, 0, 0, 0
        db 7, 66, 130, 0xFF, 0, 0, 0, 0
        db 7, 67, 131, 0xFF, 0, 0, 0, 0
        db 7, 68, 0xFF, 0xFF, 0, 'B', 0xFF, 1
        ; Switch 3 straight on: shared track to switch 4
        db 12, 38, 133, 0xFF, 0, 0, 0, 0
        db 12, 39, 134, 0xFF, 0, 0, 0, 0
        db 12, 40, 135, 0xFF, 0, 0, 0, 0
        db 12, 41, 136, 0xFF, 0, 0, 0, 0
        db 12, 42, 137, 0xFF, 0, 0, 0, 0
        db 12, 43, 138, 0xFF, 0, 0, 0, 0
        db 12, 44, 139, 0xFF, 0, 0, 0, 0
        db 12, 45, 140, 0xFF, 0, 0, 0, 0
        db 12, 46, 141, 0xFF, 0, 0, 0, 0
        db 12, 47, 142, 0xFF, 0, 0, 0, 0
        db 12, 48, 143, 0xFF, 0, 0, 0, 0
        db 12, 49, 144, 0xFF, 0, 0, 0, 0
        db 12, 50, 145, 0xFF, 0, 0, 0, 0
        db 12, 51, 146, 0xFF, 0, 0, 0, 0
        db 12, 52, 147, 0xFF, 0, 0, 0, 0
        db 12, 53, 148, 163, 4, 0, 1, 0
        ; Switch 4 east: station C
        db 12, 54, 149, 0xFF, 0, 0, 0, 0
        db 12, 55, 150, 0xFF, 0, 0, 0, 0
        db 12, 56, 151, 0xFF, 0, 0, 0, 0
        db 12, 57, 152, 0xFF, 0, 0, 0, 0
        db 12, 58, 153, 0xFF, 0, 0, 0, 0
        db 12, 59, 154, 0xFF, 0, 0, 0, 0
        db 12, 60, 155, 0xFF, 0, 0, 0, 0
        db 12, 61, 156, 0xFF, 0, 0, 0, 0
        db 12, 62, 157, 0xFF, 0, 0, 0, 0
        db 12, 63, 158, 0xFF, 0, 0, 0, 0
        db 12, 64, 159, 0xFF, 0, 0, 0, 0
        db 12, 65, 160, 0xFF, 0, 0, 0, 0
        db 12, 66, 161, 0xFF, 0, 0, 0, 0
        db 12, 67, 162, 0xFF, 0, 0, 0, 0
        db 12, 68, 0xFF, 0xFF, 0, 'C', 0xFF, 2
        ; Switch 4 down: station D (upper)
        db 13, 53, 164, 0xFF, 0, 0, 1, 0
        db 14, 53, 165, 0xFF, 0, 0, 1, 0
        db 15, 53, 166, 0xFF, 0, 0, 1, 0
        db 15, 54, 167, 0xFF, 0, 0, 0, 0
        db 15, 55, 168, 0xFF, 0, 0, 0, 0
        db 15, 56, 169, 0xFF, 0, 0, 0, 0
        db 15, 57, 170, 0xFF, 0, 0, 0, 0
        db 15, 58, 171, 0xFF, 0, 0, 0, 0
        db 15, 59, 172, 0xFF, 0, 0, 0, 0
        db 15, 60, 173, 0xFF, 0, 0, 0, 0
        db 15, 61, 174, 0xFF, 0, 0, 0, 0
        db 15, 62, 175, 0xFF, 0, 0, 0, 0
        db 15, 63, 176, 0xFF, 0, 0, 0, 0
        db 15, 64, 177, 0xFF, 0, 0, 0, 0
        db 15, 65, 178, 0xFF, 0, 0, 0, 0
        db 15, 66, 179, 0xFF, 0, 0, 0, 0
        db 15, 67, 180, 0xFF, 0, 0, 0, 0
        db 15, 68, 0xFF, 0xFF, 0, 'D', 0xFF, 3
        ; Entry 2 track (row 19) and switch 2
        db 18, 3, 182, 0xFF, 0, 0, 0, 0
        db 18, 4, 183, 0xFF, 0, 0, 0, 0
        db 18, 5, 184, 0xFF, 0, 0, 0, 0
        db 18, 6, 185, 0xFF, 0, 0, 0, 0
        db 18, 7, 186, 0xFF, 0, 0, 0, 0
        db 18, 8, 187, 0xFF, 0, 0, 0, 0
        db 18, 9, 188, 0xFF, 0, 0, 0, 0
        db 18, 10, 189, 0xFF, 0, 0, 0, 0
        db 18, 11, 190, 0xFF, 0, 0, 0, 0
        db 18, 12, 191, 0xFF, 0, 0, 0, 0
        db 18, 13, 192, 0xFF, 0, 0, 0, 0
        db 18, 14, 193, 0xFF, 0, 0, 0, 0
        db 18, 15, 194, 250, 2, 0, 1, 0
        ; Switch 2 down: direct route to station D (lower)
        db 19, 15, 195, 0xFF, 0, 0, 1, 0
        db 20, 15, 196, 0xFF, 0, 0, 1, 0
        db 21, 15, 197, 0xFF, 0, 0, 1, 0
        db 21, 16, 198, 0xFF, 0, 0, 0, 0
        db 21, 17, 199, 0xFF, 0, 0, 0, 0
        db 21, 18, 200, 0xFF, 0, 0, 0, 0
        db 21, 19, 201, 0xFF, 0, 0, 0, 0
        db 21, 20, 202, 0xFF, 0, 0, 0, 0
        db 21, 21, 203, 0xFF, 0, 0, 0, 0
        db 21, 22, 204, 0xFF, 0, 0, 0, 0
        db 21, 23, 205, 0xFF, 0, 0, 0, 0
        db 21, 24, 206, 0xFF, 0, 0, 0, 0
        db 21, 25, 207, 0xFF, 0, 0, 0, 0
        db 21, 26, 208, 0xFF, 0, 0, 0, 0
        db 21, 27, 209, 0xFF, 0, 0, 0, 0
        db 21, 28, 210, 0xFF, 0, 0, 0, 0
        db 21, 29, 211, 0xFF, 0, 0, 0, 0
        db 21, 30, 212, 0xFF, 0, 0, 0, 0
        db 21, 31, 213, 0xFF, 0, 0, 0, 0
        db 21, 32, 214, 0xFF, 0, 0, 0, 0
        db 21, 33, 215, 0xFF, 0, 0, 0, 0
        db 21, 34, 216, 0xFF, 0, 0, 0, 0
        db 21, 35, 217, 0xFF, 0, 0, 0, 0
        db 21, 36, 218, 0xFF, 0, 0, 0, 0
        db 21, 37, 219, 0xFF, 0, 0, 0, 0
        db 21, 38, 220, 0xFF, 0, 0, 0, 0
        db 21, 39, 221, 0xFF, 0, 0, 0, 0
        db 21, 40, 222, 0xFF, 0, 0, 0, 0
        db 21, 41, 223, 0xFF, 0, 0, 0, 0
        db 21, 42, 224, 0xFF, 0, 0, 0, 0
        db 21, 43, 225, 0xFF, 0, 0, 0, 0
        db 21, 44, 226, 0xFF, 0, 0, 0, 0
        db 21, 45, 227, 0xFF, 0, 0, 0, 0
        db 21, 46, 228, 0xFF, 0, 0, 0, 0
        db 21, 47, 229, 0xFF, 0, 0, 0, 0
        db 21, 48, 230, 0xFF, 0, 0, 0, 0
        db 21, 49, 231, 0xFF, 0, 0, 0, 0
        db 21, 50, 232, 0xFF, 0, 0, 0, 0
        db 21, 51, 233, 0xFF, 0, 0, 0, 0
        db 21, 52, 234, 0xFF, 0, 0, 0, 0
        db 21, 53, 235, 0xFF, 0, 0, 0, 0
        db 21, 54, 236, 0xFF, 0, 0, 0, 0
        db 21, 55, 237, 0xFF, 0, 0, 0, 0
        db 21, 56, 238, 0xFF, 0, 0, 0, 0
        db 21, 57, 239, 0xFF, 0, 0, 0, 0
        db 21, 58, 240, 0xFF, 0, 0, 0, 0
        db 21, 59, 241, 0xFF, 0, 0, 0, 0
        db 21, 60, 242, 0xFF, 0, 0, 0, 0
        db 21, 61, 243, 0xFF, 0, 0, 0, 0
        db 21, 62, 244, 0xFF, 0, 0, 0, 0
        db 21, 63, 245, 0xFF, 0, 0, 0, 0
        db 21, 64, 246, 0xFF, 0, 0, 0, 0
        db 21, 65, 247, 0xFF, 0, 0, 0, 0
        db 21, 66, 248, 0xFF, 0, 0, 0, 0
        db 21, 67, 249, 0xFF, 0, 0, 0, 0
        db 21, 68, 0xFF, 0xFF, 0, 'D', 0xFF, 4
        ; Switch 2 up: spine back to the junction
        db 17, 15, 251, 0xFF, 0, 0, 1, 0
        db 16, 15, 252, 0xFF, 0, 0, 1, 0
        db 15, 15, 253, 0xFF, 0, 0, 1, 0
        db 14, 15, 254, 0xFF, 0, 0, 1, 0
        db 13, 15, 73, 0xFF, 0, 0, 1, 0

entrycell:      db 0, 181
switchcell:     db 12, 193, 95, 147
stationcell:    db 69, 131, 162, 180, 249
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
        cmp al, SC_ESC   ; SC_ESC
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
        mov byte [wintarget], WINSINGLE   ; WINSINGLE
        mov byte [speedtarget], SPEEDSINGLE   ; SPEEDSINGLE
        mov word [keytab], keysingle
        ret
setupmode_coop:
        mov byte [wintarget], WINCOOP   ; WINCOOP
        mov byte [speedtarget], SPEEDCOOP   ; SPEEDCOOP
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
        mov cx, MAXTRAINS   ; MAXTRAINS
        mov al, NOTRAIN   ; NOTRAIN
        rep stosb
        mov word [moveinterval], BASEINTERVAL   ; BASEINTERVAL (timer ticks per cell move)
        mov byte [spawncount], SPAWNEVERY   ; SPAWNEVERY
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
        cmp al, NOTRAIN   ; NOTRAIN
        je rebuildocc_next
        xor ah, ah
        mov di, ax
        mov byte [occ+di], 1
rebuildocc_next:
        inc si
        cmp si, MAXTRAINS   ; MAXTRAINS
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
        mov al, [cells+bx+CELL_SWITCH]   ; CELL_SWITCH
        or al, al
        jz nextcell_plain
        dec al
        xor ah, ah
        mov di, ax
        mov al, [swstate+di]
        xor ah, ah
        mov di, ax
        mov al, [cells+bx+CELL_NEXT0+di]   ; CELL_NEXT0
        jmp nextcell_done
nextcell_plain:
        mov al, [cells+bx+CELL_NEXT0]   ; CELL_NEXT0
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
        cmp al, NOTRAIN   ; NOTRAIN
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
        cmp si, MAXTRAINS   ; MAXTRAINS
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
        cmp word [mistakes], MAXMISTAKES   ; MAXMISTAKES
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
        mov al, [cells+bx+CELL_SIDX]   ; CELL_SIDX
        xor ah, ah
        mov di, ax
        mov byte [stflash+di], FLASHTICKS   ; FLASHTICKS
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
        mov byte [trcell+si], NOTRAIN   ; NOTRAIN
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
        cmp al, NOTRAIN   ; NOTRAIN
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
        mov dl, [cells+bx+CELL_STATION]   ; CELL_STATION
        or dl, dl
        jz applymoves_next
        call arrive
applymoves_next:
        inc si
        cmp si, MAXTRAINS   ; MAXTRAINS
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
        push dx
        push si
        push di
        xor si, si
spawntrain_find:
        cmp byte [trcell+si], NOTRAIN   ; NOTRAIN
        je spawntrain_gotslot
        inc si
        cmp si, MAXTRAINS   ; MAXTRAINS
        jb spawntrain_find
        jmp spawntrain_done
spawntrain_gotslot:
        mov cx, 4               ; pick the destination first: A-D, 25% each
        call random
        add al, 'A'
        mov dl, al              ; dl = destination letter
        cmp al, 'A'
        jne spawntrain_anyentry
        xor bx, bx              ; A is only reachable from entry 1
        jmp spawntrain_try
spawntrain_anyentry:
        mov cx, 2               ; B, C, D can come from either entry
        call random
        mov bx, ax
spawntrain_try:
        mov al, [entrycell+bx]
        xor ah, ah
        mov di, ax
        cmp byte [occ+di], 0
        je spawntrain_set
        cmp dl, 'A'
        je spawntrain_done      ; A cannot use entry 2: skip until entry 1 is clear
        xor bx, 1               ; entry busy: try the other one
        mov al, [entrycell+bx]
        xor ah, ah
        mov di, ax
        cmp byte [occ+di], 0
        jne spawntrain_done
spawntrain_set:
        mov [trdest+si], dl
        mov ax, di
        mov [trcell+si], al
        mov byte [occ+di], 1
spawntrain_done:
        pop di
        pop si
        pop dx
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
        cmp byte [spawncount], SPAWNEVERY   ; SPAWNEVERY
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
