[org 0x0100]

%macro pushi 1
        mov ax, %1
        push ax
%endmacro

%macro print 4
        pushi %1
        pushi %2
        pushi %3
        pushi %4
        call printstr
%endmacro

%macro putc 3
        pushi %1
        pushi %2
        pushi %3
        call putcell
%endmacro

        jmp start

%include "data.asm"
%include "track.asm"
%include "video.asm"
%include "input.asm"
%include "draw.asm"
%include "train.asm"
%include "screens.asm"
%include "game.asm"

start:
        call initsystem
menuloop:
        call menuscreen
        or al, al
        jz quitgame
        call setupmode
replay:
        call playgame
        or al, al
        jz quitgame
        call resultscreen
        cmp al, 1
        je replay
        cmp al, 2
        je menuloop
quitgame:
        call shutdown
