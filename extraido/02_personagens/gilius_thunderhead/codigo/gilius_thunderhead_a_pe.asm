; ====================================================================================================
; Golden Axe (Sega System 16B) - Gilius Thunderhead a pe: estados, golpes e scripts
; ROM do 68000: $1445A a $1592F
; A6 = objeto em execucao; campos e variaveis identificados aparecem nos comentarios.
; ====================================================================================================

; --------------------------------------------------------------------------------
cria_gilius_thunderhead:
    move.b  #$15, $b(a6)                            ; 1445A  1d7c0015000b  paleta
    lea.l   $144c0(pc), a0                          ; 14460  41fa005e  gilius_thunderhead
    move.l  a0, $2(a6)                              ; 14464  2d480002  manipulador
    lea.l   $150ac(pc), a0                          ; 14468  41fa0c42  script_150AC
    tst.b   $ecc0.w                                 ; 1446C  4a38ecc0  bonus_dos_gnomos
    beq.b   loc_14488                               ; 14470  6716
    lea.l   $1590e(pc), a0                          ; 14472  41fa149a  script_1590E
    move.b  #$20, $22(a6)                           ; 14476  1d7c00200022  estado
    tst.b   $8(a6)                                  ; 1447C  4a2e0008  numero_do_slot
    beq.b   loc_14488                               ; 14480  6706
    move.b  #$80, $c(a6)                            ; 14482  1d7c0080000c  direcao(b7)/costas(b4)
loc_14488:
    move.l  a0, $28(a6)                             ; 14488  2d480028  script
    move.b  #$1, $71(a6)                            ; 1448C  1d7c00010071
    move.b  #$78, $26(a6)                           ; 14492  1d7c00780026  temporizador
    move.b  #$7f, $73(a6)                           ; 14498  1d7c007f0073  golpes_que_da
    move.b  #$7f, $72(a6)                           ; 1449E  1d7c007f0072  golpes_que_recebe
    move.b  #$4, $31(a5)                            ; 144A4  1b7c00040031
    jsr     aloca_paleta                            ; 144AA  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    bsr.b   gilius_thunderhead                      ; 144B0  610e
    moveq   #$17, d0                                ; 144B2  7017
    jsr     cria_arma                               ; 144B4  4eb90000aeb0  Cria o objeto da arma no slot seguinte.
    jmp     sub_0C660                               ; 144BA  4ef90000c660

; --------------------------------------------------------------------------------
gilius_thunderhead:
    tst.b   $ec9f.w                                 ; 144C0  4a38ec9f  magia_em_curso
    beq.b   loc_144D4                               ; 144C4  670e
    cmpi.b  #$3, $ec9f.w                            ; 144C6  0c380003ec9f  magia_em_curso
    beq.b   loc_144D4                               ; 144CC  6706
    jmp     desenha_base_centro                     ; 144CE  4ef9000041fa
loc_144D4:
    jsr     restaura_posicao                        ; 144D4  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    bclr.b  #$7, $d(a6)                             ; 144DA  08ae0007000d
    bclr.b  #$2, $0(a6)                             ; 144E0  08ae00020000  flags
    beq.b   loc_14512                               ; 144E6  672a
    lea.l   $1593a.l, a0                            ; 144E8  41f90001593a
    cmpi.b  #$1, $1(a6)                             ; 144EE  0c2e00010001
    beq.b   loc_1450A                               ; 144F4  6714
    lea.l   $16526.l, a0                            ; 144F6  41f900016526
    cmpi.b  #$2, $1(a6)                             ; 144FC  0c2e00020001
    beq.b   loc_1450A                               ; 14502  6706
    lea.l   $17052.l, a0                            ; 14504  41f900017052
loc_1450A:
    jsr     (a0)                                    ; 1450A  4e90
    movea.l $2(a6), a0                              ; 1450C  206e0002  manipulador
    jmp     (a0)                                    ; 14510  4ed0
loc_14512:
    movea.w $38(a6), a5                             ; 14512  3a6e0038  registro_de_ia
    tst.b   $79(a6)                                 ; 14516  4a2e0079  golpe_recebido
    beq.b   loc_14532                               ; 1451A  6716
    lea.l   $1503c(pc), a0                          ; 1451C  41fa0b1e  tabela_de_reacoes_gilius
    moveq   #$0, d0                                 ; 14520  7000
    move.b  $79(a6), d0                             ; 14522  102e0079  golpe_recebido
    subq.w  #$1, d0                                 ; 14526  5340
    add.w   d0, d0                                  ; 14528  d040
    add.w   d0, d0                                  ; 1452A  d040
    movea.l (a0, d0.w), a0                          ; 1452C  20700000
    jsr     (a0)                                    ; 14530  4e90
loc_14532:
    btst.b  #$3, $0(a6)                             ; 14532  082e00030000  flags
    bne.b   loc_14556                               ; 14538  661c
    cmpi.b  #$13, $22(a6)                           ; 1453A  0c2e00130022  estado
    beq.b   loc_14556                               ; 14540  6714
    cmpi.w  #$1500, $54(a6)                         ; 14542  0c6e15000054  altura_do_chao
    bcs.b   loc_14556                               ; 14548  650c
    cmpi.w  #$1400, $18(a6)                         ; 1454A  0c6e14000018  y
    bcs.b   loc_14556                               ; 14550  6504
    bsr.w   sub_14E98                               ; 14552  61000944
loc_14556:
    move.b  $1e(a5), d6                             ; 14556  1c2d001e
    move.b  $20(a5), d7                             ; 1455A  1e2d0020
    not.b   d7                                      ; 1455E  4607
    and.b   d6, d7                                  ; 14560  ce06
    lea.l   $14fb8(pc), a0                          ; 14562  41fa0a54  tabela_de_estados_gilius
    moveq   #$0, d0                                 ; 14566  7000
    move.b  $22(a6), d0                             ; 14568  102e0022  estado
    add.w   d0, d0                                  ; 1456C  d040
    add.w   d0, d0                                  ; 1456E  d040
    movea.l (a0, d0.w), a0                          ; 14570  20700000
    jmp     (a0)                                    ; 14574  4ed0
loc_14576:
    move.b  #$0, $22(a6)                            ; 14576  1d7c00000022  estado
    lea.l   $150ac(pc), a0                          ; 1457C  41fa0b2e  script_150AC
    move.l  a0, $28(a6)                             ; 14580  2d480028  script
    clr.b   $23(a6)                                 ; 14584  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 14588  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 1458E  7000
    move.w  d0, $40(a6)                             ; 14590  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 14594  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 14598  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 1459C  3d40004a  alvo_vel_z
    moveq   #$0, d6                                 ; 145A0  7c00
    moveq   #$0, d7                                 ; 145A2  7e00

; --------------------------------------------------------------------------------
gilius_estado_00_parado:
    bsr.w   sub_149D8                               ; 145A4  61000432
    bcc.w   loc_14B18                               ; 145A8  6400056e
    btst.b  #$1, d7                                 ; 145AC  08070001
    bne.w   loc_149FE                               ; 145B0  6600044c
    btst.b  #$2, d7                                 ; 145B4  08070002
    beq.b   loc_145C4                               ; 145B8  670a
    btst.b  #$4, $58(a6)                            ; 145BA  082e00040058  colisao
    bne.w   loc_1480E                               ; 145C0  6600024c
loc_145C4:
    andi.w  #$f0, d6                                ; 145C4  024600f0
    bne.w   loc_145D0                               ; 145C8  66000006
    bra.w   loc_14F0E                               ; 145CC  60000940
loc_145D0:
    move.b  #$1, $22(a6)                            ; 145D0  1d7c00010022  estado
    clr.b   $23(a6)                                 ; 145D6  422e0023  passo_do_script
    move.b  #$4, $24(a6)                            ; 145DA  1d7c00040024  duracao_do_passo

; --------------------------------------------------------------------------------
gilius_estado_01_andando:
    bsr.w   sub_149D8                               ; 145E0  610003f6
    bcc.w   loc_14B18                               ; 145E4  64000532
    tst.b   $2d(a5)                                 ; 145E8  4a2d002d
    bne.w   loc_146F2                               ; 145EC  66000104
    btst.b  #$1, d7                                 ; 145F0  08070001
    bne.w   loc_149FE                               ; 145F4  66000408
    btst.b  #$2, d7                                 ; 145F8  08070002
    beq.b   loc_14608                               ; 145FC  670a
    btst.b  #$4, $58(a6)                            ; 145FE  082e00040058  colisao
    bne.w   loc_1480E                               ; 14604  66000208
loc_14608:
    move.w  #$80, d0                                ; 14608  303c0080
    move.w  d0, $42(a6)                             ; 1460C  3d400042  acel_x
    move.w  d0, $48(a6)                             ; 14610  3d400048  acel_z
    andi.w  #$f0, d6                                ; 14614  024600f0
    bne.b   loc_1464C                               ; 14618  6632
    btst.b  #$6, $ec26.w                            ; 1461A  08380006ec26
    bne.b   loc_1462A                               ; 14620  6608
    subq.b  #$1, $25(a6)                            ; 14622  532e0025
    beq.w   loc_14576                               ; 14626  6700ff4e
loc_1462A:
    moveq   #$0, d0                                 ; 1462A  7000
    move.w  d0, $44(a6)                             ; 1462C  3d400044  alvo_vel_x
    move.w  d0, $4a(a6)                             ; 14630  3d40004a  alvo_vel_z
    tst.w   $40(a6)                                 ; 14634  4a6e0040  vel_x
    bne.w   loc_14F0E                               ; 14638  660008d4
    tst.w   $46(a6)                                 ; 1463C  4a6e0046  vel_z
    bne.w   loc_14F0E                               ; 14640  660008cc
    addq.b  #$1, $24(a6)                            ; 14644  522e0024  duracao_do_passo
    bra.w   loc_14F0E                               ; 14648  600008c4
loc_1464C:
    move.b  #$3c, $25(a6)                           ; 1464C  1d7c003c0025
    move.b  d6, d0                                  ; 14652  1006
    andi.b  #$c0, d0                                ; 14654  020000c0
    beq.b   loc_14692                               ; 14658  6738
    move.b  d6, d0                                  ; 1465A  1006
    andi.b  #$30, d0                                ; 1465C  02000030
    beq.b   loc_146B4                               ; 14660  6752
    move.w  #$5a, d0                                ; 14662  303c005a
    move.w  d0, $42(a6)                             ; 14666  3d400042  acel_x
    move.w  d0, $48(a6)                             ; 1466A  3d400048  acel_z
    move.w  #$fef0, $44(a6)                         ; 1466E  3d7cfef00044  alvo_vel_x
    move.w  #$110, $4a(a6)                          ; 14674  3d7c0110004a  alvo_vel_z
    bset.b  #$4, $c(a6)                             ; 1467A  08ee0004000c  direcao(b7)/costas(b4)
    btst.b  #$4, d6                                 ; 14680  08060004
    bne.b   loc_146C4                               ; 14684  663e
    neg.w   $4a(a6)                                 ; 14686  446e004a  alvo_vel_z
    bclr.b  #$4, $c(a6)                             ; 1468A  08ae0004000c  direcao(b7)/costas(b4)
    bra.b   loc_146C4                               ; 14690  6032
loc_14692:
    clr.w   $44(a6)                                 ; 14692  426e0044  alvo_vel_x
    move.w  #$180, $4a(a6)                          ; 14696  3d7c0180004a  alvo_vel_z
    bset.b  #$4, $c(a6)                             ; 1469C  08ee0004000c  direcao(b7)/costas(b4)
    btst.b  #$4, d6                                 ; 146A2  08060004
    bne.b   loc_146DA                               ; 146A6  6632
    neg.w   $4a(a6)                                 ; 146A8  446e004a  alvo_vel_z
    bclr.b  #$4, $c(a6)                             ; 146AC  08ae0004000c  direcao(b7)/costas(b4)
    bra.b   loc_146DA                               ; 146B2  6026
loc_146B4:
    bset.b  #$4, $c(a6)                             ; 146B4  08ee0004000c  direcao(b7)/costas(b4)
    clr.w   $4a(a6)                                 ; 146BA  426e004a  alvo_vel_z
    move.w  #$fe80, $44(a6)                         ; 146BE  3d7cfe800044  alvo_vel_x
loc_146C4:
    bset.b  #$7, $c(a6)                             ; 146C4  08ee0007000c  direcao(b7)/costas(b4)
    btst.b  #$7, d6                                 ; 146CA  08060007
    bne.b   loc_146DA                               ; 146CE  660a
    neg.w   $44(a6)                                 ; 146D0  446e0044  alvo_vel_x
    bclr.b  #$7, $c(a6)                             ; 146D4  08ae0007000c  direcao(b7)/costas(b4)
loc_146DA:
    lea.l   $15100(pc), a0                          ; 146DA  41fa0a24  script_15100
    btst.b  #$4, $c(a6)                             ; 146DE  082e0004000c  direcao(b7)/costas(b4)
    bne.b   loc_146EA                               ; 146E4  6604
    lea.l   $15154(pc), a0                          ; 146E6  41fa0a6c  script_15154
loc_146EA:
    move.l  a0, $28(a6)                             ; 146EA  2d480028  script
    bra.w   loc_14F0E                               ; 146EE  6000081e
loc_146F2:
    move.b  #$2, $22(a6)                            ; 146F2  1d7c00020022  estado
    moveq   #$0, d0                                 ; 146F8  7000
    move.w  d0, $46(a6)                             ; 146FA  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 146FE  3d40004a  alvo_vel_z
    move.b  d0, $23(a6)                             ; 14702  1d400023  passo_do_script
    move.b  #$1, $24(a6)                            ; 14706  1d7c00010024  duracao_do_passo
    lea.l   $151a8(pc), a0                          ; 1470C  41fa0a9a  script_151A8
    move.l  a0, $28(a6)                             ; 14710  2d480028  script

; --------------------------------------------------------------------------------
gilius_estado_02_correndo:
    bsr.w   sub_149D8                               ; 14714  610002c2
    bcc.w   loc_14B18                               ; 14718  640003fe
    btst.b  #$1, d7                                 ; 1471C  08070001
    bne.w   loc_14794                               ; 14720  66000072
    btst.b  #$2, d7                                 ; 14724  08070002
    beq.b   loc_14746                               ; 14728  671c
    btst.b  #$4, $58(a6)                            ; 1472A  082e00040058  colisao
    beq.b   loc_14746                               ; 14730  6714
    move.w  #$100, d0                               ; 14732  303c0100
    tst.w   $40(a6)                                 ; 14736  4a6e0040  vel_x
    bpl.b   loc_1473E                               ; 1473A  6a02
    neg.w   d0                                      ; 1473C  4440
loc_1473E:
    move.w  d0, $40(a6)                             ; 1473E  3d400040  vel_x
    bra.w   loc_14806                               ; 14742  600000c2
loc_14746:
    move.b  $58(a6), d0                             ; 14746  102e0058  colisao
    andi.w  #$c0, d0                                ; 1474A  024000c0
    bne.w   loc_14576                               ; 1474E  6600fe26
    andi.w  #$f0, d6                                ; 14752  024600f0
    move.w  #$80, $42(a6)                           ; 14756  3d7c00800042  acel_x
    cmpi.w  #$80, d6                                ; 1475C  0c460080
    beq.b   loc_14784                               ; 14760  6722
    cmpi.w  #$40, d6                                ; 14762  0c460040
    beq.b   loc_14774                               ; 14766  670c
    lea.l   $15100(pc), a0                          ; 14768  41fa0996  script_15100
    move.l  a0, $28(a6)                             ; 1476C  2d480028  script
    bra.w   loc_145D0                               ; 14770  6000fe5e
loc_14774:
    bclr.b  #$7, $c(a6)                             ; 14774  08ae0007000c  direcao(b7)/costas(b4)
    move.w  #$400, $44(a6)                          ; 1477A  3d7c04000044  alvo_vel_x
    bra.w   loc_14F0E                               ; 14780  6000078c
loc_14784:
    bset.b  #$7, $c(a6)                             ; 14784  08ee0007000c  direcao(b7)/costas(b4)
    move.w  #$fc00, $44(a6)                         ; 1478A  3d7cfc000044  alvo_vel_x
    bra.w   loc_14F0E                               ; 14790  6000077c
loc_14794:
    move.b  #$3, $22(a6)                            ; 14794  1d7c00030022  estado
    move.w  #$fd00, $4c(a6)                         ; 1479A  3d7cfd00004c  vel_y
    clr.b   $23(a6)                                 ; 147A0  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 147A4  1d7c00010024  duracao_do_passo
    lea.l   $1562c(pc), a0                          ; 147AA  41fa0e80  script_1562C
    move.l  a0, $28(a6)                             ; 147AE  2d480028  script
    bclr.b  #$4, $58(a6)                            ; 147B2  08ae00040058  colisao
    clr.b   $25(a6)                                 ; 147B8  422e0025

; --------------------------------------------------------------------------------
gilius_estado_03_ataque_correndo:
    btst.b  #$4, $58(a6)                            ; 147BC  082e00040058  colisao
    bne.b   loc_147EE                               ; 147C2  662a
    tst.b   $25(a6)                                 ; 147C4  4a2e0025
    bne.b   loc_147E2                               ; 147C8  6618
    move.b  $58(a6), d0                             ; 147CA  102e0058  colisao
    andi.w  #$c0, d0                                ; 147CE  024000c0
    bne.b   loc_147E2                               ; 147D2  660e
    moveq   #$1, d5                                 ; 147D4  7a01
    move.l  a5, -(a7)                               ; 147D6  2f0d
    moveq   #$0, d0                                 ; 147D8  7000
    movea.l (a7)+, a5                               ; 147DA  2a5f
    tst.b   d0                                      ; 147DC  4a00
    beq.w   loc_14F0E                               ; 147DE  6700072e
loc_147E2:
    clr.w   $40(a6)                                 ; 147E2  426e0040  vel_x
    clr.w   $44(a6)                                 ; 147E6  426e0044  alvo_vel_x
    bra.w   loc_14F0E                               ; 147EA  60000722
loc_147EE:
    move.b  #$80, d6                                ; 147EE  1c3c0080
    moveq   #$0, d7                                 ; 147F2  7e00
    btst.b  #$7, $c(a6)                             ; 147F4  082e0007000c  direcao(b7)/costas(b4)
    bne.w   loc_145D0                               ; 147FA  6600fdd4
    move.b  #$40, d6                                ; 147FE  1c3c0040
    bra.w   loc_145D0                               ; 14802  6000fdcc
loc_14806:
    move.b  #$5, $22(a6)                            ; 14806  1d7c00050022  estado
    bra.b   loc_14814                               ; 1480C  6006
loc_1480E:
    move.b  #$4, $22(a6)                            ; 1480E  1d7c00040022  estado
loc_14814:
    lea.l   $15644(pc), a0                          ; 14814  41fa0e2e  script_15644
    move.l  a0, $28(a6)                             ; 14818  2d480028  script
    move.b  #$7, $24(a6)                            ; 1481C  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 14822  7000
    move.b  d0, $23(a6)                             ; 14824  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 14828  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 1482C  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 14830  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 14834  3d400046  vel_z
    move.w  d0, $48(a6)                             ; 14838  3d400048  acel_z
    move.w  d0, $4a(a6)                             ; 1483C  3d40004a  alvo_vel_z
    bclr.b  #$4, $58(a6)                            ; 14840  08ae00040058  colisao

; --------------------------------------------------------------------------------
gilius_estado_04_salto:
    cmpi.b  #$1, $23(a6)                            ; 14846  0c2e00010023  passo_do_script
    bcs.w   loc_14F0E                               ; 1484C  650006c0
    bne.b   loc_1489C                               ; 14850  664a
    cmpi.b  #$1, $24(a6)                            ; 14852  0c2e00010024  duracao_do_passo
    bne.w   loc_14F0E                               ; 14858  660006b4
    move.w  #$fa00, d0                              ; 1485C  303cfa00
    cmpi.b  #$4, $22(a6)                            ; 14860  0c2e00040022  estado
    beq.b   loc_1486C                               ; 14866  6704
    move.w  #$f800, d0                              ; 14868  303cf800
loc_1486C:
    move.w  d0, $4c(a6)                             ; 1486C  3d40004c  vel_y
    andi.w  #$c0, d6                                ; 14870  024600c0
    beq.w   loc_14F0E                               ; 14874  67000698
    move.w  #$ff00, d1                              ; 14878  323cff00
    bset.b  #$7, $c(a6)                             ; 1487C  08ee0007000c  direcao(b7)/costas(b4)
    btst.b  #$7, d6                                 ; 14882  08060007
    bne.b   loc_14890                               ; 14886  6608
    bclr.b  #$7, $c(a6)                             ; 14888  08ae0007000c  direcao(b7)/costas(b4)
    neg.w   d1                                      ; 1488E  4441
loc_14890:
    move.w  d1, $40(a6)                             ; 14890  3d410040  vel_x
    move.w  d1, $44(a6)                             ; 14894  3d410044  alvo_vel_x
    bra.w   loc_14F0E                               ; 14898  60000674
loc_1489C:
    btst.b  #$4, $58(a6)                            ; 1489C  082e00040058  colisao
    bne.b   loc_148F6                               ; 148A2  6652
    move.b  #$ff, $24(a6)                           ; 148A4  1d7c00ff0024  duracao_do_passo
    move.b  #$2, $23(a6)                            ; 148AA  1d7c00020023  passo_do_script
    tst.b   $4c(a6)                                 ; 148B0  4a2e004c  vel_y
    bmi.b   loc_148BC                               ; 148B4  6b06
    move.b  #$3, $23(a6)                            ; 148B6  1d7c00030023  passo_do_script
loc_148BC:
    btst.b  #$1, d7                                 ; 148BC  08070001
    bne.w   loc_14934                               ; 148C0  66000072
loc_148C4:
    clr.w   $44(a6)                                 ; 148C4  426e0044  alvo_vel_x
    move.w  #$10, $42(a6)                           ; 148C8  3d7c00100042  acel_x
    andi.w  #$c0, d6                                ; 148CE  024600c0
    beq.w   loc_14F0E                               ; 148D2  6700063a
    move.w  #$ff00, d1                              ; 148D6  323cff00
    bset.b  #$7, $c(a6)                             ; 148DA  08ee0007000c  direcao(b7)/costas(b4)
    btst.b  #$7, d6                                 ; 148E0  08060007
    bne.b   loc_148EE                               ; 148E4  6608
    bclr.b  #$7, $c(a6)                             ; 148E6  08ae0007000c  direcao(b7)/costas(b4)
    neg.w   d1                                      ; 148EC  4441
loc_148EE:
    move.w  d1, $44(a6)                             ; 148EE  3d410044  alvo_vel_x
    bra.w   loc_14F0E                               ; 148F2  6000061a
loc_148F6:
    cmpi.b  #$4, $23(a6)                            ; 148F6  0c2e00040023  passo_do_script
    beq.b   loc_14926                               ; 148FC  6728
loc_148FE:
    move.b  #$4, $22(a6)                            ; 148FE  1d7c00040022  estado
    lea.l   $15644(pc), a0                          ; 14904  41fa0d3e  script_15644
    move.l  a0, $28(a6)                             ; 14908  2d480028  script
    move.b  #$4, $23(a6)                            ; 1490C  1d7c00040023  passo_do_script
    move.b  #$7, $24(a6)                            ; 14912  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 14918  7000
    move.w  d0, $40(a6)                             ; 1491A  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 1491E  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 14922  3d400044  alvo_vel_x
loc_14926:
    cmpi.b  #$1, $24(a6)                            ; 14926  0c2e00010024  duracao_do_passo
    beq.w   loc_14576                               ; 1492C  6700fc48
    bra.w   loc_14F0E                               ; 14930  600005dc
loc_14934:
    moveq   #$90, d0                                ; 14934  7090
    jsr     toca_som                                ; 14936  4eb900003616  Poe o comando D0 na fila $EC40.
    move.b  #$1d, $22(a6)                           ; 1493C  1d7c001d0022  estado
    lea.l   $1568c(pc), a0                          ; 14942  41fa0d48  script_1568C
    move.l  a0, $28(a6)                             ; 14946  2d480028  script
    move.b  #$1, $24(a6)                            ; 1494A  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 14950  7000
    move.b  d0, $25(a6)                             ; 14952  1d400025
    cmpi.b  #$2, $23(a6)                            ; 14956  0c2e00020023  passo_do_script
    beq.b   loc_14960                               ; 1495C  6702
    moveq   #$1, d0                                 ; 1495E  7001
loc_14960:
    move.b  d0, $23(a6)                             ; 14960  1d400023  passo_do_script

; --------------------------------------------------------------------------------
gilius_estado_29_ataque_no_salto:
    btst.b  #$1, d6                                 ; 14964  08060001
    bne.b   loc_14970                               ; 14968  6606
    move.b  #$1, $25(a6)                            ; 1496A  1d7c00010025
loc_14970:
    btst.b  #$4, $58(a6)                            ; 14970  082e00040058  colisao
    bne.w   loc_148FE                               ; 14976  6600ff86
    tst.b   $23(a6)                                 ; 1497A  4a2e0023  passo_do_script
    bne.w   loc_14F0E                               ; 1497E  6600058e
    cmpi.b  #$2, $24(a6)                            ; 14982  0c2e00020024  duracao_do_passo
    bne.w   loc_14F0E                               ; 14988  66000584
    tst.b   $25(a6)                                 ; 1498C  4a2e0025
    bne.b   loc_149A0                               ; 14990  660e
    move.w  $54(a6), d0                             ; 14992  302e0054  altura_do_chao
    sub.w   $18(a6), d0                             ; 14996  906e0018  y
    cmpi.w  #$50, d0                                ; 1499A  0c400050
    bcc.b   loc_149B2                               ; 1499E  6412
loc_149A0:
    move.b  #$4, $22(a6)                            ; 149A0  1d7c00040022  estado
    lea.l   $15644(pc), a0                          ; 149A6  41fa0c9c  script_15644
    move.l  a0, $28(a6)                             ; 149AA  2d480028  script
    bra.w   loc_1489C                               ; 149AE  6000feec
loc_149B2:
    move.b  #$1e, $22(a6)                           ; 149B2  1d7c001e0022  estado
    lea.l   $156d6(pc), a0                          ; 149B8  41fa0d1c  script_156D6
    move.l  a0, $28(a6)                             ; 149BC  2d480028  script
    clr.b   $23(a6)                                 ; 149C0  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 149C4  1d7c00010024  duracao_do_passo

; --------------------------------------------------------------------------------
gilius_estado_30_ataque_descendente:
    btst.b  #$4, $58(a6)                            ; 149CA  082e00040058  colisao
    bne.w   loc_148FE                               ; 149D0  6600ff2c
    bra.w   loc_148C4                               ; 149D4  6000feee

; --------------------------------------------------------------------------------
sub_149D8:
    btst.b  #$0, d7                                 ; 149D8  08070000
    beq.b   loc_149F8                               ; 149DC  671a
    btst.b  #$4, $58(a6)                            ; 149DE  082e00040058  colisao
    beq.b   loc_149F8                               ; 149E4  6712
    tst.b   $30(a5)                                 ; 149E6  4a2d0030
    beq.b   loc_149F8                               ; 149EA  670c
    tst.b   $ec9f.w                                 ; 149EC  4a38ec9f  magia_em_curso
    bne.b   loc_149F8                               ; 149F0  6606
    jmp     magia_gilius                            ; 149F2  4ef9000077c4
loc_149F8:
    move.w  #$1, ccr                                ; 149F8  44fc0001
    rts                                             ; 149FC  4e75
loc_149FE:
    andi.w  #$6, d7                                 ; 149FE  02470006
    cmpi.b  #$6, d7                                 ; 14A02  0c070006
    beq.w   loc_14A90                               ; 14A06  67000088
    lea.l   $1506c(pc), a1                          ; 14A0A  43fa0660  tabela_de_alcance_dos_golpes_gilius
    jsr     jogador_escolhe_ataque                  ; 14A0E  4eb90000a98e  Jogador: testa os inimigos e escolhe o golpe conforme distancia e estado do alvo.
    lea.l   $15088(pc), a0                          ; 14A14  41fa0672  tabela_de_golpes_gilius
    add.w   d3, d3                                  ; 14A18  d643
    add.w   d3, d3                                  ; 14A1A  d643
    movea.l (a0, d3.w), a0                          ; 14A1C  20703000
    jmp     (a0)                                    ; 14A20  4ed0

; --------------------------------------------------------------------------------
gilius_golpe_0:
    move.b  #$90, $3e(a6)                           ; 14A22  1d7c0090003e  som_do_golpe
    cmpi.b  #$15, $22(a6)                           ; 14A28  0c2e00150022  estado
    beq.b   gilius_golpe_1                          ; 14A2E  670c
    move.b  #$14, $22(a6)                           ; 14A30  1d7c00140022  estado
    lea.l   $151fc(pc), a0                          ; 14A36  41fa07c4  script_151FC
    bra.b   loc_14AA6                               ; 14A3A  606a

; --------------------------------------------------------------------------------
gilius_golpe_1:
    move.b  #$16, $22(a6)                           ; 14A3C  1d7c00160022  estado
    lea.l   $15300(pc), a0                          ; 14A42  41fa08bc  script_15300
    bra.b   loc_14AA6                               ; 14A46  605e

; --------------------------------------------------------------------------------
gilius_golpe_2:
    move.b  #$17, $22(a6)                           ; 14A48  1d7c00170022  estado
    lea.l   $1537a(pc), a0                          ; 14A4E  41fa092a  script_1537A
    bra.b   loc_14AA6                               ; 14A52  6052

; --------------------------------------------------------------------------------
gilius_golpe_3:
    move.b  #$18, $22(a6)                           ; 14A54  1d7c00180022  estado
    lea.l   $153da(pc), a0                          ; 14A5A  41fa097e  script_153DA
    bra.b   loc_14AA6                               ; 14A5E  6046

; --------------------------------------------------------------------------------
gilius_golpe_4:
    move.b  #$90, $3e(a6)                           ; 14A60  1d7c0090003e  som_do_golpe
    move.b  #$19, $22(a6)                           ; 14A66  1d7c00190022  estado
    lea.l   $1542e(pc), a0                          ; 14A6C  41fa09c0  script_1542E
    bra.b   loc_14AA6                               ; 14A70  6034

; --------------------------------------------------------------------------------
gilius_golpe_5:
    move.b  #$1a, $22(a6)                           ; 14A72  1d7c001a0022  estado
    lea.l   $154b8(pc), a0                          ; 14A78  41fa0a3e  script_154B8
    bra.b   loc_14AA6                               ; 14A7C  6028

; --------------------------------------------------------------------------------
gilius_golpe_6:
    move.b  #$1b, $22(a6)                           ; 14A7E  1d7c001b0022  estado
    bset.b  #$7, $d(a6)                             ; 14A84  08ee0007000d
    lea.l   $15524(pc), a0                          ; 14A8A  41fa0a98  script_15524
    bra.b   loc_14AA6                               ; 14A8E  6016
loc_14A90:
    move.b  #$be, $3e(a6)                           ; 14A90  1d7c00be003e  som_do_golpe
    move.b  #$1c, $22(a6)                           ; 14A96  1d7c001c0022  estado
    bchg.b  #$7, $c(a6)                             ; 14A9C  086e0007000c  direcao(b7)/costas(b4)
    lea.l   $15578(pc), a0                          ; 14AA2  41fa0ad4  script_15578
loc_14AA6:
    move.l  a0, $28(a6)                             ; 14AA6  2d480028  script
    move.b  #$1, $24(a6)                            ; 14AAA  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 14AB0  7000
    move.b  d0, $23(a6)                             ; 14AB2  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 14AB6  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 14ABA  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 14ABE  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 14AC2  3d400046  vel_z
    move.w  d0, $48(a6)                             ; 14AC6  3d400048  acel_z
    move.w  d0, $4a(a6)                             ; 14ACA  3d40004a  alvo_vel_z
    bra.b   gilius_estado_20_golpe_1                ; 14ACE  6006

; --------------------------------------------------------------------------------
gilius_estado_27_arremesso:
    bset.b  #$7, $d(a6)                             ; 14AD0  08ee0007000d

; --------------------------------------------------------------------------------
gilius_estado_20_golpe_1:
    tst.b   $23(a6)                                 ; 14AD6  4a2e0023  passo_do_script
    bne.w   loc_14F0E                               ; 14ADA  66000432
    cmpi.b  #$2, $24(a6)                            ; 14ADE  0c2e00020024  duracao_do_passo
    bcs.w   loc_14F0E                               ; 14AE4  65000428
    beq.w   loc_14576                               ; 14AE8  6700fa8c
    bsr.w   sub_149D8                               ; 14AEC  6100feea
    bcc.w   loc_14B18                               ; 14AF0  64000026
    btst.b  #$1, d7                                 ; 14AF4  08070001
    bne.w   loc_149FE                               ; 14AF8  6600ff04
    btst.b  #$2, d7                                 ; 14AFC  08070002
    beq.b   loc_14B0C                               ; 14B00  670a
    btst.b  #$4, $58(a6)                            ; 14B02  082e00040058  colisao
    bne.w   loc_1480E                               ; 14B08  6600fd04
loc_14B0C:
    andi.w  #$f0, d6                                ; 14B0C  024600f0
    bne.w   loc_145D0                               ; 14B10  6600fabe
    bra.w   loc_14F0E                               ; 14B14  600003f8
loc_14B18:
    move.b  #$3, $ec9f.w                            ; 14B18  11fc0003ec9f  magia_em_curso
    move.b  $ed09.w, $eca1.w                        ; 14B1E  11f8ed09eca1
    move.b  #$1f, $22(a6)                           ; 14B24  1d7c001f0022  estado
    lea.l   $150c4(pc), a0                          ; 14B2A  41fa0598  script_150C4
    bra.w   loc_14AA6                               ; 14B2E  6000ff76

; --------------------------------------------------------------------------------
gilius_estado_31_lancando_magia:
    tst.b   $ec9f.w                                 ; 14B32  4a38ec9f  magia_em_curso
    bne.w   loc_14F0E                               ; 14B36  660003d6
    clr.b   $30(a5)                                 ; 14B3A  422d0030
    bra.w   loc_14576                               ; 14B3E  6000fa36

; --------------------------------------------------------------------------------
gilius_reacao_00:
    btst.b  #$4, $58(a6)                            ; 14B42  082e00040058  colisao
    beq.w   gilius_reacao_04                        ; 14B48  670000ac
    moveq   #$91, d0                                ; 14B4C  7091
    tst.b   $7b(a6)                                 ; 14B4E  4a2e007b  vulnerabilidade
    bne.b   gilius_reacao_01                        ; 14B52  660c
    move.b  #$6, $22(a6)                            ; 14B54  1d7c00060022  estado
    lea.l   $156ee(pc), a0                          ; 14B5A  41fa0b92  script_156EE
    bra.b   loc_14BA2                               ; 14B5E  6042

; --------------------------------------------------------------------------------
gilius_reacao_01:
    moveq   #$91, d0                                ; 14B60  7091
    move.b  #$2, $79(a6)                            ; 14B62  1d7c00020079  golpe_recebido
    move.b  #$7, $22(a6)                            ; 14B68  1d7c00070022  estado
    lea.l   $1571e(pc), a0                          ; 14B6E  41fa0bae  script_1571E
    bra.b   loc_14BA2                               ; 14B72  602e

; --------------------------------------------------------------------------------
gilius_reacao_02:
    btst.b  #$4, $58(a6)                            ; 14B74  082e00040058  colisao
    beq.w   gilius_reacao_04                        ; 14B7A  6700007a
    moveq   #$94, d0                                ; 14B7E  7094
    move.b  #$8, $22(a6)                            ; 14B80  1d7c00080022  estado
    lea.l   $1574e(pc), a0                          ; 14B86  41fa0bc6  script_1574E
    bra.b   loc_14BA2                               ; 14B8A  6016

; --------------------------------------------------------------------------------
gilius_reacao_03:
    btst.b  #$4, $58(a6)                            ; 14B8C  082e00040058  colisao
    beq.w   gilius_reacao_04                        ; 14B92  67000062
    moveq   #$94, d0                                ; 14B96  7094
    move.b  #$9, $22(a6)                            ; 14B98  1d7c00090022  estado
    lea.l   $1574e(pc), a0                          ; 14B9E  41fa0bae  script_1574E
loc_14BA2:
    move.b  $79(a6), $7b(a6)                        ; 14BA2  1d6e0079007b  golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                 ; 14BA8  422e0079  golpe_recebido
    move.l  a0, $28(a6)                             ; 14BAC  2d480028  script
    jsr     toca_som                                ; 14BB0  4eb900003616  Poe o comando D0 na fila $EC40.
    clr.b   $23(a6)                                 ; 14BB6  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 14BBA  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 14BC0  7000
    move.w  d0, $40(a6)                             ; 14BC2  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 14BC6  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 14BCA  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 14BCE  3d40004a  alvo_vel_z
    move.b  $7a(a6), d0                             ; 14BD2  102e007a
    jmp     desconta_energia                        ; 14BD6  4ef90000c726

; --------------------------------------------------------------------------------
gilius_estado_06_atingido_1:
    tst.b   $23(a6)                                 ; 14BDC  4a2e0023  passo_do_script
    bne.w   loc_14F0E                               ; 14BE0  6600032c
    cmpi.b  #$2, $24(a6)                            ; 14BE4  0c2e00020024  duracao_do_passo
    bne.w   loc_14F0E                               ; 14BEA  66000322
    clr.b   $7b(a6)                                 ; 14BEE  422e007b  vulnerabilidade
    bra.w   loc_14576                               ; 14BF2  6000f982

; --------------------------------------------------------------------------------
gilius_reacao_04:
    move.b  #$ff, $79(a6)                           ; 14BF6  1d7c00ff0079  golpe_recebido
    move.b  #$a, $22(a6)                            ; 14BFC  1d7c000a0022  estado
    lea.l   $15772(pc), a0                          ; 14C02  41fa0b6e  script_15772
    bra.b   loc_14C18                               ; 14C06  6010

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_14C08:
    move.b  #$ff, $79(a6)                           ; 14C08  1d7c00ff0079  golpe_recebido
    move.b  #$b, $22(a6)                            ; 14C0E  1d7c000b0022  estado
    lea.l   $15772(pc), a0                          ; 14C14  41fa0b5c  script_15772
loc_14C18:
    move.b  $79(a6), $7b(a6)                        ; 14C18  1d6e0079007b  golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                 ; 14C1E  422e0079  golpe_recebido
    move.l  a0, $28(a6)                             ; 14C22  2d480028  script
    clr.b   $23(a6)                                 ; 14C26  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 14C2A  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 14C30  7000
    move.w  d0, $46(a6)                             ; 14C32  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 14C36  3d40004a  alvo_vel_z
    move.w  #$fe80, d1                              ; 14C3A  323cfe80
    btst.b  #$7, $c(a6)                             ; 14C3E  082e0007000c  direcao(b7)/costas(b4)
    beq.b   loc_14C48                               ; 14C44  6702
    neg.w   d1                                      ; 14C46  4441
loc_14C48:
    move.w  #$fc00, $4c(a6)                         ; 14C48  3d7cfc00004c  vel_y
    move.w  d1, $40(a6)                             ; 14C4E  3d410040  vel_x
    move.w  d1, $44(a6)                             ; 14C52  3d410044  alvo_vel_x
    bclr.b  #$4, $58(a6)                            ; 14C56  08ae00040058  colisao
    move.b  $7a(a6), d0                             ; 14C5C  102e007a
    jsr     desconta_energia                        ; 14C60  4eb90000c726  Desconta D0 da energia +$70.
    moveq   #$95, d0                                ; 14C66  7095
    tst.b   $70(a6)                                 ; 14C68  4a2e0070  energia
    bne.b   loc_14C70                               ; 14C6C  6602
    moveq   #$46, d0                                ; 14C6E  7046
loc_14C70:
    jmp     toca_som                                ; 14C70  4ef900003616

; --------------------------------------------------------------------------------
gilius_estado_10_derrubado_1:
    btst.b  #$4, $58(a6)                            ; 14C76  082e00040058  colisao
    bne.w   loc_14E16                               ; 14C7C  66000198
    bra.w   loc_14F0E                               ; 14C80  6000028c

; --------------------------------------------------------------------------------
gilius_reacao_11:
    btst.b  #$4, $58(a6)                            ; 14C84  082e00040058  colisao
    beq.w   gilius_reacao_04                        ; 14C8A  6700ff6a
    moveq   #$a1, d0                                ; 14C8E  70a1
    move.b  #$ff, $79(a6)                           ; 14C90  1d7c00ff0079  golpe_recebido
    move.b  #$11, $22(a6)                           ; 14C96  1d7c00110022  estado
    lea.l   $1587a(pc), a0                          ; 14C9C  41fa0bdc  script_1587A
    bra.w   loc_14BA2                               ; 14CA0  6000ff00

; --------------------------------------------------------------------------------
gilius_estado_17_atingido_por_magia:
    tst.b   $23(a6)                                 ; 14CA4  4a2e0023  passo_do_script
    bne.w   loc_14F0E                               ; 14CA8  66000264
    cmpi.b  #$2, $24(a6)                            ; 14CAC  0c2e00020024  duracao_do_passo
    bne.w   loc_14F0E                               ; 14CB2  6600025a
    move.b  #$a, $22(a6)                            ; 14CB6  1d7c000a0022  estado
    lea.l   $15896(pc), a0                          ; 14CBC  41fa0bd8  script_15896
    move.l  a0, $28(a6)                             ; 14CC0  2d480028  script
    clr.b   $23(a6)                                 ; 14CC4  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 14CC8  1d7c00010024  duracao_do_passo
    move.w  #$ff00, $4c(a6)                         ; 14CCE  3d7cff00004c  vel_y
    bclr.b  #$4, $58(a6)                            ; 14CD4  08ae00040058  colisao
    clr.w   $1a(a6)                                 ; 14CDA  426e001a
    rts                                             ; 14CDE  4e75

; --------------------------------------------------------------------------------
gilius_reacao_06:
    move.b  #$ff, $7b(a6)                           ; 14CE0  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 14CE6  422e0079  golpe_recebido
    move.b  #$c, $22(a6)                            ; 14CEA  1d7c000c0022  estado
    lea.l   $157ba(pc), a0                          ; 14CF0  41fa0ac8  script_157BA
    move.l  a0, $28(a6)                             ; 14CF4  2d480028  script
    clr.b   $23(a6)                                 ; 14CF8  422e0023  passo_do_script
    move.b  #$d, $24(a6)                            ; 14CFC  1d7c000d0024  duracao_do_passo
    moveq   #$0, d0                                 ; 14D02  7000
    move.w  d0, $40(a6)                             ; 14D04  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 14D08  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 14D0C  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 14D10  3d40004a  alvo_vel_z
    rts                                             ; 14D14  4e75

; --------------------------------------------------------------------------------
gilius_estado_12_agarrado_e_arremessado:
    cmpi.b  #$4, $23(a6)                            ; 14D16  0c2e00040023  passo_do_script
    beq.b   loc_14D4E                               ; 14D1C  6730
    bcs.w   loc_14F0E                               ; 14D1E  650001ee
    btst.b  #$4, $58(a6)                            ; 14D22  082e00040058  colisao
    beq.w   loc_14F0E                               ; 14D28  670001e4
    moveq   #$4, d0                                 ; 14D2C  7004
    jsr     desconta_energia                        ; 14D2E  4eb90000c726  Desconta D0 da energia +$70.
    bchg.b  #$7, $c(a6)                             ; 14D34  086e0007000c  direcao(b7)/costas(b4)
    tst.b   $70(a6)                                 ; 14D3A  4a2e0070  energia
    bne.w   loc_14E16                               ; 14D3E  660000d6
    moveq   #$46, d0                                ; 14D42  7046
    jsr     toca_som                                ; 14D44  4eb900003616  Poe o comando D0 na fila $EC40.
    bra.w   loc_14E16                               ; 14D4A  600000ca
loc_14D4E:
    move.w  #$ffc6, d0                              ; 14D4E  303cffc6
    move.w  #$fd00, d1                              ; 14D52  323cfd00
    btst.b  #$7, $c(a6)                             ; 14D56  082e0007000c  direcao(b7)/costas(b4)
    beq.b   loc_14D62                               ; 14D5C  6704
    neg.w   d0                                      ; 14D5E  4440
    neg.w   d1                                      ; 14D60  4441
loc_14D62:
    add.w   d0, $10(a6)                             ; 14D62  d16e0010  x
    subi.w  #$2c, $18(a6)                           ; 14D66  046e002c0018  y
    move.w  #$fe00, $4c(a6)                         ; 14D6C  3d7cfe00004c  vel_y
    move.w  d1, $40(a6)                             ; 14D72  3d410040  vel_x
    move.w  d1, $44(a6)                             ; 14D76  3d410044  alvo_vel_x
    bra.w   loc_14F0E                               ; 14D7A  60000192

; --------------------------------------------------------------------------------
gilius_reacao_09:
    move.b  #$ff, $7b(a6)                           ; 14D7E  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 14D84  422e0079  golpe_recebido
    move.b  #$f, $22(a6)                            ; 14D88  1d7c000f0022  estado
    lea.l   $1581a(pc), a0                          ; 14D8E  41fa0a8a  script_1581A
    move.l  a0, $28(a6)                             ; 14D92  2d480028  script
    clr.b   $23(a6)                                 ; 14D96  422e0023  passo_do_script
    move.b  #$7, $24(a6)                            ; 14D9A  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 14DA0  7000
    move.w  d0, $40(a6)                             ; 14DA2  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 14DA6  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 14DAA  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 14DAE  3d40004a  alvo_vel_z
    rts                                             ; 14DB2  4e75

; --------------------------------------------------------------------------------
gilius_estado_15_arremessado_pelo_gigante:
    cmpi.b  #$3, $23(a6)                            ; 14DB4  0c2e00030023  passo_do_script
    beq.b   loc_14DE6                               ; 14DBA  672a
    bcs.w   loc_14F0E                               ; 14DBC  65000150
    btst.b  #$4, $58(a6)                            ; 14DC0  082e00040058  colisao
    beq.w   loc_14F0E                               ; 14DC6  67000146
    moveq   #$10, d0                                ; 14DCA  7010
    jsr     desconta_energia                        ; 14DCC  4eb90000c726  Desconta D0 da energia +$70.
    tst.b   $70(a6)                                 ; 14DD2  4a2e0070  energia
    bne.w   loc_14E16                               ; 14DD6  6600003e
    moveq   #$46, d0                                ; 14DDA  7046
    jsr     toca_som                                ; 14DDC  4eb900003616  Poe o comando D0 na fila $EC40.
    bra.w   loc_14E16                               ; 14DE2  60000032
loc_14DE6:
    move.w  #$ffe8, d0                              ; 14DE6  303cffe8
    move.w  #$ff80, d1                              ; 14DEA  323cff80
    btst.b  #$7, $c(a6)                             ; 14DEE  082e0007000c  direcao(b7)/costas(b4)
    beq.b   loc_14DFA                               ; 14DF4  6704
    neg.w   d0                                      ; 14DF6  4440
    neg.w   d1                                      ; 14DF8  4441
loc_14DFA:
    add.w   d0, $10(a6)                             ; 14DFA  d16e0010  x
    subi.w  #$68, $18(a6)                           ; 14DFE  046e00680018  y
    move.w  #$fc00, $4c(a6)                         ; 14E04  3d7cfc00004c  vel_y
    move.w  d1, $40(a6)                             ; 14E0A  3d410040  vel_x
    move.w  d1, $44(a6)                             ; 14E0E  3d410044  alvo_vel_x
    bra.w   loc_14F0E                               ; 14E12  600000fa
loc_14E16:
    move.b  #$1, $eca5.w                            ; 14E16  11fc0001eca5
    tst.b   $70(a6)                                 ; 14E1C  4a2e0070  energia
    beq.w   sub_14E98                               ; 14E20  67000076
    move.b  #$ff, $7b(a6)                           ; 14E24  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 14E2A  422e0079  golpe_recebido
    move.b  #$12, $22(a6)                           ; 14E2E  1d7c00120022  estado
    lea.l   $158c6(pc), a0                          ; 14E34  41fa0a90  script_158C6
    move.l  a0, $28(a6)                             ; 14E38  2d480028  script
    clr.b   $23(a6)                                 ; 14E3C  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 14E40  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 14E46  7000
    move.w  d0, $40(a6)                             ; 14E48  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 14E4C  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 14E50  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 14E54  3d40004a  alvo_vel_z
    moveq   #$97, d0                                ; 14E58  7097
    jmp     toca_som                                ; 14E5A  4ef900003616

; --------------------------------------------------------------------------------
gilius_estado_18_levantando:
    tst.b   $23(a6)                                 ; 14E60  4a2e0023  passo_do_script
    bne.w   loc_14F0E                               ; 14E64  660000a8
    cmpi.b  #$2, $24(a6)                            ; 14E68  0c2e00020024  duracao_do_passo
    bne.w   loc_14F0E                               ; 14E6E  6600009e
    move.b  #$78, $26(a6)                           ; 14E72  1d7c00780026  temporizador
    clr.b   $7b(a6)                                 ; 14E78  422e007b  vulnerabilidade
    bra.w   loc_14576                               ; 14E7C  6000f6f8

; --------------------------------------------------------------------------------
gilius_estado_32_dormindo_no_bonus:
    cmpi.b  #$5a, $ecc0.w                           ; 14E80  0c38005aecc0  bonus_dos_gnomos
    bcc.b   gilius_estado_18_levantando             ; 14E86  64d8
    move.b  #$1, $23(a6)                            ; 14E88  1d7c00010023  passo_do_script
    move.b  #$2, $24(a6)                            ; 14E8E  1d7c00020024  duracao_do_passo
    bra.w   loc_14F0E                               ; 14E94  60000078

; --------------------------------------------------------------------------------
sub_14E98:
    jsr     sub_0A824                               ; 14E98  4eb90000a824
    clr.b   $70(a6)                                 ; 14E9E  422e0070  energia
    move.b  #$ff, $7b(a6)                           ; 14EA2  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 14EA8  422e0079  golpe_recebido
    move.b  #$13, $22(a6)                           ; 14EAC  1d7c00130022  estado
    lea.l   $158f6(pc), a0                          ; 14EB2  41fa0a42  script_158F6
    move.l  a0, $28(a6)                             ; 14EB6  2d480028  script
    clr.b   $23(a6)                                 ; 14EBA  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 14EBE  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 14EC4  7000
    move.w  d0, $40(a6)                             ; 14EC6  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 14ECA  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 14ECE  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 14ED2  3d40004a  alvo_vel_z
    moveq   #$97, d0                                ; 14ED6  7097
    jmp     toca_som                                ; 14ED8  4ef900003616

; --------------------------------------------------------------------------------
gilius_estado_19_morrendo:
    tst.b   $23(a6)                                 ; 14EDE  4a2e0023  passo_do_script
    bne.w   loc_14F0E                               ; 14EE2  6600002a
    cmpi.b  #$2, $24(a6)                            ; 14EE6  0c2e00020024  duracao_do_passo
    bne.w   loc_14F0E                               ; 14EEC  66000020
    jsr     libera_paleta                           ; 14EF0  4eb90000400e  Libera a linha de paleta do objeto.
    clr.b   $7b(a6)                                 ; 14EF6  422e007b  vulnerabilidade
    movea.w $1c(a5), a0                             ; 14EFA  306d001c
    bset.b  #$5, (a0)                               ; 14EFE  08d00005
    jsr     oculta_sprite                           ; 14F02  4eb900004400  Marca o registro de sprite como escondido.
    clr.w   $0(a6)                                  ; 14F08  426e0000  flags
    rts                                             ; 14F0C  4e75
loc_14F0E:
    jsr     acelera_x                               ; 14F0E  4eb9000045c4  Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z                               ; 14F14  4eb9000045d8  Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade                               ; 14F1A  4eb900004626  Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao                         ; 14F20  4eb90000458e  Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     sub_0AF7A                               ; 14F26  4eb90000af7a
    jsr     colisao_cenario                         ; 14F2C  4eb90000c42c  Compara com o mapa de alturas.
    jsr     script_com_caixa_salvando               ; 14F32  4eb90000bd54  Salva a posicao base e cai em $BD66.
    jsr     toca_som_do_golpe                       ; 14F38  4eb90000a938  Toca +$3E no segundo passo do script.
    tst.b   $26(a6)                                 ; 14F3E  4a2e0026  temporizador
    beq.b   loc_14F4C                               ; 14F42  6708
    subq.b  #$1, $26(a6)                            ; 14F44  532e0026  temporizador
    clr.l   $6c(a6)                                 ; 14F48  42ae006c
loc_14F4C:
    cmpi.b  #$1b, $22(a6)                           ; 14F4C  0c2e001b0022  estado
    beq.b   loc_14F76                               ; 14F52  6722
    jsr     aplica_golpe                            ; 14F54  4eb90000ad26  Colisao golpe contra corpo; escreve +$79 no alvo.
    tst.b   d0                                      ; 14F5A  4a00
    beq.b   loc_14F84                               ; 14F5C  6726
    cmpi.b  #$14, $22(a6)                           ; 14F5E  0c2e00140022  estado
    bne.b   loc_14F76                               ; 14F64  6610
    move.b  #$15, $22(a6)                           ; 14F66  1d7c00150022  estado
    lea.l   $15286(pc), a0                          ; 14F6C  41fa0318  script_15286
    move.l  a0, $28(a6)                             ; 14F70  2d480028  script
    bra.b   loc_14F84                               ; 14F74  600e
loc_14F76:
    cmpi.b  #$3, $22(a6)                            ; 14F76  0c2e00030022  estado
    bne.b   loc_14F84                               ; 14F7C  6606
    move.b  #$1, $25(a6)                            ; 14F7E  1d7c00010025
loc_14F84:
    cmpi.b  #$13, $22(a6)                           ; 14F84  0c2e00130022  estado
    bne.b   loc_14F9A                               ; 14F8A  660e
    btst.b  #$2, $24(a6)                            ; 14F8C  082e00020024  duracao_do_passo
    beq.b   loc_14F9A                               ; 14F92  6706
    jmp     oculta_sprite                           ; 14F94  4ef900004400
loc_14F9A:
    jmp     desenha_base_centro                     ; 14F9A  4ef9000041fa
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 14FA0
    dc.w    $4E71,$4E71,$4E71,$4E71                     ; 14FB0

tabela_de_estados_gilius:            ; 14FB8
    dc.l    gilius_estado_00_parado                     ; [00] $145A4
    dc.l    gilius_estado_01_andando                    ; [01] $145E0
    dc.l    gilius_estado_02_correndo                   ; [02] $14714
    dc.l    gilius_estado_03_ataque_correndo            ; [03] $147BC
    dc.l    gilius_estado_04_salto                      ; [04] $14846
    dc.l    gilius_estado_04_salto                      ; [05] $14846
    dc.l    gilius_estado_06_atingido_1                 ; [06] $14BDC
    dc.l    gilius_estado_06_atingido_1                 ; [07] $14BDC
    dc.l    gilius_estado_06_atingido_1                 ; [08] $14BDC
    dc.l    gilius_estado_06_atingido_1                 ; [09] $14BDC
    dc.l    gilius_estado_10_derrubado_1                ; [10] $14C76
    dc.l    gilius_estado_10_derrubado_1                ; [11] $14C76
    dc.l    gilius_estado_12_agarrado_e_arremessado     ; [12] $14D16
    dc.l    gilius_estado_12_agarrado_e_arremessado     ; [13] $14D16
    dc.l    gilius_estado_12_agarrado_e_arremessado     ; [14] $14D16
    dc.l    gilius_estado_15_arremessado_pelo_gigante   ; [15] $14DB4
    dc.l    gilius_estado_12_agarrado_e_arremessado     ; [16] $14D16
    dc.l    gilius_estado_17_atingido_por_magia         ; [17] $14CA4
    dc.l    gilius_estado_18_levantando                 ; [18] $14E60
    dc.l    gilius_estado_19_morrendo                   ; [19] $14EDE
    dc.l    gilius_estado_20_golpe_1                    ; [20] $14AD6
    dc.l    gilius_estado_20_golpe_1                    ; [21] $14AD6
    dc.l    gilius_estado_20_golpe_1                    ; [22] $14AD6
    dc.l    gilius_estado_20_golpe_1                    ; [23] $14AD6
    dc.l    gilius_estado_20_golpe_1                    ; [24] $14AD6
    dc.l    gilius_estado_20_golpe_1                    ; [25] $14AD6
    dc.l    gilius_estado_20_golpe_1                    ; [26] $14AD6
    dc.l    gilius_estado_27_arremesso                  ; [27] $14AD0
    dc.l    gilius_estado_20_golpe_1                    ; [28] $14AD6
    dc.l    gilius_estado_29_ataque_no_salto            ; [29] $14964
    dc.l    gilius_estado_30_ataque_descendente         ; [30] $149CA
    dc.l    gilius_estado_31_lancando_magia             ; [31] $14B32
    dc.l    gilius_estado_32_dormindo_no_bonus          ; [32] $14E80

tabela_de_reacoes_gilius:            ; 1503C
    dc.l    gilius_reacao_00                            ; [00] $14B42
    dc.l    gilius_reacao_01                            ; [01] $14B60
    dc.l    gilius_reacao_02                            ; [02] $14B74
    dc.l    gilius_reacao_03                            ; [03] $14B8C
    dc.l    gilius_reacao_04                            ; [04] $14BF6
    dc.l    gilius_reacao_04                            ; [05] $14BF6
    dc.l    gilius_reacao_06                            ; [06] $14CE0
    dc.l    gilius_reacao_06                            ; [07] $14CE0
    dc.l    gilius_reacao_06                            ; [08] $14CE0
    dc.l    gilius_reacao_09                            ; [09] $14D7E
    dc.l    gilius_reacao_06                            ; [10] $14CE0
    dc.l    gilius_reacao_11                            ; [11] $14C84
tabela_de_alcance_dos_golpes_gilius:            ; 1506C
    dc.l    script_151FC                                ; [00] $151FC
    dc.l    script_15300                                ; [01] $15300
    dc.l    script_1537A                                ; [02] $1537A
    dc.l    script_153DA                                ; [03] $153DA
    dc.l    script_1542E                                ; [04] $1542E
    dc.l    script_154B8                                ; [05] $154B8
    dc.l    script_15524                                ; [06] $15524
tabela_de_golpes_gilius:            ; 15088
    dc.l    gilius_golpe_0                              ; [00] $14A22
    dc.l    gilius_golpe_1                              ; [01] $14A3C
    dc.l    gilius_golpe_2                              ; [02] $14A48
    dc.l    gilius_golpe_3                              ; [03] $14A54
    dc.l    gilius_golpe_4                              ; [04] $14A60
    dc.l    gilius_golpe_5                              ; [05] $14A72
    dc.l    gilius_golpe_6                              ; [06] $14A7E
    dc.w    $0000,$00FF,$0000,$0000                     ; 150A4

script_150AC:                    ; 150AC  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur   1  flags 1  dx   -5  dy    0  quadro  884   caixa [0, 16, -44, 0]
    dc.b    $01,$01,$FF,$FB,$00,$00,$00,$10,$D4,$00,$03,$74
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 150BA

script_150C4:                    ; 150C4  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur 255  flags 1  dx    9  dy    0  quadro 1085   caixa [-14, 2, -44, 0]
    ; dur   6  flags 1  dx    6  dy    0  quadro 1084   caixa [-11, 5, -44, 0]
    ; dur 255  flags 1  dx    9  dy    0  quadro 1085   caixa [-14, 2, -44, 0]
    ; dur 255  flags 1  dx    9  dy    0  quadro 1085   caixa [-14, 2, -44, 0]
    dc.b    $FF,$01,$00,$09,$00,$00,$F2,$02,$D4,$00,$04,$3D
    dc.b    $06,$01,$00,$06,$00,$00,$F5,$05,$D4,$00,$04,$3C
    dc.b    $FF,$01,$00,$09,$00,$00,$F2,$02,$D4,$00,$04,$3D
    dc.b    $FF,$01,$00,$09,$00,$00,$F2,$02,$D4,$00,$04,$3D
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 150F6

script_15100:                    ; 15100  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   6  flags 1  dx   11  dy    1  quadro  872   caixa [-16, 0, -45, -1]
    ; dur   6  flags 1  dx   10  dy    5  quadro  873   caixa [-15, 1, -49, -5]
    ; dur   6  flags 1  dx   11  dy    3  quadro  874   caixa [-16, 0, -47, -3]
    ; dur   6  flags 1  dx   11  dy    9  quadro  875   caixa [-16, 0, -53, -9]
    ; dur   6  flags 1  dx   10  dy    6  quadro  876   caixa [-15, 1, -50, -6]
    ; dur   6  flags 1  dx   11  dy    3  quadro  877   caixa [-16, 0, -47, -3]
    dc.b    $06,$01,$00,$0B,$00,$01,$F0,$00,$D3,$FF,$03,$68
    dc.b    $06,$01,$00,$0A,$00,$05,$F1,$01,$CF,$FB,$03,$69
    dc.b    $06,$01,$00,$0B,$00,$03,$F0,$00,$D1,$FD,$03,$6A
    dc.b    $06,$01,$00,$0B,$00,$09,$F0,$00,$CB,$F7,$03,$6B
    dc.b    $06,$01,$00,$0A,$00,$06,$F1,$01,$CE,$FA,$03,$6C
    dc.b    $06,$01,$00,$0B,$00,$03,$F0,$00,$D1,$FD,$03,$6D
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1514A

script_15154:                    ; 15154  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   6  flags 1  dx   -2  dy    5  quadro  878   caixa [-3, 13, -49, -5]
    ; dur   6  flags 1  dx    0  dy    1  quadro  879   caixa [-5, 11, -45, -1]
    ; dur   6  flags 1  dx    0  dy    4  quadro  880   caixa [-5, 11, -48, -4]
    ; dur   6  flags 1  dx    0  dy    0  quadro  881   caixa [-5, 11, -44, 0]
    ; dur   6  flags 1  dx    0  dy    2  quadro  882   caixa [-5, 11, -46, -2]
    ; dur   6  flags 1  dx   -1  dy    5  quadro  883   caixa [-4, 12, -49, -5]
    dc.b    $06,$01,$FF,$FE,$00,$05,$FD,$0D,$CF,$FB,$03,$6E
    dc.b    $06,$01,$00,$00,$00,$01,$FB,$0B,$D3,$FF,$03,$6F
    dc.b    $06,$01,$00,$00,$00,$04,$FB,$0B,$D0,$FC,$03,$70
    dc.b    $06,$01,$00,$00,$00,$00,$FB,$0B,$D4,$00,$03,$71
    dc.b    $06,$01,$00,$00,$00,$02,$FB,$0B,$D2,$FE,$03,$72
    dc.b    $06,$01,$FF,$FF,$00,$05,$FC,$0C,$CF,$FB,$03,$73
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1519E

script_151A8:                    ; 151A8  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   6  flags 1  dx    0  dy    0  quadro  902   caixa [-5, 11, -44, 0]
    ; dur   6  flags 1  dx   -3  dy    0  quadro  903   caixa [-2, 14, -44, 0]
    ; dur   6  flags 1  dx   -2  dy    2  quadro  904   caixa [-3, 13, -46, -2]
    ; dur   6  flags 1  dx    0  dy    0  quadro  905   caixa [-5, 11, -44, 0]
    ; dur   6  flags 1  dx   -3  dy    0  quadro  906   caixa [-2, 14, -44, 0]
    ; dur   6  flags 1  dx   -2  dy    2  quadro  907   caixa [-3, 13, -46, -2]
    dc.b    $06,$01,$00,$00,$00,$00,$FB,$0B,$D4,$00,$03,$86
    dc.b    $06,$01,$FF,$FD,$00,$00,$FE,$0E,$D4,$00,$03,$87
    dc.b    $06,$01,$FF,$FE,$00,$02,$FD,$0D,$D2,$FE,$03,$88
    dc.b    $06,$01,$00,$00,$00,$00,$FB,$0B,$D4,$00,$03,$89
    dc.b    $06,$01,$FF,$FD,$00,$00,$FE,$0E,$D4,$00,$03,$8A
    dc.b    $06,$01,$FF,$FE,$00,$02,$FD,$0D,$D2,$FE,$03,$8B
    dc.w    $FFFF,$0102,$0003,$FE20,$D8F8               ; 151F2

script_151FC:                    ; 151FC  script de 12 bytes por passo, 8 passos
    dc.w    8
    ; dur  60  flags 1  dx   -7  dy    0  quadro  885   caixa [2, 18, -44, 0]
    ; dur   6  flags 1  dx   -7  dy    0  quadro  885   caixa [2, 18, -44, 0]
    ; dur   4  flags 1  dx    3  dy    0  quadro  886   caixa [-8, 8, -44, 0]
    ; dur   1  flags 1  dx   18  dy    0  quadro  887   caixa [-23, -7, -44, 0]
    ; dur   3  flags 1  dx   18  dy    0  quadro  887   caixa [-23, -7, -44, 0]
    ; dur   3  flags 1  dx   18  dy    0  quadro  887   caixa [-23, -7, -44, 0]
    ; dur   3  flags 1  dx    3  dy    0  quadro  886   caixa [-8, 8, -44, 0]
    ; dur   3  flags 1  dx   -7  dy    0  quadro  885   caixa [2, 18, -44, 0]
    dc.b    $3C,$01,$FF,$F9,$00,$00,$02,$12,$D4,$00,$03,$75
    dc.b    $06,$01,$FF,$F9,$00,$00,$02,$12,$D4,$00,$03,$75
    dc.b    $04,$01,$00,$03,$00,$00,$F8,$08,$D4,$00,$03,$76
    dc.b    $01,$01,$00,$12,$00,$00,$E9,$F9,$D4,$00,$03,$77
    dc.b    $03,$01,$00,$12,$00,$00,$E9,$F9,$D4,$00,$03,$77
    dc.b    $03,$01,$00,$12,$00,$00,$E9,$F9,$D4,$00,$03,$77
    dc.b    $03,$01,$00,$03,$00,$00,$F8,$08,$D4,$00,$03,$76
    dc.b    $03,$01,$FF,$F9,$00,$00,$02,$12,$D4,$00,$03,$75
    dc.w    $8000,$0000,$8000,$0000,$83B6,$F1E4,$83B7,$0CF2; 1525E
    dc.w    $83B7,$0CF2,$8000,$0000,$8000,$0000,$8000,$0000; 1526E
    dc.w    $0102,$0003,$FE20,$D8F8                     ; 1527E

script_15286:                    ; 15286  script de 12 bytes por passo, 7 passos
    dc.w    7
    ; dur  60  flags 1  dx   -7  dy    0  quadro  889   caixa [2, 18, -44, 0]
    ; dur   6  flags 1  dx   -7  dy    0  quadro  885   caixa [2, 18, -44, 0]
    ; dur   4  flags 1  dx    3  dy    0  quadro  886   caixa [-8, 8, -44, 0]
    ; dur   1  flags 1  dx   18  dy    0  quadro  887   caixa [-23, -7, -44, 0]
    ; dur   2  flags 1  dx   18  dy    0  quadro  887   caixa [-23, -7, -44, 0]
    ; dur   4  flags 1  dx  -11  dy    0  quadro  888   caixa [6, 22, -44, 0]
    ; dur   6  flags 1  dx   -7  dy    0  quadro  889   caixa [2, 18, -44, 0]
    dc.b    $3C,$01,$FF,$F9,$00,$00,$02,$12,$D4,$00,$03,$79
    dc.b    $06,$01,$FF,$F9,$00,$00,$02,$12,$D4,$00,$03,$75
    dc.b    $04,$01,$00,$03,$00,$00,$F8,$08,$D4,$00,$03,$76
    dc.b    $01,$01,$00,$12,$00,$00,$E9,$F9,$D4,$00,$03,$77
    dc.b    $02,$01,$00,$12,$00,$00,$E9,$F9,$D4,$00,$03,$77
    dc.b    $04,$01,$FF,$F5,$00,$00,$06,$16,$D4,$00,$03,$78
    dc.b    $06,$01,$FF,$F9,$00,$00,$02,$12,$D4,$00,$03,$79
    dc.w    $8000,$0000,$8000,$0000,$83B6,$F1E4,$83B7,$0CF2; 152DC
    dc.w    $83B7,$0CF2,$83B8,$0F01,$8000,$0000,$0202,$0003; 152EC
    dc.w    $0028,$D8F8                                 ; 152FC

script_15300:                    ; 15300  script de 12 bytes por passo, 7 passos
    dc.w    7
    ; dur  60  flags 1  dx   -5  dy    0  quadro  884   caixa [0, 16, -44, 0]
    ; dur   6  flags 1  dx    2  dy    0  quadro  890   caixa [-7, 9, -44, 0]
    ; dur   4  flags 1  dx   20  dy    0  quadro  891   caixa [-25, -9, -44, 0]
    ; dur   1  flags 1  dx   10  dy    0  quadro  892   caixa [-15, 1, -44, 0]
    ; dur   2  flags 1  dx   10  dy    0  quadro  892   caixa [-15, 1, -44, 0]
    ; dur   4  flags 1  dx   -3  dy    0  quadro  893   caixa [-2, 14, -44, 0]
    ; dur   6  flags 1  dx   -5  dy    0  quadro  884   caixa [0, 16, -44, 0]
    dc.b    $3C,$01,$FF,$FB,$00,$00,$00,$10,$D4,$00,$03,$74
    dc.b    $06,$01,$00,$02,$00,$00,$F9,$09,$D4,$00,$03,$7A
    dc.b    $04,$01,$00,$14,$00,$00,$E7,$F7,$D4,$00,$03,$7B
    dc.b    $01,$01,$00,$0A,$00,$00,$F1,$01,$D4,$00,$03,$7C
    dc.b    $02,$01,$00,$0A,$00,$00,$F1,$01,$D4,$00,$03,$7C
    dc.b    $04,$01,$FF,$FD,$00,$00,$FE,$0E,$D4,$00,$03,$7D
    dc.b    $06,$01,$FF,$FB,$00,$00,$00,$10,$D4,$00,$03,$74
    dc.w    $8000,$0000,$83B9,$E9F5,$83BA,$02F6,$83BB,$1FEC; 15356
    dc.w    $83BB,$1FEC,$83BC,$0ADC,$8000,$0000,$0302,$0003; 15366
    dc.w    $FE1C,$D4E8                                 ; 15376

script_1537A:                    ; 1537A  script de 12 bytes por passo, 7 passos
    dc.w    7
    ; dur  60  flags 1  dx  -13  dy    0  quadro  937   caixa [8, 24, -44, 0]
    ; dur   6  flags 1  dx  -13  dy    0  quadro  937   caixa [0, 0, 0, 0]
    ; dur   4  flags 1  dx   -5  dy    0  quadro  938   caixa [0, 0, 0, 0]
    ; dur   1  flags 1  dx    8  dy    0  quadro  939   caixa [0, 0, 0, 0]
    ; dur   7  flags 1  dx    8  dy    0  quadro  939   caixa [0, 0, 0, 0]
    ; dur   6  flags 1  dx   -5  dy    0  quadro  938   caixa [0, 0, 0, 0]
    ; dur   4  flags 1  dx  -13  dy    0  quadro  937   caixa [0, 0, 0, 0]
    dc.b    $3C,$01,$FF,$F3,$00,$00,$08,$18,$D4,$00,$03,$A9
    dc.b    $06,$01,$FF,$F3,$00,$00,$00,$00,$00,$00,$03,$A9
    dc.b    $04,$01,$FF,$FB,$00,$00,$00,$00,$00,$00,$03,$AA
    dc.b    $01,$01,$00,$08,$00,$00,$00,$00,$00,$00,$03,$AB
    dc.b    $07,$01,$00,$08,$00,$00,$00,$00,$00,$00,$03,$AB
    dc.b    $06,$01,$FF,$FB,$00,$00,$00,$00,$00,$00,$03,$AA
    dc.b    $04,$01,$FF,$F3,$00,$00,$00,$00,$00,$00,$03,$A9
    dc.w    $FFFF,$0402,$0002,$FE1C,$D4E8               ; 153D0

script_153DA:                    ; 153DA  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur  60  flags 1  dx  -13  dy    0  quadro  937   caixa [0, 0, 0, 0]
    ; dur   4  flags 1  dx   -5  dy    0  quadro  938   caixa [0, 0, 0, 0]
    ; dur   1  flags 1  dx    8  dy    0  quadro  939   caixa [0, 0, 0, 0]
    ; dur   7  flags 1  dx    8  dy    0  quadro  939   caixa [0, 0, 0, 0]
    ; dur   6  flags 1  dx   -5  dy    0  quadro  938   caixa [0, 0, 0, 0]
    ; dur   4  flags 1  dx  -13  dy    0  quadro  937   caixa [0, 0, 0, 0]
    dc.b    $3C,$01,$FF,$F3,$00,$00,$00,$00,$00,$00,$03,$A9
    dc.b    $04,$01,$FF,$FB,$00,$00,$00,$00,$00,$00,$03,$AA
    dc.b    $01,$01,$00,$08,$00,$00,$00,$00,$00,$00,$03,$AB
    dc.b    $07,$01,$00,$08,$00,$00,$00,$00,$00,$00,$03,$AB
    dc.b    $06,$01,$FF,$FB,$00,$00,$00,$00,$00,$00,$03,$AA
    dc.b    $04,$01,$FF,$F3,$00,$00,$00,$00,$00,$00,$03,$A9
    dc.w    $FFFF,$0504,$0004,$0022,$C4E2               ; 15424

script_1542E:                    ; 1542E  script de 12 bytes por passo, 8 passos
    dc.w    8
    ; dur   4  flags 1  dx   -5  dy    0  quadro  884   caixa [0, 16, -44, 0]
    ; dur   6  flags 1  dx    3  dy    0  quadro  894   caixa [-8, 8, -44, 0]
    ; dur   4  flags 1  dx   -3  dy    0  quadro  895   caixa [-2, 14, -44, 0]
    ; dur   3  flags 1  dx    5  dy    0  quadro  896   caixa [-10, 6, -44, 0]
    ; dur   1  flags 1  dx   18  dy    0  quadro  897   caixa [-23, -7, -44, 0]
    ; dur   6  flags 1  dx   18  dy    0  quadro  897   caixa [-23, -7, -44, 0]
    ; dur  11  flags 1  dx   18  dy    0  quadro  897   caixa [-8, 8, -44, 0]
    ; dur   1  flags 1  dx   -5  dy    0  quadro  884   caixa [0, 16, -44, 0]
    dc.b    $04,$01,$FF,$FB,$00,$00,$00,$10,$D4,$00,$03,$74
    dc.b    $06,$01,$00,$03,$00,$00,$F8,$08,$D4,$00,$03,$7E
    dc.b    $04,$01,$FF,$FD,$00,$00,$FE,$0E,$D4,$00,$03,$7F
    dc.b    $03,$01,$00,$05,$00,$00,$F6,$06,$D4,$00,$03,$80
    dc.b    $01,$01,$00,$12,$00,$00,$E9,$F9,$D4,$00,$03,$81
    dc.b    $06,$01,$00,$12,$00,$00,$E9,$F9,$D4,$00,$03,$81
    dc.b    $0B,$01,$00,$12,$00,$00,$F8,$08,$D4,$00,$03,$81
    dc.b    $01,$01,$FF,$FB,$00,$00,$00,$10,$D4,$00,$03,$74
    dc.w    $8000,$0000,$8000,$0000,$8000,$0000,$83B4,$FBCE; 15490
    dc.w    $83B5,$0DD4,$83B5,$0DD4,$8000,$0000,$8000,$0000; 154A0
    dc.w    $0604,$0004,$FE18,$E2F8                     ; 154B0

script_154B8:                    ; 154B8  script de 12 bytes por passo, 8 passos
    dc.w    8
    ; dur   4  flags 1  dx   -5  dy    0  quadro  884   caixa [0, 16, -44, 0]
    ; dur   4  flags 1  dx    8  dy    0  quadro  898   caixa [-13, 3, -44, 0]
    ; dur   4  flags 1  dx   22  dy    0  quadro  899   caixa [-27, -11, -44, 0]
    ; dur   4  flags 1  dx   16  dy    0  quadro  900   caixa [-21, -5, -44, 0]
    ; dur   1  flags 1  dx   18  dy    0  quadro  901   caixa [-23, -7, -44, 0]
    ; dur  15  flags 1  dx   18  dy    0  quadro  901   caixa [-23, -7, -44, 0]
    ; dur   8  flags 1  dx   16  dy    0  quadro  900   caixa [-21, -5, -44, 0]
    ; dur   8  flags 1  dx   22  dy    0  quadro  899   caixa [-27, -11, -44, 0]
    dc.b    $04,$01,$FF,$FB,$00,$00,$00,$10,$D4,$00,$03,$74
    dc.b    $04,$01,$00,$08,$00,$00,$F3,$03,$D4,$00,$03,$82
    dc.b    $04,$01,$00,$16,$00,$00,$E5,$F5,$D4,$00,$03,$83
    dc.b    $04,$01,$00,$10,$00,$00,$EB,$FB,$D4,$00,$03,$84
    dc.b    $01,$01,$00,$12,$00,$00,$E9,$F9,$D4,$00,$03,$85
    dc.b    $0F,$01,$00,$12,$00,$00,$E9,$F9,$D4,$00,$03,$85
    dc.b    $08,$01,$00,$10,$00,$00,$EB,$FB,$D4,$00,$03,$84
    dc.b    $08,$01,$00,$16,$00,$00,$E5,$F5,$D4,$00,$03,$83
    dc.w    $FFFF,$0104,$0001,$001A,$DA00               ; 1551A

script_15524:                    ; 15524  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur  30  flags 1  dx   22  dy    0  quadro  912   caixa [0, 0, 0, 0]
    ; dur  12  flags 1  dx   11  dy    0  quadro  908   caixa [0, 0, 0, 0]
    ; dur  12  flags 1  dx    1  dy    0  quadro  909   caixa [0, 0, 0, 0]
    ; dur  24  flags 1  dx   -3  dy    0  quadro  910   caixa [0, 0, 0, 0]
    ; dur   8  flags 1  dx    4  dy    0  quadro  911   caixa [0, 0, 0, 0]
    ; dur   8  flags 1  dx   22  dy    0  quadro  912   caixa [0, 0, 0, 0]
    dc.b    $1E,$01,$00,$16,$00,$00,$00,$00,$00,$00,$03,$90
    dc.b    $0C,$01,$00,$0B,$00,$00,$00,$00,$00,$00,$03,$8C
    dc.b    $0C,$01,$00,$01,$00,$00,$00,$00,$00,$00,$03,$8D
    dc.b    $18,$01,$FF,$FD,$00,$00,$00,$00,$00,$00,$03,$8E
    dc.b    $08,$01,$00,$04,$00,$00,$00,$00,$00,$00,$03,$8F
    dc.b    $08,$01,$00,$16,$00,$00,$00,$00,$00,$00,$03,$90
    dc.w    $FFFF,$0508,$0006,$F020,$D6F0               ; 1556E

script_15578:                    ; 15578  script de 12 bytes por passo, 14 passos
    dc.w    14
    ; dur   4  flags 1  dx   -5  dy    0  quadro  884   caixa [-5, 11, -44, 0]
    ; dur   6  flags 0  dx    5  dy    0  quadro  924   caixa [-5, 11, -44, 0]
    ; dur   6  flags 0  dx    2  dy    0  quadro  925   caixa [-5, 11, -44, 0]
    ; dur   6  flags 0  dx   10  dy    0  quadro  926   caixa [-5, 11, -44, 0]
    ; dur   6  flags 0  dx   52  dy    0  quadro  927   caixa [-5, 11, -44, 0]
    ; dur   6  flags 0  dx   59  dy    0  quadro  928   caixa [-5, 11, -44, 0]
    ; dur   1  flags 0  dx   76  dy    0  quadro  929   caixa [-5, 11, -44, 0]
    ; dur   5  flags 0  dx   76  dy    0  quadro  929   caixa [-5, 11, -44, 0]
    ; dur  10  flags 0  dx   76  dy    0  quadro  929   caixa [-5, 11, -44, 0]
    ; dur   4  flags 0  dx   59  dy    0  quadro  928   caixa [-5, 11, -44, 0]
    ; dur   4  flags 0  dx   52  dy    0  quadro  927   caixa [-5, 11, -44, 0]
    ; dur   4  flags 0  dx   35  dy    0  quadro  926   caixa [-5, 11, -44, 0]
    ; dur   4  flags 0  dx   12  dy    0  quadro  925   caixa [-5, 11, -44, 0]
    ; dur   4  flags 0  dx   16  dy    0  quadro  924   caixa [-5, 11, -44, 0]
    dc.b    $04,$01,$FF,$FB,$00,$00,$FB,$0B,$D4,$00,$03,$74
    dc.b    $06,$00,$00,$05,$00,$00,$FB,$0B,$D4,$00,$03,$9C
    dc.b    $06,$00,$00,$02,$00,$00,$FB,$0B,$D4,$00,$03,$9D
    dc.b    $06,$00,$00,$0A,$00,$00,$FB,$0B,$D4,$00,$03,$9E
    dc.b    $06,$00,$00,$34,$00,$00,$FB,$0B,$D4,$00,$03,$9F
    dc.b    $06,$00,$00,$3B,$00,$00,$FB,$0B,$D4,$00,$03,$A0
    dc.b    $01,$00,$00,$4C,$00,$00,$FB,$0B,$D4,$00,$03,$A1
    dc.b    $05,$00,$00,$4C,$00,$00,$FB,$0B,$D4,$00,$03,$A1
    dc.b    $0A,$00,$00,$4C,$00,$00,$FB,$0B,$D4,$00,$03,$A1
    dc.b    $04,$00,$00,$3B,$00,$00,$FB,$0B,$D4,$00,$03,$A0
    dc.b    $04,$00,$00,$34,$00,$00,$FB,$0B,$D4,$00,$03,$9F
    dc.b    $04,$00,$00,$23,$00,$00,$FB,$0B,$D4,$00,$03,$9E
    dc.b    $04,$00,$00,$0C,$00,$00,$FB,$0B,$D4,$00,$03,$9D
    dc.b    $04,$00,$00,$10,$00,$00,$FB,$0B,$D4,$00,$03,$9C
    dc.w    $FFFF,$0504,$0000,$0010,$E0F4               ; 15622

script_1562C:                    ; 1562C  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur   8  flags 1  dx    0  dy    0  quadro  919   caixa [-5, 11, -44, 0]
    dc.b    $08,$01,$00,$00,$00,$00,$FB,$0B,$D4,$00,$03,$97
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1563A

script_15644:                    ; 15644  script de 12 bytes por passo, 5 passos
    dc.w    5
    ; dur   8  flags 1  dx    3  dy    0  quadro  913   caixa [-5, 11, -44, 0]
    ; dur   4  flags 1  dx    2  dy    0  quadro  914   caixa [-5, 11, -44, 0]
    ; dur  60  flags 1  dx   -7  dy    6  quadro  915   caixa [-5, 11, -44, 0]
    ; dur  60  flags 1  dx   12  dy   -1  quadro  916   caixa [-5, 11, -44, 0]
    ; dur   8  flags 1  dx    3  dy    0  quadro  913   caixa [-5, 11, -44, 0]
    dc.b    $08,$01,$00,$03,$00,$00,$FB,$0B,$D4,$00,$03,$91
    dc.b    $04,$01,$00,$02,$00,$00,$FB,$0B,$D4,$00,$03,$92
    dc.b    $3C,$01,$FF,$F9,$00,$06,$FB,$0B,$D4,$00,$03,$93
    dc.b    $3C,$01,$00,$0C,$FF,$FF,$FB,$0B,$D4,$00,$03,$94
    dc.b    $08,$01,$00,$03,$00,$00,$FB,$0B,$D4,$00,$03,$91
    dc.w    $FFFF,$0506,$0003,$001E,$C000               ; 15682

script_1568C:                    ; 1568C  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   4  flags 1  dx   13  dy   12  quadro  917   caixa [-5, 11, -44, 0]
    ; dur   2  flags 1  dx   -7  dy    6  quadro  915   caixa [-5, 11, -44, 0]
    ; dur   4  flags 1  dx   12  dy   -1  quadro  916   caixa [-5, 11, -44, 0]
    ; dur   4  flags 1  dx   13  dy   12  quadro  917   caixa [-5, 11, -44, 0]
    dc.b    $04,$01,$00,$0D,$00,$0C,$FB,$0B,$D4,$00,$03,$95
    dc.b    $02,$01,$FF,$F9,$00,$06,$FB,$0B,$D4,$00,$03,$93
    dc.b    $04,$01,$00,$0C,$FF,$FF,$FB,$0B,$D4,$00,$03,$94
    dc.b    $04,$01,$00,$0D,$00,$0C,$FB,$0B,$D4,$00,$03,$95
    dc.w    $83BE,$18FC,$8000,$0000,$83BD,$EEDF,$83BE,$18FC; 156BE
    dc.w    $0510,$0000,$0008,$E600                     ; 156CE

script_156D6:                    ; 156D6  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur 255  flags 1  dx    3  dy    0  quadro  918   caixa [-5, 11, -44, 0]
    dc.b    $FF,$01,$00,$03,$00,$00,$FB,$0B,$D4,$00,$03,$96
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 156E4

script_156EE:                    ; 156EE  script de 12 bytes por passo, 3 passos
    dc.w    3
    ; dur  60  flags 1  dx    3  dy    0  quadro  921   caixa [-8, 8, -44, 0]
    ; dur   4  flags 1  dx    1  dy    0  quadro  920   caixa [-6, 10, -44, 0]
    ; dur   8  flags 1  dx    1  dy    0  quadro  920   caixa [-6, 10, -44, 0]
    dc.b    $3C,$01,$00,$03,$00,$00,$F8,$08,$D4,$00,$03,$99
    dc.b    $04,$01,$00,$01,$00,$00,$FA,$0A,$D4,$00,$03,$98
    dc.b    $08,$01,$00,$01,$00,$00,$FA,$0A,$D4,$00,$03,$98
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 15714

script_1571E:                    ; 1571E  script de 12 bytes por passo, 3 passos
    dc.w    3
    ; dur  60  flags 1  dx    7  dy    0  quadro  922   caixa [-12, 4, -44, 0]
    ; dur   8  flags 1  dx    1  dy    0  quadro  920   caixa [-6, 10, -44, 0]
    ; dur   4  flags 1  dx    3  dy    0  quadro  921   caixa [-8, 8, -44, 0]
    dc.b    $3C,$01,$00,$07,$00,$00,$F4,$04,$D4,$00,$03,$9A
    dc.b    $08,$01,$00,$01,$00,$00,$FA,$0A,$D4,$00,$03,$98
    dc.b    $04,$01,$00,$03,$00,$00,$F8,$08,$D4,$00,$03,$99
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 15744

script_1574E:                    ; 1574E  script de 12 bytes por passo, 2 passos
    dc.w    2
    ; dur  60  flags 1  dx    7  dy    0  quadro  922   caixa [-12, 4, -44, 0]
    ; dur   8  flags 1  dx    7  dy    0  quadro  923   caixa [-12, 4, -44, 0]
    dc.b    $3C,$01,$00,$07,$00,$00,$F4,$04,$D4,$00,$03,$9A
    dc.b    $08,$01,$00,$07,$00,$00,$F4,$04,$D4,$00,$03,$9B
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 15768

script_15772:                    ; 15772  script de 12 bytes por passo, 5 passos
    dc.w    5
    ; dur  12  flags 1  dx  -15  dy    9  quadro  934   caixa [0, 0, 0, 0]
    ; dur   8  flags 1  dx    1  dy    0  quadro  920   caixa [0, 0, 0, 0]
    ; dur   8  flags 1  dx  -18  dy    0  quadro  940   caixa [0, 0, 0, 0]
    ; dur 255  flags 1  dx  -20  dy    0  quadro  941   caixa [0, 0, 0, 0]
    ; dur 255  flags 1  dx  -20  dy    0  quadro  941   caixa [0, 0, 0, 0]
    dc.b    $0C,$01,$FF,$F1,$00,$09,$00,$00,$00,$00,$03,$A6
    dc.b    $08,$01,$00,$01,$00,$00,$00,$00,$00,$00,$03,$98
    dc.b    $08,$01,$FF,$EE,$00,$00,$00,$00,$00,$00,$03,$AC
    dc.b    $FF,$01,$FF,$EC,$00,$00,$00,$00,$00,$00,$03,$AD
    dc.b    $FF,$01,$FF,$EC,$00,$00,$00,$00,$00,$00,$03,$AD
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 157B0

script_157BA:                    ; 157BA  script de 12 bytes por passo, 7 passos
    dc.w    7
    ; dur  12  flags 1  dx  -29  dy    0  quadro  923   caixa [0, 0, 0, 0]
    ; dur  12  flags 0  dx    9  dy  -21  quadro  930   caixa [0, 0, 0, 0]
    ; dur  24  flags 0  dx    9  dy  -22  quadro  931   caixa [0, 0, 0, 0]
    ; dur   8  flags 0  dx   -4  dy  -14  quadro  932   caixa [0, 0, 0, 0]
    ; dur   1  flags 0  dx  -36  dy  -58  quadro  933   caixa [0, 0, 0, 0]
    ; dur 255  flags 0  dx    0  dy    0  quadro  933   caixa [0, 0, 0, 0]
    ; dur 255  flags 0  dx    0  dy    0  quadro  933   caixa [0, 0, 0, 0]
    dc.b    $0C,$01,$FF,$E3,$00,$00,$00,$00,$00,$00,$03,$9B
    dc.b    $0C,$00,$00,$09,$FF,$EB,$00,$00,$00,$00,$03,$A2
    dc.b    $18,$00,$00,$09,$FF,$EA,$00,$00,$00,$00,$03,$A3
    dc.b    $08,$00,$FF,$FC,$FF,$F2,$00,$00,$00,$00,$03,$A4
    dc.b    $01,$00,$FF,$DC,$FF,$C6,$00,$00,$00,$00,$03,$A5
    dc.b    $FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$03,$A5
    dc.b    $FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$03,$A5
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 15810

script_1581A:                    ; 1581A  script de 12 bytes por passo, 7 passos
    dc.w    7
    ; dur   6  flags 1  dx  -18  dy    0  quadro  920   caixa [0, 0, 0, 0]
    ; dur   6  flags 1  dx  -18  dy    0  quadro  920   caixa [0, 0, 0, 0]
    ; dur   6  flags 1  dx  -19  dy  -52  quadro  921   caixa [0, 0, 0, 0]
    ; dur   1  flags 1  dx  -24  dy  -64  quadro  931   caixa [0, 0, 0, 0]
    ; dur  10  flags 1  dx   -5  dy   31  quadro  931   caixa [0, 0, 0, 0]
    ; dur  10  flags 1  dx  -14  dy   34  quadro  932   caixa [0, 0, 0, 0]
    ; dur 255  flags 1  dx  -23  dy    0  quadro  933   caixa [0, 0, 0, 0]
    dc.b    $06,$01,$FF,$EE,$00,$00,$00,$00,$00,$00,$03,$98
    dc.b    $06,$01,$FF,$EE,$00,$00,$00,$00,$00,$00,$03,$98
    dc.b    $06,$01,$FF,$ED,$FF,$CC,$00,$00,$00,$00,$03,$99
    dc.b    $01,$01,$FF,$E8,$FF,$C0,$00,$00,$00,$00,$03,$A3
    dc.b    $0A,$01,$FF,$FB,$00,$1F,$00,$00,$00,$00,$03,$A3
    dc.b    $0A,$01,$FF,$F2,$00,$22,$00,$00,$00,$00,$03,$A4
    dc.b    $FF,$01,$FF,$E9,$00,$00,$00,$00,$00,$00,$03,$A5
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 15870

script_1587A:                    ; 1587A  script de 12 bytes por passo, 2 passos
    dc.w    2
    ; dur   7  flags 1  dx    7  dy    0  quadro  923   caixa [0, 0, 0, 0]
    ; dur   1  flags 1  dx    7  dy    0  quadro  923   caixa [0, 0, 0, 0]
    dc.b    $07,$01,$00,$07,$00,$00,$00,$00,$00,$00,$03,$9B
    dc.b    $01,$01,$00,$07,$00,$00,$00,$00,$00,$00,$03,$9B
    dc.w    $FFFF                                       ; 15894

script_15896:                    ; 15896  script de 12 bytes por passo, 3 passos
    dc.w    3
    ; dur  12  flags 1  dx  -15  dy    9  quadro  934   caixa [0, 0, 0, 0]
    ; dur 255  flags 1  dx  -18  dy    0  quadro  940   caixa [0, 0, 0, 0]
    ; dur 255  flags 1  dx  -18  dy    0  quadro  940   caixa [0, 0, 0, 0]
    dc.b    $0C,$01,$FF,$F1,$00,$09,$00,$00,$00,$00,$03,$A6
    dc.b    $FF,$01,$FF,$EE,$00,$00,$00,$00,$00,$00,$03,$AC
    dc.b    $FF,$01,$FF,$EE,$00,$00,$00,$00,$00,$00,$03,$AC
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 158BC

script_158C6:                    ; 158C6  script de 12 bytes por passo, 3 passos
    dc.w    3
    ; dur   8  flags 1  dx   -1  dy    1  quadro  936   caixa [0, 0, 0, 0]
    ; dur  60  flags 1  dx  -15  dy    9  quadro  934   caixa [0, 0, 0, 0]
    ; dur   8  flags 1  dx  -15  dy    0  quadro  935   caixa [0, 0, 0, 0]
    dc.b    $08,$01,$FF,$FF,$00,$01,$00,$00,$00,$00,$03,$A8
    dc.b    $3C,$01,$FF,$F1,$00,$09,$00,$00,$00,$00,$03,$A6
    dc.b    $08,$01,$FF,$F1,$00,$00,$00,$00,$00,$00,$03,$A7
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 158EC

script_158F6:                    ; 158F6  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur  60  flags 1  dx  -15  dy    9  quadro  934   caixa [0, 0, 0, 0]
    dc.b    $3C,$01,$FF,$F1,$00,$09,$00,$00,$00,$00,$03,$A6
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 15904

script_1590E:                    ; 1590E  script de 12 bytes por passo, 3 passos
    dc.w    3
    ; dur   8  flags 1  dx   -1  dy    1  quadro  936   caixa [0, 0, 0, 0]
    ; dur   8  flags 1  dx    0  dy    8  quadro  832   caixa [0, 0, 0, 0]
    ; dur   8  flags 1  dx  -15  dy    0  quadro  935   caixa [0, 0, 0, 0]
    dc.b    $08,$01,$FF,$FF,$00,$01,$00,$00,$00,$00,$03,$A8
    dc.b    $08,$01,$00,$00,$00,$08,$00,$00,$00,$00,$03,$40
    dc.b    $08,$01,$FF,$F1,$00,$00,$00,$00,$00,$00,$03,$A7
