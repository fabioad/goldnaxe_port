* Golden Axe (Sega System 16B): Magia de Tyris Flare: chamas, colunas, meteoros e dragao
* $082F8 a $092EB

magia_tyris_niveis_1_a_4:
    move.b  #$4,$eca0.w                                 ; 082F8
    move.b  #$b0,d0                                     ; 082FE
    jsr     toca_som.l                                  ; 08302 Poe o comando D0 na fila $EC40.
    move.b  #$b1,$78(a6)                                ; 08308
    lea.l   script_08FA6(pc),a0                         ; 0830E script_08FA6
    lea.l   magia_fogo_chama_a(pc),a1                   ; 08312 magia_fogo_chama_a
    moveq   #$24,d7                                     ; 08316
    moveq   #$0,d6                                      ; 08318
    moveq   #$7,d5                                      ; 0831A
loc_0831C:
    jsr     sub_07C66.l                                 ; 0831C
    move.b  #$1f,$e(a6)                                 ; 08322
    move.w  #$10,d0                                     ; 08328
    move.w  #$a0,d1                                     ; 0832C
    move.w  $1c(a4),d2                                  ; 08330
    move.w  $1e(a4),d3                                  ; 08334
    move.w  $20(a4),d4                                  ; 08338
    subi.w  #$28,d4                                     ; 0833C
    jsr     sub_0799A.l                                 ; 08340
    move.w  $64(a6),d2                                  ; 08346 espera
    sub.w   $2c(a6),d2                                  ; 0834A x_base
    asl.w   #$3,d2                                      ; 0834E
    move.w  d2,$40(a6)                                  ; 08350 vel_x
    move.w  #$80,$58(a6)                                ; 08354 colisao
    move.w  d6,d0                                       ; 0835A
    lsl.w   #$4,d0                                      ; 0835C
    add.w   d0,$58(a6)                                  ; 0835E colisao
    lsl.w   #$2,d0                                      ; 08362
    move.w  d0,$5c(a6)                                  ; 08364
    move.w  #$fffc,$62(a6)                              ; 08368
    move.w  #$440,$7c(a6)                               ; 0836E
    lea.l   $80(a6),a6                                  ; 08374 objeto_acoplado
    addq.w  #$1,d6                                      ; 08378
    dbra    d5,loc_0831C                                ; 0837A
    moveq   #$24,d7                                     ; 0837E
    lea.l   script_08FE6(pc),a0                         ; 08380 script_08FE6
    lea.l   magia_fogo_labareda(pc),a1                  ; 08384 magia_fogo_labareda
loc_08388:
    lea.l   $c400.w,a2                                  ; 08388
    moveq   #$0,d6                                      ; 0838C
    moveq   #$f,d4                                      ; 0838E
    moveq   #$7,d5                                      ; 08390
loc_08392:
    tst.w   $0.w(a2)                                    ; 08392
    bpl.b   loc_083A8                                   ; 08396
    btst.b  #$3,$0.w(a2)                                ; 08398
    beq.b   loc_083A8                                   ; 0839E
    tst.b   $70(a2)                                     ; 083A0
    bne.w   loc_08446                                   ; 083A4
loc_083A8:
    lea.l   $100(a2),a2                                 ; 083A8
    dbra    d4,loc_08392                                ; 083AC
    subq.w  #$4,d5                                      ; 083B0
    bcs.w   loc_08444                                   ; 083B2
    move.w  #$140,d4                                    ; 083B6
    move.w  d5,d0                                       ; 083BA
    addq.w  #$2,d0                                      ; 083BC
    divu.w  d0,d4                                       ; 083BE
loc_083C0:
    jsr     sub_07C66.l                                 ; 083C0
    moveq   #$0,d2                                      ; 083C6
    move.w  d5,d0                                       ; 083C8
loc_083CA:
    add.w   d4,d2                                       ; 083CA
    dbra    d0,loc_083CA                                ; 083CC
    add.w   $ed3c.w,d2                                  ; 083D0
    cmpi.w  #$32a0,d2                                   ; 083D4
    bcs.b   loc_083E2                                   ; 083D8
    cmpi.w  #$3310,d2                                   ; 083DA
    bcs.w   loc_0843E                                   ; 083DE
loc_083E2:
    sub.w   $ed3c.w,d2                                  ; 083E2
    add.w   $ed32.w,d2                                  ; 083E6 camera_x
    move.w  d2,$1c(a6)                                  ; 083EA
    move.w  d2,$10(a6)                                  ; 083EE x
    move.w  d2,$2c(a6)                                  ; 083F2 x_base
    movem.l d6/a0,-(a7)                                 ; 083F6
    jsr     sub_0C0DA.l                                 ; 083FA
    move.w  d6,d1                                       ; 08400
    movem.l (a7)+,d6/a0                                 ; 08402
    move.w  #$c,d0                                      ; 08406
    btst.b  #$0,d6                                      ; 0840A
    beq.b   loc_08412                                   ; 0840E
    neg.w   d0                                          ; 08410
loc_08412:
    add.w   d1,d0                                       ; 08412
    move.w  d0,$14(a6)                                  ; 08414 z
    move.w  d0,$30(a6)                                  ; 08418 z_base
    move.w  d0,$1e(a6)                                  ; 0841C
    movem.l a0-a1,-(a7)                                 ; 08420
    jsr     colisao_cenario.l                           ; 08424 Compara com o mapa de alturas.
    movem.l (a7)+,a0-a1                                 ; 0842A
    move.w  $10(a6),$2c(a6)                             ; 0842E x; x_base
    move.w  $54(a6),$34(a6)                             ; 08434 altura_do_chao; y_base
    lea.l   $80(a6),a6                                  ; 0843A objeto_acoplado
loc_0843E:
    addq.w  #$1,d6                                      ; 0843E
    dbra    d5,loc_083C0                                ; 08440
loc_08444:
    rts                                                 ; 08444
loc_08446:
    move.w  $2c(a2),d0                                  ; 08446
    move.w  $30(a2),d1                                  ; 0844A
    addq.b  #$1,d1                                      ; 0844E
    move.w  $34(a2),d2                                  ; 08450
    jsr     sub_07C42.l                                 ; 08454
    lea.l   $80(a6),a6                                  ; 0845A objeto_acoplado
    addq.w  #$1,d6                                      ; 0845E
    dbra    d5,loc_083A8                                ; 08460
    rts                                                 ; 08464

magia_tyris_nivel_5:
    move.b  #$8,$eca0.w                                 ; 08466
    move.b  #$b2,$78(a6)                                ; 0846C
    moveq   #$26,d7                                     ; 08472
    lea.l   script_09008(pc),a0                         ; 08474 script_09008
    lea.l   magia_fogo_coluna(pc),a1                    ; 08478 magia_fogo_coluna
    bra.w   loc_08388                                   ; 0847C

magia_tyris_nivel_6:
    move.b  #$10,$eca0.w                                ; 08480
    lea.l   magia_fogo_fumaca_a(pc),a1                  ; 08486 magia_fogo_fumaca_a
    moveq   #$1,d5                                      ; 0848A
loc_0848C:
    moveq   #$0,d6                                      ; 0848C
    moveq   #$4,d4                                      ; 0848E
loc_08490:
    moveq   #$35,d7                                     ; 08490
    lea.l   script_09022(pc),a0                         ; 08492 script_09022
    cmpi.w  #$3,d4                                      ; 08496
    beq.b   loc_084AE                                   ; 0849A
    bhi.b   loc_084A4                                   ; 0849C
    lea.l   script_09034(pc),a0                         ; 0849E script_09034
    bra.b   loc_084AE                                   ; 084A2
loc_084A4:
    moveq   #$24,d7                                     ; 084A4
    lea.l   script_0908A(pc),a2                         ; 084A6 script_0908A
    move.l  a2,$38(a6)                                  ; 084AA registro_de_ia
loc_084AE:
    jsr     sub_07C66.l                                 ; 084AE
    move.w  #$80,$58(a6)                                ; 084B4 colisao
    move.w  d6,d0                                       ; 084BA
    lsl.w   #$3,d0                                      ; 084BC
    add.w   d0,$58(a6)                                  ; 084BE colisao
    move.w  #$70,d0                                     ; 084C2
    move.w  #$a0,d1                                     ; 084C6
    move.w  $1c(a4),d2                                  ; 084CA
    move.w  $1e(a4),d3                                  ; 084CE
    move.w  d4,-(a7)                                    ; 084D2
    move.w  $20(a4),d4                                  ; 084D4
    subi.w  #$28,d4                                     ; 084D8
    jsr     sub_0799A.l                                 ; 084DC
    move.w  (a7)+,d4                                    ; 084E2
    move.w  $64(a6),d2                                  ; 084E4 espera
    sub.w   $2c(a6),d2                                  ; 084E8 x_base
    asl.w   #$3,d2                                      ; 084EC
    move.w  d2,$40(a6)                                  ; 084EE vel_x
    bmi.b   loc_084FA                                   ; 084F2
    move.b  #$80,$c(a6)                                 ; 084F4 direcao(b7)/costas(b4)
loc_084FA:
    tst.w   $56(a6)                                     ; 084FA
    bmi.b   loc_08504                                   ; 084FE
    add.w   d6,$14(a6)                                  ; 08500 z
loc_08504:
    tst.w   d5                                          ; 08504
    bne.b   loc_0850E                                   ; 08506
    bset.b  #$3,$22(a6)                                 ; 08508 estado
loc_0850E:
    lea.l   $80(a6),a6                                  ; 0850E objeto_acoplado
    addq.w  #$1,d6                                      ; 08512
    dbra    d4,loc_08490                                ; 08514
    dbra    d5,loc_0848C                                ; 08518
    move.b  #$bc,d0                                     ; 0851C
    jmp     toca_som.l                                  ; 08520

magia_tyris_nivel_8:
    move.b  #$20,$eca0.w                                ; 08526
    moveq   #$0,d6                                      ; 0852C
    moveq   #$1,d5                                      ; 0852E
loc_08530:
    lea.l   magia_fogo_cupula_de_lava(pc),a1            ; 08530 magia_fogo_cupula_de_lava
    lea.l   script_090D2(pc),a0                         ; 08534 script_090D2
    moveq   #$27,d7                                     ; 08538
    jsr     sub_07C66.l                                 ; 0853A
    move.w  #$1,$40(a6)                                 ; 08540 vel_x
    bclr.b  #$7,$d(a6)                                  ; 08546
    move.w  #$2000,$7c(a6)                              ; 0854C
    move.w  $ed32.w,d0                                  ; 08552 camera_x
    addi.w  #$a0,d0                                     ; 08556
    move.w  d0,$1c(a6)                                  ; 0855A
    move.w  d0,$10(a6)                                  ; 0855E x
    move.w  d0,$2c(a6)                                  ; 08562 x_base
    jsr     sub_0C0EE.l                                 ; 08566
    lea.l   $80(a6),a6                                  ; 0856C objeto_acoplado
    addq.w  #$1,d6                                      ; 08570
    lea.l   magia_fogo_fumaca_da_cupula(pc),a1          ; 08572 magia_fogo_fumaca_da_cupula
    lea.l   script_090DC(pc),a0                         ; 08576 script_090DC
    moveq   #$47,d7                                     ; 0857A
    move.w  #$1,$40(a6)                                 ; 0857C vel_x
    move.w  $10(a2),d0                                  ; 08582
    move.w  $14(a2),d1                                  ; 08586
    move.w  $18(a2),d2                                  ; 0858A
    jsr     sub_07C42.l                                 ; 0858E
    tst.w   d5                                          ; 08594
    beq.b   loc_085AC                                   ; 08596
    move.b  #$80,-$74(a6)                               ; 08598
    neg.w   -$40(a6)                                    ; 0859E
    move.b  #$80,$c(a6)                                 ; 085A2 direcao(b7)/costas(b4)
    neg.w   $40(a6)                                     ; 085A8 vel_x
loc_085AC:
    move.w  #$2000,$7c(a6)                              ; 085AC
    lea.l   $80(a6),a6                                  ; 085B2 objeto_acoplado
    addq.w  #$1,d6                                      ; 085B6
    dbra    d5,loc_08530                                ; 085B8
    move.b  #$b3,d0                                     ; 085BC
    jmp     toca_som.l                                  ; 085C0

magia_tyris_nivel_7:
    move.b  #$18,$eca0.w                                ; 085C6
    moveq   #$0,d6                                      ; 085CC
    moveq   #$5,d5                                      ; 085CE
loc_085D0:
    move.w  #$8,d0                                      ; 085D0
    move.w  d0,d1                                       ; 085D4
    bsr.w   sub_08E5E                                   ; 085D6
    bcc.b   loc_085EA                                   ; 085DA
    move.w  #$130,d0                                    ; 085DC
    bset.b  #$3,d6                                      ; 085E0
    move.b  #$80,$c(a6)                                 ; 085E4 direcao(b7)/costas(b4)
loc_085EA:
    add.w   $ed32.w,d0                                  ; 085EA camera_x
    move.w  d0,$10(a6)                                  ; 085EE x
    move.w  d0,$2c(a6)                                  ; 085F2 x_base
    move.w  d0,$1c(a6)                                  ; 085F6
    move.w  d6,-(a7)                                    ; 085FA
    jsr     sub_0C0DA.l                                 ; 085FC
    move.w  d6,$14(a6)                                  ; 08602 z
    move.w  d6,$30(a6)                                  ; 08606 z_base
    move.w  d6,$1e(a6)                                  ; 0860A
    jsr     colisao_cenario.l                           ; 0860E Compara com o mapa de alturas.
    move.w  (a7)+,d6                                    ; 08614
    move.w  $10(a6),d0                                  ; 08616 x
    move.w  d0,$2c(a6)                                  ; 0861A x_base
    move.w  d0,$1c(a6)                                  ; 0861E
    move.w  $54(a6),d0                                  ; 08622 altura_do_chao
    move.w  d0,$18(a6)                                  ; 08626 y
    move.w  d0,$34(a6)                                  ; 0862A y_base
    move.w  d0,$20(a6)                                  ; 0862E
    jsr     sub_07A7E.l                                 ; 08632
    move.w  d0,d3                                       ; 08638
    jsr     sub_07AA4.l                                 ; 0863A
    sub.w   d3,d0                                       ; 08640
    ext.l   d0                                          ; 08642
    divu.w  #$5,d0                                      ; 08644
    move.b  d6,d1                                       ; 08648
    andi.b  #$7,d1                                      ; 0864A
loc_0864E:
    subq.b  #$1,d1                                      ; 0864E
    bcs.b   loc_08656                                   ; 08650
    add.w   d0,d3                                       ; 08652
    bra.b   loc_0864E                                   ; 08654
loc_08656:
    addi.w  #$1000,d3                                   ; 08656
    move.w  $10(a6),d0                                  ; 0865A x
    move.w  d3,d1                                       ; 0865E
    move.w  $18(a6),d2                                  ; 08660 y
    lea.l   magia_fogo_parede_de_chamas(pc),a1          ; 08664 magia_fogo_parede_de_chamas
    lea.l   script_0914C(pc),a0                         ; 08668 script_0914C
    moveq   #$26,d7                                     ; 0866C
    jsr     sub_07C66.l                                 ; 0866E
    move.b  -$6(a0,d6.w),$23(a6)                        ; 08674 passo_do_script
    andi.b  #$7,$23(a6)                                 ; 0867A passo_do_script
    move.w  #$40,$4e(a6)                                ; 08680
    move.w  #$800,$50(a6)                               ; 08686
    move.b  #$1f,$e(a6)                                 ; 0868C
    lea.l   $80(a6),a6                                  ; 08692 objeto_acoplado
    addq.w  #$1,d6                                      ; 08696
    dbra    d5,loc_085D0                                ; 08698
    move.b  #$b5,d0                                     ; 0869C
    jmp     toca_som.l                                  ; 086A0

magia_tyris_nivel_9:
    move.b  #$28,$eca0.w                                ; 086A6
    move.w  #$800,$40(a6)                               ; 086AC vel_x
    move.w  #$28,$42(a6)                                ; 086B2 acel_x
    move.w  #$ff60,$44(a6)                              ; 086B8 alvo_vel_x
    move.w  #$700,$4c(a6)                               ; 086BE vel_y
    move.w  #$30,$4e(a6)                                ; 086C4
    move.w  #$0,$50(a6)                                 ; 086CA
    lea.l   loc_091A0(pc),a2                            ; 086D0
    moveq   #$6,d5                                      ; 086D4
loc_086D6:
    movea.l (a2)+,a1                                    ; 086D6
    movea.l (a2)+,a0                                    ; 086D8
    move.b  (a2)+,d7                                    ; 086DA
    move.b  (a2)+,d6                                    ; 086DC
    jsr     sub_07C66.l                                 ; 086DE
    move.b  #$2,$d(a6)                                  ; 086E4
    move.w  #$ffaa,d0                                   ; 086EA
    move.w  #$a0,d1                                     ; 086EE
    jsr     sub_079B4.l                                 ; 086F2
    lea.l   $80(a6),a6                                  ; 086F8 objeto_acoplado
    addq.w  #$1,d6                                      ; 086FC
    dbra    d5,loc_086D6                                ; 086FE
    rts                                                 ; 08702
loc_08704:
    cmpa.w  #$d400,a6                                   ; 08704
    bne.b   loc_0870E                                   ; 08708
    clr.b   $ec9f.w                                     ; 0870A magia_em_curso
loc_0870E:
    clr.w   $0.w(a6)                                    ; 0870E flags
    jsr     libera_paleta.l                             ; 08712 Libera a linha de paleta do objeto.
loc_08718:
    jmp     oculta_sprite.l                             ; 08718

* Manipulador de objeto.
magia_fogo_chama_a:
    move.w  #$4,d0                                      ; 0871E
    move.w  #$4,d2                                      ; 08722
    move.w  #$80,d3                                     ; 08726
    move.w  $68(a6),d4                                  ; 0872A caixa
    jsr     sub_0796C.l                                 ; 0872E
    beq.w   loc_0880A                                   ; 08734
    bgt.w   loc_08718                                   ; 08738
    clr.w   $56(a6)                                     ; 0873C
    clr.w   $58(a6)                                     ; 08740 colisao
    lea.l   magia_fogo_chama_b(pc),a0                   ; 08744 magia_fogo_chama_b
    move.l  a0,$2(a6)                                   ; 08748 manipulador
    bra.w   loc_0880A                                   ; 0874C

* Manipulador de objeto.
magia_fogo_chama_b:
    lea.l   magia_fogo_chama_b(pc),a0                   ; 08750 magia_fogo_chama_b
    cmpa.l  $d782.w,a0                                  ; 08754
    beq.b   loc_08770                                   ; 08758
    cmpi.w  #$18,$52(a6)                                ; 0875A
    bcc.b   loc_08766                                   ; 08760
    addq.w  #$1,$52(a6)                                 ; 08762
loc_08766:
    jsr     sub_07B2A.l                                 ; 08766
    bra.w   loc_0880A                                   ; 0876C
loc_08770:
    lea.l   magia_fogo_chama_c(pc),a0                   ; 08770 magia_fogo_chama_c
    move.l  a0,$2(a6)                                   ; 08774 manipulador
    move.w  #$ffd0,$62(a6)                              ; 08778

* Manipulador de objeto.
magia_fogo_chama_c:
    move.w  $5c(a6),d0                                  ; 0877E
    andi.w  #$f,d0                                      ; 08782
    bne.w   loc_087E6                                   ; 08786
    addq.w  #$1,$68(a6)                                 ; 0878A caixa
    addq.w  #$1,$52(a6)                                 ; 0878E
    cmpi.w  #$60,$52(a6)                                ; 08792
    bcs.b   loc_087E6                                   ; 08798
    lea.l   magia_fogo_chama_d(pc),a0                   ; 0879A magia_fogo_chama_d
    move.l  a0,$2(a6)                                   ; 0879E manipulador

* Manipulador de objeto.
magia_fogo_chama_d:
    jsr     restaura_posicao.l                          ; 087A2 Volta a posicao base antes do deslocamento do script.
    addq.w  #$1,$7c(a6)                                 ; 087A8
    addq.w  #$1,$7e(a6)                                 ; 087AC
    cmpi.w  #$d2,$7e(a6)                                ; 087B0
    bcc.w   loc_08704                                   ; 087B6
    move.b  $7c(a6),d0                                  ; 087BA
    move.b  d0,d1                                       ; 087BE
    add.b   $22(a6),d0                                  ; 087C0 estado
    andi.w  #$3,d0                                      ; 087C4
    move.w  d0,$60(a6)                                  ; 087C8
    lsr.b   #$4,d1                                      ; 087CC
    add.b   $22(a6),d1                                  ; 087CE estado
    andi.w  #$1f,d1                                     ; 087D2
    cmpi.w  #$10,d1                                     ; 087D6
    bcs.b   loc_087E2                                   ; 087DA
    subi.w  #$1f,d1                                     ; 087DC
    neg.w   d1                                          ; 087E0
loc_087E2:
    move.w  d1,$62(a6)                                  ; 087E2
loc_087E6:
    jsr     sub_07B2A.l                                 ; 087E6
    moveq   #$1f,d1                                     ; 087EC
    move.w  $14(a6),d0                                  ; 087EE z
    sub.w   $66(a6),d0                                  ; 087F2 altura_do_degrau
    bcs.b   loc_08804                                   ; 087F6
    lsr.b   #$1,d0                                      ; 087F8
    cmp.b   d1,d0                                       ; 087FA
    bcs.b   loc_08802                                   ; 087FC
    moveq   #$0,d0                                      ; 087FE
    bra.b   loc_08806                                   ; 08800
loc_08802:
    sub.b   d0,d1                                       ; 08802
loc_08804:
    move.b  d1,d0                                       ; 08804
loc_08806:
    move.b  d0,$e(a6)                                   ; 08806
loc_0880A:
    move.b  $ec2b.w,d0                                  ; 0880A contador_de_quadros_baixo
    ror.b   #$1,d0                                      ; 0880E
    bcs.w   loc_08718                                   ; 08810
    movea.l $28(a6),a0                                  ; 08814 script
    add.b   $22(a6),d0                                  ; 08818 estado
    andi.w  #$f,d0                                      ; 0881C
    add.w   d0,d0                                       ; 08820
    add.w   d0,d0                                       ; 08822
    adda.w  d0,a0                                       ; 08824
    move.w  (a0)+,$6(a6)                                ; 08826 quadro
    move.b  (a0),$0.w(a6)                               ; 0882A flags
    jmp     desenha_centro.l                            ; 0882E

* Manipulador de objeto.
magia_fogo_coluna:
    addq.w  #$1,$7e(a6)                                 ; 08834
    cmpi.w  #$78,$7e(a6)                                ; 08838
    bcc.w   loc_08704                                   ; 0883E
    cmpi.w  #$1,$d47e.w                                 ; 08842
    bcs.w   loc_08718                                   ; 08848
    bne.b   loc_08858                                   ; 0884C
    move.b  $d478.w,d0                                  ; 0884E
    jsr     toca_som.l                                  ; 08852 Poe o comando D0 na fila $EC40.
loc_08858:
    jsr     restaura_posicao.l                          ; 08858 Volta a posicao base antes do deslocamento do script.
    move.w  $d47e.w,d0                                  ; 0885E
    subi.w  #$1f,d0                                     ; 08862
    bpl.b   loc_0886C                                   ; 08866
    neg.w   d0                                          ; 08868
    bra.b   loc_08872                                   ; 0886A
loc_0886C:
    subi.w  #$3a,d0                                     ; 0886C
    bmi.b   loc_0887E                                   ; 08870
loc_08872:
    btst.b  #$1,d0                                      ; 08872
    beq.w   loc_08718                                   ; 08876
    move.b  d0,$e(a6)                                   ; 0887A
loc_0887E:
    jsr     script_simples_salvando.l                   ; 0887E Salva a posicao base e cai em $BE34.
    jmp     desenha_base_centro.l                       ; 08884

* Manipulador de objeto.
magia_fogo_labareda:
    cmpi.w  #$1,$d47e.w                                 ; 0888A
    bcs.w   loc_08718                                   ; 08890
    bne.b   loc_088A0                                   ; 08894
    move.b  $d478.w,d0                                  ; 08896
    jsr     toca_som.l                                  ; 0889A Poe o comando D0 na fila $EC40.
loc_088A0:
    jsr     restaura_posicao.l                          ; 088A0 Volta a posicao base antes do deslocamento do script.
    move.w  $d47e.w,d0                                  ; 088A6
    cmpi.w  #$d2,d0                                     ; 088AA
    bcc.w   loc_08704                                   ; 088AE
    subi.w  #$1f,d0                                     ; 088B2
    bpl.b   loc_088BC                                   ; 088B6
    neg.w   d0                                          ; 088B8
    bra.b   loc_088C2                                   ; 088BA
loc_088BC:
    subi.w  #$94,d0                                     ; 088BC
    bmi.b   loc_088CE                                   ; 088C0
loc_088C2:
    btst.b  #$1,d0                                      ; 088C2
    beq.w   loc_08718                                   ; 088C6
    move.b  d0,$e(a6)                                   ; 088CA
loc_088CE:
    jsr     script_simples_salvando.l                   ; 088CE Salva a posicao base e cai em $BE34.
    jmp     desenha_base_centro.l                       ; 088D4

* Manipulador de objeto.
magia_fogo_fumaca_a:
    move.w  #$4,d0                                      ; 088DA
    move.w  #$4,d2                                      ; 088DE
    move.w  #$80,d3                                     ; 088E2
    move.w  $68(a6),d4                                  ; 088E6 caixa
    jsr     sub_0796C.l                                 ; 088EA
    bgt.w   loc_08718                                   ; 088F0
    beq.w   loc_0899E                                   ; 088F4
    move.w  #$a0,d0                                     ; 088F8
    btst.b  #$3,$22(a6)                                 ; 088FC estado
    beq.b   loc_0890A                                   ; 08902
    move.w  #$100,$5c(a6)                               ; 08904
loc_0890A:
    clr.w   $58(a6)                                     ; 0890A colisao
    clr.w   $56(a6)                                     ; 0890E
    add.w   $ed32.w,d0                                  ; 08912 camera_x
    move.w  d0,$64(a6)                                  ; 08916 espera
    move.w  #$5,$62(a6)                                 ; 0891A
    move.w  #$18,$58(a6)                                ; 08920 colisao
    lea.l   magia_fogo_fumaca_b(pc),a0                  ; 08926 magia_fogo_fumaca_b
    move.l  a0,$2(a6)                                   ; 0892A manipulador
    bra.w   loc_0899E                                   ; 0892E

* Manipulador de objeto.
magia_fogo_fumaca_b:
    cmpi.w  #$a4,$52(a6)                                ; 08932
    bcs.b   loc_0897A                                   ; 08938
    bne.b   loc_08968                                   ; 0893A
    move.w  #$1,$62(a6)                                 ; 0893C
    btst.b  #$3,$22(a6)                                 ; 08942 estado
    beq.b   loc_0897A                                   ; 08948
    move.b  #$ff,$7c(a6)                                ; 0894A
    move.l  $38(a6),d0                                  ; 08950 registro_de_ia
    beq.w   loc_08704                                   ; 08954
    move.l  d0,$28(a6)                                  ; 08958 script
    move.b  #$20,$e(a6)                                 ; 0895C
    move.b  #$2,$d(a6)                                  ; 08962
loc_08968:
    btst.b  #$3,$22(a6)                                 ; 08968 estado
    beq.b   loc_0897A                                   ; 0896E
    subq.b  #$1,$e(a6)                                  ; 08970
    bpl.b   loc_0897A                                   ; 08974
    clr.b   $e(a6)                                      ; 08976
loc_0897A:
    addq.w  #$1,$52(a6)                                 ; 0897A
    btst.b  #$0,$53(a6)                                 ; 0897E
    bne.b   loc_0898A                                   ; 08984
    subq.w  #$1,$68(a6)                                 ; 08986 caixa
loc_0898A:
    addq.w  #$1,$7e(a6)                                 ; 0898A
    cmpi.w  #$dc,$7e(a6)                                ; 0898E
    bcc.w   loc_08704                                   ; 08994
    jsr     sub_07B1A.l                                 ; 08998
loc_0899E:
    tst.b   $7c(a6)                                     ; 0899E
    bmi.b   loc_08A1C                                   ; 089A2
    moveq   #$0,d0                                      ; 089A4
    move.w  $14(a6),d0                                  ; 089A6 z
    sub.w   $66(a6),d0                                  ; 089AA altura_do_degrau
    bcc.b   loc_089C4                                   ; 089AE
    neg.w   d0                                          ; 089B0
    divu.w  #$10,d0                                     ; 089B2
    addi.b  #$10,d0                                     ; 089B6
    cmpi.b  #$20,d0                                     ; 089BA
    bcs.b   loc_089D2                                   ; 089BE
    moveq   #$1f,d0                                     ; 089C0
    bra.b   loc_089D2                                   ; 089C2
loc_089C4:
    moveq   #$10,d1                                     ; 089C4
    divu.w  #$8,d0                                      ; 089C6
    sub.b   d0,d1                                       ; 089CA
    bcc.b   loc_089D0                                   ; 089CC
    moveq   #$0,d1                                      ; 089CE
loc_089D0:
    move.b  d1,d0                                       ; 089D0
loc_089D2:
    move.b  d0,$e(a6)                                   ; 089D2
    move.b  $22(a6),d1                                  ; 089D6 estado
    andi.b  #$7,d1                                      ; 089DA
    bne.b   loc_08A1C                                   ; 089DE
    cmpi.l  #$88da,$2(a6)                               ; 089E0 manipulador
    beq.b   loc_089FE                                   ; 089E8
    clr.b   $c(a6)                                      ; 089EA direcao(b7)/costas(b4)
    move.w  $5c(a6),d0                                  ; 089EE
    btst.b  #$8,d0                                      ; 089F2
    beq.b   loc_089FE                                   ; 089F6
    move.b  #$80,$c(a6)                                 ; 089F8 direcao(b7)/costas(b4)
loc_089FE:
    lea.l   script_09056(pc),a0                         ; 089FE script_09056
    tst.w   $56(a6)                                     ; 08A02
    bmi.b   loc_08A14                                   ; 08A06
    bne.b   loc_08A18                                   ; 08A08
    subi.w  #$80,d0                                     ; 08A0A
    btst.b  #$8,d0                                      ; 08A0E
    beq.b   loc_08A18                                   ; 08A12
loc_08A14:
    lea.l   script_09070(pc),a0                         ; 08A14 script_09070
loc_08A18:
    move.l  a0,$28(a6)                                  ; 08A18 script
loc_08A1C:
    jsr     script_simples_salvando.l                   ; 08A1C Salva a posicao base e cai em $BE34.
    jmp     desenha_centro.l                            ; 08A22

* Manipulador de objeto.
magia_fogo_cupula_de_lava:
    addq.w  #$1,$7e(a6)                                 ; 08A28
    cmpi.w  #$d2,$7e(a6)                                ; 08A2C
    bcc.w   loc_08704                                   ; 08A32
    jsr     restaura_posicao.l                          ; 08A36 Volta a posicao base antes do deslocamento do script.
    move.w  #$80,d0                                     ; 08A3C
    cmpi.w  #$1000,$7c(a6)                              ; 08A40
    bcc.b   loc_08A4C                                   ; 08A46
    move.w  #$18,d0                                     ; 08A48
loc_08A4C:
    sub.w   d0,$7c(a6)                                  ; 08A4C
    bpl.b   loc_08A56                                   ; 08A50
    clr.w   $7c(a6)                                     ; 08A52
loc_08A56:
    move.b  $7c(a6),$e(a6)                              ; 08A56
    cmpa.w  #$d400,a6                                   ; 08A5C
    bne.b   loc_08A66                                   ; 08A60
    bsr.w   sub_08AFA                                   ; 08A62
loc_08A66:
    move.w  $7e(a6),d0                                  ; 08A66
loc_08A6A:
    subi.w  #$e,d0                                      ; 08A6A
    bcc.b   loc_08A6A                                   ; 08A6E
    addi.w  #$e,d0                                      ; 08A70
    lea.l   loc_090A4(pc),a0                            ; 08A74
    move.b  (a0,d0.w),$b(a6)                            ; 08A78 paleta
    jsr     libera_paleta.l                             ; 08A7E Libera a linha de paleta do objeto.
    jsr     aloca_paleta.l                              ; 08A84 Procura ou carrega a paleta +$0B numa das linhas do hardware.
    jsr     script_simples_salvando.l                   ; 08A8A Salva a posicao base e cai em $BE34.
    move.w  $40(a6),d0                                  ; 08A90 vel_x
    add.w   d0,$10(a6)                                  ; 08A94 x
    lea.l   loc_090B2(pc),a0                            ; 08A98
    moveq   #$0,d0                                      ; 08A9C
    move.b  $e(a6),d0                                   ; 08A9E
    move.b  (a0,d0.w),d0                                ; 08AA2
    ext.w   d0                                          ; 08AA6
    add.w   d0,$18(a6)                                  ; 08AA8 y
    jmp     desenha_lado.l                              ; 08AAC

* Manipulador de objeto.
magia_fogo_fumaca_da_cupula:
    addq.w  #$1,$7e(a6)                                 ; 08AB2
    cmpi.w  #$d2,$7e(a6)                                ; 08AB6
    bcc.w   loc_08704                                   ; 08ABC
    jsr     restaura_posicao.l                          ; 08AC0 Volta a posicao base antes do deslocamento do script.
    move.w  #$80,d0                                     ; 08AC6
    cmpi.w  #$1000,$7c(a6)                              ; 08ACA
    bcc.b   loc_08AD6                                   ; 08AD0
    move.w  #$18,d0                                     ; 08AD2
loc_08AD6:
    sub.w   d0,$7c(a6)                                  ; 08AD6
    bpl.b   loc_08AE0                                   ; 08ADA
    clr.w   $7c(a6)                                     ; 08ADC
loc_08AE0:
    move.b  $7c(a6),$e(a6)                              ; 08AE0
    jsr     script_simples_salvando.l                   ; 08AE6 Salva a posicao base e cai em $BE34.
    move.w  $40(a6),d0                                  ; 08AEC vel_x
    add.w   d0,$10(a6)                                  ; 08AF0 x
    jmp     desenha_lado.l                              ; 08AF4

sub_08AFA:
    lea.l   $d600.w,a5                                  ; 08AFA
    moveq   #$0,d6                                      ; 08AFE
    moveq   #$3,d2                                      ; 08B00
loc_08B02:
    tst.w   $0.w(a5)                                    ; 08B02
    bmi.b   loc_08B14                                   ; 08B06
    tst.w   $80(a5)                                     ; 08B08
    bmi.b   loc_08B14                                   ; 08B0C
    tst.w   $100(a5)                                    ; 08B0E
    bpl.b   loc_08B20                                   ; 08B12
loc_08B14:
    addq.w  #$1,d6                                      ; 08B14
    lea.l   $180(a5),a5                                 ; 08B16
    dbra    d2,loc_08B02                                ; 08B1A
    rts                                                 ; 08B1E
loc_08B20:
    exg     a5,a6                                       ; 08B20
    moveq   #$2,d7                                      ; 08B22
    lea.l   loc_090F6(pc),a2                            ; 08B24
loc_08B28:
    cmpi.w  #$2,d7                                      ; 08B28
    bne.b   loc_08B46                                   ; 08B2C
    jsr     aleatorio.l                                 ; 08B2E Gerador pseudoaleatorio.
    andi.w  #$7,d0                                      ; 08B34
    bne.w   loc_08C00                                   ; 08B38
    move.b  #$bd,d0                                     ; 08B3C
    jsr     toca_som.l                                  ; 08B40 Poe o comando D0 na fila $EC40.
loc_08B46:
    move.w  d7,-(a7)                                    ; 08B46
    movea.l (a2)+,a0                                    ; 08B48
    move.b  (a2)+,d7                                    ; 08B4A
    move.b  (a2)+,d6                                    ; 08B4C
    move.l  $ec14.w,d1                                  ; 08B4E
    lea.l   magia_terra_pedra_a(pc),a1                  ; 08B52 magia_terra_pedra_a
    move.b  #$20,$7c(a6)                                ; 08B56
    move.b  $7c(a6),$e(a6)                              ; 08B5C
    move.b  d6,d0                                       ; 08B62
    lsl.b   #$2,d0                                      ; 08B64
    add.b   d0,$7c(a6)                                  ; 08B66
    move.b  $e(a5),$7d(a6)                              ; 08B6A
    move.w  $10(a5),d2                                  ; 08B70
    move.w  $14(a5),d3                                  ; 08B74
    move.w  $18(a5),d4                                  ; 08B78
    addq.w  #$2,d3                                      ; 08B7C
    subi.w  #$44,d4                                     ; 08B7E
    movem.w d2-d4,-(a7)                                 ; 08B82
    jsr     sub_07C42.l                                 ; 08B86
    movem.w (a7)+,d2-d4/d7                              ; 08B8C
    move.l  $ec14.w,d1                                  ; 08B90
    move.l  d1,d0                                       ; 08B94
    ror.w   #$4,d1                                      ; 08B96
    swap    d0                                          ; 08B98
    andi.w  #$1ff,d1                                    ; 08B9A
    subi.w  #$40,d1                                     ; 08B9E
    andi.w  #$ff,d0                                     ; 08BA2
    subi.w  #$60,d0                                     ; 08BA6
    jsr     sub_0799A.l                                 ; 08BAA
    clr.w   $58(a6)                                     ; 08BB0 colisao
    move.b  #$20,$c(a6)                                 ; 08BB4 direcao(b7)/costas(b4)
    tst.w   d4                                          ; 08BBA
    bpl.b   loc_08BD0                                   ; 08BBC
    move.w  #$80,$58(a6)                                ; 08BBE colisao
    lea.l   magia_terra_pedra_b(pc),a0                  ; 08BC4 magia_terra_pedra_b
    move.l  a0,$2(a6)                                   ; 08BC8 manipulador
    clr.b   $c(a6)                                      ; 08BCC direcao(b7)/costas(b4)
loc_08BD0:
    move.w  $64(a6),d2                                  ; 08BD0 espera
    sub.w   $2c(a6),d2                                  ; 08BD4 x_base
    asl.w   #$3,d2                                      ; 08BD8
    move.w  d2,$40(a6)                                  ; 08BDA vel_x
    bmi.b   loc_08BE6                                   ; 08BDE
    bset.b  #$7,$c(a6)                                  ; 08BE0 direcao(b7)/costas(b4)
loc_08BE6:
    move.w  d6,d0                                       ; 08BE6
    add.w   d0,d0                                       ; 08BE8
    add.w   d0,d0                                       ; 08BEA
    add.w   d0,$58(a6)                                  ; 08BEC colisao
    add.w   d0,d0                                       ; 08BF0
    add.w   d0,$58(a6)                                  ; 08BF2 colisao
    lea.l   $80(a6),a6                                  ; 08BF6 objeto_acoplado
    addq.w  #$1,d6                                      ; 08BFA
    dbra    d7,loc_08B28                                ; 08BFC
loc_08C00:
    exg     a5,a6                                       ; 08C00
    rts                                                 ; 08C02

* Manipulador de objeto.
magia_terra_pedra_a:
    move.w  #$4,d0                                      ; 08C04
    move.w  #$ff84,d2                                   ; 08C08
    move.w  #$0,d3                                      ; 08C0C
    move.w  $6e(a6),d4                                  ; 08C10
    bra.b   loc_08C26                                   ; 08C14

* Manipulador de objeto.
magia_terra_pedra_b:
    move.w  #$4,d0                                      ; 08C16
    move.w  #$4,d2                                      ; 08C1A
    move.w  #$80,d3                                     ; 08C1E
    move.w  $68(a6),d4                                  ; 08C22 caixa
loc_08C26:
    jsr     sub_0796C.l                                 ; 08C26
    blt.w   loc_08704                                   ; 08C2C
    bgt.w   loc_08718                                   ; 08C30
    addq.w  #$1,$30(a6)                                 ; 08C34 z_base
    btst.b  #$3,$0.w(a6)                                ; 08C38 flags
    bne.b   loc_08C4A                                   ; 08C3E
    bset.b  #$7,$22(a6)                                 ; 08C40 estado
    bne.w   loc_08704                                   ; 08C46
loc_08C4A:
    tst.b   $e(a6)                                      ; 08C4A
    beq.w   loc_08718                                   ; 08C4E
    cmpi.b  #$41,$b(a6)                                 ; 08C52 paleta
    beq.b   loc_08C7E                                   ; 08C58
    move.b  $7c(a6),d0                                  ; 08C5A
    cmp.b   $7d(a6),d0                                  ; 08C5E
    ble.b   loc_08C72                                   ; 08C62
    subq.b  #$1,d0                                      ; 08C64
    move.b  d0,$7c(a6)                                  ; 08C66
    cmpi.b  #$20,d0                                     ; 08C6A
    bcs.b   loc_08C72                                   ; 08C6E
    moveq   #$1f,d0                                     ; 08C70
loc_08C72:
    move.b  d0,$e(a6)                                   ; 08C72
    jsr     script_simples_salvando.l                   ; 08C76 Salva a posicao base e cai em $BE34.
    bra.b   loc_08C82                                   ; 08C7C
loc_08C7E:
    subq.b  #$2,$e(a6)                                  ; 08C7E
loc_08C82:
    move.w  $d478.w,d0                                  ; 08C82
    add.w   d0,$18(a6)                                  ; 08C86 y
    jmp     desenha_centro.l                            ; 08C8A

sub_08C90:
    bset.b  #$5,$22(a6)                                 ; 08C90 estado
    bset.b  #$4,$22(a6)                                 ; 08C96 estado
    bne.b   loc_08CB2                                   ; 08C9C
    lea.l   script_0917E(pc),a0                         ; 08C9E script_0917E
    move.l  a0,$28(a6)                                  ; 08CA2 script
    clr.b   $23(a6)                                     ; 08CA6 passo_do_script
    move.b  #$1,$24(a6)                                 ; 08CAA duracao_do_passo
    bra.b   loc_08CC2                                   ; 08CB0
loc_08CB2:
    tst.b   $23(a6)                                     ; 08CB2 passo_do_script
    bne.b   loc_08CC2                                   ; 08CB6
    cmpi.b  #$1,$24(a6)                                 ; 08CB8 duracao_do_passo
    beq.w   loc_08704                                   ; 08CBE
loc_08CC2:
    jsr     script_simples_salvando.l                   ; 08CC2 Salva a posicao base e cai em $BE34.
    jmp     desenha_base_centro.l                       ; 08CC8

* Manipulador de objeto.
magia_fogo_parede_de_chamas:
    addq.w  #$1,$7e(a6)                                 ; 08CCE
    cmpi.w  #$96,$7e(a6)                                ; 08CD2
    bcc.w   loc_08704                                   ; 08CD8
    jsr     restaura_posicao.l                          ; 08CDC Volta a posicao base antes do deslocamento do script.
    btst.b  #$5,$22(a6)                                 ; 08CE2 estado
    bne.b   sub_08C90                                   ; 08CE8
    btst.b  #$7,$22(a6)                                 ; 08CEA estado
    beq.b   loc_08D0E                                   ; 08CF0
    move.b  $58(a6),d7                                  ; 08CF2 colisao
    andi.b  #$dc,d7                                     ; 08CF6
    bne.b   loc_08D28                                   ; 08CFA
    bclr.b  #$7,$22(a6)                                 ; 08CFC estado
    move.w  #$40,$4e(a6)                                ; 08D02
    clr.w   $4c(a6)                                     ; 08D08 vel_y
    bra.b   loc_08D5A                                   ; 08D0C
loc_08D0E:
    bsr.w   sub_08E56                                   ; 08D0E
    bcs.w   loc_08D88                                   ; 08D12
    move.b  $58(a6),d7                                  ; 08D16 colisao
    andi.b  #$cc,d7                                     ; 08D1A
    beq.b   loc_08D5A                                   ; 08D1E
    btst.b  #$4,$58(a6)                                 ; 08D20 colisao
    beq.b   loc_08D5A                                   ; 08D26
loc_08D28:
    andi.b  #$c0,d7                                     ; 08D28
    beq.b   loc_08D4A                                   ; 08D2C
    andi.b  #$40,d7                                     ; 08D2E
    beq.b   loc_08D3C                                   ; 08D32
    jsr     sub_07A50.l                                 ; 08D34
    bra.b   loc_08D42                                   ; 08D3A
loc_08D3C:
    jsr     sub_07A6A.l                                 ; 08D3C
loc_08D42:
    cmpi.b  #$b,d1                                      ; 08D42
    bcc.w   sub_08C90                                   ; 08D46
loc_08D4A:
    bset.b  #$7,$22(a6)                                 ; 08D4A estado
    clr.w   $4e(a6)                                     ; 08D50
    move.w  #$fc00,$4c(a6)                              ; 08D54 vel_y
loc_08D5A:
    movea.l a0,a1                                       ; 08D5A
    jsr     sub_07A7E.l                                 ; 08D5C
    move.w  d0,d3                                       ; 08D62
    movea.l a1,a0                                       ; 08D64
    jsr     sub_07AA4.l                                 ; 08D66
    sub.w   d3,d0                                       ; 08D6C
    andi.l  #$ffff,d0                                   ; 08D6E
    divu.w  #$5,d0                                      ; 08D74
    move.b  $22(a6),d1                                  ; 08D78 estado
    andi.b  #$7,d1                                      ; 08D7C
loc_08D80:
    subq.b  #$1,d1                                      ; 08D80
    bcs.b   loc_08DB4                                   ; 08D82
    add.w   d0,d3                                       ; 08D84
    bra.b   loc_08D80                                   ; 08D86
loc_08D88:
    bset.b  #$6,$22(a6)                                 ; 08D88 estado
    bne.b   loc_08DE0                                   ; 08D8E
    move.w  #$180,$40(a6)                               ; 08D90 vel_x
    move.w  #$c,$42(a6)                                 ; 08D96 acel_x
    move.w  #$400,$44(a6)                               ; 08D9C alvo_vel_x
    btst.b  #$3,$22(a6)                                 ; 08DA2 estado
    beq.b   loc_08DE0                                   ; 08DA8
    neg.w   $40(a6)                                     ; 08DAA vel_x
    neg.w   $44(a6)                                     ; 08DAE alvo_vel_x
    bra.b   loc_08DE0                                   ; 08DB2
loc_08DB4:
    addi.w  #$1000,d3                                   ; 08DB4
    clr.w   $46(a6)                                     ; 08DB8 vel_z
    move.w  #$300,d1                                    ; 08DBC
    sub.w   $14(a6),d3                                  ; 08DC0 z
    beq.b   loc_08D88                                   ; 08DC4
    bcc.b   loc_08DCC                                   ; 08DC6
    neg.w   d1                                          ; 08DC8
    neg.w   d3                                          ; 08DCA
loc_08DCC:
    cmpi.w  #$2,d3                                      ; 08DCC
    bcc.b   loc_08DDC                                   ; 08DD0
    add.w   $14(a6),d3                                  ; 08DD2 z
    move.w  d3,$14(a6)                                  ; 08DD6 z
    bra.b   loc_08D88                                   ; 08DDA
loc_08DDC:
    move.w  d1,$46(a6)                                  ; 08DDC vel_z
loc_08DE0:
    btst.b  #$6,$22(a6)                                 ; 08DE0 estado
    beq.b   loc_08E00                                   ; 08DE6
    tst.w   $40(a6)                                     ; 08DE8 vel_x
    bne.b   loc_08E00                                   ; 08DEC
    move.w  #$100,$40(a6)                               ; 08DEE vel_x
    btst.b  #$3,$22(a6)                                 ; 08DF4 estado
    beq.b   loc_08E00                                   ; 08DFA
    neg.w   $40(a6)                                     ; 08DFC vel_x
loc_08E00:
    jsr     sub_045BE.l                                 ; 08E00
    jsr     integra_posicao.l                           ; 08E06 Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    bsr.b   sub_08E56                                   ; 08E0C
    bcc.b   loc_08E26                                   ; 08E0E
    move.w  #$1320,d0                                   ; 08E10
    move.w  d0,$18(a6)                                  ; 08E14 y
    move.w  d0,$34(a6)                                  ; 08E18 y_base
    move.w  d0,$20(a6)                                  ; 08E1C
    move.w  d0,$54(a6)                                  ; 08E20 altura_do_chao
    bra.b   loc_08E2C                                   ; 08E24
loc_08E26:
    jsr     colisao_cenario.l                           ; 08E26 Compara com o mapa de alturas.
loc_08E2C:
    jsr     script_simples_salvando.l                   ; 08E2C Salva a posicao base e cai em $BE34.
    moveq   #$c,d2                                      ; 08E32
    jsr     sub_07A20.l                                 ; 08E34
    bcc.b   loc_08E46                                   ; 08E3A
    btst.b  #$3,$0.w(a6)                                ; 08E3C flags
    beq.w   loc_08718                                   ; 08E42
loc_08E46:
    subq.b  #$1,$e(a6)                                  ; 08E46
    bcc.b   loc_08E50                                   ; 08E4A
    clr.b   $e(a6)                                      ; 08E4C
loc_08E50:
    jmp     desenha_base_centro.l                       ; 08E50

sub_08E56:
    move.w  $10(a6),d1                                  ; 08E56 x
    sub.w   $ed32.w,d1                                  ; 08E5A camera_x

sub_08E5E:
    add.w   $ed3c.w,d1                                  ; 08E5E
    cmpi.w  #$32a0,d1                                   ; 08E62
    bcs.b   loc_08E74                                   ; 08E66
    cmpi.w  #$3310,d1                                   ; 08E68
    bcc.b   loc_08E74                                   ; 08E6C
    move.w  #$1,ccr                                     ; 08E6E
    rts                                                 ; 08E72
loc_08E74:
    move.w  #$0,ccr                                     ; 08E74
    rts                                                 ; 08E78

* Manipulador de objeto.
magia_dragao_mandibula:
    addq.w  #$1,$7e(a6)                                 ; 08E7A
    cmpi.w  #$14a,$7e(a6)                               ; 08E7E
    bcc.w   loc_08704                                   ; 08E84
    jsr     restaura_posicao.l                          ; 08E88 Volta a posicao base antes do deslocamento do script.
    cmpi.w  #$122,$7e(a6)                               ; 08E8E
    bne.b   loc_08EAA                                   ; 08E94
    bset.b  #$5,$22(a6)                                 ; 08E96 estado
    move.w  #$40,$4e(a6)                                ; 08E9C
    move.w  #$f800,$50(a6)                              ; 08EA2
    bra.b   loc_08EE0                                   ; 08EA8
loc_08EAA:
    tst.w   $4c(a6)                                     ; 08EAA vel_y
    bne.b   loc_08EC4                                   ; 08EAE
    bset.b  #$7,$22(a6)                                 ; 08EB0 estado
    bne.b   loc_08EE0                                   ; 08EB6
    move.w  #$8,$4e(a6)                                 ; 08EB8
    move.w  #$ff60,$50(a6)                              ; 08EBE
loc_08EC4:
    cmpi.w  #$ff60,$4c(a6)                              ; 08EC4 vel_y
    bne.b   loc_08EE0                                   ; 08ECA
    clr.w   $50(a6)                                     ; 08ECC
    bset.b  #$6,$22(a6)                                 ; 08ED0 estado
    move.b  #$4f,d0                                     ; 08ED6
    jsr     toca_som.l                                  ; 08EDA Poe o comando D0 na fila $EC40.
loc_08EE0:
    jsr     acelera_x.l                                 ; 08EE0 Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     sub_045EC.l                                 ; 08EE6
    jsr     integra_posicao.l                           ; 08EEC Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    bra.w   loc_08F7C                                   ; 08EF2

* Manipulador de objeto.
magia_dragao_cabeca:
    addq.w  #$1,$7e(a6)                                 ; 08EF6
    cmpi.w  #$14a,$7e(a6)                               ; 08EFA
    bcc.w   loc_08704                                   ; 08F00
    lea.l   $d400.w,a0                                  ; 08F04
    move.w  $2c(a0),$10(a6)                             ; 08F08 x
    move.w  $30(a0),$14(a6)                             ; 08F0E z
    move.w  $34(a0),$18(a6)                             ; 08F14 y
    bra.b   loc_08F7C                                   ; 08F1A

* Manipulador de objeto.
magia_dragao_sopro:
    lea.l   $d400.w,a0                                  ; 08F1C
    btst.b  #$6,$22(a0)                                 ; 08F20
    bne.b   loc_08F2A                                   ; 08F26
    rts                                                 ; 08F28
loc_08F2A:
    move.w  $2c(a0),$10(a6)                             ; 08F2A x
    move.w  $30(a0),$14(a6)                             ; 08F30 z
    move.w  $34(a0),$18(a6)                             ; 08F36 y
    tst.b   $23(a6)                                     ; 08F3C passo_do_script
    bne.b   loc_08F7C                                   ; 08F40
    cmpi.b  #$1,$24(a6)                                 ; 08F42 duracao_do_passo
    bne.b   loc_08F7C                                   ; 08F48
    btst.b  #$5,$22(a0)                                 ; 08F4A
    beq.b   loc_08F66                                   ; 08F50
    bset.b  #$7,$46(a6)                                 ; 08F52 vel_z
    bne.w   loc_08704                                   ; 08F58
    cmpi.b  #$1,$22(a6)                                 ; 08F5C estado
    bne.b   loc_08F72                                   ; 08F62
    bra.b   loc_08F72                                   ; 08F64
loc_08F66:
    addq.w  #$1,$46(a6)                                 ; 08F66 vel_z
    cmpi.w  #$2,$46(a6)                                 ; 08F6A vel_z
    bne.b   loc_08F7C                                   ; 08F70
loc_08F72:
    movea.l $28(a6),a0                                  ; 08F72 script
    adda.w  -(a0),a0                                    ; 08F76
    move.l  a0,$28(a6)                                  ; 08F78 script
loc_08F7C:
    jsr     script_simples_salvando.l                   ; 08F7C Salva a posicao base e cai em $BE34.
    jmp     desenha_base_centro.l                       ; 08F82
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 08F88
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71   ; 08F98
script_08FA6:
* script de 4 bytes por passo, 16 passos
    dc.b    $00,$DD,$88,$00                                     ; dur 2 dx 0 dy 0 quadro 221
    dc.b    $00,$DE,$88,$00                                     ; dur 2 dx 0 dy 0 quadro 222
    dc.b    $00,$DF,$88,$00                                     ; dur 2 dx 0 dy 0 quadro 223
    dc.b    $00,$E0,$88,$00                                     ; dur 2 dx 0 dy 0 quadro 224
    dc.b    $00,$E0,$89,$00                                     ; dur 2 dx 0 dy 0 quadro 224
    dc.b    $00,$DF,$89,$00                                     ; dur 2 dx 0 dy 0 quadro 223
    dc.b    $00,$DE,$89,$00                                     ; dur 2 dx 0 dy 0 quadro 222
    dc.b    $00,$DD,$89,$00                                     ; dur 2 dx 0 dy 0 quadro 221
    dc.b    $00,$DD,$89,$00                                     ; dur 2 dx 0 dy 0 quadro 221
    dc.b    $00,$DE,$89,$00                                     ; dur 2 dx 0 dy 0 quadro 222
    dc.b    $00,$DF,$89,$00                                     ; dur 2 dx 0 dy 0 quadro 223
    dc.b    $00,$E0,$89,$00                                     ; dur 2 dx 0 dy 0 quadro 224
    dc.b    $00,$E0,$88,$00                                     ; dur 2 dx 0 dy 0 quadro 224
    dc.b    $00,$DF,$88,$00                                     ; dur 2 dx 0 dy 0 quadro 223
    dc.b    $00,$DE,$88,$00                                     ; dur 2 dx 0 dy 0 quadro 222
    dc.b    $00,$DD,$88,$00                                     ; dur 2 dx 0 dy 0 quadro 221
script_08FE6:
* script de 8 bytes por passo, 4 passos
    dc.w    4
    dc.b    $04,$00,$00,$00,$00,$08,$00,$61                     ; dur 4 dx 0 dy 8 quadro 97
    dc.b    $04,$00,$00,$00,$00,$08,$00,$5E                     ; dur 4 dx 0 dy 8 quadro 94
    dc.b    $04,$00,$00,$00,$00,$08,$00,$5F                     ; dur 4 dx 0 dy 8 quadro 95
    dc.b    $04,$00,$00,$00,$00,$08,$00,$60                     ; dur 4 dx 0 dy 8 quadro 96
script_09008:
* script de 8 bytes por passo, 3 passos
    dc.w    3
    dc.b    $01,$00,$00,$00,$00,$0A,$02,$85                     ; dur 1 dx 0 dy 10 quadro 645
    dc.b    $01,$00,$00,$00,$00,$0A,$02,$83                     ; dur 1 dx 0 dy 10 quadro 643
    dc.b    $01,$00,$00,$00,$00,$0A,$02,$84                     ; dur 1 dx 0 dy 10 quadro 644
script_09022:
* script de 8 bytes por passo, 2 passos
    dc.w    2
    dc.b    $02,$01,$00,$00,$00,$00,$01,$BF                     ; dur 2 dx 0 dy 0 quadro 447
    dc.b    $02,$00,$00,$00,$00,$00,$01,$BF                     ; dur 2 dx 0 dy 0 quadro 447
script_09034:
* script de 8 bytes por passo, 4 passos
    dc.w    4
    dc.b    $02,$01,$00,$00,$00,$00,$01,$C1                     ; dur 2 dx 0 dy 0 quadro 449
    dc.b    $02,$00,$00,$00,$00,$00,$01,$C0                     ; dur 2 dx 0 dy 0 quadro 448
    dc.b    $02,$00,$00,$00,$00,$00,$01,$C1                     ; dur 2 dx 0 dy 0 quadro 449
    dc.b    $02,$01,$00,$00,$00,$00,$01,$C0                     ; dur 2 dx 0 dy 0 quadro 448
script_09056:
* script de 8 bytes por passo, 3 passos
    dc.w    3
    dc.b    $02,$00,$00,$00,$00,$00,$00,$6E                     ; dur 2 dx 0 dy 0 quadro 110
    dc.b    $02,$00,$00,$00,$00,$00,$00,$6C                     ; dur 2 dx 0 dy 0 quadro 108
    dc.b    $02,$00,$00,$00,$00,$00,$00,$6D                     ; dur 2 dx 0 dy 0 quadro 109
script_09070:
* script de 8 bytes por passo, 3 passos
    dc.w    3
    dc.b    $02,$00,$00,$00,$00,$00,$00,$6B                     ; dur 2 dx 0 dy 0 quadro 107
    dc.b    $02,$00,$00,$00,$00,$00,$00,$69                     ; dur 2 dx 0 dy 0 quadro 105
    dc.b    $02,$00,$00,$00,$00,$00,$00,$6A                     ; dur 2 dx 0 dy 0 quadro 106
script_0908A:
* script de 8 bytes por passo, 3 passos
    dc.w    3
    dc.b    $02,$00,$00,$00,$00,$00,$02,$0C                     ; dur 2 dx 0 dy 0 quadro 524
    dc.b    $02,$00,$00,$00,$00,$00,$02,$0A                     ; dur 2 dx 0 dy 0 quadro 522
    dc.b    $02,$00,$00,$00,$00,$00,$02,$0B                     ; dur 2 dx 0 dy 0 quadro 523
loc_090A4:
    dc.w    $2728,$292A,$2B2C,$2D2E,$2F30,$3132,$3334   ; 090A4
loc_090B2:
    dc.w    $0001,$0202,$0304,$0404,$0505,$0506,$0707,$0708; 090B2
    dc.w    $0909,$090A,$0A0A,$0B0B,$0C0C,$0C0C,$0C0D,$0D0E; 090C2
script_090D2:
* script de 8 bytes por passo, 1 passos
    dc.w    1
    dc.b    $01,$00,$00,$00,$FF,$E5,$02,$06                     ; dur 1 dx 0 dy -27 quadro 518
script_090DC:
* script de 8 bytes por passo, 3 passos
    dc.w    3
    dc.b    $08,$00,$00,$00,$00,$00,$02,$09                     ; dur 8 dx 0 dy 0 quadro 521
    dc.b    $08,$00,$00,$00,$00,$00,$02,$07                     ; dur 8 dx 0 dy 0 quadro 519
    dc.b    $08,$00,$00,$00,$00,$00,$02,$08                     ; dur 8 dx 0 dy 0 quadro 520
loc_090F6:
    dc.w    $0000,$9108,$2400,$0000,$9122,$3501,$0000,$9134; 090F6
    dc.w    $3502                                       ; 09106
script_09108:
* script de 8 bytes por passo, 3 passos
    dc.w    3
    dc.b    $02,$00,$00,$00,$00,$00,$02,$A5                     ; dur 2 dx 0 dy 0 quadro 677
    dc.b    $02,$00,$00,$00,$00,$00,$02,$A3                     ; dur 2 dx 0 dy 0 quadro 675
    dc.b    $02,$00,$00,$00,$00,$00,$02,$A4                     ; dur 2 dx 0 dy 0 quadro 676
script_09122:
* script de 8 bytes por passo, 2 passos
    dc.w    2
    dc.b    $02,$01,$00,$00,$00,$00,$00,$62                     ; dur 2 dx 0 dy 0 quadro 98
    dc.b    $02,$00,$00,$00,$00,$00,$00,$62                     ; dur 2 dx 0 dy 0 quadro 98
script_09134:
* script de 8 bytes por passo, 2 passos
    dc.w    2
    dc.b    $02,$00,$00,$00,$00,$00,$00,$64                     ; dur 2 dx 0 dy 0 quadro 100
    dc.b    $02,$00,$00,$00,$00,$00,$00,$63                     ; dur 2 dx 0 dy 0 quadro 99
    dc.w    $0104,$0206,$0300                           ; 09146
script_0914C:
* script de 8 bytes por passo, 6 passos
    dc.w    6
    dc.b    $03,$01,$00,$00,$00,$08,$02,$94                     ; dur 3 dx 0 dy 8 quadro 660
    dc.b    $03,$01,$00,$00,$00,$08,$02,$93                     ; dur 3 dx 0 dy 8 quadro 659
    dc.b    $03,$01,$00,$00,$00,$08,$02,$94                     ; dur 3 dx 0 dy 8 quadro 660
    dc.b    $03,$01,$00,$00,$00,$08,$02,$95                     ; dur 3 dx 0 dy 8 quadro 661
    dc.b    $03,$01,$00,$00,$00,$08,$02,$96                     ; dur 3 dx 0 dy 8 quadro 662
    dc.b    $03,$01,$00,$00,$00,$08,$02,$95                     ; dur 3 dx 0 dy 8 quadro 661
script_0917E:
* script de 8 bytes por passo, 4 passos
    dc.w    4
    dc.b    $06,$01,$00,$00,$00,$08,$02,$9A                     ; dur 6 dx 0 dy 8 quadro 666
    dc.b    $06,$01,$00,$00,$00,$08,$02,$97                     ; dur 6 dx 0 dy 8 quadro 663
    dc.b    $06,$01,$00,$00,$00,$08,$02,$98                     ; dur 6 dx 0 dy 8 quadro 664
    dc.b    $06,$01,$00,$00,$00,$08,$02,$99                     ; dur 6 dx 0 dy 8 quadro 665
loc_091A0:
    dc.w    $0000,$8E7A,$0000,$91FA,$5100,$0000,$8F1C,$0000; 091A0
    dc.w    $9206,$5201,$0000,$8F1C,$0000,$9222,$5202,$0000; 091B0
    dc.w    $8F1C,$0000,$9236,$5203,$0000,$8F1C,$0000,$9242; 091C0
    dc.w    $5204,$0000,$8EF6,$0000,$91F0,$5105,$0000,$8EF6; 091D0
    dc.w    $0000,$91E6,$5106                           ; 091E0
script_091E6:
* script de 8 bytes por passo, 1 passos
    dc.w    1
    dc.b    $01,$00,$00,$00,$00,$00,$02,$A6                     ; dur 1 dx 0 dy 0 quadro 678
script_091F0:
* script de 8 bytes por passo, 1 passos
    dc.w    1
    dc.b    $01,$00,$FF,$D1,$00,$2B,$02,$A7                     ; dur 1 dx -47 dy 43 quadro 679
script_091FA:
* script de 8 bytes por passo, 1 passos
    dc.w    1
    dc.b    $01,$00,$FF,$F7,$00,$56,$02,$A8                     ; dur 1 dx -9 dy 86 quadro 680
    dc.w    $004A                                       ; 09204
script_09206:
* script de 8 bytes por passo, 3 passos
    dc.w    3
    dc.b    $04,$00,$FF,$D1,$00,$56,$02,$AB                     ; dur 4 dx -47 dy 86 quadro 683
    dc.b    $04,$00,$FF,$E3,$00,$32,$02,$A9                     ; dur 4 dx -29 dy 50 quadro 681
    dc.b    $04,$00,$FF,$D3,$00,$56,$02,$AA                     ; dur 4 dx -45 dy 86 quadro 682
    dc.w    $004A                                       ; 09220
script_09222:
* script de 8 bytes por passo, 2 passos
    dc.w    2
    dc.b    $04,$00,$FF,$A1,$00,$8A,$02,$AC                     ; dur 4 dx -95 dy 138 quadro 684
    dc.b    $08,$00,$00,$00,$00,$00,$00,$00                     ; dur 8 dx 0 dy 0 quadro 0
    dc.w    $0052                                       ; 09234
script_09236:
* script de 8 bytes por passo, 1 passos
    dc.w    1
    dc.b    $0C,$00,$00,$00,$00,$00,$00,$00                     ; dur 12 dx 0 dy 0 quadro 0
    dc.w    $0062                                       ; 09240
script_09242:
* script de 8 bytes por passo, 1 passos
    dc.w    1
    dc.b    $0C,$00,$00,$00,$00,$00,$00,$00                     ; dur 12 dx 0 dy 0 quadro 0
    dc.w    $0070                                       ; 0924C
script_0924E:
* script de 8 bytes por passo, 3 passos
    dc.w    3
    dc.b    $04,$00,$FF,$DF,$00,$27,$02,$B3                     ; dur 4 dx -33 dy 39 quadro 691
    dc.b    $04,$00,$FF,$DA,$00,$32,$02,$B6                     ; dur 4 dx -38 dy 50 quadro 694
    dc.b    $04,$00,$FF,$DF,$00,$27,$02,$B0                     ; dur 4 dx -33 dy 39 quadro 688
    dc.w    $006E                                       ; 09268
script_0926A:
* script de 8 bytes por passo, 3 passos
    dc.w    3
    dc.b    $04,$00,$FF,$CA,$00,$95,$02,$B2                     ; dur 4 dx -54 dy 149 quadro 690
    dc.b    $04,$00,$FF,$BB,$00,$95,$02,$B5                     ; dur 4 dx -69 dy 149 quadro 693
    dc.b    $04,$00,$FF,$D0,$00,$95,$02,$AF                     ; dur 4 dx -48 dy 149 quadro 687
    dc.w    $FFB2                                       ; 09284
script_09286:
* script de 8 bytes por passo, 3 passos
    dc.w    3
    dc.b    $04,$00,$FF,$6E,$00,$96,$02,$B1                     ; dur 4 dx -146 dy 150 quadro 689
    dc.b    $04,$00,$FF,$61,$00,$96,$02,$B4                     ; dur 4 dx -159 dy 150 quadro 692
    dc.b    $04,$00,$FF,$9E,$00,$95,$02,$AE                     ; dur 4 dx -98 dy 149 quadro 686
    dc.w    $FFA2                                       ; 092A0
script_092A2:
* script de 8 bytes por passo, 3 passos
    dc.w    3
    dc.b    $04,$00,$00,$00,$00,$00,$00,$00                     ; dur 4 dx 0 dy 0 quadro 0
    dc.b    $04,$00,$00,$00,$00,$00,$00,$00                     ; dur 4 dx 0 dy 0 quadro 0
    dc.b    $04,$00,$FF,$62,$00,$95,$02,$AD                     ; dur 4 dx -158 dy 149 quadro 685
script_092BC:
* script de 8 bytes por passo, 3 passos
    dc.w    3
    dc.b    $04,$00,$FF,$E3,$00,$32,$02,$A9                     ; dur 4 dx -29 dy 50 quadro 681
    dc.b    $04,$00,$FF,$D1,$00,$56,$02,$AB                     ; dur 4 dx -47 dy 86 quadro 683
    dc.b    $04,$00,$FF,$D3,$00,$56,$02,$AA                     ; dur 4 dx -45 dy 86 quadro 682
script_092D6:
* script de 8 bytes por passo, 2 passos
    dc.w    2
    dc.b    $08,$00,$00,$00,$00,$00,$00,$00                     ; dur 8 dx 0 dy 0 quadro 0
    dc.b    $04,$00,$FF,$A1,$00,$8A,$02,$AC                     ; dur 4 dx -95 dy 138 quadro 684
    dc.w    $4E71,$4E71                                 ; 092E8
