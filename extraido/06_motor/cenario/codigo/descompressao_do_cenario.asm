; ====================================================================================================
; Golden Axe (Sega System 16B) - Impressao de texto e descompressao do cenario e do mapa de alturas
; ROM do 68000: $01FAA a $020A3
; A6 = objeto em execucao; campos e variaveis identificados aparecem nos comentarios.
; ====================================================================================================

; --------------------------------------------------------------------------------
; Texto: offset.w, atributo.w, caracteres; 0 = nova linha, $FF = fim.
imprime_texto:
    lea.l   $110000.l, a1                           ; 01FAA  43f900110000
    adda.w  (a0)+, a1                               ; 01FB0  d2d8
    move.w  (a0)+, d0                               ; 01FB2  3018
    movea.l a1, a2                                  ; 01FB4  2449
loc_01FB6:
    move.b  (a0)+, d0                               ; 01FB6  1018
    beq.b   loc_01FC4                               ; 01FB8  670a
    cmpi.b  #$ff, d0                                ; 01FBA  0c00ffff
    beq.b   loc_01FCC                               ; 01FBE  670c
    move.w  d0, (a1)+                               ; 01FC0  32c0
    bra.b   loc_01FB6                               ; 01FC2  60f2
loc_01FC4:
    adda.w  #$80, a2                                ; 01FC4  d4fc0080
    movea.l a2, a1                                  ; 01FC8  224a
    bra.b   loc_01FB6                               ; 01FCA  60ea
loc_01FCC:
    rts                                             ; 01FCC  4e75

; --------------------------------------------------------------------------------
; Descomprime as duas camadas (0x3000 palavras cada) e o mapa de alturas.
carrega_cenario:
    lea.l   $40000.l, a1                            ; 01FCE  43f900040000
    moveq   #$0, d0                                 ; 01FD4  7000
    move.b  $ed4a.w, d0                             ; 01FD6  1038ed4a  fase
    add.w   d0, d0                                  ; 01FDA  d040
    add.w   d0, d0                                  ; 01FDC  d040
    adda.l  (a1, d0.w), a1                          ; 01FDE  d3f10000
    lea.l   $100000.l, a2                           ; 01FE2  45f900100000
    bsr.b   descomprime_bytes_altos                 ; 01FE8  611a  RLE: pares (contagem-1, valor) para o byte alto de cada tile.
    lea.l   $106000.l, a2                           ; 01FEA  45f900106000
    bsr.b   descomprime_bytes_altos                 ; 01FF0  6112  RLE: pares (contagem-1, valor) para o byte alto de cada tile.
    lea.l   $100001.l, a2                           ; 01FF2  45f900100001
    bsr.b   descomprime_bytes_baixos                ; 01FF8  6124  RLE de zeros: byte literal, ou 0 seguido de contagem-1.
    lea.l   $106001.l, a2                           ; 01FFA  45f900106001
    bsr.b   descomprime_bytes_baixos                ; 02000  611c  RLE de zeros: byte literal, ou 0 seguido de contagem-1.
    bra.b   descomprime_alturas                     ; 02002  6040

; --------------------------------------------------------------------------------
; RLE: pares (contagem-1, valor) para o byte alto de cada tile.
descomprime_bytes_altos:
    move.w  #$2fff, d7                              ; 02004  3e3c2fff
loc_02008:
    moveq   #$0, d3                                 ; 02008  7600
    move.b  (a1)+, d3                               ; 0200A  1619
    move.b  (a1)+, d4                               ; 0200C  1819
loc_0200E:
    move.b  d4, (a2)                                ; 0200E  1484
    addq.l  #$2, a2                                 ; 02010  548a
    subq.w  #$1, d7                                 ; 02012  5347
    bcs.b   loc_0201C                               ; 02014  6506
    dbra    d3, loc_0200E                           ; 02016  51cbfff6
    bra.b   loc_02008                               ; 0201A  60ec
loc_0201C:
    rts                                             ; 0201C  4e75

; --------------------------------------------------------------------------------
; RLE de zeros: byte literal, ou 0 seguido de contagem-1.
descomprime_bytes_baixos:
    move.w  #$2fff, d7                              ; 0201E  3e3c2fff
loc_02022:
    move.b  (a1)+, (a2)                             ; 02022  1499
    beq.b   loc_0202E                               ; 02024  6708
    addq.l  #$2, a2                                 ; 02026  548a
    subq.w  #$1, d7                                 ; 02028  5347
    bcs.b   loc_02042                               ; 0202A  6516
    bra.b   loc_02022                               ; 0202C  60f4
loc_0202E:
    moveq   #$0, d3                                 ; 0202E  7600
    moveq   #$0, d4                                 ; 02030  7800
    move.b  (a1)+, d3                               ; 02032  1619
loc_02034:
    move.b  d4, (a2)                                ; 02034  1484
    addq.l  #$2, a2                                 ; 02036  548a
    subq.w  #$1, d7                                 ; 02038  5347
    bcs.b   loc_02042                               ; 0203A  6506
    dbra    d3, loc_02034                           ; 0203C  51cbfff6
    bra.b   loc_02022                               ; 02040  60e0
loc_02042:
    rts                                             ; 02042  4e75

; --------------------------------------------------------------------------------
; Mapa de alturas do chao em $10C000.
descomprime_alturas:
    lea.l   $2a3c(pc), a0                           ; 02044  41fa09f6
    moveq   #$0, d0                                 ; 02048  7000
    move.b  $ed4a.w, d0                             ; 0204A  1038ed4a  fase
    add.w   d0, d0                                  ; 0204E  d040
    add.w   d0, d0                                  ; 02050  d040
    movea.l (a0, d0.w), a0                          ; 02052  20700000
    lea.l   $10c000.l, a1                           ; 02056  43f90010c000
    move.w  #$2fff, d0                              ; 0205C  303c2fff
loc_02060:
    moveq   #$0, d1                                 ; 02060  7200
    move.b  (a0)+, d1                               ; 02062  1218
    move.b  (a0)+, d2                               ; 02064  1418
loc_02066:
    move.b  d2, (a1)+                               ; 02066  12c2
    subq.w  #$1, d0                                 ; 02068  5340
    bcs.b   loc_02072                               ; 0206A  6506
    dbra    d1, loc_02066                           ; 0206C  51c9fff8
    bra.b   loc_02060                               ; 02070  60ee
loc_02072:
    rts                                             ; 02072  4e75

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_02074:
    lea.l   $2d7c(pc), a0                           ; 02074  41fa0d06
    lea.l   $110000.l, a1                           ; 02078  43f900110000
    move.w  (a0)+, d0                               ; 0207E  3018
    adda.w  d0, a1                                  ; 02080  d2c0
    move.w  (a0)+, d1                               ; 02082  3218
    moveq   #$0, d1                                 ; 02084  7200
    move.w  (a0)+, d2                               ; 02086  3418
    move.w  (a0)+, d3                               ; 02088  3618
loc_0208A:
    movea.l a1, a2                                  ; 0208A  2449
    adda.w  #$80, a1                                ; 0208C  d2fc0080
    move.w  d3, d4                                  ; 02090  3803
loc_02092:
    move.w  d1, (a2)+                               ; 02092  34c1
    dbra    d4, loc_02092                           ; 02094  51ccfffc
    dbra    d2, loc_0208A                           ; 02098  51cafff0
    rts                                             ; 0209C  4e75

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_0209E:
    lea.l   $2d7c(pc), a0                           ; 0209E  41fa0cdc
    bra.b   loc_020A8                               ; 020A2  6004
