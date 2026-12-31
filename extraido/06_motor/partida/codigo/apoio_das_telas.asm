; ====================================================================================================
; Golden Axe (Sega System 16B) - Apoio das telas: limpeza, registradores de pagina e textos
; ROM do 68000: $01B9C a $01FA9
; A6 = objeto em execucao; campos e variaveis identificados aparecem nos comentarios.
; ====================================================================================================

; --------------------------------------------------------------------------------
sub_01B9C:
    addq.w  #$1, $ec2a.w                            ; 01B9C  5278ec2a  contador_de_quadros
    addq.b  #$1, $ec2d.w                            ; 01BA0  5238ec2d
    cmpi.b  #$3c, $ec2d.w                           ; 01BA4  0c38003cec2d
    bcs.b   loc_01BDE                               ; 01BAA  6532
    addq.b  #$1, $ec2c.w                            ; 01BAC  5238ec2c
    clr.b   $ec2d.w                                 ; 01BB0  4238ec2d
    btst.b  #$6, $ec26.w                            ; 01BB4  08380006ec26
    bne.b   loc_01BDE                               ; 01BBA  6622
    tst.w   $eca6.w                                 ; 01BBC  4a78eca6
    beq.b   loc_01BDE                               ; 01BC0  671c
    moveq   #$1, d0                                 ; 01BC2  7001
    moveq   #$0, d1                                 ; 01BC4  7200
    move.b  $eca6.w, d2                             ; 01BC6  1438eca6
    move.b  $eca7.w, d3                             ; 01BCA  1638eca7
    move.w  #$0, ccr                                ; 01BCE  44fc0000
    sbcd.b  d0, d3                                  ; 01BD2  8700
    sbcd.b  d1, d2                                  ; 01BD4  8501
    move.b  d2, $eca6.w                             ; 01BD6  11c2eca6
    move.b  d3, $eca7.w                             ; 01BDA  11c3eca7
loc_01BDE:
    tst.b   $eca5.w                                 ; 01BDE  4a38eca5
    beq.b   loc_01C18                               ; 01BE2  6734
    cmpi.w  #$60, $eca6.w                           ; 01BE4  0c780060eca6
    bcs.b   loc_01BF2                               ; 01BEA  6506
    clr.b   $eca5.w                                 ; 01BEC  4238eca5
    bra.b   loc_01C18                               ; 01BF0  6026
loc_01BF2:
    move.w  $ec2a.w, d0                             ; 01BF2  3038ec2a  contador_de_quadros
    andi.w  #$3, d0                                 ; 01BF6  02400003
    bne.b   loc_01C18                               ; 01BFA  661c
    moveq   #$1, d0                                 ; 01BFC  7001
    moveq   #$0, d1                                 ; 01BFE  7200
    move.b  $eca6.w, d2                             ; 01C00  1438eca6
    move.b  $eca7.w, d3                             ; 01C04  1638eca7
    move.w  #$0, ccr                                ; 01C08  44fc0000
    abcd.b  d0, d3                                  ; 01C0C  c700
    abcd.b  d1, d2                                  ; 01C0E  c501
    move.b  d2, $eca6.w                             ; 01C10  11c2eca6
    move.b  d3, $eca7.w                             ; 01C14  11c3eca7
loc_01C18:
    rts                                             ; 01C18  4e75

; --------------------------------------------------------------------------------
sub_01C1A:
    lea.l   $e000.w, a0                             ; 01C1A  41f8e000  jogador1
    moveq   #$0, d0                                 ; 01C1E  7000
    move.w  #$3f, d1                                ; 01C20  323c003f
    move.b  $e018.w, d2                             ; 01C24  1438e018  frascos_p1
    move.b  $e098.w, d3                             ; 01C28  1638e098  frascos_p2
loc_01C2C:
    move.l  d0, (a0)+                               ; 01C2C  20c0
    dbra    d1, loc_01C2C                           ; 01C2E  51c9fffc
    move.b  d2, $e018.w                             ; 01C32  11c2e018  frascos_p1
    move.b  d3, $e098.w                             ; 01C36  11c3e098  frascos_p2
    move.l  #$1100b4, $e008.w                       ; 01C3A  21fc001100b4e008
    move.l  #$1100ec, $e088.w                       ; 01C42  21fc001100ece088
    rts                                             ; 01C4A  4e75

; --------------------------------------------------------------------------------
sub_01C4C:
    moveq   #$0, d0                                 ; 01C4C  7000
    moveq   #$0, d1                                 ; 01C4E  7200
    moveq   #$2, d2                                 ; 01C50  7402
    lea.l   $c000.w, a0                             ; 01C52  41f8c000  objetos
    moveq   #$3f, d3                                ; 01C56  763f
loc_01C58:
    moveq   #$1f, d4                                ; 01C58  781f
    bsr.b   sub_01C88                               ; 01C5A  612c
    move.b  d1, -$78(a0)                            ; 01C5C  1141ff88
    move.b  #$3, -$73(a0)                           ; 01C60  117c0003ff8d
    move.b  d2, -$77(a0)                            ; 01C66  1142ff89
    addq.w  #$1, d1                                 ; 01C6A  5241
    dbra    d3, loc_01C58                           ; 01C6C  51cbffea
    lea.l   $e100.w, a0                             ; 01C70  41f8e100  objetos_pequenos
    moveq   #$0, d1                                 ; 01C74  7200
    moveq   #$f, d3                                 ; 01C76  760f
loc_01C78:
    moveq   #$f, d4                                 ; 01C78  780f
    bsr.b   sub_01C88                               ; 01C7A  610c
    move.b  d1, -$78(a0)                            ; 01C7C  1141ff88
    addq.w  #$1, d1                                 ; 01C80  5241
    dbra    d3, loc_01C78                           ; 01C82  51cbfff4
    rts                                             ; 01C86  4e75

; --------------------------------------------------------------------------------
sub_01C88:
    move.l  d0, (a0)+                               ; 01C88  20c0
    dbra    d4, sub_01C88                           ; 01C8A  51ccfffc
    rts                                             ; 01C8E  4e75

; --------------------------------------------------------------------------------
sub_01C90:
    moveq   #$0, d0                                 ; 01C90  7000
    move.b  d0, $e01e.w                             ; 01C92  11c0e01e
    move.b  d0, $e020.w                             ; 01C96  11c0e020
    move.b  d0, $e01f.w                             ; 01C9A  11c0e01f
    move.b  d0, $e02a.w                             ; 01C9E  11c0e02a
    move.b  d0, $e02b.w                             ; 01CA2  11c0e02b
    move.b  d0, $e02c.w                             ; 01CA6  11c0e02c
    move.b  d0, $e02d.w                             ; 01CAA  11c0e02d
    move.b  d0, $e09e.w                             ; 01CAE  11c0e09e
    move.b  d0, $e0a0.w                             ; 01CB2  11c0e0a0
    move.b  d0, $e09f.w                             ; 01CB6  11c0e09f
    move.b  d0, $e0aa.w                             ; 01CBA  11c0e0aa
    move.b  d0, $e0ab.w                             ; 01CBE  11c0e0ab
    move.b  d0, $e0ac.w                             ; 01CC2  11c0e0ac
    move.b  d0, $e0ad.w                             ; 01CC6  11c0e0ad
    rts                                             ; 01CCA  4e75

; --------------------------------------------------------------------------------
sub_01CCC:
    move.b  $e01e.w, $e020.w                        ; 01CCC  11f8e01ee020
    move.b  $e09e.w, $e0a0.w                        ; 01CD2  11f8e09ee0a0
    move.b  $e01f.w, $e01e.w                        ; 01CD8  11f8e01fe01e
    move.b  $e09f.w, $e09e.w                        ; 01CDE  11f8e09fe09e
    move.b  $ecd0.w, d0                             ; 01CE4  1038ecd0
    move.b  $ecd1.w, d1                             ; 01CE8  1238ecd1
    btst.b  #$0, $ec26.w                            ; 01CEC  08380000ec26
    beq.w   loc_01D3E                               ; 01CF2  6700004a
    cmpi.b  #$2, $eccd.w                            ; 01CF6  0c380002eccd  numero_da_demo
    bcs.b   loc_01D16                               ; 01CFC  6518
    move.b  #$40, d0                                ; 01CFE  103c0040
    moveq   #$0, d1                                 ; 01D02  7200
    cmpi.w  #$3c, $ec2a.w                           ; 01D04  0c78003cec2a  contador_de_quadros
    bcs.w   loc_01D42                               ; 01D0A  65000036
    move.b  #$1, d0                                 ; 01D0E  103c0001
    bra.w   loc_01D42                               ; 01D12  6000002e
loc_01D16:
    lea.l   $54000.l, a0                            ; 01D16  41f900054000
    tst.b   $eccd.w                                 ; 01D1C  4a38eccd  numero_da_demo
    beq.b   loc_01D26                               ; 01D20  6704
    adda.w  #$1000, a0                              ; 01D22  d0fc1000
loc_01D26:
    move.w  $ec2a.w, d2                             ; 01D26  3438ec2a  contador_de_quadros
    add.w   d2, d2                                  ; 01D2A  d442
    adda.w  d2, a0                                  ; 01D2C  d0c2
    tst.b   $eca4.w                                 ; 01D2E  4a38eca4
    beq.b   loc_01D3A                               ; 01D32  6706
    move.b  d0, (a0)+                               ; 01D34  10c0
    move.b  d1, (a0)+                               ; 01D36  10c1
    bra.b   loc_01D3E                               ; 01D38  6004
loc_01D3A:
    move.b  (a0)+, d0                               ; 01D3A  1018
    move.b  (a0)+, d1                               ; 01D3C  1218
loc_01D3E:
    not.b   d0                                      ; 01D3E  4600
    not.b   d1                                      ; 01D40  4601
loc_01D42:
    btst.b  #$6, $ec26.w                            ; 01D42  08380006ec26
    beq.b   loc_01D8E                               ; 01D48  6744
    moveq   #$0, d0                                 ; 01D4A  7000
    moveq   #$0, d1                                 ; 01D4C  7200
    cmpi.w  #$5a, $ec2a.w                           ; 01D4E  0c78005aec2a  contador_de_quadros
    bcs.b   loc_01D8E                               ; 01D54  6538
    cmpi.w  #$b4, $ec2a.w                           ; 01D56  0c7800b4ec2a  contador_de_quadros
    beq.b   loc_01D7E                               ; 01D5C  6720
    bcc.b   loc_01D8E                               ; 01D5E  642e
    move.w  #$40, d0                                ; 01D60  303c0040
    move.w  #$40, d1                                ; 01D64  323c0040
    cmpi.w  #$96, $ec2a.w                           ; 01D68  0c780096ec2a  contador_de_quadros
    bne.b   loc_01D8E                               ; 01D6E  661e
    move.b  #$1, $e02d.w                            ; 01D70  11fc0001e02d
    move.b  #$1, $e0ad.w                            ; 01D76  11fc0001e0ad
    bra.b   loc_01D8E                               ; 01D7C  6010
loc_01D7E:
    clr.b   $e02d.w                                 ; 01D7E  4238e02d
    clr.b   $e0ad.w                                 ; 01D82  4238e0ad
    move.w  #$60, d0                                ; 01D86  303c0060
    move.w  #$60, d1                                ; 01D8A  323c0060
loc_01D8E:
    tst.b   $eccc.w                                 ; 01D8E  4a38eccc
    beq.b   loc_01D98                               ; 01D92  6704
    moveq   #$0, d0                                 ; 01D94  7000
    moveq   #$0, d1                                 ; 01D96  7200
loc_01D98:
    tst.b   $eccb.w                                 ; 01D98  4a38eccb
    beq.b   loc_01DC6                               ; 01D9C  6728
    moveq   #$0, d0                                 ; 01D9E  7000
    moveq   #$0, d1                                 ; 01DA0  7200
    tst.b   $eccb.w                                 ; 01DA2  4a38eccb
    bpl.b   loc_01DC6                               ; 01DA6  6a1e
    move.w  #$a0, d0                                ; 01DA8  303c00a0
    move.w  #$60, d1                                ; 01DAC  323c0060
    cmpi.b  #$10, $ecca.w                           ; 01DB0  0c380010ecca
    bne.b   loc_01DC6                               ; 01DB6  660e
    move.b  #$10, $eccb.w                           ; 01DB8  11fc0010eccb
    move.w  #$50, d0                                ; 01DBE  303c0050
    move.w  #$90, d1                                ; 01DC2  323c0090
loc_01DC6:
    move.b  d0, $e01f.w                             ; 01DC6  11c0e01f
    move.b  d1, $e09f.w                             ; 01DCA  11c1e09f
    andi.b  #$6, d0                                 ; 01DCE  02000006
    cmpi.b  #$6, d0                                 ; 01DD2  0c000006
    bne.b   loc_01DDC                               ; 01DD6  6604
    or.b    d0, $e01e.w                             ; 01DD8  8138e01e
loc_01DDC:
    andi.b  #$6, d1                                 ; 01DDC  02010006
    cmpi.b  #$6, d1                                 ; 01DE0  0c010006
    bne.b   loc_01DEA                               ; 01DE4  6604
    or.b    d1, $e09e.w                             ; 01DE6  8338e09e
loc_01DEA:
    move.l  a0, -(a7)                               ; 01DEA  2f08
    lea.l   $e000.w, a0                             ; 01DEC  41f8e000  jogador1
    bsr.b   sub_01DFC                               ; 01DF0  610a
    lea.l   $e080.w, a0                             ; 01DF2  41f8e080  jogador2
    bsr.b   sub_01DFC                               ; 01DF6  6104
    movea.l (a7)+, a0                               ; 01DF8  205f
    rts                                             ; 01DFA  4e75

; --------------------------------------------------------------------------------
sub_01DFC:
    btst.b  #$6, $ec26.w                            ; 01DFC  08380006ec26
    bne.b   loc_01E5A                               ; 01E02  6656
    move.b  $1e(a0), d0                             ; 01E04  1028001e
    andi.b  #$f0, d0                                ; 01E08  020000f0
    clr.b   $2d(a0)                                 ; 01E0C  4228002d
    addq.b  #$1, $2c(a0)                            ; 01E10  5228002c
    cmpi.b  #$1, $2a(a0)                            ; 01E14  0c280001002a
    beq.b   loc_01E3A                               ; 01E1A  671e
    bcc.b   loc_01E5C                               ; 01E1C  643e
    move.b  $20(a0), d2                             ; 01E1E  14280020
    andi.b  #$f0, d2                                ; 01E22  020200f0
    bne.b   loc_01E5A                               ; 01E26  6632
    cmpi.b  #$80, d0                                ; 01E28  0c000080
    beq.b   loc_01E34                               ; 01E2C  6706
    cmpi.b  #$40, d0                                ; 01E2E  0c000040
    bne.b   loc_01E5A                               ; 01E32  6626
loc_01E34:
    move.b  d0, $2b(a0)                             ; 01E34  1140002b
    bra.b   loc_01E52                               ; 01E38  6018
loc_01E3A:
    tst.b   d0                                      ; 01E3A  4a00
    beq.b   loc_01E52                               ; 01E3C  6714
    cmp.b   $2b(a0), d0                             ; 01E3E  b028002b
    bne.b   loc_01E4C                               ; 01E42  6608
    cmpi.b  #$f, $2c(a0)                            ; 01E44  0c28000f002c
    bcs.b   loc_01E5A                               ; 01E4A  650e
loc_01E4C:
    clr.b   $2a(a0)                                 ; 01E4C  4228002a
    rts                                             ; 01E50  4e75
loc_01E52:
    addq.b  #$1, $2a(a0)                            ; 01E52  5228002a
    clr.b   $2c(a0)                                 ; 01E56  4228002c
loc_01E5A:
    rts                                             ; 01E5A  4e75
loc_01E5C:
    cmp.b   $2b(a0), d0                             ; 01E5C  b028002b
    bne.b   loc_01E6E                               ; 01E60  660c
    clr.b   $2a(a0)                                 ; 01E62  4228002a
    move.b  #$1, $2d(a0)                            ; 01E66  117c0001002d
    rts                                             ; 01E6C  4e75
loc_01E6E:
    tst.b   d0                                      ; 01E6E  4a00
    bne.b   loc_01E4C                               ; 01E70  66da
    cmpi.b  #$f, $2c(a0)                            ; 01E72  0c28000f002c
    bcc.b   loc_01E4C                               ; 01E78  64d2
    rts                                             ; 01E7A  4e75

; --------------------------------------------------------------------------------
sub_01E7C:
    lea.l   $110000.l, a1                           ; 01E7C  43f900110000
    adda.w  $ec22.w, a1                             ; 01E82  d2f8ec22
    btst.b  #$0, $ec20.w                            ; 01E86  08380000ec20
    beq.b   loc_01F02                               ; 01E8C  6774
    tst.b   $ec1a.w                                 ; 01E8E  4a38ec1a
    beq.b   loc_01EC6                               ; 01E92  6732
    move.b  $ec1b.w, d0                             ; 01E94  1038ec1b
    not.b   d0                                      ; 01E98  4600
    andi.b  #$1, d0                                 ; 01E9A  02000001
    beq.b   loc_01EBC                               ; 01E9E  671c
    btst.b  #$1, $ec20.w                            ; 01EA0  08380001ec20
    beq.b   loc_01EF4                               ; 01EA6  674c
    cmpi.b  #$1, $ec00.w                            ; 01EA8  0c380001ec00
    blt.b   loc_01ED8                               ; 01EAE  6d28
    beq.b   loc_01EE6                               ; 01EB0  6734
    cmpi.b  #$4, $ec00.w                            ; 01EB2  0c380004ec00
    blt.b   loc_01ECE                               ; 01EB8  6d14
    bra.b   loc_01EC6                               ; 01EBA  600a
loc_01EBC:
    move.b  $ec00.w, d0                             ; 01EBC  1038ec00
    beq.b   loc_01ED8                               ; 01EC0  6716
    subq.b  #$1, d0                                 ; 01EC2  5300
    beq.b   loc_01ECE                               ; 01EC4  6708
loc_01EC6:
    lea.l   $2bdc(pc), a0                           ; 01EC6  41fa0d14
    bra.w   loc_01ED2                               ; 01ECA  60000006
loc_01ECE:
    lea.l   $2bc9(pc), a0                           ; 01ECE  41fa0cf9
loc_01ED2:
    moveq   #$12, d0                                ; 01ED2  7012
    bra.w   sub_03EB0                               ; 01ED4  60001fda
loc_01ED8:
    lea.l   $8(a1), a1                              ; 01ED8  43e90008
    lea.l   $2b9c(pc), a0                           ; 01EDC  41fa0cbe
    moveq   #$a, d0                                 ; 01EE0  700a
    bra.w   sub_03EB0                               ; 01EE2  60001fcc
loc_01EE6:
    lea.l   $2ba9(pc), a0                           ; 01EE6  41fa0cc1
    lea.l   $2(a1), a1                              ; 01EEA  43e90002
    moveq   #$f, d0                                 ; 01EEE  700f
    bra.w   sub_03EB0                               ; 01EF0  60001fbe
loc_01EF4:
    lea.l   $2bb9(pc), a0                           ; 01EF4  41fa0cc3
    lea.l   $2(a1), a1                              ; 01EF8  43e90002
    moveq   #$f, d0                                 ; 01EFC  700f
    bra.w   sub_03EB0                               ; 01EFE  60001fb0
loc_01F02:
    moveq   #$12, d0                                ; 01F02  7012
    jmp     sub_03EBA                               ; 01F04  4ef900003eba

; --------------------------------------------------------------------------------
sub_01F0A:
    andi.b  #$f, d0                                 ; 01F0A  0200000f
    cmpi.b  #$f, d0                                 ; 01F0E  0c00000f
    bne.b   loc_01F16                               ; 01F12  6602
    moveq   #$0, d0                                 ; 01F14  7000
loc_01F16:
    add.w   d0, d0                                  ; 01F16  d040
    rts                                             ; 01F18  4e75

; --------------------------------------------------------------------------------
sub_01F1A:
    lea.l   $110ad0.l, a1                           ; 01F1A  43f900110ad0
    move.w  #$8efb, d0                              ; 01F20  303c8efb
    moveq   #$8, d1                                 ; 01F24  7208
loc_01F26:
    move.w  d0, (a1)+                               ; 01F26  32c0
    addq.w  #$1, d0                                 ; 01F28  5240
    dbra    d1, loc_01F26                           ; 01F2A  51c9fffa
    rts                                             ; 01F2E  4e75

; --------------------------------------------------------------------------------
sub_01F30:
    lea.l   $2bf3(pc), a0                           ; 01F30  41fa0cc1
    movea.l #$110751, a1                            ; 01F34  227c00110751
    moveq   #$8, d0                                 ; 01F3A  7008
    jmp     sub_03EB0                               ; 01F3C  4ef900003eb0

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_01F42:
    lea.l   $2c00(pc), a0                           ; 01F42  41fa0cbc
    movea.l #$110751, a1                            ; 01F46  227c00110751
    moveq   #$7, d0                                 ; 01F4C  7007
    jmp     sub_03EB0                               ; 01F4E  4ef900003eb0

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_01F54:
    lea.l   $2c08(pc), a0                           ; 01F54  41fa0cb2
    movea.l #$110755, a1                            ; 01F58  227c00110755
    moveq   #$4, d0                                 ; 01F5E  7004
    jmp     sub_03EB0                               ; 01F60  4ef900003eb0

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_01F66:
    lea.l   $2c3e(pc), a0                           ; 01F66  41fa0cd6
    movea.l #$110d6b, a1                            ; 01F6A  227c00110d6b
    moveq   #$8, d0                                 ; 01F70  7008
    jmp     sub_03EB0                               ; 01F72  4ef900003eb0

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_01F78:
    movea.l #$110755, a1                            ; 01F78  227c00110755
    moveq   #$4, d0                                 ; 01F7E  7004
    jmp     sub_03EBA                               ; 01F80  4ef900003eba

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_01F86:
    lea.l   $2a60(pc), a0                           ; 01F86  41fa0ad8
    bra.w   imprime_texto                           ; 01F8A  6000001e

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_01F8E:
    lea.l   $2a6a(pc), a0                           ; 01F8E  41fa0ada
    bra.w   imprime_texto                           ; 01F92  60000016

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_01F96:
    lea.l   $2a7a(pc), a0                           ; 01F96  41fa0ae2
    bra.w   imprime_texto                           ; 01F9A  6000000e

; --------------------------------------------------------------------------------
sub_01F9E:
    lea.l   $2a8a(pc), a0                           ; 01F9E  41fa0aea
    bra.w   imprime_texto                           ; 01FA2  60000006
    dc.w    $41FA,$0AF2                                 ; 01FA6
