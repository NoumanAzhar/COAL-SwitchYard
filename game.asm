playgame:
        push bx
        call resetgame
        call drawscene
        mov byte [quitflag], 0
.loop:
        call keyhandler
        cmp byte [quitflag], 1
        jne .running
        xor al, al
        jmp .exit
.running:
        mov ax, [tickcount]
        mov bx, ax
        sub bx, [lastseen]
        jnz .ticked
        cmp byte [dirty], 0
        jne .paint
        hlt
        jmp .loop
.ticked:
        mov [lastseen], ax
        call advancetime
        call decflash
        add [movecount], bx
        mov ax, [moveinterval]
        cmp [movecount], ax
        jb .paint
        mov word [movecount], 0
        call updatetrains
.paint:
        mov byte [dirty], 0
        call renderframe
        cmp byte [result], 0
        je .loop
        mov al, 1
.exit:
        pop bx
        ret
