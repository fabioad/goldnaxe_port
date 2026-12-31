; ====================================================================================================
; Golden Axe (Sega System 16B) - Limpeza da memoria de video e carga das paletas de fase ($66E90)
; ROM do 68000: $03960 a $03CC7
; A6 = objeto em execucao; campos e variaveis identificados aparecem nos comentarios.
; ====================================================================================================
    dc.w    $4E71                                       ; 03960

; --------------------------------------------------------------------------------
sub_03962:
    movea.l #$110000, a0                            ; 03962  207c00110000
    move.w  #$3ff, d0                               ; 03968  303c03ff
    moveq   #$0, d1                                 ; 0396C  7200
loc_0396E:
    move.l  d1, (a0)+                               ; 0396E  20c1
    dbra    d0, loc_0396E                           ; 03970  51c8fffc
    rts                                             ; 03974  4e75

; --------------------------------------------------------------------------------
sub_03976:
    lea.l   $110230.l, a0                           ; 03976  41f900110230
    moveq   #$0, d0                                 ; 0397C  7000
    moveq   #$13, d1                                ; 0397E  7213

; --------------------------------------------------------------------------------
sub_03980:
    lea.l   $110030.l, a0                           ; 03980  41f900110030
    moveq   #$0, d0                                 ; 03986  7000
    moveq   #$1b, d1                                ; 03988  721b
loc_0398A:
    movea.l a0, a1                                  ; 0398A  2248
    moveq   #$13, d2                                ; 0398C  7413
loc_0398E:
    move.l  d0, (a1)+                               ; 0398E  22c0
    dbra    d2, loc_0398E                           ; 03990  51cafffc
    lea.l   $80(a0), a0                             ; 03994  41e80080
    dbra    d1, loc_0398A                           ; 03998  51c9fff0
    rts                                             ; 0399C  4e75

; --------------------------------------------------------------------------------
sub_0399E:
    movea.l #$100000, a0                            ; 0399E  207c00100000
    move.w  #$3fff, d0                              ; 039A4  303c3fff
    moveq   #$0, d1                                 ; 039A8  7200
loc_039AA:
    move.l  d1, (a0)+                               ; 039AA  20c1
    dbra    d0, loc_039AA                           ; 039AC  51c8fffc
    rts                                             ; 039B0  4e75

; --------------------------------------------------------------------------------
sub_039B2:
    moveq   #$0, d0                                 ; 039B2  7000
    jsr     espera_quadro                           ; 039B4  4eb900003c90  Espera a interrupcao de quadro.
    movea.l $ecc4.w, a0                             ; 039BA  2078ecc4
    movea.w #$f400, a1                              ; 039BE  327cf400
    move.w  #$4f, d0                                ; 039C2  303c004f
    moveq   #$0, d1                                 ; 039C6  7200
loc_039C8:
    move.l  d1, (a0)                                ; 039C8  2081
    move.l  d1, $4(a0)                              ; 039CA  21410004
    move.l  d1, (a1)                                ; 039CE  2281
    move.l  d1, $4(a1)                              ; 039D0  23410004
    lea.l   $10(a0), a0                             ; 039D4  41e80010
    lea.l   $10(a1), a1                             ; 039D8  43e90010
    dbra    d0, loc_039C8                           ; 039DC  51c8ffea
    move.w  #$ffff, (a0)                            ; 039E0  30bcffff

; --------------------------------------------------------------------------------
sub_039E4:
    lea.l   $ea00.w, a0                             ; 039E4  41f8ea00
    move.l  #$ffffffff, d0                          ; 039E8  203cffffffff
    move.w  #$3f, d1                                ; 039EE  323c003f
    bsr.b   sub_03A02                               ; 039F2  610e
    lea.l   $eb00.w, a0                             ; 039F4  41f8eb00
    move.l  #$ffffffff, d0                          ; 039F8  203cffffffff
    move.w  #$3f, d1                                ; 039FE  323c003f

; --------------------------------------------------------------------------------
sub_03A02:
    move.l  d0, (a0)+                               ; 03A02  20c0
    dbra    d1, sub_03A02                           ; 03A04  51c9fffc
    rts                                             ; 03A08  4e75

; --------------------------------------------------------------------------------
sub_03A0A:
    lea.l   $e604.w, a0                             ; 03A0A  41f8e604
    move.w  a0, $e600.w                             ; 03A0E  31c8e600
    move.l  #$ffffffff, (a0)                        ; 03A12  20bcffffffff
    move.w  #$ffff, $e602.w                         ; 03A18  31fcffffe602
    rts                                             ; 03A1E  4e75

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_03A20:
    lea.l   $8(a5), a0                              ; 03A20  41ed0008
    lea.l   $ec36.w, a1                             ; 03A24  43f8ec36
    bra.w   loc_03A92                               ; 03A28  60000068

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_03A2C:
    lea.l   $e000.w, a6                             ; 03A2C  4df8e000  jogador1
    btst.b  #$0, $ec26.w                            ; 03A30  08380000ec26
    beq.b   loc_03A3A                               ; 03A36  6702
    rts                                             ; 03A38  4e75
loc_03A3A:
    lea.l   $ec28.w, a5                             ; 03A3A  4bf8ec28
    lea.l   $e000.w, a6                             ; 03A3E  4df8e000  jogador1
    btst.b  #$0, (a5)                               ; 03A42  08150000
    beq.b   loc_03A4A                               ; 03A46  6702
    bsr.b   sub_03A64                               ; 03A48  611a
loc_03A4A:
    clr.l   $4(a6)                                  ; 03A4A  42ae0004
    lea.l   $ec29.w, a5                             ; 03A4E  4bf8ec29
    lea.l   $e080.w, a6                             ; 03A52  4df8e080  jogador2
    btst.b  #$0, (a5)                               ; 03A56  08150000
    beq.b   loc_03A5E                               ; 03A5A  6702
    bsr.b   sub_03A64                               ; 03A5C  6106
loc_03A5E:
    clr.l   $4(a6)                                  ; 03A5E  42ae0004
    rts                                             ; 03A62  4e75

; --------------------------------------------------------------------------------
sub_03A64:
    movea.l $8(a6), a2                              ; 03A64  246e0008  numero_do_slot
    lea.l   $4(a6), a0                              ; 03A68  41ee0004
    bsr.b   sub_03A8E                               ; 03A6C  6120
    move.l  (a0), d3                                ; 03A6E  2610
    bsr.w   sub_03AEA                               ; 03A70  61000078
    lea.l   $ec10.w, a1                             ; 03A74  43f8ec10
    cmpm.l  (a0)+, (a1)+                            ; 03A78  b388
    bhi.b   loc_03A8A                               ; 03A7A  620e
    move.l  -(a0), -(a1)                            ; 03A7C  2320
    movea.l a1, a0                                  ; 03A7E  2049
    lea.l   $1100d2.l, a2                           ; 03A80  45f9001100d2
    bsr.w   sub_03AEA                               ; 03A86  61000062
loc_03A8A:
    lea.l   $10(a6), a0                             ; 03A8A  41ee0010  x

; --------------------------------------------------------------------------------
sub_03A8E:
    lea.l   $8(a6), a1                              ; 03A8E  43ee0008  numero_do_slot
loc_03A92:
    move.w  #$0, ccr                                ; 03A92  44fc0000
    abcd.b  -(a1), -(a0)                            ; 03A96  c109
    abcd.b  -(a1), -(a0)                            ; 03A98  c109
    abcd.b  -(a1), -(a0)                            ; 03A9A  c109
    abcd.b  -(a1), -(a0)                            ; 03A9C  c109
    bcc.b   loc_03AA6                               ; 03A9E  6406
    move.l  #$99999999, (a0)                        ; 03AA0  20bc99999999
loc_03AA6:
    rts                                             ; 03AA6  4e75

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_03AA8:
    lea.l   $ec10.w, a0                             ; 03AA8  41f8ec10
    lea.l   $1100d2.l, a2                           ; 03AAC  45f9001100d2
    bra.b   sub_03AEA                               ; 03AB2  6036

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_03AB4:
    bsr.w   sub_03B72                               ; 03AB4  610000bc
    lea.l   $ec10.w, a0                             ; 03AB8  41f8ec10
    lea.l   $1100d2.l, a2                           ; 03ABC  45f9001100d2
    bsr.b   sub_03AEA                               ; 03AC2  6126
    lea.l   $0.w, a0                                ; 03AC4  41f80000
    btst.b  #$2, $ec26.w                            ; 03AC8  08380002ec26
    beq.b   sub_03AEA                               ; 03ACE  671a
    btst.b  #$1, $ec26.w                            ; 03AD0  08380001ec26
    bne.b   loc_03AE0                               ; 03AD6  6608
    bsr.b   sub_03AEA                               ; 03AD8  6110
    lea.l   $80.w, a0                               ; 03ADA  41f80080
    bra.b   sub_03AEA                               ; 03ADE  600a
loc_03AE0:
    lea.l   $80.w, a0                               ; 03AE0  41f80080
    bsr.b   sub_03AEA                               ; 03AE4  6104
    lea.l   $0.w, a0                                ; 03AE6  41f80000

; --------------------------------------------------------------------------------
sub_03AEA:
    moveq   #$7, d2                                 ; 03AEA  7407
    move.l  (a0), d0                                ; 03AEC  2010
loc_03AEE:
    rol.l   #$4, d0                                 ; 03AEE  e998
    move.b  d0, d1                                  ; 03AF0  1200
    andi.b  #$f, d1                                 ; 03AF2  0201000f
    bne.b   loc_03B0C                               ; 03AF6  6614
    addq.l  #$1, a2                                 ; 03AF8  528a
    move.b  #$20, (a2)+                             ; 03AFA  14fc0020
    dbra    d2, loc_03AEE                           ; 03AFE  51caffee
    bra.b   loc_03B1A                               ; 03B02  6016
loc_03B04:
    rol.l   #$4, d0                                 ; 03B04  e998
    move.b  d0, d1                                  ; 03B06  1200
    andi.b  #$f, d1                                 ; 03B08  0201000f
loc_03B0C:
    ori.b   #$30, d1                                ; 03B0C  00010030
    addq.l  #$1, a2                                 ; 03B10  528a
    move.b  d1, (a2)+                               ; 03B12  14c1
    dbra    d2, loc_03B04                           ; 03B14  51caffee
    rts                                             ; 03B18  4e75
loc_03B1A:
    move.b  #$30, d1                                ; 03B1A  123c0030
    subq.l  #$1, a2                                 ; 03B1E  538a
    move.b  d1, (a2)+                               ; 03B20  14c1
    rts                                             ; 03B22  4e75

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_03B24:
    btst.b  #$0, $ec26.w                            ; 03B24  08380000ec26
    bne.b   loc_03B2E                               ; 03B2A  6602
    rts                                             ; 03B2C  4e75
loc_03B2E:
    move.w  #$ad30, d0                              ; 03B2E  303cad30
    lea.l   $11024c.l, a1                           ; 03B32  43f90011024c
    move.w  #$5, d2                                 ; 03B38  343c0005
loc_03B3C:
    move.w  #$b, d1                                 ; 03B3C  323c000b
loc_03B40:
    move.w  d0, (a1)+                               ; 03B40  32c0
    addq.w  #$1, d0                                 ; 03B42  5240
    dbra    d1, loc_03B40                           ; 03B44  51c9fffa
    lea.l   $68(a1), a1                             ; 03B48  43e90068
    dbra    d2, loc_03B3C                           ; 03B4C  51caffee
    rts                                             ; 03B50  4e75

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_03B52:
    lea.l   $46ea(pc), a0                           ; 03B52  41fa0b96
    moveq   #$0, d0                                 ; 03B56  7000
    move.b  $ed4a.w, d0                             ; 03B58  1038ed4a  fase
    lsl.w   #$5, d0                                 ; 03B5C  eb48
    adda.w  d0, a0                                  ; 03B5E  d0c0
    lea.l   $140040.l, a1                           ; 03B60  43f900140040
    move.w  #$7, d0                                 ; 03B66  303c0007
loc_03B6A:
    move.l  (a0)+, (a1)+                            ; 03B6A  22d8
    dbra    d0, loc_03B6A                           ; 03B6C  51c8fffc
    rts                                             ; 03B70  4e75

; --------------------------------------------------------------------------------
sub_03B72:
    btst.b  #$0, $ec26.w                            ; 03B72  08380000ec26
    beq.b   loc_03B7C                               ; 03B78  6702
    rts                                             ; 03B7A  4e75
loc_03B7C:
    move.b  $ec28.w, d0                             ; 03B7C  1038ec28
    btst.b  #$0, d0                                 ; 03B80  08000000
    beq.b   loc_03B96                               ; 03B84  6710
    andi.b  #$14, d0                                ; 03B86  02000014
    bne.b   loc_03B96                               ; 03B8A  660a
    lea.l   $e000.w, a5                             ; 03B8C  4bf8e000  jogador1
    move.w  #$a400, d3                              ; 03B90  363ca400
    bsr.b   sub_03BAE                               ; 03B94  6118
loc_03B96:
    move.b  $ec29.w, d0                             ; 03B96  1038ec29
    btst.b  #$0, d0                                 ; 03B9A  08000000
    beq.b   loc_03BBA                               ; 03B9E  671a
    andi.b  #$14, d0                                ; 03BA0  02000014
    bne.b   loc_03BBA                               ; 03BA4  6614
    lea.l   $e080.w, a5                             ; 03BA6  4bf8e080  jogador2
    move.w  #$a600, d3                              ; 03BAA  363ca600

; --------------------------------------------------------------------------------
sub_03BAE:
    movea.l $8(a5), a0                              ; 03BAE  206d0008
    adda.w  #$80, a0                                ; 03BB2  d0fc0080
    bsr.b   sub_03BBC                               ; 03BB6  6104
    bra.b   loc_03BD2                               ; 03BB8  6018
loc_03BBA:
    rts                                             ; 03BBA  4e75

; --------------------------------------------------------------------------------
sub_03BBC:
    lea.l   (a0), a1                                ; 03BBC  43d0
    move.w  #$6, d0                                 ; 03BBE  303c0006
    move.w  #$a000, d1                              ; 03BC2  323ca000
loc_03BC6:
    move.w  d1, (a1)+                               ; 03BC6  32c1
    move.w  d1, $7e(a1)                             ; 03BC8  3341007e
    dbra    d0, loc_03BC6                           ; 03BCC  51c8fff8
    rts                                             ; 03BD0  4e75
loc_03BD2:
    moveq   #$0, d4                                 ; 03BD2  7800
    move.b  $18(a5), d4                             ; 03BD4  182d0018
    beq.b   loc_03BBA                               ; 03BD8  67e0
    subq.b  #$1, d4                                 ; 03BDA  5304
    andi.w  #$3, d2                                 ; 03BDC  02420003
    lea.l   $46be(pc), a1                           ; 03BE0  43fa0adc
    subq.w  #$2, d2                                 ; 03BE4  5542
    beq.b   loc_03BF6                               ; 03BE6  670e
    bcc.b   loc_03BEE                               ; 03BE8  6404
    moveq   #$0, d2                                 ; 03BEA  7400
    bra.b   loc_03BF6                               ; 03BEC  6008
loc_03BEE:
    addi.w  #$400, d3                               ; 03BEE  06430400
    add.b   $ed4a.w, d2                             ; 03BF2  d438ed4a  fase
loc_03BF6:
    lsl.w   #$2, d2                                 ; 03BF6  e54a
    adda.w  d2, a1                                  ; 03BF8  d2c2
    move.b  (a1)+, d3                               ; 03BFA  1619
    move.w  d3, (a0)+                               ; 03BFC  30c3
    move.b  (a1)+, d3                               ; 03BFE  1619
    move.w  d3, (a0)+                               ; 03C00  30c3
    move.b  (a1)+, d3                               ; 03C02  1619
    move.w  d3, $7c(a0)                             ; 03C04  3143007c
    move.b  (a1)+, d3                               ; 03C08  1619
    move.w  d3, $7e(a0)                             ; 03C0A  3143007e
    move.w  #$ac7c, (a0)+                           ; 03C0E  30fcac7c
    move.w  #$ac7d, (a0)+                           ; 03C12  30fcac7d
    move.w  #$ac7e, $7c(a0)                         ; 03C16  317cac7e007c
    move.w  #$ac7f, $7e(a0)                         ; 03C1C  317cac7f007e
    moveq   #$0, d5                                 ; 03C22  7a00
    move.w  #$ac00, d3                              ; 03C24  363cac00
    lea.l   $46d6(pc), a1                           ; 03C28  43fa0aac
    move.b  #$64, d0                                ; 03C2C  103c0064
    bsr.b   sub_03C3C                               ; 03C30  610a
    move.b  #$a, d0                                 ; 03C32  103c000a
    bsr.b   sub_03C3C                               ; 03C36  6104
    move.b  d4, d1                                  ; 03C38  1204
    bra.b   loc_03C4E                               ; 03C3A  6012

; --------------------------------------------------------------------------------
sub_03C3C:
    moveq   #$0, d1                                 ; 03C3C  7200
    sub.b   d0, d4                                  ; 03C3E  9800
    bcc.b   loc_03C48                               ; 03C40  6406
    tst.b   d5                                      ; 03C42  4a05
    bne.b   loc_03C4E                               ; 03C44  6608
    bra.b   loc_03C60                               ; 03C46  6018
loc_03C48:
    addq.b  #$1, d1                                 ; 03C48  5201
    sub.b   d0, d4                                  ; 03C4A  9800
    bcc.b   loc_03C48                               ; 03C4C  64fa
loc_03C4E:
    move.b  #$ff, d5                                ; 03C4E  1a3c00ff
    move.b  (a1, d1.w), d3                          ; 03C52  16311000
    move.w  d3, (a0)+                               ; 03C56  30c3
    move.b  $a(a1, d1.w), d3                        ; 03C58  1631100a
    move.w  d3, $7e(a0)                             ; 03C5C  3143007e
loc_03C60:
    add.b   d0, d4                                  ; 03C60  d800
    rts                                             ; 03C62  4e75

; --------------------------------------------------------------------------------
sub_03C64:
    movea.l #$140000, a0                            ; 03C64  207c00140000
    movea.l #$66e90, a1                             ; 03C6A  227c00066e90
    bsr.b   sub_03C84                               ; 03C70  6112
    movea.l #$66e90, a1                             ; 03C72  227c00066e90
    move.b  $ec95.w, d0                             ; 03C78  1038ec95  banco_de_tiles
    andi.w  #$3, d0                                 ; 03C7C  02400003
    ror.w   #$6, d0                                 ; 03C80  ec58
    adda.w  d0, a1                                  ; 03C82  d2c0

; --------------------------------------------------------------------------------
sub_03C84:
    move.w  #$ff, d0                                ; 03C84  303c00ff
loc_03C88:
    move.l  (a1)+, (a0)+                            ; 03C88  20d9
    dbra    d0, loc_03C88                           ; 03C8A  51c8fffc
    rts                                             ; 03C8E  4e75

; --------------------------------------------------------------------------------
; Espera a interrupcao de quadro.
espera_quadro:
    clr.l   $ecd8.w                                 ; 03C90  42b8ecd8
    clr.l   $ecdc.w                                 ; 03C94  42b8ecdc
    clr.b   $ec1c.w                                 ; 03C98  4238ec1c  quadro_pronto
loc_03C9C:
    tst.b   $ec1c.w                                 ; 03C9C  4a38ec1c  quadro_pronto
    beq.b   loc_03C9C                               ; 03CA0  67fa
loc_03CA2:
    cmpi.w  #$48c, $ecd8.w                          ; 03CA2  0c78048cecd8
    bne.b   loc_03CA2                               ; 03CA8  66f8
    cmpi.w  #$159d, $ecda.w                         ; 03CAA  0c78159decda
    bne.b   loc_03CA2                               ; 03CB0  66f0
    cmpi.w  #$26ae, $ecdc.w                         ; 03CB2  0c7826aeecdc
    bne.b   loc_03CA2                               ; 03CB8  66e8
    cmpi.w  #$37bf, $ecde.w                         ; 03CBA  0c7837bfecde
    bne.b   loc_03CA2                               ; 03CC0  66e0
    dbra    d0, espera_quadro                       ; 03CC2  51c8ffcc
    rts                                             ; 03CC6  4e75
