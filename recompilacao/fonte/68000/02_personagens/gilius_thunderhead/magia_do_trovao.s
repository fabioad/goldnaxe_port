* Golden Axe (Sega System 16B): Magia de Gilius Thunderhead: raios
* $092EC a $099BF

magia_gilius_nivel_1:
    move.b  #$4,$eca0.w                                 ; 092EC
    moveq   #$0,d6                                      ; 092F2
    lea.l   script_098C6(pc),a0                         ; 092F4 script_098C6
    bsr.b   sub_0934C                                   ; 092F8
    addq.w  #$1,d6                                      ; 092FA
    lea.l   script_098E0(pc),a0                         ; 092FC script_098E0
    bsr.b   sub_0934C                                   ; 09300
    lea.l   $80(a6),a6                                  ; 09302 objeto_acoplado
    lea.l   magia_trovao_faisca(pc),a1                  ; 09306 magia_trovao_faisca
    lea.l   script_09844(pc),a0                         ; 0930A script_09844
    moveq   #$0,d6                                      ; 0930E
    moveq   #$b,d5                                      ; 09310
loc_09312:
    move.w  $1c(a4),d0                                  ; 09312
    move.w  $14(a4),d1                                  ; 09316
    move.w  $18(a4),d2                                  ; 0931A
    bsr.w   sub_07C42                                   ; 0931E
    move.b  -$c(a0,d6.w),$24(a6)                        ; 09322 duracao_do_passo
    cmpi.w  #$6,d6                                      ; 09328
    bcs.b   loc_09338                                   ; 0932C
    move.b  #$80,$c(a6)                                 ; 0932E direcao(b7)/costas(b4)
    addq.b  #$2,$22(a6)                                 ; 09334 estado
loc_09338:
    lea.l   $80(a6),a6                                  ; 09338 objeto_acoplado
    addq.w  #$1,d6                                      ; 0933C
    dbra    d5,loc_09312                                ; 0933E
    move.b  #$4d,d0                                     ; 09342
    jmp     toca_som.l                                  ; 09346

sub_0934C:
    moveq   #$5d,d7                                     ; 0934C
    lea.l   magia_trovao_raio(pc),a1                    ; 0934E magia_trovao_raio
    move.w  $1c(a4),d0                                  ; 09352
    move.w  $14(a4),d1                                  ; 09356
    addq.w  #$1,d1                                      ; 0935A
    move.w  $18(a4),d2                                  ; 0935C
    subi.w  #$e0,d2                                     ; 09360
    bsr.w   sub_07C42                                   ; 09364
    lea.l   $80(a6),a6                                  ; 09368 objeto_acoplado
    rts                                                 ; 0936C

magia_gilius_nivel_4:
    move.b  #$10,$eca0.w                                ; 0936E
    move.b  #$4d,d0                                     ; 09374
    jsr     toca_som.l                                  ; 09378 Poe o comando D0 na fila $EC40.
    moveq   #$0,d6                                      ; 0937E
    lea.l   script_098C6(pc),a0                         ; 09380 script_098C6
    bsr.b   sub_0934C                                   ; 09384
    addq.w  #$1,d6                                      ; 09386
    lea.l   script_098E0(pc),a0                         ; 09388 script_098E0
    bsr.b   sub_0934C                                   ; 0938C
    lea.l   $80(a6),a6                                  ; 0938E objeto_acoplado
    lea.l   $c400.w,a2                                  ; 09392
    moveq   #$0,d6                                      ; 09396
    moveq   #$f,d4                                      ; 09398
    moveq   #$3,d5                                      ; 0939A
loc_0939C:
    tst.w   $0.w(a2)                                    ; 0939C
    bpl.b   loc_093B2                                   ; 093A0
    btst.b  #$3,$0.w(a2)                                ; 093A2
    beq.b   loc_093B2                                   ; 093A8
    tst.b   $70(a2)                                     ; 093AA
    bne.w   loc_0949E                                   ; 093AE
loc_093B2:
    lea.l   $100(a2),a2                                 ; 093B2
    dbra    d4,loc_0939C                                ; 093B6
    move.w  #$140,d4                                    ; 093BA
    move.w  d5,d0                                       ; 093BE
    addq.w  #$2,d0                                      ; 093C0
    divu.w  d0,d4                                       ; 093C2
loc_093C4:
    moveq   #$0,d6                                      ; 093C4
    lea.l   script_098C6(pc),a0                         ; 093C6 script_098C6
    bsr.b   sub_093E8                                   ; 093CA
    tst.w   $0.w(a6)                                    ; 093CC flags
    beq.b   loc_093E2                                   ; 093D0
    lea.l   $80(a6),a6                                  ; 093D2 objeto_acoplado
    addq.w  #$1,d6                                      ; 093D6
    lea.l   script_098E0(pc),a0                         ; 093D8 script_098E0
    bsr.b   sub_093E8                                   ; 093DC
    lea.l   $100(a6),a6                                 ; 093DE acoplado.objeto_acoplado
loc_093E2:
    dbra    d5,loc_093C4                                ; 093E2
    rts                                                 ; 093E6

sub_093E8:
    moveq   #$0,d2                                      ; 093E8
    move.w  d5,d0                                       ; 093EA
loc_093EC:
    add.w   d4,d2                                       ; 093EC
    dbra    d0,loc_093EC                                ; 093EE
    add.w   $ed3c.w,d2                                  ; 093F2
    cmpi.w  #$32a0,d2                                   ; 093F6
    bcs.b   loc_09404                                   ; 093FA
    cmpi.w  #$3310,d2                                   ; 093FC
    bcs.w   loc_0949C                                   ; 09400
loc_09404:
    sub.w   $ed3c.w,d2                                  ; 09404
    add.w   $ed32.w,d2                                  ; 09408 camera_x
    move.w  d2,$1c(a6)                                  ; 0940C
    move.w  d2,$10(a6)                                  ; 09410 x
    move.w  d2,$2c(a6)                                  ; 09414 x_base
    jsr     sub_07C66.l                                 ; 09418
    bset.b  #$7,$22(a6)                                 ; 0941E estado
    move.b  $c(a2),$c(a6)                               ; 09424 direcao(b7)/costas(b4)
    move.w  d6,-(a7)                                    ; 0942A
    jsr     sub_0C0DA.l                                 ; 0942C
    move.w  d6,d0                                       ; 09432
    move.w  (a7)+,d6                                    ; 09434
    move.w  #$ffe8,d1                                   ; 09436
    btst.b  #$0,d6                                      ; 0943A
    beq.b   loc_09444                                   ; 0943E
    move.w  #$fff8,d1                                   ; 09440
loc_09444:
    add.w   d1,d0                                       ; 09444
    move.w  d0,$14(a6)                                  ; 09446 z
    move.w  d0,$30(a6)                                  ; 0944A z_base
    move.w  d0,$1e(a6)                                  ; 0944E
    move.l  a1,-(a7)                                    ; 09452
    jsr     colisao_cenario.l                           ; 09454 Compara com o mapa de alturas.
    movea.l (a7)+,a1                                    ; 0945A
    move.w  $10(a6),$2c(a6)                             ; 0945C x; x_base
    move.w  $54(a6),d0                                  ; 09462 altura_do_chao
    move.w  d0,$18(a6)                                  ; 09466 y
    move.w  d0,$34(a6)                                  ; 0946A y_base
    move.b  #$13,$7c(a6)                                ; 0946E
    tst.w   d6                                          ; 09474
    bne.b   loc_09496                                   ; 09476
    move.w  #$0,$6(a6)                                  ; 09478 quadro
    movem.l d4-d6/a1,-(a7)                              ; 0947E
    jsr     desenha_base_centro.l                       ; 09482 Ancora: centro em X e base em Y.
    movem.l (a7)+,d4-d6/a1                              ; 09488
    bclr.b  #$3,$0.w(a6)                                ; 0948C flags
    beq.w   loc_09560                                   ; 09492
loc_09496:
    subi.w  #$90,$34(a6)                                ; 09496 y_base
loc_0949C:
    rts                                                 ; 0949C
loc_0949E:
    moveq   #$0,d6                                      ; 0949E
    lea.l   script_098C6(pc),a0                         ; 094A0 script_098C6
    bsr.b   sub_094B8                                   ; 094A4
    addq.w  #$1,d6                                      ; 094A6
    lea.l   script_098E0(pc),a0                         ; 094A8 script_098E0
    bsr.b   sub_094B8                                   ; 094AC
    lea.l   $80(a6),a6                                  ; 094AE objeto_acoplado
    dbra    d5,loc_093B2                                ; 094B2
    rts                                                 ; 094B6

sub_094B8:
    move.w  $2c(a2),d0                                  ; 094B8
    move.w  $30(a2),d1                                  ; 094BC
    addq.b  #$1,d1                                      ; 094C0
    move.w  $34(a2),d2                                  ; 094C2
    subi.w  #$e0,d2                                     ; 094C6
    move.b  $c(a2),$c(a6)                               ; 094CA direcao(b7)/costas(b4)
    move.b  #$13,$7c(a6)                                ; 094D0
    jsr     sub_07C42.l                                 ; 094D6
    lea.l   $80(a6),a6                                  ; 094DC objeto_acoplado
    rts                                                 ; 094E0

magia_gilius_niveis_2_e_3:
    move.b  #$8,$eca0.w                                 ; 094E2
    moveq   #$0,d6                                      ; 094E8
    moveq   #$0,d6                                      ; 094EA
    moveq   #$1,d5                                      ; 094EC
loc_094EE:
    lea.l   script_09936(pc),a0                         ; 094EE script_09936
    bsr.b   sub_09508                                   ; 094F2
    lea.l   script_09960(pc),a0                         ; 094F4 script_09960
    bsr.b   sub_09508                                   ; 094F8
    dbra    d5,loc_094EE                                ; 094FA
    move.b  #$51,d0                                     ; 094FE
    jmp     toca_som.l                                  ; 09502

sub_09508:
    lea.l   magia_trovao_raio_longo(pc),a1              ; 09508 magia_trovao_raio_longo
    moveq   #$5d,d7                                     ; 0950C
    bsr.w   sub_07C66                                   ; 0950E
    bclr.b  #$7,$d(a6)                                  ; 09512
    move.w  #$8,d0                                      ; 09518
    move.w  #$400,$40(a6)                               ; 0951C vel_x
    tst.w   d5                                          ; 09522
    bne.b   loc_09534                                   ; 09524
    move.w  #$138,d0                                    ; 09526
    neg.w   $40(a6)                                     ; 0952A vel_x
    move.b  #$80,$c(a6)                                 ; 0952E direcao(b7)/costas(b4)
loc_09534:
    add.w   $ed32.w,d0                                  ; 09534 camera_x
    move.w  d0,$1c(a6)                                  ; 09538
    move.w  d0,$10(a6)                                  ; 0953C x
    move.w  d0,$2c(a6)                                  ; 09540 x_base
    move.w  d6,-(a7)                                    ; 09544
    jsr     sub_0C0EE.l                                 ; 09546
    move.w  (a7)+,d6                                    ; 0954C
    addq.w  #$1,d6                                      ; 0954E
    lea.l   $80(a6),a6                                  ; 09550 objeto_acoplado
    rts                                                 ; 09554

sub_09556:
    cmpa.w  #$d400,a6                                   ; 09556
    bne.b   loc_09560                                   ; 0955A
    clr.b   $ec9f.w                                     ; 0955C magia_em_curso
loc_09560:
    clr.w   $0.w(a6)                                    ; 09560 flags
    jsr     libera_paleta.l                             ; 09564 Libera a linha de paleta do objeto.
loc_0956A:
    jmp     oculta_sprite.l                             ; 0956A

* Manipulador de objeto.
magia_trovao_faisca:
    addq.w  #$1,$7e(a6)                                 ; 09570
    cmpi.w  #$96,$7e(a6)                                ; 09574
    bcc.w   sub_09556                                   ; 0957A
    jsr     restaura_posicao.l                          ; 0957E Volta a posicao base antes do deslocamento do script.
    btst.b  #$7,$22(a6)                                 ; 09584 estado
    beq.w   loc_095DE                                   ; 0958A
    bsr.w   sub_07A7E                                   ; 0958E
    move.w  d0,d3                                       ; 09592
    bsr.w   sub_07AA4                                   ; 09594
    sub.w   d3,d0                                       ; 09598
    andi.l  #$ffff,d0                                   ; 0959A
    divu.w  #$5,d0                                      ; 095A0
    move.b  $22(a6),d1                                  ; 095A4 estado
    andi.b  #$7,d1                                      ; 095A8
loc_095AC:
    subq.b  #$1,d1                                      ; 095AC
    bcs.b   loc_095B4                                   ; 095AE
    add.w   d0,d3                                       ; 095B0
    bra.b   loc_095AC                                   ; 095B2
loc_095B4:
    addi.w  #$1000,d3                                   ; 095B4
    move.w  #$100,d1                                    ; 095B8
    move.w  $46(a6),d2                                  ; 095BC vel_z
    asr.w   #$8,d2                                      ; 095C0
    sub.w   $14(a6),d3                                  ; 095C2 z
    sub.w   d2,d3                                       ; 095C6
    beq.b   loc_095D2                                   ; 095C8
    bpl.b   loc_095CE                                   ; 095CA
    neg.w   d1                                          ; 095CC
loc_095CE:
    move.w  d1,$48(a6)                                  ; 095CE acel_z
loc_095D2:
    move.w  $48(a6),d0                                  ; 095D2 acel_z
    add.w   d0,$46(a6)                                  ; 095D6 vel_z
    clr.w   $48(a6)                                     ; 095DA acel_z
loc_095DE:
    tst.b   $23(a6)                                     ; 095DE passo_do_script
    bne.b   loc_09606                                   ; 095E2
    cmpi.b  #$1,$24(a6)                                 ; 095E4 duracao_do_passo
    bne.b   loc_09606                                   ; 095EA
    bset.b  #$7,$22(a6)                                 ; 095EC estado
    beq.b   loc_09606                                   ; 095F2
    move.w  #$40,d0                                     ; 095F4
    btst.b  #$3,$22(a6)                                 ; 095F8 estado
    beq.b   loc_09602                                   ; 095FE
    neg.w   d0                                          ; 09600
loc_09602:
    add.w   d0,$10(a6)                                  ; 09602 x
loc_09606:
    jsr     integra_z.l                                 ; 09606
    clr.w   $46(a6)                                     ; 0960C vel_z
    moveq   #$0,d0                                      ; 09610
    move.l  d0,$18(a6)                                  ; 09612 y
    move.w  d0,$34(a6)                                  ; 09616 y_base
    move.w  d0,$20(a6)                                  ; 0961A
    move.w  d0,$54(a6)                                  ; 0961E altura_do_chao
    jsr     colisao_cenario.l                           ; 09622 Compara com o mapa de alturas.
    cmpi.w  #$f01,$54(a6)                               ; 09628 altura_do_chao
    bcs.w   loc_0956A                                   ; 0962E
    move.w  $54(a6),$18(a6)                             ; 09632 altura_do_chao; y
    jsr     script_simples_salvando.l                   ; 09638 Salva a posicao base e cai em $BE34.
    moveq   #$4,d2                                      ; 0963E
    bsr.w   sub_07A20                                   ; 09640
    bcc.b   loc_09650                                   ; 09644
    btst.b  #$3,$0.w(a6)                                ; 09646 flags
    beq.w   loc_0956A                                   ; 0964C
loc_09650:
    jmp     desenha_base_centro.l                       ; 09650

* Manipulador de objeto.
magia_trovao_raio:
    addq.w  #$1,$7e(a6)                                 ; 09656
    cmpi.w  #$96,$7e(a6)                                ; 0965A
    bcc.w   sub_09556                                   ; 09660
    tst.b   $7c(a6)                                     ; 09664
    beq.b   loc_09672                                   ; 09668
    subq.b  #$1,$7c(a6)                                 ; 0966A
    beq.b   loc_09672                                   ; 0966E
    rts                                                 ; 09670
loc_09672:
    jsr     restaura_posicao.l                          ; 09672 Volta a posicao base antes do deslocamento do script.
    cmpi.b  #$1,$24(a6)                                 ; 09678 duracao_do_passo
    bne.b   loc_096C6                                   ; 0967E
    cmpi.b  #$9,$40(a6)                                 ; 09680 vel_x
    bgt.b   loc_096A4                                   ; 09686
    blt.b   loc_0969A                                   ; 09688
    addq.b  #$1,$40(a6)                                 ; 0968A vel_x
    btst.b  #$0,$22(a6)                                 ; 0968E estado
    bne.b   loc_096A4                                   ; 09694
    bsr.b   sub_096D2                                   ; 09696
    bra.b   loc_096A4                                   ; 09698
loc_0969A:
    addq.b  #$1,$40(a6)                                 ; 0969A vel_x
    addi.w  #$10,$18(a6)                                ; 0969E y
loc_096A4:
    move.b  #$5d,d0                                     ; 096A4
    cmpi.b  #$1,$23(a6)                                 ; 096A8 passo_do_script
    beq.b   loc_096C6                                   ; 096AE
    bcs.b   loc_096B6                                   ; 096B0
    move.b  #$5e,d0                                     ; 096B2
loc_096B6:
    move.b  d0,$b(a6)                                   ; 096B6 paleta
    jsr     aloca_paleta.l                              ; 096BA Procura ou carrega a paleta +$0B numa das linhas do hardware.
    jsr     libera_paleta.l                             ; 096C0 Libera a linha de paleta do objeto.
loc_096C6:
    jsr     script_simples_salvando.l                   ; 096C6 Salva a posicao base e cai em $BE34.
    jmp     desenha_base_centro.l                       ; 096CC

sub_096D2:
    lea.l   $100(a6),a5                                 ; 096D2 acoplado.objeto_acoplado
    exg     a5,a6                                       ; 096D6
    lea.l   script_098FA(pc),a0                         ; 096D8 script_098FA
    btst.b  #$7,$22(a5)                                 ; 096DC
    beq.b   loc_096EE                                   ; 096E2
    lea.l   script_0991C(pc),a0                         ; 096E4 script_0991C
    bclr.b  #$7,$d(a6)                                  ; 096E8
loc_096EE:
    lea.l   magia_trovao_descarga(pc),a1                ; 096EE magia_trovao_descarga
    moveq   #$5d,d7                                     ; 096F2
    move.w  $10(a5),d0                                  ; 096F4
    move.w  $14(a5),d1                                  ; 096F8
    move.w  $18(a5),d2                                  ; 096FC
    jsr     sub_07C42.l                                 ; 09700
    exg     a5,a6                                       ; 09706
    move.b  #$51,d0                                     ; 09708
    jmp     toca_som.l                                  ; 0970C

* Manipulador de objeto.
magia_trovao_descarga:
    tst.w   -$100(a6)                                   ; 09712
    beq.w   sub_09556                                   ; 09716
    jsr     restaura_posicao.l                          ; 0971A Volta a posicao base antes do deslocamento do script.
    jsr     script_simples_salvando.l                   ; 09720 Salva a posicao base e cai em $BE34.
    jmp     desenha_base_centro.l                       ; 09726

* Manipulador de objeto.
magia_trovao_raio_longo:
    addq.w  #$1,$7e(a6)                                 ; 0972C
    cmpi.w  #$69,$7e(a6)                                ; 09730
    bcc.w   sub_09556                                   ; 09736
    jsr     restaura_posicao.l                          ; 0973A Volta a posicao base antes do deslocamento do script.
    jsr     sub_0C0DA.l                                 ; 09740
    move.w  d6,$14(a6)                                  ; 09746 z
    move.w  d6,$30(a6)                                  ; 0974A z_base
    move.w  d6,$1e(a6)                                  ; 0974E
    jsr     integra_x.l                                 ; 09752
    moveq   #$0,d0                                      ; 09758
    move.l  d0,$18(a6)                                  ; 0975A y
    move.w  d0,$34(a6)                                  ; 0975E y_base
    move.w  d0,$20(a6)                                  ; 09762
    move.w  d0,$54(a6)                                  ; 09766 altura_do_chao
    jsr     colisao_cenario.l                           ; 0976A Compara com o mapa de alturas.
    move.w  #$c,d0                                      ; 09770
    btst.b  #$1,$22(a6)                                 ; 09774 estado
    bne.b   loc_0977E                                   ; 0977A
    neg.w   d0                                          ; 0977C
loc_0977E:
    add.w   d0,$14(a6)                                  ; 0977E z
    move.w  $54(a6),$18(a6)                             ; 09782 altura_do_chao; y
    btst.b  #$0,$22(a6)                                 ; 09788 estado
    bne.b   loc_0979C                                   ; 0978E
    move.w  $7e(a6),d0                                  ; 09790
loc_09794:
    subq.w  #$8,d0                                      ; 09794
    bcs.b   loc_0979C                                   ; 09796
    bne.b   loc_09794                                   ; 09798
    bsr.b   sub_097B2                                   ; 0979A
loc_0979C:
    jsr     script_simples_salvando.l                   ; 0979C Salva a posicao base e cai em $BE34.
    cmpi.w  #$1500,$34(a6)                              ; 097A2 y_base
    bcc.w   loc_0956A                                   ; 097A8
    jmp     desenha_base_centro.l                       ; 097AC

sub_097B2:
    lea.l   $d600.w,a5                                  ; 097B2
    moveq   #$b,d7                                      ; 097B6
loc_097B8:
    tst.w   $0.w(a5)                                    ; 097B8
    bpl.b   loc_097C8                                   ; 097BC
    lea.l   $80(a5),a5                                  ; 097BE
    dbra    d7,loc_097B8                                ; 097C2
    rts                                                 ; 097C6
loc_097C8:
    exg     a5,a6                                       ; 097C8
    lea.l   magia_trovao_poeira(pc),a1                  ; 097CA magia_trovao_poeira
    lea.l   script_0998A(pc),a0                         ; 097CE script_0998A
    moveq   #$60,d7                                     ; 097D2
    tst.b   $22(a5)                                     ; 097D4
    bne.b   loc_097DC                                   ; 097D8
    neg.w   d0                                          ; 097DA
loc_097DC:
    move.w  $10(a5),d0                                  ; 097DC
    move.w  $14(a5),d1                                  ; 097E0
    move.w  $18(a5),d2                                  ; 097E4
    bsr.w   sub_07C42                                   ; 097E8
    move.b  $c(a5),$c(a6)                               ; 097EC direcao(b7)/costas(b4)
    exg     a5,a6                                       ; 097F2
    rts                                                 ; 097F4

* Manipulador de objeto.
magia_trovao_poeira:
    jsr     restaura_posicao.l                          ; 097F6 Volta a posicao base antes do deslocamento do script.
    tst.b   $23(a6)                                     ; 097FC passo_do_script
    bne.b   loc_0980C                                   ; 09800
    cmpi.b  #$2,$24(a6)                                 ; 09802 duracao_do_passo
    beq.w   sub_09556                                   ; 09808
loc_0980C:
    jsr     script_simples_salvando.l                   ; 0980C Salva a posicao base e cai em $BE34.
    jmp     desenha_base_centro.l                       ; 09812
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 09818
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$1B1F; 09828
    dc.w    $1523,$171D,$1F21,$1915,$1D27,$2B19         ; 09838
script_09844:
* script de 8 bytes por passo, 16 passos
    dc.w    16
    dc.b    $02,$00,$00,$00,$00,$00,$00,$00                     ; dur 2 dx 0 dy 0 quadro 0
    dc.b    $01,$00,$00,$24,$00,$00,$02,$1E                     ; dur 1 dx 36 dy 0 quadro 542
    dc.b    $01,$00,$00,$24,$00,$00,$02,$1F                     ; dur 1 dx 36 dy 0 quadro 543
    dc.b    $01,$00,$00,$24,$00,$00,$02,$20                     ; dur 1 dx 36 dy 0 quadro 544
    dc.b    $01,$00,$00,$24,$00,$00,$02,$1E                     ; dur 1 dx 36 dy 0 quadro 542
    dc.b    $01,$00,$00,$24,$00,$00,$02,$1F                     ; dur 1 dx 36 dy 0 quadro 543
    dc.b    $01,$00,$00,$24,$00,$00,$02,$20                     ; dur 1 dx 36 dy 0 quadro 544
    dc.b    $02,$00,$00,$28,$00,$00,$02,$21                     ; dur 2 dx 40 dy 0 quadro 545
    dc.b    $02,$00,$00,$28,$00,$00,$02,$22                     ; dur 2 dx 40 dy 0 quadro 546
    dc.b    $02,$00,$00,$28,$00,$00,$02,$23                     ; dur 2 dx 40 dy 0 quadro 547
    dc.b    $02,$01,$00,$3C,$00,$00,$02,$23                     ; dur 2 dx 60 dy 0 quadro 547
    dc.b    $02,$01,$00,$3C,$00,$00,$02,$22                     ; dur 2 dx 60 dy 0 quadro 546
    dc.b    $02,$01,$00,$3C,$00,$00,$02,$21                     ; dur 2 dx 60 dy 0 quadro 545
    dc.b    $02,$01,$00,$40,$00,$00,$02,$20                     ; dur 2 dx 64 dy 0 quadro 544
    dc.b    $02,$01,$00,$40,$00,$00,$02,$1F                     ; dur 2 dx 64 dy 0 quadro 543
    dc.b    $02,$01,$00,$40,$00,$00,$02,$1E                     ; dur 2 dx 64 dy 0 quadro 542
script_098C6:
* script de 8 bytes por passo, 3 passos
    dc.w    3
    dc.b    $02,$02,$00,$00,$00,$00,$02,$3E                     ; dur 2 dx 0 dy 0 quadro 574
    dc.b    $02,$00,$00,$00,$00,$00,$02,$3E                     ; dur 2 dx 0 dy 0 quadro 574
    dc.b    $02,$00,$00,$00,$00,$00,$02,$3D                     ; dur 2 dx 0 dy 0 quadro 573
script_098E0:
* script de 8 bytes por passo, 3 passos
    dc.w    3
    dc.b    $02,$02,$00,$00,$FF,$68,$02,$3D                     ; dur 2 dx 0 dy -152 quadro 573
    dc.b    $02,$00,$00,$00,$FF,$68,$02,$3D                     ; dur 2 dx 0 dy -152 quadro 573
    dc.b    $02,$00,$00,$00,$FF,$B8,$02,$3E                     ; dur 2 dx 0 dy -72 quadro 574
script_098FA:
* script de 8 bytes por passo, 4 passos
    dc.w    4
    dc.b    $02,$00,$00,$00,$00,$50,$02,$3C                     ; dur 2 dx 0 dy 80 quadro 572
    dc.b    $02,$00,$00,$00,$00,$50,$02,$39                     ; dur 2 dx 0 dy 80 quadro 569
    dc.b    $02,$00,$00,$00,$00,$50,$02,$3A                     ; dur 2 dx 0 dy 80 quadro 570
    dc.b    $02,$00,$00,$00,$00,$50,$02,$3B                     ; dur 2 dx 0 dy 80 quadro 571
script_0991C:
* script de 8 bytes por passo, 3 passos
    dc.w    3
    dc.b    $04,$00,$00,$00,$00,$0D,$02,$1D                     ; dur 4 dx 0 dy 13 quadro 541
    dc.b    $04,$00,$00,$00,$00,$0A,$02,$1B                     ; dur 4 dx 0 dy 10 quadro 539
    dc.b    $04,$00,$00,$00,$00,$0B,$02,$1C                     ; dur 4 dx 0 dy 11 quadro 540
script_09936:
* script de 8 bytes por passo, 5 passos
    dc.w    5
    dc.b    $02,$01,$00,$00,$00,$00,$02,$37                     ; dur 2 dx 0 dy 0 quadro 567
    dc.b    $02,$01,$00,$00,$00,$00,$02,$36                     ; dur 2 dx 0 dy 0 quadro 566
    dc.b    $02,$01,$00,$00,$00,$00,$02,$38                     ; dur 2 dx 0 dy 0 quadro 568
    dc.b    $02,$01,$00,$00,$00,$00,$02,$36                     ; dur 2 dx 0 dy 0 quadro 566
    dc.b    $02,$01,$00,$00,$00,$00,$02,$38                     ; dur 2 dx 0 dy 0 quadro 568
script_09960:
* script de 8 bytes por passo, 5 passos
    dc.w    5
    dc.b    $02,$03,$00,$00,$FF,$20,$02,$37                     ; dur 2 dx 0 dy -224 quadro 567
    dc.b    $02,$03,$00,$00,$FF,$20,$02,$36                     ; dur 2 dx 0 dy -224 quadro 566
    dc.b    $02,$03,$00,$00,$FF,$20,$02,$38                     ; dur 2 dx 0 dy -224 quadro 568
    dc.b    $02,$03,$00,$00,$FF,$20,$02,$36                     ; dur 2 dx 0 dy -224 quadro 566
    dc.b    $02,$03,$00,$00,$FF,$20,$02,$38                     ; dur 2 dx 0 dy -224 quadro 568
script_0998A:
* script de 8 bytes por passo, 6 passos
    dc.w    6
    dc.b    $05,$01,$00,$00,$FF,$C9,$02,$35                     ; dur 5 dx 0 dy -55 quadro 565
    dc.b    $04,$01,$00,$00,$00,$00,$02,$30                     ; dur 4 dx 0 dy 0 quadro 560
    dc.b    $04,$01,$00,$00,$00,$00,$02,$31                     ; dur 4 dx 0 dy 0 quadro 561
    dc.b    $04,$01,$00,$00,$FF,$FB,$02,$32                     ; dur 4 dx 0 dy -5 quadro 562
    dc.b    $04,$01,$00,$00,$FF,$EA,$02,$33                     ; dur 4 dx 0 dy -22 quadro 563
    dc.b    $04,$01,$00,$00,$FF,$D9,$02,$34                     ; dur 4 dx 0 dy -39 quadro 564
    dc.w    $4E71,$4E71                                 ; 099BC
