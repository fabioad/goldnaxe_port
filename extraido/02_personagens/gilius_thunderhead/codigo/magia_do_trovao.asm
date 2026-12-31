; ====================================================================================================
; Golden Axe (Sega System 16B) - Magia de Gilius Thunderhead: raios
; ROM do 68000: $092EC a $099BF
; A6 = objeto em execucao; campos e variaveis identificados aparecem nos comentarios.
; ====================================================================================================

; --------------------------------------------------------------------------------
magia_gilius_nivel_1:
    move.b  #$4, $eca0.w                            ; 092EC  11fc0004eca0
    moveq   #$0, d6                                 ; 092F2  7c00
    lea.l   $98c6(pc), a0                           ; 092F4  41fa05d0  script_098C6
    bsr.b   sub_0934C                               ; 092F8  6152
    addq.w  #$1, d6                                 ; 092FA  5246
    lea.l   $98e0(pc), a0                           ; 092FC  41fa05e2  script_098E0
    bsr.b   sub_0934C                               ; 09300  614a
    lea.l   $80(a6), a6                             ; 09302  4dee0080  objeto_acoplado
    lea.l   $9570(pc), a1                           ; 09306  43fa0268  magia_trovao_faisca
    lea.l   $9844(pc), a0                           ; 0930A  41fa0538  script_09844
    moveq   #$0, d6                                 ; 0930E  7c00
    moveq   #$b, d5                                 ; 09310  7a0b
loc_09312:
    move.w  $1c(a4), d0                             ; 09312  302c001c
    move.w  $14(a4), d1                             ; 09316  322c0014
    move.w  $18(a4), d2                             ; 0931A  342c0018
    bsr.w   sub_07C42                               ; 0931E  6100e922
    move.b  -$c(a0, d6.w), $24(a6)                  ; 09322  1d7060f40024  duracao_do_passo
    cmpi.w  #$6, d6                                 ; 09328  0c460006
    bcs.b   loc_09338                               ; 0932C  650a
    move.b  #$80, $c(a6)                            ; 0932E  1d7c0080000c  direcao(b7)/costas(b4)
    addq.b  #$2, $22(a6)                            ; 09334  542e0022  estado
loc_09338:
    lea.l   $80(a6), a6                             ; 09338  4dee0080  objeto_acoplado
    addq.w  #$1, d6                                 ; 0933C  5246
    dbra    d5, loc_09312                           ; 0933E  51cdffd2
    move.b  #$4d, d0                                ; 09342  103c004d
    jmp     toca_som                                ; 09346  4ef900003616

; --------------------------------------------------------------------------------
sub_0934C:
    moveq   #$5d, d7                                ; 0934C  7e5d
    lea.l   $9656(pc), a1                           ; 0934E  43fa0306  magia_trovao_raio
    move.w  $1c(a4), d0                             ; 09352  302c001c
    move.w  $14(a4), d1                             ; 09356  322c0014
    addq.w  #$1, d1                                 ; 0935A  5241
    move.w  $18(a4), d2                             ; 0935C  342c0018
    subi.w  #$e0, d2                                ; 09360  044200e0
    bsr.w   sub_07C42                               ; 09364  6100e8dc
    lea.l   $80(a6), a6                             ; 09368  4dee0080  objeto_acoplado
    rts                                             ; 0936C  4e75

; --------------------------------------------------------------------------------
magia_gilius_nivel_4:
    move.b  #$10, $eca0.w                           ; 0936E  11fc0010eca0
    move.b  #$4d, d0                                ; 09374  103c004d
    jsr     toca_som                                ; 09378  4eb900003616  Poe o comando D0 na fila $EC40.
    moveq   #$0, d6                                 ; 0937E  7c00
    lea.l   $98c6(pc), a0                           ; 09380  41fa0544  script_098C6
    bsr.b   sub_0934C                               ; 09384  61c6
    addq.w  #$1, d6                                 ; 09386  5246
    lea.l   $98e0(pc), a0                           ; 09388  41fa0556  script_098E0
    bsr.b   sub_0934C                               ; 0938C  61be
    lea.l   $80(a6), a6                             ; 0938E  4dee0080  objeto_acoplado
    lea.l   $c400.w, a2                             ; 09392  45f8c400
    moveq   #$0, d6                                 ; 09396  7c00
    moveq   #$f, d4                                 ; 09398  780f
    moveq   #$3, d5                                 ; 0939A  7a03
loc_0939C:
    tst.w   $0(a2)                                  ; 0939C  4a6a0000
    bpl.b   loc_093B2                               ; 093A0  6a10
    btst.b  #$3, $0(a2)                             ; 093A2  082a00030000
    beq.b   loc_093B2                               ; 093A8  6708
    tst.b   $70(a2)                                 ; 093AA  4a2a0070
    bne.w   loc_0949E                               ; 093AE  660000ee
loc_093B2:
    lea.l   $100(a2), a2                            ; 093B2  45ea0100
    dbra    d4, loc_0939C                           ; 093B6  51ccffe4
    move.w  #$140, d4                               ; 093BA  383c0140
    move.w  d5, d0                                  ; 093BE  3005
    addq.w  #$2, d0                                 ; 093C0  5440
    divu.w  d0, d4                                  ; 093C2  88c0
loc_093C4:
    moveq   #$0, d6                                 ; 093C4  7c00
    lea.l   $98c6(pc), a0                           ; 093C6  41fa04fe  script_098C6
    bsr.b   sub_093E8                               ; 093CA  611c
    tst.w   $0(a6)                                  ; 093CC  4a6e0000  flags
    beq.b   loc_093E2                               ; 093D0  6710
    lea.l   $80(a6), a6                             ; 093D2  4dee0080  objeto_acoplado
    addq.w  #$1, d6                                 ; 093D6  5246
    lea.l   $98e0(pc), a0                           ; 093D8  41fa0506  script_098E0
    bsr.b   sub_093E8                               ; 093DC  610a
    lea.l   $100(a6), a6                            ; 093DE  4dee0100  acoplado.objeto_acoplado
loc_093E2:
    dbra    d5, loc_093C4                           ; 093E2  51cdffe0
    rts                                             ; 093E6  4e75

; --------------------------------------------------------------------------------
sub_093E8:
    moveq   #$0, d2                                 ; 093E8  7400
    move.w  d5, d0                                  ; 093EA  3005
loc_093EC:
    add.w   d4, d2                                  ; 093EC  d444
    dbra    d0, loc_093EC                           ; 093EE  51c8fffc
    add.w   $ed3c.w, d2                             ; 093F2  d478ed3c
    cmpi.w  #$32a0, d2                              ; 093F6  0c4232a0
    bcs.b   loc_09404                               ; 093FA  6508
    cmpi.w  #$3310, d2                              ; 093FC  0c423310
    bcs.w   loc_0949C                               ; 09400  6500009a
loc_09404:
    sub.w   $ed3c.w, d2                             ; 09404  9478ed3c
    add.w   $ed32.w, d2                             ; 09408  d478ed32  camera_x
    move.w  d2, $1c(a6)                             ; 0940C  3d42001c
    move.w  d2, $10(a6)                             ; 09410  3d420010  x
    move.w  d2, $2c(a6)                             ; 09414  3d42002c  x_base
    jsr     sub_07C66                               ; 09418  4eb900007c66
    bset.b  #$7, $22(a6)                            ; 0941E  08ee00070022  estado
    move.b  $c(a2), $c(a6)                          ; 09424  1d6a000c000c  direcao(b7)/costas(b4)
    move.w  d6, -(a7)                               ; 0942A  3f06
    jsr     sub_0C0DA                               ; 0942C  4eb90000c0da
    move.w  d6, d0                                  ; 09432  3006
    move.w  (a7)+, d6                               ; 09434  3c1f
    move.w  #$ffe8, d1                              ; 09436  323cffe8
    btst.b  #$0, d6                                 ; 0943A  08060000
    beq.b   loc_09444                               ; 0943E  6704
    move.w  #$fff8, d1                              ; 09440  323cfff8
loc_09444:
    add.w   d1, d0                                  ; 09444  d041
    move.w  d0, $14(a6)                             ; 09446  3d400014  z
    move.w  d0, $30(a6)                             ; 0944A  3d400030  z_base
    move.w  d0, $1e(a6)                             ; 0944E  3d40001e
    move.l  a1, -(a7)                               ; 09452  2f09
    jsr     colisao_cenario                         ; 09454  4eb90000c42c  Compara com o mapa de alturas.
    movea.l (a7)+, a1                               ; 0945A  225f
    move.w  $10(a6), $2c(a6)                        ; 0945C  3d6e0010002c  x; x_base
    move.w  $54(a6), d0                             ; 09462  302e0054  altura_do_chao
    move.w  d0, $18(a6)                             ; 09466  3d400018  y
    move.w  d0, $34(a6)                             ; 0946A  3d400034  y_base
    move.b  #$13, $7c(a6)                           ; 0946E  1d7c0013007c
    tst.w   d6                                      ; 09474  4a46
    bne.b   loc_09496                               ; 09476  661e
    move.w  #$0, $6(a6)                             ; 09478  3d7c00000006  quadro
    movem.l d4-d6/a1, -(a7)                         ; 0947E  48e70e40
    jsr     desenha_base_centro                     ; 09482  4eb9000041fa  Ancora: centro em X e base em Y.
    movem.l (a7)+, d4-d6/a1                         ; 09488  4cdf0270
    bclr.b  #$3, $0(a6)                             ; 0948C  08ae00030000  flags
    beq.w   loc_09560                               ; 09492  670000cc
loc_09496:
    subi.w  #$90, $34(a6)                           ; 09496  046e00900034  y_base
loc_0949C:
    rts                                             ; 0949C  4e75
loc_0949E:
    moveq   #$0, d6                                 ; 0949E  7c00
    lea.l   $98c6(pc), a0                           ; 094A0  41fa0424  script_098C6
    bsr.b   sub_094B8                               ; 094A4  6112
    addq.w  #$1, d6                                 ; 094A6  5246
    lea.l   $98e0(pc), a0                           ; 094A8  41fa0436  script_098E0
    bsr.b   sub_094B8                               ; 094AC  610a
    lea.l   $80(a6), a6                             ; 094AE  4dee0080  objeto_acoplado
    dbra    d5, loc_093B2                           ; 094B2  51cdfefe
    rts                                             ; 094B6  4e75

; --------------------------------------------------------------------------------
sub_094B8:
    move.w  $2c(a2), d0                             ; 094B8  302a002c
    move.w  $30(a2), d1                             ; 094BC  322a0030
    addq.b  #$1, d1                                 ; 094C0  5201
    move.w  $34(a2), d2                             ; 094C2  342a0034
    subi.w  #$e0, d2                                ; 094C6  044200e0
    move.b  $c(a2), $c(a6)                          ; 094CA  1d6a000c000c  direcao(b7)/costas(b4)
    move.b  #$13, $7c(a6)                           ; 094D0  1d7c0013007c
    jsr     sub_07C42                               ; 094D6  4eb900007c42
    lea.l   $80(a6), a6                             ; 094DC  4dee0080  objeto_acoplado
    rts                                             ; 094E0  4e75

; --------------------------------------------------------------------------------
magia_gilius_niveis_2_e_3:
    move.b  #$8, $eca0.w                            ; 094E2  11fc0008eca0
    moveq   #$0, d6                                 ; 094E8  7c00
    moveq   #$0, d6                                 ; 094EA  7c00
    moveq   #$1, d5                                 ; 094EC  7a01
loc_094EE:
    lea.l   $9936(pc), a0                           ; 094EE  41fa0446  script_09936
    bsr.b   sub_09508                               ; 094F2  6114
    lea.l   $9960(pc), a0                           ; 094F4  41fa046a  script_09960
    bsr.b   sub_09508                               ; 094F8  610e
    dbra    d5, loc_094EE                           ; 094FA  51cdfff2
    move.b  #$51, d0                                ; 094FE  103c0051
    jmp     toca_som                                ; 09502  4ef900003616

; --------------------------------------------------------------------------------
sub_09508:
    lea.l   $972c(pc), a1                           ; 09508  43fa0222  magia_trovao_raio_longo
    moveq   #$5d, d7                                ; 0950C  7e5d
    bsr.w   sub_07C66                               ; 0950E  6100e756
    bclr.b  #$7, $d(a6)                             ; 09512  08ae0007000d
    move.w  #$8, d0                                 ; 09518  303c0008
    move.w  #$400, $40(a6)                          ; 0951C  3d7c04000040  vel_x
    tst.w   d5                                      ; 09522  4a45
    bne.b   loc_09534                               ; 09524  660e
    move.w  #$138, d0                               ; 09526  303c0138
    neg.w   $40(a6)                                 ; 0952A  446e0040  vel_x
    move.b  #$80, $c(a6)                            ; 0952E  1d7c0080000c  direcao(b7)/costas(b4)
loc_09534:
    add.w   $ed32.w, d0                             ; 09534  d078ed32  camera_x
    move.w  d0, $1c(a6)                             ; 09538  3d40001c
    move.w  d0, $10(a6)                             ; 0953C  3d400010  x
    move.w  d0, $2c(a6)                             ; 09540  3d40002c  x_base
    move.w  d6, -(a7)                               ; 09544  3f06
    jsr     sub_0C0EE                               ; 09546  4eb90000c0ee
    move.w  (a7)+, d6                               ; 0954C  3c1f
    addq.w  #$1, d6                                 ; 0954E  5246
    lea.l   $80(a6), a6                             ; 09550  4dee0080  objeto_acoplado
    rts                                             ; 09554  4e75

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_09556:
    cmpa.w  #$d400, a6                              ; 09556  bcfcd400
    bne.b   loc_09560                               ; 0955A  6604
    clr.b   $ec9f.w                                 ; 0955C  4238ec9f  magia_em_curso
loc_09560:
    clr.w   $0(a6)                                  ; 09560  426e0000  flags
    jsr     libera_paleta                           ; 09564  4eb90000400e  Libera a linha de paleta do objeto.
loc_0956A:
    jmp     oculta_sprite                           ; 0956A  4ef900004400

; --------------------------------------------------------------------------------
; Manipulador de objeto.
; Nenhuma referencia a esta rotina foi encontrada na ROM.
magia_trovao_faisca:
    addq.w  #$1, $7e(a6)                            ; 09570  526e007e
    cmpi.w  #$96, $7e(a6)                           ; 09574  0c6e0096007e
    bcc.w   sub_09556                               ; 0957A  6400ffda
    jsr     restaura_posicao                        ; 0957E  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    btst.b  #$7, $22(a6)                            ; 09584  082e00070022  estado
    beq.w   loc_095DE                               ; 0958A  67000052
    bsr.w   sub_07A7E                               ; 0958E  6100e4ee
    move.w  d0, d3                                  ; 09592  3600
    bsr.w   sub_07AA4                               ; 09594  6100e50e
    sub.w   d3, d0                                  ; 09598  9043
    andi.l  #$ffff, d0                              ; 0959A  02800000ffff
    divu.w  #$5, d0                                 ; 095A0  80fc0005
    move.b  $22(a6), d1                             ; 095A4  122e0022  estado
    andi.b  #$7, d1                                 ; 095A8  02010007
loc_095AC:
    subq.b  #$1, d1                                 ; 095AC  5301
    bcs.b   loc_095B4                               ; 095AE  6504
    add.w   d0, d3                                  ; 095B0  d640
    bra.b   loc_095AC                               ; 095B2  60f8
loc_095B4:
    addi.w  #$1000, d3                              ; 095B4  06431000
    move.w  #$100, d1                               ; 095B8  323c0100
    move.w  $46(a6), d2                             ; 095BC  342e0046  vel_z
    asr.w   #$8, d2                                 ; 095C0  e042
    sub.w   $14(a6), d3                             ; 095C2  966e0014  z
    sub.w   d2, d3                                  ; 095C6  9642
    beq.b   loc_095D2                               ; 095C8  6708
    bpl.b   loc_095CE                               ; 095CA  6a02
    neg.w   d1                                      ; 095CC  4441
loc_095CE:
    move.w  d1, $48(a6)                             ; 095CE  3d410048  acel_z
loc_095D2:
    move.w  $48(a6), d0                             ; 095D2  302e0048  acel_z
    add.w   d0, $46(a6)                             ; 095D6  d16e0046  vel_z
    clr.w   $48(a6)                                 ; 095DA  426e0048  acel_z
loc_095DE:
    tst.b   $23(a6)                                 ; 095DE  4a2e0023  passo_do_script
    bne.b   loc_09606                               ; 095E2  6622
    cmpi.b  #$1, $24(a6)                            ; 095E4  0c2e00010024  duracao_do_passo
    bne.b   loc_09606                               ; 095EA  661a
    bset.b  #$7, $22(a6)                            ; 095EC  08ee00070022  estado
    beq.b   loc_09606                               ; 095F2  6712
    move.w  #$40, d0                                ; 095F4  303c0040
    btst.b  #$3, $22(a6)                            ; 095F8  082e00030022  estado
    beq.b   loc_09602                               ; 095FE  6702
    neg.w   d0                                      ; 09600  4440
loc_09602:
    add.w   d0, $10(a6)                             ; 09602  d16e0010  x
loc_09606:
    jsr     integra_z                               ; 09606  4eb9000045a2
    clr.w   $46(a6)                                 ; 0960C  426e0046  vel_z
    moveq   #$0, d0                                 ; 09610  7000
    move.l  d0, $18(a6)                             ; 09612  2d400018  y
    move.w  d0, $34(a6)                             ; 09616  3d400034  y_base
    move.w  d0, $20(a6)                             ; 0961A  3d400020
    move.w  d0, $54(a6)                             ; 0961E  3d400054  altura_do_chao
    jsr     colisao_cenario                         ; 09622  4eb90000c42c  Compara com o mapa de alturas.
    cmpi.w  #$f01, $54(a6)                          ; 09628  0c6e0f010054  altura_do_chao
    bcs.w   loc_0956A                               ; 0962E  6500ff3a
    move.w  $54(a6), $18(a6)                        ; 09632  3d6e00540018  altura_do_chao; y
    jsr     script_simples_salvando                 ; 09638  4eb90000be22  Salva a posicao base e cai em $BE34.
    moveq   #$4, d2                                 ; 0963E  7404
    bsr.w   sub_07A20                               ; 09640  6100e3de
    bcc.b   loc_09650                               ; 09644  640a
    btst.b  #$3, $0(a6)                             ; 09646  082e00030000  flags
    beq.w   loc_0956A                               ; 0964C  6700ff1c
loc_09650:
    jmp     desenha_base_centro                     ; 09650  4ef9000041fa

; --------------------------------------------------------------------------------
; Manipulador de objeto.
; Nenhuma referencia a esta rotina foi encontrada na ROM.
magia_trovao_raio:
    addq.w  #$1, $7e(a6)                            ; 09656  526e007e
    cmpi.w  #$96, $7e(a6)                           ; 0965A  0c6e0096007e
    bcc.w   sub_09556                               ; 09660  6400fef4
    tst.b   $7c(a6)                                 ; 09664  4a2e007c
    beq.b   loc_09672                               ; 09668  6708
    subq.b  #$1, $7c(a6)                            ; 0966A  532e007c
    beq.b   loc_09672                               ; 0966E  6702
    rts                                             ; 09670  4e75
loc_09672:
    jsr     restaura_posicao                        ; 09672  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    cmpi.b  #$1, $24(a6)                            ; 09678  0c2e00010024  duracao_do_passo
    bne.b   loc_096C6                               ; 0967E  6646
    cmpi.b  #$9, $40(a6)                            ; 09680  0c2e00090040  vel_x
    bgt.b   loc_096A4                               ; 09686  6e1c
    blt.b   loc_0969A                               ; 09688  6d10
    addq.b  #$1, $40(a6)                            ; 0968A  522e0040  vel_x
    btst.b  #$0, $22(a6)                            ; 0968E  082e00000022  estado
    bne.b   loc_096A4                               ; 09694  660e
    bsr.b   sub_096D2                               ; 09696  613a
    bra.b   loc_096A4                               ; 09698  600a
loc_0969A:
    addq.b  #$1, $40(a6)                            ; 0969A  522e0040  vel_x
    addi.w  #$10, $18(a6)                           ; 0969E  066e00100018  y
loc_096A4:
    move.b  #$5d, d0                                ; 096A4  103c005d
    cmpi.b  #$1, $23(a6)                            ; 096A8  0c2e00010023  passo_do_script
    beq.b   loc_096C6                               ; 096AE  6716
    bcs.b   loc_096B6                               ; 096B0  6504
    move.b  #$5e, d0                                ; 096B2  103c005e
loc_096B6:
    move.b  d0, $b(a6)                              ; 096B6  1d40000b  paleta
    jsr     aloca_paleta                            ; 096BA  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    jsr     libera_paleta                           ; 096C0  4eb90000400e  Libera a linha de paleta do objeto.
loc_096C6:
    jsr     script_simples_salvando                 ; 096C6  4eb90000be22  Salva a posicao base e cai em $BE34.
    jmp     desenha_base_centro                     ; 096CC  4ef9000041fa

; --------------------------------------------------------------------------------
sub_096D2:
    lea.l   $100(a6), a5                            ; 096D2  4bee0100  acoplado.objeto_acoplado
    exg.l   a5, a6                                  ; 096D6  cb4e
    lea.l   $98fa(pc), a0                           ; 096D8  41fa0220  script_098FA
    btst.b  #$7, $22(a5)                            ; 096DC  082d00070022
    beq.b   loc_096EE                               ; 096E2  670a
    lea.l   $991c(pc), a0                           ; 096E4  41fa0236  script_0991C
    bclr.b  #$7, $d(a6)                             ; 096E8  08ae0007000d
loc_096EE:
    lea.l   $9712(pc), a1                           ; 096EE  43fa0022  magia_trovao_descarga
    moveq   #$5d, d7                                ; 096F2  7e5d
    move.w  $10(a5), d0                             ; 096F4  302d0010
    move.w  $14(a5), d1                             ; 096F8  322d0014
    move.w  $18(a5), d2                             ; 096FC  342d0018
    jsr     sub_07C42                               ; 09700  4eb900007c42
    exg.l   a5, a6                                  ; 09706  cb4e
    move.b  #$51, d0                                ; 09708  103c0051
    jmp     toca_som                                ; 0970C  4ef900003616

; --------------------------------------------------------------------------------
; Manipulador de objeto.
; Nenhuma referencia a esta rotina foi encontrada na ROM.
magia_trovao_descarga:
    tst.w   -$100(a6)                               ; 09712  4a6eff00
    beq.w   sub_09556                               ; 09716  6700fe3e
    jsr     restaura_posicao                        ; 0971A  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    jsr     script_simples_salvando                 ; 09720  4eb90000be22  Salva a posicao base e cai em $BE34.
    jmp     desenha_base_centro                     ; 09726  4ef9000041fa

; --------------------------------------------------------------------------------
; Manipulador de objeto.
; Nenhuma referencia a esta rotina foi encontrada na ROM.
magia_trovao_raio_longo:
    addq.w  #$1, $7e(a6)                            ; 0972C  526e007e
    cmpi.w  #$69, $7e(a6)                           ; 09730  0c6e0069007e
    bcc.w   sub_09556                               ; 09736  6400fe1e
    jsr     restaura_posicao                        ; 0973A  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    jsr     sub_0C0DA                               ; 09740  4eb90000c0da
    move.w  d6, $14(a6)                             ; 09746  3d460014  z
    move.w  d6, $30(a6)                             ; 0974A  3d460030  z_base
    move.w  d6, $1e(a6)                             ; 0974E  3d46001e
    jsr     integra_x                               ; 09752  4eb900004594
    moveq   #$0, d0                                 ; 09758  7000
    move.l  d0, $18(a6)                             ; 0975A  2d400018  y
    move.w  d0, $34(a6)                             ; 0975E  3d400034  y_base
    move.w  d0, $20(a6)                             ; 09762  3d400020
    move.w  d0, $54(a6)                             ; 09766  3d400054  altura_do_chao
    jsr     colisao_cenario                         ; 0976A  4eb90000c42c  Compara com o mapa de alturas.
    move.w  #$c, d0                                 ; 09770  303c000c
    btst.b  #$1, $22(a6)                            ; 09774  082e00010022  estado
    bne.b   loc_0977E                               ; 0977A  6602
    neg.w   d0                                      ; 0977C  4440
loc_0977E:
    add.w   d0, $14(a6)                             ; 0977E  d16e0014  z
    move.w  $54(a6), $18(a6)                        ; 09782  3d6e00540018  altura_do_chao; y
    btst.b  #$0, $22(a6)                            ; 09788  082e00000022  estado
    bne.b   loc_0979C                               ; 0978E  660c
    move.w  $7e(a6), d0                             ; 09790  302e007e
loc_09794:
    subq.w  #$8, d0                                 ; 09794  5140
    bcs.b   loc_0979C                               ; 09796  6504
    bne.b   loc_09794                               ; 09798  66fa
    bsr.b   sub_097B2                               ; 0979A  6116
loc_0979C:
    jsr     script_simples_salvando                 ; 0979C  4eb90000be22  Salva a posicao base e cai em $BE34.
    cmpi.w  #$1500, $34(a6)                         ; 097A2  0c6e15000034  y_base
    bcc.w   loc_0956A                               ; 097A8  6400fdc0
    jmp     desenha_base_centro                     ; 097AC  4ef9000041fa

; --------------------------------------------------------------------------------
sub_097B2:
    lea.l   $d600.w, a5                             ; 097B2  4bf8d600
    moveq   #$b, d7                                 ; 097B6  7e0b
loc_097B8:
    tst.w   $0(a5)                                  ; 097B8  4a6d0000
    bpl.b   loc_097C8                               ; 097BC  6a0a
    lea.l   $80(a5), a5                             ; 097BE  4bed0080
    dbra    d7, loc_097B8                           ; 097C2  51cffff4
    rts                                             ; 097C6  4e75
loc_097C8:
    exg.l   a5, a6                                  ; 097C8  cb4e
    lea.l   $97f6(pc), a1                           ; 097CA  43fa002a  magia_trovao_poeira
    lea.l   $998a(pc), a0                           ; 097CE  41fa01ba  script_0998A
    moveq   #$60, d7                                ; 097D2  7e60
    tst.b   $22(a5)                                 ; 097D4  4a2d0022
    bne.b   loc_097DC                               ; 097D8  6602
    neg.w   d0                                      ; 097DA  4440
loc_097DC:
    move.w  $10(a5), d0                             ; 097DC  302d0010
    move.w  $14(a5), d1                             ; 097E0  322d0014
    move.w  $18(a5), d2                             ; 097E4  342d0018
    bsr.w   sub_07C42                               ; 097E8  6100e458
    move.b  $c(a5), $c(a6)                          ; 097EC  1d6d000c000c  direcao(b7)/costas(b4)
    exg.l   a5, a6                                  ; 097F2  cb4e
    rts                                             ; 097F4  4e75

; --------------------------------------------------------------------------------
; Manipulador de objeto.
; Nenhuma referencia a esta rotina foi encontrada na ROM.
magia_trovao_poeira:
    jsr     restaura_posicao                        ; 097F6  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    tst.b   $23(a6)                                 ; 097FC  4a2e0023  passo_do_script
    bne.b   loc_0980C                               ; 09800  660a
    cmpi.b  #$2, $24(a6)                            ; 09802  0c2e00020024  duracao_do_passo
    beq.w   sub_09556                               ; 09808  6700fd4c
loc_0980C:
    jsr     script_simples_salvando                 ; 0980C  4eb90000be22  Salva a posicao base e cai em $BE34.
    jmp     desenha_base_centro                     ; 09812  4ef9000041fa
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 09818
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$1B1F; 09828
    dc.w    $1523,$171D,$1F21,$1915,$1D27,$2B19         ; 09838

script_09844:                    ; 09844  script de 8 bytes por passo, 16 passos
    dc.w    16
    ; dur   2  flags 0  dx    0  dy    0  quadro    0
    ; dur   1  flags 0  dx   36  dy    0  quadro  542
    ; dur   1  flags 0  dx   36  dy    0  quadro  543
    ; dur   1  flags 0  dx   36  dy    0  quadro  544
    ; dur   1  flags 0  dx   36  dy    0  quadro  542
    ; dur   1  flags 0  dx   36  dy    0  quadro  543
    ; dur   1  flags 0  dx   36  dy    0  quadro  544
    ; dur   2  flags 0  dx   40  dy    0  quadro  545
    ; dur   2  flags 0  dx   40  dy    0  quadro  546
    ; dur   2  flags 0  dx   40  dy    0  quadro  547
    ; dur   2  flags 1  dx   60  dy    0  quadro  547
    ; dur   2  flags 1  dx   60  dy    0  quadro  546
    ; dur   2  flags 1  dx   60  dy    0  quadro  545
    ; dur   2  flags 1  dx   64  dy    0  quadro  544
    ; dur   2  flags 1  dx   64  dy    0  quadro  543
    ; dur   2  flags 1  dx   64  dy    0  quadro  542
    dc.b    $02,$00,$00,$00,$00,$00,$00,$00
    dc.b    $01,$00,$00,$24,$00,$00,$02,$1E
    dc.b    $01,$00,$00,$24,$00,$00,$02,$1F
    dc.b    $01,$00,$00,$24,$00,$00,$02,$20
    dc.b    $01,$00,$00,$24,$00,$00,$02,$1E
    dc.b    $01,$00,$00,$24,$00,$00,$02,$1F
    dc.b    $01,$00,$00,$24,$00,$00,$02,$20
    dc.b    $02,$00,$00,$28,$00,$00,$02,$21
    dc.b    $02,$00,$00,$28,$00,$00,$02,$22
    dc.b    $02,$00,$00,$28,$00,$00,$02,$23
    dc.b    $02,$01,$00,$3C,$00,$00,$02,$23
    dc.b    $02,$01,$00,$3C,$00,$00,$02,$22
    dc.b    $02,$01,$00,$3C,$00,$00,$02,$21
    dc.b    $02,$01,$00,$40,$00,$00,$02,$20
    dc.b    $02,$01,$00,$40,$00,$00,$02,$1F
    dc.b    $02,$01,$00,$40,$00,$00,$02,$1E

script_098C6:                    ; 098C6  script de 8 bytes por passo, 3 passos
    dc.w    3
    ; dur   2  flags 2  dx    0  dy    0  quadro  574
    ; dur   2  flags 0  dx    0  dy    0  quadro  574
    ; dur   2  flags 0  dx    0  dy    0  quadro  573
    dc.b    $02,$02,$00,$00,$00,$00,$02,$3E
    dc.b    $02,$00,$00,$00,$00,$00,$02,$3E
    dc.b    $02,$00,$00,$00,$00,$00,$02,$3D

script_098E0:                    ; 098E0  script de 8 bytes por passo, 3 passos
    dc.w    3
    ; dur   2  flags 2  dx    0  dy -152  quadro  573
    ; dur   2  flags 0  dx    0  dy -152  quadro  573
    ; dur   2  flags 0  dx    0  dy  -72  quadro  574
    dc.b    $02,$02,$00,$00,$FF,$68,$02,$3D
    dc.b    $02,$00,$00,$00,$FF,$68,$02,$3D
    dc.b    $02,$00,$00,$00,$FF,$B8,$02,$3E

script_098FA:                    ; 098FA  script de 8 bytes por passo, 4 passos
    dc.w    4
    ; dur   2  flags 0  dx    0  dy   80  quadro  572
    ; dur   2  flags 0  dx    0  dy   80  quadro  569
    ; dur   2  flags 0  dx    0  dy   80  quadro  570
    ; dur   2  flags 0  dx    0  dy   80  quadro  571
    dc.b    $02,$00,$00,$00,$00,$50,$02,$3C
    dc.b    $02,$00,$00,$00,$00,$50,$02,$39
    dc.b    $02,$00,$00,$00,$00,$50,$02,$3A
    dc.b    $02,$00,$00,$00,$00,$50,$02,$3B

script_0991C:                    ; 0991C  script de 8 bytes por passo, 3 passos
    dc.w    3
    ; dur   4  flags 0  dx    0  dy   13  quadro  541
    ; dur   4  flags 0  dx    0  dy   10  quadro  539
    ; dur   4  flags 0  dx    0  dy   11  quadro  540
    dc.b    $04,$00,$00,$00,$00,$0D,$02,$1D
    dc.b    $04,$00,$00,$00,$00,$0A,$02,$1B
    dc.b    $04,$00,$00,$00,$00,$0B,$02,$1C

script_09936:                    ; 09936  script de 8 bytes por passo, 5 passos
    dc.w    5
    ; dur   2  flags 1  dx    0  dy    0  quadro  567
    ; dur   2  flags 1  dx    0  dy    0  quadro  566
    ; dur   2  flags 1  dx    0  dy    0  quadro  568
    ; dur   2  flags 1  dx    0  dy    0  quadro  566
    ; dur   2  flags 1  dx    0  dy    0  quadro  568
    dc.b    $02,$01,$00,$00,$00,$00,$02,$37
    dc.b    $02,$01,$00,$00,$00,$00,$02,$36
    dc.b    $02,$01,$00,$00,$00,$00,$02,$38
    dc.b    $02,$01,$00,$00,$00,$00,$02,$36
    dc.b    $02,$01,$00,$00,$00,$00,$02,$38

script_09960:                    ; 09960  script de 8 bytes por passo, 5 passos
    dc.w    5
    ; dur   2  flags 3  dx    0  dy -224  quadro  567
    ; dur   2  flags 3  dx    0  dy -224  quadro  566
    ; dur   2  flags 3  dx    0  dy -224  quadro  568
    ; dur   2  flags 3  dx    0  dy -224  quadro  566
    ; dur   2  flags 3  dx    0  dy -224  quadro  568
    dc.b    $02,$03,$00,$00,$FF,$20,$02,$37
    dc.b    $02,$03,$00,$00,$FF,$20,$02,$36
    dc.b    $02,$03,$00,$00,$FF,$20,$02,$38
    dc.b    $02,$03,$00,$00,$FF,$20,$02,$36
    dc.b    $02,$03,$00,$00,$FF,$20,$02,$38

script_0998A:                    ; 0998A  script de 8 bytes por passo, 6 passos
    dc.w    6
    ; dur   5  flags 1  dx    0  dy  -55  quadro  565
    ; dur   4  flags 1  dx    0  dy    0  quadro  560
    ; dur   4  flags 1  dx    0  dy    0  quadro  561
    ; dur   4  flags 1  dx    0  dy   -5  quadro  562
    ; dur   4  flags 1  dx    0  dy  -22  quadro  563
    ; dur   4  flags 1  dx    0  dy  -39  quadro  564
    dc.b    $05,$01,$00,$00,$FF,$C9,$02,$35
    dc.b    $04,$01,$00,$00,$00,$00,$02,$30
    dc.b    $04,$01,$00,$00,$00,$00,$02,$31
    dc.b    $04,$01,$00,$00,$FF,$FB,$02,$32
    dc.b    $04,$01,$00,$00,$FF,$EA,$02,$33
    dc.b    $04,$01,$00,$00,$FF,$D9,$02,$34
    dc.w    $4E71,$4E71                                 ; 099BC
