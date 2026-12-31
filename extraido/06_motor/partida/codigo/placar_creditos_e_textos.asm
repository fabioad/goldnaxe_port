; ====================================================================================================
; Golden Axe (Sega System 16B) - Placar, creditos, textos fixos e chave de protecao
; ROM do 68000: $06A58 a $07109
; A6 = objeto em execucao; campos e variaveis identificados aparecem nos comentarios.
; ====================================================================================================

; --------------------------------------------------------------------------------
sub_06A58:
    lea.l   $ff00.w, a6                             ; 06A58  4df8ff00
    addq.w  #$1, $1a(a6)                            ; 06A5C  526e001a
    bsr.w   sub_06B56                               ; 06A60  610000f4
    move.w  $10(a4), d0                             ; 06A64  302c0010
    mulu.w  #$3c, d0                                ; 06A68  c0fc003c
    add.l   d0, $1e(a6)                             ; 06A6C  d1ae001e
    cmp.l   $22(a6), d0                             ; 06A70  b0ae0022  estado
    bcs.b   loc_06A7A                               ; 06A74  6504
    move.l  d0, $22(a6)                             ; 06A76  2d400022  estado
loc_06A7A:
    lea.l   $6f0e(pc), a0                           ; 06A7A  41fa0492
    lea.l   $26(a6), a1                             ; 06A7E  43ee0026  temporizador
    moveq   #$8, d1                                 ; 06A82  7208
loc_06A84:
    cmp.l   (a0)+, d0                               ; 06A84  b098
    bcs.b   loc_06A8E                               ; 06A86  6506
    addq.w  #$2, a1                                 ; 06A88  5449
    dbra    d1, loc_06A84                           ; 06A8A  51c9fff8
loc_06A8E:
    addq.w  #$1, (a1)                               ; 06A8E  5251
    bsr.w   sub_06B30                               ; 06A90  6100009e
    move.w  d0, $e(a6)                              ; 06A94  3d40000e
    bra.b   loc_06ADE                               ; 06A98  6044

; --------------------------------------------------------------------------------
sub_06A9A:
    bne.b   loc_06ABA                               ; 06A9A  661e
    tst.w   d0                                      ; 06A9C  4a40
    bne.b   loc_06AB4                               ; 06A9E  6614
    lea.l   $10(a6), a0                             ; 06AA0  41ee0010  x
    moveq   #$0, d2                                 ; 06AA4  7400
    move.w  #$1b, d1                                ; 06AA6  323c001b
loc_06AAA:
    or.l    (a0)+, d2                               ; 06AAA  8498
    dbra    d1, loc_06AAA                           ; 06AAC  51c9fffc
    tst.l   d2                                      ; 06AB0  4a82
    beq.b   loc_06ABA                               ; 06AB2  6706
loc_06AB4:
    move.w  #$1, ccr                                ; 06AB4  44fc0001
    rts                                             ; 06AB8  4e75
loc_06ABA:
    move.w  #$0, ccr                                ; 06ABA  44fc0000
    rts                                             ; 06ABE  4e75

; --------------------------------------------------------------------------------
sub_06AC0:
    lea.l   $ff00.w, a5                             ; 06AC0  4bf8ff00
    lea.l   $ff80.w, a6                             ; 06AC4  4df8ff80
    bsr.b   sub_06B30                               ; 06AC8  6166
    bsr.b   sub_06A9A                               ; 06ACA  61ce
    bcs.b   loc_06AEC                               ; 06ACC  651e
    lea.l   $ff00.w, a6                             ; 06ACE  4df8ff00
    lea.l   $ff80.w, a5                             ; 06AD2  4bf8ff80
    bsr.b   sub_06B30                               ; 06AD6  6158
    bsr.b   sub_06A9A                               ; 06AD8  61c0
    bcs.b   loc_06AEC                               ; 06ADA  6510
    bra.b   sub_06AF8                               ; 06ADC  601a
loc_06ADE:
    lea.l   $ff00.w, a6                             ; 06ADE  4df8ff00
    lea.l   $ff80.w, a5                             ; 06AE2  4bf8ff80
    move.l  $ff80.w, $0(a6)                         ; 06AE6  2d78ff800000  flags
loc_06AEC:
    move.w  #$1f, d0                                ; 06AEC  303c001f
loc_06AF0:
    move.l  (a6)+, (a5)+                            ; 06AF0  2ade
    dbra    d0, loc_06AF0                           ; 06AF2  51c8fffc
    rts                                             ; 06AF6  4e75

; --------------------------------------------------------------------------------
sub_06AF8:
    clr.b   $ec00.w                                 ; 06AF8  4238ec00
    lea.l   $fc00.w, a0                             ; 06AFC  41f8fc00
    moveq   #$0, d0                                 ; 06B00  7000
    move.w  #$7f, d1                                ; 06B02  323c007f
loc_06B06:
    move.l  d0, (a0)+                               ; 06B06  20c0
    dbra    d1, loc_06B06                           ; 06B08  51c9fffc
    lea.l   $ff00.w, a6                             ; 06B0C  4df8ff00
    movea.l a6, a0                                  ; 06B10  204e
    moveq   #$0, d0                                 ; 06B12  7000
    move.w  #$1f, d1                                ; 06B14  323c001f
loc_06B18:
    move.l  d0, (a0)+                               ; 06B18  20c0
    dbra    d1, loc_06B18                           ; 06B1A  51c9fffc
    move.l  d0, $ff80.w                             ; 06B1E  21c0ff80
    move.w  #$ffff, $3a(a6)                         ; 06B22  3d7cffff003a
    bsr.b   sub_06B30                               ; 06B28  6106
    move.w  d0, $e(a6)                              ; 06B2A  3d40000e
    bra.b   loc_06ADE                               ; 06B2E  60ae

; --------------------------------------------------------------------------------
sub_06B30:
    lea.l   $10(a6), a0                             ; 06B30  41ee0010  x
    bsr.b   sub_06B3C                               ; 06B34  6106
    cmp.w   $e(a6), d0                              ; 06B36  b06e000e
    rts                                             ; 06B3A  4e75

; --------------------------------------------------------------------------------
sub_06B3C:
    moveq   #$0, d0                                 ; 06B3C  7000
    move.w  #$37, d1                                ; 06B3E  323c0037
loc_06B42:
    move.w  (a0)+, d3                               ; 06B42  3618
    eor.w   d3, d0                                  ; 06B44  b740
    lsr.w   #$1, d0                                 ; 06B46  e248
    bcc.w   loc_06B50                               ; 06B48  64000006
    eori.w  #$8810, d0                              ; 06B4C  0a408810
loc_06B50:
    dbra    d1, loc_06B42                           ; 06B50  51c9fff0
    rts                                             ; 06B54  4e75

; --------------------------------------------------------------------------------
sub_06B56:
    lea.l   $fc00.w, a0                             ; 06B56  41f8fc00
    lea.l   $ff3c.w, a1                             ; 06B5A  43f8ff3c
    moveq   #$8, d0                                 ; 06B5E  7008
loc_06B60:
    move.w  (a0)+, (a1)+                            ; 06B60  32d8
    dbra    d0, loc_06B60                           ; 06B62  51c8fffc
    rts                                             ; 06B66  4e75

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_06B68:
    bsr.w   sub_06EC8                               ; 06B68  6100035e
    bsr.w   sub_06ED6                               ; 06B6C  61000368
    move.w  #$ffff, $200004.l                       ; 06B70  33fcffff00200004
    move.w  #$888, $140000.l                        ; 06B78  33fc088800140000
    move.w  #$fff, $140002.l                        ; 06B80  33fc0fff00140002
    move.w  #$888, $140004.l                        ; 06B88  33fc088800140004
    move.w  #$0, $140006.l                          ; 06B90  33fc000000140006
    move.w  #$888, $140010.l                        ; 06B98  33fc088800140010
    move.w  #$ff0, $140012.l                        ; 06BA0  33fc0ff000140012
    move.w  #$888, $140014.l                        ; 06BA8  33fc088800140014
    move.w  #$0, $140016.l                          ; 06BB0  33fc000000140016
    move.w  #$888, $140020.l                        ; 06BB8  33fc088800140020
    move.w  #$ff, $140022.l                         ; 06BC0  33fc00ff00140022
    move.w  #$888, $140024.l                        ; 06BC8  33fc088800140024
    move.w  #$0, $140026.l                          ; 06BD0  33fc000000140026
    lea.l   $ff00.w, a6                             ; 06BD8  4df8ff00
    bsr.w   sub_06E88                               ; 06BDC  610002aa
    move.b  #$ff, $c(a6)                            ; 06BE0  1d7c00ff000c  direcao(b7)/costas(b4)
    move.l  $ff80.w, $0(a6)                         ; 06BE6  2d78ff800000  flags
loc_06BEC:
    bsr.w   sub_06E9C                               ; 06BEC  610002ae
    lea.l   $6f32(pc), a1                           ; 06BF0  43fa0340
    bsr.w   sub_06E54                               ; 06BF4  6100025e
    bsr.w   sub_06C5A                               ; 06BF8  61000060
loc_06BFC:
    bsr.w   sub_06C26                               ; 06BFC  61000028
    beq.b   loc_06BFC                               ; 06C00  67fa
    andi.b  #$4, d1                                 ; 06C02  02010004
    bne.b   loc_06C24                               ; 06C06  661c
    bsr.w   sub_06E9C                               ; 06C08  61000292
    lea.l   $7032(pc), a1                           ; 06C0C  43fa0424
    bsr.w   sub_06E54                               ; 06C10  61000242
    bsr.w   sub_06C46                               ; 06C14  61000030
loc_06C18:
    bsr.w   sub_06C26                               ; 06C18  6100000c
    beq.b   loc_06C18                               ; 06C1C  67fa
    andi.b  #$4, d1                                 ; 06C1E  02010004
    beq.b   loc_06BEC                               ; 06C22  67c8
loc_06C24:
    rts                                             ; 06C24  4e75

; --------------------------------------------------------------------------------
sub_06C26:
    stop    #$2300                                  ; 06C26  4e722300
    move.b  $c(a6), d1                              ; 06C2A  122e000c  direcao(b7)/costas(b4)
    move.b  d1, $d(a6)                              ; 06C2E  1d41000d
    move.b  $c41001.l, d0                           ; 06C32  103900c41001
    move.b  d0, $c(a6)                              ; 06C38  1d40000c  direcao(b7)/costas(b4)
    not.b   d1                                      ; 06C3C  4601
    and.b   d0, d1                                  ; 06C3E  c200
    andi.b  #$34, d1                                ; 06C40  02010034
    rts                                             ; 06C44  4e75

; --------------------------------------------------------------------------------
sub_06C46:
    lea.l   $11035e.l, a0                           ; 06C46  41f90011035e
    lea.l   $26(a6), a5                             ; 06C4C  4bee0026  temporizador
    move.w  #$9, d7                                 ; 06C50  3e3c0009
    bsr.w   sub_06CD4                               ; 06C54  6100007e
    rts                                             ; 06C58  4e75

; --------------------------------------------------------------------------------
sub_06C5A:
    move.w  $14(a6), d0                             ; 06C5A  302e0014  z
    add.w   $16(a6), d0                             ; 06C5E  d06e0016
    add.w   $1c(a6), d0                             ; 06C62  d06e001c
    move.w  d0, $18(a6)                             ; 06C66  3d400018  y
    move.l  $1e(a6), d0                             ; 06C6A  202e001e
    move.w  $1a(a6), d1                             ; 06C6E  322e001a
    bsr.w   sub_06E24                               ; 06C72  610001b0
    move.l  d0, $4(a6)                              ; 06C76  2d400004
    lea.l   $11025e.l, a0                           ; 06C7A  41f90011025e
    lea.l   $10(a6), a5                             ; 06C80  4bee0010  x
    moveq   #$5, d7                                 ; 06C84  7e05
    bsr.b   sub_06CC8                               ; 06C86  6140
    lea.l   $110852.l, a0                           ; 06C88  41f900110852
    move.l  $0(a6), d0                              ; 06C8E  202e0000  flags
    bsr.b   sub_06CA4                               ; 06C92  6110
    move.l  $1e(a6), d0                             ; 06C94  202e001e
    bsr.b   sub_06CA4                               ; 06C98  610a
    move.l  $22(a6), d0                             ; 06C9A  202e0022  estado
    bsr.b   sub_06CA4                               ; 06C9E  6104
    move.l  $4(a6), d0                              ; 06CA0  202e0004

; --------------------------------------------------------------------------------
sub_06CA4:
    movea.l a0, a1                                  ; 06CA4  2248
    bsr.w   sub_06CF0                               ; 06CA6  61000048
    movea.l a1, a0                                  ; 06CAA  2049
    bsr.w   sub_06E7C                               ; 06CAC  610001ce
    bra.w   sub_06E7C                               ; 06CB0  600001ca

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_06CB4:
    bsr.b   sub_06CDC                               ; 06CB4  6126
    bsr.w   sub_06E7C                               ; 06CB6  610001c4
    bsr.w   sub_06E7C                               ; 06CBA  610001c0
    bsr.w   sub_06E7C                               ; 06CBE  610001bc
    dbra    d7, sub_06CB4                           ; 06CC2  51cffff0
    rts                                             ; 06CC6  4e75

; --------------------------------------------------------------------------------
sub_06CC8:
    bsr.b   sub_06CDC                               ; 06CC8  6112
    bsr.w   sub_06E7C                               ; 06CCA  610001b0
    dbra    d7, sub_06CC8                           ; 06CCE  51cffff8
    rts                                             ; 06CD2  4e75

; --------------------------------------------------------------------------------
sub_06CD4:
    bsr.b   sub_06CDC                               ; 06CD4  6106
    dbra    d7, sub_06CD4                           ; 06CD6  51cffffc
    rts                                             ; 06CDA  4e75

; --------------------------------------------------------------------------------
sub_06CDC:
    move.w  (a5)+, d1                               ; 06CDC  321d
    bsr.w   sub_06DA0                               ; 06CDE  610000c0
    move.l  d1, d0                                  ; 06CE2  2001
    movea.l a0, a1                                  ; 06CE4  2248
    bsr.w   sub_06D68                               ; 06CE6  61000080
    movea.l a1, a0                                  ; 06CEA  2049
    bra.w   sub_06E7C                               ; 06CEC  6000018e

; --------------------------------------------------------------------------------
sub_06CF0:
    move.w  d0, d1                                  ; 06CF0  3200
    andi.l  #$f, d1                                 ; 06CF2  02810000000f
    lsr.l   #$4, d0                                 ; 06CF8  e888
    divu.w  #$34bc, d0                              ; 06CFA  80fc34bc
    move.w  d0, d4                                  ; 06CFE  3800
    clr.w   d0                                      ; 06D00  4240
    swap    d0                                      ; 06D02  4840
    lsl.l   #$4, d0                                 ; 06D04  e988
    add.l   d1, d0                                  ; 06D06  d081
    divu.w  #$e10, d0                               ; 06D08  80fc0e10
    move.w  d0, d5                                  ; 06D0C  3a00
    clr.w   d0                                      ; 06D0E  4240
    swap    d0                                      ; 06D10  4840
    divu.w  #$3c, d0                                ; 06D12  80fc003c
    move.w  d0, d6                                  ; 06D16  3c00
    swap    d0                                      ; 06D18  4840
    move.w  d0, d7                                  ; 06D1A  3e00
    move.w  d4, d1                                  ; 06D1C  3204
    bsr.w   sub_06DA0                               ; 06D1E  61000080
    move.l  d1, d4                                  ; 06D22  2801
    move.w  d5, d1                                  ; 06D24  3205
    bsr.w   sub_06DA0                               ; 06D26  61000078
    move.l  d1, d5                                  ; 06D2A  2a01
    move.w  d6, d1                                  ; 06D2C  3206
    bsr.w   sub_06DA0                               ; 06D2E  61000070
    move.l  d1, d6                                  ; 06D32  2c01
    move.w  d7, d1                                  ; 06D34  3207
    bsr.w   sub_06DA0                               ; 06D36  61000068
    move.l  d1, d7                                  ; 06D3A  2e01
    move.l  d4, d0                                  ; 06D3C  2004
    bsr.w   sub_06D68                               ; 06D3E  61000028
    bsr.w   sub_06E74                               ; 06D42  61000130
    move.w  d5, d0                                  ; 06D46  3005
    bsr.b   sub_06D4C                               ; 06D48  6102
    move.w  d6, d0                                  ; 06D4A  3006

; --------------------------------------------------------------------------------
sub_06D4C:
    ror.w   #$4, d0                                 ; 06D4C  e858
    bsr.b   sub_06D58                               ; 06D4E  6108
    rol.w   #$4, d0                                 ; 06D50  e958
    bsr.b   sub_06D58                               ; 06D52  6104
    bra.w   sub_06E74                               ; 06D54  6000011e

; --------------------------------------------------------------------------------
sub_06D58:
    move.w  d0, d1                                  ; 06D58  3200
    andi.w  #$f, d1                                 ; 06D5A  0241000f
    addi.w  #$9230, d1                              ; 06D5E  06419230
    move.w  d1, (a0)                                ; 06D62  3081
    bra.w   sub_06E74                               ; 06D64  6000010e

; --------------------------------------------------------------------------------
sub_06D68:
    moveq   #$7, d2                                 ; 06D68  7407
loc_06D6A:
    rol.l   #$4, d0                                 ; 06D6A  e998
    move.w  d0, d1                                  ; 06D6C  3200
    andi.w  #$f, d1                                 ; 06D6E  0241000f
    bne.b   loc_06D90                               ; 06D72  661c
    bsr.w   sub_06E74                               ; 06D74  610000fe
    dbra    d2, loc_06D6A                           ; 06D78  51cafff0
    bsr.w   sub_06E78                               ; 06D7C  610000fa
    move.w  #$9230, (a0)                            ; 06D80  30bc9230
    bra.w   sub_06E74                               ; 06D84  600000ee
loc_06D88:
    rol.l   #$4, d0                                 ; 06D88  e998
    move.w  d0, d1                                  ; 06D8A  3200
    andi.w  #$f, d1                                 ; 06D8C  0241000f
loc_06D90:
    addi.w  #$9230, d1                              ; 06D90  06419230
    move.w  d1, (a0)                                ; 06D94  3081
    bsr.w   sub_06E74                               ; 06D96  610000dc
    dbra    d2, loc_06D88                           ; 06D9A  51caffec
    rts                                             ; 06D9E  4e75

; --------------------------------------------------------------------------------
sub_06DA0:
    moveq   #$0, d0                                 ; 06DA0  7000
    move.w  d1, d0                                  ; 06DA2  3001
    moveq   #$0, d1                                 ; 06DA4  7200
    move.w  #$4, d2                                 ; 06DA6  343c0004
    move.l  #$2710, d3                              ; 06DAA  263c00002710
loc_06DB0:
    divu.w  d3, d0                                  ; 06DB0  80c3
    lsl.l   #$4, d1                                 ; 06DB2  e989
    add.w   d0, d1                                  ; 06DB4  d240
    clr.w   d0                                      ; 06DB6  4240
    swap    d0                                      ; 06DB8  4840
    divu.w  #$a, d3                                 ; 06DBA  86fc000a
    dbra    d2, loc_06DB0                           ; 06DBE  51cafff0
    rts                                             ; 06DC2  4e75

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_06DC4:
    moveq   #$1, d1                                 ; 06DC4  7201
    moveq   #$0, d6                                 ; 06DC6  7c00
    moveq   #$7, d7                                 ; 06DC8  7e07
loc_06DCA:
    move.w  d0, d2                                  ; 06DCA  3400
    ror.l   #$4, d0                                 ; 06DCC  e898
    andi.w  #$f, d2                                 ; 06DCE  0242000f
    bsr.w   sub_06E0C                               ; 06DD2  61000038
    add.l   d4, d6                                  ; 06DD6  dc84
    moveq   #$a, d2                                 ; 06DD8  740a
    bsr.w   sub_06E0C                               ; 06DDA  61000030
    move.l  d4, d1                                  ; 06DDE  2204
    dbra    d7, loc_06DCA                           ; 06DE0  51cfffe8
    rts                                             ; 06DE4  4e75

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_06DE6:
    move.l  #$989680, d1                            ; 06DE6  223c00989680
    moveq   #$0, d6                                 ; 06DEC  7c00
    moveq   #$7, d5                                 ; 06DEE  7a07
loc_06DF0:
    bsr.w   sub_06E3E                               ; 06DF0  6100004c
    rol.l   #$4, d6                                 ; 06DF4  e99e
    add.l   d0, d6                                  ; 06DF6  dc80
    move.l  d2, d4                                  ; 06DF8  2802
    move.l  d1, d0                                  ; 06DFA  2001
    moveq   #$a, d1                                 ; 06DFC  720a
    bsr.w   sub_06E3E                               ; 06DFE  6100003e
    move.l  d0, d1                                  ; 06E02  2200
    move.l  d4, d0                                  ; 06E04  2004
    dbra    d5, loc_06DF0                           ; 06E06  51cdffe8
    rts                                             ; 06E0A  4e75

; --------------------------------------------------------------------------------
sub_06E0C:
    move.w  d1, d4                                  ; 06E0C  3801
    mulu.w  d2, d4                                  ; 06E0E  c8c2
    move.l  d4, d5                                  ; 06E10  2a04
    move.l  d1, d4                                  ; 06E12  2801
    swap    d4                                      ; 06E14  4844
    mulu.w  d2, d4                                  ; 06E16  c8c2
    moveq   #$0, d3                                 ; 06E18  7600
    swap    d4                                      ; 06E1A  4844
    move.w  d4, d3                                  ; 06E1C  3604
    clr.w   d4                                      ; 06E1E  4244
    add.l   d5, d4                                  ; 06E20  d885
    rts                                             ; 06E22  4e75

; --------------------------------------------------------------------------------
sub_06E24:
    tst.w   d1                                      ; 06E24  4a41
    beq.b   loc_06E3C                               ; 06E26  6714
    move.w  d0, d2                                  ; 06E28  3400
    clr.w   d0                                      ; 06E2A  4240
    swap    d0                                      ; 06E2C  4840
    divu.w  d1, d0                                  ; 06E2E  80c1
    move.w  d0, d3                                  ; 06E30  3600
    move.w  d2, d0                                  ; 06E32  3002
    divu.w  d1, d0                                  ; 06E34  80c1
    swap    d0                                      ; 06E36  4840
    move.w  d3, d0                                  ; 06E38  3003
    swap    d0                                      ; 06E3A  4840
loc_06E3C:
    rts                                             ; 06E3C  4e75

; --------------------------------------------------------------------------------
sub_06E3E:
    moveq   #$0, d2                                 ; 06E3E  7400
    moveq   #$1f, d3                                ; 06E40  761f
loc_06E42:
    add.l   d0, d0                                  ; 06E42  d080
    addx.l  d2, d2                                  ; 06E44  d582
    cmp.l   d1, d2                                  ; 06E46  b481
    bcs.b   loc_06E4E                               ; 06E48  6504
    sub.l   d1, d2                                  ; 06E4A  9481
    addq.w  #$1, d0                                 ; 06E4C  5240
loc_06E4E:
    dbra    d3, loc_06E42                           ; 06E4E  51cbfff2
    rts                                             ; 06E52  4e75

; --------------------------------------------------------------------------------
sub_06E54:
    lea.l   $110141.l, a0                           ; 06E54  41f900110141
loc_06E5A:
    movea.l a0, a2                                  ; 06E5A  2448
loc_06E5C:
    move.b  (a1)+, d0                               ; 06E5C  1019
    beq.b   loc_06E6C                               ; 06E5E  670c
    cmpi.b  #$ff, d0                                ; 06E60  0c00ffff
    beq.b   loc_06E72                               ; 06E64  670c
    move.b  d0, (a0)                                ; 06E66  1080
    bsr.b   sub_06E74                               ; 06E68  610a
    bra.b   loc_06E5C                               ; 06E6A  60f0
loc_06E6C:
    movea.l a2, a0                                  ; 06E6C  204a
    bsr.b   sub_06E7C                               ; 06E6E  610c
    bra.b   loc_06E5A                               ; 06E70  60e8
loc_06E72:
    rts                                             ; 06E72  4e75

; --------------------------------------------------------------------------------
sub_06E74:
    addq.w  #$2, a0                                 ; 06E74  5448
    rts                                             ; 06E76  4e75

; --------------------------------------------------------------------------------
sub_06E78:
    subq.w  #$2, a0                                 ; 06E78  5548
    rts                                             ; 06E7A  4e75

; --------------------------------------------------------------------------------
sub_06E7C:
    adda.w  #$80, a0                                ; 06E7C  d0fc0080
    rts                                             ; 06E80  4e75

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_06E82:
    suba.w  #$80, a0                                ; 06E82  90fc0080
    rts                                             ; 06E86  4e75

; --------------------------------------------------------------------------------
sub_06E88:
    lea.l   $110cc0.l, a0                           ; 06E88  41f900110cc0
    move.w  #$9200, d0                              ; 06E8E  303c9200
    move.w  #$17, d1                                ; 06E92  323c0017
    move.w  #$1, d2                                 ; 06E96  343c0001
    bra.b   loc_06EAE                               ; 06E9A  6012

; --------------------------------------------------------------------------------
sub_06E9C:
    lea.l   $110140.l, a0                           ; 06E9C  41f900110140
    move.w  #$9000, d0                              ; 06EA2  303c9000
    move.w  #$17, d1                                ; 06EA6  323c0017
    move.w  #$16, d2                                ; 06EAA  343c0016
loc_06EAE:
    movea.l a0, a1                                  ; 06EAE  2248
    move.w  d1, d3                                  ; 06EB0  3601
loc_06EB2:
    move.w  d0, (a0)                                ; 06EB2  3080
    bsr.w   sub_06E74                               ; 06EB4  6100ffbe
    dbra    d3, loc_06EB2                           ; 06EB8  51cbfff8
    movea.l a1, a0                                  ; 06EBC  2049
    bsr.w   sub_06E7C                               ; 06EBE  6100ffbc
    dbra    d2, loc_06EAE                           ; 06EC2  51caffea
    rts                                             ; 06EC6  4e75

; --------------------------------------------------------------------------------
sub_06EC8:
    lea.l   $110000.l, a0                           ; 06EC8  41f900110000
    moveq   #$0, d0                                 ; 06ECE  7000
    move.w  #$3ff, d1                               ; 06ED0  323c03ff
    bra.b   loc_06EE2                               ; 06ED4  600c

; --------------------------------------------------------------------------------
sub_06ED6:
    lea.l   $100000.l, a0                           ; 06ED6  41f900100000
    moveq   #$0, d0                                 ; 06EDC  7000
    move.w  #$3fff, d1                              ; 06EDE  323c3fff
loc_06EE2:
    move.l  d0, (a0)+                               ; 06EE2  20c0
    dbra    d1, loc_06EE2                           ; 06EE4  51c9fffc
    rts                                             ; 06EE8  4e75
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 06EEA
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 06EFA
    dc.w    $4E71,$4E71,$0000,$0E10,$0000,$1C20,$0000,$2328; 06F0A
    dc.w    $0000,$2A30,$0000,$3138,$0000,$3840,$0000,$3F48; 06F1A
    dc.w    $0000,$4650,$0000,$5460,$2020,$2020,$2020,$2042; 06F2A
    dc.w    $4F4F,$4B4B,$4545,$5049,$4E47,$0000,$434F,$494E; 06F3A
    dc.w    $2043,$4855,$5445,$2031,$0000,$434F,$494E,$2043; 06F4A
    dc.w    $4855,$5445,$2032,$0000,$434F,$494E,$2043,$5245; 06F5A
    dc.w    $4449,$5453,$0000,$5345,$5256,$4943,$4520,$4352; 06F6A
    dc.w    $4544,$4954,$5300,$0054,$4F54,$414C,$2043,$5245; 06F7A
    dc.w    $4449,$5453,$0000,$4E55,$4D42,$4552,$204F,$4620; 06F8A
    dc.w    $4741,$4D45,$5300,$0054,$4F54,$414C,$2054,$494D; 06F9A
    dc.w    $4520,$2020,$2020,$2020,$4820,$204D,$2020,$5300; 06FAA
    dc.w    $0047,$414D,$4520,$5449,$4D45,$2020,$2020,$2020; 06FBA
    dc.w    $2020,$4820,$204D,$2020,$5300,$004C,$4F4E,$4745; 06FCA
    dc.w    $5354,$2054,$494D,$4520,$2020,$2020,$4820,$204D; 06FDA
    dc.w    $2020,$5300,$0041,$5645,$5241,$4745,$2054,$494D; 06FEA
    dc.w    $4520,$2020,$2020,$4820,$204D,$2020,$5300,$0000; 06FFA
    dc.w    $2020,$2050,$5553,$4820,$5354,$4152,$5420,$4255; 0700A
    dc.w    $5454,$4F4E,$0020,$2020,$2020,$2054,$4F20,$434F; 0701A
    dc.w    $4E54,$494E,$5545,$2EFF,$2020,$2020,$2020,$2042; 0702A
    dc.w    $4F4F,$4B4B,$4545,$5049,$4E47,$0000,$2020,$2020; 0703A
    dc.w    $2020,$2054,$494D,$4520,$5245,$504F,$5254,$0000; 0704A
    dc.w    $2030,$2730,$3022,$2054,$4F20,$2031,$2730,$3022; 0705A
    dc.w    $0020,$3127,$3030,$2220,$544F,$2020,$3227,$3030; 0706A
    dc.w    $2200,$2032,$2730,$3022,$2054,$4F20,$2032,$2733; 0707A
    dc.w    $3022,$0020,$3227,$3330,$2220,$544F,$2020,$3327; 0708A
    dc.w    $3030,$2200,$2033,$2730,$3022,$2054,$4F20,$2033; 0709A
    dc.w    $2733,$3022,$0020,$3327,$3330,$2220,$544F,$2020; 070AA
    dc.w    $3427,$3030,$2200,$2034,$2730,$3022,$2054,$4F20; 070BA
    dc.w    $2034,$2733,$3022,$0020,$3427,$3330,$2220,$544F; 070CA
    dc.w    $2020,$3527,$3030,$2200,$2035,$2730,$3022,$2054; 070DA
    dc.w    $4F20,$2036,$2730,$3022,$0020,$204F,$5645,$5220; 070EA
    dc.w    $2020,$2020,$3627,$3030,$2200,$00FF,$4E71,$4E71; 070FA
