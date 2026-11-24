[org 0x0100]
cpu 8086

        jmp start

MAXTRAINS       equ 8
NOTRAIN         equ 0xFF
BASEINTERVAL    equ 7
SPAWNEVERY      equ 10
MAXMISTAKES     equ 5
WINSINGLE       equ 10
WINCOOP         equ 20
SPEEDSINGLE     equ 6
SPEEDCOOP       equ 12
FLASHTICKS      equ 8

CELL_ROW        equ 0
CELL_COL        equ 1
CELL_NEXT0      equ 2
CELL_NEXT1      equ 3
CELL_SWITCH     equ 4
CELL_STATION    equ 5
CELL_TILE       equ 6
CELL_SIDX       equ 7

TL_H            equ 0
TL_V            equ 1
TL_SE           equ 2
TL_NE           equ 3
TL_NSE          equ 4
TL_NSW          equ 5
TL_NEW          equ 6
TL_EWS          equ 7
TL_NONE         equ 0xFF

STCOL           equ 66
A_GRASS         equ 0x2A
A_TRACK         equ 0x60
A_BADGE         equ 0x70

SC_ESC          equ 0x01
SC_1            equ 0x02
SC_2            equ 0x03
SC_R            equ 0x13

tickcount:      dw 0
lastseen:       dw 0
oldtimer:       dd 0
oldkbd:         dd 0
kbhead:         dw 0
kbtail:         dw 0
kbbuf:          times 16 db 0
keystate:       times 128 db 0
seed:           dw 0x1234
grassseed:      dw 0
gamemode:       db 1
wintarget:      db WINSINGLE
speedtarget:    db SPEEDSINGLE
keytab:         dw 0
quitflag:       db 0

bufseg:         dw 0
bgseg:          dw 0
drawseg:        dw 0

keysingle:      db 0x02, 0, 0x03, 1, 0x04, 2, 0x05, 3, 0xFF
keycoop:        db 0x02, 0, 0x03, 1, 0x24, 2, 0x25, 3, 0xFF

statebegin:
swstate:        times 4 db 0
stflash:        times 5 db 0
stflashbad:     times 5 db 0
trcell:         times MAXTRAINS db 0
trdest:         times MAXTRAINS db 0
trnew:          times MAXTRAINS db 0
occ:            times 256 db 0
claim:          times 256 db 0
score:          dw 0
mistakes:       dw 0
seconds:        dw 0
timeacc:        dw 0
movecount:      dw 0
moveinterval:   dw 0
speedapplied:   db 0
spawncount:     db 0
result:         db 0
dirty:          db 0
stateend:

%include "gfx.asm"
%include "logic.asm"

initsystem:
        mov ax, 0x0003
        int 0x10
        mov ah, 0x01
        mov cx, 0x2000
        int 0x10
        mov ax, cs
        add ax, 0x1000
        mov [bufseg], ax
        add ax, 0x1000
        mov [bgseg], ax
        xor ax, ax
        mov es, ax
        mov ax, [es:0x046C]
        mov [seed], ax
        mov ax, cs
        mov es, ax
        call hookvectors
        ret

shutdown:
        call unhookvectors
        mov ax, 0x0003
        int 0x10
        mov ax, 0x4C00
        int 0x21

playgame:
        push bx
        call resetgame
        call drawstatic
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

start:
        call initsystem
        call menuscreen
        or al, al
        jz quitgame
        call setupmode
replay:
        call playgame
        or al, al
        jz quitgame
        call resultscreen
        or al, al
        jnz replay
quitgame:
        call shutdown
