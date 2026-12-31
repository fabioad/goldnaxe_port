* Golden Axe (Sega System 16B): Impressao de texto e descompressao do cenario e do mapa de alturas
* $01FAA a $020A3

* Texto: offset.w, atributo.w, caracteres; 0 = nova linha, $FF = fim.
imprime_texto:
    lea.l   $110000.l,a1                                ; 01FAA
    adda.w  (a0)+,a1                                    ; 01FB0
    move.w  (a0)+,d0                                    ; 01FB2
    movea.l a1,a2                                       ; 01FB4
loc_01FB6:
    move.b  (a0)+,d0                                    ; 01FB6
    beq.b   loc_01FC4                                   ; 01FB8
    dc.w    $0C00,$FFFF                                 ; 01FBA cmpi.b #$ff, d0
    beq.b   loc_01FCC                                   ; 01FBE
    move.w  d0,(a1)+                                    ; 01FC0
    bra.b   loc_01FB6                                   ; 01FC2
loc_01FC4:
    adda.w  #$80,a2                                     ; 01FC4
    movea.l a2,a1                                       ; 01FC8
    bra.b   loc_01FB6                                   ; 01FCA
loc_01FCC:
    rts                                                 ; 01FCC

* Descomprime as duas camadas (0x3000 palavras cada) e o mapa de alturas.
carrega_cenario:
    lea.l   loc_40000.l,a1                              ; 01FCE
    moveq   #$0,d0                                      ; 01FD4
    move.b  $ed4a.w,d0                                  ; 01FD6 fase
    add.w   d0,d0                                       ; 01FDA
    add.w   d0,d0                                       ; 01FDC
    adda.l  (a1,d0.w),a1                                ; 01FDE
    lea.l   $100000.l,a2                                ; 01FE2
    bsr.b   descomprime_bytes_altos                     ; 01FE8 RLE: pares (contagem-1, valor) para o byte alto de cada tile.
    lea.l   $106000.l,a2                                ; 01FEA
    bsr.b   descomprime_bytes_altos                     ; 01FF0 RLE: pares (contagem-1, valor) para o byte alto de cada tile.
    lea.l   $100001.l,a2                                ; 01FF2
    bsr.b   descomprime_bytes_baixos                    ; 01FF8 RLE de zeros: byte literal, ou 0 seguido de contagem-1.
    lea.l   $106001.l,a2                                ; 01FFA
    bsr.b   descomprime_bytes_baixos                    ; 02000 RLE de zeros: byte literal, ou 0 seguido de contagem-1.
    bra.b   descomprime_alturas                         ; 02002

* RLE: pares (contagem-1, valor) para o byte alto de cada tile.
descomprime_bytes_altos:
    move.w  #$2fff,d7                                   ; 02004
loc_02008:
    moveq   #$0,d3                                      ; 02008
    move.b  (a1)+,d3                                    ; 0200A
    move.b  (a1)+,d4                                    ; 0200C
loc_0200E:
    move.b  d4,(a2)                                     ; 0200E
    addq.l  #$2,a2                                      ; 02010
    subq.w  #$1,d7                                      ; 02012
    bcs.b   loc_0201C                                   ; 02014
    dbra    d3,loc_0200E                                ; 02016
    bra.b   loc_02008                                   ; 0201A
loc_0201C:
    rts                                                 ; 0201C

* RLE de zeros: byte literal, ou 0 seguido de contagem-1.
descomprime_bytes_baixos:
    move.w  #$2fff,d7                                   ; 0201E
loc_02022:
    move.b  (a1)+,(a2)                                  ; 02022
    beq.b   loc_0202E                                   ; 02024
    addq.l  #$2,a2                                      ; 02026
    subq.w  #$1,d7                                      ; 02028
    bcs.b   loc_02042                                   ; 0202A
    bra.b   loc_02022                                   ; 0202C
loc_0202E:
    moveq   #$0,d3                                      ; 0202E
    moveq   #$0,d4                                      ; 02030
    move.b  (a1)+,d3                                    ; 02032
loc_02034:
    move.b  d4,(a2)                                     ; 02034
    addq.l  #$2,a2                                      ; 02036
    subq.w  #$1,d7                                      ; 02038
    bcs.b   loc_02042                                   ; 0203A
    dbra    d3,loc_02034                                ; 0203C
    bra.b   loc_02022                                   ; 02040
loc_02042:
    rts                                                 ; 02042

* Mapa de alturas do chao em $10C000.
descomprime_alturas:
    lea.l   loc_02A3C(pc),a0                            ; 02044
    moveq   #$0,d0                                      ; 02048
    move.b  $ed4a.w,d0                                  ; 0204A fase
    add.w   d0,d0                                       ; 0204E
    add.w   d0,d0                                       ; 02050
    movea.l (a0,d0.w),a0                                ; 02052
    lea.l   $10c000.l,a1                                ; 02056
    move.w  #$2fff,d0                                   ; 0205C
loc_02060:
    moveq   #$0,d1                                      ; 02060
    move.b  (a0)+,d1                                    ; 02062
    move.b  (a0)+,d2                                    ; 02064
loc_02066:
    move.b  d2,(a1)+                                    ; 02066
    subq.w  #$1,d0                                      ; 02068
    bcs.b   loc_02072                                   ; 0206A
    dbra    d1,loc_02066                                ; 0206C
    bra.b   loc_02060                                   ; 02070
loc_02072:
    rts                                                 ; 02072
    lea.l   loc_02D7C(pc),a0                            ; 02074
    lea.l   $110000.l,a1                                ; 02078
    move.w  (a0)+,d0                                    ; 0207E
    adda.w  d0,a1                                       ; 02080
    move.w  (a0)+,d1                                    ; 02082
    moveq   #$0,d1                                      ; 02084
    move.w  (a0)+,d2                                    ; 02086
    move.w  (a0)+,d3                                    ; 02088
loc_0208A:
    movea.l a1,a2                                       ; 0208A
    adda.w  #$80,a1                                     ; 0208C
    move.w  d3,d4                                       ; 02090
loc_02092:
    move.w  d1,(a2)+                                    ; 02092
    dbra    d4,loc_02092                                ; 02094
    dbra    d2,loc_0208A                                ; 02098
    rts                                                 ; 0209C
    lea.l   loc_02D7C(pc),a0                            ; 0209E
    bra.b   loc_020A8                                   ; 020A2
