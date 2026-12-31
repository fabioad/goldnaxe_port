* Golden Axe (Sega System 16B): Scripts de animacao dos objetos comuns
* $0CDE0 a $0D397
    dc.w    $02FF,$3500,$1020,$0000,$40C0,$1020,$0201,$4140; 0CDE0
    dc.w    $1060,$0000,$51C0,$1060,$0101,$51F0,$1090,$0000; 0CDF0
    dc.w    $FFFF                                       ; 0CE00
loc_0CE02:
    dc.w    $001B,$001C,$001D,$001E,$001F,$0074         ; 0CE02
loc_0CE0E:
    dc.w    $0E1B,$0E1C,$0E1D,$0E1E,$0E1F,$0E74         ; 0CE0E
loc_0CE1A:
    dc.w    $0BA0,$0BA1,$0BA2,$0BA3,$0BA4,$0BA5,$0BA6,$0BA7; 0CE1A
    dc.w    $0BA8,$0BA9,$0BAA,$0BAB                     ; 0CE2A
loc_0CE32:
    dc.w    $0260,$0269,$0261,$026A,$0262,$026B,$0263,$026C; 0CE32
    dc.w    $0264,$026D,$0265,$026E,$0269,$0260         ; 0CE42
script_0CE4E:
* script de 8 bytes por passo, 1 passos
    dc.w    1
    dc.b    $02,$02,$00,$00,$00,$00,$00,$01                     ; dur 2 dx 0 dy 0 quadro 1
script_0CE58:
* script de 8 bytes por passo, 3 passos
    dc.w    3
    dc.b    $06,$01,$00,$00,$00,$00,$01,$E8                     ; dur 6 dx 0 dy 0 quadro 488
    dc.b    $06,$01,$00,$00,$00,$00,$01,$E7                     ; dur 6 dx 0 dy 0 quadro 487
    dc.b    $06,$01,$00,$00,$00,$00,$01,$E6                     ; dur 6 dx 0 dy 0 quadro 486
loc_0CE72:
    dc.w    $0000,$CFA8,$0000,$CEEA,$0000,$CE8A         ; 0CE72
loc_0CE7E:
    dc.w    $0000,$CFAB,$0000,$CEEA,$0000,$CE8F,$0000,$0000; 0CE7E
    dc.w    $0002,$0304,$0506,$0000,$0000,$000B,$0D08,$0E12; 0CE8E
    dc.w    $0000,$0000,$0013,$090A,$0912,$0000,$0000,$000B; 0CE9E
    dc.w    $150C,$0E12,$0000,$0000,$0013,$1314,$0912,$0000; 0CEAE
    dc.w    $0000,$000B,$150C,$0E12,$0000,$0000,$0013,$131A; 0CEBE
    dc.w    $0912,$0000,$0000,$000B,$150C,$1612,$0000,$0000; 0CECE
    dc.w    $0013,$131A,$1312,$0000,$0000,$0000,$0203,$0405; 0CEDE
    dc.w    $0600,$0000,$0000,$0B0C,$0C0C,$0D0E,$0F10,$1112; 0CEEE
    dc.w    $1314,$1414,$0909,$0909,$0912,$0B0C,$0C0C,$0D0E; 0CEFE
    dc.w    $0F10,$1112,$131A,$1414,$0909,$0909,$0912,$0B0C; 0CF0E
    dc.w    $0C0C,$0D0E,$0F10,$1112,$131A,$1A14,$0909,$0909; 0CF1E
    dc.w    $0912,$0B0C,$0C0C,$0D0E,$0F10,$1112,$131A,$1A1A; 0CF2E
    dc.w    $0909,$0909,$0912,$0B0C,$0C0C,$150E,$0F10,$1112; 0CF3E
    dc.w    $131A,$1A1A,$1309,$0909,$0912,$0B0C,$0C0C,$1516; 0CF4E
    dc.w    $0F10,$1112,$131A,$1A1A,$1313,$0909,$0912,$0B0C; 0CF5E
    dc.w    $0C0C,$1516,$1710,$1112,$131A,$1A1A,$1313,$1309; 0CF6E
    dc.w    $0912,$0B0C,$0C0C,$1516,$1718,$1112,$131A,$1A1A; 0CF7E
    dc.w    $1313,$1313,$0912,$0B0C,$0C0C,$1516,$1718,$1912; 0CF8E
    dc.w    $131A,$1A1A,$1313,$1313,$1312,$0000,$0002,$0304; 0CF9E
    dc.w    $0506,$0000,$0000,$000B,$0C0D,$080E,$0F12,$0000; 0CFAE
    dc.w    $0013,$1409,$0A09,$0912,$0000,$000B,$0C0D,$080E; 0CFBE
    dc.w    $0F12,$0000,$0013,$1A09,$0A09,$0912,$0000,$000B; 0CFCE
    dc.w    $0C15,$0C0E,$0F12,$0000,$0013,$1A13,$1409,$0912; 0CFDE
    dc.w    $0000,$000B,$0C15,$0C0E,$0F12,$0000,$0013,$1A13; 0CFEE
    dc.w    $1A09,$0912,$0000,$000B,$0C15,$0C16,$0F12,$0000; 0CFFE
    dc.w    $0013,$1A13,$1A13,$0912,$0000,$000B,$0C15,$0C16; 0D00E
    dc.w    $1712,$0000,$0013,$1A13,$1A13,$1312,$0000,$0000; 0D01E
loc_0D02E:
    dc.w    $FFFF,$FFFF,$0000,$B2D0,$0000,$B030,$0000,$B030; 0D02E
    dc.w    $0000,$B030                                 ; 0D03E
loc_0D042:
    dc.w    $0000,$CC12,$12A8,$1080,$1390,$8E00,$0000,$CC34; 0D042
    dc.w    $122C,$1080,$12F0,$4F02,$0000,$CC3E,$124A,$1080; 0D052
    dc.w    $12F8,$8F00                                 ; 0D062
script_0D066:
* script de 8 bytes por passo, 1 passos
    dc.w    1
    dc.b    $06,$00,$00,$06,$00,$01,$02,$0D                     ; dur 6 dx 6 dy 1 quadro 525
script_0D070:
* script de 8 bytes por passo, 3 passos
    dc.w    3
    dc.b    $20,$00,$00,$0A,$00,$00,$02,$10                     ; dur 32 dx 10 dy 0 quadro 528
    dc.b    $10,$00,$00,$06,$00,$01,$02,$0D                     ; dur 16 dx 6 dy 1 quadro 525
    dc.b    $08,$00,$00,$0A,$00,$00,$02,$0E                     ; dur 8 dx 10 dy 0 quadro 526
    dc.w    $0800,$000A,$0000,$020F                     ; 0D08A
script_0D092:
* script de 8 bytes por passo, 3 passos
    dc.w    3
    dc.b    $08,$00,$00,$08,$00,$00,$02,$10                     ; dur 8 dx 8 dy 0 quadro 528
    dc.b    $08,$00,$00,$09,$00,$00,$02,$11                     ; dur 8 dx 9 dy 0 quadro 529
    dc.b    $08,$00,$00,$06,$00,$00,$02,$12                     ; dur 8 dx 6 dy 0 quadro 530
script_0D0AC:
* script de 8 bytes por passo, 3 passos
    dc.w    3
    dc.b    $D2,$00,$00,$00,$00,$00,$02,$1A                     ; dur 210 dx 0 dy 0 quadro 538
    dc.b    $08,$00,$00,$08,$00,$00,$02,$18                     ; dur 8 dx 8 dy 0 quadro 536
    dc.b    $08,$00,$00,$08,$00,$00,$02,$19                     ; dur 8 dx 8 dy 0 quadro 537
script_0D0C6:
* script de 8 bytes por passo, 1 passos
    dc.w    1
    dc.b    $06,$00,$FF,$FF,$00,$18,$02,$13                     ; dur 6 dx -1 dy 24 quadro 531
script_0D0D0:
* script de 8 bytes por passo, 4 passos
    dc.w    4
    dc.b    $06,$00,$FF,$FA,$00,$0E,$02,$17                     ; dur 6 dx -6 dy 14 quadro 535
    dc.b    $08,$00,$00,$02,$00,$03,$02,$14                     ; dur 8 dx 2 dy 3 quadro 532
    dc.b    $08,$00,$00,$00,$00,$0A,$02,$15                     ; dur 8 dx 0 dy 10 quadro 533
    dc.b    $D8,$00,$FF,$FC,$00,$0D,$02,$16                     ; dur 216 dx -4 dy 13 quadro 534
script_0D0F2:
* script de 8 bytes por passo, 1 passos
    dc.w    1
    dc.b    $06,$00,$00,$00,$FF,$FC,$01,$BA                     ; dur 6 dx 0 dy -4 quadro 442
script_0D0FC:
* script de 8 bytes por passo, 1 passos
    dc.w    1
    dc.b    $06,$00,$00,$00,$FF,$FA,$04,$77                     ; dur 6 dx 0 dy -6 quadro 1143
script_0D106:
* script de 8 bytes por passo, 3 passos
    dc.w    3
    dc.b    $09,$00,$00,$00,$FF,$FA,$04,$77                     ; dur 9 dx 0 dy -6 quadro 1143
    dc.b    $09,$00,$00,$00,$FF,$FA,$04,$80                     ; dur 9 dx 0 dy -6 quadro 1152
    dc.b    $09,$00,$00,$00,$FF,$FA,$04,$89                     ; dur 9 dx 0 dy -6 quadro 1161
script_0D120:
* script de 8 bytes por passo, 7 passos
    dc.w    7
    dc.b    $08,$00,$00,$05,$00,$02,$04,$91                     ; dur 8 dx 5 dy 2 quadro 1169
    dc.b    $06,$00,$00,$00,$00,$02,$04,$7A                     ; dur 6 dx 0 dy 2 quadro 1146
    dc.b    $06,$00,$00,$00,$00,$02,$04,$8C                     ; dur 6 dx 0 dy 2 quadro 1164
    dc.b    $06,$00,$00,$03,$00,$01,$04,$8D                     ; dur 6 dx 3 dy 1 quadro 1165
    dc.b    $06,$00,$00,$02,$00,$02,$04,$8E                     ; dur 6 dx 2 dy 2 quadro 1166
    dc.b    $06,$00,$00,$02,$00,$02,$04,$8F                     ; dur 6 dx 2 dy 2 quadro 1167
    dc.b    $06,$00,$00,$05,$00,$02,$04,$90                     ; dur 6 dx 5 dy 2 quadro 1168
script_0D15A:
* script de 8 bytes por passo, 2 passos
    dc.w    2
    dc.b    $FF,$00,$00,$05,$00,$04,$01,$94                     ; dur 255 dx 5 dy 4 quadro 404
    dc.b    $3C,$00,$00,$05,$00,$02,$04,$91                     ; dur 60 dx 5 dy 2 quadro 1169
script_0D16C:
* script de 8 bytes por passo, 1 passos
    dc.w    1
    dc.b    $06,$00,$00,$00,$FF,$C6,$04,$35                     ; dur 6 dx 0 dy -58 quadro 1077
script_0D176:
* script de 8 bytes por passo, 1 passos
    dc.w    1
    dc.b    $06,$00,$00,$00,$FF,$CA,$04,$34                     ; dur 6 dx 0 dy -54 quadro 1076
script_0D180:
* script de 8 bytes por passo, 1 passos
    dc.w    1
    dc.b    $06,$00,$00,$01,$FF,$C0,$04,$36                     ; dur 6 dx 1 dy -64 quadro 1078
script_0D18A:
* script de 8 bytes por passo, 1 passos
    dc.w    1
    dc.b    $06,$00,$FF,$FF,$FF,$C0,$04,$36                     ; dur 6 dx -1 dy -64 quadro 1078
script_0D194:
* script de 8 bytes por passo, 1 passos
    dc.w    1
    dc.b    $06,$00,$00,$01,$FF,$B6,$04,$36                     ; dur 6 dx 1 dy -74 quadro 1078
script_0D19E:
* script de 8 bytes por passo, 1 passos
    dc.w    1
    dc.b    $06,$00,$FF,$FF,$FF,$B6,$04,$36                     ; dur 6 dx -1 dy -74 quadro 1078
script_0D1A8:
* script de 8 bytes por passo, 1 passos
    dc.w    1
    dc.b    $06,$00,$00,$00,$00,$04,$04,$68                     ; dur 6 dx 0 dy 4 quadro 1128
script_0D1B2:
* script de 8 bytes por passo, 4 passos
    dc.w    4
    dc.b    $0C,$00,$FF,$FA,$00,$00,$04,$69                     ; dur 12 dx -6 dy 0 quadro 1129
    dc.b    $0C,$00,$FF,$FA,$00,$00,$04,$6A                     ; dur 12 dx -6 dy 0 quadro 1130
    dc.b    $0C,$00,$FF,$FA,$00,$00,$04,$6B                     ; dur 12 dx -6 dy 0 quadro 1131
    dc.b    $0C,$00,$FF,$FA,$00,$00,$04,$6C                     ; dur 12 dx -6 dy 0 quadro 1132
script_0D1D4:
* script de 8 bytes por passo, 4 passos
    dc.w    4
    dc.b    $0C,$00,$00,$00,$00,$00,$04,$6D                     ; dur 12 dx 0 dy 0 quadro 1133
    dc.b    $0C,$00,$00,$00,$00,$00,$04,$6E                     ; dur 12 dx 0 dy 0 quadro 1134
    dc.b    $0C,$00,$00,$00,$00,$00,$04,$6F                     ; dur 12 dx 0 dy 0 quadro 1135
    dc.b    $0C,$00,$00,$00,$00,$00,$04,$70                     ; dur 12 dx 0 dy 0 quadro 1136
script_0D1F6:
* script de 8 bytes por passo, 4 passos
    dc.w    4
    dc.b    $06,$00,$00,$00,$00,$00,$04,$6D                     ; dur 6 dx 0 dy 0 quadro 1133
    dc.b    $06,$00,$00,$00,$00,$00,$04,$6E                     ; dur 6 dx 0 dy 0 quadro 1134
    dc.b    $06,$00,$00,$00,$00,$00,$04,$6F                     ; dur 6 dx 0 dy 0 quadro 1135
    dc.b    $06,$00,$00,$00,$00,$00,$04,$70                     ; dur 6 dx 0 dy 0 quadro 1136
loc_0D218:
    dc.w    $0018,$FFD8,$14C0,$10CF,$0018,$FFE8,$14C0,$108F; 0D218
    dc.w    $0010,$FFE0,$1500,$10AF,$000C,$FFC0,$1538,$112F; 0D228
    dc.w    $FFF0,$FFE0,$15A0,$106F,$FFF0,$FFD0,$15C0,$10CF; 0D238
    dc.w    $FFE8,$FFE8,$1600,$108F,$FFD0,$FFF0,$1640,$104F; 0D248
loc_0D258:
    dc.w    $1548,$1550,$1558,$1560,$1568,$1570,$1578,$1580; 0D258
loc_0D268:
    dc.w    $0492,$F800,$0100,$0000,$0495,$FA00,$FE00,$0001; 0D268
    dc.w    $0493,$FC00,$0200,$0001,$0494,$FE00,$FF00,$0002; 0D278
    dc.w    $0495,$0200,$0100,$0002,$0492,$0400,$FE00,$0001; 0D288
    dc.w    $0494,$0600,$0200,$0001,$0493,$0800,$FF00,$0000; 0D298
loc_0D2A8:
    dc.w    $0032                                       ; 0D2A8
script_0D2AA:
* script de 12 bytes por passo, 3 passos
    dc.w    3
    dc.b    $0A,$00,$00,$00,$FF,$C9,$00,$00,$37,$37,$02,$35     ; dur 10 dx 0 dy -55 quadro 565
    dc.b    $08,$00,$00,$00,$FF,$EA,$00,$00,$16,$16,$02,$33     ; dur 8 dx 0 dy -22 quadro 563
    dc.b    $08,$00,$00,$00,$FF,$D9,$00,$00,$27,$27,$02,$34     ; dur 8 dx 0 dy -39 quadro 564
    dc.w    $FFFF                                       ; 0D2D0
loc_0D2D2:
    dc.b    ' STAGE 1 STAGE 3 STAGE 5 STAGE 7 STAGE 9 STAGE 2 STAGE 4 STAGE 6 STAGE 8'; 0D2D2
loc_0D31A:
    dc.b    'BONUS STAGEINCREASE YOUR POWERS '          ; 0D31A
loc_0D33A:
    dc.w    $0002                                       ; 0D33A
    dc.b    $00                                         ; 0D33C
loc_0D33D:
    dc.b    $0D                                         ; 0D33D
    dc.b    $00                                         ; 0D33E
loc_0D33F:
    dc.b    $0D                                         ; 0D33F
    dc.b    $00                                         ; 0D340
loc_0D341:
    dc.b    $03                                         ; 0D341
    dc.b    $00                                         ; 0D342
loc_0D343:
    dc.b    $03                                         ; 0D343
    dc.b    $00                                         ; 0D344
loc_0D345:
    dc.b    $03                                         ; 0D345
    dc.w    $4E71,$4E71                                 ; 0D346

sub_0D34A:
    move.b  #$13,$b(a6)                                 ; 0D34A paleta
    clr.b   $1(a6)                                      ; 0D350
    lea.l   ax_battler(pc),a0                           ; 0D354 ax_battler
    move.l  a0,$2(a6)                                   ; 0D358 manipulador
    move.b  #$0,$71(a6)                                 ; 0D35C
    move.w  #$f808,$52(a6)                              ; 0D362
    move.b  #$7f,$73(a6)                                ; 0D368 golpes_que_da
    move.b  #$7f,$72(a6)                                ; 0D36E golpes_que_recebe
    bsr.w   ax_reacao_04                                ; 0D374
    jsr     aloca_paleta.l                              ; 0D378 Procura ou carrega a paleta +$0B numa das linhas do hardware.
    bsr.w   ax_battler                                  ; 0D37E Manipulador: golpe recebido, queda, controle e estado.
    move.l  a6,-(a7)                                    ; 0D382
    lea.l   $80(a6),a6                                  ; 0D384 objeto_acoplado
    jsr     libera_paleta.l                             ; 0D388 Libera a linha de paleta do objeto.
    movea.l (a7)+,a6                                    ; 0D38E
    moveq   #$16,d0                                     ; 0D390
    jmp     cria_arma.l                                 ; 0D392
