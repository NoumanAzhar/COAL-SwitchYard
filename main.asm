[org 0x0100]

; Constants (plain numbers, no EQU):
;   MAXTRAINS    = 8
;   NOTRAIN      = 0xFF
;   BASEINTERVAL = 12
;   SPAWNEVERY   = 10
;   MAXMISTAKES  = 5
;   WINSINGLE    = 10
;   WINCOOP      = 20
;   SPEEDSINGLE  = 6
;   SPEEDCOOP    = 12
;   FLASHTICKS   = 8
;   CELL_ROW     = 0
;   CELL_COL     = 1
;   CELL_NEXT0   = 2
;   CELL_NEXT1   = 3
;   CELL_SWITCH  = 4
;   CELL_STATION = 5
;   CELL_TILE    = 6
;   CELL_SIDX    = 7
;   TL_H         = 0
;   TL_V         = 1
;   TL_SE        = 2
;   TL_NE        = 3
;   TL_NSE       = 4
;   TL_NSW       = 5
;   TL_NEW       = 6
;   TL_EWS       = 7
;   TL_NONE      = 0xFF
;   STCOL        = 66
;   A_GRASS      = 0x2A
;   A_TRACK      = 0x60
;   A_BADGE      = 0x70
;   SC_ESC       = 0x01
;   SC_1         = 0x02
;   SC_2         = 0x03
;   SC_R         = 0x13
;   CELLCOUNT    = 227

        jmp start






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
wintarget:      db 10   ; WINSINGLE
speedtarget:    db 6   ; SPEEDSINGLE
keytab:         dw 0
quitflag:       db 0
menusel:        db 0            ; highlighted menu option (0 single, 1 co-op)

drawbase:       dw 0            ; offset of the buffer currently drawn into
bgarr:          times 4000 db 0 ; background screen image (80x25x2 bytes)
bufarr:         times 4000 db 0 ; off-screen frame buffer (80x25x2 bytes)

keysingle:      db 0x02, 0, 0x03, 1, 0x04, 2, 0x05, 3, 0xFF
keycoop:        db 0x02, 0, 0x03, 1, 0x24, 2, 0x25, 3, 0xFF

statebegin:
swstate:        times 4 db 0
stflash:        times 5 db 0
stflashbad:     times 5 db 0
trcell:         times 8 db 0   ; MAXTRAINS
trdest:         times 8 db 0   ; MAXTRAINS
trnew:          times 8 db 0   ; MAXTRAINS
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
        mov ax, 0x0003         ; INT 10h AH=00: set 80x25 colour text mode (also clears screen)
        int 0x10
        mov ah, 0x01           ; INT 10h AH=01: set cursor shape
        mov cx, 0x2000         ; start line bit 5 set = cursor hidden
        int 0x10
        call hookvectors
        ret

shutdown:
        call unhookvectors
        mov ax, 0x0003         ; set text mode again: clears screen, restores normal cursor
        int 0x10
        mov ax, 0x4C00
        int 0x21

playgame:
        push bx
        call resetgame
        call drawstatic
        mov byte [quitflag], 0
playgame_loop:
        call keyhandler
        cmp byte [quitflag], 1
        jne playgame_running
        call pausescreen       ; ESC pauses: al = 0 resume, 1 menu
        or al, al
        jnz playgame_tomenu
        mov byte [quitflag], 0
        mov ax, [tickcount]    ; skip the time spent paused
        mov [lastseen], ax
        mov byte [dirty], 1
        call flushkeys
        jmp playgame_loop
playgame_tomenu:
        xor al, al
        jmp playgame_exit
playgame_running:
        mov ax, [tickcount]
        mov bx, ax
        sub bx, [lastseen]
        jnz playgame_ticked
        cmp byte [dirty], 0
        jne playgame_paint
        jmp playgame_loop
playgame_ticked:
        mov [lastseen], ax
        call advancetime
        call decflash
        add [movecount], bx
        mov ax, [moveinterval]
        cmp [movecount], ax
        jb playgame_paint
        mov word [movecount], 0
        call updatetrains
playgame_paint:
        mov byte [dirty], 0
        call renderframe
        cmp byte [result], 0
        je playgame_loop
        mov al, 1
playgame_exit:
        pop bx
        ret

start:
        call initsystem
mainmenu:
        call menuscreen
        or al, al
        jz quitgame
        call setupmode
        mov ax, [tickcount]    ; seed random numbers from time spent at the menu
        mov [seed], ax
replay:
        call playgame
        or al, al
        jz mainmenu            ; left from the pause menu
        call resultscreen
        or al, al
        jnz replay
        jmp mainmenu           ; MENU chosen on the win/lose screen
quitgame:
        call shutdown
