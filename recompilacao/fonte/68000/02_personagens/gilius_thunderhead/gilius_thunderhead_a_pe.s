* Golden Axe (Sega System 16B): Gilius Thunderhead a pe: estados, golpes e scripts
* $1445A a $1592F

cria_gilius_thunderhead:
    move.b  #$15,$b(a6)                                 ; 1445A paleta
    lea.l   gilius_thunderhead(pc),a0                   ; 14460 gilius_thunderhead
    move.l  a0,$2(a6)                                   ; 14464 manipulador
    lea.l   script_150AC(pc),a0                         ; 14468 script_150AC
    tst.b   $ecc0.w                                     ; 1446C bonus_dos_gnomos
    beq.b   loc_14488                                   ; 14470
    lea.l   script_1590E(pc),a0                         ; 14472 script_1590E
    move.b  #$20,$22(a6)                                ; 14476 estado
    tst.b   $8(a6)                                      ; 1447C numero_do_slot
    beq.b   loc_14488                                   ; 14480
    move.b  #$80,$c(a6)                                 ; 14482 direcao(b7)/costas(b4)
loc_14488:
    move.l  a0,$28(a6)                                  ; 14488 script
    move.b  #$1,$71(a6)                                 ; 1448C
    move.b  #$78,$26(a6)                                ; 14492 temporizador
    move.b  #$7f,$73(a6)                                ; 14498 golpes_que_da
    move.b  #$7f,$72(a6)                                ; 1449E golpes_que_recebe
    move.b  #$4,$31(a5)                                 ; 144A4
    jsr     aloca_paleta.l                              ; 144AA Procura ou carrega a paleta +$0B numa das linhas do hardware.
    bsr.b   gilius_thunderhead                          ; 144B0
    moveq   #$17,d0                                     ; 144B2
    jsr     cria_arma.l                                 ; 144B4 Cria o objeto da arma no slot seguinte.
    jmp     sub_0C660.l                                 ; 144BA

gilius_thunderhead:
    tst.b   $ec9f.w                                     ; 144C0 magia_em_curso
    beq.b   loc_144D4                                   ; 144C4
    cmpi.b  #$3,$ec9f.w                                 ; 144C6 magia_em_curso
    beq.b   loc_144D4                                   ; 144CC
    jmp     desenha_base_centro.l                       ; 144CE
loc_144D4:
    jsr     restaura_posicao.l                          ; 144D4 Volta a posicao base antes do deslocamento do script.
    bclr.b  #$7,$d(a6)                                  ; 144DA
    bclr.b  #$2,$0.w(a6)                                ; 144E0 flags
    beq.b   loc_14512                                   ; 144E6
    lea.l   sub_1593A.l,a0                              ; 144E8
    cmpi.b  #$1,$1(a6)                                  ; 144EE
    beq.b   loc_1450A                                   ; 144F4
    lea.l   sub_16526.l,a0                              ; 144F6
    cmpi.b  #$2,$1(a6)                                  ; 144FC
    beq.b   loc_1450A                                   ; 14502
    lea.l   sub_17052.l,a0                              ; 14504
loc_1450A:
    jsr     (a0)                                        ; 1450A
    movea.l $2(a6),a0                                   ; 1450C manipulador
    jmp     (a0)                                        ; 14510
loc_14512:
    movea.w $38(a6),a5                                  ; 14512 registro_de_ia
    tst.b   $79(a6)                                     ; 14516 golpe_recebido
    beq.b   loc_14532                                   ; 1451A
    lea.l   tabela_de_reacoes_gilius(pc),a0             ; 1451C tabela_de_reacoes_gilius
    moveq   #$0,d0                                      ; 14520
    move.b  $79(a6),d0                                  ; 14522 golpe_recebido
    subq.w  #$1,d0                                      ; 14526
    add.w   d0,d0                                       ; 14528
    add.w   d0,d0                                       ; 1452A
    movea.l (a0,d0.w),a0                                ; 1452C
    jsr     (a0)                                        ; 14530
loc_14532:
    btst.b  #$3,$0.w(a6)                                ; 14532 flags
    bne.b   loc_14556                                   ; 14538
    cmpi.b  #$13,$22(a6)                                ; 1453A estado
    beq.b   loc_14556                                   ; 14540
    cmpi.w  #$1500,$54(a6)                              ; 14542 altura_do_chao
    bcs.b   loc_14556                                   ; 14548
    cmpi.w  #$1400,$18(a6)                              ; 1454A y
    bcs.b   loc_14556                                   ; 14550
    bsr.w   sub_14E98                                   ; 14552
loc_14556:
    move.b  $1e(a5),d6                                  ; 14556
    move.b  $20(a5),d7                                  ; 1455A
    not.b   d7                                          ; 1455E
    and.b   d6,d7                                       ; 14560
    lea.l   tabela_de_estados_gilius(pc),a0             ; 14562 tabela_de_estados_gilius
    moveq   #$0,d0                                      ; 14566
    move.b  $22(a6),d0                                  ; 14568 estado
    add.w   d0,d0                                       ; 1456C
    add.w   d0,d0                                       ; 1456E
    movea.l (a0,d0.w),a0                                ; 14570
    jmp     (a0)                                        ; 14574
loc_14576:
    move.b  #$0,$22(a6)                                 ; 14576 estado
    lea.l   script_150AC(pc),a0                         ; 1457C script_150AC
    move.l  a0,$28(a6)                                  ; 14580 script
    clr.b   $23(a6)                                     ; 14584 passo_do_script
    move.b  #$1,$24(a6)                                 ; 14588 duracao_do_passo
    moveq   #$0,d0                                      ; 1458E
    move.w  d0,$40(a6)                                  ; 14590 vel_x
    move.w  d0,$44(a6)                                  ; 14594 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 14598 vel_z
    move.w  d0,$4a(a6)                                  ; 1459C alvo_vel_z
    moveq   #$0,d6                                      ; 145A0
    moveq   #$0,d7                                      ; 145A2

gilius_estado_00_parado:
    bsr.w   sub_149D8                                   ; 145A4
    bcc.w   loc_14B18                                   ; 145A8
    btst.b  #$1,d7                                      ; 145AC
    bne.w   loc_149FE                                   ; 145B0
    btst.b  #$2,d7                                      ; 145B4
    beq.b   loc_145C4                                   ; 145B8
    btst.b  #$4,$58(a6)                                 ; 145BA colisao
    bne.w   loc_1480E                                   ; 145C0
loc_145C4:
    andi.w  #$f0,d6                                     ; 145C4
    bne.w   loc_145D0                                   ; 145C8
    bra.w   loc_14F0E                                   ; 145CC
loc_145D0:
    move.b  #$1,$22(a6)                                 ; 145D0 estado
    clr.b   $23(a6)                                     ; 145D6 passo_do_script
    move.b  #$4,$24(a6)                                 ; 145DA duracao_do_passo

gilius_estado_01_andando:
    bsr.w   sub_149D8                                   ; 145E0
    bcc.w   loc_14B18                                   ; 145E4
    tst.b   $2d(a5)                                     ; 145E8
    bne.w   loc_146F2                                   ; 145EC
    btst.b  #$1,d7                                      ; 145F0
    bne.w   loc_149FE                                   ; 145F4
    btst.b  #$2,d7                                      ; 145F8
    beq.b   loc_14608                                   ; 145FC
    btst.b  #$4,$58(a6)                                 ; 145FE colisao
    bne.w   loc_1480E                                   ; 14604
loc_14608:
    move.w  #$80,d0                                     ; 14608
    move.w  d0,$42(a6)                                  ; 1460C acel_x
    move.w  d0,$48(a6)                                  ; 14610 acel_z
    andi.w  #$f0,d6                                     ; 14614
    bne.b   loc_1464C                                   ; 14618
    btst.b  #$6,$ec26.w                                 ; 1461A
    bne.b   loc_1462A                                   ; 14620
    subq.b  #$1,$25(a6)                                 ; 14622
    beq.w   loc_14576                                   ; 14626
loc_1462A:
    moveq   #$0,d0                                      ; 1462A
    move.w  d0,$44(a6)                                  ; 1462C alvo_vel_x
    move.w  d0,$4a(a6)                                  ; 14630 alvo_vel_z
    tst.w   $40(a6)                                     ; 14634 vel_x
    bne.w   loc_14F0E                                   ; 14638
    tst.w   $46(a6)                                     ; 1463C vel_z
    bne.w   loc_14F0E                                   ; 14640
    addq.b  #$1,$24(a6)                                 ; 14644 duracao_do_passo
    bra.w   loc_14F0E                                   ; 14648
loc_1464C:
    move.b  #$3c,$25(a6)                                ; 1464C
    move.b  d6,d0                                       ; 14652
    andi.b  #$c0,d0                                     ; 14654
    beq.b   loc_14692                                   ; 14658
    move.b  d6,d0                                       ; 1465A
    andi.b  #$30,d0                                     ; 1465C
    beq.b   loc_146B4                                   ; 14660
    move.w  #$5a,d0                                     ; 14662
    move.w  d0,$42(a6)                                  ; 14666 acel_x
    move.w  d0,$48(a6)                                  ; 1466A acel_z
    move.w  #$fef0,$44(a6)                              ; 1466E alvo_vel_x
    move.w  #$110,$4a(a6)                               ; 14674 alvo_vel_z
    bset.b  #$4,$c(a6)                                  ; 1467A direcao(b7)/costas(b4)
    btst.b  #$4,d6                                      ; 14680
    bne.b   loc_146C4                                   ; 14684
    neg.w   $4a(a6)                                     ; 14686 alvo_vel_z
    bclr.b  #$4,$c(a6)                                  ; 1468A direcao(b7)/costas(b4)
    bra.b   loc_146C4                                   ; 14690
loc_14692:
    clr.w   $44(a6)                                     ; 14692 alvo_vel_x
    move.w  #$180,$4a(a6)                               ; 14696 alvo_vel_z
    bset.b  #$4,$c(a6)                                  ; 1469C direcao(b7)/costas(b4)
    btst.b  #$4,d6                                      ; 146A2
    bne.b   loc_146DA                                   ; 146A6
    neg.w   $4a(a6)                                     ; 146A8 alvo_vel_z
    bclr.b  #$4,$c(a6)                                  ; 146AC direcao(b7)/costas(b4)
    bra.b   loc_146DA                                   ; 146B2
loc_146B4:
    bset.b  #$4,$c(a6)                                  ; 146B4 direcao(b7)/costas(b4)
    clr.w   $4a(a6)                                     ; 146BA alvo_vel_z
    move.w  #$fe80,$44(a6)                              ; 146BE alvo_vel_x
loc_146C4:
    bset.b  #$7,$c(a6)                                  ; 146C4 direcao(b7)/costas(b4)
    btst.b  #$7,d6                                      ; 146CA
    bne.b   loc_146DA                                   ; 146CE
    neg.w   $44(a6)                                     ; 146D0 alvo_vel_x
    bclr.b  #$7,$c(a6)                                  ; 146D4 direcao(b7)/costas(b4)
loc_146DA:
    lea.l   script_15100(pc),a0                         ; 146DA script_15100
    btst.b  #$4,$c(a6)                                  ; 146DE direcao(b7)/costas(b4)
    bne.b   loc_146EA                                   ; 146E4
    lea.l   script_15154(pc),a0                         ; 146E6 script_15154
loc_146EA:
    move.l  a0,$28(a6)                                  ; 146EA script
    bra.w   loc_14F0E                                   ; 146EE
loc_146F2:
    move.b  #$2,$22(a6)                                 ; 146F2 estado
    moveq   #$0,d0                                      ; 146F8
    move.w  d0,$46(a6)                                  ; 146FA vel_z
    move.w  d0,$4a(a6)                                  ; 146FE alvo_vel_z
    move.b  d0,$23(a6)                                  ; 14702 passo_do_script
    move.b  #$1,$24(a6)                                 ; 14706 duracao_do_passo
    lea.l   script_151A8(pc),a0                         ; 1470C script_151A8
    move.l  a0,$28(a6)                                  ; 14710 script

gilius_estado_02_correndo:
    bsr.w   sub_149D8                                   ; 14714
    bcc.w   loc_14B18                                   ; 14718
    btst.b  #$1,d7                                      ; 1471C
    bne.w   loc_14794                                   ; 14720
    btst.b  #$2,d7                                      ; 14724
    beq.b   loc_14746                                   ; 14728
    btst.b  #$4,$58(a6)                                 ; 1472A colisao
    beq.b   loc_14746                                   ; 14730
    move.w  #$100,d0                                    ; 14732
    tst.w   $40(a6)                                     ; 14736 vel_x
    bpl.b   loc_1473E                                   ; 1473A
    neg.w   d0                                          ; 1473C
loc_1473E:
    move.w  d0,$40(a6)                                  ; 1473E vel_x
    bra.w   loc_14806                                   ; 14742
loc_14746:
    move.b  $58(a6),d0                                  ; 14746 colisao
    andi.w  #$c0,d0                                     ; 1474A
    bne.w   loc_14576                                   ; 1474E
    andi.w  #$f0,d6                                     ; 14752
    move.w  #$80,$42(a6)                                ; 14756 acel_x
    cmpi.w  #$80,d6                                     ; 1475C
    beq.b   loc_14784                                   ; 14760
    cmpi.w  #$40,d6                                     ; 14762
    beq.b   loc_14774                                   ; 14766
    lea.l   script_15100(pc),a0                         ; 14768 script_15100
    move.l  a0,$28(a6)                                  ; 1476C script
    bra.w   loc_145D0                                   ; 14770
loc_14774:
    bclr.b  #$7,$c(a6)                                  ; 14774 direcao(b7)/costas(b4)
    move.w  #$400,$44(a6)                               ; 1477A alvo_vel_x
    bra.w   loc_14F0E                                   ; 14780
loc_14784:
    bset.b  #$7,$c(a6)                                  ; 14784 direcao(b7)/costas(b4)
    move.w  #$fc00,$44(a6)                              ; 1478A alvo_vel_x
    bra.w   loc_14F0E                                   ; 14790
loc_14794:
    move.b  #$3,$22(a6)                                 ; 14794 estado
    move.w  #$fd00,$4c(a6)                              ; 1479A vel_y
    clr.b   $23(a6)                                     ; 147A0 passo_do_script
    move.b  #$1,$24(a6)                                 ; 147A4 duracao_do_passo
    lea.l   script_1562C(pc),a0                         ; 147AA script_1562C
    move.l  a0,$28(a6)                                  ; 147AE script
    bclr.b  #$4,$58(a6)                                 ; 147B2 colisao
    clr.b   $25(a6)                                     ; 147B8

gilius_estado_03_ataque_correndo:
    btst.b  #$4,$58(a6)                                 ; 147BC colisao
    bne.b   loc_147EE                                   ; 147C2
    tst.b   $25(a6)                                     ; 147C4
    bne.b   loc_147E2                                   ; 147C8
    move.b  $58(a6),d0                                  ; 147CA colisao
    andi.w  #$c0,d0                                     ; 147CE
    bne.b   loc_147E2                                   ; 147D2
    moveq   #$1,d5                                      ; 147D4
    move.l  a5,-(a7)                                    ; 147D6
    moveq   #$0,d0                                      ; 147D8
    movea.l (a7)+,a5                                    ; 147DA
    tst.b   d0                                          ; 147DC
    beq.w   loc_14F0E                                   ; 147DE
loc_147E2:
    clr.w   $40(a6)                                     ; 147E2 vel_x
    clr.w   $44(a6)                                     ; 147E6 alvo_vel_x
    bra.w   loc_14F0E                                   ; 147EA
loc_147EE:
    move.b  #$80,d6                                     ; 147EE
    moveq   #$0,d7                                      ; 147F2
    btst.b  #$7,$c(a6)                                  ; 147F4 direcao(b7)/costas(b4)
    bne.w   loc_145D0                                   ; 147FA
    move.b  #$40,d6                                     ; 147FE
    bra.w   loc_145D0                                   ; 14802
loc_14806:
    move.b  #$5,$22(a6)                                 ; 14806 estado
    bra.b   loc_14814                                   ; 1480C
loc_1480E:
    move.b  #$4,$22(a6)                                 ; 1480E estado
loc_14814:
    lea.l   script_15644(pc),a0                         ; 14814 script_15644
    move.l  a0,$28(a6)                                  ; 14818 script
    move.b  #$7,$24(a6)                                 ; 1481C duracao_do_passo
    moveq   #$0,d0                                      ; 14822
    move.b  d0,$23(a6)                                  ; 14824 passo_do_script
    move.w  d0,$40(a6)                                  ; 14828 vel_x
    move.w  d0,$42(a6)                                  ; 1482C acel_x
    move.w  d0,$44(a6)                                  ; 14830 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 14834 vel_z
    move.w  d0,$48(a6)                                  ; 14838 acel_z
    move.w  d0,$4a(a6)                                  ; 1483C alvo_vel_z
    bclr.b  #$4,$58(a6)                                 ; 14840 colisao

gilius_estado_04_salto:
    cmpi.b  #$1,$23(a6)                                 ; 14846 passo_do_script
    bcs.w   loc_14F0E                                   ; 1484C
    bne.b   loc_1489C                                   ; 14850
    cmpi.b  #$1,$24(a6)                                 ; 14852 duracao_do_passo
    bne.w   loc_14F0E                                   ; 14858
    move.w  #$fa00,d0                                   ; 1485C
    cmpi.b  #$4,$22(a6)                                 ; 14860 estado
    beq.b   loc_1486C                                   ; 14866
    move.w  #$f800,d0                                   ; 14868
loc_1486C:
    move.w  d0,$4c(a6)                                  ; 1486C vel_y
    andi.w  #$c0,d6                                     ; 14870
    beq.w   loc_14F0E                                   ; 14874
    move.w  #$ff00,d1                                   ; 14878
    bset.b  #$7,$c(a6)                                  ; 1487C direcao(b7)/costas(b4)
    btst.b  #$7,d6                                      ; 14882
    bne.b   loc_14890                                   ; 14886
    bclr.b  #$7,$c(a6)                                  ; 14888 direcao(b7)/costas(b4)
    neg.w   d1                                          ; 1488E
loc_14890:
    move.w  d1,$40(a6)                                  ; 14890 vel_x
    move.w  d1,$44(a6)                                  ; 14894 alvo_vel_x
    bra.w   loc_14F0E                                   ; 14898
loc_1489C:
    btst.b  #$4,$58(a6)                                 ; 1489C colisao
    bne.b   loc_148F6                                   ; 148A2
    move.b  #$ff,$24(a6)                                ; 148A4 duracao_do_passo
    move.b  #$2,$23(a6)                                 ; 148AA passo_do_script
    tst.b   $4c(a6)                                     ; 148B0 vel_y
    bmi.b   loc_148BC                                   ; 148B4
    move.b  #$3,$23(a6)                                 ; 148B6 passo_do_script
loc_148BC:
    btst.b  #$1,d7                                      ; 148BC
    bne.w   loc_14934                                   ; 148C0
loc_148C4:
    clr.w   $44(a6)                                     ; 148C4 alvo_vel_x
    move.w  #$10,$42(a6)                                ; 148C8 acel_x
    andi.w  #$c0,d6                                     ; 148CE
    beq.w   loc_14F0E                                   ; 148D2
    move.w  #$ff00,d1                                   ; 148D6
    bset.b  #$7,$c(a6)                                  ; 148DA direcao(b7)/costas(b4)
    btst.b  #$7,d6                                      ; 148E0
    bne.b   loc_148EE                                   ; 148E4
    bclr.b  #$7,$c(a6)                                  ; 148E6 direcao(b7)/costas(b4)
    neg.w   d1                                          ; 148EC
loc_148EE:
    move.w  d1,$44(a6)                                  ; 148EE alvo_vel_x
    bra.w   loc_14F0E                                   ; 148F2
loc_148F6:
    cmpi.b  #$4,$23(a6)                                 ; 148F6 passo_do_script
    beq.b   loc_14926                                   ; 148FC
loc_148FE:
    move.b  #$4,$22(a6)                                 ; 148FE estado
    lea.l   script_15644(pc),a0                         ; 14904 script_15644
    move.l  a0,$28(a6)                                  ; 14908 script
    move.b  #$4,$23(a6)                                 ; 1490C passo_do_script
    move.b  #$7,$24(a6)                                 ; 14912 duracao_do_passo
    moveq   #$0,d0                                      ; 14918
    move.w  d0,$40(a6)                                  ; 1491A vel_x
    move.w  d0,$42(a6)                                  ; 1491E acel_x
    move.w  d0,$44(a6)                                  ; 14922 alvo_vel_x
loc_14926:
    cmpi.b  #$1,$24(a6)                                 ; 14926 duracao_do_passo
    beq.w   loc_14576                                   ; 1492C
    bra.w   loc_14F0E                                   ; 14930
loc_14934:
    moveq   #-$70,d0                                    ; 14934
    jsr     toca_som.l                                  ; 14936 Poe o comando D0 na fila $EC40.
    move.b  #$1d,$22(a6)                                ; 1493C estado
    lea.l   script_1568C(pc),a0                         ; 14942 script_1568C
    move.l  a0,$28(a6)                                  ; 14946 script
    move.b  #$1,$24(a6)                                 ; 1494A duracao_do_passo
    moveq   #$0,d0                                      ; 14950
    move.b  d0,$25(a6)                                  ; 14952
    cmpi.b  #$2,$23(a6)                                 ; 14956 passo_do_script
    beq.b   loc_14960                                   ; 1495C
    moveq   #$1,d0                                      ; 1495E
loc_14960:
    move.b  d0,$23(a6)                                  ; 14960 passo_do_script

gilius_estado_29_ataque_no_salto:
    btst.b  #$1,d6                                      ; 14964
    bne.b   loc_14970                                   ; 14968
    move.b  #$1,$25(a6)                                 ; 1496A
loc_14970:
    btst.b  #$4,$58(a6)                                 ; 14970 colisao
    bne.w   loc_148FE                                   ; 14976
    tst.b   $23(a6)                                     ; 1497A passo_do_script
    bne.w   loc_14F0E                                   ; 1497E
    cmpi.b  #$2,$24(a6)                                 ; 14982 duracao_do_passo
    bne.w   loc_14F0E                                   ; 14988
    tst.b   $25(a6)                                     ; 1498C
    bne.b   loc_149A0                                   ; 14990
    move.w  $54(a6),d0                                  ; 14992 altura_do_chao
    sub.w   $18(a6),d0                                  ; 14996 y
    cmpi.w  #$50,d0                                     ; 1499A
    bcc.b   loc_149B2                                   ; 1499E
loc_149A0:
    move.b  #$4,$22(a6)                                 ; 149A0 estado
    lea.l   script_15644(pc),a0                         ; 149A6 script_15644
    move.l  a0,$28(a6)                                  ; 149AA script
    bra.w   loc_1489C                                   ; 149AE
loc_149B2:
    move.b  #$1e,$22(a6)                                ; 149B2 estado
    lea.l   script_156D6(pc),a0                         ; 149B8 script_156D6
    move.l  a0,$28(a6)                                  ; 149BC script
    clr.b   $23(a6)                                     ; 149C0 passo_do_script
    move.b  #$1,$24(a6)                                 ; 149C4 duracao_do_passo

gilius_estado_30_ataque_descendente:
    btst.b  #$4,$58(a6)                                 ; 149CA colisao
    bne.w   loc_148FE                                   ; 149D0
    bra.w   loc_148C4                                   ; 149D4

sub_149D8:
    btst.b  #$0,d7                                      ; 149D8
    beq.b   loc_149F8                                   ; 149DC
    btst.b  #$4,$58(a6)                                 ; 149DE colisao
    beq.b   loc_149F8                                   ; 149E4
    tst.b   $30(a5)                                     ; 149E6
    beq.b   loc_149F8                                   ; 149EA
    tst.b   $ec9f.w                                     ; 149EC magia_em_curso
    bne.b   loc_149F8                                   ; 149F0
    jmp     magia_gilius.l                              ; 149F2
loc_149F8:
    move.w  #$1,ccr                                     ; 149F8
    rts                                                 ; 149FC
loc_149FE:
    andi.w  #$6,d7                                      ; 149FE
    cmpi.b  #$6,d7                                      ; 14A02
    beq.w   loc_14A90                                   ; 14A06
    lea.l   tabela_de_alcance_dos_golpes_gilius(pc),a1  ; 14A0A tabela_de_alcance_dos_golpes_gilius
    jsr     jogador_escolhe_ataque.l                    ; 14A0E Jogador: testa os inimigos e escolhe o golpe conforme distancia e estado do alvo.
    lea.l   tabela_de_golpes_gilius(pc),a0              ; 14A14 tabela_de_golpes_gilius
    add.w   d3,d3                                       ; 14A18
    add.w   d3,d3                                       ; 14A1A
    movea.l (a0,d3.w),a0                                ; 14A1C
    jmp     (a0)                                        ; 14A20

gilius_golpe_0:
    move.b  #$90,$3e(a6)                                ; 14A22 som_do_golpe
    cmpi.b  #$15,$22(a6)                                ; 14A28 estado
    beq.b   gilius_golpe_1                              ; 14A2E
    move.b  #$14,$22(a6)                                ; 14A30 estado
    lea.l   script_151FC(pc),a0                         ; 14A36 script_151FC
    bra.b   loc_14AA6                                   ; 14A3A

gilius_golpe_1:
    move.b  #$16,$22(a6)                                ; 14A3C estado
    lea.l   script_15300(pc),a0                         ; 14A42 script_15300
    bra.b   loc_14AA6                                   ; 14A46

gilius_golpe_2:
    move.b  #$17,$22(a6)                                ; 14A48 estado
    lea.l   script_1537A(pc),a0                         ; 14A4E script_1537A
    bra.b   loc_14AA6                                   ; 14A52

gilius_golpe_3:
    move.b  #$18,$22(a6)                                ; 14A54 estado
    lea.l   script_153DA(pc),a0                         ; 14A5A script_153DA
    bra.b   loc_14AA6                                   ; 14A5E

gilius_golpe_4:
    move.b  #$90,$3e(a6)                                ; 14A60 som_do_golpe
    move.b  #$19,$22(a6)                                ; 14A66 estado
    lea.l   script_1542E(pc),a0                         ; 14A6C script_1542E
    bra.b   loc_14AA6                                   ; 14A70

gilius_golpe_5:
    move.b  #$1a,$22(a6)                                ; 14A72 estado
    lea.l   script_154B8(pc),a0                         ; 14A78 script_154B8
    bra.b   loc_14AA6                                   ; 14A7C

gilius_golpe_6:
    move.b  #$1b,$22(a6)                                ; 14A7E estado
    bset.b  #$7,$d(a6)                                  ; 14A84
    lea.l   script_15524(pc),a0                         ; 14A8A script_15524
    bra.b   loc_14AA6                                   ; 14A8E
loc_14A90:
    move.b  #$be,$3e(a6)                                ; 14A90 som_do_golpe
    move.b  #$1c,$22(a6)                                ; 14A96 estado
    bchg.b  #$7,$c(a6)                                  ; 14A9C direcao(b7)/costas(b4)
    lea.l   script_15578(pc),a0                         ; 14AA2 script_15578
loc_14AA6:
    move.l  a0,$28(a6)                                  ; 14AA6 script
    move.b  #$1,$24(a6)                                 ; 14AAA duracao_do_passo
    moveq   #$0,d0                                      ; 14AB0
    move.b  d0,$23(a6)                                  ; 14AB2 passo_do_script
    move.w  d0,$40(a6)                                  ; 14AB6 vel_x
    move.w  d0,$42(a6)                                  ; 14ABA acel_x
    move.w  d0,$44(a6)                                  ; 14ABE alvo_vel_x
    move.w  d0,$46(a6)                                  ; 14AC2 vel_z
    move.w  d0,$48(a6)                                  ; 14AC6 acel_z
    move.w  d0,$4a(a6)                                  ; 14ACA alvo_vel_z
    bra.b   gilius_estado_20_golpe_1                    ; 14ACE

gilius_estado_27_arremesso:
    bset.b  #$7,$d(a6)                                  ; 14AD0

gilius_estado_20_golpe_1:
    tst.b   $23(a6)                                     ; 14AD6 passo_do_script
    bne.w   loc_14F0E                                   ; 14ADA
    cmpi.b  #$2,$24(a6)                                 ; 14ADE duracao_do_passo
    bcs.w   loc_14F0E                                   ; 14AE4
    beq.w   loc_14576                                   ; 14AE8
    bsr.w   sub_149D8                                   ; 14AEC
    bcc.w   loc_14B18                                   ; 14AF0
    btst.b  #$1,d7                                      ; 14AF4
    bne.w   loc_149FE                                   ; 14AF8
    btst.b  #$2,d7                                      ; 14AFC
    beq.b   loc_14B0C                                   ; 14B00
    btst.b  #$4,$58(a6)                                 ; 14B02 colisao
    bne.w   loc_1480E                                   ; 14B08
loc_14B0C:
    andi.w  #$f0,d6                                     ; 14B0C
    bne.w   loc_145D0                                   ; 14B10
    bra.w   loc_14F0E                                   ; 14B14
loc_14B18:
    move.b  #$3,$ec9f.w                                 ; 14B18 magia_em_curso
    move.b  $ed09.w,$eca1.w                             ; 14B1E
    move.b  #$1f,$22(a6)                                ; 14B24 estado
    lea.l   script_150C4(pc),a0                         ; 14B2A script_150C4
    bra.w   loc_14AA6                                   ; 14B2E

gilius_estado_31_lancando_magia:
    tst.b   $ec9f.w                                     ; 14B32 magia_em_curso
    bne.w   loc_14F0E                                   ; 14B36
    clr.b   $30(a5)                                     ; 14B3A
    bra.w   loc_14576                                   ; 14B3E

gilius_reacao_00:
    btst.b  #$4,$58(a6)                                 ; 14B42 colisao
    beq.w   gilius_reacao_04                            ; 14B48
    moveq   #-$6f,d0                                    ; 14B4C
    tst.b   $7b(a6)                                     ; 14B4E vulnerabilidade
    bne.b   gilius_reacao_01                            ; 14B52
    move.b  #$6,$22(a6)                                 ; 14B54 estado
    lea.l   script_156EE(pc),a0                         ; 14B5A script_156EE
    bra.b   loc_14BA2                                   ; 14B5E

gilius_reacao_01:
    moveq   #-$6f,d0                                    ; 14B60
    move.b  #$2,$79(a6)                                 ; 14B62 golpe_recebido
    move.b  #$7,$22(a6)                                 ; 14B68 estado
    lea.l   script_1571E(pc),a0                         ; 14B6E script_1571E
    bra.b   loc_14BA2                                   ; 14B72

gilius_reacao_02:
    btst.b  #$4,$58(a6)                                 ; 14B74 colisao
    beq.w   gilius_reacao_04                            ; 14B7A
    moveq   #-$6c,d0                                    ; 14B7E
    move.b  #$8,$22(a6)                                 ; 14B80 estado
    lea.l   script_1574E(pc),a0                         ; 14B86 script_1574E
    bra.b   loc_14BA2                                   ; 14B8A

gilius_reacao_03:
    btst.b  #$4,$58(a6)                                 ; 14B8C colisao
    beq.w   gilius_reacao_04                            ; 14B92
    moveq   #-$6c,d0                                    ; 14B96
    move.b  #$9,$22(a6)                                 ; 14B98 estado
    lea.l   script_1574E(pc),a0                         ; 14B9E script_1574E
loc_14BA2:
    move.b  $79(a6),$7b(a6)                             ; 14BA2 golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                     ; 14BA8 golpe_recebido
    move.l  a0,$28(a6)                                  ; 14BAC script
    jsr     toca_som.l                                  ; 14BB0 Poe o comando D0 na fila $EC40.
    clr.b   $23(a6)                                     ; 14BB6 passo_do_script
    move.b  #$1,$24(a6)                                 ; 14BBA duracao_do_passo
    moveq   #$0,d0                                      ; 14BC0
    move.w  d0,$40(a6)                                  ; 14BC2 vel_x
    move.w  d0,$44(a6)                                  ; 14BC6 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 14BCA vel_z
    move.w  d0,$4a(a6)                                  ; 14BCE alvo_vel_z
    move.b  $7a(a6),d0                                  ; 14BD2
    jmp     desconta_energia.l                          ; 14BD6

gilius_estado_06_atingido_1:
    tst.b   $23(a6)                                     ; 14BDC passo_do_script
    bne.w   loc_14F0E                                   ; 14BE0
    cmpi.b  #$2,$24(a6)                                 ; 14BE4 duracao_do_passo
    bne.w   loc_14F0E                                   ; 14BEA
    clr.b   $7b(a6)                                     ; 14BEE vulnerabilidade
    bra.w   loc_14576                                   ; 14BF2

gilius_reacao_04:
    move.b  #$ff,$79(a6)                                ; 14BF6 golpe_recebido
    move.b  #$a,$22(a6)                                 ; 14BFC estado
    lea.l   script_15772(pc),a0                         ; 14C02 script_15772
    bra.b   loc_14C18                                   ; 14C06
    move.b  #$ff,$79(a6)                                ; 14C08 golpe_recebido
    move.b  #$b,$22(a6)                                 ; 14C0E estado
    lea.l   script_15772(pc),a0                         ; 14C14 script_15772
loc_14C18:
    move.b  $79(a6),$7b(a6)                             ; 14C18 golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                     ; 14C1E golpe_recebido
    move.l  a0,$28(a6)                                  ; 14C22 script
    clr.b   $23(a6)                                     ; 14C26 passo_do_script
    move.b  #$1,$24(a6)                                 ; 14C2A duracao_do_passo
    moveq   #$0,d0                                      ; 14C30
    move.w  d0,$46(a6)                                  ; 14C32 vel_z
    move.w  d0,$4a(a6)                                  ; 14C36 alvo_vel_z
    move.w  #$fe80,d1                                   ; 14C3A
    btst.b  #$7,$c(a6)                                  ; 14C3E direcao(b7)/costas(b4)
    beq.b   loc_14C48                                   ; 14C44
    neg.w   d1                                          ; 14C46
loc_14C48:
    move.w  #$fc00,$4c(a6)                              ; 14C48 vel_y
    move.w  d1,$40(a6)                                  ; 14C4E vel_x
    move.w  d1,$44(a6)                                  ; 14C52 alvo_vel_x
    bclr.b  #$4,$58(a6)                                 ; 14C56 colisao
    move.b  $7a(a6),d0                                  ; 14C5C
    jsr     desconta_energia.l                          ; 14C60 Desconta D0 da energia +$70.
    moveq   #-$6b,d0                                    ; 14C66
    tst.b   $70(a6)                                     ; 14C68 energia
    bne.b   loc_14C70                                   ; 14C6C
    moveq   #$46,d0                                     ; 14C6E
loc_14C70:
    jmp     toca_som.l                                  ; 14C70

gilius_estado_10_derrubado_1:
    btst.b  #$4,$58(a6)                                 ; 14C76 colisao
    bne.w   loc_14E16                                   ; 14C7C
    bra.w   loc_14F0E                                   ; 14C80

gilius_reacao_11:
    btst.b  #$4,$58(a6)                                 ; 14C84 colisao
    beq.w   gilius_reacao_04                            ; 14C8A
    moveq   #-$5f,d0                                    ; 14C8E
    move.b  #$ff,$79(a6)                                ; 14C90 golpe_recebido
    move.b  #$11,$22(a6)                                ; 14C96 estado
    lea.l   script_1587A(pc),a0                         ; 14C9C script_1587A
    bra.w   loc_14BA2                                   ; 14CA0

gilius_estado_17_atingido_por_magia:
    tst.b   $23(a6)                                     ; 14CA4 passo_do_script
    bne.w   loc_14F0E                                   ; 14CA8
    cmpi.b  #$2,$24(a6)                                 ; 14CAC duracao_do_passo
    bne.w   loc_14F0E                                   ; 14CB2
    move.b  #$a,$22(a6)                                 ; 14CB6 estado
    lea.l   script_15896(pc),a0                         ; 14CBC script_15896
    move.l  a0,$28(a6)                                  ; 14CC0 script
    clr.b   $23(a6)                                     ; 14CC4 passo_do_script
    move.b  #$1,$24(a6)                                 ; 14CC8 duracao_do_passo
    move.w  #$ff00,$4c(a6)                              ; 14CCE vel_y
    bclr.b  #$4,$58(a6)                                 ; 14CD4 colisao
    clr.w   $1a(a6)                                     ; 14CDA
    rts                                                 ; 14CDE

gilius_reacao_06:
    move.b  #$ff,$7b(a6)                                ; 14CE0 vulnerabilidade
    clr.b   $79(a6)                                     ; 14CE6 golpe_recebido
    move.b  #$c,$22(a6)                                 ; 14CEA estado
    lea.l   script_157BA(pc),a0                         ; 14CF0 script_157BA
    move.l  a0,$28(a6)                                  ; 14CF4 script
    clr.b   $23(a6)                                     ; 14CF8 passo_do_script
    move.b  #$d,$24(a6)                                 ; 14CFC duracao_do_passo
    moveq   #$0,d0                                      ; 14D02
    move.w  d0,$40(a6)                                  ; 14D04 vel_x
    move.w  d0,$44(a6)                                  ; 14D08 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 14D0C vel_z
    move.w  d0,$4a(a6)                                  ; 14D10 alvo_vel_z
    rts                                                 ; 14D14

gilius_estado_12_agarrado_e_arremessado:
    cmpi.b  #$4,$23(a6)                                 ; 14D16 passo_do_script
    beq.b   loc_14D4E                                   ; 14D1C
    bcs.w   loc_14F0E                                   ; 14D1E
    btst.b  #$4,$58(a6)                                 ; 14D22 colisao
    beq.w   loc_14F0E                                   ; 14D28
    moveq   #$4,d0                                      ; 14D2C
    jsr     desconta_energia.l                          ; 14D2E Desconta D0 da energia +$70.
    bchg.b  #$7,$c(a6)                                  ; 14D34 direcao(b7)/costas(b4)
    tst.b   $70(a6)                                     ; 14D3A energia
    bne.w   loc_14E16                                   ; 14D3E
    moveq   #$46,d0                                     ; 14D42
    jsr     toca_som.l                                  ; 14D44 Poe o comando D0 na fila $EC40.
    bra.w   loc_14E16                                   ; 14D4A
loc_14D4E:
    move.w  #$ffc6,d0                                   ; 14D4E
    move.w  #$fd00,d1                                   ; 14D52
    btst.b  #$7,$c(a6)                                  ; 14D56 direcao(b7)/costas(b4)
    beq.b   loc_14D62                                   ; 14D5C
    neg.w   d0                                          ; 14D5E
    neg.w   d1                                          ; 14D60
loc_14D62:
    add.w   d0,$10(a6)                                  ; 14D62 x
    subi.w  #$2c,$18(a6)                                ; 14D66 y
    move.w  #$fe00,$4c(a6)                              ; 14D6C vel_y
    move.w  d1,$40(a6)                                  ; 14D72 vel_x
    move.w  d1,$44(a6)                                  ; 14D76 alvo_vel_x
    bra.w   loc_14F0E                                   ; 14D7A

gilius_reacao_09:
    move.b  #$ff,$7b(a6)                                ; 14D7E vulnerabilidade
    clr.b   $79(a6)                                     ; 14D84 golpe_recebido
    move.b  #$f,$22(a6)                                 ; 14D88 estado
    lea.l   script_1581A(pc),a0                         ; 14D8E script_1581A
    move.l  a0,$28(a6)                                  ; 14D92 script
    clr.b   $23(a6)                                     ; 14D96 passo_do_script
    move.b  #$7,$24(a6)                                 ; 14D9A duracao_do_passo
    moveq   #$0,d0                                      ; 14DA0
    move.w  d0,$40(a6)                                  ; 14DA2 vel_x
    move.w  d0,$44(a6)                                  ; 14DA6 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 14DAA vel_z
    move.w  d0,$4a(a6)                                  ; 14DAE alvo_vel_z
    rts                                                 ; 14DB2

gilius_estado_15_arremessado_pelo_gigante:
    cmpi.b  #$3,$23(a6)                                 ; 14DB4 passo_do_script
    beq.b   loc_14DE6                                   ; 14DBA
    bcs.w   loc_14F0E                                   ; 14DBC
    btst.b  #$4,$58(a6)                                 ; 14DC0 colisao
    beq.w   loc_14F0E                                   ; 14DC6
    moveq   #$10,d0                                     ; 14DCA
    jsr     desconta_energia.l                          ; 14DCC Desconta D0 da energia +$70.
    tst.b   $70(a6)                                     ; 14DD2 energia
    bne.w   loc_14E16                                   ; 14DD6
    moveq   #$46,d0                                     ; 14DDA
    jsr     toca_som.l                                  ; 14DDC Poe o comando D0 na fila $EC40.
    bra.w   loc_14E16                                   ; 14DE2
loc_14DE6:
    move.w  #$ffe8,d0                                   ; 14DE6
    move.w  #$ff80,d1                                   ; 14DEA
    btst.b  #$7,$c(a6)                                  ; 14DEE direcao(b7)/costas(b4)
    beq.b   loc_14DFA                                   ; 14DF4
    neg.w   d0                                          ; 14DF6
    neg.w   d1                                          ; 14DF8
loc_14DFA:
    add.w   d0,$10(a6)                                  ; 14DFA x
    subi.w  #$68,$18(a6)                                ; 14DFE y
    move.w  #$fc00,$4c(a6)                              ; 14E04 vel_y
    move.w  d1,$40(a6)                                  ; 14E0A vel_x
    move.w  d1,$44(a6)                                  ; 14E0E alvo_vel_x
    bra.w   loc_14F0E                                   ; 14E12
loc_14E16:
    move.b  #$1,$eca5.w                                 ; 14E16
    tst.b   $70(a6)                                     ; 14E1C energia
    beq.w   sub_14E98                                   ; 14E20
    move.b  #$ff,$7b(a6)                                ; 14E24 vulnerabilidade
    clr.b   $79(a6)                                     ; 14E2A golpe_recebido
    move.b  #$12,$22(a6)                                ; 14E2E estado
    lea.l   script_158C6(pc),a0                         ; 14E34 script_158C6
    move.l  a0,$28(a6)                                  ; 14E38 script
    clr.b   $23(a6)                                     ; 14E3C passo_do_script
    move.b  #$1,$24(a6)                                 ; 14E40 duracao_do_passo
    moveq   #$0,d0                                      ; 14E46
    move.w  d0,$40(a6)                                  ; 14E48 vel_x
    move.w  d0,$44(a6)                                  ; 14E4C alvo_vel_x
    move.w  d0,$46(a6)                                  ; 14E50 vel_z
    move.w  d0,$4a(a6)                                  ; 14E54 alvo_vel_z
    moveq   #-$69,d0                                    ; 14E58
    jmp     toca_som.l                                  ; 14E5A

gilius_estado_18_levantando:
    tst.b   $23(a6)                                     ; 14E60 passo_do_script
    bne.w   loc_14F0E                                   ; 14E64
    cmpi.b  #$2,$24(a6)                                 ; 14E68 duracao_do_passo
    bne.w   loc_14F0E                                   ; 14E6E
    move.b  #$78,$26(a6)                                ; 14E72 temporizador
    clr.b   $7b(a6)                                     ; 14E78 vulnerabilidade
    bra.w   loc_14576                                   ; 14E7C

gilius_estado_32_dormindo_no_bonus:
    cmpi.b  #$5a,$ecc0.w                                ; 14E80 bonus_dos_gnomos
    bcc.b   gilius_estado_18_levantando                 ; 14E86
    move.b  #$1,$23(a6)                                 ; 14E88 passo_do_script
    move.b  #$2,$24(a6)                                 ; 14E8E duracao_do_passo
    bra.w   loc_14F0E                                   ; 14E94

sub_14E98:
    jsr     sub_0A824.l                                 ; 14E98
    clr.b   $70(a6)                                     ; 14E9E energia
    move.b  #$ff,$7b(a6)                                ; 14EA2 vulnerabilidade
    clr.b   $79(a6)                                     ; 14EA8 golpe_recebido
    move.b  #$13,$22(a6)                                ; 14EAC estado
    lea.l   script_158F6(pc),a0                         ; 14EB2 script_158F6
    move.l  a0,$28(a6)                                  ; 14EB6 script
    clr.b   $23(a6)                                     ; 14EBA passo_do_script
    move.b  #$1,$24(a6)                                 ; 14EBE duracao_do_passo
    moveq   #$0,d0                                      ; 14EC4
    move.w  d0,$40(a6)                                  ; 14EC6 vel_x
    move.w  d0,$44(a6)                                  ; 14ECA alvo_vel_x
    move.w  d0,$46(a6)                                  ; 14ECE vel_z
    move.w  d0,$4a(a6)                                  ; 14ED2 alvo_vel_z
    moveq   #-$69,d0                                    ; 14ED6
    jmp     toca_som.l                                  ; 14ED8

gilius_estado_19_morrendo:
    tst.b   $23(a6)                                     ; 14EDE passo_do_script
    bne.w   loc_14F0E                                   ; 14EE2
    cmpi.b  #$2,$24(a6)                                 ; 14EE6 duracao_do_passo
    bne.w   loc_14F0E                                   ; 14EEC
    jsr     libera_paleta.l                             ; 14EF0 Libera a linha de paleta do objeto.
    clr.b   $7b(a6)                                     ; 14EF6 vulnerabilidade
    movea.w $1c(a5),a0                                  ; 14EFA
    bset.b  #$5,(a0)                                    ; 14EFE
    jsr     oculta_sprite.l                             ; 14F02 Marca o registro de sprite como escondido.
    clr.w   $0.w(a6)                                    ; 14F08 flags
    rts                                                 ; 14F0C
loc_14F0E:
    jsr     acelera_x.l                                 ; 14F0E Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z.l                                 ; 14F14 Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade.l                                 ; 14F1A Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao.l                           ; 14F20 Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     sub_0AF7A.l                                 ; 14F26
    jsr     colisao_cenario.l                           ; 14F2C Compara com o mapa de alturas.
    jsr     script_com_caixa_salvando.l                 ; 14F32 Salva a posicao base e cai em $BD66.
    jsr     toca_som_do_golpe.l                         ; 14F38 Toca +$3E no segundo passo do script.
    tst.b   $26(a6)                                     ; 14F3E temporizador
    beq.b   loc_14F4C                                   ; 14F42
    subq.b  #$1,$26(a6)                                 ; 14F44 temporizador
    clr.l   $6c(a6)                                     ; 14F48
loc_14F4C:
    cmpi.b  #$1b,$22(a6)                                ; 14F4C estado
    beq.b   loc_14F76                                   ; 14F52
    jsr     aplica_golpe.l                              ; 14F54 Colisao golpe contra corpo; escreve +$79 no alvo.
    tst.b   d0                                          ; 14F5A
    beq.b   loc_14F84                                   ; 14F5C
    cmpi.b  #$14,$22(a6)                                ; 14F5E estado
    bne.b   loc_14F76                                   ; 14F64
    move.b  #$15,$22(a6)                                ; 14F66 estado
    lea.l   script_15286(pc),a0                         ; 14F6C script_15286
    move.l  a0,$28(a6)                                  ; 14F70 script
    bra.b   loc_14F84                                   ; 14F74
loc_14F76:
    cmpi.b  #$3,$22(a6)                                 ; 14F76 estado
    bne.b   loc_14F84                                   ; 14F7C
    move.b  #$1,$25(a6)                                 ; 14F7E
loc_14F84:
    cmpi.b  #$13,$22(a6)                                ; 14F84 estado
    bne.b   loc_14F9A                                   ; 14F8A
    btst.b  #$2,$24(a6)                                 ; 14F8C duracao_do_passo
    beq.b   loc_14F9A                                   ; 14F92
    jmp     oculta_sprite.l                             ; 14F94
loc_14F9A:
    jmp     desenha_base_centro.l                       ; 14F9A
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 14FA0
    dc.w    $4E71,$4E71,$4E71,$4E71                     ; 14FB0
tabela_de_estados_gilius:
    dc.l    gilius_estado_00_parado
    dc.l    gilius_estado_01_andando
    dc.l    gilius_estado_02_correndo
    dc.l    gilius_estado_03_ataque_correndo
    dc.l    gilius_estado_04_salto
    dc.l    gilius_estado_04_salto
    dc.l    gilius_estado_06_atingido_1
    dc.l    gilius_estado_06_atingido_1
    dc.l    gilius_estado_06_atingido_1
    dc.l    gilius_estado_06_atingido_1
    dc.l    gilius_estado_10_derrubado_1
    dc.l    gilius_estado_10_derrubado_1
    dc.l    gilius_estado_12_agarrado_e_arremessado
    dc.l    gilius_estado_12_agarrado_e_arremessado
    dc.l    gilius_estado_12_agarrado_e_arremessado
    dc.l    gilius_estado_15_arremessado_pelo_gigante
    dc.l    gilius_estado_12_agarrado_e_arremessado
    dc.l    gilius_estado_17_atingido_por_magia
    dc.l    gilius_estado_18_levantando
    dc.l    gilius_estado_19_morrendo
    dc.l    gilius_estado_20_golpe_1
    dc.l    gilius_estado_20_golpe_1
    dc.l    gilius_estado_20_golpe_1
    dc.l    gilius_estado_20_golpe_1
    dc.l    gilius_estado_20_golpe_1
    dc.l    gilius_estado_20_golpe_1
    dc.l    gilius_estado_20_golpe_1
    dc.l    gilius_estado_27_arremesso
    dc.l    gilius_estado_20_golpe_1
    dc.l    gilius_estado_29_ataque_no_salto
    dc.l    gilius_estado_30_ataque_descendente
    dc.l    gilius_estado_31_lancando_magia
    dc.l    gilius_estado_32_dormindo_no_bonus
tabela_de_reacoes_gilius:
    dc.l    gilius_reacao_00
    dc.l    gilius_reacao_01
    dc.l    gilius_reacao_02
    dc.l    gilius_reacao_03
    dc.l    gilius_reacao_04
    dc.l    gilius_reacao_04
    dc.l    gilius_reacao_06
    dc.l    gilius_reacao_06
    dc.l    gilius_reacao_06
    dc.l    gilius_reacao_09
    dc.l    gilius_reacao_06
    dc.l    gilius_reacao_11
tabela_de_alcance_dos_golpes_gilius:
    dc.w    $0001,$51FC,$0001,$5300,$0001,$537A,$0001,$53DA; 1506C
    dc.w    $0001,$542E,$0001,$54B8,$0001,$5524         ; 1507C
tabela_de_golpes_gilius:
    dc.l    gilius_golpe_0
    dc.l    gilius_golpe_1
    dc.l    gilius_golpe_2
    dc.l    gilius_golpe_3
    dc.l    gilius_golpe_4
    dc.l    gilius_golpe_5
    dc.l    gilius_golpe_6
    dc.w    $0000,$00FF,$0000,$0000                     ; 150A4
script_150AC:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $01,$01,$FF,$FB,$00,$00,$00,$10,$D4,$00,$03,$74     ; dur 1 dx -5 dy 0 quadro 884
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 150BA
script_150C4:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $FF,$01,$00,$09,$00,$00,$F2,$02,$D4,$00,$04,$3D     ; dur 255 dx 9 dy 0 quadro 1085
    dc.b    $06,$01,$00,$06,$00,$00,$F5,$05,$D4,$00,$04,$3C     ; dur 6 dx 6 dy 0 quadro 1084
    dc.b    $FF,$01,$00,$09,$00,$00,$F2,$02,$D4,$00,$04,$3D     ; dur 255 dx 9 dy 0 quadro 1085
    dc.b    $FF,$01,$00,$09,$00,$00,$F2,$02,$D4,$00,$04,$3D     ; dur 255 dx 9 dy 0 quadro 1085
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 150F6
script_15100:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $06,$01,$00,$0B,$00,$01,$F0,$00,$D3,$FF,$03,$68     ; dur 6 dx 11 dy 1 quadro 872
    dc.b    $06,$01,$00,$0A,$00,$05,$F1,$01,$CF,$FB,$03,$69     ; dur 6 dx 10 dy 5 quadro 873
    dc.b    $06,$01,$00,$0B,$00,$03,$F0,$00,$D1,$FD,$03,$6A     ; dur 6 dx 11 dy 3 quadro 874
    dc.b    $06,$01,$00,$0B,$00,$09,$F0,$00,$CB,$F7,$03,$6B     ; dur 6 dx 11 dy 9 quadro 875
    dc.b    $06,$01,$00,$0A,$00,$06,$F1,$01,$CE,$FA,$03,$6C     ; dur 6 dx 10 dy 6 quadro 876
    dc.b    $06,$01,$00,$0B,$00,$03,$F0,$00,$D1,$FD,$03,$6D     ; dur 6 dx 11 dy 3 quadro 877
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1514A
script_15154:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $06,$01,$FF,$FE,$00,$05,$FD,$0D,$CF,$FB,$03,$6E     ; dur 6 dx -2 dy 5 quadro 878
    dc.b    $06,$01,$00,$00,$00,$01,$FB,$0B,$D3,$FF,$03,$6F     ; dur 6 dx 0 dy 1 quadro 879
    dc.b    $06,$01,$00,$00,$00,$04,$FB,$0B,$D0,$FC,$03,$70     ; dur 6 dx 0 dy 4 quadro 880
    dc.b    $06,$01,$00,$00,$00,$00,$FB,$0B,$D4,$00,$03,$71     ; dur 6 dx 0 dy 0 quadro 881
    dc.b    $06,$01,$00,$00,$00,$02,$FB,$0B,$D2,$FE,$03,$72     ; dur 6 dx 0 dy 2 quadro 882
    dc.b    $06,$01,$FF,$FF,$00,$05,$FC,$0C,$CF,$FB,$03,$73     ; dur 6 dx -1 dy 5 quadro 883
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1519E
script_151A8:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $06,$01,$00,$00,$00,$00,$FB,$0B,$D4,$00,$03,$86     ; dur 6 dx 0 dy 0 quadro 902
    dc.b    $06,$01,$FF,$FD,$00,$00,$FE,$0E,$D4,$00,$03,$87     ; dur 6 dx -3 dy 0 quadro 903
    dc.b    $06,$01,$FF,$FE,$00,$02,$FD,$0D,$D2,$FE,$03,$88     ; dur 6 dx -2 dy 2 quadro 904
    dc.b    $06,$01,$00,$00,$00,$00,$FB,$0B,$D4,$00,$03,$89     ; dur 6 dx 0 dy 0 quadro 905
    dc.b    $06,$01,$FF,$FD,$00,$00,$FE,$0E,$D4,$00,$03,$8A     ; dur 6 dx -3 dy 0 quadro 906
    dc.b    $06,$01,$FF,$FE,$00,$02,$FD,$0D,$D2,$FE,$03,$8B     ; dur 6 dx -2 dy 2 quadro 907
    dc.w    $FFFF,$0102,$0003,$FE20,$D8F8               ; 151F2
script_151FC:
* script de 12 bytes por passo, 8 passos
    dc.w    8
    dc.b    $3C,$01,$FF,$F9,$00,$00,$02,$12,$D4,$00,$03,$75     ; dur 60 dx -7 dy 0 quadro 885
    dc.b    $06,$01,$FF,$F9,$00,$00,$02,$12,$D4,$00,$03,$75     ; dur 6 dx -7 dy 0 quadro 885
    dc.b    $04,$01,$00,$03,$00,$00,$F8,$08,$D4,$00,$03,$76     ; dur 4 dx 3 dy 0 quadro 886
    dc.b    $01,$01,$00,$12,$00,$00,$E9,$F9,$D4,$00,$03,$77     ; dur 1 dx 18 dy 0 quadro 887
    dc.b    $03,$01,$00,$12,$00,$00,$E9,$F9,$D4,$00,$03,$77     ; dur 3 dx 18 dy 0 quadro 887
    dc.b    $03,$01,$00,$12,$00,$00,$E9,$F9,$D4,$00,$03,$77     ; dur 3 dx 18 dy 0 quadro 887
    dc.b    $03,$01,$00,$03,$00,$00,$F8,$08,$D4,$00,$03,$76     ; dur 3 dx 3 dy 0 quadro 886
    dc.b    $03,$01,$FF,$F9,$00,$00,$02,$12,$D4,$00,$03,$75     ; dur 3 dx -7 dy 0 quadro 885
    dc.w    $8000,$0000,$8000,$0000,$83B6,$F1E4,$83B7,$0CF2; 1525E
    dc.w    $83B7,$0CF2,$8000,$0000,$8000,$0000,$8000,$0000; 1526E
    dc.w    $0102,$0003,$FE20,$D8F8                     ; 1527E
script_15286:
* script de 12 bytes por passo, 7 passos
    dc.w    7
    dc.b    $3C,$01,$FF,$F9,$00,$00,$02,$12,$D4,$00,$03,$79     ; dur 60 dx -7 dy 0 quadro 889
    dc.b    $06,$01,$FF,$F9,$00,$00,$02,$12,$D4,$00,$03,$75     ; dur 6 dx -7 dy 0 quadro 885
    dc.b    $04,$01,$00,$03,$00,$00,$F8,$08,$D4,$00,$03,$76     ; dur 4 dx 3 dy 0 quadro 886
    dc.b    $01,$01,$00,$12,$00,$00,$E9,$F9,$D4,$00,$03,$77     ; dur 1 dx 18 dy 0 quadro 887
    dc.b    $02,$01,$00,$12,$00,$00,$E9,$F9,$D4,$00,$03,$77     ; dur 2 dx 18 dy 0 quadro 887
    dc.b    $04,$01,$FF,$F5,$00,$00,$06,$16,$D4,$00,$03,$78     ; dur 4 dx -11 dy 0 quadro 888
    dc.b    $06,$01,$FF,$F9,$00,$00,$02,$12,$D4,$00,$03,$79     ; dur 6 dx -7 dy 0 quadro 889
    dc.w    $8000,$0000,$8000,$0000,$83B6,$F1E4,$83B7,$0CF2; 152DC
    dc.w    $83B7,$0CF2,$83B8,$0F01,$8000,$0000,$0202,$0003; 152EC
    dc.w    $0028,$D8F8                                 ; 152FC
script_15300:
* script de 12 bytes por passo, 7 passos
    dc.w    7
    dc.b    $3C,$01,$FF,$FB,$00,$00,$00,$10,$D4,$00,$03,$74     ; dur 60 dx -5 dy 0 quadro 884
    dc.b    $06,$01,$00,$02,$00,$00,$F9,$09,$D4,$00,$03,$7A     ; dur 6 dx 2 dy 0 quadro 890
    dc.b    $04,$01,$00,$14,$00,$00,$E7,$F7,$D4,$00,$03,$7B     ; dur 4 dx 20 dy 0 quadro 891
    dc.b    $01,$01,$00,$0A,$00,$00,$F1,$01,$D4,$00,$03,$7C     ; dur 1 dx 10 dy 0 quadro 892
    dc.b    $02,$01,$00,$0A,$00,$00,$F1,$01,$D4,$00,$03,$7C     ; dur 2 dx 10 dy 0 quadro 892
    dc.b    $04,$01,$FF,$FD,$00,$00,$FE,$0E,$D4,$00,$03,$7D     ; dur 4 dx -3 dy 0 quadro 893
    dc.b    $06,$01,$FF,$FB,$00,$00,$00,$10,$D4,$00,$03,$74     ; dur 6 dx -5 dy 0 quadro 884
    dc.w    $8000,$0000,$83B9,$E9F5,$83BA,$02F6,$83BB,$1FEC; 15356
    dc.w    $83BB,$1FEC,$83BC,$0ADC,$8000,$0000,$0302,$0003; 15366
    dc.w    $FE1C,$D4E8                                 ; 15376
script_1537A:
* script de 12 bytes por passo, 7 passos
    dc.w    7
    dc.b    $3C,$01,$FF,$F3,$00,$00,$08,$18,$D4,$00,$03,$A9     ; dur 60 dx -13 dy 0 quadro 937
    dc.b    $06,$01,$FF,$F3,$00,$00,$00,$00,$00,$00,$03,$A9     ; dur 6 dx -13 dy 0 quadro 937
    dc.b    $04,$01,$FF,$FB,$00,$00,$00,$00,$00,$00,$03,$AA     ; dur 4 dx -5 dy 0 quadro 938
    dc.b    $01,$01,$00,$08,$00,$00,$00,$00,$00,$00,$03,$AB     ; dur 1 dx 8 dy 0 quadro 939
    dc.b    $07,$01,$00,$08,$00,$00,$00,$00,$00,$00,$03,$AB     ; dur 7 dx 8 dy 0 quadro 939
    dc.b    $06,$01,$FF,$FB,$00,$00,$00,$00,$00,$00,$03,$AA     ; dur 6 dx -5 dy 0 quadro 938
    dc.b    $04,$01,$FF,$F3,$00,$00,$00,$00,$00,$00,$03,$A9     ; dur 4 dx -13 dy 0 quadro 937
    dc.w    $FFFF,$0402,$0002,$FE1C,$D4E8               ; 153D0
script_153DA:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $3C,$01,$FF,$F3,$00,$00,$00,$00,$00,$00,$03,$A9     ; dur 60 dx -13 dy 0 quadro 937
    dc.b    $04,$01,$FF,$FB,$00,$00,$00,$00,$00,$00,$03,$AA     ; dur 4 dx -5 dy 0 quadro 938
    dc.b    $01,$01,$00,$08,$00,$00,$00,$00,$00,$00,$03,$AB     ; dur 1 dx 8 dy 0 quadro 939
    dc.b    $07,$01,$00,$08,$00,$00,$00,$00,$00,$00,$03,$AB     ; dur 7 dx 8 dy 0 quadro 939
    dc.b    $06,$01,$FF,$FB,$00,$00,$00,$00,$00,$00,$03,$AA     ; dur 6 dx -5 dy 0 quadro 938
    dc.b    $04,$01,$FF,$F3,$00,$00,$00,$00,$00,$00,$03,$A9     ; dur 4 dx -13 dy 0 quadro 937
    dc.w    $FFFF,$0504,$0004,$0022,$C4E2               ; 15424
script_1542E:
* script de 12 bytes por passo, 8 passos
    dc.w    8
    dc.b    $04,$01,$FF,$FB,$00,$00,$00,$10,$D4,$00,$03,$74     ; dur 4 dx -5 dy 0 quadro 884
    dc.b    $06,$01,$00,$03,$00,$00,$F8,$08,$D4,$00,$03,$7E     ; dur 6 dx 3 dy 0 quadro 894
    dc.b    $04,$01,$FF,$FD,$00,$00,$FE,$0E,$D4,$00,$03,$7F     ; dur 4 dx -3 dy 0 quadro 895
    dc.b    $03,$01,$00,$05,$00,$00,$F6,$06,$D4,$00,$03,$80     ; dur 3 dx 5 dy 0 quadro 896
    dc.b    $01,$01,$00,$12,$00,$00,$E9,$F9,$D4,$00,$03,$81     ; dur 1 dx 18 dy 0 quadro 897
    dc.b    $06,$01,$00,$12,$00,$00,$E9,$F9,$D4,$00,$03,$81     ; dur 6 dx 18 dy 0 quadro 897
    dc.b    $0B,$01,$00,$12,$00,$00,$F8,$08,$D4,$00,$03,$81     ; dur 11 dx 18 dy 0 quadro 897
    dc.b    $01,$01,$FF,$FB,$00,$00,$00,$10,$D4,$00,$03,$74     ; dur 1 dx -5 dy 0 quadro 884
    dc.w    $8000,$0000,$8000,$0000,$8000,$0000,$83B4,$FBCE; 15490
    dc.w    $83B5,$0DD4,$83B5,$0DD4,$8000,$0000,$8000,$0000; 154A0
    dc.w    $0604,$0004,$FE18,$E2F8                     ; 154B0
script_154B8:
* script de 12 bytes por passo, 8 passos
    dc.w    8
    dc.b    $04,$01,$FF,$FB,$00,$00,$00,$10,$D4,$00,$03,$74     ; dur 4 dx -5 dy 0 quadro 884
    dc.b    $04,$01,$00,$08,$00,$00,$F3,$03,$D4,$00,$03,$82     ; dur 4 dx 8 dy 0 quadro 898
    dc.b    $04,$01,$00,$16,$00,$00,$E5,$F5,$D4,$00,$03,$83     ; dur 4 dx 22 dy 0 quadro 899
    dc.b    $04,$01,$00,$10,$00,$00,$EB,$FB,$D4,$00,$03,$84     ; dur 4 dx 16 dy 0 quadro 900
    dc.b    $01,$01,$00,$12,$00,$00,$E9,$F9,$D4,$00,$03,$85     ; dur 1 dx 18 dy 0 quadro 901
    dc.b    $0F,$01,$00,$12,$00,$00,$E9,$F9,$D4,$00,$03,$85     ; dur 15 dx 18 dy 0 quadro 901
    dc.b    $08,$01,$00,$10,$00,$00,$EB,$FB,$D4,$00,$03,$84     ; dur 8 dx 16 dy 0 quadro 900
    dc.b    $08,$01,$00,$16,$00,$00,$E5,$F5,$D4,$00,$03,$83     ; dur 8 dx 22 dy 0 quadro 899
    dc.w    $FFFF,$0104,$0001,$001A,$DA00               ; 1551A
script_15524:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $1E,$01,$00,$16,$00,$00,$00,$00,$00,$00,$03,$90     ; dur 30 dx 22 dy 0 quadro 912
    dc.b    $0C,$01,$00,$0B,$00,$00,$00,$00,$00,$00,$03,$8C     ; dur 12 dx 11 dy 0 quadro 908
    dc.b    $0C,$01,$00,$01,$00,$00,$00,$00,$00,$00,$03,$8D     ; dur 12 dx 1 dy 0 quadro 909
    dc.b    $18,$01,$FF,$FD,$00,$00,$00,$00,$00,$00,$03,$8E     ; dur 24 dx -3 dy 0 quadro 910
    dc.b    $08,$01,$00,$04,$00,$00,$00,$00,$00,$00,$03,$8F     ; dur 8 dx 4 dy 0 quadro 911
    dc.b    $08,$01,$00,$16,$00,$00,$00,$00,$00,$00,$03,$90     ; dur 8 dx 22 dy 0 quadro 912
    dc.w    $FFFF,$0508,$0006,$F020,$D6F0               ; 1556E
script_15578:
* script de 12 bytes por passo, 14 passos
    dc.w    14
    dc.b    $04,$01,$FF,$FB,$00,$00,$FB,$0B,$D4,$00,$03,$74     ; dur 4 dx -5 dy 0 quadro 884
    dc.b    $06,$00,$00,$05,$00,$00,$FB,$0B,$D4,$00,$03,$9C     ; dur 6 dx 5 dy 0 quadro 924
    dc.b    $06,$00,$00,$02,$00,$00,$FB,$0B,$D4,$00,$03,$9D     ; dur 6 dx 2 dy 0 quadro 925
    dc.b    $06,$00,$00,$0A,$00,$00,$FB,$0B,$D4,$00,$03,$9E     ; dur 6 dx 10 dy 0 quadro 926
    dc.b    $06,$00,$00,$34,$00,$00,$FB,$0B,$D4,$00,$03,$9F     ; dur 6 dx 52 dy 0 quadro 927
    dc.b    $06,$00,$00,$3B,$00,$00,$FB,$0B,$D4,$00,$03,$A0     ; dur 6 dx 59 dy 0 quadro 928
    dc.b    $01,$00,$00,$4C,$00,$00,$FB,$0B,$D4,$00,$03,$A1     ; dur 1 dx 76 dy 0 quadro 929
    dc.b    $05,$00,$00,$4C,$00,$00,$FB,$0B,$D4,$00,$03,$A1     ; dur 5 dx 76 dy 0 quadro 929
    dc.b    $0A,$00,$00,$4C,$00,$00,$FB,$0B,$D4,$00,$03,$A1     ; dur 10 dx 76 dy 0 quadro 929
    dc.b    $04,$00,$00,$3B,$00,$00,$FB,$0B,$D4,$00,$03,$A0     ; dur 4 dx 59 dy 0 quadro 928
    dc.b    $04,$00,$00,$34,$00,$00,$FB,$0B,$D4,$00,$03,$9F     ; dur 4 dx 52 dy 0 quadro 927
    dc.b    $04,$00,$00,$23,$00,$00,$FB,$0B,$D4,$00,$03,$9E     ; dur 4 dx 35 dy 0 quadro 926
    dc.b    $04,$00,$00,$0C,$00,$00,$FB,$0B,$D4,$00,$03,$9D     ; dur 4 dx 12 dy 0 quadro 925
    dc.b    $04,$00,$00,$10,$00,$00,$FB,$0B,$D4,$00,$03,$9C     ; dur 4 dx 16 dy 0 quadro 924
    dc.w    $FFFF,$0504,$0000,$0010,$E0F4               ; 15622
script_1562C:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $08,$01,$00,$00,$00,$00,$FB,$0B,$D4,$00,$03,$97     ; dur 8 dx 0 dy 0 quadro 919
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1563A
script_15644:
* script de 12 bytes por passo, 5 passos
    dc.w    5
    dc.b    $08,$01,$00,$03,$00,$00,$FB,$0B,$D4,$00,$03,$91     ; dur 8 dx 3 dy 0 quadro 913
    dc.b    $04,$01,$00,$02,$00,$00,$FB,$0B,$D4,$00,$03,$92     ; dur 4 dx 2 dy 0 quadro 914
    dc.b    $3C,$01,$FF,$F9,$00,$06,$FB,$0B,$D4,$00,$03,$93     ; dur 60 dx -7 dy 6 quadro 915
    dc.b    $3C,$01,$00,$0C,$FF,$FF,$FB,$0B,$D4,$00,$03,$94     ; dur 60 dx 12 dy -1 quadro 916
    dc.b    $08,$01,$00,$03,$00,$00,$FB,$0B,$D4,$00,$03,$91     ; dur 8 dx 3 dy 0 quadro 913
    dc.w    $FFFF,$0506,$0003,$001E,$C000               ; 15682
script_1568C:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $04,$01,$00,$0D,$00,$0C,$FB,$0B,$D4,$00,$03,$95     ; dur 4 dx 13 dy 12 quadro 917
    dc.b    $02,$01,$FF,$F9,$00,$06,$FB,$0B,$D4,$00,$03,$93     ; dur 2 dx -7 dy 6 quadro 915
    dc.b    $04,$01,$00,$0C,$FF,$FF,$FB,$0B,$D4,$00,$03,$94     ; dur 4 dx 12 dy -1 quadro 916
    dc.b    $04,$01,$00,$0D,$00,$0C,$FB,$0B,$D4,$00,$03,$95     ; dur 4 dx 13 dy 12 quadro 917
    dc.w    $83BE,$18FC,$8000,$0000,$83BD,$EEDF,$83BE,$18FC; 156BE
    dc.w    $0510,$0000,$0008,$E600                     ; 156CE
script_156D6:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $FF,$01,$00,$03,$00,$00,$FB,$0B,$D4,$00,$03,$96     ; dur 255 dx 3 dy 0 quadro 918
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 156E4
script_156EE:
* script de 12 bytes por passo, 3 passos
    dc.w    3
    dc.b    $3C,$01,$00,$03,$00,$00,$F8,$08,$D4,$00,$03,$99     ; dur 60 dx 3 dy 0 quadro 921
    dc.b    $04,$01,$00,$01,$00,$00,$FA,$0A,$D4,$00,$03,$98     ; dur 4 dx 1 dy 0 quadro 920
    dc.b    $08,$01,$00,$01,$00,$00,$FA,$0A,$D4,$00,$03,$98     ; dur 8 dx 1 dy 0 quadro 920
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 15714
script_1571E:
* script de 12 bytes por passo, 3 passos
    dc.w    3
    dc.b    $3C,$01,$00,$07,$00,$00,$F4,$04,$D4,$00,$03,$9A     ; dur 60 dx 7 dy 0 quadro 922
    dc.b    $08,$01,$00,$01,$00,$00,$FA,$0A,$D4,$00,$03,$98     ; dur 8 dx 1 dy 0 quadro 920
    dc.b    $04,$01,$00,$03,$00,$00,$F8,$08,$D4,$00,$03,$99     ; dur 4 dx 3 dy 0 quadro 921
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 15744
script_1574E:
* script de 12 bytes por passo, 2 passos
    dc.w    2
    dc.b    $3C,$01,$00,$07,$00,$00,$F4,$04,$D4,$00,$03,$9A     ; dur 60 dx 7 dy 0 quadro 922
    dc.b    $08,$01,$00,$07,$00,$00,$F4,$04,$D4,$00,$03,$9B     ; dur 8 dx 7 dy 0 quadro 923
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 15768
script_15772:
* script de 12 bytes por passo, 5 passos
    dc.w    5
    dc.b    $0C,$01,$FF,$F1,$00,$09,$00,$00,$00,$00,$03,$A6     ; dur 12 dx -15 dy 9 quadro 934
    dc.b    $08,$01,$00,$01,$00,$00,$00,$00,$00,$00,$03,$98     ; dur 8 dx 1 dy 0 quadro 920
    dc.b    $08,$01,$FF,$EE,$00,$00,$00,$00,$00,$00,$03,$AC     ; dur 8 dx -18 dy 0 quadro 940
    dc.b    $FF,$01,$FF,$EC,$00,$00,$00,$00,$00,$00,$03,$AD     ; dur 255 dx -20 dy 0 quadro 941
    dc.b    $FF,$01,$FF,$EC,$00,$00,$00,$00,$00,$00,$03,$AD     ; dur 255 dx -20 dy 0 quadro 941
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 157B0
script_157BA:
* script de 12 bytes por passo, 7 passos
    dc.w    7
    dc.b    $0C,$01,$FF,$E3,$00,$00,$00,$00,$00,$00,$03,$9B     ; dur 12 dx -29 dy 0 quadro 923
    dc.b    $0C,$00,$00,$09,$FF,$EB,$00,$00,$00,$00,$03,$A2     ; dur 12 dx 9 dy -21 quadro 930
    dc.b    $18,$00,$00,$09,$FF,$EA,$00,$00,$00,$00,$03,$A3     ; dur 24 dx 9 dy -22 quadro 931
    dc.b    $08,$00,$FF,$FC,$FF,$F2,$00,$00,$00,$00,$03,$A4     ; dur 8 dx -4 dy -14 quadro 932
    dc.b    $01,$00,$FF,$DC,$FF,$C6,$00,$00,$00,$00,$03,$A5     ; dur 1 dx -36 dy -58 quadro 933
    dc.b    $FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$03,$A5     ; dur 255 dx 0 dy 0 quadro 933
    dc.b    $FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$03,$A5     ; dur 255 dx 0 dy 0 quadro 933
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 15810
script_1581A:
* script de 12 bytes por passo, 7 passos
    dc.w    7
    dc.b    $06,$01,$FF,$EE,$00,$00,$00,$00,$00,$00,$03,$98     ; dur 6 dx -18 dy 0 quadro 920
    dc.b    $06,$01,$FF,$EE,$00,$00,$00,$00,$00,$00,$03,$98     ; dur 6 dx -18 dy 0 quadro 920
    dc.b    $06,$01,$FF,$ED,$FF,$CC,$00,$00,$00,$00,$03,$99     ; dur 6 dx -19 dy -52 quadro 921
    dc.b    $01,$01,$FF,$E8,$FF,$C0,$00,$00,$00,$00,$03,$A3     ; dur 1 dx -24 dy -64 quadro 931
    dc.b    $0A,$01,$FF,$FB,$00,$1F,$00,$00,$00,$00,$03,$A3     ; dur 10 dx -5 dy 31 quadro 931
    dc.b    $0A,$01,$FF,$F2,$00,$22,$00,$00,$00,$00,$03,$A4     ; dur 10 dx -14 dy 34 quadro 932
    dc.b    $FF,$01,$FF,$E9,$00,$00,$00,$00,$00,$00,$03,$A5     ; dur 255 dx -23 dy 0 quadro 933
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 15870
script_1587A:
* script de 12 bytes por passo, 2 passos
    dc.w    2
    dc.b    $07,$01,$00,$07,$00,$00,$00,$00,$00,$00,$03,$9B     ; dur 7 dx 7 dy 0 quadro 923
    dc.b    $01,$01,$00,$07,$00,$00,$00,$00,$00,$00,$03,$9B     ; dur 1 dx 7 dy 0 quadro 923
    dc.w    $FFFF                                       ; 15894
script_15896:
* script de 12 bytes por passo, 3 passos
    dc.w    3
    dc.b    $0C,$01,$FF,$F1,$00,$09,$00,$00,$00,$00,$03,$A6     ; dur 12 dx -15 dy 9 quadro 934
    dc.b    $FF,$01,$FF,$EE,$00,$00,$00,$00,$00,$00,$03,$AC     ; dur 255 dx -18 dy 0 quadro 940
    dc.b    $FF,$01,$FF,$EE,$00,$00,$00,$00,$00,$00,$03,$AC     ; dur 255 dx -18 dy 0 quadro 940
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 158BC
script_158C6:
* script de 12 bytes por passo, 3 passos
    dc.w    3
    dc.b    $08,$01,$FF,$FF,$00,$01,$00,$00,$00,$00,$03,$A8     ; dur 8 dx -1 dy 1 quadro 936
    dc.b    $3C,$01,$FF,$F1,$00,$09,$00,$00,$00,$00,$03,$A6     ; dur 60 dx -15 dy 9 quadro 934
    dc.b    $08,$01,$FF,$F1,$00,$00,$00,$00,$00,$00,$03,$A7     ; dur 8 dx -15 dy 0 quadro 935
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 158EC
script_158F6:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $3C,$01,$FF,$F1,$00,$09,$00,$00,$00,$00,$03,$A6     ; dur 60 dx -15 dy 9 quadro 934
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 15904
script_1590E:
    dc.w    $0003,$0801,$FFFF,$0001,$0000,$0000,$03A8,$0801; 1590E
    dc.w    $0000,$0008,$0000,$0000,$0340,$0801,$FFF1,$0000; 1591E
    dc.w    $0000                                       ; 1592E
