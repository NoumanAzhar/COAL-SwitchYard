[org 0x0100]

; Constants (assembly-time names; they use no memory)
MAXTRAINS       equ 8       ; train slots on screen
NOTRAIN         equ 0xFF    ; marks an empty train slot
BASEINTERVAL    equ 12      ; timer ticks between train moves
SPAWNEVERY      equ 10      ; try to spawn a train every 10 movement updates
MAXMISTAKES     equ 5       ; lose at this many mistakes
WINSINGLE       equ 10      ; deliveries to win, single player
WINCOOP         equ 20      ; deliveries to win, co-op
SPEEDSINGLE     equ 6       ; speed-up score, single player
SPEEDCOOP       equ 12      ; speed-up score, co-op
FLASHTICKS      equ 8       ; station flash length
CELL_ROW        equ 0       ; byte positions inside a cells record
CELL_COL        equ 1
CELL_NEXT0      equ 2
CELL_NEXT1      equ 3
CELL_SWITCH     equ 4
CELL_STATION    equ 5
CELL_TILE       equ 6
CELL_SIDX       equ 7
TL_H            equ 0       ; tile codes
TL_V            equ 1
TL_SE           equ 2
TL_NE           equ 3
TL_NSE          equ 4
TL_NSW          equ 5
TL_NEW          equ 6
TL_EWS          equ 7
TL_NONE         equ 0xFF
STCOL           equ 66
A_GRASS         equ 0x2A    ; screen attributes
A_TRACK         equ 0x60
A_BADGE         equ 0x70
SC_ESC          equ 0x01    ; keyboard scancodes
SC_1            equ 0x02
SC_2            equ 0x03
SC_R            equ 0x13
CELLCOUNT       equ 255     ; records in the cells table

    jmp start

%include "gfx.asm"
%include "logic.asm"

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
wintarget:      db WINSINGLE   ; WINSINGLE
speedtarget:    db SPEEDSINGLE   ; SPEEDSINGLE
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
trcell:         times MAXTRAINS db 0   ; MAXTRAINS
trdest:         times MAXTRAINS db 0   ; MAXTRAINS
trnew:          times MAXTRAINS db 0   ; MAXTRAINS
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
