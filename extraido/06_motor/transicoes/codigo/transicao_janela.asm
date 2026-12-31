; ====================================================================================================
; Golden Axe (Sega System 16B) - Transicao comum: janela retangular na camada de texto
; ROM do 68000: $019AC a $01ACF
; A6 = objeto em execucao; campos e variaveis identificados aparecem nos comentarios.
; ====================================================================================================

; --------------------------------------------------------------------------------
; Cobre a tela com o tile 1 na camada de texto.
transicao_preenche:
    lea.l   $110030.l, a0                           ; 019AC  41f900110030
    moveq   #$1b, d0                                ; 019B2  701b
    move.w  #$1, d1                                 ; 019B4  323c0001
loc_019B8:
    movea.l a0, a1                                  ; 019B8  2248
    lea.l   $80(a0), a0                             ; 019BA  41e80080
    moveq   #$27, d2                                ; 019BE  7427
loc_019C0:
    move.w  d1, (a1)+                               ; 019C0  32c1
    dbra    d2, loc_019C0                           ; 019C2  51cafffc
    dbra    d0, loc_019B8                           ; 019C6  51c8fff0
    rts                                             ; 019CA  4e75

; --------------------------------------------------------------------------------
; Fecha a janela retangular.
transicao_fecha:
    lea.l   $110030.l, a0                           ; 019CC  41f900110030
    moveq   #$27, d1                                ; 019D2  7227
    moveq   #$1b, d2                                ; 019D4  741b
    moveq   #$fe, d4                                ; 019D6  78fe
    move.w  #$82, d5                                ; 019D8  3a3c0082
    moveq   #$d, d6                                 ; 019DC  7c0d
    move.w  #$1, d7                                 ; 019DE  3e3c0001
    moveq   #$40, d0                                ; 019E2  7040
    moveq   #$fe, d3                                ; 019E4  76fe
    bsr.b   transicao_passo                         ; 019E6  6138  14 passos, um a cada 4 quadros.
    btst.b  #$0, $ec26.w                            ; 019E8  08380000ec26
    bne.b   loc_01A06                               ; 019EE  6616
    tst.b   $ecca.w                                 ; 019F0  4a38ecca
    bpl.b   loc_01A06                               ; 019F4  6a10
    moveq   #$0, d0                                 ; 019F6  7000
    jsr     toca_som                                ; 019F8  4eb900003616  Poe o comando D0 na fila $EC40.
    moveq   #$0, d0                                 ; 019FE  7000
    jmp     espera_quadro                           ; 01A00  4ef900003c90
loc_01A06:
    rts                                             ; 01A06  4e75

; --------------------------------------------------------------------------------
; Abre a janela retangular.
transicao_abre:
    lea.l   $1106ca.l, a0                           ; 01A08  41f9001106ca
    moveq   #$d, d1                                 ; 01A0E  720d
    moveq   #$1, d2                                 ; 01A10  7401
    moveq   #$2, d4                                 ; 01A12  7802
    move.w  #$ff7e, d5                              ; 01A14  3a3cff7e
    moveq   #$d, d6                                 ; 01A18  7c0d
    moveq   #$0, d7                                 ; 01A1A  7e00
    moveq   #$26, d0                                ; 01A1C  7026
    moveq   #$2, d3                                 ; 01A1E  7602

; --------------------------------------------------------------------------------
; 14 passos, um a cada 4 quadros.
transicao_passo:
    move.w  d3, -(a7)                               ; 01A20  3f03
    move.w  d1, d3                                  ; 01A22  3601
loc_01A24:
    move.w  d7, (a0)                                ; 01A24  3087
    addq.l  #$2, a0                                 ; 01A26  5488
    dbra    d3, loc_01A24                           ; 01A28  51cbfffa
    subq.l  #$2, a0                                 ; 01A2C  5588
    move.w  d2, d3                                  ; 01A2E  3602
loc_01A30:
    move.w  d7, (a0)                                ; 01A30  3087
    adda.w  #$80, a0                                ; 01A32  d0fc0080
    dbra    d3, loc_01A30                           ; 01A36  51cbfff8
    suba.w  #$80, a0                                ; 01A3A  90fc0080
    move.w  d1, d3                                  ; 01A3E  3601
loc_01A40:
    move.w  d7, (a0)                                ; 01A40  3087
    subq.l  #$2, a0                                 ; 01A42  5588
    dbra    d3, loc_01A40                           ; 01A44  51cbfffa
    addq.l  #$2, a0                                 ; 01A48  5488
    move.w  d2, d3                                  ; 01A4A  3602
loc_01A4C:
    move.w  d7, (a0)                                ; 01A4C  3087
    suba.w  #$80, a0                                ; 01A4E  90fc0080
    dbra    d3, loc_01A4C                           ; 01A52  51cbfff8
    adda.w  #$80, a0                                ; 01A56  d0fc0080
    add.w   d4, d1                                  ; 01A5A  d244
    add.w   d4, d2                                  ; 01A5C  d444
    adda.w  d5, a0                                  ; 01A5E  d0c5
    move.w  (a7)+, d3                               ; 01A60  361f
    movem.l d0-d7/a0, -(a7)                         ; 01A62  48e7ff80
    btst.b  #$0, $ec26.w                            ; 01A66  08380000ec26
    bne.b   loc_01A7A                               ; 01A6C  660c
    tst.b   $ecca.w                                 ; 01A6E  4a38ecca
    bpl.b   loc_01A7A                               ; 01A72  6a06
    jsr     toca_som                                ; 01A74  4eb900003616  Poe o comando D0 na fila $EC40.
loc_01A7A:
    moveq   #$3, d0                                 ; 01A7A  7003
    jsr     espera_quadro                           ; 01A7C  4eb900003c90  Espera a interrupcao de quadro.
    movem.l (a7)+, d0-d7/a0                         ; 01A82  4cdf01ff
    add.w   d3, d0                                  ; 01A86  d043
    dbra    d6, transicao_passo                     ; 01A88  51ceff96
    rts                                             ; 01A8C  4e75

; --------------------------------------------------------------------------------
sub_01A8E:
    cmpi.w  #$1400, $ed32.w                         ; 01A8E  0c781400ed32  camera_x
    bcs.b   loc_01ACE                               ; 01A94  6538
    move.w  $ffffec2a.l, d0                         ; 01A96  3039ffffec2a
    andi.w  #$3, d0                                 ; 01A9C  02400003
    bne.b   loc_01ACE                               ; 01AA0  662c
    cmpi.w  #$20, $ec9c.w                           ; 01AA2  0c780020ec9c
    bcs.b   loc_01ACE                               ; 01AA8  6524
    subq.w  #$1, $ec9c.w                            ; 01AAA  5378ec9c
    lea.l   $2a36(pc), a0                           ; 01AAE  41fa0f86
    moveq   #$0, d0                                 ; 01AB2  7000
    move.b  $ed4a.w, d0                             ; 01AB4  1038ed4a  fase
    move.b  (a0, d0.w), d0                          ; 01AB8  10300000
    cmpi.w  #$20, $ec9c.w                           ; 01ABC  0c780020ec9c
    bcs.b   loc_01AC8                               ; 01AC2  6504
    move.w  $ec9c.w, d0                             ; 01AC4  3038ec9c
loc_01AC8:
    jmp     toca_som                                ; 01AC8  4ef900003616
loc_01ACE:
    rts                                             ; 01ACE  4e75
