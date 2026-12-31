; ====================================================================================================
; Golden Axe (Sega System 16B) - Tyris Flare montada: tres montarias
; ROM do 68000: $12134 a $14459
; A6 = objeto em execucao; campos e variaveis identificados aparecem nos comentarios.
; ====================================================================================================
    dc.w    $0000,$0168,$FFFF,$4E71,$4E71               ; 12134

; --------------------------------------------------------------------------------
sub_1213E:
    lea.l   $12190(pc), a0                          ; 1213E  41fa0050
    move.l  a0, $2(a6)                              ; 12142  2d480002  manipulador
    move.w  #$f40c, $52(a6)                         ; 12146  3d7cf40c0052
    move.b  #$23, $b(a6)                            ; 1214C  1d7c0023000b  paleta
    move.b  #$1, $24(a6)                            ; 12152  1d7c00010024  duracao_do_passo
    move.b  #$10, $73(a6)                           ; 12158  1d7c00100073  golpes_que_da
    move.b  #$30, $72(a6)                           ; 1215E  1d7c00300072  golpes_que_recebe
    bsr.w   sub_126BE                               ; 12164  61000558
    jsr     libera_paleta                           ; 12168  4eb90000400e  Libera a linha de paleta do objeto.
    jsr     aloca_paleta                            ; 1216E  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    move.l  a6, -(a7)                               ; 12174  2f0e
    lea.l   $80(a6), a6                             ; 12176  4dee0080  objeto_acoplado
    jsr     libera_paleta                           ; 1217A  4eb90000400e  Libera a linha de paleta do objeto.
    jsr     aloca_paleta                            ; 12180  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    movea.l (a7)+, a6                               ; 12186  2c5f
    moveq   #$14, d0                                ; 12188  7014
    jmp     monta_cavaleiro                         ; 1218A  4ef90000af12

; --------------------------------------------------------------------------------
sub_12190:
    tst.b   $ec9f.w                                 ; 12190  4a38ec9f  magia_em_curso
    beq.b   loc_121A4                               ; 12194  670e
    cmpi.b  #$2, $ec9f.w                            ; 12196  0c380002ec9f  magia_em_curso
    beq.b   loc_121A4                               ; 1219C  6706
    jmp     desenha_base_centro                     ; 1219E  4ef9000041fa
loc_121A4:
    jsr     restaura_posicao                        ; 121A4  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    bclr.b  #$7, $d(a6)                             ; 121AA  08ae0007000d
    movea.w $38(a6), a5                             ; 121B0  3a6e0038  registro_de_ia
    tst.b   $79(a6)                                 ; 121B4  4a2e0079  golpe_recebido
    beq.b   loc_121D0                               ; 121B8  6716
    lea.l   $128ee(pc), a0                          ; 121BA  41fa0732  tabela_de_reacoes_tyris_na_cauda
    moveq   #$0, d0                                 ; 121BE  7000
    move.b  $79(a6), d0                             ; 121C0  102e0079  golpe_recebido
    subq.w  #$1, d0                                 ; 121C4  5340
    add.w   d0, d0                                  ; 121C6  d040
    add.w   d0, d0                                  ; 121C8  d040
    movea.l (a0, d0.w), a0                          ; 121CA  20700000
    jsr     (a0)                                    ; 121CE  4e90
loc_121D0:
    btst.b  #$3, $0(a6)                             ; 121D0  082e00030000  flags
    bne.b   loc_121F4                               ; 121D6  661c
    cmpi.b  #$13, $22(a6)                           ; 121D8  0c2e00130022  estado
    beq.b   loc_121F4                               ; 121DE  6714
    cmpi.w  #$1500, $54(a6)                         ; 121E0  0c6e15000054  altura_do_chao
    bcs.b   loc_121F4                               ; 121E6  650c
    cmpi.w  #$1400, $18(a6)                         ; 121E8  0c6e14000018  y
    bcs.b   loc_121F4                               ; 121EE  6504
    bsr.w   sub_1279E                               ; 121F0  610005ac
loc_121F4:
    move.b  $1e(a5), d6                             ; 121F4  1c2d001e
    move.b  $20(a5), d7                             ; 121F8  1e2d0020
    not.b   d7                                      ; 121FC  4607
    and.b   d6, d7                                  ; 121FE  ce06
    lea.l   $1286e(pc), a0                          ; 12200  41fa066c  tabela_de_estados_tyris_na_cauda
    moveq   #$0, d0                                 ; 12204  7000
    move.b  $22(a6), d0                             ; 12206  102e0022  estado
    add.w   d0, d0                                  ; 1220A  d040
    add.w   d0, d0                                  ; 1220C  d040
    movea.l (a0, d0.w), a0                          ; 1220E  20700000
    jmp     (a0)                                    ; 12212  4ed0

; --------------------------------------------------------------------------------
sub_12214:
    btst.b  #$0, d7                                 ; 12214  08070000
    beq.b   loc_12234                               ; 12218  671a
    btst.b  #$4, $58(a6)                            ; 1221A  082e00040058  colisao
    beq.b   loc_12234                               ; 12220  6712
    tst.b   $30(a5)                                 ; 12222  4a2d0030
    beq.b   loc_12234                               ; 12226  670c
    tst.b   $ec9f.w                                 ; 12228  4a38ec9f  magia_em_curso
    bne.b   loc_12234                               ; 1222C  6606
    jmp     magia_tyris                             ; 1222E  4ef9000077be
loc_12234:
    move.w  #$1, ccr                                ; 12234  44fc0001
    rts                                             ; 12238  4e75
loc_1223A:
    move.b  #$2, $ec9f.w                            ; 1223A  11fc0002ec9f  magia_em_curso
    move.b  $ed09.w, $eca1.w                        ; 12240  11f8ed09eca1
    move.b  #$1f, $22(a6)                           ; 12246  1d7c001f0022  estado
    lea.l   $1299e(pc), a0                          ; 1224C  41fa0750  script_1299E
    bra.w   loc_12630                               ; 12250  600003de

; --------------------------------------------------------------------------------
tyris_na_cauda_estado_31:
    tst.b   $ec9f.w                                 ; 12254  4a38ec9f  magia_em_curso
    bne.w   loc_1280E                               ; 12258  660005b4
    clr.b   $30(a5)                                 ; 1225C  422d0030
    bra.w   loc_12264                               ; 12260  60000002
loc_12264:
    move.b  #$0, $22(a6)                            ; 12264  1d7c00000022  estado
    lea.l   $129e8(pc), a0                          ; 1226A  41fa077c  script_129E8
    move.l  a0, $28(a6)                             ; 1226E  2d480028  script
    clr.b   $23(a6)                                 ; 12272  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 12276  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 1227C  7000
    move.w  d0, $40(a6)                             ; 1227E  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 12282  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 12286  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 1228A  3d40004a  alvo_vel_z
    moveq   #$0, d6                                 ; 1228E  7c00
    moveq   #$0, d7                                 ; 12290  7e00

; --------------------------------------------------------------------------------
tyris_na_cauda_estado_00:
    bsr.w   sub_12214                               ; 12292  6100ff80
    bcc.w   loc_1223A                               ; 12296  6400ffa2
    btst.b  #$1, d7                                 ; 1229A  08070001
    bne.w   tyris_na_cauda_estado_29                ; 1229E  6600036e
    btst.b  #$2, d7                                 ; 122A2  08070002
    beq.b   loc_122B2                               ; 122A6  670a
    btst.b  #$4, $58(a6)                            ; 122A8  082e00040058  colisao
    bne.w   loc_124F0                               ; 122AE  66000240
loc_122B2:
    andi.w  #$f0, d6                                ; 122B2  024600f0
    bne.w   loc_122BE                               ; 122B6  66000006
    bra.w   loc_1280E                               ; 122BA  60000552
loc_122BE:
    move.b  #$1, $22(a6)                            ; 122BE  1d7c00010022  estado
    clr.b   $23(a6)                                 ; 122C4  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 122C8  1d7c00010024  duracao_do_passo

; --------------------------------------------------------------------------------
tyris_na_cauda_estado_01:
    bsr.w   sub_12214                               ; 122CE  6100ff44
    bcc.w   loc_1223A                               ; 122D2  6400ff66
    tst.b   $2d(a5)                                 ; 122D6  4a2d002d
    bne.w   loc_123D4                               ; 122DA  660000f8
    btst.b  #$1, d7                                 ; 122DE  08070001
    bne.w   tyris_na_cauda_estado_29                ; 122E2  6600032a
    btst.b  #$2, d7                                 ; 122E6  08070002
    beq.b   loc_122F6                               ; 122EA  670a
    btst.b  #$4, $58(a6)                            ; 122EC  082e00040058  colisao
    bne.w   loc_124F0                               ; 122F2  660001fc
loc_122F6:
    moveq   #$20, d0                                ; 122F6  7020
    move.w  d0, $42(a6)                             ; 122F8  3d400042  acel_x
    move.w  d0, $48(a6)                             ; 122FC  3d400048  acel_z
    andi.w  #$f0, d6                                ; 12300  024600f0
    bne.b   loc_12330                               ; 12304  662a
    subq.b  #$1, $25(a6)                            ; 12306  532e0025
    beq.w   loc_12264                               ; 1230A  6700ff58
    moveq   #$0, d0                                 ; 1230E  7000
    move.w  d0, $44(a6)                             ; 12310  3d400044  alvo_vel_x
    move.w  d0, $4a(a6)                             ; 12314  3d40004a  alvo_vel_z
    tst.w   $40(a6)                                 ; 12318  4a6e0040  vel_x
    bne.w   loc_1280E                               ; 1231C  660004f0
    tst.w   $46(a6)                                 ; 12320  4a6e0046  vel_z
    bne.w   loc_1280E                               ; 12324  660004e8
    addq.b  #$1, $24(a6)                            ; 12328  522e0024  duracao_do_passo
    bra.w   loc_1280E                               ; 1232C  600004e0
loc_12330:
    move.b  #$3c, $25(a6)                           ; 12330  1d7c003c0025
    move.b  d6, d0                                  ; 12336  1006
    andi.b  #$c0, d0                                ; 12338  020000c0
    beq.b   loc_12374                               ; 1233C  6736
    move.b  d6, d0                                  ; 1233E  1006
    andi.b  #$30, d0                                ; 12340  02000030
    beq.b   loc_12396                               ; 12344  6750
    moveq   #$16, d0                                ; 12346  7016
    move.w  d0, $42(a6)                             ; 12348  3d400042  acel_x
    move.w  d0, $48(a6)                             ; 1234C  3d400048  acel_z
    move.w  #$fef0, $44(a6)                         ; 12350  3d7cfef00044  alvo_vel_x
    move.w  #$110, $4a(a6)                          ; 12356  3d7c0110004a  alvo_vel_z
    bset.b  #$4, $c(a6)                             ; 1235C  08ee0004000c  direcao(b7)/costas(b4)
    btst.b  #$4, d6                                 ; 12362  08060004
    bne.b   loc_123A6                               ; 12366  663e
    neg.w   $4a(a6)                                 ; 12368  446e004a  alvo_vel_z
    bclr.b  #$4, $c(a6)                             ; 1236C  08ae0004000c  direcao(b7)/costas(b4)
    bra.b   loc_123A6                               ; 12372  6032
loc_12374:
    clr.w   $44(a6)                                 ; 12374  426e0044  alvo_vel_x
    move.w  #$180, $4a(a6)                          ; 12378  3d7c0180004a  alvo_vel_z
    bset.b  #$4, $c(a6)                             ; 1237E  08ee0004000c  direcao(b7)/costas(b4)
    btst.b  #$4, d6                                 ; 12384  08060004
    bne.b   loc_123BC                               ; 12388  6632
    neg.w   $4a(a6)                                 ; 1238A  446e004a  alvo_vel_z
    bclr.b  #$4, $c(a6)                             ; 1238E  08ae0004000c  direcao(b7)/costas(b4)
    bra.b   loc_123BC                               ; 12394  6026
loc_12396:
    bset.b  #$4, $c(a6)                             ; 12396  08ee0004000c  direcao(b7)/costas(b4)
    clr.w   $4a(a6)                                 ; 1239C  426e004a  alvo_vel_z
    move.w  #$fe80, $44(a6)                         ; 123A0  3d7cfe800044  alvo_vel_x
loc_123A6:
    bset.b  #$7, $c(a6)                             ; 123A6  08ee0007000c  direcao(b7)/costas(b4)
    btst.b  #$7, d6                                 ; 123AC  08060007
    bne.b   loc_123BC                               ; 123B0  660a
    neg.w   $44(a6)                                 ; 123B2  446e0044  alvo_vel_x
    bclr.b  #$7, $c(a6)                             ; 123B6  08ae0007000c  direcao(b7)/costas(b4)
loc_123BC:
    lea.l   $12a02(pc), a0                          ; 123BC  41fa0644  script_12A02
    btst.b  #$4, $c(a6)                             ; 123C0  082e0004000c  direcao(b7)/costas(b4)
    bne.b   loc_123CC                               ; 123C6  6604
    lea.l   $12a96(pc), a0                          ; 123C8  41fa06cc  script_12A96
loc_123CC:
    move.l  a0, $28(a6)                             ; 123CC  2d480028  script
    bra.w   loc_1280E                               ; 123D0  6000043c
loc_123D4:
    move.b  #$2, $22(a6)                            ; 123D4  1d7c00020022  estado
    moveq   #$0, d0                                 ; 123DA  7000
    move.w  d0, $46(a6)                             ; 123DC  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 123E0  3d40004a  alvo_vel_z
    move.b  d0, $23(a6)                             ; 123E4  1d400023  passo_do_script
    move.b  #$1, $24(a6)                            ; 123E8  1d7c00010024  duracao_do_passo
    lea.l   $12b2a(pc), a0                          ; 123EE  41fa073a  script_12B2A
    move.l  a0, $28(a6)                             ; 123F2  2d480028  script

; --------------------------------------------------------------------------------
tyris_na_cauda_estado_02:
    bsr.w   sub_12214                               ; 123F6  6100fe1c
    bcc.w   loc_1223A                               ; 123FA  6400fe3e
    btst.b  #$1, d7                                 ; 123FE  08070001
    bne.w   loc_12476                               ; 12402  66000072
    btst.b  #$2, d7                                 ; 12406  08070002
    beq.b   loc_12428                               ; 1240A  671c
    btst.b  #$4, $58(a6)                            ; 1240C  082e00040058  colisao
    beq.b   loc_12428                               ; 12412  6714
    move.w  #$100, d0                               ; 12414  303c0100
    tst.w   $40(a6)                                 ; 12418  4a6e0040  vel_x
    bpl.b   loc_12420                               ; 1241C  6a02
    neg.w   d0                                      ; 1241E  4440
loc_12420:
    move.w  d0, $40(a6)                             ; 12420  3d400040  vel_x
    bra.w   loc_124E8                               ; 12424  600000c2
loc_12428:
    move.b  $58(a6), d0                             ; 12428  102e0058  colisao
    andi.w  #$c0, d0                                ; 1242C  024000c0
    bne.w   loc_12264                               ; 12430  6600fe32
    andi.w  #$f0, d6                                ; 12434  024600f0
    move.w  #$80, $42(a6)                           ; 12438  3d7c00800042  acel_x
    cmpi.w  #$80, d6                                ; 1243E  0c460080
    beq.b   loc_12466                               ; 12442  6722
    cmpi.w  #$40, d6                                ; 12444  0c460040
    beq.b   loc_12456                               ; 12448  670c
    lea.l   $12a02(pc), a0                          ; 1244A  41fa05b6  script_12A02
    move.l  a0, $28(a6)                             ; 1244E  2d480028  script
    bra.w   loc_122BE                               ; 12452  6000fe6a
loc_12456:
    bclr.b  #$7, $c(a6)                             ; 12456  08ae0007000c  direcao(b7)/costas(b4)
    move.w  #$400, $44(a6)                          ; 1245C  3d7c04000044  alvo_vel_x
    bra.w   loc_1280E                               ; 12462  600003aa
loc_12466:
    bset.b  #$7, $c(a6)                             ; 12466  08ee0007000c  direcao(b7)/costas(b4)
    move.w  #$fc00, $44(a6)                         ; 1246C  3d7cfc000044  alvo_vel_x
    bra.w   loc_1280E                               ; 12472  6000039a
loc_12476:
    move.b  #$3, $22(a6)                            ; 12476  1d7c00030022  estado
    move.w  #$fd00, $4c(a6)                         ; 1247C  3d7cfd00004c  vel_y
    clr.b   $23(a6)                                 ; 12482  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 12486  1d7c00010024  duracao_do_passo
    lea.l   $12bee(pc), a0                          ; 1248C  41fa0760  script_12BEE
    move.l  a0, $28(a6)                             ; 12490  2d480028  script
    bclr.b  #$4, $58(a6)                            ; 12494  08ae00040058  colisao
    clr.b   $25(a6)                                 ; 1249A  422e0025

; --------------------------------------------------------------------------------
tyris_na_cauda_estado_03:
    btst.b  #$4, $58(a6)                            ; 1249E  082e00040058  colisao
    bne.b   loc_124D0                               ; 124A4  662a
    tst.b   $25(a6)                                 ; 124A6  4a2e0025
    bne.b   loc_124C4                               ; 124AA  6618
    move.b  $58(a6), d0                             ; 124AC  102e0058  colisao
    andi.w  #$c0, d0                                ; 124B0  024000c0
    bne.b   loc_124C4                               ; 124B4  660e
    moveq   #$1, d5                                 ; 124B6  7a01
    move.l  a5, -(a7)                               ; 124B8  2f0d
    moveq   #$0, d0                                 ; 124BA  7000
    movea.l (a7)+, a5                               ; 124BC  2a5f
    tst.b   d0                                      ; 124BE  4a00
    beq.w   loc_1280E                               ; 124C0  6700034c
loc_124C4:
    clr.w   $40(a6)                                 ; 124C4  426e0040  vel_x
    clr.w   $44(a6)                                 ; 124C8  426e0044  alvo_vel_x
    bra.w   loc_1280E                               ; 124CC  60000340
loc_124D0:
    move.b  #$80, d6                                ; 124D0  1c3c0080
    moveq   #$0, d7                                 ; 124D4  7e00
    btst.b  #$7, $c(a6)                             ; 124D6  082e0007000c  direcao(b7)/costas(b4)
    bne.w   loc_122BE                               ; 124DC  6600fde0
    move.b  #$40, d6                                ; 124E0  1c3c0040
    bra.w   loc_122BE                               ; 124E4  6000fdd8
loc_124E8:
    move.b  #$5, $22(a6)                            ; 124E8  1d7c00050022  estado
    bra.b   loc_124F6                               ; 124EE  6006
loc_124F0:
    move.b  #$4, $22(a6)                            ; 124F0  1d7c00040022  estado
loc_124F6:
    lea.l   $12c18(pc), a0                          ; 124F6  41fa0720  script_12C18
    move.l  a0, $28(a6)                             ; 124FA  2d480028  script
    move.b  #$7, $24(a6)                            ; 124FE  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 12504  7000
    move.b  d0, $23(a6)                             ; 12506  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 1250A  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 1250E  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 12512  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 12516  3d400046  vel_z
    move.w  d0, $48(a6)                             ; 1251A  3d400048  acel_z
    move.w  d0, $4a(a6)                             ; 1251E  3d40004a  alvo_vel_z
    bclr.b  #$4, $58(a6)                            ; 12522  08ae00040058  colisao

; --------------------------------------------------------------------------------
tyris_na_cauda_estado_04:
    cmpi.b  #$1, $23(a6)                            ; 12528  0c2e00010023  passo_do_script
    bcs.w   loc_1280E                               ; 1252E  650002de
    bne.b   loc_1257E                               ; 12532  664a
    cmpi.b  #$1, $24(a6)                            ; 12534  0c2e00010024  duracao_do_passo
    bne.w   loc_1280E                               ; 1253A  660002d2
    move.w  #$fa00, d0                              ; 1253E  303cfa00
    cmpi.b  #$4, $22(a6)                            ; 12542  0c2e00040022  estado
    beq.b   loc_1254E                               ; 12548  6704
    move.w  #$f800, d0                              ; 1254A  303cf800
loc_1254E:
    move.w  d0, $4c(a6)                             ; 1254E  3d40004c  vel_y
    andi.w  #$c0, d6                                ; 12552  024600c0
    beq.w   loc_1280E                               ; 12556  670002b6
    move.w  #$ff00, d1                              ; 1255A  323cff00
    bset.b  #$7, $c(a6)                             ; 1255E  08ee0007000c  direcao(b7)/costas(b4)
    btst.b  #$7, d6                                 ; 12564  08060007
    bne.b   loc_12572                               ; 12568  6608
    bclr.b  #$7, $c(a6)                             ; 1256A  08ae0007000c  direcao(b7)/costas(b4)
    neg.w   d1                                      ; 12570  4441
loc_12572:
    move.w  d1, $40(a6)                             ; 12572  3d410040  vel_x
    move.w  d1, $44(a6)                             ; 12576  3d410044  alvo_vel_x
    bra.w   loc_1280E                               ; 1257A  60000292
loc_1257E:
    btst.b  #$4, $58(a6)                            ; 1257E  082e00040058  colisao
    bne.b   loc_125D0                               ; 12584  664a
    move.b  #$ff, $24(a6)                           ; 12586  1d7c00ff0024  duracao_do_passo
    move.b  #$2, $23(a6)                            ; 1258C  1d7c00020023  passo_do_script
    tst.b   $4c(a6)                                 ; 12592  4a2e004c  vel_y
    bmi.b   loc_1259E                               ; 12596  6b06
    move.b  #$3, $23(a6)                            ; 12598  1d7c00030023  passo_do_script
loc_1259E:
    clr.w   $44(a6)                                 ; 1259E  426e0044  alvo_vel_x
    move.w  #$10, $42(a6)                           ; 125A2  3d7c00100042  acel_x
    andi.w  #$c0, d6                                ; 125A8  024600c0
    beq.w   loc_1280E                               ; 125AC  67000260
    move.w  #$ff00, d1                              ; 125B0  323cff00
    bset.b  #$7, $c(a6)                             ; 125B4  08ee0007000c  direcao(b7)/costas(b4)
    btst.b  #$7, d6                                 ; 125BA  08060007
    bne.b   loc_125C8                               ; 125BE  6608
    bclr.b  #$7, $c(a6)                             ; 125C0  08ae0007000c  direcao(b7)/costas(b4)
    neg.w   d1                                      ; 125C6  4441
loc_125C8:
    move.w  d1, $44(a6)                             ; 125C8  3d410044  alvo_vel_x
    bra.w   loc_1280E                               ; 125CC  60000240
loc_125D0:
    cmpi.b  #$4, $23(a6)                            ; 125D0  0c2e00040023  passo_do_script
    beq.b   loc_12600                               ; 125D6  6728
    move.b  #$4, $22(a6)                            ; 125D8  1d7c00040022  estado
    lea.l   $12c18(pc), a0                          ; 125DE  41fa0638  script_12C18
    move.l  a0, $28(a6)                             ; 125E2  2d480028  script
    move.b  #$4, $23(a6)                            ; 125E6  1d7c00040023  passo_do_script
    move.b  #$7, $24(a6)                            ; 125EC  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 125F2  7000
    move.w  d0, $40(a6)                             ; 125F4  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 125F8  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 125FC  3d400044  alvo_vel_x
loc_12600:
    cmpi.b  #$1, $24(a6)                            ; 12600  0c2e00010024  duracao_do_passo
    beq.w   loc_12264                               ; 12606  6700fc5c
    bra.w   loc_1280E                               ; 1260A  60000202

; --------------------------------------------------------------------------------
tyris_na_cauda_estado_29:
    lea.l   $1291e(pc), a1                          ; 1260E  43fa030e  tabela_de_alcance_dos_golpes_tyris_na_cauda
    jsr     jogador_escolhe_ataque                  ; 12612  4eb90000a98e  Jogador: testa os inimigos e escolhe o golpe conforme distancia e estado do alvo.
    lea.l   $1293a(pc), a0                          ; 12618  41fa0320  tabela_de_golpes_tyris_na_cauda
    add.w   d3, d3                                  ; 1261C  d643
    add.w   d3, d3                                  ; 1261E  d643
    movea.l (a0, d3.w), a0                          ; 12620  20703000
    jmp     (a0)                                    ; 12624  4ed0

; --------------------------------------------------------------------------------
tyris_na_cauda_golpe_0:
    move.b  #$16, $22(a6)                           ; 12626  1d7c00160022  estado
    lea.l   $12b74(pc), a0                          ; 1262C  41fa0546  script_12B74
loc_12630:
    move.l  a0, $28(a6)                             ; 12630  2d480028  script
    move.b  #$1, $24(a6)                            ; 12634  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 1263A  7000
    move.b  d0, $23(a6)                             ; 1263C  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 12640  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 12644  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 12648  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 1264C  3d400046  vel_z
    move.w  d0, $48(a6)                             ; 12650  3d400048  acel_z
    move.w  d0, $4a(a6)                             ; 12654  3d40004a  alvo_vel_z
    moveq   #$a2, d0                                ; 12658  70a2
    jsr     toca_som                                ; 1265A  4eb900003616  Poe o comando D0 na fila $EC40.

; --------------------------------------------------------------------------------
tyris_na_cauda_estado_20:
    tst.b   $23(a6)                                 ; 12660  4a2e0023  passo_do_script
    bne.b   loc_126A0                               ; 12664  663a
    cmpi.b  #$2, $24(a6)                            ; 12666  0c2e00020024  duracao_do_passo
    bcs.w   loc_1280E                               ; 1266C  650001a0
    beq.w   loc_12264                               ; 12670  6700fbf2
    bsr.w   sub_12214                               ; 12674  6100fb9e
    bcc.w   loc_1223A                               ; 12678  6400fbc0
    btst.b  #$1, d7                                 ; 1267C  08070001
    bne.w   tyris_na_cauda_estado_29                ; 12680  6600ff8c
    btst.b  #$2, d7                                 ; 12684  08070002
    beq.b   loc_12694                               ; 12688  670a
    btst.b  #$4, $58(a6)                            ; 1268A  082e00040058  colisao
    bne.w   loc_124F0                               ; 12690  6600fe5e
loc_12694:
    andi.w  #$f0, d6                                ; 12694  024600f0
    bne.w   loc_122BE                               ; 12698  6600fc24
    bra.w   loc_1280E                               ; 1269C  60000170
loc_126A0:
    cmpi.b  #$6, $23(a6)                            ; 126A0  0c2e00060023  passo_do_script
    bne.w   loc_1280E                               ; 126A6  66000166
    cmpi.b  #$2, $24(a6)                            ; 126AA  0c2e00020024  duracao_do_passo
    bcc.w   loc_1280E                               ; 126B0  6400015c
    bchg.b  #$7, $c(a6)                             ; 126B4  086e0007000c  direcao(b7)/costas(b4)
    bra.w   loc_1280E                               ; 126BA  60000152

; --------------------------------------------------------------------------------
sub_126BE:
    move.b  #$b, $22(a6)                            ; 126BE  1d7c000b0022  estado
    lea.l   $12d2c(pc), a0                          ; 126C4  41fa0666  script_12D2C
    move.b  #$ff, $79(a6)                           ; 126C8  1d7c00ff0079  golpe_recebido
    clr.b   $7a(a6)                                 ; 126CE  422e007a
    bra.b   loc_126F8                               ; 126D2  6024

; --------------------------------------------------------------------------------
tyris_na_cauda_reacao_00:
    moveq   #$95, d0                                ; 126D4  7095
    jsr     toca_som                                ; 126D6  4eb900003616  Poe o comando D0 na fila $EC40.
    jsr     sub_2B1B0                               ; 126DC  4eb90002b1b0
    jmp     sub_10C32                               ; 126E2  4ef900010c32

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_126E8:
    move.b  #$6, $22(a6)                            ; 126E8  1d7c00060022  estado
    lea.l   $12cc2(pc), a0                          ; 126EE  41fa05d2  script_12CC2
    move.b  #$ff, $79(a6)                           ; 126F2  1d7c00ff0079  golpe_recebido
loc_126F8:
    move.b  $79(a6), $7b(a6)                        ; 126F8  1d6e0079007b  golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                 ; 126FE  422e0079  golpe_recebido
    move.l  a0, $28(a6)                             ; 12702  2d480028  script
    clr.b   $23(a6)                                 ; 12706  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 1270A  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 12710  7000
    move.w  d0, $40(a6)                             ; 12712  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 12716  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 1271A  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 1271E  3d40004a  alvo_vel_z
    move.b  $7a(a6), d0                             ; 12722  102e007a
    jmp     desconta_energia                        ; 12726  4ef90000c726

; --------------------------------------------------------------------------------
tyris_na_cauda_estado_06:
    tst.b   $23(a6)                                 ; 1272C  4a2e0023  passo_do_script
    bne.w   loc_1280E                               ; 12730  660000dc
    cmpi.b  #$2, $24(a6)                            ; 12734  0c2e00020024  duracao_do_passo
    bne.w   loc_1280E                               ; 1273A  660000d2
    clr.b   $7b(a6)                                 ; 1273E  422e007b  vulnerabilidade
    bra.w   loc_12264                               ; 12742  6000fb20

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_12746:
    tst.b   $70(a6)                                 ; 12746  4a2e0070  energia
    beq.w   sub_1279E                               ; 1274A  67000052
    move.b  #$ff, $7b(a6)                           ; 1274E  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 12754  422e0079  golpe_recebido
    move.b  #$12, $22(a6)                           ; 12758  1d7c00120022  estado
    lea.l   $12d76(pc), a0                          ; 1275E  41fa0616  script_12D76
    move.l  a0, $28(a6)                             ; 12762  2d480028  script
    clr.b   $23(a6)                                 ; 12766  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 1276A  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 12770  7000
    move.w  d0, $40(a6)                             ; 12772  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 12776  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 1277A  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 1277E  3d40004a  alvo_vel_z
    rts                                             ; 12782  4e75

; --------------------------------------------------------------------------------
tyris_na_cauda_estado_18:
    tst.b   $23(a6)                                 ; 12784  4a2e0023  passo_do_script
    bne.w   loc_1280E                               ; 12788  66000084
    cmpi.b  #$2, $24(a6)                            ; 1278C  0c2e00020024  duracao_do_passo
    bne.w   loc_1280E                               ; 12792  6600007a
    clr.b   $7b(a6)                                 ; 12796  422e007b  vulnerabilidade
    bra.w   loc_12264                               ; 1279A  6000fac8

; --------------------------------------------------------------------------------
sub_1279E:
    jsr     sub_0A824                               ; 1279E  4eb90000a824
    clr.b   $70(a6)                                 ; 127A4  422e0070  energia
    move.b  #$ff, $7b(a6)                           ; 127A8  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 127AE  422e0079  golpe_recebido
    move.b  #$13, $22(a6)                           ; 127B2  1d7c00130022  estado
    lea.l   $12d76(pc), a0                          ; 127B8  41fa05bc  script_12D76
    move.l  a0, $28(a6)                             ; 127BC  2d480028  script
    clr.b   $23(a6)                                 ; 127C0  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 127C4  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 127CA  7000
    move.w  d0, $40(a6)                             ; 127CC  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 127D0  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 127D4  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 127D8  3d40004a  alvo_vel_z
    rts                                             ; 127DC  4e75

; --------------------------------------------------------------------------------
tyris_na_cauda_estado_19:
    tst.b   $23(a6)                                 ; 127DE  4a2e0023  passo_do_script
    bne.w   loc_1280E                               ; 127E2  6600002a
    cmpi.b  #$2, $24(a6)                            ; 127E6  0c2e00020024  duracao_do_passo
    bne.w   loc_1280E                               ; 127EC  66000020
    jsr     libera_paleta                           ; 127F0  4eb90000400e  Libera a linha de paleta do objeto.
    clr.b   $7b(a6)                                 ; 127F6  422e007b  vulnerabilidade
    movea.w $1c(a5), a0                             ; 127FA  306d001c
    bset.b  #$5, (a0)                               ; 127FE  08d00005
    jsr     oculta_sprite                           ; 12802  4eb900004400  Marca o registro de sprite como escondido.
    clr.w   $0(a6)                                  ; 12808  426e0000  flags
    rts                                             ; 1280C  4e75
loc_1280E:
    jsr     acelera_x                               ; 1280E  4eb9000045c4  Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z                               ; 12814  4eb9000045d8  Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade                               ; 1281A  4eb900004626  Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao                         ; 12820  4eb90000458e  Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     sub_0AF7A                               ; 12826  4eb90000af7a
    jsr     colisao_cenario                         ; 1282C  4eb90000c42c  Compara com o mapa de alturas.
    jsr     script_com_caixa_salvando               ; 12832  4eb90000bd54  Salva a posicao base e cai em $BD66.
    jsr     aplica_golpe                            ; 12838  4eb90000ad26  Colisao golpe contra corpo; escreve +$79 no alvo.
    tst.b   d0                                      ; 1283E  4a00
    beq.b   loc_12850                               ; 12840  670e
    cmpi.b  #$3, $22(a6)                            ; 12842  0c2e00030022  estado
    bne.b   loc_12850                               ; 12848  6606
    move.b  #$1, $25(a6)                            ; 1284A  1d7c00010025
loc_12850:
    jmp     desenha_base_centro                     ; 12850  4ef9000041fa
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 12856
    dc.w    $4E71,$4E71,$4E71,$4E71                     ; 12866

tabela_de_estados_tyris_na_cauda:            ; 1286E
    dc.l    tyris_na_cauda_estado_00                    ; [00] $12292
    dc.l    tyris_na_cauda_estado_01                    ; [01] $122CE
    dc.l    tyris_na_cauda_estado_02                    ; [02] $123F6
    dc.l    tyris_na_cauda_estado_03                    ; [03] $1249E
    dc.l    tyris_na_cauda_estado_04                    ; [04] $12528
    dc.l    tyris_na_cauda_estado_04                    ; [05] $12528
    dc.l    tyris_na_cauda_estado_06                    ; [06] $1272C
    dc.l    tyris_na_cauda_estado_06                    ; [07] $1272C
    dc.l    tyris_na_cauda_estado_06                    ; [08] $1272C
    dc.l    tyris_na_cauda_estado_06                    ; [09] $1272C
    dc.l    tyris_na_cauda_estado_06                    ; [10] $1272C
    dc.l    tyris_na_cauda_estado_06                    ; [11] $1272C
    dc.l    tyris_na_cauda_estado_06                    ; [12] $1272C
    dc.l    tyris_na_cauda_estado_06                    ; [13] $1272C
    dc.l    tyris_na_cauda_estado_06                    ; [14] $1272C
    dc.l    tyris_na_cauda_estado_06                    ; [15] $1272C
    dc.l    tyris_na_cauda_estado_06                    ; [16] $1272C
    dc.l    tyris_na_cauda_estado_06                    ; [17] $1272C
    dc.l    tyris_na_cauda_estado_18                    ; [18] $12784
    dc.l    tyris_na_cauda_estado_19                    ; [19] $127DE
    dc.l    tyris_na_cauda_estado_20                    ; [20] $12660
    dc.l    tyris_na_cauda_estado_20                    ; [21] $12660
    dc.l    tyris_na_cauda_estado_20                    ; [22] $12660
    dc.l    tyris_na_cauda_estado_20                    ; [23] $12660
    dc.l    tyris_na_cauda_estado_20                    ; [24] $12660
    dc.l    tyris_na_cauda_estado_20                    ; [25] $12660
    dc.l    tyris_na_cauda_estado_20                    ; [26] $12660
    dc.l    tyris_na_cauda_estado_20                    ; [27] $12660
    dc.l    tyris_na_cauda_estado_20                    ; [28] $12660
    dc.l    tyris_na_cauda_estado_29                    ; [29] $1260E
    dc.l    tyris_na_cauda_estado_29                    ; [30] $1260E
    dc.l    tyris_na_cauda_estado_31                    ; [31] $12254

tabela_de_reacoes_tyris_na_cauda:            ; 128EE
    dc.l    tyris_na_cauda_reacao_00                    ; [00] $126D4
    dc.l    tyris_na_cauda_reacao_00                    ; [01] $126D4
    dc.l    tyris_na_cauda_reacao_00                    ; [02] $126D4
    dc.l    tyris_na_cauda_reacao_00                    ; [03] $126D4
    dc.l    tyris_na_cauda_reacao_00                    ; [04] $126D4
    dc.l    tyris_na_cauda_reacao_00                    ; [05] $126D4
    dc.l    tyris_na_cauda_reacao_00                    ; [06] $126D4
    dc.l    tyris_na_cauda_reacao_00                    ; [07] $126D4
    dc.l    tyris_na_cauda_reacao_00                    ; [08] $126D4
    dc.l    tyris_na_cauda_reacao_00                    ; [09] $126D4
    dc.l    tyris_na_cauda_reacao_00                    ; [10] $126D4
    dc.l    tyris_na_cauda_reacao_00                    ; [11] $126D4
tabela_de_alcance_dos_golpes_tyris_na_cauda:            ; 1291E
    dc.l    script_12B74                                ; [00] $12B74
    dc.l    script_12B74                                ; [01] $12B74
    dc.l    script_12B74                                ; [02] $12B74
    dc.l    script_12B74                                ; [03] $12B74
    dc.l    script_12B74                                ; [04] $12B74
    dc.l    script_12B74                                ; [05] $12B74
    dc.l    script_12B74                                ; [06] $12B74
tabela_de_golpes_tyris_na_cauda:            ; 1293A
    dc.l    tyris_na_cauda_golpe_0                      ; [00] $12626
    dc.l    tyris_na_cauda_golpe_0                      ; [01] $12626
    dc.l    tyris_na_cauda_golpe_0                      ; [02] $12626
    dc.l    tyris_na_cauda_golpe_0                      ; [03] $12626
    dc.l    tyris_na_cauda_golpe_0                      ; [04] $12626
    dc.l    tyris_na_cauda_golpe_0                      ; [05] $12626
    dc.l    tyris_na_cauda_golpe_0                      ; [06] $12626
    dc.w    $0000,$0000,$0100,$0000,$FF00,$0000,$0000,$0000; 12956
    dc.w    $0000,$FF00,$00B5,$FF4B,$FF4B,$FF4B,$0000,$0000; 12966
    dc.w    $0000,$0100,$00B5,$00B5,$FF4B,$00B5,$0000,$0000; 12976
    dc.w    $0000,$0000,$0000,$0000,$0000,$0000,$0000,$0000; 12986
    dc.w    $0000,$00FF,$0000,$0000                     ; 12996

script_1299E:                    ; 1299E  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur 255  flags 1  dx   -4  dy    0  quadro  203   caixa [4, 4, 40, 40]
    ; dur   6  flags 1  dx   -4  dy    0  quadro  203   caixa [4, 4, 40, 40]
    ; dur 255  flags 1  dx   -4  dy    0  quadro  203   caixa [4, 4, 40, 40]
    ; dur 255  flags 1  dx   -4  dy    0  quadro  203   caixa [4, 4, 40, 40]
    dc.b    $FF,$01,$FF,$FC,$00,$00,$04,$04,$28,$28,$00,$CB
    dc.b    $06,$01,$FF,$FC,$00,$00,$04,$04,$28,$28,$00,$CB
    dc.b    $FF,$01,$FF,$FC,$00,$00,$04,$04,$28,$28,$00,$CB
    dc.b    $FF,$01,$FF,$FC,$00,$00,$04,$04,$28,$28,$00,$CB
    dc.w    $8342,$FA00,$8341,$0000,$8342,$FA00,$8342,$FA00; 129D0
    dc.w    $0000,$00FF,$0000,$0000                     ; 129E0

script_129E8:                    ; 129E8  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur   1  flags 1  dx   -8  dy    0  quadro  191   caixa [-4, 20, -60, 0]
    dc.b    $01,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$BF
    dc.w    $8186,$10F0,$0000,$00FF,$0000,$0000         ; 129F6

script_12A02:                    ; 12A02  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   6  flags 1  dx  -10  dy    6  quadro  181   caixa [-2, 22, -66, -6]
    ; dur   6  flags 1  dx   -7  dy    5  quadro  182   caixa [-5, 19, -65, -5]
    ; dur   6  flags 1  dx   -6  dy    2  quadro  183   caixa [-6, 18, -62, -2]
    ; dur   6  flags 1  dx   -7  dy    0  quadro  184   caixa [-5, 19, -60, 0]
    dc.b    $06,$01,$FF,$F6,$00,$06,$FE,$16,$BE,$FA,$00,$B5
    dc.b    $06,$01,$FF,$F9,$00,$05,$FB,$13,$BF,$FB,$00,$B6
    dc.b    $06,$01,$FF,$FA,$00,$02,$FA,$12,$C2,$FE,$00,$B7
    dc.b    $06,$01,$FF,$F9,$00,$00,$FB,$13,$C4,$00,$00,$B8
    dc.w    $8184,$0CF2,$8184,$0AF4,$8184,$0AF7,$8184,$0AF9; 12A34
    dc.w    $0000,$00FF,$0000,$0000                     ; 12A44

script_12A4C:                    ; 12A4C  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   6  flags 1  dx   -7  dy    0  quadro  184   caixa [-5, 19, -60, 0]
    ; dur   6  flags 1  dx   -6  dy    2  quadro  183   caixa [-6, 18, -62, -2]
    ; dur   6  flags 1  dx   -7  dy    5  quadro  182   caixa [-5, 19, -65, -5]
    ; dur   6  flags 1  dx  -10  dy    6  quadro  181   caixa [-2, 22, -66, -6]
    dc.b    $06,$01,$FF,$F9,$00,$00,$FB,$13,$C4,$00,$00,$B8
    dc.b    $06,$01,$FF,$FA,$00,$02,$FA,$12,$C2,$FE,$00,$B7
    dc.b    $06,$01,$FF,$F9,$00,$05,$FB,$13,$BF,$FB,$00,$B6
    dc.b    $06,$01,$FF,$F6,$00,$06,$FE,$16,$BE,$FA,$00,$B5
    dc.w    $8184,$0AF9,$8184,$0AF7,$8184,$0AF4,$8184,$0CF2; 12A7E
    dc.w    $0000,$00FF,$0000,$0000                     ; 12A8E

script_12A96:                    ; 12A96  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   6  flags 1  dx   -5  dy    3  quadro  185   caixa [-7, 17, -63, -3]
    ; dur   6  flags 1  dx   -7  dy    4  quadro  186   caixa [-5, 19, -64, -4]
    ; dur   6  flags 1  dx   -3  dy    4  quadro  187   caixa [-9, 15, -64, -4]
    ; dur   6  flags 1  dx   -6  dy    4  quadro  188   caixa [-6, 18, -64, -4]
    dc.b    $06,$01,$FF,$FB,$00,$03,$F9,$11,$C1,$FD,$00,$B9
    dc.b    $06,$01,$FF,$F9,$00,$04,$FB,$13,$C0,$FC,$00,$BA
    dc.b    $06,$01,$FF,$FD,$00,$04,$F7,$0F,$C0,$FC,$00,$BB
    dc.b    $06,$01,$FF,$FA,$00,$04,$FA,$12,$C0,$FC,$00,$BC
    dc.w    $8185,$09F0,$8185,$0BF0,$8185,$08EF,$8185,$0AF0; 12AC8
    dc.w    $0000,$00FF,$0000,$0000                     ; 12AD8

script_12AE0:                    ; 12AE0  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   6  flags 1  dx   -6  dy    4  quadro  188   caixa [-6, 18, -64, -4]
    ; dur   6  flags 1  dx   -3  dy    4  quadro  187   caixa [-9, 15, -64, -4]
    ; dur   6  flags 1  dx   -7  dy    4  quadro  186   caixa [-5, 19, -64, -4]
    ; dur   6  flags 1  dx   -5  dy    3  quadro  185   caixa [-7, 17, -63, -3]
    dc.b    $06,$01,$FF,$FA,$00,$04,$FA,$12,$C0,$FC,$00,$BC
    dc.b    $06,$01,$FF,$FD,$00,$04,$F7,$0F,$C0,$FC,$00,$BB
    dc.b    $06,$01,$FF,$F9,$00,$04,$FB,$13,$C0,$FC,$00,$BA
    dc.b    $06,$01,$FF,$FB,$00,$03,$F9,$11,$C1,$FD,$00,$B9
    dc.w    $8185,$0AF0,$8185,$08EF,$8185,$0BF0,$8185,$09F0; 12B12
    dc.w    $0000,$00FF,$0000,$0000                     ; 12B22

script_12B2A:                    ; 12B2A  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   4  flags 1  dx   -8  dy    0  quadro  189   caixa [-4, 20, -60, 0]
    ; dur   4  flags 1  dx   -8  dy    0  quadro  194   caixa [-4, 20, -60, 0]
    ; dur   4  flags 1  dx   -8  dy    0  quadro  190   caixa [-4, 20, -60, 0]
    ; dur   4  flags 1  dx   -8  dy    0  quadro  195   caixa [-4, 20, -60, 0]
    dc.b    $04,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$BD
    dc.b    $04,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$C2
    dc.b    $04,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$BE
    dc.b    $04,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$C3
    dc.w    $8186,$10F0,$8186,$0FF0,$8186,$0EF0,$8186,$0FF0; 12B5C
    dc.w    $0508,$0005,$F828,$F8FE                     ; 12B6C

script_12B74:                    ; 12B74  script de 12 bytes por passo, 7 passos
    dc.w    7
    ; dur   8  flags 1  dx   -8  dy    0  quadro  191   caixa [-4, 20, -60, 0]
    ; dur   4  flags 1  dx  -14  dy    0  quadro  196   caixa [2, 26, -60, 0]
    ; dur   4  flags 1  dx   -6  dy    0  quadro  197   caixa [-6, 18, -60, 0]
    ; dur   4  flags 1  dx    8  dy    0  quadro  198   caixa [-20, 4, -60, 0]
    ; dur   1  flags 1  dx   20  dy    0  quadro  199   caixa [-32, -8, -60, 0]
    ; dur   3  flags 1  dx   20  dy    0  quadro  199   caixa [-32, -8, -60, 0]
    ; dur   4  flags 0  dx    8  dy    0  quadro  191   caixa [-20, 4, -60, 0]
    dc.b    $08,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$BF
    dc.b    $04,$01,$FF,$F2,$00,$00,$02,$1A,$C4,$00,$00,$C4
    dc.b    $04,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$00,$C5
    dc.b    $04,$01,$00,$08,$00,$00,$EC,$04,$C4,$00,$00,$C6
    dc.b    $01,$01,$00,$14,$00,$00,$E0,$F8,$C4,$00,$00,$C7
    dc.b    $03,$01,$00,$14,$00,$00,$E0,$F8,$C4,$00,$00,$C7
    dc.b    $04,$00,$00,$08,$00,$00,$EC,$04,$C4,$00,$00,$BF
    dc.w    $8186,$10F0,$8185,$12F0,$0185,$03F0,$0186,$F0F0; 12BCA
    dc.w    $0186,$E4F0,$0186,$E4F0,$0186,$F0F0,$0504,$0000; 12BDA
    dc.w    $102E,$E0F8                                 ; 12BEA

script_12BEE:                    ; 12BEE  script de 12 bytes por passo, 2 passos
    dc.w    2
    ; dur 255  flags 1  dx  -20  dy    0  quadro  202   caixa [8, 32, -60, 0]
    ; dur   8  flags 1  dx    0  dy   12  quadro  200   caixa [-12, 12, -72, -12]
    dc.b    $FF,$01,$FF,$EC,$00,$00,$08,$20,$C4,$00,$00,$CA
    dc.b    $08,$01,$00,$00,$00,$0C,$F4,$0C,$B8,$F4,$00,$C8
    dc.w    $8186,$17FC,$8187,$02EE,$0000,$00FF,$0000,$0000; 12C08

script_12C18:                    ; 12C18  script de 12 bytes por passo, 5 passos
    dc.w    5
    ; dur   4  flags 1  dx    0  dy    0  quadro  200   caixa [-12, 12, -60, 0]
    ; dur   2  flags 1  dx    0  dy    0  quadro  200   caixa [-12, 12, -60, 0]
    ; dur  60  flags 1  dx    6  dy    4  quadro  201   caixa [-18, 6, -64, -4]
    ; dur  60  flags 1  dx    6  dy    4  quadro  201   caixa [-18, 6, -64, -4]
    ; dur   2  flags 1  dx    0  dy    0  quadro  200   caixa [-12, 12, -60, 0]
    dc.b    $04,$01,$00,$00,$00,$00,$F4,$0C,$C4,$00,$00,$C8
    dc.b    $02,$01,$00,$00,$00,$00,$F4,$0C,$C4,$00,$00,$C8
    dc.b    $3C,$01,$00,$06,$00,$04,$EE,$06,$C0,$FC,$00,$C9
    dc.b    $3C,$01,$00,$06,$00,$04,$EE,$06,$C0,$FC,$00,$C9
    dc.b    $02,$01,$00,$00,$00,$00,$F4,$0C,$C4,$00,$00,$C8
    dc.w    $8187,$02EE,$8187,$02EE,$8187,$FCE3,$8187,$FCE3; 12C56
    dc.w    $8187,$02EE,$0401,$0000,$000C,$F40C,$B8F4,$00C8; 12C66
    dc.w    $0201,$0000,$000C,$F40C,$B8F4,$00C8,$3C01,$0000; 12C76
    dc.w    $000C,$F40C,$B8F4,$00C8,$3C01,$FFEC,$0000,$0820; 12C86
    dc.w    $C400,$00CA,$0801,$0000,$000C,$F40C,$B8F4,$00C8; 12C96
    dc.w    $8188,$02F2,$8188,$02F2,$8188,$02F2,$8189,$17FC; 12CA6
    dc.w    $8188,$02F2,$0000,$00FF,$0000,$0000         ; 12CB6

script_12CC2:                    ; 12CC2  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur  30  flags 1  dx   -8  dy    0  quadro  191   caixa [8, 8, 40, 40]
    ; dur   4  flags 1  dx   -8  dy    0  quadro  191   caixa [8, 8, 40, 40]
    ; dur   4  flags 1  dx   -8  dy    0  quadro  192   caixa [8, 8, 40, 40]
    ; dur   4  flags 1  dx   -8  dy    0  quadro  193   caixa [8, 8, 40, 40]
    ; dur   8  flags 1  dx   -8  dy    0  quadro  193   caixa [8, 8, 40, 40]
    ; dur  12  flags 1  dx   -8  dy    0  quadro  192   caixa [8, 8, 40, 40]
    dc.b    $1E,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$BF
    dc.b    $04,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$BF
    dc.b    $04,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$C0
    dc.b    $04,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$C1
    dc.b    $08,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$C1
    dc.b    $0C,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$C0
    dc.w    $8000,$0000,$8186,$0FF3,$8000,$0FF0,$8000,$0FF0; 12D0C
    dc.w    $8000,$0000,$8000,$0000,$0000,$00FF,$0000,$0000; 12D1C

script_12D2C:                    ; 12D2C  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur  10  flags 1  dx  -10  dy    6  quadro  181   caixa [-2, 22, -66, -6]
    ; dur   8  flags 1  dx   -4  dy    0  quadro  203   caixa [4, 4, 40, 40]
    ; dur   8  flags 1  dx   -4  dy    0  quadro  203   caixa [4, 4, 40, 40]
    ; dur   8  flags 1  dx   -4  dy    0  quadro  203   caixa [4, 4, 40, 40]
    dc.b    $0A,$01,$FF,$F6,$00,$06,$FE,$16,$BE,$FA,$00,$B5
    dc.b    $08,$01,$FF,$FC,$00,$00,$04,$04,$28,$28,$00,$CB
    dc.b    $08,$01,$FF,$FC,$00,$00,$04,$04,$28,$28,$00,$CB
    dc.b    $08,$01,$FF,$FC,$00,$00,$04,$04,$28,$28,$00,$CB
    dc.w    $8184,$08F1,$8189,$0000,$8188,$0B00,$8186,$0C00; 12D5E
    dc.w    $0000,$00FF,$0000,$0000                     ; 12D6E

script_12D76:                    ; 12D76  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur  12  flags 1  dx   -4  dy    0  quadro  203   caixa [4, 4, 40, 40]
    dc.b    $0C,$01,$FF,$FC,$00,$00,$04,$04,$28,$28,$00,$CB
    dc.w    $FFFF,$4E71,$4E71                           ; 12D84

; --------------------------------------------------------------------------------
sub_12D8A:
    lea.l   $12ddc(pc), a0                          ; 12D8A  41fa0050
    move.l  a0, $2(a6)                              ; 12D8E  2d480002  manipulador
    move.w  #$f40c, $52(a6)                         ; 12D92  3d7cf40c0052
    move.b  #$43, $b(a6)                            ; 12D98  1d7c0043000b  paleta
    move.b  #$1, $24(a6)                            ; 12D9E  1d7c00010024  duracao_do_passo
    move.b  #$10, $73(a6)                           ; 12DA4  1d7c00100073  golpes_que_da
    move.b  #$30, $72(a6)                           ; 12DAA  1d7c00300072  golpes_que_recebe
    bsr.w   sub_13304                               ; 12DB0  61000552
    jsr     libera_paleta                           ; 12DB4  4eb90000400e  Libera a linha de paleta do objeto.
    jsr     aloca_paleta                            ; 12DBA  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    move.l  a6, -(a7)                               ; 12DC0  2f0e
    lea.l   $80(a6), a6                             ; 12DC2  4dee0080  objeto_acoplado
    jsr     libera_paleta                           ; 12DC6  4eb90000400e  Libera a linha de paleta do objeto.
    jsr     aloca_paleta                            ; 12DCC  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    movea.l (a7)+, a6                               ; 12DD2  2c5f
    moveq   #$14, d0                                ; 12DD4  7014
    jmp     monta_cavaleiro                         ; 12DD6  4ef90000af12

; --------------------------------------------------------------------------------
sub_12DDC:
    tst.b   $ec9f.w                                 ; 12DDC  4a38ec9f  magia_em_curso
    beq.b   loc_12DF0                               ; 12DE0  670e
    cmpi.b  #$2, $ec9f.w                            ; 12DE2  0c380002ec9f  magia_em_curso
    beq.b   loc_12DF0                               ; 12DE8  6706
    jmp     desenha_base_centro                     ; 12DEA  4ef9000041fa
loc_12DF0:
    jsr     restaura_posicao                        ; 12DF0  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    bclr.b  #$7, $d(a6)                             ; 12DF6  08ae0007000d
    movea.w $38(a6), a5                             ; 12DFC  3a6e0038  registro_de_ia
    tst.b   $79(a6)                                 ; 12E00  4a2e0079  golpe_recebido
    beq.b   loc_12E1C                               ; 12E04  6716
    lea.l   $13534(pc), a0                          ; 12E06  41fa072c  tabela_de_reacoes_tyris_no_azul
    moveq   #$0, d0                                 ; 12E0A  7000
    move.b  $79(a6), d0                             ; 12E0C  102e0079  golpe_recebido
    subq.w  #$1, d0                                 ; 12E10  5340
    add.w   d0, d0                                  ; 12E12  d040
    add.w   d0, d0                                  ; 12E14  d040
    movea.l (a0, d0.w), a0                          ; 12E16  20700000
    jsr     (a0)                                    ; 12E1A  4e90
loc_12E1C:
    btst.b  #$3, $0(a6)                             ; 12E1C  082e00030000  flags
    bne.b   loc_12E40                               ; 12E22  661c
    cmpi.b  #$13, $22(a6)                           ; 12E24  0c2e00130022  estado
    beq.b   loc_12E40                               ; 12E2A  6714
    cmpi.w  #$1500, $54(a6)                         ; 12E2C  0c6e15000054  altura_do_chao
    bcs.b   loc_12E40                               ; 12E32  650c
    cmpi.w  #$1400, $18(a6)                         ; 12E34  0c6e14000018  y
    bcs.b   loc_12E40                               ; 12E3A  6504
    bsr.w   sub_133E4                               ; 12E3C  610005a6
loc_12E40:
    move.b  $1e(a5), d6                             ; 12E40  1c2d001e
    move.b  $20(a5), d7                             ; 12E44  1e2d0020
    not.b   d7                                      ; 12E48  4607
    and.b   d6, d7                                  ; 12E4A  ce06
    lea.l   $134b4(pc), a0                          ; 12E4C  41fa0666  tabela_de_estados_tyris_no_azul
    moveq   #$0, d0                                 ; 12E50  7000
    move.b  $22(a6), d0                             ; 12E52  102e0022  estado
    add.w   d0, d0                                  ; 12E56  d040
    add.w   d0, d0                                  ; 12E58  d040
    movea.l (a0, d0.w), a0                          ; 12E5A  20700000
    jmp     (a0)                                    ; 12E5E  4ed0

; --------------------------------------------------------------------------------
sub_12E60:
    btst.b  #$0, d7                                 ; 12E60  08070000
    beq.b   loc_12E80                               ; 12E64  671a
    btst.b  #$4, $58(a6)                            ; 12E66  082e00040058  colisao
    beq.b   loc_12E80                               ; 12E6C  6712
    tst.b   $30(a5)                                 ; 12E6E  4a2d0030
    beq.b   loc_12E80                               ; 12E72  670c
    tst.b   $ec9f.w                                 ; 12E74  4a38ec9f  magia_em_curso
    bne.b   loc_12E80                               ; 12E78  6606
    jmp     magia_tyris                             ; 12E7A  4ef9000077be
loc_12E80:
    move.w  #$1, ccr                                ; 12E80  44fc0001
    rts                                             ; 12E84  4e75
loc_12E86:
    move.b  #$2, $ec9f.w                            ; 12E86  11fc0002ec9f  magia_em_curso
    move.b  $ed09.w, $eca1.w                        ; 12E8C  11f8ed09eca1
    move.b  #$1f, $22(a6)                           ; 12E92  1d7c001f0022  estado
    lea.l   $135e4(pc), a0                          ; 12E98  41fa074a  script_135E4
    bra.w   loc_1327C                               ; 12E9C  600003de

; --------------------------------------------------------------------------------
tyris_no_azul_estado_31:
    tst.b   $ec9f.w                                 ; 12EA0  4a38ec9f  magia_em_curso
    bne.w   loc_13454                               ; 12EA4  660005ae
    clr.b   $30(a5)                                 ; 12EA8  422d0030
    bra.w   loc_12EB0                               ; 12EAC  60000002
loc_12EB0:
    move.b  #$0, $22(a6)                            ; 12EB0  1d7c00000022  estado
    lea.l   $1362e(pc), a0                          ; 12EB6  41fa0776  script_1362E
    move.l  a0, $28(a6)                             ; 12EBA  2d480028  script
    clr.b   $23(a6)                                 ; 12EBE  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 12EC2  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 12EC8  7000
    move.w  d0, $40(a6)                             ; 12ECA  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 12ECE  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 12ED2  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 12ED6  3d40004a  alvo_vel_z
    moveq   #$0, d6                                 ; 12EDA  7c00
    moveq   #$0, d7                                 ; 12EDC  7e00

; --------------------------------------------------------------------------------
tyris_no_azul_estado_00:
    bsr.w   sub_12E60                               ; 12EDE  6100ff80
    bcc.w   loc_12E86                               ; 12EE2  6400ffa2
    btst.b  #$1, d7                                 ; 12EE6  08070001
    bne.w   tyris_no_azul_estado_29                 ; 12EEA  6600036e
    btst.b  #$2, d7                                 ; 12EEE  08070002
    beq.b   loc_12EFE                               ; 12EF2  670a
    btst.b  #$4, $58(a6)                            ; 12EF4  082e00040058  colisao
    bne.w   loc_1313C                               ; 12EFA  66000240
loc_12EFE:
    andi.w  #$f0, d6                                ; 12EFE  024600f0
    bne.w   loc_12F0A                               ; 12F02  66000006
    bra.w   loc_13454                               ; 12F06  6000054c
loc_12F0A:
    move.b  #$1, $22(a6)                            ; 12F0A  1d7c00010022  estado
    clr.b   $23(a6)                                 ; 12F10  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 12F14  1d7c00010024  duracao_do_passo

; --------------------------------------------------------------------------------
tyris_no_azul_estado_01:
    bsr.w   sub_12E60                               ; 12F1A  6100ff44
    bcc.w   loc_12E86                               ; 12F1E  6400ff66
    tst.b   $2d(a5)                                 ; 12F22  4a2d002d
    bne.w   loc_13020                               ; 12F26  660000f8
    btst.b  #$1, d7                                 ; 12F2A  08070001
    bne.w   tyris_no_azul_estado_29                 ; 12F2E  6600032a
    btst.b  #$2, d7                                 ; 12F32  08070002
    beq.b   loc_12F42                               ; 12F36  670a
    btst.b  #$4, $58(a6)                            ; 12F38  082e00040058  colisao
    bne.w   loc_1313C                               ; 12F3E  660001fc
loc_12F42:
    moveq   #$20, d0                                ; 12F42  7020
    move.w  d0, $42(a6)                             ; 12F44  3d400042  acel_x
    move.w  d0, $48(a6)                             ; 12F48  3d400048  acel_z
    andi.w  #$f0, d6                                ; 12F4C  024600f0
    bne.b   loc_12F7C                               ; 12F50  662a
    subq.b  #$1, $25(a6)                            ; 12F52  532e0025
    beq.w   loc_12EB0                               ; 12F56  6700ff58
    moveq   #$0, d0                                 ; 12F5A  7000
    move.w  d0, $44(a6)                             ; 12F5C  3d400044  alvo_vel_x
    move.w  d0, $4a(a6)                             ; 12F60  3d40004a  alvo_vel_z
    tst.w   $40(a6)                                 ; 12F64  4a6e0040  vel_x
    bne.w   loc_13454                               ; 12F68  660004ea
    tst.w   $46(a6)                                 ; 12F6C  4a6e0046  vel_z
    bne.w   loc_13454                               ; 12F70  660004e2
    addq.b  #$1, $24(a6)                            ; 12F74  522e0024  duracao_do_passo
    bra.w   loc_13454                               ; 12F78  600004da
loc_12F7C:
    move.b  #$3c, $25(a6)                           ; 12F7C  1d7c003c0025
    move.b  d6, d0                                  ; 12F82  1006
    andi.b  #$c0, d0                                ; 12F84  020000c0
    beq.b   loc_12FC0                               ; 12F88  6736
    move.b  d6, d0                                  ; 12F8A  1006
    andi.b  #$30, d0                                ; 12F8C  02000030
    beq.b   loc_12FE2                               ; 12F90  6750
    moveq   #$16, d0                                ; 12F92  7016
    move.w  d0, $42(a6)                             ; 12F94  3d400042  acel_x
    move.w  d0, $48(a6)                             ; 12F98  3d400048  acel_z
    move.w  #$fef0, $44(a6)                         ; 12F9C  3d7cfef00044  alvo_vel_x
    move.w  #$110, $4a(a6)                          ; 12FA2  3d7c0110004a  alvo_vel_z
    bset.b  #$4, $c(a6)                             ; 12FA8  08ee0004000c  direcao(b7)/costas(b4)
    btst.b  #$4, d6                                 ; 12FAE  08060004
    bne.b   loc_12FF2                               ; 12FB2  663e
    neg.w   $4a(a6)                                 ; 12FB4  446e004a  alvo_vel_z
    bclr.b  #$4, $c(a6)                             ; 12FB8  08ae0004000c  direcao(b7)/costas(b4)
    bra.b   loc_12FF2                               ; 12FBE  6032
loc_12FC0:
    clr.w   $44(a6)                                 ; 12FC0  426e0044  alvo_vel_x
    move.w  #$180, $4a(a6)                          ; 12FC4  3d7c0180004a  alvo_vel_z
    bset.b  #$4, $c(a6)                             ; 12FCA  08ee0004000c  direcao(b7)/costas(b4)
    btst.b  #$4, d6                                 ; 12FD0  08060004
    bne.b   loc_13008                               ; 12FD4  6632
    neg.w   $4a(a6)                                 ; 12FD6  446e004a  alvo_vel_z
    bclr.b  #$4, $c(a6)                             ; 12FDA  08ae0004000c  direcao(b7)/costas(b4)
    bra.b   loc_13008                               ; 12FE0  6026
loc_12FE2:
    bset.b  #$4, $c(a6)                             ; 12FE2  08ee0004000c  direcao(b7)/costas(b4)
    clr.w   $4a(a6)                                 ; 12FE8  426e004a  alvo_vel_z
    move.w  #$fe80, $44(a6)                         ; 12FEC  3d7cfe800044  alvo_vel_x
loc_12FF2:
    bset.b  #$7, $c(a6)                             ; 12FF2  08ee0007000c  direcao(b7)/costas(b4)
    btst.b  #$7, d6                                 ; 12FF8  08060007
    bne.b   loc_13008                               ; 12FFC  660a
    neg.w   $44(a6)                                 ; 12FFE  446e0044  alvo_vel_x
    bclr.b  #$7, $c(a6)                             ; 13002  08ae0007000c  direcao(b7)/costas(b4)
loc_13008:
    lea.l   $13648(pc), a0                          ; 13008  41fa063e  script_13648
    btst.b  #$4, $c(a6)                             ; 1300C  082e0004000c  direcao(b7)/costas(b4)
    bne.b   loc_13018                               ; 13012  6604
    lea.l   $13692(pc), a0                          ; 13014  41fa067c  script_13692
loc_13018:
    move.l  a0, $28(a6)                             ; 13018  2d480028  script
    bra.w   loc_13454                               ; 1301C  60000436
loc_13020:
    move.b  #$2, $22(a6)                            ; 13020  1d7c00020022  estado
    moveq   #$0, d0                                 ; 13026  7000
    move.w  d0, $46(a6)                             ; 13028  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 1302C  3d40004a  alvo_vel_z
    move.b  d0, $23(a6)                             ; 13030  1d400023  passo_do_script
    move.b  #$1, $24(a6)                            ; 13034  1d7c00010024  duracao_do_passo
    lea.l   $136dc(pc), a0                          ; 1303A  41fa06a0  script_136DC
    move.l  a0, $28(a6)                             ; 1303E  2d480028  script

; --------------------------------------------------------------------------------
tyris_no_azul_estado_02:
    bsr.w   sub_12E60                               ; 13042  6100fe1c
    bcc.w   loc_12E86                               ; 13046  6400fe3e
    btst.b  #$1, d7                                 ; 1304A  08070001
    bne.w   loc_130C2                               ; 1304E  66000072
    btst.b  #$2, d7                                 ; 13052  08070002
    beq.b   loc_13074                               ; 13056  671c
    btst.b  #$4, $58(a6)                            ; 13058  082e00040058  colisao
    beq.b   loc_13074                               ; 1305E  6714
    move.w  #$100, d0                               ; 13060  303c0100
    tst.w   $40(a6)                                 ; 13064  4a6e0040  vel_x
    bpl.b   loc_1306C                               ; 13068  6a02
    neg.w   d0                                      ; 1306A  4440
loc_1306C:
    move.w  d0, $40(a6)                             ; 1306C  3d400040  vel_x
    bra.w   loc_13134                               ; 13070  600000c2
loc_13074:
    move.b  $58(a6), d0                             ; 13074  102e0058  colisao
    andi.w  #$c0, d0                                ; 13078  024000c0
    bne.w   loc_12EB0                               ; 1307C  6600fe32
    andi.w  #$f0, d6                                ; 13080  024600f0
    move.w  #$80, $42(a6)                           ; 13084  3d7c00800042  acel_x
    cmpi.w  #$80, d6                                ; 1308A  0c460080
    beq.b   loc_130B2                               ; 1308E  6722
    cmpi.w  #$40, d6                                ; 13090  0c460040
    beq.b   loc_130A2                               ; 13094  670c
    lea.l   $13648(pc), a0                          ; 13096  41fa05b0  script_13648
    move.l  a0, $28(a6)                             ; 1309A  2d480028  script
    bra.w   loc_12F0A                               ; 1309E  6000fe6a
loc_130A2:
    bclr.b  #$7, $c(a6)                             ; 130A2  08ae0007000c  direcao(b7)/costas(b4)
    move.w  #$400, $44(a6)                          ; 130A8  3d7c04000044  alvo_vel_x
    bra.w   loc_13454                               ; 130AE  600003a4
loc_130B2:
    bset.b  #$7, $c(a6)                             ; 130B2  08ee0007000c  direcao(b7)/costas(b4)
    move.w  #$fc00, $44(a6)                         ; 130B8  3d7cfc000044  alvo_vel_x
    bra.w   loc_13454                               ; 130BE  60000394
loc_130C2:
    move.b  #$3, $22(a6)                            ; 130C2  1d7c00030022  estado
    move.w  #$fd00, $4c(a6)                         ; 130C8  3d7cfd00004c  vel_y
    clr.b   $23(a6)                                 ; 130CE  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 130D2  1d7c00010024  duracao_do_passo
    lea.l   $137a0(pc), a0                          ; 130D8  41fa06c6  script_137A0
    move.l  a0, $28(a6)                             ; 130DC  2d480028  script
    bclr.b  #$4, $58(a6)                            ; 130E0  08ae00040058  colisao
    clr.b   $25(a6)                                 ; 130E6  422e0025

; --------------------------------------------------------------------------------
tyris_no_azul_estado_03:
    btst.b  #$4, $58(a6)                            ; 130EA  082e00040058  colisao
    bne.b   loc_1311C                               ; 130F0  662a
    tst.b   $25(a6)                                 ; 130F2  4a2e0025
    bne.b   loc_13110                               ; 130F6  6618
    move.b  $58(a6), d0                             ; 130F8  102e0058  colisao
    andi.w  #$c0, d0                                ; 130FC  024000c0
    bne.b   loc_13110                               ; 13100  660e
    moveq   #$1, d5                                 ; 13102  7a01
    move.l  a5, -(a7)                               ; 13104  2f0d
    moveq   #$0, d0                                 ; 13106  7000
    movea.l (a7)+, a5                               ; 13108  2a5f
    tst.b   d0                                      ; 1310A  4a00
    beq.w   loc_13454                               ; 1310C  67000346
loc_13110:
    clr.w   $40(a6)                                 ; 13110  426e0040  vel_x
    clr.w   $44(a6)                                 ; 13114  426e0044  alvo_vel_x
    bra.w   loc_13454                               ; 13118  6000033a
loc_1311C:
    move.b  #$80, d6                                ; 1311C  1c3c0080
    moveq   #$0, d7                                 ; 13120  7e00
    btst.b  #$7, $c(a6)                             ; 13122  082e0007000c  direcao(b7)/costas(b4)
    bne.w   loc_12F0A                               ; 13128  6600fde0
    move.b  #$40, d6                                ; 1312C  1c3c0040
    bra.w   loc_12F0A                               ; 13130  6000fdd8
loc_13134:
    move.b  #$5, $22(a6)                            ; 13134  1d7c00050022  estado
    bra.b   loc_13142                               ; 1313A  6006
loc_1313C:
    move.b  #$4, $22(a6)                            ; 1313C  1d7c00040022  estado
loc_13142:
    lea.l   $137ba(pc), a0                          ; 13142  41fa0676  script_137BA
    move.l  a0, $28(a6)                             ; 13146  2d480028  script
    move.b  #$7, $24(a6)                            ; 1314A  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 13150  7000
    move.b  d0, $23(a6)                             ; 13152  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 13156  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 1315A  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 1315E  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 13162  3d400046  vel_z
    move.w  d0, $48(a6)                             ; 13166  3d400048  acel_z
    move.w  d0, $4a(a6)                             ; 1316A  3d40004a  alvo_vel_z
    bclr.b  #$4, $58(a6)                            ; 1316E  08ae00040058  colisao

; --------------------------------------------------------------------------------
tyris_no_azul_estado_04:
    cmpi.b  #$1, $23(a6)                            ; 13174  0c2e00010023  passo_do_script
    bcs.w   loc_13454                               ; 1317A  650002d8
    bne.b   loc_131CA                               ; 1317E  664a
    cmpi.b  #$1, $24(a6)                            ; 13180  0c2e00010024  duracao_do_passo
    bne.w   loc_13454                               ; 13186  660002cc
    move.w  #$fa00, d0                              ; 1318A  303cfa00
    cmpi.b  #$4, $22(a6)                            ; 1318E  0c2e00040022  estado
    beq.b   loc_1319A                               ; 13194  6704
    move.w  #$f800, d0                              ; 13196  303cf800
loc_1319A:
    move.w  d0, $4c(a6)                             ; 1319A  3d40004c  vel_y
    andi.w  #$c0, d6                                ; 1319E  024600c0
    beq.w   loc_13454                               ; 131A2  670002b0
    move.w  #$ff00, d1                              ; 131A6  323cff00
    bset.b  #$7, $c(a6)                             ; 131AA  08ee0007000c  direcao(b7)/costas(b4)
    btst.b  #$7, d6                                 ; 131B0  08060007
    bne.b   loc_131BE                               ; 131B4  6608
    bclr.b  #$7, $c(a6)                             ; 131B6  08ae0007000c  direcao(b7)/costas(b4)
    neg.w   d1                                      ; 131BC  4441
loc_131BE:
    move.w  d1, $40(a6)                             ; 131BE  3d410040  vel_x
    move.w  d1, $44(a6)                             ; 131C2  3d410044  alvo_vel_x
    bra.w   loc_13454                               ; 131C6  6000028c
loc_131CA:
    btst.b  #$4, $58(a6)                            ; 131CA  082e00040058  colisao
    bne.b   loc_1321C                               ; 131D0  664a
    move.b  #$ff, $24(a6)                           ; 131D2  1d7c00ff0024  duracao_do_passo
    move.b  #$2, $23(a6)                            ; 131D8  1d7c00020023  passo_do_script
    tst.b   $4c(a6)                                 ; 131DE  4a2e004c  vel_y
    bmi.b   loc_131EA                               ; 131E2  6b06
    move.b  #$3, $23(a6)                            ; 131E4  1d7c00030023  passo_do_script
loc_131EA:
    clr.w   $44(a6)                                 ; 131EA  426e0044  alvo_vel_x
    move.w  #$10, $42(a6)                           ; 131EE  3d7c00100042  acel_x
    andi.w  #$c0, d6                                ; 131F4  024600c0
    beq.w   loc_13454                               ; 131F8  6700025a
    move.w  #$ff00, d1                              ; 131FC  323cff00
    bset.b  #$7, $c(a6)                             ; 13200  08ee0007000c  direcao(b7)/costas(b4)
    btst.b  #$7, d6                                 ; 13206  08060007
    bne.b   loc_13214                               ; 1320A  6608
    bclr.b  #$7, $c(a6)                             ; 1320C  08ae0007000c  direcao(b7)/costas(b4)
    neg.w   d1                                      ; 13212  4441
loc_13214:
    move.w  d1, $44(a6)                             ; 13214  3d410044  alvo_vel_x
    bra.w   loc_13454                               ; 13218  6000023a
loc_1321C:
    cmpi.b  #$4, $23(a6)                            ; 1321C  0c2e00040023  passo_do_script
    beq.b   loc_1324C                               ; 13222  6728
    move.b  #$4, $22(a6)                            ; 13224  1d7c00040022  estado
    lea.l   $137ba(pc), a0                          ; 1322A  41fa058e  script_137BA
    move.l  a0, $28(a6)                             ; 1322E  2d480028  script
    move.b  #$4, $23(a6)                            ; 13232  1d7c00040023  passo_do_script
    move.b  #$7, $24(a6)                            ; 13238  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 1323E  7000
    move.w  d0, $40(a6)                             ; 13240  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 13244  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 13248  3d400044  alvo_vel_x
loc_1324C:
    cmpi.b  #$1, $24(a6)                            ; 1324C  0c2e00010024  duracao_do_passo
    beq.w   loc_12EB0                               ; 13252  6700fc5c
    bra.w   loc_13454                               ; 13256  600001fc

; --------------------------------------------------------------------------------
tyris_no_azul_estado_29:
    lea.l   $13564(pc), a1                          ; 1325A  43fa0308  tabela_de_alcance_dos_golpes_tyris_no_azul
    jsr     jogador_escolhe_ataque                  ; 1325E  4eb90000a98e  Jogador: testa os inimigos e escolhe o golpe conforme distancia e estado do alvo.
    lea.l   $13580(pc), a0                          ; 13264  41fa031a  tabela_de_golpes_tyris_no_azul
    add.w   d3, d3                                  ; 13268  d643
    add.w   d3, d3                                  ; 1326A  d643
    movea.l (a0, d3.w), a0                          ; 1326C  20703000
    jmp     (a0)                                    ; 13270  4ed0

; --------------------------------------------------------------------------------
tyris_no_azul_golpe_0:
    move.b  #$16, $22(a6)                           ; 13272  1d7c00160022  estado
    lea.l   $13726(pc), a0                          ; 13278  41fa04ac  script_13726
loc_1327C:
    move.l  a0, $28(a6)                             ; 1327C  2d480028  script
    move.b  #$1, $24(a6)                            ; 13280  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 13286  7000
    move.b  d0, $23(a6)                             ; 13288  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 1328C  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 13290  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 13294  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 13298  3d400046  vel_z
    move.w  d0, $48(a6)                             ; 1329C  3d400048  acel_z
    move.w  d0, $4a(a6)                             ; 132A0  3d40004a  alvo_vel_z

; --------------------------------------------------------------------------------
tyris_no_azul_estado_20:
    tst.b   $23(a6)                                 ; 132A4  4a2e0023  passo_do_script
    bne.w   loc_132E6                               ; 132A8  6600003c
    cmpi.b  #$2, $24(a6)                            ; 132AC  0c2e00020024  duracao_do_passo
    bcs.w   loc_13454                               ; 132B2  650001a0
    beq.w   loc_12EB0                               ; 132B6  6700fbf8
    bsr.w   sub_12E60                               ; 132BA  6100fba4
    bcc.w   loc_12E86                               ; 132BE  6400fbc6
    btst.b  #$1, d7                                 ; 132C2  08070001
    bne.w   tyris_no_azul_estado_29                 ; 132C6  6600ff92
    btst.b  #$2, d7                                 ; 132CA  08070002
    beq.b   loc_132DA                               ; 132CE  670a
    btst.b  #$4, $58(a6)                            ; 132D0  082e00040058  colisao
    bne.w   loc_1313C                               ; 132D6  6600fe64
loc_132DA:
    andi.w  #$f0, d6                                ; 132DA  024600f0
    bne.w   loc_12F0A                               ; 132DE  6600fc2a
    bra.w   loc_13454                               ; 132E2  60000170
loc_132E6:
    cmpi.b  #$3, $23(a6)                            ; 132E6  0c2e00030023  passo_do_script
    bne.w   loc_13454                               ; 132EC  66000166
    cmpi.b  #$1, $24(a6)                            ; 132F0  0c2e00010024  duracao_do_passo
    bne.w   loc_13454                               ; 132F6  6600015c
    jsr     sub_2EC90                               ; 132FA  4eb90002ec90
    bra.w   loc_13454                               ; 13300  60000152

; --------------------------------------------------------------------------------
sub_13304:
    move.b  #$b, $22(a6)                            ; 13304  1d7c000b0022  estado
    lea.l   $13868(pc), a0                          ; 1330A  41fa055c  script_13868
    move.b  #$ff, $79(a6)                           ; 1330E  1d7c00ff0079  golpe_recebido
    clr.b   $7a(a6)                                 ; 13314  422e007a
    bra.b   loc_1333E                               ; 13318  6024

; --------------------------------------------------------------------------------
tyris_no_azul_reacao_00:
    moveq   #$95, d0                                ; 1331A  7095
    jsr     toca_som                                ; 1331C  4eb900003616  Poe o comando D0 na fila $EC40.
    jsr     sub_2E498                               ; 13322  4eb90002e498
    jmp     sub_10C32                               ; 13328  4ef900010c32

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_1332E:
    move.b  #$6, $22(a6)                            ; 1332E  1d7c00060022  estado
    lea.l   $13814(pc), a0                          ; 13334  41fa04de  script_13814
    move.b  #$ff, $79(a6)                           ; 13338  1d7c00ff0079  golpe_recebido
loc_1333E:
    move.b  $79(a6), $7b(a6)                        ; 1333E  1d6e0079007b  golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                 ; 13344  422e0079  golpe_recebido
    move.l  a0, $28(a6)                             ; 13348  2d480028  script
    clr.b   $23(a6)                                 ; 1334C  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 13350  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 13356  7000
    move.w  d0, $40(a6)                             ; 13358  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 1335C  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 13360  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 13364  3d40004a  alvo_vel_z
    move.b  $7a(a6), d0                             ; 13368  102e007a
    jmp     desconta_energia                        ; 1336C  4ef90000c726

; --------------------------------------------------------------------------------
tyris_no_azul_estado_06:
    tst.b   $23(a6)                                 ; 13372  4a2e0023  passo_do_script
    bne.w   loc_13454                               ; 13376  660000dc
    cmpi.b  #$2, $24(a6)                            ; 1337A  0c2e00020024  duracao_do_passo
    bne.w   loc_13454                               ; 13380  660000d2
    clr.b   $7b(a6)                                 ; 13384  422e007b  vulnerabilidade
    bra.w   loc_12EB0                               ; 13388  6000fb26

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_1338C:
    tst.b   $70(a6)                                 ; 1338C  4a2e0070  energia
    beq.w   sub_133E4                               ; 13390  67000052
    move.b  #$ff, $7b(a6)                           ; 13394  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 1339A  422e0079  golpe_recebido
    move.b  #$12, $22(a6)                           ; 1339E  1d7c00120022  estado
    lea.l   $138b2(pc), a0                          ; 133A4  41fa050c  script_138B2
    move.l  a0, $28(a6)                             ; 133A8  2d480028  script
    clr.b   $23(a6)                                 ; 133AC  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 133B0  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 133B6  7000
    move.w  d0, $40(a6)                             ; 133B8  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 133BC  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 133C0  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 133C4  3d40004a  alvo_vel_z
    rts                                             ; 133C8  4e75

; --------------------------------------------------------------------------------
tyris_no_azul_estado_18:
    tst.b   $23(a6)                                 ; 133CA  4a2e0023  passo_do_script
    bne.w   loc_13454                               ; 133CE  66000084
    cmpi.b  #$2, $24(a6)                            ; 133D2  0c2e00020024  duracao_do_passo
    bne.w   loc_13454                               ; 133D8  6600007a
    clr.b   $7b(a6)                                 ; 133DC  422e007b  vulnerabilidade
    bra.w   loc_12EB0                               ; 133E0  6000face

; --------------------------------------------------------------------------------
sub_133E4:
    jsr     sub_0A824                               ; 133E4  4eb90000a824
    clr.b   $70(a6)                                 ; 133EA  422e0070  energia
    move.b  #$ff, $7b(a6)                           ; 133EE  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 133F4  422e0079  golpe_recebido
    move.b  #$13, $22(a6)                           ; 133F8  1d7c00130022  estado
    lea.l   $138b2(pc), a0                          ; 133FE  41fa04b2  script_138B2
    move.l  a0, $28(a6)                             ; 13402  2d480028  script
    clr.b   $23(a6)                                 ; 13406  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 1340A  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 13410  7000
    move.w  d0, $40(a6)                             ; 13412  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 13416  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 1341A  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 1341E  3d40004a  alvo_vel_z
    rts                                             ; 13422  4e75

; --------------------------------------------------------------------------------
tyris_no_azul_estado_19:
    tst.b   $23(a6)                                 ; 13424  4a2e0023  passo_do_script
    bne.w   loc_13454                               ; 13428  6600002a
    cmpi.b  #$2, $24(a6)                            ; 1342C  0c2e00020024  duracao_do_passo
    bne.w   loc_13454                               ; 13432  66000020
    jsr     libera_paleta                           ; 13436  4eb90000400e  Libera a linha de paleta do objeto.
    clr.b   $7b(a6)                                 ; 1343C  422e007b  vulnerabilidade
    movea.w $1c(a5), a0                             ; 13440  306d001c
    bset.b  #$5, (a0)                               ; 13444  08d00005
    jsr     oculta_sprite                           ; 13448  4eb900004400  Marca o registro de sprite como escondido.
    clr.w   $0(a6)                                  ; 1344E  426e0000  flags
    rts                                             ; 13452  4e75
loc_13454:
    jsr     acelera_x                               ; 13454  4eb9000045c4  Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z                               ; 1345A  4eb9000045d8  Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade                               ; 13460  4eb900004626  Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao                         ; 13466  4eb90000458e  Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     sub_0AF7A                               ; 1346C  4eb90000af7a
    jsr     colisao_cenario                         ; 13472  4eb90000c42c  Compara com o mapa de alturas.
    jsr     script_com_caixa_salvando               ; 13478  4eb90000bd54  Salva a posicao base e cai em $BD66.
    jsr     aplica_golpe                            ; 1347E  4eb90000ad26  Colisao golpe contra corpo; escreve +$79 no alvo.
    tst.b   d0                                      ; 13484  4a00
    beq.b   loc_13496                               ; 13486  670e
    cmpi.b  #$3, $22(a6)                            ; 13488  0c2e00030022  estado
    bne.b   loc_13496                               ; 1348E  6606
    move.b  #$1, $25(a6)                            ; 13490  1d7c00010025
loc_13496:
    jmp     desenha_base_centro                     ; 13496  4ef9000041fa
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 1349C
    dc.w    $4E71,$4E71,$4E71,$4E71                     ; 134AC

tabela_de_estados_tyris_no_azul:            ; 134B4
    dc.l    tyris_no_azul_estado_00                     ; [00] $12EDE
    dc.l    tyris_no_azul_estado_01                     ; [01] $12F1A
    dc.l    tyris_no_azul_estado_02                     ; [02] $13042
    dc.l    tyris_no_azul_estado_03                     ; [03] $130EA
    dc.l    tyris_no_azul_estado_04                     ; [04] $13174
    dc.l    tyris_no_azul_estado_04                     ; [05] $13174
    dc.l    tyris_no_azul_estado_06                     ; [06] $13372
    dc.l    tyris_no_azul_estado_06                     ; [07] $13372
    dc.l    tyris_no_azul_estado_06                     ; [08] $13372
    dc.l    tyris_no_azul_estado_06                     ; [09] $13372
    dc.l    tyris_no_azul_estado_06                     ; [10] $13372
    dc.l    tyris_no_azul_estado_06                     ; [11] $13372
    dc.l    tyris_no_azul_estado_06                     ; [12] $13372
    dc.l    tyris_no_azul_estado_06                     ; [13] $13372
    dc.l    tyris_no_azul_estado_06                     ; [14] $13372
    dc.l    tyris_no_azul_estado_06                     ; [15] $13372
    dc.l    tyris_no_azul_estado_06                     ; [16] $13372
    dc.l    tyris_no_azul_estado_06                     ; [17] $13372
    dc.l    tyris_no_azul_estado_18                     ; [18] $133CA
    dc.l    tyris_no_azul_estado_19                     ; [19] $13424
    dc.l    tyris_no_azul_estado_20                     ; [20] $132A4
    dc.l    tyris_no_azul_estado_20                     ; [21] $132A4
    dc.l    tyris_no_azul_estado_20                     ; [22] $132A4
    dc.l    tyris_no_azul_estado_20                     ; [23] $132A4
    dc.l    tyris_no_azul_estado_20                     ; [24] $132A4
    dc.l    tyris_no_azul_estado_20                     ; [25] $132A4
    dc.l    tyris_no_azul_estado_20                     ; [26] $132A4
    dc.l    tyris_no_azul_estado_20                     ; [27] $132A4
    dc.l    tyris_no_azul_estado_20                     ; [28] $132A4
    dc.l    tyris_no_azul_estado_29                     ; [29] $1325A
    dc.l    tyris_no_azul_estado_29                     ; [30] $1325A
    dc.l    tyris_no_azul_estado_31                     ; [31] $12EA0

tabela_de_reacoes_tyris_no_azul:            ; 13534
    dc.l    tyris_no_azul_reacao_00                     ; [00] $1331A
    dc.l    tyris_no_azul_reacao_00                     ; [01] $1331A
    dc.l    tyris_no_azul_reacao_00                     ; [02] $1331A
    dc.l    tyris_no_azul_reacao_00                     ; [03] $1331A
    dc.l    tyris_no_azul_reacao_00                     ; [04] $1331A
    dc.l    tyris_no_azul_reacao_00                     ; [05] $1331A
    dc.l    tyris_no_azul_reacao_00                     ; [06] $1331A
    dc.l    tyris_no_azul_reacao_00                     ; [07] $1331A
    dc.l    tyris_no_azul_reacao_00                     ; [08] $1331A
    dc.l    tyris_no_azul_reacao_00                     ; [09] $1331A
    dc.l    tyris_no_azul_reacao_00                     ; [10] $1331A
    dc.l    tyris_no_azul_reacao_00                     ; [11] $1331A
tabela_de_alcance_dos_golpes_tyris_no_azul:            ; 13564
    dc.l    script_13726                                ; [00] $13726
    dc.l    script_13726                                ; [01] $13726
    dc.l    script_13726                                ; [02] $13726
    dc.l    script_13726                                ; [03] $13726
    dc.l    script_13726                                ; [04] $13726
    dc.l    script_13726                                ; [05] $13726
    dc.l    script_13726                                ; [06] $13726
tabela_de_golpes_tyris_no_azul:            ; 13580
    dc.l    tyris_no_azul_golpe_0                       ; [00] $13272
    dc.l    tyris_no_azul_golpe_0                       ; [01] $13272
    dc.l    tyris_no_azul_golpe_0                       ; [02] $13272
    dc.l    tyris_no_azul_golpe_0                       ; [03] $13272
    dc.l    tyris_no_azul_golpe_0                       ; [04] $13272
    dc.l    tyris_no_azul_golpe_0                       ; [05] $13272
    dc.l    tyris_no_azul_golpe_0                       ; [06] $13272
    dc.w    $0000,$0000,$0100,$0000,$FF00,$0000,$0000,$0000; 1359C
    dc.w    $0000,$FF00,$00B5,$FF4B,$FF4B,$FF4B,$0000,$0000; 135AC
    dc.w    $0000,$0100,$00B5,$00B5,$FF4B,$00B5,$0000,$0000; 135BC
    dc.w    $0000,$0000,$0000,$0000,$0000,$0000,$0000,$0000; 135CC
    dc.w    $0000,$00FF,$0000,$0000                     ; 135DC

script_135E4:                    ; 135E4  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur 255  flags 1  dx    5  dy    0  quadro  637   caixa [-5, -5, 40, 40]
    ; dur   6  flags 1  dx    5  dy    0  quadro  637   caixa [-5, -5, 40, 40]
    ; dur 255  flags 1  dx    5  dy    0  quadro  637   caixa [-5, -5, 40, 40]
    ; dur 255  flags 1  dx    5  dy    0  quadro  637   caixa [-5, -5, 40, 40]
    dc.b    $FF,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D
    dc.b    $06,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D
    dc.b    $FF,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D
    dc.b    $FF,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D
    dc.w    $8342,$F100,$8341,$F700,$8342,$F100,$8342,$F100; 13616
    dc.w    $0000,$00FF,$0000,$0000                     ; 13626

script_1362E:                    ; 1362E  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur   6  flags 1  dx   -6  dy    0  quadro  625   caixa [-6, 18, -60, 0]
    dc.b    $06,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71
    dc.w    $8186,$0EE6,$0000,$00FF,$0000,$0000         ; 1363C

script_13648:                    ; 13648  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   6  flags 1  dx   10  dy   11  quadro  613   caixa [-22, 2, -71, -11]
    ; dur   6  flags 1  dx    9  dy   12  quadro  614   caixa [-21, 3, -72, -12]
    ; dur   6  flags 1  dx    6  dy    2  quadro  615   caixa [-18, 6, -62, -2]
    ; dur   6  flags 1  dx    7  dy    3  quadro  616   caixa [-19, 5, -63, -3]
    dc.b    $06,$01,$00,$0A,$00,$0B,$EA,$02,$B9,$F5,$02,$65
    dc.b    $06,$01,$00,$09,$00,$0C,$EB,$03,$B8,$F4,$02,$66
    dc.b    $06,$01,$00,$06,$00,$02,$EE,$06,$C2,$FE,$02,$67
    dc.b    $06,$01,$00,$07,$00,$03,$ED,$05,$C1,$FD,$02,$68
    dc.w    $8184,$FCE8,$8184,$FDE8,$8184,$00F1,$8184,$FFF1; 1367A
    dc.w    $0000,$00FF,$0000,$0000                     ; 1368A

script_13692:                    ; 13692  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   6  flags 1  dx   -5  dy    0  quadro  617   caixa [-7, 17, -60, 0]
    ; dur   6  flags 1  dx   -6  dy    5  quadro  618   caixa [-6, 18, -65, -5]
    ; dur   6  flags 1  dx    4  dy    3  quadro  619   caixa [-16, 8, -63, -3]
    ; dur   6  flags 1  dx   -4  dy    3  quadro  620   caixa [-8, 16, -63, -3]
    dc.b    $06,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$69
    dc.b    $06,$01,$FF,$FA,$00,$05,$FA,$12,$BF,$FB,$02,$6A
    dc.b    $06,$01,$00,$04,$00,$03,$F0,$08,$C1,$FD,$02,$6B
    dc.b    $06,$01,$FF,$FC,$00,$03,$F8,$10,$C1,$FD,$02,$6C
    dc.w    $8185,$0CEE,$8185,$0DEA,$8185,$03EB,$8185,$0BEC; 136C4
    dc.w    $0000,$00FF,$0000,$0000                     ; 136D4

script_136DC:                    ; 136DC  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   4  flags 1  dx    2  dy    0  quadro  621   caixa [-14, 10, -60, 0]
    ; dur   4  flags 1  dx   -5  dy    0  quadro  622   caixa [-7, 17, -60, 0]
    ; dur   4  flags 1  dx   -2  dy   -2  quadro  623   caixa [-10, 14, -58, 2]
    ; dur   4  flags 1  dx   -5  dy   -2  quadro  624   caixa [-7, 17, -58, 2]
    dc.b    $04,$01,$00,$02,$00,$00,$F2,$0A,$C4,$00,$02,$6D
    dc.b    $04,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$6E
    dc.b    $04,$01,$FF,$FE,$FF,$FE,$F6,$0E,$C6,$02,$02,$6F
    dc.b    $04,$01,$FF,$FB,$FF,$FE,$F9,$11,$C6,$02,$02,$70
    dc.w    $8186,$05E6,$8186,$0CE4,$8186,$09E8,$8186,$0CE6; 1370E
    dc.w    $0508,$0005,$3060,$E8FE                     ; 1371E

script_13726:                    ; 13726  script de 12 bytes por passo, 7 passos
    dc.w    7
    ; dur   8  flags 1  dx   -6  dy    0  quadro  625   caixa [-6, 18, -60, 0]
    ; dur   4  flags 1  dx   -6  dy    0  quadro  625   caixa [-6, 18, -60, 0]
    ; dur   4  flags 1  dx   -4  dy    0  quadro  629   caixa [-8, 16, -60, 0]
    ; dur   4  flags 1  dx   -4  dy    0  quadro  630   caixa [-8, 16, -60, 0]
    ; dur   4  flags 1  dx   -2  dy    0  quadro  631   caixa [-10, 14, -60, 0]
    ; dur  26  flags 1  dx   -2  dy    0  quadro  631   caixa [-10, 14, -60, 0]
    ; dur   2  flags 1  dx   -6  dy    0  quadro  625   caixa [-6, 18, -60, 0]
    dc.b    $08,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71
    dc.b    $04,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71
    dc.b    $04,$01,$FF,$FC,$00,$00,$F8,$10,$C4,$00,$02,$75
    dc.b    $04,$01,$FF,$FC,$00,$00,$F8,$10,$C4,$00,$02,$76
    dc.b    $04,$01,$FF,$FE,$00,$00,$F6,$0E,$C4,$00,$02,$77
    dc.b    $1A,$01,$FF,$FE,$00,$00,$F6,$0E,$C4,$00,$02,$77
    dc.b    $02,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71
    dc.w    $8186,$0EE6,$8186,$0EE6,$8186,$0BE6,$8186,$0BE5; 1377C
    dc.w    $8186,$0BE7,$8186,$0BE7,$8186,$0EE6,$0504,$0000; 1378C
    dc.w    $0034,$D0F0                                 ; 1379C

script_137A0:                    ; 137A0  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur 255  flags 1  dx    0  dy   -4  quadro  636   caixa [-12, 12, -56, 4]
    dc.b    $FF,$01,$00,$00,$FF,$FC,$F4,$0C,$C8,$04,$02,$7C
    dc.w    $8186,$07EA,$0000,$00FF,$0000,$0000         ; 137AE

script_137BA:                    ; 137BA  script de 12 bytes por passo, 5 passos
    dc.w    5
    ; dur   2  flags 1  dx   13  dy    0  quadro  634   caixa [-25, -1, -60, 0]
    ; dur   2  flags 1  dx   13  dy    0  quadro  634   caixa [-25, -1, -60, 0]
    ; dur  60  flags 1  dx   13  dy    0  quadro  634   caixa [-25, -1, -60, 0]
    ; dur  60  flags 1  dx    2  dy    0  quadro  635   caixa [-14, 10, -60, 0]
    ; dur   2  flags 1  dx   13  dy    0  quadro  634   caixa [-25, -1, -60, 0]
    dc.b    $02,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A
    dc.b    $02,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A
    dc.b    $3C,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A
    dc.b    $3C,$01,$00,$02,$00,$00,$F2,$0A,$C4,$00,$02,$7B
    dc.b    $02,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A
    dc.w    $8187,$F9E4,$8187,$F9E4,$8187,$F9E4,$8187,$03E2; 137F8
    dc.w    $8187,$F9E4,$0000,$00FF,$0000,$0000         ; 13808

script_13814:                    ; 13814  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur  30  flags 1  dx   -6  dy    0  quadro  625   caixa [-6, 18, -60, 0]
    ; dur   4  flags 1  dx   -6  dy    0  quadro  625   caixa [-6, 18, -60, 0]
    ; dur   4  flags 1  dx   -4  dy    0  quadro  632   caixa [-8, 16, -60, 0]
    ; dur   4  flags 1  dx   -6  dy    0  quadro  633   caixa [-6, 18, -60, 0]
    ; dur   8  flags 1  dx   -6  dy    0  quadro  633   caixa [-6, 18, -60, 0]
    ; dur  12  flags 1  dx   -4  dy    0  quadro  632   caixa [-8, 16, -60, 0]
    dc.b    $1E,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71
    dc.b    $04,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71
    dc.b    $04,$01,$FF,$FC,$00,$00,$F8,$10,$C4,$00,$02,$78
    dc.b    $04,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$79
    dc.b    $08,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$79
    dc.b    $0C,$01,$FF,$FC,$00,$00,$F8,$10,$C4,$00,$02,$78
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1385E

script_13868:                    ; 13868  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur  10  flags 1  dx   -6  dy    0  quadro  625   caixa [-6, 18, -60, 0]
    ; dur   8  flags 1  dx    5  dy    0  quadro  637   caixa [-5, -5, 40, 40]
    ; dur   8  flags 1  dx    5  dy    0  quadro  637   caixa [-5, -5, 40, 40]
    ; dur   8  flags 1  dx    5  dy    0  quadro  637   caixa [-5, -5, 40, 40]
    dc.b    $0A,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71
    dc.b    $08,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D
    dc.b    $08,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D
    dc.b    $08,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D
    dc.w    $8186,$0EE6,$8189,$F800,$8188,$0000,$8186,$00FA; 1389A
    dc.w    $0000,$00FF,$0000,$0000                     ; 138AA

script_138B2:                    ; 138B2  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur   8  flags 1  dx    5  dy    0  quadro  637   caixa [-5, -5, 40, 40]
    dc.b    $08,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D
    dc.w    $FFFF,$4E71,$4E71                           ; 138C0

; --------------------------------------------------------------------------------
sub_138C6:
    lea.l   $13918(pc), a0                          ; 138C6  41fa0050  tyris_flare_no_dragao_vermelho
    move.l  a0, $2(a6)                              ; 138CA  2d480002  manipulador
    move.w  #$f40c, $52(a6)                         ; 138CE  3d7cf40c0052
    move.b  #$44, $b(a6)                            ; 138D4  1d7c0044000b  paleta
    move.b  #$1, $24(a6)                            ; 138DA  1d7c00010024  duracao_do_passo
    move.b  #$10, $73(a6)                           ; 138E0  1d7c00100073  golpes_que_da
    move.b  #$30, $72(a6)                           ; 138E6  1d7c00300072  golpes_que_recebe
    bsr.w   sub_13E4A                               ; 138EC  6100055c
    jsr     libera_paleta                           ; 138F0  4eb90000400e  Libera a linha de paleta do objeto.
    jsr     aloca_paleta                            ; 138F6  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    move.l  a6, -(a7)                               ; 138FC  2f0e
    lea.l   $80(a6), a6                             ; 138FE  4dee0080  objeto_acoplado
    jsr     libera_paleta                           ; 13902  4eb90000400e  Libera a linha de paleta do objeto.
    jsr     aloca_paleta                            ; 13908  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    movea.l (a7)+, a6                               ; 1390E  2c5f
    moveq   #$14, d0                                ; 13910  7014
    jmp     monta_cavaleiro                         ; 13912  4ef90000af12

; --------------------------------------------------------------------------------
; Manipulador de objeto.
tyris_flare_no_dragao_vermelho:
    tst.b   $ec9f.w                                 ; 13918  4a38ec9f  magia_em_curso
    beq.b   loc_1392C                               ; 1391C  670e
    cmpi.b  #$2, $ec9f.w                            ; 1391E  0c380002ec9f  magia_em_curso
    beq.b   loc_1392C                               ; 13924  6706
    jmp     desenha_base_centro                     ; 13926  4ef9000041fa
loc_1392C:
    jsr     restaura_posicao                        ; 1392C  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    bclr.b  #$7, $d(a6)                             ; 13932  08ae0007000d
    movea.w $38(a6), a5                             ; 13938  3a6e0038  registro_de_ia
    tst.b   $79(a6)                                 ; 1393C  4a2e0079  golpe_recebido
    beq.b   loc_13958                               ; 13940  6716
    lea.l   $1407a(pc), a0                          ; 13942  41fa0736  tabela_de_reacoes_tyris_no_vermelho
    moveq   #$0, d0                                 ; 13946  7000
    move.b  $79(a6), d0                             ; 13948  102e0079  golpe_recebido
    subq.w  #$1, d0                                 ; 1394C  5340
    add.w   d0, d0                                  ; 1394E  d040
    add.w   d0, d0                                  ; 13950  d040
    movea.l (a0, d0.w), a0                          ; 13952  20700000
    jsr     (a0)                                    ; 13956  4e90
loc_13958:
    btst.b  #$3, $0(a6)                             ; 13958  082e00030000  flags
    bne.b   loc_1397C                               ; 1395E  661c
    cmpi.b  #$13, $22(a6)                           ; 13960  0c2e00130022  estado
    beq.b   loc_1397C                               ; 13966  6714
    cmpi.w  #$1500, $54(a6)                         ; 13968  0c6e15000054  altura_do_chao
    bcs.b   loc_1397C                               ; 1396E  650c
    cmpi.w  #$1400, $18(a6)                         ; 13970  0c6e14000018  y
    bcs.b   loc_1397C                               ; 13976  6504
    bsr.w   sub_13F2A                               ; 13978  610005b0
loc_1397C:
    move.b  $1e(a5), d6                             ; 1397C  1c2d001e
    move.b  $20(a5), d7                             ; 13980  1e2d0020
    not.b   d7                                      ; 13984  4607
    and.b   d6, d7                                  ; 13986  ce06
    lea.l   $13ffa(pc), a0                          ; 13988  41fa0670  tabela_de_estados_tyris_no_vermelho
    moveq   #$0, d0                                 ; 1398C  7000
    move.b  $22(a6), d0                             ; 1398E  102e0022  estado
    add.w   d0, d0                                  ; 13992  d040
    add.w   d0, d0                                  ; 13994  d040
    movea.l (a0, d0.w), a0                          ; 13996  20700000
    jmp     (a0)                                    ; 1399A  4ed0

; --------------------------------------------------------------------------------
sub_1399C:
    btst.b  #$0, d7                                 ; 1399C  08070000
    beq.b   loc_139BC                               ; 139A0  671a
    btst.b  #$4, $58(a6)                            ; 139A2  082e00040058  colisao
    beq.b   loc_139BC                               ; 139A8  6712
    tst.b   $30(a5)                                 ; 139AA  4a2d0030
    beq.b   loc_139BC                               ; 139AE  670c
    tst.b   $ec9f.w                                 ; 139B0  4a38ec9f  magia_em_curso
    bne.b   loc_139BC                               ; 139B4  6606
    jmp     magia_tyris                             ; 139B6  4ef9000077be
loc_139BC:
    move.w  #$1, ccr                                ; 139BC  44fc0001
    rts                                             ; 139C0  4e75
loc_139C2:
    move.b  #$2, $ec9f.w                            ; 139C2  11fc0002ec9f  magia_em_curso
    move.b  $ed09.w, $eca1.w                        ; 139C8  11f8ed09eca1
    move.b  #$1f, $22(a6)                           ; 139CE  1d7c001f0022  estado
    lea.l   $1412a(pc), a0                          ; 139D4  41fa0754  script_1412A
    bra.w   loc_13DB8                               ; 139D8  600003de

; --------------------------------------------------------------------------------
tyris_no_vermelho_estado_31:
    tst.b   $ec9f.w                                 ; 139DC  4a38ec9f  magia_em_curso
    bne.w   loc_13F9A                               ; 139E0  660005b8
    clr.b   $30(a5)                                 ; 139E4  422d0030
    bra.w   loc_139EC                               ; 139E8  60000002
loc_139EC:
    move.b  #$0, $22(a6)                            ; 139EC  1d7c00000022  estado
    lea.l   $14174(pc), a0                          ; 139F2  41fa0780  script_14174
    move.l  a0, $28(a6)                             ; 139F6  2d480028  script
    clr.b   $23(a6)                                 ; 139FA  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 139FE  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 13A04  7000
    move.w  d0, $40(a6)                             ; 13A06  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 13A0A  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 13A0E  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 13A12  3d40004a  alvo_vel_z
    moveq   #$0, d6                                 ; 13A16  7c00
    moveq   #$0, d7                                 ; 13A18  7e00

; --------------------------------------------------------------------------------
tyris_no_vermelho_estado_00:
    bsr.w   sub_1399C                               ; 13A1A  6100ff80
    bcc.w   loc_139C2                               ; 13A1E  6400ffa2
    btst.b  #$1, d7                                 ; 13A22  08070001
    bne.w   tyris_no_vermelho_estado_29             ; 13A26  6600036e
    btst.b  #$2, d7                                 ; 13A2A  08070002
    beq.b   loc_13A3A                               ; 13A2E  670a
    btst.b  #$4, $58(a6)                            ; 13A30  082e00040058  colisao
    bne.w   loc_13C78                               ; 13A36  66000240
loc_13A3A:
    andi.w  #$f0, d6                                ; 13A3A  024600f0
    bne.w   loc_13A46                               ; 13A3E  66000006
    bra.w   loc_13F9A                               ; 13A42  60000556
loc_13A46:
    move.b  #$1, $22(a6)                            ; 13A46  1d7c00010022  estado
    clr.b   $23(a6)                                 ; 13A4C  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 13A50  1d7c00010024  duracao_do_passo

; --------------------------------------------------------------------------------
tyris_no_vermelho_estado_01:
    bsr.w   sub_1399C                               ; 13A56  6100ff44
    bcc.w   loc_139C2                               ; 13A5A  6400ff66
    tst.b   $2d(a5)                                 ; 13A5E  4a2d002d
    bne.w   loc_13B5C                               ; 13A62  660000f8
    btst.b  #$1, d7                                 ; 13A66  08070001
    bne.w   tyris_no_vermelho_estado_29             ; 13A6A  6600032a
    btst.b  #$2, d7                                 ; 13A6E  08070002
    beq.b   loc_13A7E                               ; 13A72  670a
    btst.b  #$4, $58(a6)                            ; 13A74  082e00040058  colisao
    bne.w   loc_13C78                               ; 13A7A  660001fc
loc_13A7E:
    moveq   #$20, d0                                ; 13A7E  7020
    move.w  d0, $42(a6)                             ; 13A80  3d400042  acel_x
    move.w  d0, $48(a6)                             ; 13A84  3d400048  acel_z
    andi.w  #$f0, d6                                ; 13A88  024600f0
    bne.b   loc_13AB8                               ; 13A8C  662a
    subq.b  #$1, $25(a6)                            ; 13A8E  532e0025
    beq.w   loc_139EC                               ; 13A92  6700ff58
    moveq   #$0, d0                                 ; 13A96  7000
    move.w  d0, $44(a6)                             ; 13A98  3d400044  alvo_vel_x
    move.w  d0, $4a(a6)                             ; 13A9C  3d40004a  alvo_vel_z
    tst.w   $40(a6)                                 ; 13AA0  4a6e0040  vel_x
    bne.w   loc_13F9A                               ; 13AA4  660004f4
    tst.w   $46(a6)                                 ; 13AA8  4a6e0046  vel_z
    bne.w   loc_13F9A                               ; 13AAC  660004ec
    addq.b  #$1, $24(a6)                            ; 13AB0  522e0024  duracao_do_passo
    bra.w   loc_13F9A                               ; 13AB4  600004e4
loc_13AB8:
    move.b  #$3c, $25(a6)                           ; 13AB8  1d7c003c0025
    move.b  d6, d0                                  ; 13ABE  1006
    andi.b  #$c0, d0                                ; 13AC0  020000c0
    beq.b   loc_13AFC                               ; 13AC4  6736
    move.b  d6, d0                                  ; 13AC6  1006
    andi.b  #$30, d0                                ; 13AC8  02000030
    beq.b   loc_13B1E                               ; 13ACC  6750
    moveq   #$16, d0                                ; 13ACE  7016
    move.w  d0, $42(a6)                             ; 13AD0  3d400042  acel_x
    move.w  d0, $48(a6)                             ; 13AD4  3d400048  acel_z
    move.w  #$fef0, $44(a6)                         ; 13AD8  3d7cfef00044  alvo_vel_x
    move.w  #$110, $4a(a6)                          ; 13ADE  3d7c0110004a  alvo_vel_z
    bset.b  #$4, $c(a6)                             ; 13AE4  08ee0004000c  direcao(b7)/costas(b4)
    btst.b  #$4, d6                                 ; 13AEA  08060004
    bne.b   loc_13B2E                               ; 13AEE  663e
    neg.w   $4a(a6)                                 ; 13AF0  446e004a  alvo_vel_z
    bclr.b  #$4, $c(a6)                             ; 13AF4  08ae0004000c  direcao(b7)/costas(b4)
    bra.b   loc_13B2E                               ; 13AFA  6032
loc_13AFC:
    clr.w   $44(a6)                                 ; 13AFC  426e0044  alvo_vel_x
    move.w  #$180, $4a(a6)                          ; 13B00  3d7c0180004a  alvo_vel_z
    bset.b  #$4, $c(a6)                             ; 13B06  08ee0004000c  direcao(b7)/costas(b4)
    btst.b  #$4, d6                                 ; 13B0C  08060004
    bne.b   loc_13B44                               ; 13B10  6632
    neg.w   $4a(a6)                                 ; 13B12  446e004a  alvo_vel_z
    bclr.b  #$4, $c(a6)                             ; 13B16  08ae0004000c  direcao(b7)/costas(b4)
    bra.b   loc_13B44                               ; 13B1C  6026
loc_13B1E:
    bset.b  #$4, $c(a6)                             ; 13B1E  08ee0004000c  direcao(b7)/costas(b4)
    clr.w   $4a(a6)                                 ; 13B24  426e004a  alvo_vel_z
    move.w  #$fe80, $44(a6)                         ; 13B28  3d7cfe800044  alvo_vel_x
loc_13B2E:
    bset.b  #$7, $c(a6)                             ; 13B2E  08ee0007000c  direcao(b7)/costas(b4)
    btst.b  #$7, d6                                 ; 13B34  08060007
    bne.b   loc_13B44                               ; 13B38  660a
    neg.w   $44(a6)                                 ; 13B3A  446e0044  alvo_vel_x
    bclr.b  #$7, $c(a6)                             ; 13B3E  08ae0007000c  direcao(b7)/costas(b4)
loc_13B44:
    lea.l   $1418e(pc), a0                          ; 13B44  41fa0648  script_1418E
    btst.b  #$4, $c(a6)                             ; 13B48  082e0004000c  direcao(b7)/costas(b4)
    bne.b   loc_13B54                               ; 13B4E  6604
    lea.l   $141d8(pc), a0                          ; 13B50  41fa0686  script_141D8
loc_13B54:
    move.l  a0, $28(a6)                             ; 13B54  2d480028  script
    bra.w   loc_13F9A                               ; 13B58  60000440
loc_13B5C:
    move.b  #$2, $22(a6)                            ; 13B5C  1d7c00020022  estado
    moveq   #$0, d0                                 ; 13B62  7000
    move.w  d0, $46(a6)                             ; 13B64  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 13B68  3d40004a  alvo_vel_z
    move.b  d0, $23(a6)                             ; 13B6C  1d400023  passo_do_script
    move.b  #$1, $24(a6)                            ; 13B70  1d7c00010024  duracao_do_passo
    lea.l   $14222(pc), a0                          ; 13B76  41fa06aa  script_14222
    move.l  a0, $28(a6)                             ; 13B7A  2d480028  script

; --------------------------------------------------------------------------------
tyris_no_vermelho_estado_02:
    bsr.w   sub_1399C                               ; 13B7E  6100fe1c
    bcc.w   loc_139C2                               ; 13B82  6400fe3e
    btst.b  #$1, d7                                 ; 13B86  08070001
    bne.w   loc_13BFE                               ; 13B8A  66000072
    btst.b  #$2, d7                                 ; 13B8E  08070002
    beq.b   loc_13BB0                               ; 13B92  671c
    btst.b  #$4, $58(a6)                            ; 13B94  082e00040058  colisao
    beq.b   loc_13BB0                               ; 13B9A  6714
    move.w  #$100, d0                               ; 13B9C  303c0100
    tst.w   $40(a6)                                 ; 13BA0  4a6e0040  vel_x
    bpl.b   loc_13BA8                               ; 13BA4  6a02
    neg.w   d0                                      ; 13BA6  4440
loc_13BA8:
    move.w  d0, $40(a6)                             ; 13BA8  3d400040  vel_x
    bra.w   loc_13C70                               ; 13BAC  600000c2
loc_13BB0:
    move.b  $58(a6), d0                             ; 13BB0  102e0058  colisao
    andi.w  #$c0, d0                                ; 13BB4  024000c0
    bne.w   loc_139EC                               ; 13BB8  6600fe32
    andi.w  #$f0, d6                                ; 13BBC  024600f0
    move.w  #$80, $42(a6)                           ; 13BC0  3d7c00800042  acel_x
    cmpi.w  #$80, d6                                ; 13BC6  0c460080
    beq.b   loc_13BEE                               ; 13BCA  6722
    cmpi.w  #$40, d6                                ; 13BCC  0c460040
    beq.b   loc_13BDE                               ; 13BD0  670c
    lea.l   $1418e(pc), a0                          ; 13BD2  41fa05ba  script_1418E
    move.l  a0, $28(a6)                             ; 13BD6  2d480028  script
    bra.w   loc_13A46                               ; 13BDA  6000fe6a
loc_13BDE:
    bclr.b  #$7, $c(a6)                             ; 13BDE  08ae0007000c  direcao(b7)/costas(b4)
    move.w  #$400, $44(a6)                          ; 13BE4  3d7c04000044  alvo_vel_x
    bra.w   loc_13F9A                               ; 13BEA  600003ae
loc_13BEE:
    bset.b  #$7, $c(a6)                             ; 13BEE  08ee0007000c  direcao(b7)/costas(b4)
    move.w  #$fc00, $44(a6)                         ; 13BF4  3d7cfc000044  alvo_vel_x
    bra.w   loc_13F9A                               ; 13BFA  6000039e
loc_13BFE:
    move.b  #$3, $22(a6)                            ; 13BFE  1d7c00030022  estado
    move.w  #$fd00, $4c(a6)                         ; 13C04  3d7cfd00004c  vel_y
    clr.b   $23(a6)                                 ; 13C0A  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 13C0E  1d7c00010024  duracao_do_passo
    lea.l   $142e6(pc), a0                          ; 13C14  41fa06d0  script_142E6
    move.l  a0, $28(a6)                             ; 13C18  2d480028  script
    bclr.b  #$4, $58(a6)                            ; 13C1C  08ae00040058  colisao
    clr.b   $25(a6)                                 ; 13C22  422e0025

; --------------------------------------------------------------------------------
tyris_no_vermelho_estado_03:
    btst.b  #$4, $58(a6)                            ; 13C26  082e00040058  colisao
    bne.b   loc_13C58                               ; 13C2C  662a
    tst.b   $25(a6)                                 ; 13C2E  4a2e0025
    bne.b   loc_13C4C                               ; 13C32  6618
    move.b  $58(a6), d0                             ; 13C34  102e0058  colisao
    andi.w  #$c0, d0                                ; 13C38  024000c0
    bne.b   loc_13C4C                               ; 13C3C  660e
    moveq   #$1, d5                                 ; 13C3E  7a01
    move.l  a5, -(a7)                               ; 13C40  2f0d
    moveq   #$0, d0                                 ; 13C42  7000
    movea.l (a7)+, a5                               ; 13C44  2a5f
    tst.b   d0                                      ; 13C46  4a00
    beq.w   loc_13F9A                               ; 13C48  67000350
loc_13C4C:
    clr.w   $40(a6)                                 ; 13C4C  426e0040  vel_x
    clr.w   $44(a6)                                 ; 13C50  426e0044  alvo_vel_x
    bra.w   loc_13F9A                               ; 13C54  60000344
loc_13C58:
    move.b  #$80, d6                                ; 13C58  1c3c0080
    moveq   #$0, d7                                 ; 13C5C  7e00
    btst.b  #$7, $c(a6)                             ; 13C5E  082e0007000c  direcao(b7)/costas(b4)
    bne.w   loc_13A46                               ; 13C64  6600fde0
    move.b  #$40, d6                                ; 13C68  1c3c0040
    bra.w   loc_13A46                               ; 13C6C  6000fdd8
loc_13C70:
    move.b  #$5, $22(a6)                            ; 13C70  1d7c00050022  estado
    bra.b   loc_13C7E                               ; 13C76  6006
loc_13C78:
    move.b  #$4, $22(a6)                            ; 13C78  1d7c00040022  estado
loc_13C7E:
    lea.l   $14300(pc), a0                          ; 13C7E  41fa0680  script_14300
    move.l  a0, $28(a6)                             ; 13C82  2d480028  script
    move.b  #$7, $24(a6)                            ; 13C86  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 13C8C  7000
    move.b  d0, $23(a6)                             ; 13C8E  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 13C92  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 13C96  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 13C9A  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 13C9E  3d400046  vel_z
    move.w  d0, $48(a6)                             ; 13CA2  3d400048  acel_z
    move.w  d0, $4a(a6)                             ; 13CA6  3d40004a  alvo_vel_z
    bclr.b  #$4, $58(a6)                            ; 13CAA  08ae00040058  colisao

; --------------------------------------------------------------------------------
tyris_no_vermelho_estado_04:
    cmpi.b  #$1, $23(a6)                            ; 13CB0  0c2e00010023  passo_do_script
    bcs.w   loc_13F9A                               ; 13CB6  650002e2
    bne.b   loc_13D06                               ; 13CBA  664a
    cmpi.b  #$1, $24(a6)                            ; 13CBC  0c2e00010024  duracao_do_passo
    bne.w   loc_13F9A                               ; 13CC2  660002d6
    move.w  #$fa00, d0                              ; 13CC6  303cfa00
    cmpi.b  #$4, $22(a6)                            ; 13CCA  0c2e00040022  estado
    beq.b   loc_13CD6                               ; 13CD0  6704
    move.w  #$f800, d0                              ; 13CD2  303cf800
loc_13CD6:
    move.w  d0, $4c(a6)                             ; 13CD6  3d40004c  vel_y
    andi.w  #$c0, d6                                ; 13CDA  024600c0
    beq.w   loc_13F9A                               ; 13CDE  670002ba
    move.w  #$ff00, d1                              ; 13CE2  323cff00
    bset.b  #$7, $c(a6)                             ; 13CE6  08ee0007000c  direcao(b7)/costas(b4)
    btst.b  #$7, d6                                 ; 13CEC  08060007
    bne.b   loc_13CFA                               ; 13CF0  6608
    bclr.b  #$7, $c(a6)                             ; 13CF2  08ae0007000c  direcao(b7)/costas(b4)
    neg.w   d1                                      ; 13CF8  4441
loc_13CFA:
    move.w  d1, $40(a6)                             ; 13CFA  3d410040  vel_x
    move.w  d1, $44(a6)                             ; 13CFE  3d410044  alvo_vel_x
    bra.w   loc_13F9A                               ; 13D02  60000296
loc_13D06:
    btst.b  #$4, $58(a6)                            ; 13D06  082e00040058  colisao
    bne.b   loc_13D58                               ; 13D0C  664a
    move.b  #$ff, $24(a6)                           ; 13D0E  1d7c00ff0024  duracao_do_passo
    move.b  #$2, $23(a6)                            ; 13D14  1d7c00020023  passo_do_script
    tst.b   $4c(a6)                                 ; 13D1A  4a2e004c  vel_y
    bmi.b   loc_13D26                               ; 13D1E  6b06
    move.b  #$3, $23(a6)                            ; 13D20  1d7c00030023  passo_do_script
loc_13D26:
    clr.w   $44(a6)                                 ; 13D26  426e0044  alvo_vel_x
    move.w  #$10, $42(a6)                           ; 13D2A  3d7c00100042  acel_x
    andi.w  #$c0, d6                                ; 13D30  024600c0
    beq.w   loc_13F9A                               ; 13D34  67000264
    move.w  #$ff00, d1                              ; 13D38  323cff00
    bset.b  #$7, $c(a6)                             ; 13D3C  08ee0007000c  direcao(b7)/costas(b4)
    btst.b  #$7, d6                                 ; 13D42  08060007
    bne.b   loc_13D50                               ; 13D46  6608
    bclr.b  #$7, $c(a6)                             ; 13D48  08ae0007000c  direcao(b7)/costas(b4)
    neg.w   d1                                      ; 13D4E  4441
loc_13D50:
    move.w  d1, $44(a6)                             ; 13D50  3d410044  alvo_vel_x
    bra.w   loc_13F9A                               ; 13D54  60000244
loc_13D58:
    cmpi.b  #$4, $23(a6)                            ; 13D58  0c2e00040023  passo_do_script
    beq.b   loc_13D88                               ; 13D5E  6728
    move.b  #$4, $22(a6)                            ; 13D60  1d7c00040022  estado
    lea.l   $14300(pc), a0                          ; 13D66  41fa0598  script_14300
    move.l  a0, $28(a6)                             ; 13D6A  2d480028  script
    move.b  #$4, $23(a6)                            ; 13D6E  1d7c00040023  passo_do_script
    move.b  #$7, $24(a6)                            ; 13D74  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 13D7A  7000
    move.w  d0, $40(a6)                             ; 13D7C  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 13D80  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 13D84  3d400044  alvo_vel_x
loc_13D88:
    cmpi.b  #$1, $24(a6)                            ; 13D88  0c2e00010024  duracao_do_passo
    beq.w   loc_139EC                               ; 13D8E  6700fc5c
    bra.w   loc_13F9A                               ; 13D92  60000206

; --------------------------------------------------------------------------------
tyris_no_vermelho_estado_29:
    lea.l   $140aa(pc), a1                          ; 13D96  43fa0312  tabela_de_alcance_dos_golpes_tyris_no_vermelho
    jsr     jogador_escolhe_ataque                  ; 13D9A  4eb90000a98e  Jogador: testa os inimigos e escolhe o golpe conforme distancia e estado do alvo.
    lea.l   $140c6(pc), a0                          ; 13DA0  41fa0324  tabela_de_golpes_tyris_no_vermelho
    add.w   d3, d3                                  ; 13DA4  d643
    add.w   d3, d3                                  ; 13DA6  d643
    movea.l (a0, d3.w), a0                          ; 13DA8  20703000
    jmp     (a0)                                    ; 13DAC  4ed0

; --------------------------------------------------------------------------------
tyris_no_vermelho_golpe_0:
    move.b  #$16, $22(a6)                           ; 13DAE  1d7c00160022  estado
    lea.l   $1426c(pc), a0                          ; 13DB4  41fa04b6  script_1426C
loc_13DB8:
    move.l  a0, $28(a6)                             ; 13DB8  2d480028  script
    move.b  #$1, $24(a6)                            ; 13DBC  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 13DC2  7000
    move.b  d0, $23(a6)                             ; 13DC4  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 13DC8  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 13DCC  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 13DD0  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 13DD4  3d400046  vel_z
    move.w  d0, $48(a6)                             ; 13DD8  3d400048  acel_z
    move.w  d0, $4a(a6)                             ; 13DDC  3d40004a  alvo_vel_z

; --------------------------------------------------------------------------------
tyris_no_vermelho_estado_20:
    tst.b   $23(a6)                                 ; 13DE0  4a2e0023  passo_do_script
    bne.w   loc_13E22                               ; 13DE4  6600003c
    cmpi.b  #$2, $24(a6)                            ; 13DE8  0c2e00020024  duracao_do_passo
    bcs.w   loc_13F9A                               ; 13DEE  650001aa
    beq.w   loc_139EC                               ; 13DF2  6700fbf8
    bsr.w   sub_1399C                               ; 13DF6  6100fba4
    bcc.w   loc_139C2                               ; 13DFA  6400fbc6
    btst.b  #$1, d7                                 ; 13DFE  08070001
    bne.w   tyris_no_vermelho_estado_29             ; 13E02  6600ff92
    btst.b  #$2, d7                                 ; 13E06  08070002
    beq.b   loc_13E16                               ; 13E0A  670a
    btst.b  #$4, $58(a6)                            ; 13E0C  082e00040058  colisao
    bne.w   loc_13C78                               ; 13E12  6600fe64
loc_13E16:
    andi.w  #$f0, d6                                ; 13E16  024600f0
    bne.w   loc_13A46                               ; 13E1A  6600fc2a
    bra.w   loc_13F9A                               ; 13E1E  6000017a
loc_13E22:
    cmpi.b  #$3, $23(a6)                            ; 13E22  0c2e00030023  passo_do_script
    bne.w   loc_13F9A                               ; 13E28  66000170
    cmpi.b  #$1, $24(a6)                            ; 13E2C  0c2e00010024  duracao_do_passo
    bne.w   loc_13F9A                               ; 13E32  66000166
    jsr     sub_32058                               ; 13E36  4eb900032058
    bcc.w   loc_13F9A                               ; 13E3C  6400015c
    move.b  #$5, $23(a6)                            ; 13E40  1d7c00050023  passo_do_script
    bra.w   loc_13F9A                               ; 13E46  60000152

; --------------------------------------------------------------------------------
sub_13E4A:
    move.b  #$b, $22(a6)                            ; 13E4A  1d7c000b0022  estado
    lea.l   $143ae(pc), a0                          ; 13E50  41fa055c  script_143AE
    move.b  #$ff, $79(a6)                           ; 13E54  1d7c00ff0079  golpe_recebido
    clr.b   $7a(a6)                                 ; 13E5A  422e007a
    bra.b   loc_13E84                               ; 13E5E  6024

; --------------------------------------------------------------------------------
tyris_no_vermelho_reacao_00:
    moveq   #$95, d0                                ; 13E60  7095
    jsr     toca_som                                ; 13E62  4eb900003616  Poe o comando D0 na fila $EC40.
    jsr     sub_3185C                               ; 13E68  4eb90003185c
    jmp     sub_10C32                               ; 13E6E  4ef900010c32

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_13E74:
    move.b  #$6, $22(a6)                            ; 13E74  1d7c00060022  estado
    lea.l   $1435a(pc), a0                          ; 13E7A  41fa04de  script_1435A
    move.b  #$ff, $79(a6)                           ; 13E7E  1d7c00ff0079  golpe_recebido
loc_13E84:
    move.b  $79(a6), $7b(a6)                        ; 13E84  1d6e0079007b  golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                 ; 13E8A  422e0079  golpe_recebido
    move.l  a0, $28(a6)                             ; 13E8E  2d480028  script
    clr.b   $23(a6)                                 ; 13E92  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 13E96  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 13E9C  7000
    move.w  d0, $40(a6)                             ; 13E9E  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 13EA2  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 13EA6  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 13EAA  3d40004a  alvo_vel_z
    move.b  $7a(a6), d0                             ; 13EAE  102e007a
    jmp     desconta_energia                        ; 13EB2  4ef90000c726

; --------------------------------------------------------------------------------
tyris_no_vermelho_estado_06:
    tst.b   $23(a6)                                 ; 13EB8  4a2e0023  passo_do_script
    bne.w   loc_13F9A                               ; 13EBC  660000dc
    cmpi.b  #$2, $24(a6)                            ; 13EC0  0c2e00020024  duracao_do_passo
    bne.w   loc_13F9A                               ; 13EC6  660000d2
    clr.b   $7b(a6)                                 ; 13ECA  422e007b  vulnerabilidade
    bra.w   loc_139EC                               ; 13ECE  6000fb1c

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_13ED2:
    tst.b   $70(a6)                                 ; 13ED2  4a2e0070  energia
    beq.w   sub_13F2A                               ; 13ED6  67000052
    move.b  #$ff, $7b(a6)                           ; 13EDA  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 13EE0  422e0079  golpe_recebido
    move.b  #$12, $22(a6)                           ; 13EE4  1d7c00120022  estado
    lea.l   $143f8(pc), a0                          ; 13EEA  41fa050c  script_143F8
    move.l  a0, $28(a6)                             ; 13EEE  2d480028  script
    clr.b   $23(a6)                                 ; 13EF2  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 13EF6  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 13EFC  7000
    move.w  d0, $40(a6)                             ; 13EFE  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 13F02  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 13F06  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 13F0A  3d40004a  alvo_vel_z
    rts                                             ; 13F0E  4e75

; --------------------------------------------------------------------------------
tyris_no_vermelho_estado_18:
    tst.b   $23(a6)                                 ; 13F10  4a2e0023  passo_do_script
    bne.w   loc_13F9A                               ; 13F14  66000084
    cmpi.b  #$2, $24(a6)                            ; 13F18  0c2e00020024  duracao_do_passo
    bne.w   loc_13F9A                               ; 13F1E  6600007a
    clr.b   $7b(a6)                                 ; 13F22  422e007b  vulnerabilidade
    bra.w   loc_139EC                               ; 13F26  6000fac4

; --------------------------------------------------------------------------------
sub_13F2A:
    jsr     sub_0A824                               ; 13F2A  4eb90000a824
    clr.b   $70(a6)                                 ; 13F30  422e0070  energia
    move.b  #$ff, $7b(a6)                           ; 13F34  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 13F3A  422e0079  golpe_recebido
    move.b  #$13, $22(a6)                           ; 13F3E  1d7c00130022  estado
    lea.l   $143f8(pc), a0                          ; 13F44  41fa04b2  script_143F8
    move.l  a0, $28(a6)                             ; 13F48  2d480028  script
    clr.b   $23(a6)                                 ; 13F4C  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 13F50  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 13F56  7000
    move.w  d0, $40(a6)                             ; 13F58  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 13F5C  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 13F60  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 13F64  3d40004a  alvo_vel_z
    rts                                             ; 13F68  4e75

; --------------------------------------------------------------------------------
tyris_no_vermelho_estado_19:
    tst.b   $23(a6)                                 ; 13F6A  4a2e0023  passo_do_script
    bne.w   loc_13F9A                               ; 13F6E  6600002a
    cmpi.b  #$2, $24(a6)                            ; 13F72  0c2e00020024  duracao_do_passo
    bne.w   loc_13F9A                               ; 13F78  66000020
    jsr     libera_paleta                           ; 13F7C  4eb90000400e  Libera a linha de paleta do objeto.
    clr.b   $7b(a6)                                 ; 13F82  422e007b  vulnerabilidade
    movea.w $1c(a5), a0                             ; 13F86  306d001c
    bset.b  #$5, (a0)                               ; 13F8A  08d00005
    jsr     oculta_sprite                           ; 13F8E  4eb900004400  Marca o registro de sprite como escondido.
    clr.w   $0(a6)                                  ; 13F94  426e0000  flags
    rts                                             ; 13F98  4e75
loc_13F9A:
    jsr     acelera_x                               ; 13F9A  4eb9000045c4  Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z                               ; 13FA0  4eb9000045d8  Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade                               ; 13FA6  4eb900004626  Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao                         ; 13FAC  4eb90000458e  Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     sub_0AF7A                               ; 13FB2  4eb90000af7a
    jsr     colisao_cenario                         ; 13FB8  4eb90000c42c  Compara com o mapa de alturas.
    jsr     script_com_caixa_salvando               ; 13FBE  4eb90000bd54  Salva a posicao base e cai em $BD66.
    jsr     aplica_golpe                            ; 13FC4  4eb90000ad26  Colisao golpe contra corpo; escreve +$79 no alvo.
    tst.b   d0                                      ; 13FCA  4a00
    beq.b   loc_13FDC                               ; 13FCC  670e
    cmpi.b  #$3, $22(a6)                            ; 13FCE  0c2e00030022  estado
    bne.b   loc_13FDC                               ; 13FD4  6606
    move.b  #$1, $25(a6)                            ; 13FD6  1d7c00010025
loc_13FDC:
    jmp     desenha_base_centro                     ; 13FDC  4ef9000041fa
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 13FE2
    dc.w    $4E71,$4E71,$4E71,$4E71                     ; 13FF2

tabela_de_estados_tyris_no_vermelho:            ; 13FFA
    dc.l    tyris_no_vermelho_estado_00                 ; [00] $13A1A
    dc.l    tyris_no_vermelho_estado_01                 ; [01] $13A56
    dc.l    tyris_no_vermelho_estado_02                 ; [02] $13B7E
    dc.l    tyris_no_vermelho_estado_03                 ; [03] $13C26
    dc.l    tyris_no_vermelho_estado_04                 ; [04] $13CB0
    dc.l    tyris_no_vermelho_estado_04                 ; [05] $13CB0
    dc.l    tyris_no_vermelho_estado_06                 ; [06] $13EB8
    dc.l    tyris_no_vermelho_estado_06                 ; [07] $13EB8
    dc.l    tyris_no_vermelho_estado_06                 ; [08] $13EB8
    dc.l    tyris_no_vermelho_estado_06                 ; [09] $13EB8
    dc.l    tyris_no_vermelho_estado_06                 ; [10] $13EB8
    dc.l    tyris_no_vermelho_estado_06                 ; [11] $13EB8
    dc.l    tyris_no_vermelho_estado_06                 ; [12] $13EB8
    dc.l    tyris_no_vermelho_estado_06                 ; [13] $13EB8
    dc.l    tyris_no_vermelho_estado_06                 ; [14] $13EB8
    dc.l    tyris_no_vermelho_estado_06                 ; [15] $13EB8
    dc.l    tyris_no_vermelho_estado_06                 ; [16] $13EB8
    dc.l    tyris_no_vermelho_estado_06                 ; [17] $13EB8
    dc.l    tyris_no_vermelho_estado_18                 ; [18] $13F10
    dc.l    tyris_no_vermelho_estado_19                 ; [19] $13F6A
    dc.l    tyris_no_vermelho_estado_20                 ; [20] $13DE0
    dc.l    tyris_no_vermelho_estado_20                 ; [21] $13DE0
    dc.l    tyris_no_vermelho_estado_20                 ; [22] $13DE0
    dc.l    tyris_no_vermelho_estado_20                 ; [23] $13DE0
    dc.l    tyris_no_vermelho_estado_20                 ; [24] $13DE0
    dc.l    tyris_no_vermelho_estado_20                 ; [25] $13DE0
    dc.l    tyris_no_vermelho_estado_20                 ; [26] $13DE0
    dc.l    tyris_no_vermelho_estado_20                 ; [27] $13DE0
    dc.l    tyris_no_vermelho_estado_20                 ; [28] $13DE0
    dc.l    tyris_no_vermelho_estado_29                 ; [29] $13D96
    dc.l    tyris_no_vermelho_estado_29                 ; [30] $13D96
    dc.l    tyris_no_vermelho_estado_31                 ; [31] $139DC

tabela_de_reacoes_tyris_no_vermelho:            ; 1407A
    dc.l    tyris_no_vermelho_reacao_00                 ; [00] $13E60
    dc.l    tyris_no_vermelho_reacao_00                 ; [01] $13E60
    dc.l    tyris_no_vermelho_reacao_00                 ; [02] $13E60
    dc.l    tyris_no_vermelho_reacao_00                 ; [03] $13E60
    dc.l    tyris_no_vermelho_reacao_00                 ; [04] $13E60
    dc.l    tyris_no_vermelho_reacao_00                 ; [05] $13E60
    dc.l    tyris_no_vermelho_reacao_00                 ; [06] $13E60
    dc.l    tyris_no_vermelho_reacao_00                 ; [07] $13E60
    dc.l    tyris_no_vermelho_reacao_00                 ; [08] $13E60
    dc.l    tyris_no_vermelho_reacao_00                 ; [09] $13E60
    dc.l    tyris_no_vermelho_reacao_00                 ; [10] $13E60
    dc.l    tyris_no_vermelho_reacao_00                 ; [11] $13E60
tabela_de_alcance_dos_golpes_tyris_no_vermelho:            ; 140AA
    dc.l    script_1426C                                ; [00] $1426C
    dc.l    script_1426C                                ; [01] $1426C
    dc.l    script_1426C                                ; [02] $1426C
    dc.l    script_1426C                                ; [03] $1426C
    dc.l    script_1426C                                ; [04] $1426C
    dc.l    script_1426C                                ; [05] $1426C
    dc.l    script_1426C                                ; [06] $1426C
tabela_de_golpes_tyris_no_vermelho:            ; 140C6
    dc.l    tyris_no_vermelho_golpe_0                   ; [00] $13DAE
    dc.l    tyris_no_vermelho_golpe_0                   ; [01] $13DAE
    dc.l    tyris_no_vermelho_golpe_0                   ; [02] $13DAE
    dc.l    tyris_no_vermelho_golpe_0                   ; [03] $13DAE
    dc.l    tyris_no_vermelho_golpe_0                   ; [04] $13DAE
    dc.l    tyris_no_vermelho_golpe_0                   ; [05] $13DAE
    dc.l    tyris_no_vermelho_golpe_0                   ; [06] $13DAE
    dc.w    $0000,$0000,$0100,$0000,$FF00,$0000,$0000,$0000; 140E2
    dc.w    $0000,$FF00,$00B5,$FF4B,$FF4B,$FF4B,$0000,$0000; 140F2
    dc.w    $0000,$0100,$00B5,$00B5,$FF4B,$00B5,$0000,$0000; 14102
    dc.w    $0000,$0000,$0000,$0000,$0000,$0000,$0000,$0000; 14112
    dc.w    $0000,$00FF,$0000,$0000                     ; 14122

script_1412A:                    ; 1412A  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur 255  flags 1  dx    5  dy    0  quadro  637   caixa [-5, -5, 40, 40]
    ; dur   6  flags 1  dx    5  dy    0  quadro  637   caixa [-5, -5, 40, 40]
    ; dur 255  flags 1  dx    5  dy    0  quadro  637   caixa [-5, -5, 40, 40]
    ; dur 255  flags 1  dx    5  dy    0  quadro  637   caixa [-5, -5, 40, 40]
    dc.b    $FF,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D
    dc.b    $06,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D
    dc.b    $FF,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D
    dc.b    $FF,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D
    dc.w    $8342,$F100,$8341,$F700,$8342,$F100,$8342,$F100; 1415C
    dc.w    $0000,$00FF,$0000,$0000                     ; 1416C

script_14174:                    ; 14174  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur   6  flags 1  dx   -6  dy    0  quadro  625   caixa [-6, 18, -60, 0]
    dc.b    $06,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71
    dc.w    $8186,$0EE6,$0000,$00FF,$0000,$0000         ; 14182

script_1418E:                    ; 1418E  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   6  flags 1  dx   10  dy   11  quadro  613   caixa [-22, 2, -71, -11]
    ; dur   6  flags 1  dx    9  dy   12  quadro  614   caixa [-21, 3, -72, -12]
    ; dur   6  flags 1  dx    6  dy    2  quadro  615   caixa [-18, 6, -62, -2]
    ; dur   6  flags 1  dx    7  dy    3  quadro  616   caixa [-19, 5, -63, -3]
    dc.b    $06,$01,$00,$0A,$00,$0B,$EA,$02,$B9,$F5,$02,$65
    dc.b    $06,$01,$00,$09,$00,$0C,$EB,$03,$B8,$F4,$02,$66
    dc.b    $06,$01,$00,$06,$00,$02,$EE,$06,$C2,$FE,$02,$67
    dc.b    $06,$01,$00,$07,$00,$03,$ED,$05,$C1,$FD,$02,$68
    dc.w    $8184,$FCE8,$8184,$FDE8,$8184,$00F1,$8184,$FFF1; 141C0
    dc.w    $0000,$00FF,$0000,$0000                     ; 141D0

script_141D8:                    ; 141D8  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   6  flags 1  dx   -5  dy    0  quadro  617   caixa [-7, 17, -60, 0]
    ; dur   6  flags 1  dx   -6  dy    5  quadro  618   caixa [-6, 18, -65, -5]
    ; dur   6  flags 1  dx    4  dy    3  quadro  619   caixa [-16, 8, -63, -3]
    ; dur   6  flags 1  dx   -4  dy    3  quadro  620   caixa [-8, 16, -63, -3]
    dc.b    $06,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$69
    dc.b    $06,$01,$FF,$FA,$00,$05,$FA,$12,$BF,$FB,$02,$6A
    dc.b    $06,$01,$00,$04,$00,$03,$F0,$08,$C1,$FD,$02,$6B
    dc.b    $06,$01,$FF,$FC,$00,$03,$F8,$10,$C1,$FD,$02,$6C
    dc.w    $8185,$0CEE,$8185,$0DEA,$8185,$03EB,$8185,$0BEC; 1420A
    dc.w    $0000,$00FF,$0000,$0000                     ; 1421A

script_14222:                    ; 14222  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   4  flags 1  dx    2  dy    0  quadro  621   caixa [-14, 10, -60, 0]
    ; dur   4  flags 1  dx   -5  dy    0  quadro  622   caixa [-7, 17, -60, 0]
    ; dur   4  flags 1  dx   -2  dy   -2  quadro  623   caixa [-10, 14, -58, 2]
    ; dur   4  flags 1  dx   -5  dy   -2  quadro  624   caixa [-7, 17, -58, 2]
    dc.b    $04,$01,$00,$02,$00,$00,$F2,$0A,$C4,$00,$02,$6D
    dc.b    $04,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$6E
    dc.b    $04,$01,$FF,$FE,$FF,$FE,$F6,$0E,$C6,$02,$02,$6F
    dc.b    $04,$01,$FF,$FB,$FF,$FE,$F9,$11,$C6,$02,$02,$70
    dc.w    $8186,$05E6,$8186,$0CE4,$8186,$09E8,$8186,$0CE6; 14254
    dc.w    $0000,$00FF,$0000,$0000                     ; 14264

script_1426C:                    ; 1426C  script de 12 bytes por passo, 7 passos
    dc.w    7
    ; dur  30  flags 1  dx   -6  dy    0  quadro  625   caixa [-6, 18, -60, 0]
    ; dur   4  flags 1  dx   -6  dy    0  quadro  625   caixa [-6, 18, -60, 0]
    ; dur   4  flags 1  dx    0  dy    0  quadro  626   caixa [-12, 12, -60, 0]
    ; dur   8  flags 1  dx    4  dy    0  quadro  627   caixa [-16, 8, -60, 0]
    ; dur   8  flags 1  dx    8  dy    0  quadro  628   caixa [-20, 4, -60, 0]
    ; dur  16  flags 1  dx    4  dy    0  quadro  627   caixa [-16, 8, -60, 0]
    ; dur   4  flags 1  dx    0  dy    0  quadro  626   caixa [-12, 12, -60, 0]
    dc.b    $1E,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71
    dc.b    $04,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71
    dc.b    $04,$01,$00,$00,$00,$00,$F4,$0C,$C4,$00,$02,$72
    dc.b    $08,$01,$00,$04,$00,$00,$F0,$08,$C4,$00,$02,$73
    dc.b    $08,$01,$00,$08,$00,$00,$EC,$04,$C4,$00,$02,$74
    dc.b    $10,$01,$00,$04,$00,$00,$F0,$08,$C4,$00,$02,$73
    dc.b    $04,$01,$00,$00,$00,$00,$F4,$0C,$C4,$00,$02,$72
    dc.w    $8186,$0EE6,$8186,$0EE6,$8186,$08E7,$8186,$04E8; 142C2
    dc.w    $8186,$FFE8,$8186,$04E8,$8186,$08E7,$0504,$0000; 142D2
    dc.w    $0034,$D0F0                                 ; 142E2

script_142E6:                    ; 142E6  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur 255  flags 1  dx    0  dy   -4  quadro  636   caixa [-12, 12, -56, 4]
    dc.b    $FF,$01,$00,$00,$FF,$FC,$F4,$0C,$C8,$04,$02,$7C
    dc.w    $8186,$07EA,$0000,$00FF,$0000,$0000         ; 142F4

script_14300:                    ; 14300  script de 12 bytes por passo, 5 passos
    dc.w    5
    ; dur   2  flags 1  dx   13  dy    0  quadro  634   caixa [-25, -1, -60, 0]
    ; dur   2  flags 1  dx   13  dy    0  quadro  634   caixa [-25, -1, -60, 0]
    ; dur  60  flags 1  dx   13  dy    0  quadro  634   caixa [-25, -1, -60, 0]
    ; dur  60  flags 1  dx    2  dy    0  quadro  635   caixa [-14, 10, -60, 0]
    ; dur   2  flags 1  dx   13  dy    0  quadro  634   caixa [-25, -1, -60, 0]
    dc.b    $02,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A
    dc.b    $02,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A
    dc.b    $3C,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A
    dc.b    $3C,$01,$00,$02,$00,$00,$F2,$0A,$C4,$00,$02,$7B
    dc.b    $02,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A
    dc.w    $8187,$F9E4,$8187,$F9E4,$8187,$F9E4,$8187,$03E2; 1433E
    dc.w    $8187,$F9E4,$0000,$00FF,$0000,$0000         ; 1434E

script_1435A:                    ; 1435A  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur  30  flags 1  dx   -6  dy    0  quadro  625   caixa [-6, 18, -60, 0]
    ; dur   4  flags 1  dx   -6  dy    0  quadro  625   caixa [-6, 18, -60, 0]
    ; dur   4  flags 1  dx   -4  dy    0  quadro  632   caixa [-8, 16, -60, 0]
    ; dur   4  flags 1  dx   -6  dy    0  quadro  633   caixa [-6, 18, -60, 0]
    ; dur   8  flags 1  dx   -6  dy    0  quadro  633   caixa [-6, 18, -60, 0]
    ; dur  12  flags 1  dx   -4  dy    0  quadro  632   caixa [-8, 16, -60, 0]
    dc.b    $1E,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71
    dc.b    $04,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71
    dc.b    $04,$01,$FF,$FC,$00,$00,$F8,$10,$C4,$00,$02,$78
    dc.b    $04,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$79
    dc.b    $08,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$79
    dc.b    $0C,$01,$FF,$FC,$00,$00,$F8,$10,$C4,$00,$02,$78
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 143A4

script_143AE:                    ; 143AE  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur  10  flags 1  dx   -6  dy    0  quadro  625   caixa [-6, 18, -60, 0]
    ; dur   8  flags 1  dx    5  dy    0  quadro  637   caixa [-5, -5, 40, 40]
    ; dur   8  flags 1  dx    5  dy    0  quadro  637   caixa [-5, -5, 40, 40]
    ; dur   8  flags 1  dx    5  dy    0  quadro  637   caixa [-5, -5, 40, 40]
    dc.b    $0A,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71
    dc.b    $08,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D
    dc.b    $08,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D
    dc.b    $08,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D
    dc.w    $8186,$0EE6,$8189,$F800,$8188,$0000,$8186,$00FA; 143E0
    dc.w    $0000,$00FF,$0000,$0000                     ; 143F0

script_143F8:                    ; 143F8  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur   8  flags 1  dx    5  dy    0  quadro  637   caixa [-5, -5, 40, 40]
    dc.b    $08,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D
    dc.w    $FFFF,$4E71,$4E71                           ; 14406

; --------------------------------------------------------------------------------
sub_1440C:
    move.b  #$15, $b(a6)                            ; 1440C  1d7c0015000b  paleta
    clr.b   $1(a6)                                  ; 14412  422e0001
    lea.l   $144c0(pc), a0                          ; 14416  41fa00a8  gilius_thunderhead
    move.l  a0, $2(a6)                              ; 1441A  2d480002  manipulador
    move.b  #$1, $71(a6)                            ; 1441E  1d7c00010071
    move.w  #$f808, $52(a6)                         ; 14424  3d7cf8080052
    move.b  #$7f, $73(a6)                           ; 1442A  1d7c007f0073  golpes_que_da
    move.b  #$7f, $72(a6)                           ; 14430  1d7c007f0072  golpes_que_recebe
    bsr.w   gilius_reacao_04                        ; 14436  610007be
    jsr     aloca_paleta                            ; 1443A  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    bsr.w   gilius_thunderhead                      ; 14440  6100007e
    move.l  a6, -(a7)                               ; 14444  2f0e
    lea.l   $80(a6), a6                             ; 14446  4dee0080  objeto_acoplado
    jsr     libera_paleta                           ; 1444A  4eb90000400e  Libera a linha de paleta do objeto.
    movea.l (a7)+, a6                               ; 14450  2c5f
    moveq   #$17, d0                                ; 14452  7017
    jmp     cria_arma                               ; 14454  4ef90000aeb0
