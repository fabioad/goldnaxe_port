; ====================================================================================================
; Golden Axe (Sega System 16B) - Titulo: letras que voam, espada e sangue
; ROM do 68000: $053D8 a $05977
; A6 = objeto em execucao; campos e variaveis identificados aparecem nos comentarios.
; ====================================================================================================

; --------------------------------------------------------------------------------
; Cria os objetos do titulo.
prepara_titulo:
    move.w  #$747, $ec22.w                          ; 053D8  31fc0747ec22
    move.w  #$bcf, $ec24.w                          ; 053DE  31fc0bcfec24
    moveq   #$0, d0                                 ; 053E4  7000
    move.w  d0, $ec2a.w                             ; 053E6  31c0ec2a  contador_de_quadros
    move.b  d0, $ec2c.w                             ; 053EA  11c0ec2c
    move.b  #$3, $ec95.w                            ; 053EE  11fc0003ec95  banco_de_tiles
    move.w  #$1100, $ecf4.w                         ; 053F4  31fc1100ecf4
    move.w  #$2222, $ecf6.w                         ; 053FA  31fc2222ecf6
    move.w  #$1000, $ed32.w                         ; 05400  31fc1000ed32  camera_x
    move.w  #$1000, $ed36.w                         ; 05406  31fc1000ed36
    move.w  #$190, $ece8.w                          ; 0540C  31fc0190ece8
    move.w  d0, $ecea.w                             ; 05412  31c0ecea
    move.w  d0, $ed28.w                             ; 05416  31c0ed28
    move.w  d0, $ed2c.w                             ; 0541A  31c0ed2c
    move.w  d0, $ed20.w                             ; 0541E  31c0ed20
    move.w  d0, $ed24.w                             ; 05422  31c0ed24
    move.w  #$c0, $ece2.w                           ; 05426  31fc00c0ece2
    move.w  #$c0, $ece4.w                           ; 0542C  31fc00c0ece4
    lea.l   $58f8(pc), a0                           ; 05432  41fa04c4
    lea.l   $140010.l, a1                           ; 05436  43f900140010
    moveq   #$17, d0                                ; 0543C  7017
loc_0543E:
    move.w  (a0)+, (a1)+                            ; 0543E  32d8
    dbra    d0, loc_0543E                           ; 05440  51c8fffc
    lea.l   $58e8(pc), a0                           ; 05444  41fa04a2
    lea.l   $140720.l, a1                           ; 05448  43f900140720
    moveq   #$7, d0                                 ; 0544E  7007
loc_05450:
    move.w  (a0), $10(a1)                           ; 05450  33500010
    move.w  (a0)+, (a1)+                            ; 05454  32d8
    dbra    d0, loc_05450                           ; 05456  51c8fff8
    lea.l   $64396.l, a0                            ; 0545A  41f900064396
    bsr.w   sub_0586A                               ; 05460  61000408
    bsr.w   sub_0586A                               ; 05464  61000404
    bsr.w   sub_0586A                               ; 05468  61000400
    bsr.w   sub_0586A                               ; 0546C  610003fc
    lea.l   $c000.w, a6                             ; 05470  4df8c000  objetos
    lea.l   $58c4(pc), a2                           ; 05474  45fa044e
    moveq   #$0, d6                                 ; 05478  7c00
    moveq   #$8, d7                                 ; 0547A  7e08
loc_0547C:
    move.w  #$8000, $0(a6)                          ; 0547C  3d7c80000000  flags
    lea.l   $55fa(pc), a0                           ; 05482  41fa0176  letra_do_titulo_a
    move.l  a0, $2(a6)                              ; 05486  2d480002  manipulador
    move.w  (a2)+, $6(a6)                           ; 0548A  3d5a0006  quadro
    move.b  #$81, $b(a6)                            ; 0548E  1d7c0081000b  paleta
    move.b  #$81, $d(a6)                            ; 05494  1d7c0081000d
    move.b  #$2, $9(a6)                             ; 0549A  1d7c00020009  ordem_de_desenho
    move.b  d6, $22(a6)                             ; 054A0  1d460022  estado
    jsr     aloca_paleta                            ; 054A4  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    move.w  (a2)+, $46(a6)                          ; 054AA  3d5a0046  vel_z
    move.w  #$58, d0                                ; 054AE  303c0058
    move.w  #$0, d1                                 ; 054B2  323c0000
    move.w  #$1168, d2                              ; 054B6  343c1168
    move.w  #$1000, d3                              ; 054BA  363c1000
    move.w  #$10d0, d4                              ; 054BE  383c10d0
    jsr     sub_0799A                               ; 054C2  4eb90000799a
    move.w  $64(a6), d2                             ; 054C8  342e0064  espera
    sub.w   $2c(a6), d2                             ; 054CC  946e002c  x_base
    asl.w   #$4, d2                                 ; 054D0  e942
    move.w  d2, $40(a6)                             ; 054D2  3d420040  vel_x
    move.w  #$47, $58(a6)                           ; 054D6  3d7c00470058  colisao
    move.w  d6, d1                                  ; 054DC  3206
    move.w  #$39, d0                                ; 054DE  303c0039
loc_054E2:
    add.w   d0, $58(a6)                             ; 054E2  d16e0058  colisao
    dbra    d1, loc_054E2                           ; 054E6  51c9fffa
    lea.l   $80(a6), a6                             ; 054EA  4dee0080  objeto_acoplado
    addq.w  #$1, d6                                 ; 054EE  5246
    dbra    d7, loc_0547C                           ; 054F0  51cfff8a
    move.w  #$8000, $0(a6)                          ; 054F4  3d7c80000000  flags
    lea.l   $5794(pc), a0                           ; 054FA  41fa0298  sombra_do_titulo
    move.l  a0, $2(a6)                              ; 054FE  2d480002  manipulador
    move.w  #$0, $6(a6)                             ; 05502  3d7c00000006  quadro
    move.b  #$1, $b(a6)                             ; 05508  1d7c0001000b  paleta
    move.w  #$10a1, $10(a6)                         ; 0550E  3d7c10a10010  x
    move.w  #$1000, $14(a6)                         ; 05514  3d7c10000014  z
    move.w  #$10a1, $18(a6)                         ; 0551A  3d7c10a10018  y
    jsr     aloca_paleta                            ; 05520  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    move.w  #$f800, $4c(a6)                         ; 05526  3d7cf800004c  vel_y
    move.w  #$20, $4e(a6)                           ; 0552C  3d7c0020004e
    move.w  #$80, $50(a6)                           ; 05532  3d7c00800050
    move.l  #$140720, $38(a6)                       ; 05538  2d7c001407200038  registro_de_ia
    lea.l   $70(a6), a1                             ; 05540  43ee0070  energia
    lea.l   $58e8(pc), a0                           ; 05544  41fa03a2
    moveq   #$7, d0                                 ; 05548  7007
loc_0554A:
    move.w  (a0)+, (a1)+                            ; 0554A  32d8
    dbra    d0, loc_0554A                           ; 0554C  51c8fffc
    lea.l   $80(a6), a6                             ; 05550  4dee0080  objeto_acoplado
    addq.w  #$1, d6                                 ; 05554  5246
    lea.l   $580c(pc), a0                           ; 05556  41fa02b4  sangue_do_titulo
    move.w  #$3bf, d0                               ; 0555A  303c03bf
    move.b  #$48, d1                                ; 0555E  123c0048
    bsr.w   sub_055D2                               ; 05562  6100006e
    move.b  #$20, $e(a6)                            ; 05566  1d7c0020000e
    move.w  #$10a3, $10(a6)                         ; 0556C  3d7c10a30010  x
    move.w  #$1000, $14(a6)                         ; 05572  3d7c10000014  z
    move.w  #$1030, $18(a6)                         ; 05578  3d7c10300018  y
    rts                                             ; 0557E  4e75

; --------------------------------------------------------------------------------
; Laco do titulo.
laco_do_titulo:
    lea.l   $c480.w, a2                             ; 05580  45f8c480
    cmpi.w  #$1, -$56(a2)                           ; 05584  0c6a0001ffaa
    bcs.b   loc_055D0                               ; 0558A  6544
    cmpi.w  #$19, -$56(a2)                          ; 0558C  0c6a0019ffaa
    bcc.b   loc_055D0                               ; 05592  643c
    bchg.b  #$0, $40(a2)                            ; 05594  086a00000040
    beq.b   loc_055D0                               ; 0559A  6734
    lea.l   $70(a2), a0                             ; 0559C  41ea0070
    movea.l $38(a2), a1                             ; 055A0  226a0038
    moveq   #$7, d7                                 ; 055A4  7e07
loc_055A6:
    move.w  (a0), d0                                ; 055A6  3010
    bchg.b  #$e, d0                                 ; 055A8  0840000e
    beq.b   loc_055B2                               ; 055AC  6704
    subi.w  #$100, d0                               ; 055AE  04400100
loc_055B2:
    bchg.b  #$d, d0                                 ; 055B2  0840000d
    beq.b   loc_055BC                               ; 055B6  6704
    subi.w  #$10, d0                                ; 055B8  04400010
loc_055BC:
    bchg.b  #$c, d0                                 ; 055BC  0840000c
    beq.b   loc_055C4                               ; 055C0  6702
    subq.w  #$1, d0                                 ; 055C2  5340
loc_055C4:
    move.w  d0, (a0)+                               ; 055C4  30c0
    move.w  d0, $10(a1)                             ; 055C6  33400010
    move.w  d0, (a1)+                               ; 055CA  32c0
    dbra    d7, loc_055A6                           ; 055CC  51cfffd8
loc_055D0:
    rts                                             ; 055D0  4e75

; --------------------------------------------------------------------------------
sub_055D2:
    move.w  #$8000, $0(a6)                          ; 055D2  3d7c80000000  flags
    move.l  a0, $2(a6)                              ; 055D8  2d480002  manipulador
    move.w  d0, $6(a6)                              ; 055DC  3d400006  quadro
    move.b  d1, $b(a6)                              ; 055E0  1d41000b  paleta
    move.b  #$81, $d(a6)                            ; 055E4  1d7c0081000d
    move.b  #$2, $9(a6)                             ; 055EA  1d7c00020009  ordem_de_desenho
    move.b  d6, $22(a6)                             ; 055F0  1d460022  estado
    jmp     aloca_paleta                            ; 055F4  4ef900003f6e

; --------------------------------------------------------------------------------
; Manipulador de objeto.
letra_do_titulo_a:
    move.w  #$8, d0                                 ; 055FA  303c0008
    move.w  #$8, d2                                 ; 055FE  343c0008
    move.w  #$80, d3                                ; 05602  363c0080
    move.w  $68(a6), d4                             ; 05606  382e0068  caixa
    jsr     sub_0796C                               ; 0560A  4eb90000796c
    bgt.w   loc_0580A                               ; 05610  6e0001f8
    blt.b   loc_0562A                               ; 05614  6d14
    move.w  $58(a6), d0                             ; 05616  302e0058  colisao
    addq.w  #$8, d0                                 ; 0561A  5040
    not.b   d0                                      ; 0561C  4600
    lsr.b   #$2, d0                                 ; 0561E  e408
    move.b  d0, $e(a6)                              ; 05620  1d40000e
    jmp     desenha_centro                          ; 05624  4ef9000042c6
loc_0562A:
    clr.w   $5e(a6)                                 ; 0562A  426e005e
    clr.w   $56(a6)                                 ; 0562E  426e0056
    move.w  #$10a0, $64(a6)                         ; 05632  3d7c10a00064  espera
    move.w  #$18, $58(a6)                           ; 05638  3d7c00180058  colisao
    move.w  #$100, $5c(a6)                          ; 0563E  3d7c0100005c
    move.w  #$8, $62(a6)                            ; 05644  3d7c00080062
    move.w  #$a0, $52(a6)                           ; 0564A  3d7c00a00052
    lea.l   $5658(pc), a0                           ; 05650  41fa0006  letra_do_titulo_b
    move.l  a0, $2(a6)                              ; 05654  2d480002  manipulador

; --------------------------------------------------------------------------------
; Manipulador de objeto.
letra_do_titulo_b:
    cmpi.w  #$88, $52(a6)                           ; 05658  0c6e00880052
    beq.b   loc_05664                               ; 0565E  6704
    subq.w  #$1, $52(a6)                            ; 05660  536e0052
loc_05664:
    cmpi.w  #$400, $5c(a6)                          ; 05664  0c6e0400005c
    beq.b   loc_056A0                               ; 0566A  6734
    jsr     sub_07B1A                               ; 0566C  4eb900007b1a
    move.b  #$2, $9(a6)                             ; 05672  1d7c00020009  ordem_de_desenho
    move.w  $5c(a6), d0                             ; 05678  302e005c
    btst.b  #$8, d0                                 ; 0567C  08000008
    beq.b   loc_05688                               ; 05680  6706
    move.b  #$1, $9(a6)                             ; 05682  1d7c00010009  ordem_de_desenho
loc_05688:
    sub.w   #$80, d0                                ; 05688  907c0080
    btst.b  #$8, d0                                 ; 0568C  08000008
    beq.b   loc_05694                               ; 05690  6702
    not.b   d0                                      ; 05692  4600
loc_05694:
    lsr.b   #$3, d0                                 ; 05694  e608
    move.b  d0, $e(a6)                              ; 05696  1d40000e
    jmp     desenha_centro                          ; 0569A  4ef9000042c6
loc_056A0:
    move.w  #$9a, d0                                ; 056A0  303c009a
    move.w  $46(a6), d1                             ; 056A4  322e0046  vel_z
    move.w  $10(a6), d2                             ; 056A8  342e0010  x
    move.w  $14(a6), d3                             ; 056AC  362e0014  z
    move.w  $18(a6), d4                             ; 056B0  382e0018  y
    jsr     sub_0799A                               ; 056B4  4eb90000799a
    move.w  $64(a6), d2                             ; 056BA  342e0064  espera
    sub.w   $2c(a6), d2                             ; 056BE  946e002c  x_base
    asl.w   #$4, d2                                 ; 056C2  e942
    move.w  d2, $40(a6)                             ; 056C4  3d420040  vel_x
    clr.w   $58(a6)                                 ; 056C8  426e0058  colisao
    lea.l   $56d4(pc), a0                           ; 056CC  41fa0006  letra_do_titulo_c
    move.l  a0, $2(a6)                              ; 056D0  2d480002  manipulador

; --------------------------------------------------------------------------------
; Manipulador de objeto.
letra_do_titulo_c:
    bchg.b  #$0, $48(a6)                            ; 056D4  086e00000048  acel_z
    bne.b   loc_056EE                               ; 056DA  6612
    addq.b  #$1, $e(a6)                             ; 056DC  522e000e
    cmpi.b  #$17, $e(a6)                            ; 056E0  0c2e0017000e
    bcs.b   loc_056EE                               ; 056E6  6506
    move.b  #$17, $e(a6)                            ; 056E8  1d7c0017000e
loc_056EE:
    move.w  #$8, d0                                 ; 056EE  303c0008
    move.w  #$ff88, d2                              ; 056F2  343cff88
    move.w  #$0, d3                                 ; 056F6  363c0000
    move.w  $6e(a6), d4                             ; 056FA  382e006e
    jsr     sub_0796C                               ; 056FE  4eb90000796c
    blt.b   loc_0570C                               ; 05704  6d06
    jmp     desenha_centro                          ; 05706  4ef9000042c6
loc_0570C:
    move.b  #$12, $b(a6)                            ; 0570C  1d7c0012000b  paleta
    jsr     libera_paleta                           ; 05712  4eb90000400e  Libera a linha de paleta do objeto.
    jsr     aloca_paleta                            ; 05718  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    lea.l   $5728(pc), a0                           ; 0571E  41fa0008  letra_do_titulo_d
    move.l  a0, $2(a6)                              ; 05722  2d480002  manipulador
    bra.b   loc_05782                               ; 05726  605a

; --------------------------------------------------------------------------------
; Manipulador de objeto.
letra_do_titulo_d:
    addq.w  #$1, $2a(a6)                            ; 05728  526e002a
    cmpi.w  #$2, $2a(a6)                            ; 0572C  0c6e0002002a
    bne.b   loc_05748                               ; 05732  6614
    move.b  #$81, $b(a6)                            ; 05734  1d7c0081000b  paleta
    jsr     libera_paleta                           ; 0573A  4eb90000400e  Libera a linha de paleta do objeto.
    jsr     aloca_paleta                            ; 05740  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    bra.b   loc_05782                               ; 05746  603a
loc_05748:
    move.w  $c42a.w, d7                             ; 05748  3e38c42a
    cmpi.b  #$8, $22(a6)                            ; 0574C  0c2e00080022  estado
    bne.b   loc_05756                               ; 05752  6602
    subq.w  #$1, d7                                 ; 05754  5347
loc_05756:
    cmpi.w  #$23, d7                                ; 05756  0c470023
    bcs.b   loc_05762                               ; 0575A  6506
    jmp     oculta_sprite                           ; 0575C  4ef900004400
loc_05762:
    cmpi.w  #$16, d7                                ; 05762  0c470016
    blt.b   loc_05782                               ; 05766  6d1a
    beq.b   loc_0577E                               ; 05768  6714
    addq.b  #$2, $e(a6)                             ; 0576A  542e000e
    cmpi.b  #$18, $e(a6)                            ; 0576E  0c2e0018000e
    bcs.b   loc_05782                               ; 05774  650c
    move.b  #$17, $e(a6)                            ; 05776  1d7c0017000e
    bra.b   loc_05782                               ; 0577C  6004
loc_0577E:
    clr.b   $e(a6)                                  ; 0577E  422e000e
loc_05782:
    jsr     aloca_paleta                            ; 05782  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    jsr     libera_paleta                           ; 05788  4eb90000400e  Libera a linha de paleta do objeto.
    jmp     desenha_centro                          ; 0578E  4ef9000042c6

; --------------------------------------------------------------------------------
; Manipulador de objeto.
sombra_do_titulo:
    cmpi.w  #$24, -$56(a6)                          ; 05794  0c6e0024ffaa
    beq.b   loc_057AC                               ; 0579A  6710
    bhi.b   loc_057B2                               ; 0579C  6214
    cmpi.w  #$200, $ece8.w                          ; 0579E  0c780200ece8
    beq.b   loc_057B2                               ; 057A4  670c
    addq.w  #$1, $ece8.w                            ; 057A6  5278ece8
    bra.b   loc_057C0                               ; 057AA  6014
loc_057AC:
    move.w  #$467, $6(a6)                           ; 057AC  3d7c04670006  quadro
loc_057B2:
    cmpi.w  #$1, -$56(a6)                           ; 057B2  0c6e0001ffaa
    bcs.b   loc_057C0                               ; 057B8  6506
    jsr     sub_045EC                               ; 057BA  4eb9000045ec
loc_057C0:
    move.w  $18(a6), -(a7)                          ; 057C0  3f2e0018  y
    move.w  $ecea.w, $18(a6)                        ; 057C4  3d78ecea0018  y
    jsr     integra_y                               ; 057CA  4eb9000045b0
    move.w  $18(a6), $ecea.w                        ; 057D0  31ee0018ecea  y
    move.w  (a7)+, $18(a6)                          ; 057D6  3d5f0018  y
    cmpi.w  #$24, -$56(a2)                          ; 057DA  0c6a0024ffaa
    bcs.b   loc_05804                               ; 057E0  6522
    lea.l   $58b4(pc), a1                           ; 057E2  43fa00d0
    move.b  $4a(a6), d0                             ; 057E6  102e004a  alvo_vel_z
    addq.b  #$1, $4a(a6)                            ; 057EA  522e004a  alvo_vel_z
    andi.w  #$f, d0                                 ; 057EE  0240000f
    move.b  (a1, d0.w), $b(a6)                      ; 057F2  1d710000000b  paleta
    jsr     aloca_paleta                            ; 057F8  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    jsr     libera_paleta                           ; 057FE  4eb90000400e  Libera a linha de paleta do objeto.
loc_05804:
    jmp     desenha_centro                          ; 05804  4ef9000042c6
loc_0580A:
    rts                                             ; 0580A  4e75

; --------------------------------------------------------------------------------
; Manipulador de objeto.
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sangue_do_titulo:
    cmpi.w  #$1e, -$d6(a6)                          ; 0580C  0c6e001eff2a
    bcs.b   loc_0580A                               ; 05812  65f6
    cmpi.w  #$12c, -$d6(a6)                         ; 05814  0c6e012cff2a
    bcs.b   loc_05822                               ; 0581A  6506
    move.b  #$ff, $ec2c.w                           ; 0581C  11fc00ffec2c
loc_05822:
    tst.b   $e(a6)                                  ; 05822  4a2e000e
    bne.b   loc_05860                               ; 05826  6638
    lea.l   $110d34.l, a1                           ; 05828  43f900110d34
    move.w  #$82fb, d0                              ; 0582E  303c82fb
    moveq   #$8, d1                                 ; 05832  7208
loc_05834:
    move.w  d0, (a1)+                               ; 05834  32c0
    addq.w  #$1, d0                                 ; 05836  5240
    dbra    d1, loc_05834                           ; 05838  51c9fffa
    lea.l   $5918(pc), a0                           ; 0583C  41fa00da
    lea.l   $110c68.l, a1                           ; 05840  43f900110c68
    moveq   #$3, d7                                 ; 05846  7e03
loc_05848:
    moveq   #$9, d6                                 ; 05848  7c09
loc_0584A:
    move.w  (a0)+, d0                               ; 0584A  3018
    addi.w  #$84cc, d0                              ; 0584C  064084cc
    move.w  d0, (a1)+                               ; 05850  32c0
    dbra    d6, loc_0584A                           ; 05852  51cefff6
    lea.l   $6c(a1), a1                             ; 05856  43e9006c
    dbra    d7, loc_05848                           ; 0585A  51cfffec
    bra.b   loc_05864                               ; 0585E  6004
loc_05860:
    subq.b  #$8, $e(a6)                             ; 05860  512e000e
loc_05864:
    jmp     desenha_base_centro                     ; 05864  4ef9000041fa

; --------------------------------------------------------------------------------
sub_0586A:
    lea.l   $100000.l, a1                           ; 0586A  43f900100000
    adda.w  (a0)+, a1                               ; 05870  d2d8
    move.l  (a0)+, d7                               ; 05872  2e18
    move.w  d7, d6                                  ; 05874  3c07
    swap    d7                                      ; 05876  4847
loc_05878:
    swap    d7                                      ; 05878  4847
    movea.l a1, a2                                  ; 0587A  2449
loc_0587C:
    move.w  (a0)+, (a1)+                            ; 0587C  32d8
    dbra    d7, loc_0587C                           ; 0587E  51cffffc
    lea.l   $80(a2), a1                             ; 05882  43ea0080
    move.w  d6, d7                                  ; 05886  3e06
    swap    d7                                      ; 05888  4847
    dbra    d7, loc_05878                           ; 0588A  51cfffec
    rts                                             ; 0588E  4e75
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 05890
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 058A0
    dc.w    $4E71,$4E71,$8102,$0304,$0506,$0708,$090A,$0B0C; 058B0
    dc.w    $1212,$1212,$0416,$101C,$0417,$103D,$0418,$105E; 058C0
    dc.w    $0419,$107F,$041A,$10A0,$041B,$10BD,$041C,$10E0; 058D0
    dc.w    $041D,$1105,$041A,$112A,$1CA6,$6CA7,$1DB7,$6DB8; 058E0
    dc.w    $1EC8,$6EC9,$1FD9,$6FDA,$0000,$FFFF,$0FFF,$FFFF; 058F0
    dc.w    $FFFF,$FFFF,$FFFF,$FFFF,$FFFF,$0F00,$0F77,$0F99; 05900
    dc.w    $0FBB,$0FDD,$0FEE,$0FFF,$0000,$0001,$0002,$0003; 05910
    dc.w    $0004,$0005,$0006,$0007,$0008,$0009,$000A,$000B; 05920
    dc.w    $000C,$000D,$000E,$000F,$0010,$0011,$0012,$0013; 05930
    dc.w    $0014,$0015,$0016,$0017,$0018,$0019,$001A,$001B; 05940
    dc.w    $001C,$001D,$001E,$001F,$0020,$0021,$0022,$0023; 05950
    dc.w    $0024,$0025,$0024,$0026,$474F,$4C44,$454E,$2041; 05960
    dc.w    $5845,$2000,$4E71,$4E71                     ; 05970
