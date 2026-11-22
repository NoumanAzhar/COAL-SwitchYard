VIDEOSEG        equ 0xB800
MAXTRAINS       equ 8
NOTRAIN         equ 0xFF
BASEINTERVAL    equ 6
SPAWNEVERY      equ 8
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
CELL_GLYPH      equ 6
CELL_SIDX       equ 7

GL_H            equ 0xCD
GL_V            equ 0xBA
GL_DR           equ 0xC9
GL_UR           equ 0xC8
GL_VR           equ 0xCC

ATTR_TRACK      equ 0x07
ATTR_SWITCH     equ 0x70
ATTR_ROUTEON    equ 0x0A
ATTR_ROUTEOFF   equ 0x04
ATTR_FLASHOK    equ 0xE0
ATTR_FLASHBAD   equ 0xCF

SC_ESC          equ 0x01
SC_1            equ 0x02
SC_2            equ 0x03
SC_R            equ 0x13
SC_M            equ 0x32

tickcount:      dw 0
lastseen:       dw 0
oldtimer:       dd 0
oldkbd:         dd 0
kbhead:         dw 0
kbtail:         dw 0
kbbuf:          times 16 db 0
keystate:       times 128 db 0
seed:           dw 0x1234
gamemode:       db 1
wintarget:      db WINSINGLE
speedtarget:    db SPEEDSINGLE
keytab:         dw 0
quitflag:       db 0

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

stationattr:    db 0x4F, 0x2F, 0x1F, 0x5F
capattr:        db 0x04, 0x02, 0x01, 0x05, 0x05
stationrow:     db 3, 5, 8, 10, 14

swrow:          db 12, 12, 13, 13
swcol:          db 64, 71, 64, 71
swlabel:        db '1:A    ', 0
                db '1:SHR  ', 0
                db '2:D    ', 0
                db '2:SHR  ', 0
                db '3:B    ', 0
                db '3:->4  ', 0
                db '4:C    ', 0
                db '4:D    ', 0

boxsingle:      db 0xDA, 0xC4, 0xBF, 0xB3, ' ', 0xB3, 0xC0, 0xC4, 0xD9
boxdouble:      db 0xC9, 0xCD, 0xBB, 0xBA, ' ', 0xBA, 0xC8, 0xCD, 0xBC

strtitle:       db 'S W I T C H Y A R D', 0
strfooter:      db 'ESC - quit to DOS', 0
strentry1:      db '[ENTRY 1]', 0
strentry2:      db '[ENTRY 2]', 0
strlabela:      db 'Direct route to A', 0
strlabeld:      db 'Direct route to D', 0
strlabels:      db 'Shared track', 0
strlabelb:      db 'Exit to B', 0
strmode:        db 'MODE', 0
strscore:       db 'SCORE', 0
strmist:        db 'MISTAKES', 0
strtime:        db 'TIME', 0
strspeed:       db 'SPEED', 0
strtrains:      db 'TRAINS', 0
strswitch:      db 'SWITCHES', 0
strsingle:      db 'SINGLE', 0
strcoop:        db 'CO-OP ', 0
strnormal:      db 'NORMAL', 0
strfast:        db 'FAST  ', 0
strhelp1:       db 'Every train shows its destination letter. Send it to the matching station.', 0
strhelp2:       db 'A wrong station counts as a mistake. Five mistakes end the game.', 0
strkeys1:       db 'Controls: keys 1 2 3 4 toggle switches 1 2 3 4', 0
strkeys2:       db 'Controls: player 1 keys 1 2 (switches 1 2), player 2 keys J K (switches 3 4)', 0

strsub:         db 'Switch the tracks and guide every train to its station', 0
strmenu1:       db '1 - Single player', 0
strmenu2:       db '2 - Two player co-op', 0
strmenu3:       db 'ESC - Exit', 0
strmenukeys:    db 'Single: keys 1-4    Co-op: player 1 keys 1 2, player 2 keys J K', 0

strwin:         db 'ALL TRAINS DELIVERED - YOU WIN!', 0
strlose:        db 'TOO MANY MISTAKES - GAME OVER', 0
strres1:        db 'Correct deliveries', 0
strres2:        db 'Mistakes', 0
strres3:        db 'Time', 0
strres4:        db 'R - Replay    M - Menu    ESC - Exit', 0
strbye:         db 'SwitchYard closed. Interrupt vectors restored.', 13, 10, '$'
