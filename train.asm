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
        jne .coop
        mov byte [wintarget], WINSINGLE
        mov byte [speedtarget], SPEEDSINGLE
        mov word [keytab], keysingle
        ret
.coop:
        mov byte [wintarget], WINCOOP
        mov byte [speedtarget], SPEEDCOOP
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
        mov cx, MAXTRAINS
        mov al, NOTRAIN
        rep stosb
        mov word [moveinterval], BASEINTERVAL
        mov byte [spawncount], SPAWNEVERY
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
.train:
        mov al, [trcell+si]
        cmp al, NOTRAIN
        je .next
        xor ah, ah
        mov di, ax
        mov byte [occ+di], 1
.next:
        inc si
        cmp si, MAXTRAINS
        jb .train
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
        mov al, [cells+bx+CELL_SWITCH]
        or al, al
        jz .plain
        dec al
        xor ah, ah
        mov di, ax
        mov al, [swstate+di]
        xor ah, ah
        mov di, ax
        mov al, [cells+bx+CELL_NEXT0+di]
        jmp .done
.plain:
        mov al, [cells+bx+CELL_NEXT0]
.done:
        pop di
        pop bx
        ret

planmoves:
        push ax
        push si
        push di
        xor si, si
.train:
        mov al, [trcell+si]
        mov [trnew+si], al
        cmp al, NOTRAIN
        je .next
        call nextcell
        xor ah, ah
        mov di, ax
        cmp byte [occ+di], 0
        jne .next
        cmp byte [claim+di], 0
        jne .next
        mov byte [claim+di], 1
        mov [trnew+si], al
.next:
        inc si
        cmp si, MAXTRAINS
        jb .train
        pop di
        pop si
        pop ax
        ret

checkspeed:
        push ax
        cmp byte [speedapplied], 0
        jne .done
        mov al, [speedtarget]
        xor ah, ah
        cmp [score], ax
        jb .done
        mov ax, [moveinterval]
        shr ax, 1
        jnz .store
        mov ax, 1
.store:
        mov [moveinterval], ax
        mov byte [speedapplied], 1
.done:
        pop ax
        ret

checkend:
        push ax
        cmp byte [result], 0
        jne .done
        cmp word [mistakes], MAXMISTAKES
        jb .notlost
        mov byte [result], 2
        jmp .done
.notlost:
        mov al, [wintarget]
        xor ah, ah
        cmp [score], ax
        jb .done
        mov byte [result], 1
.done:
        pop ax
        ret

arrive:
        push ax
        push di
        mov al, [cells+bx+CELL_SIDX]
        xor ah, ah
        mov di, ax
        mov byte [stflash+di], FLASHTICKS
        mov al, [trdest+si]
        cmp al, dl
        jne .wrong
        mov byte [stflashbad+di], 0
        inc word [score]
        call checkspeed
        jmp .gone
.wrong:
        mov byte [stflashbad+di], 1
        inc word [mistakes]
.gone:
        mov byte [trcell+si], NOTRAIN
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
.train:
        mov al, [trcell+si]
        cmp al, NOTRAIN
        je .next
        mov ah, [trnew+si]
        cmp ah, al
        je .next
        mov [trcell+si], ah
        mov al, ah
        xor ah, ah
        mov bx, ax
        shl bx, 1
        shl bx, 1
        shl bx, 1
        mov dl, [cells+bx+CELL_STATION]
        or dl, dl
        jz .next
        call arrive
.next:
        inc si
        cmp si, MAXTRAINS
        jb .train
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
.find:
        cmp byte [trcell+si], NOTRAIN
        je .gotslot
        inc si
        cmp si, MAXTRAINS
        jb .find
        jmp .done
.gotslot:
        mov cx, 2
        call random
        mov bx, ax
        mov al, [entrycell+bx]
        xor ah, ah
        mov di, ax
        cmp byte [occ+di], 0
        je .free
        xor bx, 1
        mov al, [entrycell+bx]
        xor ah, ah
        mov di, ax
        cmp byte [occ+di], 0
        jne .done
.free:
        or bx, bx
        jnz .second
        mov cx, 4
        call random
        add al, 'A'
        jmp .set
.second:
        mov cx, 3
        call random
        add al, 'B'
.set:
        mov [trdest+si], al
        mov ax, di
        mov [trcell+si], al
        mov byte [occ+di], 1
.done:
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
        cmp byte [spawncount], SPAWNEVERY
        jb .done
        mov byte [spawncount], 0
        call spawntrain
.done:
        ret

advancetime:
        push ax
        push cx
        push dx
        mov ax, bx
        mov cx, 10
        mul cx
        add [timeacc], ax
.sec:
        cmp word [timeacc], 182
        jb .done
        sub word [timeacc], 182
        inc word [seconds]
        jmp .sec
.done:
        pop dx
        pop cx
        pop ax
        ret

decflash:
        push si
        xor si, si
.next:
        cmp byte [stflash+si], 0
        je .skip
        dec byte [stflash+si]
.skip:
        inc si
        cmp si, 5
        jb .next
        pop si
        ret
