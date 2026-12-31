; ====================================================================================================
; Golden Axe (Sega System 16B) - Apoio do cenario
; ROM do 68000: $020A4 a $020FB
; A6 = objeto em execucao; campos e variaveis identificados aparecem nos comentarios.
; ====================================================================================================

; --------------------------------------------------------------------------------
sub_020A4:
    lea.l   $2d2c(pc), a0                           ; 020A4  41fa0c86
loc_020A8:
    lea.l   $110000.l, a1                           ; 020A8  43f900110000
    move.w  (a0)+, d0                               ; 020AE  3018
    adda.w  d0, a1                                  ; 020B0  d2c0
    move.w  (a0)+, d1                               ; 020B2  3218
    move.w  (a0)+, d2                               ; 020B4  3418
    move.w  (a0)+, d3                               ; 020B6  3618
loc_020B8:
    movea.l a1, a2                                  ; 020B8  2449
    adda.w  #$80, a1                                ; 020BA  d2fc0080
    move.w  d3, d4                                  ; 020BE  3803
loc_020C0:
    move.b  (a0)+, d1                               ; 020C0  1218
    move.w  d1, (a2)+                               ; 020C2  34c1
    dbra    d4, loc_020C0                           ; 020C4  51ccfffa
    dbra    d2, loc_020B8                           ; 020C8  51caffee
    rts                                             ; 020CC  4e75

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_020CE:
    lea.l   $2ca8(pc), a0                           ; 020CE  41fa0bd8
    moveq   #$0, d0                                 ; 020D2  7000
    move.b  $ed4a.w, d0                             ; 020D4  1038ed4a  fase
    add.w   d0, d0                                  ; 020D8  d040
    add.w   d0, d0                                  ; 020DA  d040
    movea.l (a0, d0.w), a0                          ; 020DC  20700000
    bsr.b   sub_020E4                               ; 020E0  6102
    nop                                             ; 020E2  4e71

; --------------------------------------------------------------------------------
sub_020E4:
    lea.l   $110000.l, a1                           ; 020E4  43f900110000
    move.w  (a0)+, d0                               ; 020EA  3018
    adda.w  d0, a1                                  ; 020EC  d2c0
    move.w  (a0)+, d1                               ; 020EE  3218
    move.w  (a0)+, d2                               ; 020F0  3418
loc_020F2:
    move.b  (a0)+, d1                               ; 020F2  1218
    move.w  d1, (a1)+                               ; 020F4  32c1
    dbra    d2, loc_020F2                           ; 020F6  51cafffa
    rts                                             ; 020FA  4e75
