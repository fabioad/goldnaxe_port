* Golden Axe (Sega System 16B): Ax Battler a pe: estados, golpes e scripts
* $0D398 a $0E87F

cria_ax_battler:
    move.b  #$13,$b(a6)                                 ; 0D398 paleta
    lea.l   ax_battler(pc),a0                           ; 0D39E ax_battler
    move.l  a0,$2(a6)                                   ; 0D3A2 manipulador
    lea.l   script_0DFEA(pc),a0                         ; 0D3A6 script_0DFEA
    tst.b   $ecc0.w                                     ; 0D3AA bonus_dos_gnomos
    beq.b   loc_0D3C6                                   ; 0D3AE
    lea.l   script_0E854(pc),a0                         ; 0D3B0 script_0E854
    move.b  #$20,$22(a6)                                ; 0D3B4 estado
    tst.b   $8(a6)                                      ; 0D3BA numero_do_slot
    beq.b   loc_0D3C6                                   ; 0D3BE
    move.b  #$80,$c(a6)                                 ; 0D3C0 direcao(b7)/costas(b4)
loc_0D3C6:
    move.l  a0,$28(a6)                                  ; 0D3C6 script
    move.b  #$0,$71(a6)                                 ; 0D3CA
    move.b  #$78,$26(a6)                                ; 0D3D0 temporizador
    move.b  #$7f,$73(a6)                                ; 0D3D6 golpes_que_da
    move.b  #$7f,$72(a6)                                ; 0D3DC golpes_que_recebe
    move.b  #$6,$31(a5)                                 ; 0D3E2
    jsr     aloca_paleta.l                              ; 0D3E8 Procura ou carrega a paleta +$0B numa das linhas do hardware.
    bsr.b   ax_battler                                  ; 0D3EE Manipulador: golpe recebido, queda, controle e estado.
    moveq   #$16,d0                                     ; 0D3F0
    jsr     cria_arma.l                                 ; 0D3F2 Cria o objeto da arma no slot seguinte.
    jmp     sub_0C660.l                                 ; 0D3F8

* Manipulador: golpe recebido, queda, controle e estado.
ax_battler:
    tst.b   $ec9f.w                                     ; 0D3FE magia_em_curso
    beq.b   loc_0D412                                   ; 0D402
    cmpi.b  #$1,$ec9f.w                                 ; 0D404 magia_em_curso
    beq.b   loc_0D412                                   ; 0D40A
    jmp     desenha_base_centro.l                       ; 0D40C
loc_0D412:
    jsr     restaura_posicao.l                          ; 0D412 Volta a posicao base antes do deslocamento do script.
    bclr.b  #$7,$d(a6)                                  ; 0D418
    bclr.b  #$2,$0.w(a6)                                ; 0D41E flags
    beq.b   loc_0D450                                   ; 0D424
    lea.l   sub_0E880.l,a0                              ; 0D426
    cmpi.b  #$1,$1(a6)                                  ; 0D42C
    beq.b   loc_0D448                                   ; 0D432
    lea.l   sub_0F4CC.l,a0                              ; 0D434
    cmpi.b  #$2,$1(a6)                                  ; 0D43A
    beq.b   loc_0D448                                   ; 0D440
    lea.l   sub_1007A.l,a0                              ; 0D442
loc_0D448:
    jsr     (a0)                                        ; 0D448
    movea.l $2(a6),a0                                   ; 0D44A manipulador
    jmp     (a0)                                        ; 0D44E
loc_0D450:
    movea.w $38(a6),a5                                  ; 0D450 registro_de_ia
    tst.b   $79(a6)                                     ; 0D454 golpe_recebido
    beq.b   loc_0D470                                   ; 0D458
    lea.l   tabela_de_reacoes_ax(pc),a0                 ; 0D45A tabela_de_reacoes_ax
    moveq   #$0,d0                                      ; 0D45E
    move.b  $79(a6),d0                                  ; 0D460 golpe_recebido
    subq.w  #$1,d0                                      ; 0D464
    add.w   d0,d0                                       ; 0D466
    add.w   d0,d0                                       ; 0D468
    movea.l (a0,d0.w),a0                                ; 0D46A
    jsr     (a0)                                        ; 0D46E
loc_0D470:
    btst.b  #$3,$0.w(a6)                                ; 0D470 flags
    bne.b   loc_0D494                                   ; 0D476
    cmpi.b  #$13,$22(a6)                                ; 0D478 estado
    beq.b   loc_0D494                                   ; 0D47E
    cmpi.w  #$1500,$54(a6)                              ; 0D480 altura_do_chao
    bcs.b   loc_0D494                                   ; 0D486
    cmpi.w  #$1400,$18(a6)                              ; 0D488 y
    bcs.b   loc_0D494                                   ; 0D48E
    bsr.w   sub_0DDD6                                   ; 0D490
loc_0D494:
    move.b  $1e(a5),d6                                  ; 0D494
    move.b  $20(a5),d7                                  ; 0D498
    not.b   d7                                          ; 0D49C
    and.b   d6,d7                                       ; 0D49E
    lea.l   tabela_de_estados_ax(pc),a0                 ; 0D4A0 tabela_de_estados_ax
    moveq   #$0,d0                                      ; 0D4A4
    move.b  $22(a6),d0                                  ; 0D4A6 estado
    add.w   d0,d0                                       ; 0D4AA
    add.w   d0,d0                                       ; 0D4AC
    movea.l (a0,d0.w),a0                                ; 0D4AE
    jmp     (a0)                                        ; 0D4B2
loc_0D4B4:
    move.b  #$0,$22(a6)                                 ; 0D4B4 estado
    lea.l   script_0DFEA(pc),a0                         ; 0D4BA script_0DFEA
    move.l  a0,$28(a6)                                  ; 0D4BE script
    clr.b   $23(a6)                                     ; 0D4C2 passo_do_script
    move.b  #$1,$24(a6)                                 ; 0D4C6 duracao_do_passo
    moveq   #$0,d0                                      ; 0D4CC
    move.w  d0,$40(a6)                                  ; 0D4CE vel_x
    move.w  d0,$44(a6)                                  ; 0D4D2 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 0D4D6 vel_z
    move.w  d0,$4a(a6)                                  ; 0D4DA alvo_vel_z
    moveq   #$0,d6                                      ; 0D4DE
    moveq   #$0,d7                                      ; 0D4E0

ax_estado_00_parado:
    bsr.w   jogador_quer_magia                          ; 0D4E2 Botao de magia com frascos disponiveis.
    bcc.w   loc_0DA56                                   ; 0D4E6
    btst.b  #$1,d7                                      ; 0D4EA
    bne.w   loc_0D93C                                   ; 0D4EE
    btst.b  #$2,d7                                      ; 0D4F2
    beq.b   loc_0D502                                   ; 0D4F6
    btst.b  #$4,$58(a6)                                 ; 0D4F8 colisao
    bne.w   loc_0D74C                                   ; 0D4FE
loc_0D502:
    andi.w  #$f0,d6                                     ; 0D502
    bne.w   loc_0D50E                                   ; 0D506
    bra.w   loc_0DE4C                                   ; 0D50A
loc_0D50E:
    move.b  #$1,$22(a6)                                 ; 0D50E estado
    clr.b   $23(a6)                                     ; 0D514 passo_do_script
    move.b  #$4,$24(a6)                                 ; 0D518 duracao_do_passo

ax_estado_01_andando:
    bsr.w   jogador_quer_magia                          ; 0D51E Botao de magia com frascos disponiveis.
    bcc.w   loc_0DA56                                   ; 0D522
    tst.b   $2d(a5)                                     ; 0D526
    bne.w   loc_0D630                                   ; 0D52A
    btst.b  #$1,d7                                      ; 0D52E
    bne.w   loc_0D93C                                   ; 0D532
    btst.b  #$2,d7                                      ; 0D536
    beq.b   loc_0D546                                   ; 0D53A
    btst.b  #$4,$58(a6)                                 ; 0D53C colisao
    bne.w   loc_0D74C                                   ; 0D542
loc_0D546:
    move.w  #$80,d0                                     ; 0D546
    move.w  d0,$42(a6)                                  ; 0D54A acel_x
    move.w  d0,$48(a6)                                  ; 0D54E acel_z
    andi.w  #$f0,d6                                     ; 0D552
    bne.b   loc_0D58A                                   ; 0D556
    btst.b  #$6,$ec26.w                                 ; 0D558
    bne.b   loc_0D568                                   ; 0D55E
    subq.b  #$1,$25(a6)                                 ; 0D560
    beq.w   loc_0D4B4                                   ; 0D564
loc_0D568:
    moveq   #$0,d0                                      ; 0D568
    move.w  d0,$44(a6)                                  ; 0D56A alvo_vel_x
    move.w  d0,$4a(a6)                                  ; 0D56E alvo_vel_z
    tst.w   $40(a6)                                     ; 0D572 vel_x
    bne.w   loc_0DE4C                                   ; 0D576
    tst.w   $46(a6)                                     ; 0D57A vel_z
    bne.w   loc_0DE4C                                   ; 0D57E
    addq.b  #$1,$24(a6)                                 ; 0D582 duracao_do_passo
    bra.w   loc_0DE4C                                   ; 0D586
loc_0D58A:
    move.b  #$3c,$25(a6)                                ; 0D58A
    move.b  d6,d0                                       ; 0D590
    andi.b  #$c0,d0                                     ; 0D592
    beq.b   loc_0D5D0                                   ; 0D596
    move.b  d6,d0                                       ; 0D598
    andi.b  #$30,d0                                     ; 0D59A
    beq.b   loc_0D5F2                                   ; 0D59E
    move.w  #$5a,d0                                     ; 0D5A0
    move.w  d0,$42(a6)                                  ; 0D5A4 acel_x
    move.w  d0,$48(a6)                                  ; 0D5A8 acel_z
    move.w  #$fef0,$44(a6)                              ; 0D5AC alvo_vel_x
    move.w  #$110,$4a(a6)                               ; 0D5B2 alvo_vel_z
    bset.b  #$4,$c(a6)                                  ; 0D5B8 direcao(b7)/costas(b4)
    btst.b  #$4,d6                                      ; 0D5BE
    bne.b   loc_0D602                                   ; 0D5C2
    neg.w   $4a(a6)                                     ; 0D5C4 alvo_vel_z
    bclr.b  #$4,$c(a6)                                  ; 0D5C8 direcao(b7)/costas(b4)
    bra.b   loc_0D602                                   ; 0D5CE
loc_0D5D0:
    clr.w   $44(a6)                                     ; 0D5D0 alvo_vel_x
    move.w  #$180,$4a(a6)                               ; 0D5D4 alvo_vel_z
    bset.b  #$4,$c(a6)                                  ; 0D5DA direcao(b7)/costas(b4)
    btst.b  #$4,d6                                      ; 0D5E0
    bne.b   loc_0D618                                   ; 0D5E4
    neg.w   $4a(a6)                                     ; 0D5E6 alvo_vel_z
    bclr.b  #$4,$c(a6)                                  ; 0D5EA direcao(b7)/costas(b4)
    bra.b   loc_0D618                                   ; 0D5F0
loc_0D5F2:
    bset.b  #$4,$c(a6)                                  ; 0D5F2 direcao(b7)/costas(b4)
    clr.w   $4a(a6)                                     ; 0D5F8 alvo_vel_z
    move.w  #$fe80,$44(a6)                              ; 0D5FC alvo_vel_x
loc_0D602:
    bset.b  #$7,$c(a6)                                  ; 0D602 direcao(b7)/costas(b4)
    btst.b  #$7,d6                                      ; 0D608
    bne.b   loc_0D618                                   ; 0D60C
    neg.w   $44(a6)                                     ; 0D60E alvo_vel_x
    bclr.b  #$7,$c(a6)                                  ; 0D612 direcao(b7)/costas(b4)
loc_0D618:
    lea.l   script_0E03E(pc),a0                         ; 0D618 script_0E03E
    btst.b  #$4,$c(a6)                                  ; 0D61C direcao(b7)/costas(b4)
    bne.b   loc_0D628                                   ; 0D622
    lea.l   script_0E092(pc),a0                         ; 0D624 script_0E092
loc_0D628:
    move.l  a0,$28(a6)                                  ; 0D628 script
    bra.w   loc_0DE4C                                   ; 0D62C
loc_0D630:
    move.b  #$2,$22(a6)                                 ; 0D630 estado
    moveq   #$0,d0                                      ; 0D636
    move.w  d0,$46(a6)                                  ; 0D638 vel_z
    move.w  d0,$4a(a6)                                  ; 0D63C alvo_vel_z
    move.b  d0,$23(a6)                                  ; 0D640 passo_do_script
    move.b  #$1,$24(a6)                                 ; 0D644 duracao_do_passo
    lea.l   script_0E0E6(pc),a0                         ; 0D64A script_0E0E6
    move.l  a0,$28(a6)                                  ; 0D64E script

ax_estado_02_correndo:
    bsr.w   jogador_quer_magia                          ; 0D652 Botao de magia com frascos disponiveis.
    bcc.w   loc_0DA56                                   ; 0D656
    btst.b  #$1,d7                                      ; 0D65A
    bne.w   loc_0D6D2                                   ; 0D65E
    btst.b  #$2,d7                                      ; 0D662
    beq.b   loc_0D684                                   ; 0D666
    btst.b  #$4,$58(a6)                                 ; 0D668 colisao
    beq.b   loc_0D684                                   ; 0D66E
    move.w  #$100,d0                                    ; 0D670
    tst.w   $40(a6)                                     ; 0D674 vel_x
    bpl.b   loc_0D67C                                   ; 0D678
    neg.w   d0                                          ; 0D67A
loc_0D67C:
    move.w  d0,$40(a6)                                  ; 0D67C vel_x
    bra.w   loc_0D744                                   ; 0D680
loc_0D684:
    move.b  $58(a6),d0                                  ; 0D684 colisao
    andi.w  #$c0,d0                                     ; 0D688
    bne.w   loc_0D4B4                                   ; 0D68C
    andi.w  #$f0,d6                                     ; 0D690
    move.w  #$80,$42(a6)                                ; 0D694 acel_x
    cmpi.w  #$80,d6                                     ; 0D69A
    beq.b   loc_0D6C2                                   ; 0D69E
    cmpi.w  #$40,d6                                     ; 0D6A0
    beq.b   loc_0D6B2                                   ; 0D6A4
    lea.l   script_0E03E(pc),a0                         ; 0D6A6 script_0E03E
    move.l  a0,$28(a6)                                  ; 0D6AA script
    bra.w   loc_0D50E                                   ; 0D6AE
loc_0D6B2:
    bclr.b  #$7,$c(a6)                                  ; 0D6B2 direcao(b7)/costas(b4)
    move.w  #$400,$44(a6)                               ; 0D6B8 alvo_vel_x
    bra.w   loc_0DE4C                                   ; 0D6BE
loc_0D6C2:
    bset.b  #$7,$c(a6)                                  ; 0D6C2 direcao(b7)/costas(b4)
    move.w  #$fc00,$44(a6)                              ; 0D6C8 alvo_vel_x
    bra.w   loc_0DE4C                                   ; 0D6CE
loc_0D6D2:
    move.b  #$3,$22(a6)                                 ; 0D6D2 estado
    move.w  #$fd00,$4c(a6)                              ; 0D6D8 vel_y
    clr.b   $23(a6)                                     ; 0D6DE passo_do_script
    move.b  #$1,$24(a6)                                 ; 0D6E2 duracao_do_passo
    lea.l   script_0E580(pc),a0                         ; 0D6E8 script_0E580
    move.l  a0,$28(a6)                                  ; 0D6EC script
    bclr.b  #$4,$58(a6)                                 ; 0D6F0 colisao
    clr.b   $25(a6)                                     ; 0D6F6

ax_estado_03_ataque_correndo:
    btst.b  #$4,$58(a6)                                 ; 0D6FA colisao
    bne.b   loc_0D72C                                   ; 0D700
    tst.b   $25(a6)                                     ; 0D702
    bne.b   loc_0D720                                   ; 0D706
    move.b  $58(a6),d0                                  ; 0D708 colisao
    andi.w  #$c0,d0                                     ; 0D70C
    bne.b   loc_0D720                                   ; 0D710
    moveq   #$1,d5                                      ; 0D712
    move.l  a5,-(a7)                                    ; 0D714
    moveq   #$0,d0                                      ; 0D716
    movea.l (a7)+,a5                                    ; 0D718
    tst.b   d0                                          ; 0D71A
    beq.w   loc_0DE4C                                   ; 0D71C
loc_0D720:
    clr.w   $40(a6)                                     ; 0D720 vel_x
    clr.w   $44(a6)                                     ; 0D724 alvo_vel_x
    bra.w   loc_0DE4C                                   ; 0D728
loc_0D72C:
    move.b  #$80,d6                                     ; 0D72C
    moveq   #$0,d7                                      ; 0D730
    btst.b  #$7,$c(a6)                                  ; 0D732 direcao(b7)/costas(b4)
    bne.w   loc_0D50E                                   ; 0D738
    move.b  #$40,d6                                     ; 0D73C
    bra.w   loc_0D50E                                   ; 0D740
loc_0D744:
    move.b  #$5,$22(a6)                                 ; 0D744 estado
    bra.b   loc_0D752                                   ; 0D74A
loc_0D74C:
    move.b  #$4,$22(a6)                                 ; 0D74C estado
loc_0D752:
    lea.l   script_0E598(pc),a0                         ; 0D752 script_0E598
    move.l  a0,$28(a6)                                  ; 0D756 script
    move.b  #$7,$24(a6)                                 ; 0D75A duracao_do_passo
    moveq   #$0,d0                                      ; 0D760
    move.b  d0,$23(a6)                                  ; 0D762 passo_do_script
    move.w  d0,$40(a6)                                  ; 0D766 vel_x
    move.w  d0,$42(a6)                                  ; 0D76A acel_x
    move.w  d0,$44(a6)                                  ; 0D76E alvo_vel_x
    move.w  d0,$46(a6)                                  ; 0D772 vel_z
    move.w  d0,$48(a6)                                  ; 0D776 acel_z
    move.w  d0,$4a(a6)                                  ; 0D77A alvo_vel_z
    bclr.b  #$4,$58(a6)                                 ; 0D77E colisao

ax_estado_04_salto:
    cmpi.b  #$1,$23(a6)                                 ; 0D784 passo_do_script
    bcs.w   loc_0DE4C                                   ; 0D78A
    bne.b   loc_0D7DA                                   ; 0D78E
    cmpi.b  #$1,$24(a6)                                 ; 0D790 duracao_do_passo
    bne.w   loc_0DE4C                                   ; 0D796
    move.w  #$fa00,d0                                   ; 0D79A
    cmpi.b  #$4,$22(a6)                                 ; 0D79E estado
    beq.b   loc_0D7AA                                   ; 0D7A4
    move.w  #$f800,d0                                   ; 0D7A6
loc_0D7AA:
    move.w  d0,$4c(a6)                                  ; 0D7AA vel_y
    andi.w  #$c0,d6                                     ; 0D7AE
    beq.w   loc_0DE4C                                   ; 0D7B2
    move.w  #$ff00,d1                                   ; 0D7B6
    bset.b  #$7,$c(a6)                                  ; 0D7BA direcao(b7)/costas(b4)
    btst.b  #$7,d6                                      ; 0D7C0
    bne.b   loc_0D7CE                                   ; 0D7C4
    bclr.b  #$7,$c(a6)                                  ; 0D7C6 direcao(b7)/costas(b4)
    neg.w   d1                                          ; 0D7CC
loc_0D7CE:
    move.w  d1,$40(a6)                                  ; 0D7CE vel_x
    move.w  d1,$44(a6)                                  ; 0D7D2 alvo_vel_x
    bra.w   loc_0DE4C                                   ; 0D7D6
loc_0D7DA:
    btst.b  #$4,$58(a6)                                 ; 0D7DA colisao
    bne.b   loc_0D834                                   ; 0D7E0
    move.b  #$ff,$24(a6)                                ; 0D7E2 duracao_do_passo
    move.b  #$2,$23(a6)                                 ; 0D7E8 passo_do_script
    tst.b   $4c(a6)                                     ; 0D7EE vel_y
    bmi.b   loc_0D7FA                                   ; 0D7F2
    move.b  #$3,$23(a6)                                 ; 0D7F4 passo_do_script
loc_0D7FA:
    btst.b  #$1,d7                                      ; 0D7FA
    bne.w   loc_0D872                                   ; 0D7FE
loc_0D802:
    clr.w   $44(a6)                                     ; 0D802 alvo_vel_x
    move.w  #$10,$42(a6)                                ; 0D806 acel_x
    andi.w  #$c0,d6                                     ; 0D80C
    beq.w   loc_0DE4C                                   ; 0D810
    move.w  #$ff00,d1                                   ; 0D814
    bset.b  #$7,$c(a6)                                  ; 0D818 direcao(b7)/costas(b4)
    btst.b  #$7,d6                                      ; 0D81E
    bne.b   loc_0D82C                                   ; 0D822
    bclr.b  #$7,$c(a6)                                  ; 0D824 direcao(b7)/costas(b4)
    neg.w   d1                                          ; 0D82A
loc_0D82C:
    move.w  d1,$44(a6)                                  ; 0D82C alvo_vel_x
    bra.w   loc_0DE4C                                   ; 0D830
loc_0D834:
    cmpi.b  #$4,$23(a6)                                 ; 0D834 passo_do_script
    beq.b   loc_0D864                                   ; 0D83A
loc_0D83C:
    move.b  #$4,$22(a6)                                 ; 0D83C estado
    lea.l   script_0E598(pc),a0                         ; 0D842 script_0E598
    move.l  a0,$28(a6)                                  ; 0D846 script
    move.b  #$4,$23(a6)                                 ; 0D84A passo_do_script
    move.b  #$7,$24(a6)                                 ; 0D850 duracao_do_passo
    moveq   #$0,d0                                      ; 0D856
    move.w  d0,$40(a6)                                  ; 0D858 vel_x
    move.w  d0,$42(a6)                                  ; 0D85C acel_x
    move.w  d0,$44(a6)                                  ; 0D860 alvo_vel_x
loc_0D864:
    cmpi.b  #$1,$24(a6)                                 ; 0D864 duracao_do_passo
    beq.w   loc_0D4B4                                   ; 0D86A
    bra.w   loc_0DE4C                                   ; 0D86E
loc_0D872:
    moveq   #-$70,d0                                    ; 0D872
    jsr     toca_som.l                                  ; 0D874 Poe o comando D0 na fila $EC40.
    move.b  #$1d,$22(a6)                                ; 0D87A estado
    lea.l   script_0E5E0(pc),a0                         ; 0D880 script_0E5E0
    move.l  a0,$28(a6)                                  ; 0D884 script
    move.b  #$1,$24(a6)                                 ; 0D888 duracao_do_passo
    moveq   #$0,d0                                      ; 0D88E
    move.b  d0,$25(a6)                                  ; 0D890
    cmpi.b  #$2,$23(a6)                                 ; 0D894 passo_do_script
    beq.b   loc_0D89E                                   ; 0D89A
    moveq   #$1,d0                                      ; 0D89C
loc_0D89E:
    move.b  d0,$23(a6)                                  ; 0D89E passo_do_script

ax_estado_29_ataque_no_salto:
    btst.b  #$1,d6                                      ; 0D8A2
    bne.b   loc_0D8AE                                   ; 0D8A6
    move.b  #$1,$25(a6)                                 ; 0D8A8
loc_0D8AE:
    btst.b  #$4,$58(a6)                                 ; 0D8AE colisao
    bne.w   loc_0D83C                                   ; 0D8B4
    tst.b   $23(a6)                                     ; 0D8B8 passo_do_script
    bne.w   loc_0DE4C                                   ; 0D8BC
    cmpi.b  #$2,$24(a6)                                 ; 0D8C0 duracao_do_passo
    bne.w   loc_0DE4C                                   ; 0D8C6
    tst.b   $25(a6)                                     ; 0D8CA
    bne.b   loc_0D8DE                                   ; 0D8CE
    move.w  $54(a6),d0                                  ; 0D8D0 altura_do_chao
    sub.w   $18(a6),d0                                  ; 0D8D4 y
    cmpi.w  #$50,d0                                     ; 0D8D8
    bcc.b   loc_0D8F0                                   ; 0D8DC
loc_0D8DE:
    move.b  #$4,$22(a6)                                 ; 0D8DE estado
    lea.l   script_0E598(pc),a0                         ; 0D8E4 script_0E598
    move.l  a0,$28(a6)                                  ; 0D8E8 script
    bra.w   loc_0D7DA                                   ; 0D8EC
loc_0D8F0:
    move.b  #$1e,$22(a6)                                ; 0D8F0 estado
    lea.l   script_0E61A(pc),a0                         ; 0D8F6 script_0E61A
    move.l  a0,$28(a6)                                  ; 0D8FA script
    clr.b   $23(a6)                                     ; 0D8FE passo_do_script
    move.b  #$1,$24(a6)                                 ; 0D902 duracao_do_passo

ax_estado_30_ataque_descendente:
    btst.b  #$4,$58(a6)                                 ; 0D908 colisao
    bne.w   loc_0D83C                                   ; 0D90E
    bra.w   loc_0D802                                   ; 0D912

* Botao de magia com frascos disponiveis.
jogador_quer_magia:
    btst.b  #$0,d7                                      ; 0D916
    beq.b   loc_0D936                                   ; 0D91A
    btst.b  #$4,$58(a6)                                 ; 0D91C colisao
    beq.b   loc_0D936                                   ; 0D922
    tst.b   $30(a5)                                     ; 0D924
    beq.b   loc_0D936                                   ; 0D928
    tst.b   $ec9f.w                                     ; 0D92A magia_em_curso
    bne.b   loc_0D936                                   ; 0D92E
    jmp     magia_ax.l                                  ; 0D930
loc_0D936:
    move.w  #$1,ccr                                     ; 0D936
    rts                                                 ; 0D93A
loc_0D93C:
    andi.w  #$6,d7                                      ; 0D93C
    cmpi.b  #$6,d7                                      ; 0D940
    beq.w   loc_0D9CE                                   ; 0D944
    lea.l   tabela_de_alcance_dos_golpes_ax(pc),a1      ; 0D948 tabela_de_alcance_dos_golpes_ax
    jsr     jogador_escolhe_ataque.l                    ; 0D94C Jogador: testa os inimigos e escolhe o golpe conforme distancia e estado do alvo.
    lea.l   tabela_de_golpes_ax(pc),a0                  ; 0D952 tabela_de_golpes_ax
    add.w   d3,d3                                       ; 0D956
    add.w   d3,d3                                       ; 0D958
    movea.l (a0,d3.w),a0                                ; 0D95A
    jmp     (a0)                                        ; 0D95E

ax_golpe_0:
    move.b  #$90,$3e(a6)                                ; 0D960 som_do_golpe
    cmpi.b  #$15,$22(a6)                                ; 0D966 estado
    beq.b   ax_golpe_1                                  ; 0D96C
    move.b  #$14,$22(a6)                                ; 0D96E estado
    lea.l   script_0E13A(pc),a0                         ; 0D974 script_0E13A
    bra.b   loc_0D9E4                                   ; 0D978

ax_golpe_1:
    move.b  #$16,$22(a6)                                ; 0D97A estado
    lea.l   script_0E25E(pc),a0                         ; 0D980 script_0E25E
    bra.b   loc_0D9E4                                   ; 0D984

ax_golpe_2:
    move.b  #$17,$22(a6)                                ; 0D986 estado
    lea.l   script_0E2D8(pc),a0                         ; 0D98C script_0E2D8
    bra.b   loc_0D9E4                                   ; 0D990

ax_golpe_3:
    move.b  #$18,$22(a6)                                ; 0D992 estado
    lea.l   script_0E338(pc),a0                         ; 0D998 script_0E338
    bra.b   loc_0D9E4                                   ; 0D99C

ax_golpe_4:
    move.b  #$90,$3e(a6)                                ; 0D99E som_do_golpe
    move.b  #$19,$22(a6)                                ; 0D9A4 estado
    lea.l   script_0E38C(pc),a0                         ; 0D9AA script_0E38C
    bra.b   loc_0D9E4                                   ; 0D9AE

ax_golpe_5:
    move.b  #$1a,$22(a6)                                ; 0D9B0 estado
    lea.l   script_0E416(pc),a0                         ; 0D9B6 script_0E416
    bra.b   loc_0D9E4                                   ; 0D9BA

ax_golpe_6:
    move.b  #$1b,$22(a6)                                ; 0D9BC estado
    bset.b  #$7,$d(a6)                                  ; 0D9C2
    lea.l   script_0E482(pc),a0                         ; 0D9C8 script_0E482
    bra.b   loc_0D9E4                                   ; 0D9CC
loc_0D9CE:
    move.b  #$be,$3e(a6)                                ; 0D9CE som_do_golpe
    move.b  #$1c,$22(a6)                                ; 0D9D4 estado
    bchg.b  #$7,$c(a6)                                  ; 0D9DA direcao(b7)/costas(b4)
    lea.l   script_0E4D6(pc),a0                         ; 0D9E0 script_0E4D6
loc_0D9E4:
    move.l  a0,$28(a6)                                  ; 0D9E4 script
    move.b  #$1,$24(a6)                                 ; 0D9E8 duracao_do_passo
    moveq   #$0,d0                                      ; 0D9EE
    move.b  d0,$23(a6)                                  ; 0D9F0 passo_do_script
    move.w  d0,$40(a6)                                  ; 0D9F4 vel_x
    move.w  d0,$42(a6)                                  ; 0D9F8 acel_x
    move.w  d0,$44(a6)                                  ; 0D9FC alvo_vel_x
    move.w  d0,$46(a6)                                  ; 0DA00 vel_z
    move.w  d0,$48(a6)                                  ; 0DA04 acel_z
    move.w  d0,$4a(a6)                                  ; 0DA08 alvo_vel_z
    bra.b   ax_estado_20_golpe_1                        ; 0DA0C

ax_estado_27_arremesso:
    bset.b  #$7,$d(a6)                                  ; 0DA0E

ax_estado_20_golpe_1:
    tst.b   $23(a6)                                     ; 0DA14 passo_do_script
    bne.w   loc_0DE4C                                   ; 0DA18
    cmpi.b  #$2,$24(a6)                                 ; 0DA1C duracao_do_passo
    bcs.w   loc_0DE4C                                   ; 0DA22
    beq.w   loc_0D4B4                                   ; 0DA26
    bsr.w   jogador_quer_magia                          ; 0DA2A Botao de magia com frascos disponiveis.
    bcc.w   loc_0DA56                                   ; 0DA2E
    btst.b  #$1,d7                                      ; 0DA32
    bne.w   loc_0D93C                                   ; 0DA36
    btst.b  #$2,d7                                      ; 0DA3A
    beq.b   loc_0DA4A                                   ; 0DA3E
    btst.b  #$4,$58(a6)                                 ; 0DA40 colisao
    bne.w   loc_0D74C                                   ; 0DA46
loc_0DA4A:
    andi.w  #$f0,d6                                     ; 0DA4A
    bne.w   loc_0D50E                                   ; 0DA4E
    bra.w   loc_0DE4C                                   ; 0DA52
loc_0DA56:
    move.b  #$1,$ec9f.w                                 ; 0DA56 magia_em_curso
    move.b  $ed09.w,$eca1.w                             ; 0DA5C
    move.b  #$1f,$22(a6)                                ; 0DA62 estado
    lea.l   script_0E002(pc),a0                         ; 0DA68 script_0E002
    bra.w   loc_0D9E4                                   ; 0DA6C

ax_estado_31_lancando_magia:
    tst.b   $ec9f.w                                     ; 0DA70 magia_em_curso
    bne.w   loc_0DE4C                                   ; 0DA74
    clr.b   $30(a5)                                     ; 0DA78
    bra.w   loc_0D4B4                                   ; 0DA7C

ax_reacao_00:
    btst.b  #$4,$58(a6)                                 ; 0DA80 colisao
    beq.w   ax_reacao_04                                ; 0DA86
    moveq   #-$6f,d0                                    ; 0DA8A
    tst.b   $7b(a6)                                     ; 0DA8C vulnerabilidade
    bne.b   ax_reacao_01                                ; 0DA90
    move.b  #$6,$22(a6)                                 ; 0DA92 estado
    lea.l   script_0E634(pc),a0                         ; 0DA98 script_0E634
    bra.b   loc_0DAE0                                   ; 0DA9C

ax_reacao_01:
    moveq   #-$6f,d0                                    ; 0DA9E
    move.b  #$2,$79(a6)                                 ; 0DAA0 golpe_recebido
    move.b  #$7,$22(a6)                                 ; 0DAA6 estado
    lea.l   script_0E664(pc),a0                         ; 0DAAC script_0E664
    bra.b   loc_0DAE0                                   ; 0DAB0

ax_reacao_02:
    btst.b  #$4,$58(a6)                                 ; 0DAB2 colisao
    beq.w   ax_reacao_04                                ; 0DAB8
    moveq   #-$6c,d0                                    ; 0DABC
    move.b  #$8,$22(a6)                                 ; 0DABE estado
    lea.l   script_0E694(pc),a0                         ; 0DAC4 script_0E694
    bra.b   loc_0DAE0                                   ; 0DAC8

ax_reacao_03:
    btst.b  #$4,$58(a6)                                 ; 0DACA colisao
    beq.w   ax_reacao_04                                ; 0DAD0
    moveq   #-$6c,d0                                    ; 0DAD4
    move.b  #$9,$22(a6)                                 ; 0DAD6 estado
    lea.l   script_0E694(pc),a0                         ; 0DADC script_0E694
loc_0DAE0:
    move.b  $79(a6),$7b(a6)                             ; 0DAE0 golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                     ; 0DAE6 golpe_recebido
    move.l  a0,$28(a6)                                  ; 0DAEA script
    jsr     toca_som.l                                  ; 0DAEE Poe o comando D0 na fila $EC40.
    clr.b   $23(a6)                                     ; 0DAF4 passo_do_script
    move.b  #$1,$24(a6)                                 ; 0DAF8 duracao_do_passo
    moveq   #$0,d0                                      ; 0DAFE
    move.w  d0,$40(a6)                                  ; 0DB00 vel_x
    move.w  d0,$44(a6)                                  ; 0DB04 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 0DB08 vel_z
    move.w  d0,$4a(a6)                                  ; 0DB0C alvo_vel_z
    move.b  $7a(a6),d0                                  ; 0DB10
    jmp     desconta_energia.l                          ; 0DB14

ax_estado_06_atingido_1:
    tst.b   $23(a6)                                     ; 0DB1A passo_do_script
    bne.w   loc_0DE4C                                   ; 0DB1E
    cmpi.b  #$2,$24(a6)                                 ; 0DB22 duracao_do_passo
    bne.w   loc_0DE4C                                   ; 0DB28
    clr.b   $7b(a6)                                     ; 0DB2C vulnerabilidade
    bra.w   loc_0D4B4                                   ; 0DB30

ax_reacao_04:
    move.b  #$ff,$79(a6)                                ; 0DB34 golpe_recebido
    move.b  #$a,$22(a6)                                 ; 0DB3A estado
    lea.l   script_0E6B8(pc),a0                         ; 0DB40 script_0E6B8
    bra.b   loc_0DB56                                   ; 0DB44
    move.b  #$ff,$79(a6)                                ; 0DB46 golpe_recebido
    move.b  #$b,$22(a6)                                 ; 0DB4C estado
    lea.l   script_0E6B8(pc),a0                         ; 0DB52 script_0E6B8
loc_0DB56:
    move.b  $79(a6),$7b(a6)                             ; 0DB56 golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                     ; 0DB5C golpe_recebido
    move.l  a0,$28(a6)                                  ; 0DB60 script
    clr.b   $23(a6)                                     ; 0DB64 passo_do_script
    move.b  #$1,$24(a6)                                 ; 0DB68 duracao_do_passo
    moveq   #$0,d0                                      ; 0DB6E
    move.w  d0,$46(a6)                                  ; 0DB70 vel_z
    move.w  d0,$4a(a6)                                  ; 0DB74 alvo_vel_z
    move.w  #$fe80,d1                                   ; 0DB78
    btst.b  #$7,$c(a6)                                  ; 0DB7C direcao(b7)/costas(b4)
    beq.b   loc_0DB86                                   ; 0DB82
    neg.w   d1                                          ; 0DB84
loc_0DB86:
    move.w  #$fc00,$4c(a6)                              ; 0DB86 vel_y
    move.w  d1,$40(a6)                                  ; 0DB8C vel_x
    move.w  d1,$44(a6)                                  ; 0DB90 alvo_vel_x
    bclr.b  #$4,$58(a6)                                 ; 0DB94 colisao
    move.b  $7a(a6),d0                                  ; 0DB9A
    jsr     desconta_energia.l                          ; 0DB9E Desconta D0 da energia +$70.
    moveq   #-$6b,d0                                    ; 0DBA4
    tst.b   $70(a6)                                     ; 0DBA6 energia
    bne.b   loc_0DBAE                                   ; 0DBAA
    moveq   #$4c,d0                                     ; 0DBAC
loc_0DBAE:
    jmp     toca_som.l                                  ; 0DBAE

ax_estado_10_derrubado_1:
    btst.b  #$4,$58(a6)                                 ; 0DBB4 colisao
    bne.w   loc_0DD54                                   ; 0DBBA
    bra.w   loc_0DE4C                                   ; 0DBBE

ax_reacao_11:
    btst.b  #$4,$58(a6)                                 ; 0DBC2 colisao
    beq.w   ax_reacao_04                                ; 0DBC8
    moveq   #-$5f,d0                                    ; 0DBCC
    move.b  #$ff,$79(a6)                                ; 0DBCE golpe_recebido
    move.b  #$11,$22(a6)                                ; 0DBD4 estado
    lea.l   script_0E7C0(pc),a0                         ; 0DBDA script_0E7C0
    bra.w   loc_0DAE0                                   ; 0DBDE

ax_estado_17_atingido_por_magia:
    tst.b   $23(a6)                                     ; 0DBE2 passo_do_script
    bne.w   loc_0DE4C                                   ; 0DBE6
    cmpi.b  #$2,$24(a6)                                 ; 0DBEA duracao_do_passo
    bne.w   loc_0DE4C                                   ; 0DBF0
    move.b  #$a,$22(a6)                                 ; 0DBF4 estado
    lea.l   script_0E7DC(pc),a0                         ; 0DBFA script_0E7DC
    move.l  a0,$28(a6)                                  ; 0DBFE script
    clr.b   $23(a6)                                     ; 0DC02 passo_do_script
    move.b  #$1,$24(a6)                                 ; 0DC06 duracao_do_passo
    move.w  #$ff00,$4c(a6)                              ; 0DC0C vel_y
    bclr.b  #$4,$58(a6)                                 ; 0DC12 colisao
    clr.w   $1a(a6)                                     ; 0DC18
    rts                                                 ; 0DC1C

ax_reacao_06:
    move.b  #$ff,$7b(a6)                                ; 0DC1E vulnerabilidade
    clr.b   $79(a6)                                     ; 0DC24 golpe_recebido
    move.b  #$c,$22(a6)                                 ; 0DC28 estado
    lea.l   script_0E700(pc),a0                         ; 0DC2E script_0E700
    move.l  a0,$28(a6)                                  ; 0DC32 script
    clr.b   $23(a6)                                     ; 0DC36 passo_do_script
    move.b  #$d,$24(a6)                                 ; 0DC3A duracao_do_passo
    moveq   #$0,d0                                      ; 0DC40
    move.w  d0,$40(a6)                                  ; 0DC42 vel_x
    move.w  d0,$44(a6)                                  ; 0DC46 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 0DC4A vel_z
    move.w  d0,$4a(a6)                                  ; 0DC4E alvo_vel_z
    rts                                                 ; 0DC52

ax_estado_12_agarrado_e_arremessado:
    cmpi.b  #$4,$23(a6)                                 ; 0DC54 passo_do_script
    beq.b   loc_0DC8C                                   ; 0DC5A
    bcs.w   loc_0DE4C                                   ; 0DC5C
    btst.b  #$4,$58(a6)                                 ; 0DC60 colisao
    beq.w   loc_0DE4C                                   ; 0DC66
    moveq   #$4,d0                                      ; 0DC6A
    jsr     desconta_energia.l                          ; 0DC6C Desconta D0 da energia +$70.
    bchg.b  #$7,$c(a6)                                  ; 0DC72 direcao(b7)/costas(b4)
    tst.b   $70(a6)                                     ; 0DC78 energia
    bne.w   loc_0DD54                                   ; 0DC7C
    moveq   #$4c,d0                                     ; 0DC80
    jsr     toca_som.l                                  ; 0DC82 Poe o comando D0 na fila $EC40.
    bra.w   loc_0DD54                                   ; 0DC88
loc_0DC8C:
    move.w  #$ffc0,d0                                   ; 0DC8C
    move.w  #$fd00,d1                                   ; 0DC90
    btst.b  #$7,$c(a6)                                  ; 0DC94 direcao(b7)/costas(b4)
    beq.b   loc_0DCA0                                   ; 0DC9A
    neg.w   d0                                          ; 0DC9C
    neg.w   d1                                          ; 0DC9E
loc_0DCA0:
    add.w   d0,$10(a6)                                  ; 0DCA0 x
    subi.w  #$30,$18(a6)                                ; 0DCA4 y
    move.w  #$fe00,$4c(a6)                              ; 0DCAA vel_y
    move.w  d1,$40(a6)                                  ; 0DCB0 vel_x
    move.w  d1,$44(a6)                                  ; 0DCB4 alvo_vel_x
    bra.w   loc_0DE4C                                   ; 0DCB8

ax_reacao_09:
    move.b  #$ff,$7b(a6)                                ; 0DCBC vulnerabilidade
    clr.b   $79(a6)                                     ; 0DCC2 golpe_recebido
    move.b  #$f,$22(a6)                                 ; 0DCC6 estado
    lea.l   script_0E760(pc),a0                         ; 0DCCC script_0E760
    move.l  a0,$28(a6)                                  ; 0DCD0 script
    clr.b   $23(a6)                                     ; 0DCD4 passo_do_script
    move.b  #$7,$24(a6)                                 ; 0DCD8 duracao_do_passo
    moveq   #$0,d0                                      ; 0DCDE
    move.w  d0,$40(a6)                                  ; 0DCE0 vel_x
    move.w  d0,$44(a6)                                  ; 0DCE4 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 0DCE8 vel_z
    move.w  d0,$4a(a6)                                  ; 0DCEC alvo_vel_z
    rts                                                 ; 0DCF0

ax_estado_15_arremessado_pelo_gigante:
    cmpi.b  #$3,$23(a6)                                 ; 0DCF2 passo_do_script
    beq.b   loc_0DD24                                   ; 0DCF8
    bcs.w   loc_0DE4C                                   ; 0DCFA
    btst.b  #$4,$58(a6)                                 ; 0DCFE colisao
    beq.w   loc_0DE4C                                   ; 0DD04
    moveq   #$10,d0                                     ; 0DD08
    jsr     desconta_energia.l                          ; 0DD0A Desconta D0 da energia +$70.
    tst.b   $70(a6)                                     ; 0DD10 energia
    bne.w   loc_0DD54                                   ; 0DD14
    moveq   #$4c,d0                                     ; 0DD18
    jsr     toca_som.l                                  ; 0DD1A Poe o comando D0 na fila $EC40.
    bra.w   loc_0DD54                                   ; 0DD20
loc_0DD24:
    move.w  #$ffe8,d0                                   ; 0DD24
    move.w  #$ff80,d1                                   ; 0DD28
    btst.b  #$7,$c(a6)                                  ; 0DD2C direcao(b7)/costas(b4)
    beq.b   loc_0DD38                                   ; 0DD32
    neg.w   d0                                          ; 0DD34
    neg.w   d1                                          ; 0DD36
loc_0DD38:
    add.w   d0,$10(a6)                                  ; 0DD38 x
    subi.w  #$68,$18(a6)                                ; 0DD3C y
    move.w  #$fc00,$4c(a6)                              ; 0DD42 vel_y
    move.w  d1,$40(a6)                                  ; 0DD48 vel_x
    move.w  d1,$44(a6)                                  ; 0DD4C alvo_vel_x
    bra.w   loc_0DE4C                                   ; 0DD50
loc_0DD54:
    move.b  #$1,$eca5.w                                 ; 0DD54
    tst.b   $70(a6)                                     ; 0DD5A energia
    beq.w   sub_0DDD6                                   ; 0DD5E
    move.b  #$ff,$7b(a6)                                ; 0DD62 vulnerabilidade
    clr.b   $79(a6)                                     ; 0DD68 golpe_recebido
    move.b  #$12,$22(a6)                                ; 0DD6C estado
    lea.l   script_0E80C(pc),a0                         ; 0DD72 script_0E80C
    move.l  a0,$28(a6)                                  ; 0DD76 script
    clr.b   $23(a6)                                     ; 0DD7A passo_do_script
    move.b  #$1,$24(a6)                                 ; 0DD7E duracao_do_passo
    moveq   #$0,d0                                      ; 0DD84
    move.w  d0,$40(a6)                                  ; 0DD86 vel_x
    move.w  d0,$44(a6)                                  ; 0DD8A alvo_vel_x
    move.w  d0,$46(a6)                                  ; 0DD8E vel_z
    move.w  d0,$4a(a6)                                  ; 0DD92 alvo_vel_z
    moveq   #-$69,d0                                    ; 0DD96
    jmp     toca_som.l                                  ; 0DD98

ax_estado_18_levantando:
    tst.b   $23(a6)                                     ; 0DD9E passo_do_script
    bne.w   loc_0DE4C                                   ; 0DDA2
    cmpi.b  #$2,$24(a6)                                 ; 0DDA6 duracao_do_passo
    bne.w   loc_0DE4C                                   ; 0DDAC
    move.b  #$78,$26(a6)                                ; 0DDB0 temporizador
    clr.b   $7b(a6)                                     ; 0DDB6 vulnerabilidade
    bra.w   loc_0D4B4                                   ; 0DDBA

ax_estado_32_dormindo_no_bonus:
    cmpi.b  #$5a,$ecc0.w                                ; 0DDBE bonus_dos_gnomos
    bcc.b   ax_estado_18_levantando                     ; 0DDC4
    move.b  #$1,$23(a6)                                 ; 0DDC6 passo_do_script
    move.b  #$2,$24(a6)                                 ; 0DDCC duracao_do_passo
    bra.w   loc_0DE4C                                   ; 0DDD2

sub_0DDD6:
    jsr     sub_0A824.l                                 ; 0DDD6
    clr.b   $70(a6)                                     ; 0DDDC energia
    move.b  #$ff,$7b(a6)                                ; 0DDE0 vulnerabilidade
    clr.b   $79(a6)                                     ; 0DDE6 golpe_recebido
    move.b  #$13,$22(a6)                                ; 0DDEA estado
    lea.l   script_0E83C(pc),a0                         ; 0DDF0 script_0E83C
    move.l  a0,$28(a6)                                  ; 0DDF4 script
    clr.b   $23(a6)                                     ; 0DDF8 passo_do_script
    move.b  #$1,$24(a6)                                 ; 0DDFC duracao_do_passo
    moveq   #$0,d0                                      ; 0DE02
    move.w  d0,$40(a6)                                  ; 0DE04 vel_x
    move.w  d0,$44(a6)                                  ; 0DE08 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 0DE0C vel_z
    move.w  d0,$4a(a6)                                  ; 0DE10 alvo_vel_z
    moveq   #-$69,d0                                    ; 0DE14
    jmp     toca_som.l                                  ; 0DE16

ax_estado_19_morrendo:
    tst.b   $23(a6)                                     ; 0DE1C passo_do_script
    bne.w   loc_0DE4C                                   ; 0DE20
    cmpi.b  #$2,$24(a6)                                 ; 0DE24 duracao_do_passo
    bne.w   loc_0DE4C                                   ; 0DE2A
    jsr     libera_paleta.l                             ; 0DE2E Libera a linha de paleta do objeto.
    clr.b   $7b(a6)                                     ; 0DE34 vulnerabilidade
    movea.w $1c(a5),a0                                  ; 0DE38
    bset.b  #$5,(a0)                                    ; 0DE3C
    jsr     oculta_sprite.l                             ; 0DE40 Marca o registro de sprite como escondido.
    clr.w   $0.w(a6)                                    ; 0DE46 flags
    rts                                                 ; 0DE4A
loc_0DE4C:
    jsr     acelera_x.l                                 ; 0DE4C Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z.l                                 ; 0DE52 Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade.l                                 ; 0DE58 Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao.l                           ; 0DE5E Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     sub_0AF7A.l                                 ; 0DE64
    jsr     colisao_cenario.l                           ; 0DE6A Compara com o mapa de alturas.
    jsr     script_com_caixa_salvando.l                 ; 0DE70 Salva a posicao base e cai em $BD66.
    jsr     toca_som_do_golpe.l                         ; 0DE76 Toca +$3E no segundo passo do script.
    tst.b   $26(a6)                                     ; 0DE7C temporizador
    beq.b   loc_0DE8A                                   ; 0DE80
    subq.b  #$1,$26(a6)                                 ; 0DE82 temporizador
    clr.l   $6c(a6)                                     ; 0DE86
loc_0DE8A:
    cmpi.b  #$1b,$22(a6)                                ; 0DE8A estado
    beq.b   loc_0DEB4                                   ; 0DE90
    jsr     aplica_golpe.l                              ; 0DE92 Colisao golpe contra corpo; escreve +$79 no alvo.
    tst.b   d0                                          ; 0DE98
    beq.b   loc_0DEC2                                   ; 0DE9A
    cmpi.b  #$14,$22(a6)                                ; 0DE9C estado
    bne.b   loc_0DEB4                                   ; 0DEA2
    move.b  #$15,$22(a6)                                ; 0DEA4 estado
    lea.l   script_0E1E4(pc),a0                         ; 0DEAA script_0E1E4
    move.l  a0,$28(a6)                                  ; 0DEAE script
    bra.b   loc_0DEC2                                   ; 0DEB2
loc_0DEB4:
    cmpi.b  #$3,$22(a6)                                 ; 0DEB4 estado
    bne.b   loc_0DEC2                                   ; 0DEBA
    move.b  #$1,$25(a6)                                 ; 0DEBC
loc_0DEC2:
    cmpi.b  #$13,$22(a6)                                ; 0DEC2 estado
    bne.b   loc_0DED8                                   ; 0DEC8
    btst.b  #$2,$24(a6)                                 ; 0DECA duracao_do_passo
    beq.b   loc_0DED8                                   ; 0DED0
    jmp     oculta_sprite.l                             ; 0DED2
loc_0DED8:
    jmp     desenha_base_centro.l                       ; 0DED8
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 0DEDE
    dc.w    $4E71,$4E71,$4E71,$4E71                     ; 0DEEE
tabela_de_estados_ax:
    dc.l    ax_estado_00_parado
    dc.l    ax_estado_01_andando
    dc.l    ax_estado_02_correndo
    dc.l    ax_estado_03_ataque_correndo
    dc.l    ax_estado_04_salto
    dc.l    ax_estado_04_salto
    dc.l    ax_estado_06_atingido_1
    dc.l    ax_estado_06_atingido_1
    dc.l    ax_estado_06_atingido_1
    dc.l    ax_estado_06_atingido_1
    dc.l    ax_estado_10_derrubado_1
    dc.l    ax_estado_10_derrubado_1
    dc.l    ax_estado_12_agarrado_e_arremessado
    dc.l    ax_estado_12_agarrado_e_arremessado
    dc.l    ax_estado_12_agarrado_e_arremessado
    dc.l    ax_estado_15_arremessado_pelo_gigante
    dc.l    ax_estado_12_agarrado_e_arremessado
    dc.l    ax_estado_17_atingido_por_magia
    dc.l    ax_estado_18_levantando
    dc.l    ax_estado_19_morrendo
    dc.l    ax_estado_20_golpe_1
    dc.l    ax_estado_20_golpe_1
    dc.l    ax_estado_20_golpe_1
    dc.l    ax_estado_20_golpe_1
    dc.l    ax_estado_20_golpe_1
    dc.l    ax_estado_20_golpe_1
    dc.l    ax_estado_20_golpe_1
    dc.l    ax_estado_27_arremesso
    dc.l    ax_estado_20_golpe_1
    dc.l    ax_estado_29_ataque_no_salto
    dc.l    ax_estado_30_ataque_descendente
    dc.l    ax_estado_31_lancando_magia
    dc.l    ax_estado_32_dormindo_no_bonus
tabela_de_reacoes_ax:
    dc.l    ax_reacao_00
    dc.l    ax_reacao_01
    dc.l    ax_reacao_02
    dc.l    ax_reacao_03
    dc.l    ax_reacao_04
    dc.l    ax_reacao_04
    dc.l    ax_reacao_06
    dc.l    ax_reacao_06
    dc.l    ax_reacao_06
    dc.l    ax_reacao_09
    dc.l    ax_reacao_06
    dc.l    ax_reacao_11
tabela_de_alcance_dos_golpes_ax:
    dc.w    $0000,$E13A,$0000,$E25E,$0000,$E2D8,$0000,$E338; 0DFAA
    dc.w    $0000,$E38C,$0000,$E416,$0000,$E482         ; 0DFBA
tabela_de_golpes_ax:
    dc.l    ax_golpe_0
    dc.l    ax_golpe_1
    dc.l    ax_golpe_2
    dc.l    ax_golpe_3
    dc.l    ax_golpe_4
    dc.l    ax_golpe_5
    dc.l    ax_golpe_6
    dc.w    $0000,$00FF,$0000,$0000                     ; 0DFE2
script_0DFEA:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $01,$01,$00,$00,$00,$00,$FA,$0A,$CE,$00,$00,$0E     ; dur 1 dx 0 dy 0 quadro 14
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 0DFF8
script_0E002:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $FF,$01,$FF,$F9,$00,$00,$01,$11,$CE,$00,$04,$3B     ; dur 255 dx -7 dy 0 quadro 1083
    dc.b    $06,$01,$FF,$FB,$00,$00,$FF,$0F,$CE,$00,$04,$3A     ; dur 6 dx -5 dy 0 quadro 1082
    dc.b    $FF,$01,$FF,$F9,$00,$00,$01,$11,$CE,$00,$04,$3B     ; dur 255 dx -7 dy 0 quadro 1083
    dc.b    $FF,$01,$FF,$F9,$00,$00,$01,$11,$CE,$00,$04,$3B     ; dur 255 dx -7 dy 0 quadro 1083
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 0E034
script_0E03E:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $06,$01,$00,$00,$00,$02,$FA,$0A,$CC,$FE,$00,$02     ; dur 6 dx 0 dy 2 quadro 2
    dc.b    $06,$01,$FF,$FF,$00,$01,$FB,$0B,$CD,$FF,$00,$03     ; dur 6 dx -1 dy 1 quadro 3
    dc.b    $06,$01,$FF,$FE,$00,$03,$FC,$0C,$CB,$FD,$00,$04     ; dur 6 dx -2 dy 3 quadro 4
    dc.b    $06,$01,$00,$00,$00,$05,$FA,$0A,$C9,$FB,$00,$05     ; dur 6 dx 0 dy 5 quadro 5
    dc.b    $06,$01,$FF,$FF,$00,$06,$FB,$0B,$C8,$FA,$00,$06     ; dur 6 dx -1 dy 6 quadro 6
    dc.b    $06,$01,$00,$02,$00,$01,$F8,$08,$CD,$FF,$00,$07     ; dur 6 dx 2 dy 1 quadro 7
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 0E088
script_0E092:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $06,$01,$00,$00,$FF,$FE,$FA,$0A,$D0,$02,$00,$08     ; dur 6 dx 0 dy -2 quadro 8
    dc.b    $06,$01,$00,$02,$FF,$FF,$F8,$08,$CF,$01,$00,$09     ; dur 6 dx 2 dy -1 quadro 9
    dc.b    $06,$01,$00,$00,$00,$00,$FA,$0A,$CE,$00,$00,$0A     ; dur 6 dx 0 dy 0 quadro 10
    dc.b    $06,$01,$00,$02,$FF,$FF,$F8,$08,$CF,$01,$00,$0B     ; dur 6 dx 2 dy -1 quadro 11
    dc.b    $06,$01,$00,$01,$00,$02,$F9,$09,$CC,$FE,$00,$0C     ; dur 6 dx 1 dy 2 quadro 12
    dc.b    $06,$01,$FF,$FF,$00,$01,$FB,$0B,$CD,$FF,$00,$0D     ; dur 6 dx -1 dy 1 quadro 13
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 0E0DC
script_0E0E6:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $06,$01,$00,$00,$00,$00,$FA,$0A,$CE,$00,$00,$20     ; dur 6 dx 0 dy 0 quadro 32
    dc.b    $06,$01,$FF,$FE,$00,$00,$FC,$0C,$CE,$00,$00,$21     ; dur 6 dx -2 dy 0 quadro 33
    dc.b    $06,$01,$FF,$FE,$00,$00,$FC,$0C,$CE,$00,$00,$22     ; dur 6 dx -2 dy 0 quadro 34
    dc.b    $06,$01,$00,$00,$00,$00,$FA,$0A,$CE,$00,$00,$23     ; dur 6 dx 0 dy 0 quadro 35
    dc.b    $06,$01,$00,$01,$00,$00,$F9,$09,$CE,$00,$00,$24     ; dur 6 dx 1 dy 0 quadro 36
    dc.b    $06,$01,$FF,$FE,$00,$00,$FC,$0C,$CE,$00,$00,$25     ; dur 6 dx -2 dy 0 quadro 37
    dc.w    $FFFF,$0102,$0003,$001E,$C4E0               ; 0E130
script_0E13A:
* script de 12 bytes por passo, 10 passos
    dc.w    10
    dc.b    $3C,$01,$FF,$FF,$00,$00,$FB,$0B,$CE,$00,$00,$0F     ; dur 60 dx -1 dy 0 quadro 15
    dc.b    $06,$01,$FF,$FF,$00,$00,$FB,$0B,$CE,$00,$00,$0F     ; dur 6 dx -1 dy 0 quadro 15
    dc.b    $04,$01,$00,$01,$00,$00,$F9,$09,$CE,$00,$00,$10     ; dur 4 dx 1 dy 0 quadro 16
    dc.b    $01,$01,$00,$0D,$00,$00,$ED,$FD,$CE,$00,$00,$11     ; dur 1 dx 13 dy 0 quadro 17
    dc.b    $02,$01,$00,$0D,$00,$00,$ED,$FD,$CE,$00,$00,$11     ; dur 2 dx 13 dy 0 quadro 17
    dc.b    $02,$01,$00,$05,$00,$00,$F5,$05,$CE,$00,$00,$12     ; dur 2 dx 5 dy 0 quadro 18
    dc.b    $02,$01,$00,$05,$00,$00,$F5,$05,$CE,$00,$00,$12     ; dur 2 dx 5 dy 0 quadro 18
    dc.b    $02,$01,$00,$0D,$00,$00,$ED,$FD,$CE,$00,$00,$11     ; dur 2 dx 13 dy 0 quadro 17
    dc.b    $02,$01,$00,$01,$00,$00,$F9,$09,$CE,$00,$00,$10     ; dur 2 dx 1 dy 0 quadro 16
    dc.b    $02,$01,$FF,$FF,$00,$00,$FB,$0B,$CE,$00,$00,$0F     ; dur 2 dx -1 dy 0 quadro 15
    dc.w    $8000,$0000,$8000,$0000,$8000,$0000,$8049,$08D6; 0E1B4
    dc.w    $8049,$08D6,$804A,$1CE0,$8000,$0000,$8000,$0000; 0E1C4
    dc.w    $8000,$0000,$8000,$0000,$0102,$0003,$001E,$C4E0; 0E1D4
script_0E1E4:
* script de 12 bytes por passo, 7 passos
    dc.w    7
    dc.b    $3C,$01,$00,$01,$00,$00,$F9,$09,$CE,$00,$00,$13     ; dur 60 dx 1 dy 0 quadro 19
    dc.b    $06,$01,$FF,$FF,$00,$00,$FB,$0B,$CE,$00,$00,$0F     ; dur 6 dx -1 dy 0 quadro 15
    dc.b    $04,$01,$00,$01,$00,$00,$F9,$09,$CE,$00,$00,$10     ; dur 4 dx 1 dy 0 quadro 16
    dc.b    $01,$01,$00,$0D,$00,$00,$ED,$FD,$CE,$00,$00,$11     ; dur 1 dx 13 dy 0 quadro 17
    dc.b    $02,$01,$00,$0D,$00,$00,$ED,$FD,$CE,$00,$00,$11     ; dur 2 dx 13 dy 0 quadro 17
    dc.b    $04,$01,$00,$05,$00,$00,$F5,$05,$CE,$00,$00,$12     ; dur 4 dx 5 dy 0 quadro 18
    dc.b    $06,$01,$00,$01,$00,$00,$F9,$09,$CE,$00,$00,$13     ; dur 6 dx 1 dy 0 quadro 19
    dc.w    $8000,$0000,$8000,$0000,$8000,$0000,$8049,$08D6; 0E23A
    dc.w    $8049,$08D6,$804A,$1CE0,$804B,$03E1,$0202,$0003; 0E24A
    dc.w    $0020,$C4E0                                 ; 0E25A
script_0E25E:
* script de 12 bytes por passo, 7 passos
    dc.w    7
    dc.b    $3C,$01,$00,$00,$00,$00,$FA,$0A,$CE,$00,$00,$0E     ; dur 60 dx 0 dy 0 quadro 14
    dc.b    $06,$01,$00,$01,$00,$00,$F9,$09,$CE,$00,$00,$14     ; dur 6 dx 1 dy 0 quadro 20
    dc.b    $04,$01,$00,$08,$00,$00,$F2,$02,$CE,$00,$00,$15     ; dur 4 dx 8 dy 0 quadro 21
    dc.b    $01,$01,$00,$14,$00,$00,$E6,$F6,$CE,$00,$00,$16     ; dur 1 dx 20 dy 0 quadro 22
    dc.b    $02,$01,$00,$14,$00,$00,$E6,$F6,$CE,$00,$00,$16     ; dur 2 dx 20 dy 0 quadro 22
    dc.b    $04,$01,$00,$03,$00,$00,$F7,$07,$CE,$00,$00,$17     ; dur 4 dx 3 dy 0 quadro 23
    dc.b    $06,$01,$00,$00,$00,$00,$FA,$0A,$CE,$00,$00,$0E     ; dur 6 dx 0 dy 0 quadro 14
    dc.w    $8000,$0000,$8000,$0000,$804C,$0CE1,$804D,$15DD; 0E2B4
    dc.w    $804D,$15DD,$804E,$1DB6,$804F,$FBBE,$0302,$0003; 0E2C4
    dc.w    $001E,$CEE2                                 ; 0E2D4
script_0E2D8:
* script de 12 bytes por passo, 7 passos
    dc.w    7
    dc.b    $3C,$01,$FF,$FB,$00,$00,$FF,$0F,$CE,$00,$00,$44     ; dur 60 dx -5 dy 0 quadro 68
    dc.b    $06,$01,$FF,$FB,$00,$00,$00,$00,$00,$00,$00,$44     ; dur 6 dx -5 dy 0 quadro 68
    dc.b    $04,$01,$00,$02,$00,$00,$00,$00,$00,$00,$00,$45     ; dur 4 dx 2 dy 0 quadro 69
    dc.b    $01,$01,$00,$07,$00,$00,$00,$00,$00,$00,$00,$46     ; dur 1 dx 7 dy 0 quadro 70
    dc.b    $07,$01,$00,$07,$00,$00,$00,$00,$00,$00,$00,$46     ; dur 7 dx 7 dy 0 quadro 70
    dc.b    $06,$01,$00,$02,$00,$00,$00,$00,$00,$00,$00,$45     ; dur 6 dx 2 dy 0 quadro 69
    dc.b    $04,$01,$FF,$FB,$00,$00,$00,$00,$00,$00,$00,$44     ; dur 4 dx -5 dy 0 quadro 68
    dc.w    $FFFF,$0402,$0002,$001E,$CEE2               ; 0E32E
script_0E338:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $3C,$01,$FF,$FB,$00,$00,$FF,$0F,$CE,$00,$00,$44     ; dur 60 dx -5 dy 0 quadro 68
    dc.b    $04,$01,$00,$02,$00,$00,$00,$00,$00,$00,$00,$45     ; dur 4 dx 2 dy 0 quadro 69
    dc.b    $01,$01,$00,$07,$00,$00,$00,$00,$00,$00,$00,$46     ; dur 1 dx 7 dy 0 quadro 70
    dc.b    $07,$01,$00,$07,$00,$00,$00,$00,$00,$00,$00,$46     ; dur 7 dx 7 dy 0 quadro 70
    dc.b    $06,$01,$00,$02,$00,$00,$00,$00,$00,$00,$00,$45     ; dur 6 dx 2 dy 0 quadro 69
    dc.b    $04,$01,$FF,$FB,$00,$00,$00,$00,$00,$00,$00,$44     ; dur 4 dx -5 dy 0 quadro 68
    dc.w    $FFFF,$0504,$0004,$001C,$C4F0               ; 0E382
script_0E38C:
* script de 12 bytes por passo, 8 passos
    dc.w    8
    dc.b    $04,$01,$00,$00,$00,$00,$FA,$0A,$CE,$00,$00,$0E     ; dur 4 dx 0 dy 0 quadro 14
    dc.b    $06,$01,$FF,$F4,$00,$00,$EE,$FE,$CE,$00,$00,$18     ; dur 6 dx -12 dy 0 quadro 24
    dc.b    $04,$01,$FF,$FB,$00,$00,$FF,$0F,$CE,$00,$00,$19     ; dur 4 dx -5 dy 0 quadro 25
    dc.b    $03,$01,$00,$03,$00,$00,$F7,$07,$CE,$00,$00,$1A     ; dur 3 dx 3 dy 0 quadro 26
    dc.b    $01,$01,$00,$12,$00,$00,$E8,$F8,$CE,$00,$00,$1B     ; dur 1 dx 18 dy 0 quadro 27
    dc.b    $06,$01,$00,$12,$00,$00,$E8,$F8,$CE,$00,$00,$1B     ; dur 6 dx 18 dy 0 quadro 27
    dc.b    $06,$01,$00,$03,$00,$00,$F7,$07,$CE,$00,$00,$17     ; dur 6 dx 3 dy 0 quadro 23
    dc.b    $06,$01,$00,$00,$00,$00,$FA,$0A,$CE,$00,$00,$0E     ; dur 6 dx 0 dy 0 quadro 14
    dc.w    $8000,$0000,$8050,$EAD1,$8051,$E5E4,$8052,$F7E8; 0E3EE
    dc.w    $8053,$0DE1,$8053,$0DE1,$8054,$18B9,$8055,$FABC; 0E3FE
    dc.w    $0604,$0004,$F818,$E0F0                     ; 0E40E
script_0E416:
* script de 12 bytes por passo, 8 passos
    dc.w    8
    dc.b    $04,$01,$00,$00,$00,$00,$FA,$0A,$CE,$00,$00,$0E     ; dur 4 dx 0 dy 0 quadro 14
    dc.b    $04,$01,$00,$03,$00,$00,$F7,$07,$CE,$00,$00,$1C     ; dur 4 dx 3 dy 0 quadro 28
    dc.b    $04,$01,$00,$11,$00,$00,$E9,$F9,$CE,$00,$00,$1D     ; dur 4 dx 17 dy 0 quadro 29
    dc.b    $04,$01,$00,$0E,$00,$00,$EC,$FC,$CE,$00,$00,$1E     ; dur 4 dx 14 dy 0 quadro 30
    dc.b    $01,$01,$00,$14,$00,$00,$E6,$F6,$CE,$00,$00,$1F     ; dur 1 dx 20 dy 0 quadro 31
    dc.b    $0F,$01,$00,$14,$00,$00,$E6,$F6,$CE,$00,$00,$1F     ; dur 15 dx 20 dy 0 quadro 31
    dc.b    $08,$01,$00,$0E,$00,$00,$EC,$FC,$CE,$00,$00,$1E     ; dur 8 dx 14 dy 0 quadro 30
    dc.b    $08,$01,$00,$11,$00,$00,$E9,$F9,$CE,$00,$00,$1D     ; dur 8 dx 17 dy 0 quadro 29
    dc.w    $FFFF,$0104,$0001,$0020,$D800               ; 0E478
script_0E482:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $1E,$01,$00,$10,$00,$00,$00,$00,$00,$00,$00,$2A     ; dur 30 dx 16 dy 0 quadro 42
    dc.b    $0C,$01,$00,$08,$00,$00,$00,$00,$00,$00,$00,$26     ; dur 12 dx 8 dy 0 quadro 38
    dc.b    $0C,$01,$FF,$FF,$00,$00,$00,$00,$00,$00,$00,$27     ; dur 12 dx -1 dy 0 quadro 39
    dc.b    $18,$01,$FF,$FF,$00,$00,$00,$00,$00,$00,$00,$28     ; dur 24 dx -1 dy 0 quadro 40
    dc.b    $08,$01,$00,$01,$00,$00,$00,$00,$00,$00,$00,$29     ; dur 8 dx 1 dy 0 quadro 41
    dc.b    $08,$01,$00,$10,$00,$00,$00,$00,$00,$00,$00,$2A     ; dur 8 dx 16 dy 0 quadro 42
    dc.w    $FFFF,$0508,$0006,$F01A,$C4DC               ; 0E4CC
script_0E4D6:
* script de 12 bytes por passo, 10 passos
    dc.w    10
    dc.b    $04,$01,$00,$00,$00,$00,$FA,$0A,$CE,$00,$00,$0E     ; dur 4 dx 0 dy 0 quadro 14
    dc.b    $06,$00,$00,$03,$00,$00,$FA,$0A,$CE,$00,$00,$36     ; dur 6 dx 3 dy 0 quadro 54
    dc.b    $06,$00,$00,$0A,$00,$00,$FA,$0A,$CE,$00,$00,$37     ; dur 6 dx 10 dy 0 quadro 55
    dc.b    $06,$00,$00,$1C,$00,$00,$FA,$0A,$CE,$00,$00,$38     ; dur 6 dx 28 dy 0 quadro 56
    dc.b    $06,$00,$00,$1D,$00,$00,$FA,$0A,$CE,$00,$00,$39     ; dur 6 dx 29 dy 0 quadro 57
    dc.b    $06,$00,$00,$1D,$00,$00,$FA,$0A,$CE,$00,$00,$3A     ; dur 6 dx 29 dy 0 quadro 58
    dc.b    $01,$00,$00,$28,$00,$00,$EA,$FA,$CE,$00,$00,$3B     ; dur 1 dx 40 dy 0 quadro 59
    dc.b    $05,$00,$00,$28,$00,$00,$EA,$FA,$CE,$00,$00,$3B     ; dur 5 dx 40 dy 0 quadro 59
    dc.b    $0A,$00,$00,$28,$00,$00,$EA,$FA,$CE,$00,$00,$3B     ; dur 10 dx 40 dy 0 quadro 59
    dc.b    $08,$00,$00,$15,$FF,$FF,$EB,$FB,$CE,$00,$00,$3C     ; dur 8 dx 21 dy -1 quadro 60
    dc.w    $8000,$0000,$0056,$09CB,$0057,$E9C7,$0058,$FAC4; 0E550
    dc.w    $0059,$FFC0,$005A,$EDBF,$005B,$03D6,$005B,$03D6; 0E560
    dc.w    $8000,$0000,$8000,$0000,$0504,$0000,$0010,$D0F0; 0E570
script_0E580:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $08,$01,$00,$00,$00,$00,$FA,$0A,$CE,$00,$00,$31     ; dur 8 dx 0 dy 0 quadro 49
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 0E58E
script_0E598:
* script de 12 bytes por passo, 5 passos
    dc.w    5
    dc.b    $08,$01,$00,$01,$00,$00,$FA,$0A,$CE,$00,$00,$2B     ; dur 8 dx 1 dy 0 quadro 43
    dc.b    $04,$01,$00,$01,$00,$00,$FA,$0A,$CE,$00,$00,$2C     ; dur 4 dx 1 dy 0 quadro 44
    dc.b    $3C,$01,$FF,$FC,$00,$06,$FA,$0A,$CE,$00,$00,$2D     ; dur 60 dx -4 dy 6 quadro 45
    dc.b    $3C,$01,$00,$08,$00,$00,$FA,$0A,$CE,$00,$00,$2E     ; dur 60 dx 8 dy 0 quadro 46
    dc.b    $08,$01,$00,$01,$00,$00,$FA,$0A,$CE,$00,$00,$2B     ; dur 8 dx 1 dy 0 quadro 43
    dc.w    $FFFF,$0506,$0002,$0024,$BA00               ; 0E5D6
script_0E5E0:
* script de 12 bytes por passo, 3 passos
    dc.w    3
    dc.b    $04,$01,$00,$0E,$FF,$F9,$FA,$0A,$CE,$00,$00,$2F     ; dur 4 dx 14 dy -7 quadro 47
    dc.b    $04,$01,$00,$08,$00,$00,$FA,$0A,$CE,$00,$00,$2E     ; dur 4 dx 8 dy 0 quadro 46
    dc.b    $04,$01,$00,$0E,$FF,$F9,$FA,$0A,$CE,$00,$00,$2F     ; dur 4 dx 14 dy -7 quadro 47
    dc.w    $8000,$0000,$805C,$EFCE,$805D,$11FE,$0510,$0000; 0E606
    dc.w    $0810,$E200                                 ; 0E616
script_0E61A:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $FF,$01,$00,$00,$00,$00,$FA,$0A,$CE,$00,$00,$30     ; dur 255 dx 0 dy 0 quadro 48
    dc.w    $8000,$0000,$0000,$00FF,$0000,$0000         ; 0E628
script_0E634:
* script de 12 bytes por passo, 3 passos
    dc.w    3
    dc.b    $3C,$01,$00,$03,$00,$00,$F7,$07,$CE,$00,$00,$33     ; dur 60 dx 3 dy 0 quadro 51
    dc.b    $04,$01,$FF,$FF,$00,$00,$FB,$0B,$CE,$00,$00,$32     ; dur 4 dx -1 dy 0 quadro 50
    dc.b    $08,$01,$FF,$FF,$00,$00,$FB,$0B,$CE,$00,$00,$32     ; dur 8 dx -1 dy 0 quadro 50
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 0E65A
script_0E664:
* script de 12 bytes por passo, 3 passos
    dc.w    3
    dc.b    $3C,$01,$00,$09,$00,$00,$F1,$01,$D8,$00,$00,$34     ; dur 60 dx 9 dy 0 quadro 52
    dc.b    $08,$01,$FF,$FF,$00,$00,$FB,$0B,$CE,$00,$00,$32     ; dur 8 dx -1 dy 0 quadro 50
    dc.b    $04,$01,$00,$03,$00,$00,$F7,$07,$CE,$00,$00,$33     ; dur 4 dx 3 dy 0 quadro 51
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 0E68A
script_0E694:
* script de 12 bytes por passo, 2 passos
    dc.w    2
    dc.b    $3C,$01,$00,$09,$00,$00,$F1,$01,$D8,$00,$00,$34     ; dur 60 dx 9 dy 0 quadro 52
    dc.b    $08,$01,$00,$0A,$00,$00,$F0,$00,$D8,$00,$00,$35     ; dur 8 dx 10 dy 0 quadro 53
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 0E6AE
script_0E6B8:
* script de 12 bytes por passo, 5 passos
    dc.w    5
    dc.b    $0C,$01,$FF,$EC,$00,$04,$00,$00,$00,$00,$00,$41     ; dur 12 dx -20 dy 4 quadro 65
    dc.b    $08,$01,$00,$00,$00,$00,$00,$00,$00,$00,$00,$32     ; dur 8 dx 0 dy 0 quadro 50
    dc.b    $08,$01,$00,$00,$00,$00,$00,$00,$00,$00,$00,$47     ; dur 8 dx 0 dy 0 quadro 71
    dc.b    $FF,$01,$FF,$EC,$00,$00,$00,$00,$00,$00,$00,$48     ; dur 255 dx -20 dy 0 quadro 72
    dc.b    $FF,$01,$FF,$EC,$00,$00,$00,$00,$00,$00,$00,$48     ; dur 255 dx -20 dy 0 quadro 72
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 0E6F6
script_0E700:
* script de 12 bytes por passo, 7 passos
    dc.w    7
    dc.b    $0C,$01,$FF,$DF,$00,$00,$00,$00,$00,$00,$00,$34     ; dur 12 dx -33 dy 0 quadro 52
    dc.b    $0C,$00,$FF,$FE,$FF,$F6,$00,$00,$00,$00,$00,$3D     ; dur 12 dx -2 dy -10 quadro 61
    dc.b    $18,$00,$00,$04,$FF,$FE,$00,$00,$00,$00,$00,$3E     ; dur 24 dx 4 dy -2 quadro 62
    dc.b    $08,$00,$FF,$F4,$FF,$FE,$00,$00,$00,$00,$00,$3F     ; dur 8 dx -12 dy -2 quadro 63
    dc.b    $01,$00,$FF,$E0,$FF,$D0,$00,$00,$00,$00,$00,$40     ; dur 1 dx -32 dy -48 quadro 64
    dc.b    $FF,$00,$00,$20,$00,$00,$00,$00,$00,$00,$00,$40     ; dur 255 dx 32 dy 0 quadro 64
    dc.b    $FF,$00,$00,$20,$00,$00,$00,$00,$00,$00,$00,$40     ; dur 255 dx 32 dy 0 quadro 64
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 0E756
script_0E760:
* script de 12 bytes por passo, 7 passos
    dc.w    7
    dc.b    $06,$01,$FF,$F0,$00,$00,$00,$00,$00,$00,$00,$32     ; dur 6 dx -16 dy 0 quadro 50
    dc.b    $06,$01,$FF,$F0,$00,$00,$00,$00,$00,$00,$00,$32     ; dur 6 dx -16 dy 0 quadro 50
    dc.b    $06,$01,$FF,$F0,$FF,$D8,$00,$00,$00,$00,$00,$33     ; dur 6 dx -16 dy -40 quadro 51
    dc.b    $01,$01,$FF,$E8,$FF,$C0,$00,$00,$00,$00,$00,$3E     ; dur 1 dx -24 dy -64 quadro 62
    dc.b    $0A,$01,$00,$00,$00,$28,$00,$00,$00,$00,$00,$3E     ; dur 10 dx 0 dy 40 quadro 62
    dc.b    $0A,$01,$FF,$F8,$00,$30,$00,$00,$00,$00,$00,$3F     ; dur 10 dx -8 dy 48 quadro 63
    dc.b    $FF,$01,$FF,$E0,$00,$00,$00,$00,$00,$00,$00,$40     ; dur 255 dx -32 dy 0 quadro 64
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 0E7B6
script_0E7C0:
* script de 12 bytes por passo, 2 passos
    dc.w    2
    dc.b    $07,$01,$00,$00,$00,$00,$00,$00,$00,$00,$00,$35     ; dur 7 dx 0 dy 0 quadro 53
    dc.b    $01,$01,$00,$00,$00,$00,$00,$00,$00,$00,$00,$35     ; dur 1 dx 0 dy 0 quadro 53
    dc.w    $FFFF                                       ; 0E7DA
script_0E7DC:
* script de 12 bytes por passo, 3 passos
    dc.w    3
    dc.b    $0C,$01,$FF,$EC,$00,$04,$00,$00,$00,$00,$00,$41     ; dur 12 dx -20 dy 4 quadro 65
    dc.b    $FF,$01,$00,$00,$00,$00,$00,$00,$00,$00,$00,$47     ; dur 255 dx 0 dy 0 quadro 71
    dc.b    $FF,$01,$00,$00,$00,$00,$00,$00,$00,$00,$00,$47     ; dur 255 dx 0 dy 0 quadro 71
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 0E802
script_0E80C:
* script de 12 bytes por passo, 3 passos
    dc.w    3
    dc.b    $08,$01,$00,$00,$00,$04,$00,$00,$00,$00,$00,$43     ; dur 8 dx 0 dy 4 quadro 67
    dc.b    $3C,$01,$FF,$EC,$00,$04,$00,$00,$00,$00,$00,$41     ; dur 60 dx -20 dy 4 quadro 65
    dc.b    $08,$01,$00,$00,$00,$04,$00,$00,$00,$00,$00,$42     ; dur 8 dx 0 dy 4 quadro 66
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 0E832
script_0E83C:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $3C,$01,$FF,$EC,$00,$04,$00,$00,$00,$00,$00,$41     ; dur 60 dx -20 dy 4 quadro 65
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 0E84A
script_0E854:
* script de 12 bytes por passo, 3 passos
    dc.w    3
    dc.b    $08,$01,$00,$00,$00,$04,$00,$00,$00,$00,$00,$43     ; dur 8 dx 0 dy 4 quadro 67
    dc.b    $08,$01,$00,$00,$00,$00,$00,$00,$00,$00,$03,$3E     ; dur 8 dx 0 dy 0 quadro 830
    dc.b    $08,$01,$00,$00,$00,$04,$00,$00,$00,$00,$00,$42     ; dur 8 dx 0 dy 4 quadro 66
    dc.w    $FFFF,$4E71,$4E71                           ; 0E87A
