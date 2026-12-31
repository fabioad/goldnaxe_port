; ====================================================================================================
; Golden Axe (Sega System 16B) - Magia de Tyris Flare: chamas, colunas, meteoros e dragao
; ROM do 68000: $082F8 a $092EB
; A6 = objeto em execucao; campos e variaveis identificados aparecem nos comentarios.
; ====================================================================================================

; --------------------------------------------------------------------------------
magia_tyris_niveis_1_a_4:
    move.b  #$4, $eca0.w                            ; 082F8  11fc0004eca0
    move.b  #$b0, d0                                ; 082FE  103c00b0
    jsr     toca_som                                ; 08302  4eb900003616  Poe o comando D0 na fila $EC40.
    move.b  #$b1, $78(a6)                           ; 08308  1d7c00b10078
    lea.l   $8fa6(pc), a0                           ; 0830E  41fa0c96  script_08FA6
    lea.l   $871e(pc), a1                           ; 08312  43fa040a  magia_fogo_chama_a
    moveq   #$24, d7                                ; 08316  7e24
    moveq   #$0, d6                                 ; 08318  7c00
    moveq   #$7, d5                                 ; 0831A  7a07
loc_0831C:
    jsr     sub_07C66                               ; 0831C  4eb900007c66
    move.b  #$1f, $e(a6)                            ; 08322  1d7c001f000e
    move.w  #$10, d0                                ; 08328  303c0010
    move.w  #$a0, d1                                ; 0832C  323c00a0
    move.w  $1c(a4), d2                             ; 08330  342c001c
    move.w  $1e(a4), d3                             ; 08334  362c001e
    move.w  $20(a4), d4                             ; 08338  382c0020
    subi.w  #$28, d4                                ; 0833C  04440028
    jsr     sub_0799A                               ; 08340  4eb90000799a
    move.w  $64(a6), d2                             ; 08346  342e0064  espera
    sub.w   $2c(a6), d2                             ; 0834A  946e002c  x_base
    asl.w   #$3, d2                                 ; 0834E  e742
    move.w  d2, $40(a6)                             ; 08350  3d420040  vel_x
    move.w  #$80, $58(a6)                           ; 08354  3d7c00800058  colisao
    move.w  d6, d0                                  ; 0835A  3006
    lsl.w   #$4, d0                                 ; 0835C  e948
    add.w   d0, $58(a6)                             ; 0835E  d16e0058  colisao
    lsl.w   #$2, d0                                 ; 08362  e548
    move.w  d0, $5c(a6)                             ; 08364  3d40005c
    move.w  #$fffc, $62(a6)                         ; 08368  3d7cfffc0062
    move.w  #$440, $7c(a6)                          ; 0836E  3d7c0440007c
    lea.l   $80(a6), a6                             ; 08374  4dee0080  objeto_acoplado
    addq.w  #$1, d6                                 ; 08378  5246
    dbra    d5, loc_0831C                           ; 0837A  51cdffa0
    moveq   #$24, d7                                ; 0837E  7e24
    lea.l   $8fe6(pc), a0                           ; 08380  41fa0c64  script_08FE6
    lea.l   $888a(pc), a1                           ; 08384  43fa0504  magia_fogo_labareda
loc_08388:
    lea.l   $c400.w, a2                             ; 08388  45f8c400
    moveq   #$0, d6                                 ; 0838C  7c00
    moveq   #$f, d4                                 ; 0838E  780f
    moveq   #$7, d5                                 ; 08390  7a07
loc_08392:
    tst.w   $0(a2)                                  ; 08392  4a6a0000
    bpl.b   loc_083A8                               ; 08396  6a10
    btst.b  #$3, $0(a2)                             ; 08398  082a00030000
    beq.b   loc_083A8                               ; 0839E  6708
    tst.b   $70(a2)                                 ; 083A0  4a2a0070
    bne.w   loc_08446                               ; 083A4  660000a0
loc_083A8:
    lea.l   $100(a2), a2                            ; 083A8  45ea0100
    dbra    d4, loc_08392                           ; 083AC  51ccffe4
    subq.w  #$4, d5                                 ; 083B0  5945
    bcs.w   loc_08444                               ; 083B2  65000090
    move.w  #$140, d4                               ; 083B6  383c0140
    move.w  d5, d0                                  ; 083BA  3005
    addq.w  #$2, d0                                 ; 083BC  5440
    divu.w  d0, d4                                  ; 083BE  88c0
loc_083C0:
    jsr     sub_07C66                               ; 083C0  4eb900007c66
    moveq   #$0, d2                                 ; 083C6  7400
    move.w  d5, d0                                  ; 083C8  3005
loc_083CA:
    add.w   d4, d2                                  ; 083CA  d444
    dbra    d0, loc_083CA                           ; 083CC  51c8fffc
    add.w   $ed3c.w, d2                             ; 083D0  d478ed3c
    cmpi.w  #$32a0, d2                              ; 083D4  0c4232a0
    bcs.b   loc_083E2                               ; 083D8  6508
    cmpi.w  #$3310, d2                              ; 083DA  0c423310
    bcs.w   loc_0843E                               ; 083DE  6500005e
loc_083E2:
    sub.w   $ed3c.w, d2                             ; 083E2  9478ed3c
    add.w   $ed32.w, d2                             ; 083E6  d478ed32  camera_x
    move.w  d2, $1c(a6)                             ; 083EA  3d42001c
    move.w  d2, $10(a6)                             ; 083EE  3d420010  x
    move.w  d2, $2c(a6)                             ; 083F2  3d42002c  x_base
    movem.l d6/a0, -(a7)                            ; 083F6  48e70280
    jsr     sub_0C0DA                               ; 083FA  4eb90000c0da
    move.w  d6, d1                                  ; 08400  3206
    movem.l (a7)+, d6/a0                            ; 08402  4cdf0140
    move.w  #$c, d0                                 ; 08406  303c000c
    btst.b  #$0, d6                                 ; 0840A  08060000
    beq.b   loc_08412                               ; 0840E  6702
    neg.w   d0                                      ; 08410  4440
loc_08412:
    add.w   d1, d0                                  ; 08412  d041
    move.w  d0, $14(a6)                             ; 08414  3d400014  z
    move.w  d0, $30(a6)                             ; 08418  3d400030  z_base
    move.w  d0, $1e(a6)                             ; 0841C  3d40001e
    movem.l a0-a1, -(a7)                            ; 08420  48e700c0
    jsr     colisao_cenario                         ; 08424  4eb90000c42c  Compara com o mapa de alturas.
    movem.l (a7)+, a0-a1                            ; 0842A  4cdf0300
    move.w  $10(a6), $2c(a6)                        ; 0842E  3d6e0010002c  x; x_base
    move.w  $54(a6), $34(a6)                        ; 08434  3d6e00540034  altura_do_chao; y_base
    lea.l   $80(a6), a6                             ; 0843A  4dee0080  objeto_acoplado
loc_0843E:
    addq.w  #$1, d6                                 ; 0843E  5246
    dbra    d5, loc_083C0                           ; 08440  51cdff7e
loc_08444:
    rts                                             ; 08444  4e75
loc_08446:
    move.w  $2c(a2), d0                             ; 08446  302a002c
    move.w  $30(a2), d1                             ; 0844A  322a0030
    addq.b  #$1, d1                                 ; 0844E  5201
    move.w  $34(a2), d2                             ; 08450  342a0034
    jsr     sub_07C42                               ; 08454  4eb900007c42
    lea.l   $80(a6), a6                             ; 0845A  4dee0080  objeto_acoplado
    addq.w  #$1, d6                                 ; 0845E  5246
    dbra    d5, loc_083A8                           ; 08460  51cdff46
    rts                                             ; 08464  4e75

; --------------------------------------------------------------------------------
magia_tyris_nivel_5:
    move.b  #$8, $eca0.w                            ; 08466  11fc0008eca0
    move.b  #$b2, $78(a6)                           ; 0846C  1d7c00b20078
    moveq   #$26, d7                                ; 08472  7e26
    lea.l   $9008(pc), a0                           ; 08474  41fa0b92  script_09008
    lea.l   $8834(pc), a1                           ; 08478  43fa03ba  magia_fogo_coluna
    bra.w   loc_08388                               ; 0847C  6000ff0a

; --------------------------------------------------------------------------------
magia_tyris_nivel_6:
    move.b  #$10, $eca0.w                           ; 08480  11fc0010eca0
    lea.l   $88da(pc), a1                           ; 08486  43fa0452  magia_fogo_fumaca_a
    moveq   #$1, d5                                 ; 0848A  7a01
loc_0848C:
    moveq   #$0, d6                                 ; 0848C  7c00
    moveq   #$4, d4                                 ; 0848E  7804
loc_08490:
    moveq   #$35, d7                                ; 08490  7e35
    lea.l   $9022(pc), a0                           ; 08492  41fa0b8e  script_09022
    cmpi.w  #$3, d4                                 ; 08496  0c440003
    beq.b   loc_084AE                               ; 0849A  6712
    bhi.b   loc_084A4                               ; 0849C  6206
    lea.l   $9034(pc), a0                           ; 0849E  41fa0b94  script_09034
    bra.b   loc_084AE                               ; 084A2  600a
loc_084A4:
    moveq   #$24, d7                                ; 084A4  7e24
    lea.l   $908a(pc), a2                           ; 084A6  45fa0be2  script_0908A
    move.l  a2, $38(a6)                             ; 084AA  2d4a0038  registro_de_ia
loc_084AE:
    jsr     sub_07C66                               ; 084AE  4eb900007c66
    move.w  #$80, $58(a6)                           ; 084B4  3d7c00800058  colisao
    move.w  d6, d0                                  ; 084BA  3006
    lsl.w   #$3, d0                                 ; 084BC  e748
    add.w   d0, $58(a6)                             ; 084BE  d16e0058  colisao
    move.w  #$70, d0                                ; 084C2  303c0070
    move.w  #$a0, d1                                ; 084C6  323c00a0
    move.w  $1c(a4), d2                             ; 084CA  342c001c
    move.w  $1e(a4), d3                             ; 084CE  362c001e
    move.w  d4, -(a7)                               ; 084D2  3f04
    move.w  $20(a4), d4                             ; 084D4  382c0020
    subi.w  #$28, d4                                ; 084D8  04440028
    jsr     sub_0799A                               ; 084DC  4eb90000799a
    move.w  (a7)+, d4                               ; 084E2  381f
    move.w  $64(a6), d2                             ; 084E4  342e0064  espera
    sub.w   $2c(a6), d2                             ; 084E8  946e002c  x_base
    asl.w   #$3, d2                                 ; 084EC  e742
    move.w  d2, $40(a6)                             ; 084EE  3d420040  vel_x
    bmi.b   loc_084FA                               ; 084F2  6b06
    move.b  #$80, $c(a6)                            ; 084F4  1d7c0080000c  direcao(b7)/costas(b4)
loc_084FA:
    tst.w   $56(a6)                                 ; 084FA  4a6e0056
    bmi.b   loc_08504                               ; 084FE  6b04
    add.w   d6, $14(a6)                             ; 08500  dd6e0014  z
loc_08504:
    tst.w   d5                                      ; 08504  4a45
    bne.b   loc_0850E                               ; 08506  6606
    bset.b  #$3, $22(a6)                            ; 08508  08ee00030022  estado
loc_0850E:
    lea.l   $80(a6), a6                             ; 0850E  4dee0080  objeto_acoplado
    addq.w  #$1, d6                                 ; 08512  5246
    dbra    d4, loc_08490                           ; 08514  51ccff7a
    dbra    d5, loc_0848C                           ; 08518  51cdff72
    move.b  #$bc, d0                                ; 0851C  103c00bc
    jmp     toca_som                                ; 08520  4ef900003616

; --------------------------------------------------------------------------------
magia_tyris_nivel_8:
    move.b  #$20, $eca0.w                           ; 08526  11fc0020eca0
    moveq   #$0, d6                                 ; 0852C  7c00
    moveq   #$1, d5                                 ; 0852E  7a01
loc_08530:
    lea.l   $8a28(pc), a1                           ; 08530  43fa04f6  magia_fogo_cupula_de_lava
    lea.l   $90d2(pc), a0                           ; 08534  41fa0b9c  script_090D2
    moveq   #$27, d7                                ; 08538  7e27
    jsr     sub_07C66                               ; 0853A  4eb900007c66
    move.w  #$1, $40(a6)                            ; 08540  3d7c00010040  vel_x
    bclr.b  #$7, $d(a6)                             ; 08546  08ae0007000d
    move.w  #$2000, $7c(a6)                         ; 0854C  3d7c2000007c
    move.w  $ed32.w, d0                             ; 08552  3038ed32  camera_x
    addi.w  #$a0, d0                                ; 08556  064000a0
    move.w  d0, $1c(a6)                             ; 0855A  3d40001c
    move.w  d0, $10(a6)                             ; 0855E  3d400010  x
    move.w  d0, $2c(a6)                             ; 08562  3d40002c  x_base
    jsr     sub_0C0EE                               ; 08566  4eb90000c0ee
    lea.l   $80(a6), a6                             ; 0856C  4dee0080  objeto_acoplado
    addq.w  #$1, d6                                 ; 08570  5246
    lea.l   $8ab2(pc), a1                           ; 08572  43fa053e  magia_fogo_fumaca_da_cupula
    lea.l   $90dc(pc), a0                           ; 08576  41fa0b64  script_090DC
    moveq   #$47, d7                                ; 0857A  7e47
    move.w  #$1, $40(a6)                            ; 0857C  3d7c00010040  vel_x
    move.w  $10(a2), d0                             ; 08582  302a0010
    move.w  $14(a2), d1                             ; 08586  322a0014
    move.w  $18(a2), d2                             ; 0858A  342a0018
    jsr     sub_07C42                               ; 0858E  4eb900007c42
    tst.w   d5                                      ; 08594  4a45
    beq.b   loc_085AC                               ; 08596  6714
    move.b  #$80, -$74(a6)                          ; 08598  1d7c0080ff8c
    neg.w   -$40(a6)                                ; 0859E  446effc0
    move.b  #$80, $c(a6)                            ; 085A2  1d7c0080000c  direcao(b7)/costas(b4)
    neg.w   $40(a6)                                 ; 085A8  446e0040  vel_x
loc_085AC:
    move.w  #$2000, $7c(a6)                         ; 085AC  3d7c2000007c
    lea.l   $80(a6), a6                             ; 085B2  4dee0080  objeto_acoplado
    addq.w  #$1, d6                                 ; 085B6  5246
    dbra    d5, loc_08530                           ; 085B8  51cdff76
    move.b  #$b3, d0                                ; 085BC  103c00b3
    jmp     toca_som                                ; 085C0  4ef900003616

; --------------------------------------------------------------------------------
magia_tyris_nivel_7:
    move.b  #$18, $eca0.w                           ; 085C6  11fc0018eca0
    moveq   #$0, d6                                 ; 085CC  7c00
    moveq   #$5, d5                                 ; 085CE  7a05
loc_085D0:
    move.w  #$8, d0                                 ; 085D0  303c0008
    move.w  d0, d1                                  ; 085D4  3200
    bsr.w   sub_08E5E                               ; 085D6  61000886
    bcc.b   loc_085EA                               ; 085DA  640e
    move.w  #$130, d0                               ; 085DC  303c0130
    bset.b  #$3, d6                                 ; 085E0  08c60003
    move.b  #$80, $c(a6)                            ; 085E4  1d7c0080000c  direcao(b7)/costas(b4)
loc_085EA:
    add.w   $ed32.w, d0                             ; 085EA  d078ed32  camera_x
    move.w  d0, $10(a6)                             ; 085EE  3d400010  x
    move.w  d0, $2c(a6)                             ; 085F2  3d40002c  x_base
    move.w  d0, $1c(a6)                             ; 085F6  3d40001c
    move.w  d6, -(a7)                               ; 085FA  3f06
    jsr     sub_0C0DA                               ; 085FC  4eb90000c0da
    move.w  d6, $14(a6)                             ; 08602  3d460014  z
    move.w  d6, $30(a6)                             ; 08606  3d460030  z_base
    move.w  d6, $1e(a6)                             ; 0860A  3d46001e
    jsr     colisao_cenario                         ; 0860E  4eb90000c42c  Compara com o mapa de alturas.
    move.w  (a7)+, d6                               ; 08614  3c1f
    move.w  $10(a6), d0                             ; 08616  302e0010  x
    move.w  d0, $2c(a6)                             ; 0861A  3d40002c  x_base
    move.w  d0, $1c(a6)                             ; 0861E  3d40001c
    move.w  $54(a6), d0                             ; 08622  302e0054  altura_do_chao
    move.w  d0, $18(a6)                             ; 08626  3d400018  y
    move.w  d0, $34(a6)                             ; 0862A  3d400034  y_base
    move.w  d0, $20(a6)                             ; 0862E  3d400020
    jsr     sub_07A7E                               ; 08632  4eb900007a7e
    move.w  d0, d3                                  ; 08638  3600
    jsr     sub_07AA4                               ; 0863A  4eb900007aa4
    sub.w   d3, d0                                  ; 08640  9043
    ext.l   d0                                      ; 08642  48c0
    divu.w  #$5, d0                                 ; 08644  80fc0005
    move.b  d6, d1                                  ; 08648  1206
    andi.b  #$7, d1                                 ; 0864A  02010007
loc_0864E:
    subq.b  #$1, d1                                 ; 0864E  5301
    bcs.b   loc_08656                               ; 08650  6504
    add.w   d0, d3                                  ; 08652  d640
    bra.b   loc_0864E                               ; 08654  60f8
loc_08656:
    addi.w  #$1000, d3                              ; 08656  06431000
    move.w  $10(a6), d0                             ; 0865A  302e0010  x
    move.w  d3, d1                                  ; 0865E  3203
    move.w  $18(a6), d2                             ; 08660  342e0018  y
    lea.l   $8cce(pc), a1                           ; 08664  43fa0668  magia_fogo_parede_de_chamas
    lea.l   $914c(pc), a0                           ; 08668  41fa0ae2  script_0914C
    moveq   #$26, d7                                ; 0866C  7e26
    jsr     sub_07C66                               ; 0866E  4eb900007c66
    move.b  -$6(a0, d6.w), $23(a6)                  ; 08674  1d7060fa0023  passo_do_script
    andi.b  #$7, $23(a6)                            ; 0867A  022e00070023  passo_do_script
    move.w  #$40, $4e(a6)                           ; 08680  3d7c0040004e
    move.w  #$800, $50(a6)                          ; 08686  3d7c08000050
    move.b  #$1f, $e(a6)                            ; 0868C  1d7c001f000e
    lea.l   $80(a6), a6                             ; 08692  4dee0080  objeto_acoplado
    addq.w  #$1, d6                                 ; 08696  5246
    dbra    d5, loc_085D0                           ; 08698  51cdff36
    move.b  #$b5, d0                                ; 0869C  103c00b5
    jmp     toca_som                                ; 086A0  4ef900003616

; --------------------------------------------------------------------------------
magia_tyris_nivel_9:
    move.b  #$28, $eca0.w                           ; 086A6  11fc0028eca0
    move.w  #$800, $40(a6)                          ; 086AC  3d7c08000040  vel_x
    move.w  #$28, $42(a6)                           ; 086B2  3d7c00280042  acel_x
    move.w  #$ff60, $44(a6)                         ; 086B8  3d7cff600044  alvo_vel_x
    move.w  #$700, $4c(a6)                          ; 086BE  3d7c0700004c  vel_y
    move.w  #$30, $4e(a6)                           ; 086C4  3d7c0030004e
    move.w  #$0, $50(a6)                            ; 086CA  3d7c00000050
    lea.l   $91a0(pc), a2                           ; 086D0  45fa0ace
    moveq   #$6, d5                                 ; 086D4  7a06
loc_086D6:
    movea.l (a2)+, a1                               ; 086D6  225a
    movea.l (a2)+, a0                               ; 086D8  205a
    move.b  (a2)+, d7                               ; 086DA  1e1a
    move.b  (a2)+, d6                               ; 086DC  1c1a
    jsr     sub_07C66                               ; 086DE  4eb900007c66
    move.b  #$2, $d(a6)                             ; 086E4  1d7c0002000d
    move.w  #$ffaa, d0                              ; 086EA  303cffaa
    move.w  #$a0, d1                                ; 086EE  323c00a0
    jsr     sub_079B4                               ; 086F2  4eb9000079b4
    lea.l   $80(a6), a6                             ; 086F8  4dee0080  objeto_acoplado
    addq.w  #$1, d6                                 ; 086FC  5246
    dbra    d5, loc_086D6                           ; 086FE  51cdffd6
    rts                                             ; 08702  4e75
loc_08704:
    cmpa.w  #$d400, a6                              ; 08704  bcfcd400
    bne.b   loc_0870E                               ; 08708  6604
    clr.b   $ec9f.w                                 ; 0870A  4238ec9f  magia_em_curso
loc_0870E:
    clr.w   $0(a6)                                  ; 0870E  426e0000  flags
    jsr     libera_paleta                           ; 08712  4eb90000400e  Libera a linha de paleta do objeto.
loc_08718:
    jmp     oculta_sprite                           ; 08718  4ef900004400

; --------------------------------------------------------------------------------
; Manipulador de objeto.
; Nenhuma referencia a esta rotina foi encontrada na ROM.
magia_fogo_chama_a:
    move.w  #$4, d0                                 ; 0871E  303c0004
    move.w  #$4, d2                                 ; 08722  343c0004
    move.w  #$80, d3                                ; 08726  363c0080
    move.w  $68(a6), d4                             ; 0872A  382e0068  caixa
    jsr     sub_0796C                               ; 0872E  4eb90000796c
    beq.w   loc_0880A                               ; 08734  670000d4
    bgt.w   loc_08718                               ; 08738  6e00ffde
    clr.w   $56(a6)                                 ; 0873C  426e0056
    clr.w   $58(a6)                                 ; 08740  426e0058  colisao
    lea.l   $8750(pc), a0                           ; 08744  41fa000a  magia_fogo_chama_b
    move.l  a0, $2(a6)                              ; 08748  2d480002  manipulador
    bra.w   loc_0880A                               ; 0874C  600000bc

; --------------------------------------------------------------------------------
; Manipulador de objeto.
magia_fogo_chama_b:
    lea.l   $8750(pc), a0                           ; 08750  41fafffe  magia_fogo_chama_b
    cmpa.l  $d782.w, a0                             ; 08754  b1f8d782
    beq.b   loc_08770                               ; 08758  6716
    cmpi.w  #$18, $52(a6)                           ; 0875A  0c6e00180052
    bcc.b   loc_08766                               ; 08760  6404
    addq.w  #$1, $52(a6)                            ; 08762  526e0052
loc_08766:
    jsr     sub_07B2A                               ; 08766  4eb900007b2a
    bra.w   loc_0880A                               ; 0876C  6000009c
loc_08770:
    lea.l   $877e(pc), a0                           ; 08770  41fa000c  magia_fogo_chama_c
    move.l  a0, $2(a6)                              ; 08774  2d480002  manipulador
    move.w  #$ffd0, $62(a6)                         ; 08778  3d7cffd00062

; --------------------------------------------------------------------------------
; Manipulador de objeto.
magia_fogo_chama_c:
    move.w  $5c(a6), d0                             ; 0877E  302e005c
    andi.w  #$f, d0                                 ; 08782  0240000f
    bne.w   loc_087E6                               ; 08786  6600005e
    addq.w  #$1, $68(a6)                            ; 0878A  526e0068  caixa
    addq.w  #$1, $52(a6)                            ; 0878E  526e0052
    cmpi.w  #$60, $52(a6)                           ; 08792  0c6e00600052
    bcs.b   loc_087E6                               ; 08798  654c
    lea.l   $87a2(pc), a0                           ; 0879A  41fa0006  magia_fogo_chama_d
    move.l  a0, $2(a6)                              ; 0879E  2d480002  manipulador

; --------------------------------------------------------------------------------
; Manipulador de objeto.
magia_fogo_chama_d:
    jsr     restaura_posicao                        ; 087A2  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    addq.w  #$1, $7c(a6)                            ; 087A8  526e007c
    addq.w  #$1, $7e(a6)                            ; 087AC  526e007e
    cmpi.w  #$d2, $7e(a6)                           ; 087B0  0c6e00d2007e
    bcc.w   loc_08704                               ; 087B6  6400ff4c
    move.b  $7c(a6), d0                             ; 087BA  102e007c
    move.b  d0, d1                                  ; 087BE  1200
    add.b   $22(a6), d0                             ; 087C0  d02e0022  estado
    andi.w  #$3, d0                                 ; 087C4  02400003
    move.w  d0, $60(a6)                             ; 087C8  3d400060
    lsr.b   #$4, d1                                 ; 087CC  e809
    add.b   $22(a6), d1                             ; 087CE  d22e0022  estado
    andi.w  #$1f, d1                                ; 087D2  0241001f
    cmpi.w  #$10, d1                                ; 087D6  0c410010
    bcs.b   loc_087E2                               ; 087DA  6506
    subi.w  #$1f, d1                                ; 087DC  0441001f
    neg.w   d1                                      ; 087E0  4441
loc_087E2:
    move.w  d1, $62(a6)                             ; 087E2  3d410062
loc_087E6:
    jsr     sub_07B2A                               ; 087E6  4eb900007b2a
    moveq   #$1f, d1                                ; 087EC  721f
    move.w  $14(a6), d0                             ; 087EE  302e0014  z
    sub.w   $66(a6), d0                             ; 087F2  906e0066  altura_do_degrau
    bcs.b   loc_08804                               ; 087F6  650c
    lsr.b   #$1, d0                                 ; 087F8  e208
    cmp.b   d1, d0                                  ; 087FA  b001
    bcs.b   loc_08802                               ; 087FC  6504
    moveq   #$0, d0                                 ; 087FE  7000
    bra.b   loc_08806                               ; 08800  6004
loc_08802:
    sub.b   d0, d1                                  ; 08802  9200
loc_08804:
    move.b  d1, d0                                  ; 08804  1001
loc_08806:
    move.b  d0, $e(a6)                              ; 08806  1d40000e
loc_0880A:
    move.b  $ec2b.w, d0                             ; 0880A  1038ec2b  contador_de_quadros_baixo
    ror.b   #$1, d0                                 ; 0880E  e218
    bcs.w   loc_08718                               ; 08810  6500ff06
    movea.l $28(a6), a0                             ; 08814  206e0028  script
    add.b   $22(a6), d0                             ; 08818  d02e0022  estado
    andi.w  #$f, d0                                 ; 0881C  0240000f
    add.w   d0, d0                                  ; 08820  d040
    add.w   d0, d0                                  ; 08822  d040
    adda.w  d0, a0                                  ; 08824  d0c0
    move.w  (a0)+, $6(a6)                           ; 08826  3d580006  quadro
    move.b  (a0), $0(a6)                            ; 0882A  1d500000  flags
    jmp     desenha_centro                          ; 0882E  4ef9000042c6

; --------------------------------------------------------------------------------
; Manipulador de objeto.
; Nenhuma referencia a esta rotina foi encontrada na ROM.
magia_fogo_coluna:
    addq.w  #$1, $7e(a6)                            ; 08834  526e007e
    cmpi.w  #$78, $7e(a6)                           ; 08838  0c6e0078007e
    bcc.w   loc_08704                               ; 0883E  6400fec4
    cmpi.w  #$1, $d47e.w                            ; 08842  0c780001d47e
    bcs.w   loc_08718                               ; 08848  6500fece
    bne.b   loc_08858                               ; 0884C  660a
    move.b  $d478.w, d0                             ; 0884E  1038d478
    jsr     toca_som                                ; 08852  4eb900003616  Poe o comando D0 na fila $EC40.
loc_08858:
    jsr     restaura_posicao                        ; 08858  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    move.w  $d47e.w, d0                             ; 0885E  3038d47e
    subi.w  #$1f, d0                                ; 08862  0440001f
    bpl.b   loc_0886C                               ; 08866  6a04
    neg.w   d0                                      ; 08868  4440
    bra.b   loc_08872                               ; 0886A  6006
loc_0886C:
    subi.w  #$3a, d0                                ; 0886C  0440003a
    bmi.b   loc_0887E                               ; 08870  6b0c
loc_08872:
    btst.b  #$1, d0                                 ; 08872  08000001
    beq.w   loc_08718                               ; 08876  6700fea0
    move.b  d0, $e(a6)                              ; 0887A  1d40000e
loc_0887E:
    jsr     script_simples_salvando                 ; 0887E  4eb90000be22  Salva a posicao base e cai em $BE34.
    jmp     desenha_base_centro                     ; 08884  4ef9000041fa

; --------------------------------------------------------------------------------
; Manipulador de objeto.
; Nenhuma referencia a esta rotina foi encontrada na ROM.
magia_fogo_labareda:
    cmpi.w  #$1, $d47e.w                            ; 0888A  0c780001d47e
    bcs.w   loc_08718                               ; 08890  6500fe86
    bne.b   loc_088A0                               ; 08894  660a
    move.b  $d478.w, d0                             ; 08896  1038d478
    jsr     toca_som                                ; 0889A  4eb900003616  Poe o comando D0 na fila $EC40.
loc_088A0:
    jsr     restaura_posicao                        ; 088A0  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    move.w  $d47e.w, d0                             ; 088A6  3038d47e
    cmpi.w  #$d2, d0                                ; 088AA  0c4000d2
    bcc.w   loc_08704                               ; 088AE  6400fe54
    subi.w  #$1f, d0                                ; 088B2  0440001f
    bpl.b   loc_088BC                               ; 088B6  6a04
    neg.w   d0                                      ; 088B8  4440
    bra.b   loc_088C2                               ; 088BA  6006
loc_088BC:
    subi.w  #$94, d0                                ; 088BC  04400094
    bmi.b   loc_088CE                               ; 088C0  6b0c
loc_088C2:
    btst.b  #$1, d0                                 ; 088C2  08000001
    beq.w   loc_08718                               ; 088C6  6700fe50
    move.b  d0, $e(a6)                              ; 088CA  1d40000e
loc_088CE:
    jsr     script_simples_salvando                 ; 088CE  4eb90000be22  Salva a posicao base e cai em $BE34.
    jmp     desenha_base_centro                     ; 088D4  4ef9000041fa

; --------------------------------------------------------------------------------
; Manipulador de objeto.
; Nenhuma referencia a esta rotina foi encontrada na ROM.
magia_fogo_fumaca_a:
    move.w  #$4, d0                                 ; 088DA  303c0004
    move.w  #$4, d2                                 ; 088DE  343c0004
    move.w  #$80, d3                                ; 088E2  363c0080
    move.w  $68(a6), d4                             ; 088E6  382e0068  caixa
    jsr     sub_0796C                               ; 088EA  4eb90000796c
    bgt.w   loc_08718                               ; 088F0  6e00fe26
    beq.w   loc_0899E                               ; 088F4  670000a8
    move.w  #$a0, d0                                ; 088F8  303c00a0
    btst.b  #$3, $22(a6)                            ; 088FC  082e00030022  estado
    beq.b   loc_0890A                               ; 08902  6706
    move.w  #$100, $5c(a6)                          ; 08904  3d7c0100005c
loc_0890A:
    clr.w   $58(a6)                                 ; 0890A  426e0058  colisao
    clr.w   $56(a6)                                 ; 0890E  426e0056
    add.w   $ed32.w, d0                             ; 08912  d078ed32  camera_x
    move.w  d0, $64(a6)                             ; 08916  3d400064  espera
    move.w  #$5, $62(a6)                            ; 0891A  3d7c00050062
    move.w  #$18, $58(a6)                           ; 08920  3d7c00180058  colisao
    lea.l   $8932(pc), a0                           ; 08926  41fa000a  magia_fogo_fumaca_b
    move.l  a0, $2(a6)                              ; 0892A  2d480002  manipulador
    bra.w   loc_0899E                               ; 0892E  6000006e

; --------------------------------------------------------------------------------
; Manipulador de objeto.
magia_fogo_fumaca_b:
    cmpi.w  #$a4, $52(a6)                           ; 08932  0c6e00a40052
    bcs.b   loc_0897A                               ; 08938  6540
    bne.b   loc_08968                               ; 0893A  662c
    move.w  #$1, $62(a6)                            ; 0893C  3d7c00010062
    btst.b  #$3, $22(a6)                            ; 08942  082e00030022  estado
    beq.b   loc_0897A                               ; 08948  6730
    move.b  #$ff, $7c(a6)                           ; 0894A  1d7c00ff007c
    move.l  $38(a6), d0                             ; 08950  202e0038  registro_de_ia
    beq.w   loc_08704                               ; 08954  6700fdae
    move.l  d0, $28(a6)                             ; 08958  2d400028  script
    move.b  #$20, $e(a6)                            ; 0895C  1d7c0020000e
    move.b  #$2, $d(a6)                             ; 08962  1d7c0002000d
loc_08968:
    btst.b  #$3, $22(a6)                            ; 08968  082e00030022  estado
    beq.b   loc_0897A                               ; 0896E  670a
    subq.b  #$1, $e(a6)                             ; 08970  532e000e
    bpl.b   loc_0897A                               ; 08974  6a04
    clr.b   $e(a6)                                  ; 08976  422e000e
loc_0897A:
    addq.w  #$1, $52(a6)                            ; 0897A  526e0052
    btst.b  #$0, $53(a6)                            ; 0897E  082e00000053
    bne.b   loc_0898A                               ; 08984  6604
    subq.w  #$1, $68(a6)                            ; 08986  536e0068  caixa
loc_0898A:
    addq.w  #$1, $7e(a6)                            ; 0898A  526e007e
    cmpi.w  #$dc, $7e(a6)                           ; 0898E  0c6e00dc007e
    bcc.w   loc_08704                               ; 08994  6400fd6e
    jsr     sub_07B1A                               ; 08998  4eb900007b1a
loc_0899E:
    tst.b   $7c(a6)                                 ; 0899E  4a2e007c
    bmi.b   loc_08A1C                               ; 089A2  6b78
    moveq   #$0, d0                                 ; 089A4  7000
    move.w  $14(a6), d0                             ; 089A6  302e0014  z
    sub.w   $66(a6), d0                             ; 089AA  906e0066  altura_do_degrau
    bcc.b   loc_089C4                               ; 089AE  6414
    neg.w   d0                                      ; 089B0  4440
    divu.w  #$10, d0                                ; 089B2  80fc0010
    addi.b  #$10, d0                                ; 089B6  06000010
    cmpi.b  #$20, d0                                ; 089BA  0c000020
    bcs.b   loc_089D2                               ; 089BE  6512
    moveq   #$1f, d0                                ; 089C0  701f
    bra.b   loc_089D2                               ; 089C2  600e
loc_089C4:
    moveq   #$10, d1                                ; 089C4  7210
    divu.w  #$8, d0                                 ; 089C6  80fc0008
    sub.b   d0, d1                                  ; 089CA  9200
    bcc.b   loc_089D0                               ; 089CC  6402
    moveq   #$0, d1                                 ; 089CE  7200
loc_089D0:
    move.b  d1, d0                                  ; 089D0  1001
loc_089D2:
    move.b  d0, $e(a6)                              ; 089D2  1d40000e
    move.b  $22(a6), d1                             ; 089D6  122e0022  estado
    andi.b  #$7, d1                                 ; 089DA  02010007
    bne.b   loc_08A1C                               ; 089DE  663c
    cmpi.l  #$88da, $2(a6)                          ; 089E0  0cae000088da0002  manipulador
    beq.b   loc_089FE                               ; 089E8  6714
    clr.b   $c(a6)                                  ; 089EA  422e000c  direcao(b7)/costas(b4)
    move.w  $5c(a6), d0                             ; 089EE  302e005c
    btst.b  #$8, d0                                 ; 089F2  08000008
    beq.b   loc_089FE                               ; 089F6  6706
    move.b  #$80, $c(a6)                            ; 089F8  1d7c0080000c  direcao(b7)/costas(b4)
loc_089FE:
    lea.l   $9056(pc), a0                           ; 089FE  41fa0656  script_09056
    tst.w   $56(a6)                                 ; 08A02  4a6e0056
    bmi.b   loc_08A14                               ; 08A06  6b0c
    bne.b   loc_08A18                               ; 08A08  660e
    subi.w  #$80, d0                                ; 08A0A  04400080
    btst.b  #$8, d0                                 ; 08A0E  08000008
    beq.b   loc_08A18                               ; 08A12  6704
loc_08A14:
    lea.l   $9070(pc), a0                           ; 08A14  41fa065a  script_09070
loc_08A18:
    move.l  a0, $28(a6)                             ; 08A18  2d480028  script
loc_08A1C:
    jsr     script_simples_salvando                 ; 08A1C  4eb90000be22  Salva a posicao base e cai em $BE34.
    jmp     desenha_centro                          ; 08A22  4ef9000042c6

; --------------------------------------------------------------------------------
; Manipulador de objeto.
; Nenhuma referencia a esta rotina foi encontrada na ROM.
magia_fogo_cupula_de_lava:
    addq.w  #$1, $7e(a6)                            ; 08A28  526e007e
    cmpi.w  #$d2, $7e(a6)                           ; 08A2C  0c6e00d2007e
    bcc.w   loc_08704                               ; 08A32  6400fcd0
    jsr     restaura_posicao                        ; 08A36  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    move.w  #$80, d0                                ; 08A3C  303c0080
    cmpi.w  #$1000, $7c(a6)                         ; 08A40  0c6e1000007c
    bcc.b   loc_08A4C                               ; 08A46  6404
    move.w  #$18, d0                                ; 08A48  303c0018
loc_08A4C:
    sub.w   d0, $7c(a6)                             ; 08A4C  916e007c
    bpl.b   loc_08A56                               ; 08A50  6a04
    clr.w   $7c(a6)                                 ; 08A52  426e007c
loc_08A56:
    move.b  $7c(a6), $e(a6)                         ; 08A56  1d6e007c000e
    cmpa.w  #$d400, a6                              ; 08A5C  bcfcd400
    bne.b   loc_08A66                               ; 08A60  6604
    bsr.w   sub_08AFA                               ; 08A62  61000096
loc_08A66:
    move.w  $7e(a6), d0                             ; 08A66  302e007e
loc_08A6A:
    subi.w  #$e, d0                                 ; 08A6A  0440000e
    bcc.b   loc_08A6A                               ; 08A6E  64fa
    addi.w  #$e, d0                                 ; 08A70  0640000e
    lea.l   $90a4(pc), a0                           ; 08A74  41fa062e
    move.b  (a0, d0.w), $b(a6)                      ; 08A78  1d700000000b  paleta
    jsr     libera_paleta                           ; 08A7E  4eb90000400e  Libera a linha de paleta do objeto.
    jsr     aloca_paleta                            ; 08A84  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    jsr     script_simples_salvando                 ; 08A8A  4eb90000be22  Salva a posicao base e cai em $BE34.
    move.w  $40(a6), d0                             ; 08A90  302e0040  vel_x
    add.w   d0, $10(a6)                             ; 08A94  d16e0010  x
    lea.l   $90b2(pc), a0                           ; 08A98  41fa0618
    moveq   #$0, d0                                 ; 08A9C  7000
    move.b  $e(a6), d0                              ; 08A9E  102e000e
    move.b  (a0, d0.w), d0                          ; 08AA2  10300000
    ext.w   d0                                      ; 08AA6  4880
    add.w   d0, $18(a6)                             ; 08AA8  d16e0018  y
    jmp     desenha_lado                            ; 08AAC  4ef90000426a

; --------------------------------------------------------------------------------
; Manipulador de objeto.
; Nenhuma referencia a esta rotina foi encontrada na ROM.
magia_fogo_fumaca_da_cupula:
    addq.w  #$1, $7e(a6)                            ; 08AB2  526e007e
    cmpi.w  #$d2, $7e(a6)                           ; 08AB6  0c6e00d2007e
    bcc.w   loc_08704                               ; 08ABC  6400fc46
    jsr     restaura_posicao                        ; 08AC0  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    move.w  #$80, d0                                ; 08AC6  303c0080
    cmpi.w  #$1000, $7c(a6)                         ; 08ACA  0c6e1000007c
    bcc.b   loc_08AD6                               ; 08AD0  6404
    move.w  #$18, d0                                ; 08AD2  303c0018
loc_08AD6:
    sub.w   d0, $7c(a6)                             ; 08AD6  916e007c
    bpl.b   loc_08AE0                               ; 08ADA  6a04
    clr.w   $7c(a6)                                 ; 08ADC  426e007c
loc_08AE0:
    move.b  $7c(a6), $e(a6)                         ; 08AE0  1d6e007c000e
    jsr     script_simples_salvando                 ; 08AE6  4eb90000be22  Salva a posicao base e cai em $BE34.
    move.w  $40(a6), d0                             ; 08AEC  302e0040  vel_x
    add.w   d0, $10(a6)                             ; 08AF0  d16e0010  x
    jmp     desenha_lado                            ; 08AF4  4ef90000426a

; --------------------------------------------------------------------------------
sub_08AFA:
    lea.l   $d600.w, a5                             ; 08AFA  4bf8d600
    moveq   #$0, d6                                 ; 08AFE  7c00
    moveq   #$3, d2                                 ; 08B00  7403
loc_08B02:
    tst.w   $0(a5)                                  ; 08B02  4a6d0000
    bmi.b   loc_08B14                               ; 08B06  6b0c
    tst.w   $80(a5)                                 ; 08B08  4a6d0080
    bmi.b   loc_08B14                               ; 08B0C  6b06
    tst.w   $100(a5)                                ; 08B0E  4a6d0100
    bpl.b   loc_08B20                               ; 08B12  6a0c
loc_08B14:
    addq.w  #$1, d6                                 ; 08B14  5246
    lea.l   $180(a5), a5                            ; 08B16  4bed0180
    dbra    d2, loc_08B02                           ; 08B1A  51caffe6
    rts                                             ; 08B1E  4e75
loc_08B20:
    exg.l   a5, a6                                  ; 08B20  cb4e
    moveq   #$2, d7                                 ; 08B22  7e02
    lea.l   $90f6(pc), a2                           ; 08B24  45fa05d0
loc_08B28:
    cmpi.w  #$2, d7                                 ; 08B28  0c470002
    bne.b   loc_08B46                               ; 08B2C  6618
    jsr     aleatorio                               ; 08B2E  4eb90000465a  Gerador pseudoaleatorio.
    andi.w  #$7, d0                                 ; 08B34  02400007
    bne.w   loc_08C00                               ; 08B38  660000c6
    move.b  #$bd, d0                                ; 08B3C  103c00bd
    jsr     toca_som                                ; 08B40  4eb900003616  Poe o comando D0 na fila $EC40.
loc_08B46:
    move.w  d7, -(a7)                               ; 08B46  3f07
    movea.l (a2)+, a0                               ; 08B48  205a
    move.b  (a2)+, d7                               ; 08B4A  1e1a
    move.b  (a2)+, d6                               ; 08B4C  1c1a
    move.l  $ec14.w, d1                             ; 08B4E  2238ec14
    lea.l   $8c04(pc), a1                           ; 08B52  43fa00b0  magia_terra_pedra_a
    move.b  #$20, $7c(a6)                           ; 08B56  1d7c0020007c
    move.b  $7c(a6), $e(a6)                         ; 08B5C  1d6e007c000e
    move.b  d6, d0                                  ; 08B62  1006
    lsl.b   #$2, d0                                 ; 08B64  e508
    add.b   d0, $7c(a6)                             ; 08B66  d12e007c
    move.b  $e(a5), $7d(a6)                         ; 08B6A  1d6d000e007d
    move.w  $10(a5), d2                             ; 08B70  342d0010
    move.w  $14(a5), d3                             ; 08B74  362d0014
    move.w  $18(a5), d4                             ; 08B78  382d0018
    addq.w  #$2, d3                                 ; 08B7C  5443
    subi.w  #$44, d4                                ; 08B7E  04440044
    movem.w d2-d4, -(a7)                            ; 08B82  48a73800
    jsr     sub_07C42                               ; 08B86  4eb900007c42
    movem.w (a7)+, d2-d4/d7                         ; 08B8C  4c9f009c
    move.l  $ec14.w, d1                             ; 08B90  2238ec14
    move.l  d1, d0                                  ; 08B94  2001
    ror.w   #$4, d1                                 ; 08B96  e859
    swap    d0                                      ; 08B98  4840
    andi.w  #$1ff, d1                               ; 08B9A  024101ff
    subi.w  #$40, d1                                ; 08B9E  04410040
    andi.w  #$ff, d0                                ; 08BA2  024000ff
    subi.w  #$60, d0                                ; 08BA6  04400060
    jsr     sub_0799A                               ; 08BAA  4eb90000799a
    clr.w   $58(a6)                                 ; 08BB0  426e0058  colisao
    move.b  #$20, $c(a6)                            ; 08BB4  1d7c0020000c  direcao(b7)/costas(b4)
    tst.w   d4                                      ; 08BBA  4a44
    bpl.b   loc_08BD0                               ; 08BBC  6a12
    move.w  #$80, $58(a6)                           ; 08BBE  3d7c00800058  colisao
    lea.l   $8c16(pc), a0                           ; 08BC4  41fa0050  magia_terra_pedra_b
    move.l  a0, $2(a6)                              ; 08BC8  2d480002  manipulador
    clr.b   $c(a6)                                  ; 08BCC  422e000c  direcao(b7)/costas(b4)
loc_08BD0:
    move.w  $64(a6), d2                             ; 08BD0  342e0064  espera
    sub.w   $2c(a6), d2                             ; 08BD4  946e002c  x_base
    asl.w   #$3, d2                                 ; 08BD8  e742
    move.w  d2, $40(a6)                             ; 08BDA  3d420040  vel_x
    bmi.b   loc_08BE6                               ; 08BDE  6b06
    bset.b  #$7, $c(a6)                             ; 08BE0  08ee0007000c  direcao(b7)/costas(b4)
loc_08BE6:
    move.w  d6, d0                                  ; 08BE6  3006
    add.w   d0, d0                                  ; 08BE8  d040
    add.w   d0, d0                                  ; 08BEA  d040
    add.w   d0, $58(a6)                             ; 08BEC  d16e0058  colisao
    add.w   d0, d0                                  ; 08BF0  d040
    add.w   d0, $58(a6)                             ; 08BF2  d16e0058  colisao
    lea.l   $80(a6), a6                             ; 08BF6  4dee0080  objeto_acoplado
    addq.w  #$1, d6                                 ; 08BFA  5246
    dbra    d7, loc_08B28                           ; 08BFC  51cfff2a
loc_08C00:
    exg.l   a5, a6                                  ; 08C00  cb4e
    rts                                             ; 08C02  4e75

; --------------------------------------------------------------------------------
; Manipulador de objeto.
; Nenhuma referencia a esta rotina foi encontrada na ROM.
magia_terra_pedra_a:
    move.w  #$4, d0                                 ; 08C04  303c0004
    move.w  #$ff84, d2                              ; 08C08  343cff84
    move.w  #$0, d3                                 ; 08C0C  363c0000
    move.w  $6e(a6), d4                             ; 08C10  382e006e
    bra.b   loc_08C26                               ; 08C14  6010

; --------------------------------------------------------------------------------
; Manipulador de objeto.
magia_terra_pedra_b:
    move.w  #$4, d0                                 ; 08C16  303c0004
    move.w  #$4, d2                                 ; 08C1A  343c0004
    move.w  #$80, d3                                ; 08C1E  363c0080
    move.w  $68(a6), d4                             ; 08C22  382e0068  caixa
loc_08C26:
    jsr     sub_0796C                               ; 08C26  4eb90000796c
    blt.w   loc_08704                               ; 08C2C  6d00fad6
    bgt.w   loc_08718                               ; 08C30  6e00fae6
    addq.w  #$1, $30(a6)                            ; 08C34  526e0030  z_base
    btst.b  #$3, $0(a6)                             ; 08C38  082e00030000  flags
    bne.b   loc_08C4A                               ; 08C3E  660a
    bset.b  #$7, $22(a6)                            ; 08C40  08ee00070022  estado
    bne.w   loc_08704                               ; 08C46  6600fabc
loc_08C4A:
    tst.b   $e(a6)                                  ; 08C4A  4a2e000e
    beq.w   loc_08718                               ; 08C4E  6700fac8
    cmpi.b  #$41, $b(a6)                            ; 08C52  0c2e0041000b  paleta
    beq.b   loc_08C7E                               ; 08C58  6724
    move.b  $7c(a6), d0                             ; 08C5A  102e007c
    cmp.b   $7d(a6), d0                             ; 08C5E  b02e007d
    ble.b   loc_08C72                               ; 08C62  6f0e
    subq.b  #$1, d0                                 ; 08C64  5300
    move.b  d0, $7c(a6)                             ; 08C66  1d40007c
    cmpi.b  #$20, d0                                ; 08C6A  0c000020
    bcs.b   loc_08C72                               ; 08C6E  6502
    moveq   #$1f, d0                                ; 08C70  701f
loc_08C72:
    move.b  d0, $e(a6)                              ; 08C72  1d40000e
    jsr     script_simples_salvando                 ; 08C76  4eb90000be22  Salva a posicao base e cai em $BE34.
    bra.b   loc_08C82                               ; 08C7C  6004
loc_08C7E:
    subq.b  #$2, $e(a6)                             ; 08C7E  552e000e
loc_08C82:
    move.w  $d478.w, d0                             ; 08C82  3038d478
    add.w   d0, $18(a6)                             ; 08C86  d16e0018  y
    jmp     desenha_centro                          ; 08C8A  4ef9000042c6

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_08C90:
    bset.b  #$5, $22(a6)                            ; 08C90  08ee00050022  estado
    bset.b  #$4, $22(a6)                            ; 08C96  08ee00040022  estado
    bne.b   loc_08CB2                               ; 08C9C  6614
    lea.l   $917e(pc), a0                           ; 08C9E  41fa04de  script_0917E
    move.l  a0, $28(a6)                             ; 08CA2  2d480028  script
    clr.b   $23(a6)                                 ; 08CA6  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 08CAA  1d7c00010024  duracao_do_passo
    bra.b   loc_08CC2                               ; 08CB0  6010
loc_08CB2:
    tst.b   $23(a6)                                 ; 08CB2  4a2e0023  passo_do_script
    bne.b   loc_08CC2                               ; 08CB6  660a
    cmpi.b  #$1, $24(a6)                            ; 08CB8  0c2e00010024  duracao_do_passo
    beq.w   loc_08704                               ; 08CBE  6700fa44
loc_08CC2:
    jsr     script_simples_salvando                 ; 08CC2  4eb90000be22  Salva a posicao base e cai em $BE34.
    jmp     desenha_base_centro                     ; 08CC8  4ef9000041fa

; --------------------------------------------------------------------------------
; Manipulador de objeto.
; Nenhuma referencia a esta rotina foi encontrada na ROM.
magia_fogo_parede_de_chamas:
    addq.w  #$1, $7e(a6)                            ; 08CCE  526e007e
    cmpi.w  #$96, $7e(a6)                           ; 08CD2  0c6e0096007e
    bcc.w   loc_08704                               ; 08CD8  6400fa2a
    jsr     restaura_posicao                        ; 08CDC  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    btst.b  #$5, $22(a6)                            ; 08CE2  082e00050022  estado
    bne.b   sub_08C90                               ; 08CE8  66a6
    btst.b  #$7, $22(a6)                            ; 08CEA  082e00070022  estado
    beq.b   loc_08D0E                               ; 08CF0  671c
    move.b  $58(a6), d7                             ; 08CF2  1e2e0058  colisao
    andi.b  #$dc, d7                                ; 08CF6  020700dc
    bne.b   loc_08D28                               ; 08CFA  662c
    bclr.b  #$7, $22(a6)                            ; 08CFC  08ae00070022  estado
    move.w  #$40, $4e(a6)                           ; 08D02  3d7c0040004e
    clr.w   $4c(a6)                                 ; 08D08  426e004c  vel_y
    bra.b   loc_08D5A                               ; 08D0C  604c
loc_08D0E:
    bsr.w   sub_08E56                               ; 08D0E  61000146
    bcs.w   loc_08D88                               ; 08D12  65000074
    move.b  $58(a6), d7                             ; 08D16  1e2e0058  colisao
    andi.b  #$cc, d7                                ; 08D1A  020700cc
    beq.b   loc_08D5A                               ; 08D1E  673a
    btst.b  #$4, $58(a6)                            ; 08D20  082e00040058  colisao
    beq.b   loc_08D5A                               ; 08D26  6732
loc_08D28:
    andi.b  #$c0, d7                                ; 08D28  020700c0
    beq.b   loc_08D4A                               ; 08D2C  671c
    andi.b  #$40, d7                                ; 08D2E  02070040
    beq.b   loc_08D3C                               ; 08D32  6708
    jsr     sub_07A50                               ; 08D34  4eb900007a50
    bra.b   loc_08D42                               ; 08D3A  6006
loc_08D3C:
    jsr     sub_07A6A                               ; 08D3C  4eb900007a6a
loc_08D42:
    cmpi.b  #$b, d1                                 ; 08D42  0c01000b
    bcc.w   sub_08C90                               ; 08D46  6400ff48
loc_08D4A:
    bset.b  #$7, $22(a6)                            ; 08D4A  08ee00070022  estado
    clr.w   $4e(a6)                                 ; 08D50  426e004e
    move.w  #$fc00, $4c(a6)                         ; 08D54  3d7cfc00004c  vel_y
loc_08D5A:
    movea.l a0, a1                                  ; 08D5A  2248
    jsr     sub_07A7E                               ; 08D5C  4eb900007a7e
    move.w  d0, d3                                  ; 08D62  3600
    movea.l a1, a0                                  ; 08D64  2049
    jsr     sub_07AA4                               ; 08D66  4eb900007aa4
    sub.w   d3, d0                                  ; 08D6C  9043
    andi.l  #$ffff, d0                              ; 08D6E  02800000ffff
    divu.w  #$5, d0                                 ; 08D74  80fc0005
    move.b  $22(a6), d1                             ; 08D78  122e0022  estado
    andi.b  #$7, d1                                 ; 08D7C  02010007
loc_08D80:
    subq.b  #$1, d1                                 ; 08D80  5301
    bcs.b   loc_08DB4                               ; 08D82  6530
    add.w   d0, d3                                  ; 08D84  d640
    bra.b   loc_08D80                               ; 08D86  60f8
loc_08D88:
    bset.b  #$6, $22(a6)                            ; 08D88  08ee00060022  estado
    bne.b   loc_08DE0                               ; 08D8E  6650
    move.w  #$180, $40(a6)                          ; 08D90  3d7c01800040  vel_x
    move.w  #$c, $42(a6)                            ; 08D96  3d7c000c0042  acel_x
    move.w  #$400, $44(a6)                          ; 08D9C  3d7c04000044  alvo_vel_x
    btst.b  #$3, $22(a6)                            ; 08DA2  082e00030022  estado
    beq.b   loc_08DE0                               ; 08DA8  6736
    neg.w   $40(a6)                                 ; 08DAA  446e0040  vel_x
    neg.w   $44(a6)                                 ; 08DAE  446e0044  alvo_vel_x
    bra.b   loc_08DE0                               ; 08DB2  602c
loc_08DB4:
    addi.w  #$1000, d3                              ; 08DB4  06431000
    clr.w   $46(a6)                                 ; 08DB8  426e0046  vel_z
    move.w  #$300, d1                               ; 08DBC  323c0300
    sub.w   $14(a6), d3                             ; 08DC0  966e0014  z
    beq.b   loc_08D88                               ; 08DC4  67c2
    bcc.b   loc_08DCC                               ; 08DC6  6404
    neg.w   d1                                      ; 08DC8  4441
    neg.w   d3                                      ; 08DCA  4443
loc_08DCC:
    cmpi.w  #$2, d3                                 ; 08DCC  0c430002
    bcc.b   loc_08DDC                               ; 08DD0  640a
    add.w   $14(a6), d3                             ; 08DD2  d66e0014  z
    move.w  d3, $14(a6)                             ; 08DD6  3d430014  z
    bra.b   loc_08D88                               ; 08DDA  60ac
loc_08DDC:
    move.w  d1, $46(a6)                             ; 08DDC  3d410046  vel_z
loc_08DE0:
    btst.b  #$6, $22(a6)                            ; 08DE0  082e00060022  estado
    beq.b   loc_08E00                               ; 08DE6  6718
    tst.w   $40(a6)                                 ; 08DE8  4a6e0040  vel_x
    bne.b   loc_08E00                               ; 08DEC  6612
    move.w  #$100, $40(a6)                          ; 08DEE  3d7c01000040  vel_x
    btst.b  #$3, $22(a6)                            ; 08DF4  082e00030022  estado
    beq.b   loc_08E00                               ; 08DFA  6704
    neg.w   $40(a6)                                 ; 08DFC  446e0040  vel_x
loc_08E00:
    jsr     sub_045BE                               ; 08E00  4eb9000045be
    jsr     integra_posicao                         ; 08E06  4eb90000458e  Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    bsr.b   sub_08E56                               ; 08E0C  6148
    bcc.b   loc_08E26                               ; 08E0E  6416
    move.w  #$1320, d0                              ; 08E10  303c1320
    move.w  d0, $18(a6)                             ; 08E14  3d400018  y
    move.w  d0, $34(a6)                             ; 08E18  3d400034  y_base
    move.w  d0, $20(a6)                             ; 08E1C  3d400020
    move.w  d0, $54(a6)                             ; 08E20  3d400054  altura_do_chao
    bra.b   loc_08E2C                               ; 08E24  6006
loc_08E26:
    jsr     colisao_cenario                         ; 08E26  4eb90000c42c  Compara com o mapa de alturas.
loc_08E2C:
    jsr     script_simples_salvando                 ; 08E2C  4eb90000be22  Salva a posicao base e cai em $BE34.
    moveq   #$c, d2                                 ; 08E32  740c
    jsr     sub_07A20                               ; 08E34  4eb900007a20
    bcc.b   loc_08E46                               ; 08E3A  640a
    btst.b  #$3, $0(a6)                             ; 08E3C  082e00030000  flags
    beq.w   loc_08718                               ; 08E42  6700f8d4
loc_08E46:
    subq.b  #$1, $e(a6)                             ; 08E46  532e000e
    bcc.b   loc_08E50                               ; 08E4A  6404
    clr.b   $e(a6)                                  ; 08E4C  422e000e
loc_08E50:
    jmp     desenha_base_centro                     ; 08E50  4ef9000041fa

; --------------------------------------------------------------------------------
sub_08E56:
    move.w  $10(a6), d1                             ; 08E56  322e0010  x
    sub.w   $ed32.w, d1                             ; 08E5A  9278ed32  camera_x

; --------------------------------------------------------------------------------
sub_08E5E:
    add.w   $ed3c.w, d1                             ; 08E5E  d278ed3c
    cmpi.w  #$32a0, d1                              ; 08E62  0c4132a0
    bcs.b   loc_08E74                               ; 08E66  650c
    cmpi.w  #$3310, d1                              ; 08E68  0c413310
    bcc.b   loc_08E74                               ; 08E6C  6406
    move.w  #$1, ccr                                ; 08E6E  44fc0001
    rts                                             ; 08E72  4e75
loc_08E74:
    move.w  #$0, ccr                                ; 08E74  44fc0000
    rts                                             ; 08E78  4e75

; --------------------------------------------------------------------------------
; Manipulador de objeto.
; Nenhuma referencia a esta rotina foi encontrada na ROM.
magia_dragao_mandibula:
    addq.w  #$1, $7e(a6)                            ; 08E7A  526e007e
    cmpi.w  #$14a, $7e(a6)                          ; 08E7E  0c6e014a007e
    bcc.w   loc_08704                               ; 08E84  6400f87e
    jsr     restaura_posicao                        ; 08E88  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    cmpi.w  #$122, $7e(a6)                          ; 08E8E  0c6e0122007e
    bne.b   loc_08EAA                               ; 08E94  6614
    bset.b  #$5, $22(a6)                            ; 08E96  08ee00050022  estado
    move.w  #$40, $4e(a6)                           ; 08E9C  3d7c0040004e
    move.w  #$f800, $50(a6)                         ; 08EA2  3d7cf8000050
    bra.b   loc_08EE0                               ; 08EA8  6036
loc_08EAA:
    tst.w   $4c(a6)                                 ; 08EAA  4a6e004c  vel_y
    bne.b   loc_08EC4                               ; 08EAE  6614
    bset.b  #$7, $22(a6)                            ; 08EB0  08ee00070022  estado
    bne.b   loc_08EE0                               ; 08EB6  6628
    move.w  #$8, $4e(a6)                            ; 08EB8  3d7c0008004e
    move.w  #$ff60, $50(a6)                         ; 08EBE  3d7cff600050
loc_08EC4:
    cmpi.w  #$ff60, $4c(a6)                         ; 08EC4  0c6eff60004c  vel_y
    bne.b   loc_08EE0                               ; 08ECA  6614
    clr.w   $50(a6)                                 ; 08ECC  426e0050
    bset.b  #$6, $22(a6)                            ; 08ED0  08ee00060022  estado
    move.b  #$4f, d0                                ; 08ED6  103c004f
    jsr     toca_som                                ; 08EDA  4eb900003616  Poe o comando D0 na fila $EC40.
loc_08EE0:
    jsr     acelera_x                               ; 08EE0  4eb9000045c4  Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     sub_045EC                               ; 08EE6  4eb9000045ec
    jsr     integra_posicao                         ; 08EEC  4eb90000458e  Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    bra.w   loc_08F7C                               ; 08EF2  60000088

; --------------------------------------------------------------------------------
; Manipulador de objeto.
; Nenhuma referencia a esta rotina foi encontrada na ROM.
magia_dragao_cabeca:
    addq.w  #$1, $7e(a6)                            ; 08EF6  526e007e
    cmpi.w  #$14a, $7e(a6)                          ; 08EFA  0c6e014a007e
    bcc.w   loc_08704                               ; 08F00  6400f802
    lea.l   $d400.w, a0                             ; 08F04  41f8d400
    move.w  $2c(a0), $10(a6)                        ; 08F08  3d68002c0010  x
    move.w  $30(a0), $14(a6)                        ; 08F0E  3d6800300014  z
    move.w  $34(a0), $18(a6)                        ; 08F14  3d6800340018  y
    bra.b   loc_08F7C                               ; 08F1A  6060

; --------------------------------------------------------------------------------
; Manipulador de objeto.
; Nenhuma referencia a esta rotina foi encontrada na ROM.
magia_dragao_sopro:
    lea.l   $d400.w, a0                             ; 08F1C  41f8d400
    btst.b  #$6, $22(a0)                            ; 08F20  082800060022
    bne.b   loc_08F2A                               ; 08F26  6602
    rts                                             ; 08F28  4e75
loc_08F2A:
    move.w  $2c(a0), $10(a6)                        ; 08F2A  3d68002c0010  x
    move.w  $30(a0), $14(a6)                        ; 08F30  3d6800300014  z
    move.w  $34(a0), $18(a6)                        ; 08F36  3d6800340018  y
    tst.b   $23(a6)                                 ; 08F3C  4a2e0023  passo_do_script
    bne.b   loc_08F7C                               ; 08F40  663a
    cmpi.b  #$1, $24(a6)                            ; 08F42  0c2e00010024  duracao_do_passo
    bne.b   loc_08F7C                               ; 08F48  6632
    btst.b  #$5, $22(a0)                            ; 08F4A  082800050022
    beq.b   loc_08F66                               ; 08F50  6714
    bset.b  #$7, $46(a6)                            ; 08F52  08ee00070046  vel_z
    bne.w   loc_08704                               ; 08F58  6600f7aa
    cmpi.b  #$1, $22(a6)                            ; 08F5C  0c2e00010022  estado
    bne.b   loc_08F72                               ; 08F62  660e
    bra.b   loc_08F72                               ; 08F64  600c
loc_08F66:
    addq.w  #$1, $46(a6)                            ; 08F66  526e0046  vel_z
    cmpi.w  #$2, $46(a6)                            ; 08F6A  0c6e00020046  vel_z
    bne.b   loc_08F7C                               ; 08F70  660a
loc_08F72:
    movea.l $28(a6), a0                             ; 08F72  206e0028  script
    adda.w  -(a0), a0                               ; 08F76  d0e0
    move.l  a0, $28(a6)                             ; 08F78  2d480028  script
loc_08F7C:
    jsr     script_simples_salvando                 ; 08F7C  4eb90000be22  Salva a posicao base e cai em $BE34.
    jmp     desenha_base_centro                     ; 08F82  4ef9000041fa
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 08F88
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71   ; 08F98

script_08FA6:                    ; 08FA6  script de 4 bytes por passo, 16 passos
    ; dur   2  flags 0  dx    0  dy    0  quadro  221
    ; dur   2  flags 0  dx    0  dy    0  quadro  222
    ; dur   2  flags 0  dx    0  dy    0  quadro  223
    ; dur   2  flags 0  dx    0  dy    0  quadro  224
    ; dur   2  flags 1  dx    0  dy    0  quadro  224
    ; dur   2  flags 1  dx    0  dy    0  quadro  223
    ; dur   2  flags 1  dx    0  dy    0  quadro  222
    ; dur   2  flags 1  dx    0  dy    0  quadro  221
    ; dur   2  flags 1  dx    0  dy    0  quadro  221
    ; dur   2  flags 1  dx    0  dy    0  quadro  222
    ; dur   2  flags 1  dx    0  dy    0  quadro  223
    ; dur   2  flags 1  dx    0  dy    0  quadro  224
    ; dur   2  flags 0  dx    0  dy    0  quadro  224
    ; dur   2  flags 0  dx    0  dy    0  quadro  223
    ; dur   2  flags 0  dx    0  dy    0  quadro  222
    ; dur   2  flags 0  dx    0  dy    0  quadro  221
    dc.b    $00,$DD,$88,$00
    dc.b    $00,$DE,$88,$00
    dc.b    $00,$DF,$88,$00
    dc.b    $00,$E0,$88,$00
    dc.b    $00,$E0,$89,$00
    dc.b    $00,$DF,$89,$00
    dc.b    $00,$DE,$89,$00
    dc.b    $00,$DD,$89,$00
    dc.b    $00,$DD,$89,$00
    dc.b    $00,$DE,$89,$00
    dc.b    $00,$DF,$89,$00
    dc.b    $00,$E0,$89,$00
    dc.b    $00,$E0,$88,$00
    dc.b    $00,$DF,$88,$00
    dc.b    $00,$DE,$88,$00
    dc.b    $00,$DD,$88,$00

script_08FE6:                    ; 08FE6  script de 8 bytes por passo, 4 passos
    dc.w    4
    ; dur   4  flags 0  dx    0  dy    8  quadro   97
    ; dur   4  flags 0  dx    0  dy    8  quadro   94
    ; dur   4  flags 0  dx    0  dy    8  quadro   95
    ; dur   4  flags 0  dx    0  dy    8  quadro   96
    dc.b    $04,$00,$00,$00,$00,$08,$00,$61
    dc.b    $04,$00,$00,$00,$00,$08,$00,$5E
    dc.b    $04,$00,$00,$00,$00,$08,$00,$5F
    dc.b    $04,$00,$00,$00,$00,$08,$00,$60

script_09008:                    ; 09008  script de 8 bytes por passo, 3 passos
    dc.w    3
    ; dur   1  flags 0  dx    0  dy   10  quadro  645
    ; dur   1  flags 0  dx    0  dy   10  quadro  643
    ; dur   1  flags 0  dx    0  dy   10  quadro  644
    dc.b    $01,$00,$00,$00,$00,$0A,$02,$85
    dc.b    $01,$00,$00,$00,$00,$0A,$02,$83
    dc.b    $01,$00,$00,$00,$00,$0A,$02,$84

script_09022:                    ; 09022  script de 8 bytes por passo, 2 passos
    dc.w    2
    ; dur   2  flags 1  dx    0  dy    0  quadro  447
    ; dur   2  flags 0  dx    0  dy    0  quadro  447
    dc.b    $02,$01,$00,$00,$00,$00,$01,$BF
    dc.b    $02,$00,$00,$00,$00,$00,$01,$BF

script_09034:                    ; 09034  script de 8 bytes por passo, 4 passos
    dc.w    4
    ; dur   2  flags 1  dx    0  dy    0  quadro  449
    ; dur   2  flags 0  dx    0  dy    0  quadro  448
    ; dur   2  flags 0  dx    0  dy    0  quadro  449
    ; dur   2  flags 1  dx    0  dy    0  quadro  448
    dc.b    $02,$01,$00,$00,$00,$00,$01,$C1
    dc.b    $02,$00,$00,$00,$00,$00,$01,$C0
    dc.b    $02,$00,$00,$00,$00,$00,$01,$C1
    dc.b    $02,$01,$00,$00,$00,$00,$01,$C0

script_09056:                    ; 09056  script de 8 bytes por passo, 3 passos
    dc.w    3
    ; dur   2  flags 0  dx    0  dy    0  quadro  110
    ; dur   2  flags 0  dx    0  dy    0  quadro  108
    ; dur   2  flags 0  dx    0  dy    0  quadro  109
    dc.b    $02,$00,$00,$00,$00,$00,$00,$6E
    dc.b    $02,$00,$00,$00,$00,$00,$00,$6C
    dc.b    $02,$00,$00,$00,$00,$00,$00,$6D

script_09070:                    ; 09070  script de 8 bytes por passo, 3 passos
    dc.w    3
    ; dur   2  flags 0  dx    0  dy    0  quadro  107
    ; dur   2  flags 0  dx    0  dy    0  quadro  105
    ; dur   2  flags 0  dx    0  dy    0  quadro  106
    dc.b    $02,$00,$00,$00,$00,$00,$00,$6B
    dc.b    $02,$00,$00,$00,$00,$00,$00,$69
    dc.b    $02,$00,$00,$00,$00,$00,$00,$6A

script_0908A:                    ; 0908A  script de 8 bytes por passo, 3 passos
    dc.w    3
    ; dur   2  flags 0  dx    0  dy    0  quadro  524
    ; dur   2  flags 0  dx    0  dy    0  quadro  522
    ; dur   2  flags 0  dx    0  dy    0  quadro  523
    dc.b    $02,$00,$00,$00,$00,$00,$02,$0C
    dc.b    $02,$00,$00,$00,$00,$00,$02,$0A
    dc.b    $02,$00,$00,$00,$00,$00,$02,$0B
    dc.w    $2728,$292A,$2B2C,$2D2E,$2F30,$3132,$3334,$0001; 090A4
    dc.w    $0202,$0304,$0404,$0505,$0506,$0707,$0708,$0909; 090B4
    dc.w    $090A,$0A0A,$0B0B,$0C0C,$0C0C,$0C0D,$0D0E   ; 090C4

script_090D2:                    ; 090D2  script de 8 bytes por passo, 1 passos
    dc.w    1
    ; dur   1  flags 0  dx    0  dy  -27  quadro  518
    dc.b    $01,$00,$00,$00,$FF,$E5,$02,$06

script_090DC:                    ; 090DC  script de 8 bytes por passo, 3 passos
    dc.w    3
    ; dur   8  flags 0  dx    0  dy    0  quadro  521
    ; dur   8  flags 0  dx    0  dy    0  quadro  519
    ; dur   8  flags 0  dx    0  dy    0  quadro  520
    dc.b    $08,$00,$00,$00,$00,$00,$02,$09
    dc.b    $08,$00,$00,$00,$00,$00,$02,$07
    dc.b    $08,$00,$00,$00,$00,$00,$02,$08
    dc.w    $0000,$9108,$2400,$0000,$9122,$3501,$0000,$9134; 090F6
    dc.w    $3502                                       ; 09106

script_09108:                    ; 09108  script de 8 bytes por passo, 3 passos
    dc.w    3
    ; dur   2  flags 0  dx    0  dy    0  quadro  677
    ; dur   2  flags 0  dx    0  dy    0  quadro  675
    ; dur   2  flags 0  dx    0  dy    0  quadro  676
    dc.b    $02,$00,$00,$00,$00,$00,$02,$A5
    dc.b    $02,$00,$00,$00,$00,$00,$02,$A3
    dc.b    $02,$00,$00,$00,$00,$00,$02,$A4

script_09122:                    ; 09122  script de 8 bytes por passo, 2 passos
    dc.w    2
    ; dur   2  flags 1  dx    0  dy    0  quadro   98
    ; dur   2  flags 0  dx    0  dy    0  quadro   98
    dc.b    $02,$01,$00,$00,$00,$00,$00,$62
    dc.b    $02,$00,$00,$00,$00,$00,$00,$62

script_09134:                    ; 09134  script de 8 bytes por passo, 2 passos
    dc.w    2
    ; dur   2  flags 0  dx    0  dy    0  quadro  100
    ; dur   2  flags 0  dx    0  dy    0  quadro   99
    dc.b    $02,$00,$00,$00,$00,$00,$00,$64
    dc.b    $02,$00,$00,$00,$00,$00,$00,$63
    dc.w    $0104,$0206,$0300                           ; 09146

script_0914C:                    ; 0914C  script de 8 bytes por passo, 6 passos
    dc.w    6
    ; dur   3  flags 1  dx    0  dy    8  quadro  660
    ; dur   3  flags 1  dx    0  dy    8  quadro  659
    ; dur   3  flags 1  dx    0  dy    8  quadro  660
    ; dur   3  flags 1  dx    0  dy    8  quadro  661
    ; dur   3  flags 1  dx    0  dy    8  quadro  662
    ; dur   3  flags 1  dx    0  dy    8  quadro  661
    dc.b    $03,$01,$00,$00,$00,$08,$02,$94
    dc.b    $03,$01,$00,$00,$00,$08,$02,$93
    dc.b    $03,$01,$00,$00,$00,$08,$02,$94
    dc.b    $03,$01,$00,$00,$00,$08,$02,$95
    dc.b    $03,$01,$00,$00,$00,$08,$02,$96
    dc.b    $03,$01,$00,$00,$00,$08,$02,$95

script_0917E:                    ; 0917E  script de 8 bytes por passo, 4 passos
    dc.w    4
    ; dur   6  flags 1  dx    0  dy    8  quadro  666
    ; dur   6  flags 1  dx    0  dy    8  quadro  663
    ; dur   6  flags 1  dx    0  dy    8  quadro  664
    ; dur   6  flags 1  dx    0  dy    8  quadro  665
    dc.b    $06,$01,$00,$00,$00,$08,$02,$9A
    dc.b    $06,$01,$00,$00,$00,$08,$02,$97
    dc.b    $06,$01,$00,$00,$00,$08,$02,$98
    dc.b    $06,$01,$00,$00,$00,$08,$02,$99
    dc.w    $0000,$8E7A,$0000,$91FA,$5100,$0000,$8F1C,$0000; 091A0
    dc.w    $9206,$5201,$0000,$8F1C,$0000,$9222,$5202,$0000; 091B0
    dc.w    $8F1C,$0000,$9236,$5203,$0000,$8F1C,$0000,$9242; 091C0
    dc.w    $5204,$0000,$8EF6,$0000,$91F0,$5105,$0000,$8EF6; 091D0
    dc.w    $0000,$91E6,$5106                           ; 091E0

script_091E6:                    ; 091E6  script de 8 bytes por passo, 1 passos
    dc.w    1
    ; dur   1  flags 0  dx    0  dy    0  quadro  678
    dc.b    $01,$00,$00,$00,$00,$00,$02,$A6

script_091F0:                    ; 091F0  script de 8 bytes por passo, 1 passos
    dc.w    1
    ; dur   1  flags 0  dx  -47  dy   43  quadro  679
    dc.b    $01,$00,$FF,$D1,$00,$2B,$02,$A7

script_091FA:                    ; 091FA  script de 8 bytes por passo, 1 passos
    dc.w    1
    ; dur   1  flags 0  dx   -9  dy   86  quadro  680
    dc.b    $01,$00,$FF,$F7,$00,$56,$02,$A8
    dc.w    $004A                                       ; 09204

script_09206:                    ; 09206  script de 8 bytes por passo, 3 passos
    dc.w    3
    ; dur   4  flags 0  dx  -47  dy   86  quadro  683
    ; dur   4  flags 0  dx  -29  dy   50  quadro  681
    ; dur   4  flags 0  dx  -45  dy   86  quadro  682
    dc.b    $04,$00,$FF,$D1,$00,$56,$02,$AB
    dc.b    $04,$00,$FF,$E3,$00,$32,$02,$A9
    dc.b    $04,$00,$FF,$D3,$00,$56,$02,$AA
    dc.w    $004A                                       ; 09220

script_09222:                    ; 09222  script de 8 bytes por passo, 2 passos
    dc.w    2
    ; dur   4  flags 0  dx  -95  dy  138  quadro  684
    ; dur   8  flags 0  dx    0  dy    0  quadro    0
    dc.b    $04,$00,$FF,$A1,$00,$8A,$02,$AC
    dc.b    $08,$00,$00,$00,$00,$00,$00,$00
    dc.w    $0052                                       ; 09234

script_09236:                    ; 09236  script de 8 bytes por passo, 1 passos
    dc.w    1
    ; dur  12  flags 0  dx    0  dy    0  quadro    0
    dc.b    $0C,$00,$00,$00,$00,$00,$00,$00
    dc.w    $0062                                       ; 09240

script_09242:                    ; 09242  script de 8 bytes por passo, 1 passos
    dc.w    1
    ; dur  12  flags 0  dx    0  dy    0  quadro    0
    dc.b    $0C,$00,$00,$00,$00,$00,$00,$00
    dc.w    $0070                                       ; 0924C

script_0924E:                    ; 0924E  script de 8 bytes por passo, 3 passos
    dc.w    3
    ; dur   4  flags 0  dx  -33  dy   39  quadro  691
    ; dur   4  flags 0  dx  -38  dy   50  quadro  694
    ; dur   4  flags 0  dx  -33  dy   39  quadro  688
    dc.b    $04,$00,$FF,$DF,$00,$27,$02,$B3
    dc.b    $04,$00,$FF,$DA,$00,$32,$02,$B6
    dc.b    $04,$00,$FF,$DF,$00,$27,$02,$B0
    dc.w    $006E                                       ; 09268

script_0926A:                    ; 0926A  script de 8 bytes por passo, 3 passos
    dc.w    3
    ; dur   4  flags 0  dx  -54  dy  149  quadro  690
    ; dur   4  flags 0  dx  -69  dy  149  quadro  693
    ; dur   4  flags 0  dx  -48  dy  149  quadro  687
    dc.b    $04,$00,$FF,$CA,$00,$95,$02,$B2
    dc.b    $04,$00,$FF,$BB,$00,$95,$02,$B5
    dc.b    $04,$00,$FF,$D0,$00,$95,$02,$AF
    dc.w    $FFB2                                       ; 09284

script_09286:                    ; 09286  script de 8 bytes por passo, 3 passos
    dc.w    3
    ; dur   4  flags 0  dx -146  dy  150  quadro  689
    ; dur   4  flags 0  dx -159  dy  150  quadro  692
    ; dur   4  flags 0  dx  -98  dy  149  quadro  686
    dc.b    $04,$00,$FF,$6E,$00,$96,$02,$B1
    dc.b    $04,$00,$FF,$61,$00,$96,$02,$B4
    dc.b    $04,$00,$FF,$9E,$00,$95,$02,$AE
    dc.w    $FFA2                                       ; 092A0

script_092A2:                    ; 092A2  script de 8 bytes por passo, 3 passos
    dc.w    3
    ; dur   4  flags 0  dx    0  dy    0  quadro    0
    ; dur   4  flags 0  dx    0  dy    0  quadro    0
    ; dur   4  flags 0  dx -158  dy  149  quadro  685
    dc.b    $04,$00,$00,$00,$00,$00,$00,$00
    dc.b    $04,$00,$00,$00,$00,$00,$00,$00
    dc.b    $04,$00,$FF,$62,$00,$95,$02,$AD

script_092BC:                    ; 092BC  script de 8 bytes por passo, 3 passos
    dc.w    3
    ; dur   4  flags 0  dx  -29  dy   50  quadro  681
    ; dur   4  flags 0  dx  -47  dy   86  quadro  683
    ; dur   4  flags 0  dx  -45  dy   86  quadro  682
    dc.b    $04,$00,$FF,$E3,$00,$32,$02,$A9
    dc.b    $04,$00,$FF,$D1,$00,$56,$02,$AB
    dc.b    $04,$00,$FF,$D3,$00,$56,$02,$AA

script_092D6:                    ; 092D6  script de 8 bytes por passo, 2 passos
    dc.w    2
    ; dur   8  flags 0  dx    0  dy    0  quadro    0
    ; dur   4  flags 0  dx  -95  dy  138  quadro  684
    dc.b    $08,$00,$00,$00,$00,$00,$00,$00
    dc.b    $04,$00,$FF,$A1,$00,$8A,$02,$AC
    dc.w    $4E71,$4E71                                 ; 092E8
