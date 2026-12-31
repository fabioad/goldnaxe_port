; ====================================================================================================
; Golden Axe (Sega System 16B) - Selecao de personagem: carrossel, placas e espadas
; ROM do 68000: $020FC a $028D7
; A6 = objeto em execucao; campos e variaveis identificados aparecem nos comentarios.
; ====================================================================================================

; --------------------------------------------------------------------------------
sub_020FC:
    move.w  #$35, $140000.l                         ; 020FC  33fc003500140000
    lea.l   $6395e.l, a0                            ; 02104  41f90006395e
    moveq   #$8, d0                                 ; 0210A  7008
loc_0210C:
    bsr.w   sub_02166                               ; 0210C  61000058
    dbra    d0, loc_0210C                           ; 02110  51c8fffa
    lea.l   $c180.w, a6                             ; 02114  4df8c180
    moveq   #$0, d0                                 ; 02118  7000
    moveq   #$2, d7                                 ; 0211A  7e02
loc_0211C:
    move.b  d0, -$13a(a6)                           ; 0211C  1d40fec6
    move.b  d0, $46(a6)                             ; 02120  1d400046  vel_z
    move.b  #$80, -$174(a6)                         ; 02124  1d7c0080fe8c
    lea.l   $80(a6), a6                             ; 0212A  4dee0080  objeto_acoplado
    addq.w  #$1, d0                                 ; 0212E  5240
    dbra    d7, loc_0211C                           ; 02130  51cfffea
    lea.l   $d33a.l, a0                             ; 02134  41f90000d33a
    move.w  (a0), d0                                ; 0213A  3010
    lea.l   $d345.l, a0                             ; 0213C  41f90000d345
    btst.l  d0, (a0)                                ; 02142  0110
    bne.b   loc_02148                               ; 02144  6602
    rts                                             ; 02146  4e75
loc_02148:
    move.w  #$8000, $0(a6)                          ; 02148  3d7c80000000  flags
    lea.l   $218e.l, a0                             ; 0214E  41f90000218e
    move.w  #$1494, $1e(a6)                         ; 02154  3d7c1494001e
    move.w  #$1000, $20(a6)                         ; 0215A  3d7c10000020
    move.l  a0, $2(a6)                              ; 02160  2d480002  manipulador
    rts                                             ; 02164  4e75

; --------------------------------------------------------------------------------
sub_02166:
    lea.l   $100c00.l, a1                           ; 02166  43f900100c00
    adda.w  (a0)+, a1                               ; 0216C  d2d8
    move.l  (a0)+, d7                               ; 0216E  2e18
    movea.l (a0)+, a2                               ; 02170  2458
    move.w  d7, d6                                  ; 02172  3c07
    swap    d7                                      ; 02174  4847
loc_02176:
    swap    d7                                      ; 02176  4847
    lea.l   (a1), a3                                ; 02178  47d1
loc_0217A:
    move.w  (a2)+, (a1)+                            ; 0217A  32da
    dbra    d7, loc_0217A                           ; 0217C  51cffffc
    lea.l   $80(a3), a1                             ; 02180  43eb0080
    move.w  d6, d7                                  ; 02184  3e06
    swap    d7                                      ; 02186  4847
    dbra    d7, loc_02176                           ; 02188  51cfffec
    rts                                             ; 0218C  4e75

; --------------------------------------------------------------------------------
sub_0218E:
    jsr     aleatorio                               ; 0218E  4eb90000465a  Gerador pseudoaleatorio.
    andi.w  #$3, d0                                 ; 02194  02400003
    bne.b   loc_021B2                               ; 02198  6618
    move.w  $40(a6), d0                             ; 0219A  302e0040  vel_x
    addq.w  #$1, $40(a6)                            ; 0219E  526e0040  vel_x
    andi.w  #$f, d0                                 ; 021A2  0240000f
    lea.l   $80(a6), a5                             ; 021A6  4bee0080  objeto_acoplado
    exg.l   a5, a6                                  ; 021AA  cb4e
    bsr.w   sub_021B4                               ; 021AC  61000006
    exg.l   a5, a6                                  ; 021B0  cb4e
loc_021B2:
    rts                                             ; 021B2  4e75

; --------------------------------------------------------------------------------
sub_021B4:
    moveq   #$f, d1                                 ; 021B4  720f
loc_021B6:
    tst.w   $0(a6)                                  ; 021B6  4a6e0000  flags
    bpl.b   loc_021C6                               ; 021BA  6a0a
    lea.l   $80(a6), a6                             ; 021BC  4dee0080  objeto_acoplado
    dbra    d1, loc_021B6                           ; 021C0  51c9fff4
    rts                                             ; 021C4  4e75
loc_021C6:
    move.w  #$8000, $0(a6)                          ; 021C6  3d7c80000000  flags
    lea.l   $224c(pc), a0                           ; 021CC  41fa007e
    move.l  a0, $2(a6)                              ; 021D0  2d480002  manipulador
    move.b  #$1, $9(a6)                             ; 021D4  1d7c00010009  ordem_de_desenho
    move.b  #$0, $d(a6)                             ; 021DA  1d7c0000000d
    clr.b   $23(a6)                                 ; 021E0  422e0023  passo_do_script
    clr.b   $24(a6)                                 ; 021E4  422e0024  duracao_do_passo
    move.b  #$6, $40(a6)                            ; 021E8  1d7c00060040  vel_x
    lea.l   $2916(pc), a0                           ; 021EE  41fa0726
    adda.w  d0, a0                                  ; 021F2  d0c0
    add.w   d0, d0                                  ; 021F4  d040
    adda.w  d0, a0                                  ; 021F6  d0c0
    moveq   #$0, d0                                 ; 021F8  7000
    move.w  d0, d1                                  ; 021FA  3200
    move.b  (a0)+, d1                               ; 021FC  1218
    move.b  (a0)+, d0                               ; 021FE  1018
    move.b  (a0)+, d2                               ; 02200  1418
    btst.b  #$0, d2                                 ; 02202  08020000
    beq.b   loc_0220E                               ; 02206  6706
    bset.b  #$0, $0(a6)                             ; 02208  08ee00000000  flags
loc_0220E:
    move.w  #$287, d3                               ; 0220E  363c0287
    btst.b  #$1, d2                                 ; 02212  08020001
    beq.b   loc_0221C                               ; 02216  6704
    move.w  #$28d, d3                               ; 02218  363c028d
loc_0221C:
    move.w  d3, $6(a6)                              ; 0221C  3d430006  quadro
    movea.w a5, a4                                  ; 02220  384d
    add.w   #$18, d0                                ; 02222  d07c0018
    add.w   #$38, d1                                ; 02226  d27c0038
    jsr     sub_079B4                               ; 0222A  4eb9000079b4
    clr.w   $4c(a6)                                 ; 02230  426e004c  vel_y
    move.w  #$30, $4e(a6)                           ; 02234  3d7c0030004e
    move.w  #$800, $50(a6)                          ; 0223A  3d7c08000050
    move.b  #$59, $b(a6)                            ; 02240  1d7c0059000b  paleta
    jmp     aloca_paleta                            ; 02246  4ef900003f6e

; --------------------------------------------------------------------------------
sub_0224C:
    tst.w   $4c(a6)                                 ; 0224C  4a6e004c  vel_y
    bne.b   loc_02290                               ; 02250  663e
    addq.b  #$1, $24(a6)                            ; 02252  522e0024  duracao_do_passo
    move.b  $24(a6), d0                             ; 02256  102e0024  duracao_do_passo
    cmp.b   $40(a6), d0                             ; 0225A  b02e0040  vel_x
    bcs.b   loc_022B4                               ; 0225E  6554
    clr.b   $24(a6)                                 ; 02260  422e0024  duracao_do_passo
    addq.w  #$1, $6(a6)                             ; 02264  526e0006  quadro
    addq.b  #$1, $23(a6)                            ; 02268  522e0023  passo_do_script
    cmpi.b  #$5, $23(a6)                            ; 0226C  0c2e00050023  passo_do_script
    bcs.b   loc_022B4                               ; 02272  6540
    move.w  #$f, d0                                 ; 02274  303c000f
    cmpi.w  #$28c, $6(a6)                           ; 02278  0c6e028c0006  quadro
    beq.b   loc_02284                               ; 0227E  6704
    move.w  #$1b, d0                                ; 02280  303c001b
loc_02284:
    add.w   d0, $18(a6)                             ; 02284  d16e0018  y
    move.w  #$200, $4c(a6)                          ; 02288  3d7c0200004c  vel_y
    bra.b   loc_022A8                               ; 0228E  6018
loc_02290:
    btst.b  #$3, $0(a6)                             ; 02290  082e00030000  flags
    bne.b   loc_022A8                               ; 02296  6610
    clr.w   $0(a6)                                  ; 02298  426e0000  flags
    jsr     libera_paleta                           ; 0229C  4eb90000400e  Libera a linha de paleta do objeto.
    jmp     oculta_sprite                           ; 022A2  4ef900004400
loc_022A8:
    jsr     sub_045EC                               ; 022A8  4eb9000045ec
    jsr     integra_y                               ; 022AE  4eb9000045b0
loc_022B4:
    jmp     desenha_topo_centro                     ; 022B4  4ef900004232

; --------------------------------------------------------------------------------
sub_022BA:
    lea.l   $c000.w, a6                             ; 022BA  4df8c000  objetos
    lea.l   $e000.w, a5                             ; 022BE  4bf8e000  jogador1
    lea.l   $c180.w, a4                             ; 022C2  49f8c180
    move.w  #$1050, d6                              ; 022C6  3c3c1050
    bra.b   loc_022DC                               ; 022CA  6010

; --------------------------------------------------------------------------------
sub_022CC:
    lea.l   $c180.w, a6                             ; 022CC  4df8c180
    lea.l   $e080.w, a5                             ; 022D0  4bf8e080  jogador2
    lea.l   $c000.w, a4                             ; 022D4  49f8c000  objetos
    move.w  #$10e8, d6                              ; 022D8  3c3c10e8
loc_022DC:
    tst.b   $ec2a.w                                 ; 022DC  4a38ec2a  contador_de_quadros
    beq.b   loc_022F2                               ; 022E0  6710
    move.b  $ec2b.w, d0                             ; 022E2  1038ec2b  contador_de_quadros_baixo
    cmpi.b  #$1, d0                                 ; 022E6  0c000001
    bcc.b   loc_022EE                               ; 022EA  6402
    moveq   #$1, d0                                 ; 022EC  7001
loc_022EE:
    move.b  d0, $ec2c.w                             ; 022EE  11c0ec2c
loc_022F2:
    move.w  a5, $38(a6)                             ; 022F2  3d4d0038  registro_de_ia
    move.w  a4, $3c(a6)                             ; 022F6  3d4c003c
    movea.w a6, a5                                  ; 022FA  3a4e
    lea.l   $2946(pc), a2                           ; 022FC  45fa0648
    moveq   #$0, d0                                 ; 02300  7000
    moveq   #$2, d7                                 ; 02302  7e02
loc_02304:
    move.w  #$8000, $0(a6)                          ; 02304  3d7c80000000  flags
    lea.l   $2490(pc), a0                           ; 0230A  41fa0184  carrossel_personagem
    move.l  a0, $2(a6)                              ; 0230E  2d480002  manipulador
    move.w  a5, $3a(a6)                             ; 02312  3d4d003a
    move.b  #$2, $9(a6)                             ; 02316  1d7c00020009  ordem_de_desenho
    move.b  #$81, $d(a6)                            ; 0231C  1d7c0081000d
    clr.b   $23(a6)                                 ; 02322  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 02326  1d7c00010024  duracao_do_passo
    move.b  #$ff, $4c(a6)                           ; 0232C  1d7c00ff004c  vel_y
    move.l  (a2)+, $28(a6)                          ; 02332  2d5a0028  script
    move.l  (a2)+, $4a(a6)                          ; 02336  2d5a004a  alvo_vel_z
    move.w  (a2)+, d0                               ; 0233A  301a
    move.b  d0, $b(a6)                              ; 0233C  1d40000b  paleta
    move.w  (a2)+, $40(a6)                          ; 02340  3d5a0040  vel_x
    move.w  d6, $4e(a6)                             ; 02344  3d46004e
    move.w  #$1494, $50(a6)                         ; 02348  3d7c14940050
    move.w  #$1000, $34(a6)                         ; 0234E  3d7c10000034  y_base
    move.w  #$20, $42(a6)                           ; 02354  3d7c00200042  acel_x
    jsr     aloca_paleta                            ; 0235A  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    lea.l   $80(a6), a6                             ; 02360  4dee0080  objeto_acoplado
    dbra    d7, loc_02304                           ; 02364  51cfff9e
    rts                                             ; 02368  4e75

; --------------------------------------------------------------------------------
sub_0236A:
    move.w  a6, -(a7)                               ; 0236A  3f0e
    bsr.b   sub_0238E                               ; 0236C  6120
    movea.w (a7)+, a6                               ; 0236E  3c5f
    rts                                             ; 02370  4e75

; --------------------------------------------------------------------------------
sub_02372:
    btst.b  #$0, $ec28.w                            ; 02372  08380000ec28
    beq.b   loc_02380                               ; 02378  6706
    lea.l   $c000.w, a6                             ; 0237A  4df8c000  objetos
    bsr.b   sub_0238E                               ; 0237E  610e
loc_02380:
    btst.b  #$0, $ec29.w                            ; 02380  08380000ec29
    beq.w   loc_02402                               ; 02386  6700007a
    lea.l   $c180.w, a6                             ; 0238A  4df8c180

; --------------------------------------------------------------------------------
sub_0238E:
    movea.w $3c(a6), a4                             ; 0238E  386e003c
    movea.w $38(a6), a5                             ; 02392  3a6e0038  registro_de_ia
    tst.b   $48(a6)                                 ; 02396  4a2e0048  acel_z
    bmi.b   loc_02402                               ; 0239A  6b66
    move.b  $22(a6), d1                             ; 0239C  122e0022  estado
    tst.b   $48(a4)                                 ; 023A0  4a2c0048
    beq.b   loc_023CC                               ; 023A4  6726
    moveq   #$1, d2                                 ; 023A6  7401
    tst.w   $44(a6)                                 ; 023A8  4a6e0044  alvo_vel_x
    beq.b   loc_023B4                               ; 023AC  6706
    bpl.b   loc_023BA                               ; 023AE  6a0a
    neg.b   d2                                      ; 023B0  4402
    bra.b   loc_023BA                               ; 023B2  6006
loc_023B4:
    cmp.b   $22(a4), d1                             ; 023B4  b22c0022
    bne.b   loc_023CC                               ; 023B8  6612
loc_023BA:
    add.b   d2, d1                                  ; 023BA  d202
    bpl.b   loc_023C2                               ; 023BC  6a04
    moveq   #$2, d1                                 ; 023BE  7202
    bra.b   loc_023B4                               ; 023C0  60f2
loc_023C2:
    cmpi.b  #$3, d1                                 ; 023C2  0c010003
    bcs.b   loc_023B4                               ; 023C6  65ec
    moveq   #$0, d1                                 ; 023C8  7200
    bra.b   loc_023B4                               ; 023CA  60e8
loc_023CC:
    move.b  d1, $37(a5)                             ; 023CC  1b410037
    move.w  d1, -(a7)                               ; 023D0  3f01
    move.w  (a7)+, d1                               ; 023D2  321f
    moveq   #$1, d2                                 ; 023D4  7401
    move.b  #$ff, $48(a6)                           ; 023D6  1d7c00ff0048  acel_z
    bsr.b   sub_023E8                               ; 023DC  610a
    tst.b   $48(a4)                                 ; 023DE  4a2c0048
    bmi.b   loc_02402                               ; 023E2  6b1e
    movea.w a4, a6                                  ; 023E4  3c4c
    moveq   #$0, d2                                 ; 023E6  7400

; --------------------------------------------------------------------------------
sub_023E8:
    move.b  d2, $47(a6)                             ; 023E8  1d420047
    cmp.b   $46(a6), d1                             ; 023EC  b22e0046  vel_z
    bne.b   loc_023F6                               ; 023F0  6604
    addq.b  #$1, $47(a6)                            ; 023F2  522e0047
loc_023F6:
    lea.l   $80(a6), a6                             ; 023F6  4dee0080  objeto_acoplado
    cmpi.b  #$2, -$3a(a6)                           ; 023FA  0c2e0002ffc6
    bne.b   sub_023E8                               ; 02400  66e6
loc_02402:
    rts                                             ; 02402  4e75

; --------------------------------------------------------------------------------
sub_02404:
    cmpi.b  #$2, $47(a6)                            ; 02404  0c2e00020047
    beq.b   loc_02440                               ; 0240A  6734
    tas.b   $49(a6)                                 ; 0240C  4aee0049
    bne.b   loc_0247C                               ; 02410  666a
    move.b  #$9f, d0                                ; 02412  103c009f
    jsr     toca_som                                ; 02416  4eb900003616  Poe o comando D0 na fila $EC40.
    lea.l   $2988(pc), a0                           ; 0241C  41fa056a  script_02988
    move.l  a0, $28(a6)                             ; 02420  2d480028  script
    clr.b   $23(a6)                                 ; 02424  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 02428  1d7c00010024  duracao_do_passo
    move.b  #$45, $b(a6)                            ; 0242E  1d7c0045000b  paleta
    jsr     libera_paleta                           ; 02434  4eb90000400e  Libera a linha de paleta do objeto.
    jmp     aloca_paleta                            ; 0243A  4ef900003f6e
loc_02440:
    movea.w $3a(a6), a1                             ; 02440  326e003a
    movea.w $38(a1), a2                             ; 02444  34690038
    move.b  $37(a2), d0                             ; 02448  102a0037
    cmp.b   $22(a1), d0                             ; 0244C  b0290022
    bne.b   loc_0247A                               ; 02450  6628
    tst.w   $44(a1)                                 ; 02452  4a690044
    bne.b   loc_0247A                               ; 02456  6622
    tas.b   $49(a6)                                 ; 02458  4aee0049
    bne.b   loc_0247C                               ; 0245C  661e
    move.b  #$9e, d0                                ; 0245E  103c009e
    jsr     toca_som                                ; 02462  4eb900003616  Poe o comando D0 na fila $EC40.
    movea.l $4a(a6), a0                             ; 02468  206e004a  alvo_vel_z
    move.l  a0, $28(a6)                             ; 0246C  2d480028  script
    clr.b   $23(a6)                                 ; 02470  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 02474  1d7c00010024  duracao_do_passo
loc_0247A:
    rts                                             ; 0247A  4e75
loc_0247C:
    tst.b   $23(a6)                                 ; 0247C  4a2e0023  passo_do_script
    bne.b   loc_0247A                               ; 02480  66f8
    cmpi.b  #$1, $24(a6)                            ; 02482  0c2e00010024  duracao_do_passo
    bne.b   loc_0247A                               ; 02488  66f0
    clr.b   $4c(a6)                                 ; 0248A  422e004c  vel_y
    rts                                             ; 0248E  4e75

; --------------------------------------------------------------------------------
; Move o personagem na elipse do carrossel usando a tabela de seno.
carrossel_personagem:
    jsr     restaura_posicao                        ; 02490  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    tst.b   $47(a6)                                 ; 02496  4a2e0047
    beq.b   loc_024A0                               ; 0249A  6704
    bsr.w   sub_02404                               ; 0249C  6100ff66
loc_024A0:
    cmpi.b  #$1, $46(a6)                            ; 024A0  0c2e00010046  vel_z
    bhi.w   loc_0258C                               ; 024A6  620000e4
    beq.w   sub_02510                               ; 024AA  67000064
    tst.b   $48(a6)                                 ; 024AE  4a2e0048  acel_z
    bmi.b   sub_02510                               ; 024B2  6b5c
    movea.w $38(a6), a5                             ; 024B4  3a6e0038  registro_de_ia
    tst.w   $44(a6)                                 ; 024B8  4a6e0044  alvo_vel_x
    bne.b   sub_02510                               ; 024BC  6652
    move.b  $1e(a5), d0                             ; 024BE  102d001e
    move.b  $20(a5), d1                             ; 024C2  122d0020
    moveq   #$7, d2                                 ; 024C6  7407
    and.b   d0, d2                                  ; 024C8  c400
    beq.b   loc_024FA                               ; 024CA  672e
    bsr.w   sub_0236A                               ; 024CC  6100fe9c
    tst.b   $48(a6)                                 ; 024D0  4a2e0048  acel_z
    bpl.b   loc_024FA                               ; 024D4  6a24
    tst.w   $0(a4)                                  ; 024D6  4a6c0000
    bpl.b   loc_024E2                               ; 024DA  6a06
    tst.b   $48(a4)                                 ; 024DC  4a2c0048
    bpl.b   loc_024F4                               ; 024E0  6a12
loc_024E2:
    tas.b   $ec2a.w                                 ; 024E2  4af8ec2a  contador_de_quadros
    bne.b   loc_024EE                               ; 024E6  6606
    move.b  $ec2c.w, $ec2b.w                        ; 024E8  11f8ec2cec2b  contador_de_quadros_baixo
loc_024EE:
    move.w  #$100, $ec2c.w                          ; 024EE  31fc0100ec2c
loc_024F4:
    bsr.w   sub_02404                               ; 024F4  6100ff0e
    bra.b   sub_02510                               ; 024F8  6016
loc_024FA:
    moveq   #$c0, d2                                ; 024FA  74c0
    and.b   d0, d2                                  ; 024FC  c400
    beq.b   sub_02510                               ; 024FE  6710
    move.w  #$3, d1                                 ; 02500  323c0003
    andi.b  #$80, d2                                ; 02504  02020080
    bne.b   loc_0250C                               ; 02508  6602
    neg.w   d1                                      ; 0250A  4441
loc_0250C:
    move.w  d1, $44(a6)                             ; 0250C  3d410044  alvo_vel_x

; --------------------------------------------------------------------------------
sub_02510:
    movea.w $3a(a6), a4                             ; 02510  386e003a
    move.w  $44(a4), d1                             ; 02514  322c0044
    add.w   $40(a6), d1                             ; 02518  d26e0040  vel_x
    cmpi.w  #$202, d1                               ; 0251C  0c410202
    bne.b   loc_02528                               ; 02520  6606
    move.w  #$201, d1                               ; 02522  323c0201
    bra.b   loc_02532                               ; 02526  600a
loc_02528:
    cmpi.w  #$fffe, d1                              ; 02528  0c41fffe
    bne.b   loc_02532                               ; 0252C  6604
    move.w  #$ffff, d1                              ; 0252E  323cffff
loc_02532:
    andi.w  #$1ff, d1                               ; 02532  024101ff
    move.w  d1, $40(a6)                             ; 02536  3d410040  vel_x
    jsr     seno_cosseno                            ; 0253A  4eb9000037c4  Tabela de seno.
    muls.w  $42(a6), d1                             ; 02540  c3ee0042  acel_x
    asr.w   #$8, d1                                 ; 02544  e041
    move.w  $4e(a6), d2                             ; 02546  342e004e
    addx.w  d2, d1                                  ; 0254A  d342
    move.w  d1, $10(a6)                             ; 0254C  3d410010  x
    move.w  d0, d1                                  ; 02550  3200
    neg.w   d0                                      ; 02552  4440
    ext.l   d0                                      ; 02554  48c0
    divs.w  #$a, d0                                 ; 02556  81fc000a
    add.w   $50(a6), d0                             ; 0255A  d06e0050
    move.w  d0, $14(a6)                             ; 0255E  3d400014  z
    addi.w  #$100, d1                               ; 02562  06410100
    cmpi.w  #$200, d1                               ; 02566  0c410200
    bne.b   loc_02570                               ; 0256A  6604
    move.w  #$1ff, d1                               ; 0256C  323c01ff
loc_02570:
    asr.w   #$5, d1                                 ; 02570  ea41
    move.b  d1, $e(a6)                              ; 02572  1d41000e
    tst.b   $4c(a6)                                 ; 02576  4a2e004c  vel_y
    bne.b   loc_02580                               ; 0257A  6604
    addq.b  #$1, $24(a6)                            ; 0257C  522e0024  duracao_do_passo
loc_02580:
    jsr     script_simples_salvando                 ; 02580  4eb90000be22  Salva a posicao base e cai em $BE34.
    jmp     desenha_base_centro                     ; 02586  4ef9000041fa
loc_0258C:
    bsr.b   sub_02510                               ; 0258C  6182
    moveq   #$0, d7                                 ; 0258E  7e00
    move.w  $40(a4), d6                             ; 02590  3c2c0040
    cmpi.w  #$100, d6                               ; 02594  0c460100
    beq.b   loc_025AA                               ; 02598  6710
    addq.b  #$1, d7                                 ; 0259A  5207
    cmpi.w  #$1ab, d6                               ; 0259C  0c4601ab
    beq.b   loc_025AA                               ; 025A0  6708
    addq.b  #$1, d7                                 ; 025A2  5207
    cmpi.w  #$55, d6                                ; 025A4  0c460055
    bne.b   loc_025E2                               ; 025A8  6638
loc_025AA:
    tst.b   $48(a4)                                 ; 025AA  4a2c0048
    bpl.b   loc_025BC                               ; 025AE  6a0c
    movea.w $38(a4), a0                             ; 025B0  306c0038
    cmp.b   $37(a0), d7                             ; 025B4  be280037
    beq.b   loc_025DA                               ; 025B8  6720
    bra.b   loc_025CC                               ; 025BA  6010
loc_025BC:
    movea.w $3c(a4), a1                             ; 025BC  326c003c
    tst.b   $48(a1)                                 ; 025C0  4a290048
    bpl.b   loc_025DA                               ; 025C4  6a14
    cmp.b   $22(a1), d7                             ; 025C6  be290022
    bne.b   loc_025DA                               ; 025CA  660e
loc_025CC:
    tst.w   $44(a4)                                 ; 025CC  4a6c0044
    bne.b   loc_025E2                               ; 025D0  6610
    move.w  #$3, $44(a4)                            ; 025D2  397c00030044
    bra.b   loc_025E2                               ; 025D8  6008
loc_025DA:
    move.b  d7, $22(a4)                             ; 025DA  19470022
    clr.w   $44(a4)                                 ; 025DE  426c0044
loc_025E2:
    rts                                             ; 025E2  4e75

; --------------------------------------------------------------------------------
sub_025E4:
    lea.l   $110ce0.l, a0                           ; 025E4  41f900110ce0
    lea.l   $c300.w, a6                             ; 025EA  4df8c300
    lea.l   $e080.w, a4                             ; 025EE  49f8e080  jogador2
    move.w  #$b8, d5                                ; 025F2  3a3c00b8
    move.b  $e037.w, d6                             ; 025F6  1c38e037
    bra.b   loc_02612                               ; 025FA  6016

; --------------------------------------------------------------------------------
sub_025FC:
    lea.l   $110cb2.l, a0                           ; 025FC  41f900110cb2
    lea.l   $c100.w, a6                             ; 02602  4df8c100
    lea.l   $e000.w, a4                             ; 02606  49f8e000  jogador1
    move.w  #$88, d5                                ; 0260A  3a3c0088
    move.b  $e0b7.w, d6                             ; 0260E  1c38e0b7
loc_02612:
    move.w  a0, $3a(a6)                             ; 02612  3d48003a
    lea.l   $2a20(pc), a1                           ; 02616  43fa0408
    moveq   #$0, d0                                 ; 0261A  7000
loc_0261C:
    move.b  (a1)+, d0                               ; 0261C  1019
    beq.b   loc_02624                               ; 0261E  6704
    move.w  d0, (a0)+                               ; 02620  30c0
    bra.b   loc_0261C                               ; 02622  60f8
loc_02624:
    andi.w  #$3, d6                                 ; 02624  02460003
    move.b  #$81, $d(a6)                            ; 02628  1d7c0081000d
    move.b  #$1, $8d(a6)                            ; 0262E  1d7c0001008d
    clr.b   $24(a6)                                 ; 02634  422e0024  duracao_do_passo
    move.b  #$20, $a4(a6)                           ; 02638  1d7c002000a4  acoplado.duracao_do_passo
    moveq   #$1, d7                                 ; 0263E  7e01
loc_02640:
    move.w  a4, $38(a6)                             ; 02640  3d4c0038  registro_de_ia
    move.w  #$8000, $0(a6)                          ; 02644  3d7c80000000  flags
    lea.l   $2722(pc), a0                           ; 0264A  41fa00d6
    move.l  a0, $2(a6)                              ; 0264E  2d480002  manipulador
    move.b  #$2, $9(a6)                             ; 02652  1d7c00020009  ordem_de_desenho
    moveq   #$0, d0                                 ; 02658  7000
    move.b  d0, $23(a6)                             ; 0265A  1d400023  passo_do_script
    move.b  d0, $e(a6)                              ; 0265E  1d40000e
    move.w  d0, $42(a6)                             ; 02662  3d400042  acel_x
    move.w  d5, $40(a6)                             ; 02666  3d450040  vel_x
    move.w  #$478, $4c(a6)                          ; 0266A  3d7c0478004c  vel_y
    move.w  #$1800, d0                              ; 02670  303c1800
    move.w  d0, $14(a6)                             ; 02674  3d400014  z
    move.w  d0, $30(a6)                             ; 02678  3d400030  z_base
    move.w  d0, $1e(a6)                             ; 0267C  3d40001e
    move.w  #$e0, d1                                ; 02680  323c00e0
    add.w   $ed28.w, d1                             ; 02684  d278ed28
    sub.w   $ecfa.w, d1                             ; 02688  9278ecfa
    subi.w  #$1000, d0                              ; 0268C  04401000
    move.w  d0, d2                                  ; 02690  3400
    lsr.w   #$2, d2                                 ; 02692  e44a
    sub.w   d2, d0                                  ; 02694  9042
    sub.w   d0, d1                                  ; 02696  9240
    addi.w  #$1000, d1                              ; 02698  06411000
    move.w  d1, $18(a6)                             ; 0269C  3d410018  y
    move.w  d1, $34(a6)                             ; 026A0  3d410034  y_base
    move.w  d0, $20(a6)                             ; 026A4  3d400020
    move.b  d6, $22(a6)                             ; 026A8  1d460022  estado
    lea.l   $29d8(pc), a0                           ; 026AC  41fa032a
    move.w  d6, d0                                  ; 026B0  3006
    add.w   d0, d0                                  ; 026B2  d040
    move.b  (a0, d0.w), d1                          ; 026B4  12300000
    move.b  d1, $b(a6)                              ; 026B8  1d41000b  paleta
    move.b  d1, $44(a6)                             ; 026BC  1d410044  alvo_vel_x
    move.b  $1(a0, d0.w), $45(a6)                   ; 026C0  1d7000010045
    add.w   d0, d0                                  ; 026C6  d040
    move.l  $8(a0, d0.w), $28(a6)                   ; 026C8  2d7000080028  script
    jsr     aloca_paleta                            ; 026CE  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    lea.l   $80(a6), a6                             ; 026D4  4dee0080  objeto_acoplado
    addq.w  #$1, d6                                 ; 026D8  5246
    dbra    d7, loc_02640                           ; 026DA  51cfff64
    subq.b  #$1, d6                                 ; 026DE  5306
    cmpi.b  #$3, d6                                 ; 026E0  0c060003
    bcs.b   loc_026E8                               ; 026E4  6502
    subq.b  #$3, d6                                 ; 026E6  5706
loc_026E8:
    move.b  d6, $37(a4)                             ; 026E8  19460037
    move.b  $ec20.w, d7                             ; 026EC  1e38ec20
    bclr.b  #$0, $ec20.w                            ; 026F0  08b80000ec20
    bsr.b   sub_026FE                               ; 026F6  6106
    move.b  d7, $ec20.w                             ; 026F8  11c7ec20
    rts                                             ; 026FC  4e75

; --------------------------------------------------------------------------------
sub_026FE:
    lea.l   $110001.l, a1                           ; 026FE  43f900110001
    adda.w  $3a(a6), a1                             ; 02704  d2ee003a
    lea.l   $2a20(pc), a0                           ; 02708  41fa0316
    moveq   #$e, d0                                 ; 0270C  700e
    btst.b  #$0, $ec20.w                            ; 0270E  08380000ec20
    beq.b   loc_0271C                               ; 02714  6706
    jmp     sub_03EB0                               ; 02716  4ef900003eb0
loc_0271C:
    jmp     sub_03EBA                               ; 0271C  4ef900003eba

; --------------------------------------------------------------------------------
sub_02722:
    bsr.b   sub_026FE                               ; 02722  61da
    movea.w $38(a6), a4                             ; 02724  386e0038  registro_de_ia
    tst.b   $42(a6)                                 ; 02728  4a2e0042  acel_x
    beq.b   loc_02742                               ; 0272C  6714
    move.b  $24(a6), d1                             ; 0272E  122e0024  duracao_do_passo
    andi.b  #$1f, d1                                ; 02732  0201001f
    bne.w   loc_02894                               ; 02736  6600015c
    clr.b   $23(a6)                                 ; 0273A  422e0023  passo_do_script
    bra.w   loc_027B0                               ; 0273E  60000070
loc_02742:
    subq.b  #$1, $4d(a6)                            ; 02742  532e004d
    bcc.b   loc_02756                               ; 02746  640e
    move.b  #$78, $4d(a6)                           ; 02748  1d7c0078004d
    subq.b  #$1, $4c(a6)                            ; 0274E  532e004c  vel_y
    bcs.w   loc_027A2                               ; 02752  6500004e
loc_02756:
    moveq   #$0, d0                                 ; 02756  7000
    move.b  $4c(a6), d0                             ; 02758  102e004c  vel_y
    ori.b   #$30, d0                                ; 0275C  00000030
    lea.l   $110000.l, a0                           ; 02760  41f900110000
    move.w  $3a(a6), d1                             ; 02766  322e003a
    addi.w  #$8c, d1                                ; 0276A  0641008c
    adda.w  d1, a0                                  ; 0276E  d0c1
    move.w  d0, (a0)                                ; 02770  3080
    move.b  $24(a6), d1                             ; 02772  122e0024  duracao_do_passo
    andi.b  #$1f, d1                                ; 02776  0201001f
    bne.w   loc_02894                               ; 0277A  66000118
    clr.b   $23(a6)                                 ; 0277E  422e0023  passo_do_script
    move.b  $1e(a4), d0                             ; 02782  102c001e
    tst.b   $eccc.w                                 ; 02786  4a38eccc
    beq.b   loc_02790                               ; 0278A  6704
    move.b  #$2, d0                                 ; 0278C  103c0002
loc_02790:
    andi.b  #$c7, d0                                ; 02790  020000c7
    beq.w   loc_02894                               ; 02794  670000fe
    move.b  d0, d1                                  ; 02798  1200
    andi.b  #$7, d1                                 ; 0279A  02010007
    beq.w   loc_02866                               ; 0279E  670000c6
loc_027A2:
    move.b  #$ff, $42(a6)                           ; 027A2  1d7c00ff0042  acel_x
    tst.b   $23(a6)                                 ; 027A8  4a2e0023  passo_do_script
    bne.w   loc_02894                               ; 027AC  660000e6
loc_027B0:
    btst.b  #$7, $d(a6)                             ; 027B0  082e0007000d
    beq.b   loc_027F0                               ; 027B6  6738
    addq.b  #$1, $43(a6)                            ; 027B8  522e0043
    cmpi.b  #$18, $43(a6)                           ; 027BC  0c2e00180043
    bcc.b   loc_027F0                               ; 027C2  642c
    move.b  $44(a6), $b(a6)                         ; 027C4  1d6e0044000b  alvo_vel_x; paleta
    btst.b  #$1, $ec2b.w                            ; 027CA  08380001ec2b  contador_de_quadros_baixo
    beq.b   loc_027D8                               ; 027D0  6706
    move.b  $45(a6), $b(a6)                         ; 027D2  1d6e0045000b  paleta
loc_027D8:
    jsr     aloca_paleta                            ; 027D8  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    jsr     libera_paleta                           ; 027DE  4eb90000400e  Libera a linha de paleta do objeto.
    moveq   #$1, d0                                 ; 027E4  7001
    bsr.w   sub_02830                               ; 027E6  61000048
    jmp     desenha_base_centro                     ; 027EA  4ef9000041fa
loc_027F0:
    clr.w   $0(a6)                                  ; 027F0  426e0000  flags
    jsr     libera_paleta                           ; 027F4  4eb90000400e  Libera a linha de paleta do objeto.
    jsr     oculta_sprite                           ; 027FA  4eb900004400  Marca o registro de sprite como escondido.
    btst.b  #$7, $d(a6)                             ; 02800  082e0007000d
    bne.b   loc_0280A                               ; 02806  6602
    rts                                             ; 02808  4e75
loc_0280A:
    move.w  a6, -(a7)                               ; 0280A  3f0e
    cmpa.w  #$e000, a4                              ; 0280C  b8fce000
    bne.b   loc_02820                               ; 02810  660e
    move.b  #$1, $ec28.w                            ; 02812  11fc0001ec28
    jsr     cria_jogador_1                          ; 02818  4eb90000a700
    bra.b   loc_0282C                               ; 0281E  600c
loc_02820:
    move.b  #$1, $ec29.w                            ; 02820  11fc0001ec29
    jsr     cria_jogador_2                          ; 02826  4eb90000a738
loc_0282C:
    movea.w (a7)+, a6                               ; 0282C  3c5f
    rts                                             ; 0282E  4e75

; --------------------------------------------------------------------------------
sub_02830:
    add.w   $40(a6), d0                             ; 02830  d06e0040  vel_x
    add.w   $ed32.w, d0                             ; 02834  d078ed32  camera_x
    move.w  d0, $10(a6)                             ; 02838  3d400010  x
    move.w  d0, $2c(a6)                             ; 0283C  3d40002c  x_base
    move.w  d0, $1c(a6)                             ; 02840  3d40001c
    move.w  #$800, d0                               ; 02844  303c0800
    move.w  #$e0, d1                                ; 02848  323c00e0
    add.w   $ed28.w, d1                             ; 0284C  d278ed28
    sub.w   $ecfa.w, d1                             ; 02850  9278ecfa
    move.w  d0, d2                                  ; 02854  3400
    lsr.w   #$2, d2                                 ; 02856  e44a
    sub.w   d2, d0                                  ; 02858  9042
    sub.w   d0, d1                                  ; 0285A  9240
    addi.w  #$1000, d1                              ; 0285C  06411000
    move.w  d1, $18(a6)                             ; 02860  3d410018  y
    rts                                             ; 02864  4e75
loc_02866:
    andi.b  #$c0, d0                                ; 02866  020000c0
    beq.b   loc_02894                               ; 0286A  6728
    moveq   #$1, d1                                 ; 0286C  7201
    andi.b  #$80, d0                                ; 0286E  02000080
    beq.b   loc_02876                               ; 02872  6702
    neg.b   d1                                      ; 02874  4401
loc_02876:
    move.b  d1, $23(a6)                             ; 02876  1d410023  passo_do_script
    cmpi.b  #$20, $24(a6)                           ; 0287A  0c2e00200024  duracao_do_passo
    bne.b   loc_02894                               ; 02880  6612
    move.b  $22(a6), d2                             ; 02882  142e0022  estado
    addq.b  #$1, d2                                 ; 02886  5202
    cmpi.b  #$3, d2                                 ; 02888  0c020003
    bcs.b   loc_02890                               ; 0288C  6502
    subq.b  #$3, d2                                 ; 0288E  5702
loc_02890:
    move.b  d2, $37(a4)                             ; 02890  19420037
loc_02894:
    moveq   #$0, d0                                 ; 02894  7000
    move.b  $23(a6), d1                             ; 02896  122e0023  passo_do_script
    add.b   $24(a6), d1                             ; 0289A  d22e0024  duracao_do_passo
    andi.b  #$3f, d1                                ; 0289E  0201003f
    move.b  d1, $24(a6)                             ; 028A2  1d410024  duracao_do_passo
    move.b  #$1, $d(a6)                             ; 028A6  1d7c0001000d
    btst.b  #$5, d1                                 ; 028AC  08010005
    bne.b   loc_028C0                               ; 028B0  660e
    move.w  d1, d0                                  ; 028B2  3001
    lsr.b   #$1, d0                                 ; 028B4  e208
    andi.w  #$e, d0                                 ; 028B6  0240000e
    bset.b  #$7, $d(a6)                             ; 028BA  08ee0007000d
loc_028C0:
    movea.l $28(a6), a0                             ; 028C0  206e0028  script
    move.w  (a0, d0.w), $6(a6)                      ; 028C4  3d7000000006  quadro
    lsl.w   #$1, d0                                 ; 028CA  e348
    addq.w  #$1, d0                                 ; 028CC  5240
    bsr.w   sub_02830                               ; 028CE  6100ff60
    jmp     desenha_base_centro                     ; 028D2  4ef9000041fa
