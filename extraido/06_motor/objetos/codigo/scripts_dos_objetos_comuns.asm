; ====================================================================================================
; Golden Axe (Sega System 16B) - Scripts de animacao dos objetos comuns
; ROM do 68000: $0CDE0 a $0D397
; A6 = objeto em execucao; campos e variaveis identificados aparecem nos comentarios.
; ====================================================================================================
    dc.w    $02FF,$3500,$1020,$0000,$40C0,$1020,$0201,$4140; 0CDE0
    dc.w    $1060,$0000,$51C0,$1060,$0101,$51F0,$1090,$0000; 0CDF0
    dc.w    $FFFF,$001B,$001C,$001D,$001E,$001F,$0074,$0E1B; 0CE00
    dc.w    $0E1C,$0E1D,$0E1E,$0E1F,$0E74,$0BA0,$0BA1,$0BA2; 0CE10
    dc.w    $0BA3,$0BA4,$0BA5,$0BA6,$0BA7,$0BA8,$0BA9,$0BAA; 0CE20
    dc.w    $0BAB,$0260,$0269,$0261,$026A,$0262,$026B,$0263; 0CE30
    dc.w    $026C,$0264,$026D,$0265,$026E,$0269,$0260   ; 0CE40

script_0CE4E:                    ; 0CE4E  script de 8 bytes por passo, 1 passos
    dc.w    1
    ; dur   2  flags 2  dx    0  dy    0  quadro    1
    dc.b    $02,$02,$00,$00,$00,$00,$00,$01

script_0CE58:                    ; 0CE58  script de 8 bytes por passo, 3 passos
    dc.w    3
    ; dur   6  flags 1  dx    0  dy    0  quadro  488
    ; dur   6  flags 1  dx    0  dy    0  quadro  487
    ; dur   6  flags 1  dx    0  dy    0  quadro  486
    dc.b    $06,$01,$00,$00,$00,$00,$01,$E8
    dc.b    $06,$01,$00,$00,$00,$00,$01,$E7
    dc.b    $06,$01,$00,$00,$00,$00,$01,$E6
    dc.w    $0000,$CFA8,$0000,$CEEA,$0000,$CE8A,$0000,$CFAB; 0CE72
    dc.w    $0000,$CEEA,$0000,$CE8F,$0000,$0000,$0002,$0304; 0CE82
    dc.w    $0506,$0000,$0000,$000B,$0D08,$0E12,$0000,$0000; 0CE92
    dc.w    $0013,$090A,$0912,$0000,$0000,$000B,$150C,$0E12; 0CEA2
    dc.w    $0000,$0000,$0013,$1314,$0912,$0000,$0000,$000B; 0CEB2
    dc.w    $150C,$0E12,$0000,$0000,$0013,$131A,$0912,$0000; 0CEC2
    dc.w    $0000,$000B,$150C,$1612,$0000,$0000,$0013,$131A; 0CED2
    dc.w    $1312,$0000,$0000,$0000,$0203,$0405,$0600,$0000; 0CEE2
    dc.w    $0000,$0B0C,$0C0C,$0D0E,$0F10,$1112,$1314,$1414; 0CEF2
    dc.w    $0909,$0909,$0912,$0B0C,$0C0C,$0D0E,$0F10,$1112; 0CF02
    dc.w    $131A,$1414,$0909,$0909,$0912,$0B0C,$0C0C,$0D0E; 0CF12
    dc.w    $0F10,$1112,$131A,$1A14,$0909,$0909,$0912,$0B0C; 0CF22
    dc.w    $0C0C,$0D0E,$0F10,$1112,$131A,$1A1A,$0909,$0909; 0CF32
    dc.w    $0912,$0B0C,$0C0C,$150E,$0F10,$1112,$131A,$1A1A; 0CF42
    dc.w    $1309,$0909,$0912,$0B0C,$0C0C,$1516,$0F10,$1112; 0CF52
    dc.w    $131A,$1A1A,$1313,$0909,$0912,$0B0C,$0C0C,$1516; 0CF62
    dc.w    $1710,$1112,$131A,$1A1A,$1313,$1309,$0912,$0B0C; 0CF72
    dc.w    $0C0C,$1516,$1718,$1112,$131A,$1A1A,$1313,$1313; 0CF82
    dc.w    $0912,$0B0C,$0C0C,$1516,$1718,$1912,$131A,$1A1A; 0CF92
    dc.w    $1313,$1313,$1312,$0000,$0002,$0304,$0506,$0000; 0CFA2
    dc.w    $0000,$000B,$0C0D,$080E,$0F12,$0000,$0013,$1409; 0CFB2
    dc.w    $0A09,$0912,$0000,$000B,$0C0D,$080E,$0F12,$0000; 0CFC2
    dc.w    $0013,$1A09,$0A09,$0912,$0000,$000B,$0C15,$0C0E; 0CFD2
    dc.w    $0F12,$0000,$0013,$1A13,$1409,$0912,$0000,$000B; 0CFE2
    dc.w    $0C15,$0C0E,$0F12,$0000,$0013,$1A13,$1A09,$0912; 0CFF2
    dc.w    $0000,$000B,$0C15,$0C16,$0F12,$0000,$0013,$1A13; 0D002
    dc.w    $1A13,$0912,$0000,$000B,$0C15,$0C16,$1712,$0000; 0D012
    dc.w    $0013,$1A13,$1A13,$1312,$0000,$0000,$FFFF,$FFFF; 0D022
    dc.w    $0000,$B2D0,$0000,$B030,$0000,$B030,$0000,$B030; 0D032
    dc.w    $0000,$CC12,$12A8,$1080,$1390,$8E00,$0000,$CC34; 0D042
    dc.w    $122C,$1080,$12F0,$4F02,$0000,$CC3E,$124A,$1080; 0D052
    dc.w    $12F8,$8F00                                 ; 0D062

script_0D066:                    ; 0D066  script de 8 bytes por passo, 1 passos
    dc.w    1
    ; dur   6  flags 0  dx    6  dy    1  quadro  525
    dc.b    $06,$00,$00,$06,$00,$01,$02,$0D

script_0D070:                    ; 0D070  script de 8 bytes por passo, 3 passos
    dc.w    3
    ; dur  32  flags 0  dx   10  dy    0  quadro  528
    ; dur  16  flags 0  dx    6  dy    1  quadro  525
    ; dur   8  flags 0  dx   10  dy    0  quadro  526
    dc.b    $20,$00,$00,$0A,$00,$00,$02,$10
    dc.b    $10,$00,$00,$06,$00,$01,$02,$0D
    dc.b    $08,$00,$00,$0A,$00,$00,$02,$0E
    dc.w    $0800,$000A,$0000,$020F                     ; 0D08A

script_0D092:                    ; 0D092  script de 8 bytes por passo, 3 passos
    dc.w    3
    ; dur   8  flags 0  dx    8  dy    0  quadro  528
    ; dur   8  flags 0  dx    9  dy    0  quadro  529
    ; dur   8  flags 0  dx    6  dy    0  quadro  530
    dc.b    $08,$00,$00,$08,$00,$00,$02,$10
    dc.b    $08,$00,$00,$09,$00,$00,$02,$11
    dc.b    $08,$00,$00,$06,$00,$00,$02,$12

script_0D0AC:                    ; 0D0AC  script de 8 bytes por passo, 3 passos
    dc.w    3
    ; dur 210  flags 0  dx    0  dy    0  quadro  538
    ; dur   8  flags 0  dx    8  dy    0  quadro  536
    ; dur   8  flags 0  dx    8  dy    0  quadro  537
    dc.b    $D2,$00,$00,$00,$00,$00,$02,$1A
    dc.b    $08,$00,$00,$08,$00,$00,$02,$18
    dc.b    $08,$00,$00,$08,$00,$00,$02,$19

script_0D0C6:                    ; 0D0C6  script de 8 bytes por passo, 1 passos
    dc.w    1
    ; dur   6  flags 0  dx   -1  dy   24  quadro  531
    dc.b    $06,$00,$FF,$FF,$00,$18,$02,$13

script_0D0D0:                    ; 0D0D0  script de 8 bytes por passo, 4 passos
    dc.w    4
    ; dur   6  flags 0  dx   -6  dy   14  quadro  535
    ; dur   8  flags 0  dx    2  dy    3  quadro  532
    ; dur   8  flags 0  dx    0  dy   10  quadro  533
    ; dur 216  flags 0  dx   -4  dy   13  quadro  534
    dc.b    $06,$00,$FF,$FA,$00,$0E,$02,$17
    dc.b    $08,$00,$00,$02,$00,$03,$02,$14
    dc.b    $08,$00,$00,$00,$00,$0A,$02,$15
    dc.b    $D8,$00,$FF,$FC,$00,$0D,$02,$16

script_0D0F2:                    ; 0D0F2  script de 8 bytes por passo, 1 passos
    dc.w    1
    ; dur   6  flags 0  dx    0  dy   -4  quadro  442
    dc.b    $06,$00,$00,$00,$FF,$FC,$01,$BA

script_0D0FC:                    ; 0D0FC  script de 8 bytes por passo, 1 passos
    dc.w    1
    ; dur   6  flags 0  dx    0  dy   -6  quadro 1143
    dc.b    $06,$00,$00,$00,$FF,$FA,$04,$77

script_0D106:                    ; 0D106  script de 8 bytes por passo, 3 passos
    dc.w    3
    ; dur   9  flags 0  dx    0  dy   -6  quadro 1143
    ; dur   9  flags 0  dx    0  dy   -6  quadro 1152
    ; dur   9  flags 0  dx    0  dy   -6  quadro 1161
    dc.b    $09,$00,$00,$00,$FF,$FA,$04,$77
    dc.b    $09,$00,$00,$00,$FF,$FA,$04,$80
    dc.b    $09,$00,$00,$00,$FF,$FA,$04,$89

script_0D120:                    ; 0D120  script de 8 bytes por passo, 7 passos
    dc.w    7
    ; dur   8  flags 0  dx    5  dy    2  quadro 1169
    ; dur   6  flags 0  dx    0  dy    2  quadro 1146
    ; dur   6  flags 0  dx    0  dy    2  quadro 1164
    ; dur   6  flags 0  dx    3  dy    1  quadro 1165
    ; dur   6  flags 0  dx    2  dy    2  quadro 1166
    ; dur   6  flags 0  dx    2  dy    2  quadro 1167
    ; dur   6  flags 0  dx    5  dy    2  quadro 1168
    dc.b    $08,$00,$00,$05,$00,$02,$04,$91
    dc.b    $06,$00,$00,$00,$00,$02,$04,$7A
    dc.b    $06,$00,$00,$00,$00,$02,$04,$8C
    dc.b    $06,$00,$00,$03,$00,$01,$04,$8D
    dc.b    $06,$00,$00,$02,$00,$02,$04,$8E
    dc.b    $06,$00,$00,$02,$00,$02,$04,$8F
    dc.b    $06,$00,$00,$05,$00,$02,$04,$90

script_0D15A:                    ; 0D15A  script de 8 bytes por passo, 2 passos
    dc.w    2
    ; dur 255  flags 0  dx    5  dy    4  quadro  404
    ; dur  60  flags 0  dx    5  dy    2  quadro 1169
    dc.b    $FF,$00,$00,$05,$00,$04,$01,$94
    dc.b    $3C,$00,$00,$05,$00,$02,$04,$91

script_0D16C:                    ; 0D16C  script de 8 bytes por passo, 1 passos
    dc.w    1
    ; dur   6  flags 0  dx    0  dy  -58  quadro 1077
    dc.b    $06,$00,$00,$00,$FF,$C6,$04,$35

script_0D176:                    ; 0D176  script de 8 bytes por passo, 1 passos
    dc.w    1
    ; dur   6  flags 0  dx    0  dy  -54  quadro 1076
    dc.b    $06,$00,$00,$00,$FF,$CA,$04,$34

script_0D180:                    ; 0D180  script de 8 bytes por passo, 1 passos
    dc.w    1
    ; dur   6  flags 0  dx    1  dy  -64  quadro 1078
    dc.b    $06,$00,$00,$01,$FF,$C0,$04,$36

script_0D18A:                    ; 0D18A  script de 8 bytes por passo, 1 passos
    dc.w    1
    ; dur   6  flags 0  dx   -1  dy  -64  quadro 1078
    dc.b    $06,$00,$FF,$FF,$FF,$C0,$04,$36

script_0D194:                    ; 0D194  script de 8 bytes por passo, 1 passos
    dc.w    1
    ; dur   6  flags 0  dx    1  dy  -74  quadro 1078
    dc.b    $06,$00,$00,$01,$FF,$B6,$04,$36

script_0D19E:                    ; 0D19E  script de 8 bytes por passo, 1 passos
    dc.w    1
    ; dur   6  flags 0  dx   -1  dy  -74  quadro 1078
    dc.b    $06,$00,$FF,$FF,$FF,$B6,$04,$36

script_0D1A8:                    ; 0D1A8  script de 8 bytes por passo, 1 passos
    dc.w    1
    ; dur   6  flags 0  dx    0  dy    4  quadro 1128
    dc.b    $06,$00,$00,$00,$00,$04,$04,$68

script_0D1B2:                    ; 0D1B2  script de 8 bytes por passo, 4 passos
    dc.w    4
    ; dur  12  flags 0  dx   -6  dy    0  quadro 1129
    ; dur  12  flags 0  dx   -6  dy    0  quadro 1130
    ; dur  12  flags 0  dx   -6  dy    0  quadro 1131
    ; dur  12  flags 0  dx   -6  dy    0  quadro 1132
    dc.b    $0C,$00,$FF,$FA,$00,$00,$04,$69
    dc.b    $0C,$00,$FF,$FA,$00,$00,$04,$6A
    dc.b    $0C,$00,$FF,$FA,$00,$00,$04,$6B
    dc.b    $0C,$00,$FF,$FA,$00,$00,$04,$6C

script_0D1D4:                    ; 0D1D4  script de 8 bytes por passo, 4 passos
    dc.w    4
    ; dur  12  flags 0  dx    0  dy    0  quadro 1133
    ; dur  12  flags 0  dx    0  dy    0  quadro 1134
    ; dur  12  flags 0  dx    0  dy    0  quadro 1135
    ; dur  12  flags 0  dx    0  dy    0  quadro 1136
    dc.b    $0C,$00,$00,$00,$00,$00,$04,$6D
    dc.b    $0C,$00,$00,$00,$00,$00,$04,$6E
    dc.b    $0C,$00,$00,$00,$00,$00,$04,$6F
    dc.b    $0C,$00,$00,$00,$00,$00,$04,$70

script_0D1F6:                    ; 0D1F6  script de 8 bytes por passo, 4 passos
    dc.w    4
    ; dur   6  flags 0  dx    0  dy    0  quadro 1133
    ; dur   6  flags 0  dx    0  dy    0  quadro 1134
    ; dur   6  flags 0  dx    0  dy    0  quadro 1135
    ; dur   6  flags 0  dx    0  dy    0  quadro 1136
    dc.b    $06,$00,$00,$00,$00,$00,$04,$6D
    dc.b    $06,$00,$00,$00,$00,$00,$04,$6E
    dc.b    $06,$00,$00,$00,$00,$00,$04,$6F
    dc.b    $06,$00,$00,$00,$00,$00,$04,$70
    dc.w    $0018,$FFD8,$14C0,$10CF,$0018,$FFE8,$14C0,$108F; 0D218
    dc.w    $0010,$FFE0,$1500,$10AF,$000C,$FFC0,$1538,$112F; 0D228
    dc.w    $FFF0,$FFE0,$15A0,$106F,$FFF0,$FFD0,$15C0,$10CF; 0D238
    dc.w    $FFE8,$FFE8,$1600,$108F,$FFD0,$FFF0,$1640,$104F; 0D248
    dc.w    $1548,$1550,$1558,$1560,$1568,$1570,$1578,$1580; 0D258
    dc.w    $0492,$F800,$0100,$0000,$0495,$FA00,$FE00,$0001; 0D268
    dc.w    $0493,$FC00,$0200,$0001,$0494,$FE00,$FF00,$0002; 0D278
    dc.w    $0495,$0200,$0100,$0002,$0492,$0400,$FE00,$0001; 0D288
    dc.w    $0494,$0600,$0200,$0001,$0493,$0800,$FF00,$0000; 0D298
    dc.w    $0032                                       ; 0D2A8

script_0D2AA:                    ; 0D2AA  script de 12 bytes por passo, 3 passos
    dc.w    3
    ; dur  10  flags 0  dx    0  dy  -55  quadro  565   caixa [0, 0, 55, 55]
    ; dur   8  flags 0  dx    0  dy  -22  quadro  563   caixa [0, 0, 22, 22]
    ; dur   8  flags 0  dx    0  dy  -39  quadro  564   caixa [0, 0, 39, 39]
    dc.b    $0A,$00,$00,$00,$FF,$C9,$00,$00,$37,$37,$02,$35
    dc.b    $08,$00,$00,$00,$FF,$EA,$00,$00,$16,$16,$02,$33
    dc.b    $08,$00,$00,$00,$FF,$D9,$00,$00,$27,$27,$02,$34
    dc.w    $FFFF,$2053,$5441,$4745,$2031,$2053,$5441,$4745; 0D2D0
    dc.w    $2033,$2053,$5441,$4745,$2035,$2053,$5441,$4745; 0D2E0
    dc.w    $2037,$2053,$5441,$4745,$2039,$2053,$5441,$4745; 0D2F0
    dc.w    $2032,$2053,$5441,$4745,$2034,$2053,$5441,$4745; 0D300
    dc.w    $2036,$2053,$5441,$4745,$2038,$424F,$4E55,$5320; 0D310
    dc.w    $5354,$4147,$4549,$4E43,$5245,$4153,$4520,$594F; 0D320
    dc.w    $5552,$2050,$4F57,$4552,$5320,$0002,$000D,$000D; 0D330
    dc.w    $0003,$0003,$0003,$4E71,$4E71               ; 0D340

; --------------------------------------------------------------------------------
sub_0D34A:
    move.b  #$13, $b(a6)                            ; 0D34A  1d7c0013000b  paleta
    clr.b   $1(a6)                                  ; 0D350  422e0001
    lea.l   $d3fe(pc), a0                           ; 0D354  41fa00a8  ax_battler
    move.l  a0, $2(a6)                              ; 0D358  2d480002  manipulador
    move.b  #$0, $71(a6)                            ; 0D35C  1d7c00000071
    move.w  #$f808, $52(a6)                         ; 0D362  3d7cf8080052
    move.b  #$7f, $73(a6)                           ; 0D368  1d7c007f0073  golpes_que_da
    move.b  #$7f, $72(a6)                           ; 0D36E  1d7c007f0072  golpes_que_recebe
    bsr.w   ax_reacao_04                            ; 0D374  610007be
    jsr     aloca_paleta                            ; 0D378  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    bsr.w   ax_battler                              ; 0D37E  6100007e  Manipulador: golpe recebido, queda, controle e estado.
    move.l  a6, -(a7)                               ; 0D382  2f0e
    lea.l   $80(a6), a6                             ; 0D384  4dee0080  objeto_acoplado
    jsr     libera_paleta                           ; 0D388  4eb90000400e  Libera a linha de paleta do objeto.
    movea.l (a7)+, a6                               ; 0D38E  2c5f
    moveq   #$16, d0                                ; 0D390  7016
    jmp     cria_arma                               ; 0D392  4ef90000aeb0
