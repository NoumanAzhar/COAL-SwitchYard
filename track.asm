%assign nid 0
%assign tr_r 0
%assign tr_c 0
%assign tr_i 0

%macro mark 1
%1 equ nid
%endmacro

%macro trun 7
%assign tr_r %1
%assign tr_c %2
%assign tr_i 1
%rep %5
%if tr_i == %5
        db tr_r, tr_c, %7, 0xFF, 0, 0, %6, 0
%else
        db tr_r, tr_c, nid+1, 0xFF, 0, 0, %6, 0
%endif
%assign nid nid+1
%assign tr_r tr_r+%3
%assign tr_c tr_c+%4
%assign tr_i tr_i+1
%endrep
%endmacro

%macro swcell 5
        db %1, %2, %4, %5, %3, 0, 48+%3, 0
%assign nid nid+1
%endmacro

%macro station 4
        db %1, %2, 0xFF, 0xFF, 0, %3, %3, %4
%assign nid nid+1
%endmacro

cells:
        mark    E1_START
        trun    5, 10, 0, 1, 6, GL_H, SW1_ID
        mark    SW1_ID
        swcell  5, 16, 1, A_UP, S_DN
        mark    A_UP
        trun    4, 16, 0, 0, 1, GL_V, A_CORNER
        mark    A_CORNER
        trun    3, 16, 0, 0, 1, GL_DR, A_LINE
        mark    A_LINE
        trun    3, 17, 0, 1, 41, GL_H, ST_A
        mark    ST_A
        station 3, 58, 'A', 0
        mark    S_DN
        trun    6, 16, 1, 0, 2, GL_V, JUNC
        mark    JUNC
        trun    8, 16, 0, 0, 1, GL_VR, SH1
        mark    SH1
        trun    8, 17, 0, 1, 17, GL_H, SW3_ID
        mark    SW3_ID
        swcell  8, 34, 3, B_UP, SH2
        mark    B_UP
        trun    7, 34, -1, 0, 2, GL_V, B_CORNER
        mark    B_CORNER
        trun    5, 34, 0, 0, 1, GL_DR, B_LINE
        mark    B_LINE
        trun    5, 35, 0, 1, 23, GL_H, ST_B
        mark    ST_B
        station 5, 58, 'B', 1
        mark    SH2
        trun    8, 35, 0, 1, 9, GL_H, SW4_ID
        mark    SW4_ID
        swcell  8, 44, 4, C_LINE, D_DN
        mark    C_LINE
        trun    8, 45, 0, 1, 13, GL_H, ST_C
        mark    ST_C
        station 8, 58, 'C', 2
        mark    D_DN
        trun    9, 44, 0, 0, 1, GL_V, D_CORNER
        mark    D_CORNER
        trun    10, 44, 0, 0, 1, GL_UR, D_LINE
        mark    D_LINE
        trun    10, 45, 0, 1, 13, GL_H, ST_D1
        mark    ST_D1
        station 10, 58, 'D', 3
        mark    E2_START
        trun    11, 10, 0, 1, 6, GL_H, SW2_ID
        mark    SW2_ID
        swcell  11, 16, 2, D_DOWN, SH_UP
        mark    D_DOWN
        trun    12, 16, 1, 0, 2, GL_V, D2_CORNER
        mark    D2_CORNER
        trun    14, 16, 0, 0, 1, GL_UR, D2_LINE
        mark    D2_LINE
        trun    14, 17, 0, 1, 41, GL_H, ST_D2
        mark    ST_D2
        station 14, 58, 'D', 4
        mark    SH_UP
        trun    10, 16, -1, 0, 2, GL_V, JUNC

CELLCOUNT       equ nid

entrycell:      db E1_START, E2_START
switchcell:     db SW1_ID, SW2_ID, SW3_ID, SW4_ID
