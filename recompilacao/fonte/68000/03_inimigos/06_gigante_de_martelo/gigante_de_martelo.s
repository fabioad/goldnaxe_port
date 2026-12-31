* Golden Axe (Sega System 16B): Gigantes de martelo (chefes) e portao
* $2821C a $2A337

sub_2821C:
    lea.l   $e100.w,a5                                  ; 2821C objetos_pequenos
    moveq   #$f,d7                                      ; 28220
loc_28222:
    tst.w   $0.w(a5)                                    ; 28222
    beq.b   loc_28232                                   ; 28226
    lea.l   $40(a5),a5                                  ; 28228
    dbra    d7,loc_28222                                ; 2822C
    rts                                                 ; 28230
loc_28232:
    move.l  a6,-(a7)                                    ; 28232
    exg     a5,a6                                       ; 28234
    move.w  #$8000,$0.w(a6)                             ; 28236 flags
    lea.l   portao(pc),a0                               ; 2823C portao
    move.l  a0,$2(a6)                                   ; 28240 manipulador
    move.b  #$2,$9(a6)                                  ; 28244 ordem_de_desenho
    move.b  #$0,$d(a6)                                  ; 2824A
    lea.l   script_2931A(pc),a0                         ; 28250 script_2931A
    move.l  a0,$28(a6)                                  ; 28254 script
    moveq   #$0,d0                                      ; 28258
    move.b  d0,$23(a6)                                  ; 2825A passo_do_script
    move.b  #$1,$24(a6)                                 ; 2825E duracao_do_passo
    move.b  d0,$e(a6)                                   ; 28264
    move.w  $2c(a5),$2c(a6)                             ; 28268 x_base
    move.w  $30(a5),d0                                  ; 2826E
    addq.w  #$8,d0                                      ; 28272
    move.w  d0,$30(a6)                                  ; 28274 z_base
    move.w  $34(a5),$34(a6)                             ; 28278 y_base
    move.b  #$68,$b(a6)                                 ; 2827E paleta
    cmpi.w  #$1500,$2c(a6)                              ; 28284 x_base
    bcs.b   loc_28292                                   ; 2828A
    move.b  #$6a,$b(a6)                                 ; 2828C paleta
loc_28292:
    jsr     aloca_paleta.l                              ; 28292 Procura ou carrega a paleta +$0B numa das linhas do hardware.
    moveq   #-$58,d0                                    ; 28298
    jsr     toca_som.l                                  ; 2829A Poe o comando D0 na fila $EC40.
    movea.l (a7)+,a6                                    ; 282A0
    rts                                                 ; 282A2

* Manipulador de objeto.
portao:
    jsr     restaura_posicao.l                          ; 282A4 Volta a posicao base antes do deslocamento do script.
    tst.b   $23(a6)                                     ; 282AA passo_do_script
    bne.b   loc_282C8                                   ; 282AE
    cmpi.b  #$2,$24(a6)                                 ; 282B0 duracao_do_passo
    bne.b   loc_282C8                                   ; 282B6
    clr.w   $0.w(a6)                                    ; 282B8 flags
    jsr     libera_paleta.l                             ; 282BC Libera a linha de paleta do objeto.
    jmp     oculta_sprite.l                             ; 282C2
loc_282C8:
    jsr     script_simples_salvando.l                   ; 282C8 Salva a posicao base e cai em $BE34.
    jmp     desenha_no_fundo.l                          ; 282CE

cria_objeto_282D4:
    lea.l   gigante_verde(pc),a0                        ; 282D4 gigante_verde
    move.l  a0,$2(a6)                                   ; 282D8 manipulador
    lea.l   script_28DAA(pc),a0                         ; 282DC script_28DAA
    move.l  a0,$28(a6)                                  ; 282E0 script
    move.b  #$38,$b(a6)                                 ; 282E4 paleta
    bra.b   loc_2830E                                   ; 282EA

cria_objeto_282EC:
    tst.w   $74(a6)                                     ; 282EC parametro_de_aparicao
    bne.b   loc_282F8                                   ; 282F0
    move.w  #$1,$74(a6)                                 ; 282F2 parametro_de_aparicao
loc_282F8:
    lea.l   gigante_entrada(pc),a0                      ; 282F8 gigante_entrada
    move.l  a0,$2(a6)                                   ; 282FC manipulador
    lea.l   script_29344(pc),a0                         ; 28300 script_29344
    move.l  a0,$28(a6)                                  ; 28304 script
    move.b  #$38,$b(a6)                                 ; 28308 paleta
loc_2830E:
    move.w  #$f808,$52(a6)                              ; 2830E
    move.b  #$1,$24(a6)                                 ; 28314 duracao_do_passo
    move.b  #$20,$70(a6)                                ; 2831A energia
    move.b  #$3,$71(a6)                                 ; 28320
    move.b  #$70,$73(a6)                                ; 28326 golpes_que_da
    move.b  #$73,$72(a6)                                ; 2832C golpes_que_recebe
    jsr     aloca_paleta.l                              ; 28332 Procura ou carrega a paleta +$0B numa das linhas do hardware.
    jsr     sub_0C174.l                                 ; 28338
    moveq   #$38,d0                                     ; 2833E
    jmp     cria_arma.l                                 ; 28340

* Manipulador de objeto.
gigante_entrada:
    jsr     restaura_posicao.l                          ; 28346 Volta a posicao base antes do deslocamento do script.
    move.b  #$ff,$79(a6)                                ; 2834C golpe_recebido
    tst.w   $74(a6)                                     ; 28352 parametro_de_aparicao
    beq.b   loc_28380                                   ; 28356
    cmpi.w  #$1000,$74(a6)                              ; 28358 parametro_de_aparicao
    bcs.b   loc_28370                                   ; 2835E
    move.w  $74(a6),d0                                  ; 28360 parametro_de_aparicao
    andi.w  #$f,d0                                      ; 28364
    cmp.w   $ed5a.w,d0                                  ; 28368 inimigos_vivos
    bcc.b   loc_28378                                   ; 2836C
    rts                                                 ; 2836E
loc_28370:
    subq.w  #$1,$74(a6)                                 ; 28370 parametro_de_aparicao
    beq.b   loc_28378                                   ; 28374
    rts                                                 ; 28376
loc_28378:
    clr.w   $74(a6)                                     ; 28378 parametro_de_aparicao
    bsr.w   sub_2821C                                   ; 2837C
loc_28380:
    tst.b   $23(a6)                                     ; 28380 passo_do_script
    bne.w   loc_28C3E                                   ; 28384
    cmpi.b  #$2,$24(a6)                                 ; 28388 duracao_do_passo
    bne.w   loc_28C3E                                   ; 2838E
    clr.b   $79(a6)                                     ; 28392 golpe_recebido
    lea.l   gigante_verde(pc),a0                        ; 28396 gigante_verde
    move.l  a0,$2(a6)                                   ; 2839A manipulador
    move.b  #$0,$22(a6)                                 ; 2839E estado
    lea.l   script_28DAA(pc),a0                         ; 283A4 script_28DAA
    move.l  a0,$28(a6)                                  ; 283A8 script
    clr.b   $23(a6)                                     ; 283AC passo_do_script
    move.b  #$1,$24(a6)                                 ; 283B0 duracao_do_passo
    move.b  #$80,$c(a6)                                 ; 283B6 direcao(b7)/costas(b4)

* Manipulador de objeto.
gigante_verde:
    tst.b   $ec9f.w                                     ; 283BC magia_em_curso
    beq.b   loc_283DE                                   ; 283C0
    cmpi.b  #$e,$22(a6)                                 ; 283C2 estado
    beq.b   loc_283D8                                   ; 283C8
    cmpi.b  #$f,$22(a6)                                 ; 283CA estado
    beq.b   loc_283D8                                   ; 283D0
    jmp     sub_0A8A0.l                                 ; 283D2
loc_283D8:
    jmp     desenha_base_centro.l                       ; 283D8
loc_283DE:
    jsr     restaura_posicao.l                          ; 283DE Volta a posicao base antes do deslocamento do script.
    jsr     ia_sorteia_temperamento.l                   ; 283E4 A cada 128 quadros troca +$3D.
    bclr.b  #$7,$d(a6)                                  ; 283EA
    tst.b   $79(a6)                                     ; 283F0 golpe_recebido
    beq.b   loc_28410                                   ; 283F4
    clr.w   $74(a6)                                     ; 283F6 parametro_de_aparicao
    lea.l   tabela_de_reacoes_gigante_verde(pc),a0      ; 283FA tabela_de_reacoes_gigante_verde
    moveq   #$0,d0                                      ; 283FE
    move.b  $79(a6),d0                                  ; 28400 golpe_recebido
    subq.w  #$1,d0                                      ; 28404
    add.w   d0,d0                                       ; 28406
    add.w   d0,d0                                       ; 28408
    movea.l (a0,d0.w),a0                                ; 2840A
    jsr     (a0)                                        ; 2840E
loc_28410:
    btst.b  #$3,$0.w(a6)                                ; 28410 flags
    bne.b   loc_28444                                   ; 28416
    cmpi.b  #$e,$22(a6)                                 ; 28418 estado
    beq.b   loc_28444                                   ; 2841E
    cmpi.b  #$f,$22(a6)                                 ; 28420 estado
    beq.b   loc_28444                                   ; 28426
    cmpi.w  #$1500,$54(a6)                              ; 28428 altura_do_chao
    bcs.b   loc_28444                                   ; 2842E
    cmpi.w  #$1400,$18(a6)                              ; 28430 y
    bcs.b   loc_28444                                   ; 28436
    moveq   #$4,d1                                      ; 28438
    jsr     ia_perde_registro.l                         ; 2843A Libera o registro e conta a derrota.
    bsr.w   sub_28B5A                                   ; 28440
loc_28444:
    moveq   #$0,d6                                      ; 28444
    moveq   #$0,d7                                      ; 28446
    movea.w $38(a6),a4                                  ; 28448 registro_de_ia
    lea.l   tabela_de_estados_gigante_verde(pc),a0      ; 2844C tabela_de_estados_gigante_verde
    moveq   #$0,d0                                      ; 28450
    move.b  $22(a6),d0                                  ; 28452 estado
    add.w   d0,d0                                       ; 28456
    add.w   d0,d0                                       ; 28458
    movea.l (a0,d0.w),a0                                ; 2845A
    jmp     (a0)                                        ; 2845E
loc_28460:
    move.b  #$0,$22(a6)                                 ; 28460 estado
    lea.l   script_28DAA(pc),a0                         ; 28466 script_28DAA
    move.l  a0,$28(a6)                                  ; 2846A script
    clr.b   $23(a6)                                     ; 2846E passo_do_script
    move.b  #$1,$24(a6)                                 ; 28472 duracao_do_passo
    moveq   #$0,d0                                      ; 28478
    move.w  d0,$40(a6)                                  ; 2847A vel_x
    move.w  d0,$44(a6)                                  ; 2847E alvo_vel_x
    move.w  d0,$46(a6)                                  ; 28482 vel_z
    move.w  d0,$4a(a6)                                  ; 28486 alvo_vel_z

gigante_verde_estado_00:
    tst.w   $74(a6)                                     ; 2848A parametro_de_aparicao
    beq.b   loc_284B6                                   ; 2848E
    cmpi.w  #$1000,$74(a6)                              ; 28490 parametro_de_aparicao
    bcs.b   loc_284AA                                   ; 28496
    move.w  $74(a6),d0                                  ; 28498 parametro_de_aparicao
    andi.w  #$f,d0                                      ; 2849C
    cmp.w   $ed5a.w,d0                                  ; 284A0 inimigos_vivos
    bcc.b   loc_284B2                                   ; 284A4
    bra.w   loc_28C3E                                   ; 284A6
loc_284AA:
    subq.w  #$1,$74(a6)                                 ; 284AA parametro_de_aparicao
    bra.w   loc_28C3E                                   ; 284AE
loc_284B2:
    clr.w   $74(a6)                                     ; 284B2 parametro_de_aparicao
loc_284B6:
    bsr.w   gigante_verde_estado_04                     ; 284B6
    tst.w   d3                                          ; 284BA
    bpl.w   loc_28886                                   ; 284BC
    tst.b   $1(a4)                                      ; 284C0
    beq.w   loc_28C3E                                   ; 284C4
loc_284C8:
    move.b  #$1,$22(a6)                                 ; 284C8 estado
    clr.b   $23(a6)                                     ; 284CE passo_do_script
    move.b  #$1,$24(a6)                                 ; 284D2 duracao_do_passo
    moveq   #$20,d0                                     ; 284D8
    move.w  d0,$42(a6)                                  ; 284DA acel_x
    move.w  d0,$48(a6)                                  ; 284DE acel_z

gigante_verde_estado_01:
    bsr.w   gigante_verde_estado_04                     ; 284E2
    tst.w   d3                                          ; 284E6
    bpl.w   loc_28886                                   ; 284E8
    cmpi.b  #$1,$24(a6)                                 ; 284EC duracao_do_passo
    bne.w   loc_28C3E                                   ; 284F2
    tst.b   $1(a4)                                      ; 284F6
    beq.w   loc_28460                                   ; 284FA
    move.b  $8(a6),d0                                   ; 284FE numero_do_slot
    lea.l   $c000.w,a5                                  ; 28502 objetos
    move.w  #$ffd0,d7                                   ; 28506
    cmp.b   $ed5c.w,d0                                  ; 2850A vaga_p1_esquerda
    beq.w   loc_285C2                                   ; 2850E
    move.w  #$30,d7                                     ; 28512
    cmp.b   $ed5d.w,d0                                  ; 28516 vaga_p1_direita
    beq.w   loc_285C2                                   ; 2851A
    lea.l   $c200.w,a5                                  ; 2851E objeto_jogador2
    move.w  #$ffd0,d7                                   ; 28522
    cmp.b   $ed5e.w,d0                                  ; 28526 vaga_p2_esquerda
    beq.w   loc_285C2                                   ; 2852A
    move.w  #$30,d7                                     ; 2852E
    cmp.b   $ed5f.w,d0                                  ; 28532 vaga_p2_direita
    beq.w   loc_285C2                                   ; 28536
    moveq   #$0,d7                                      ; 2853A
    move.w  #$2,d0                                      ; 2853C
    move.w  #$6,d3                                      ; 28540
    lea.l   $ed5c.w,a0                                  ; 28544 vaga_p1_esquerda
    lea.l   $c200.w,a3                                  ; 28548 objeto_jogador2
    lea.l   $c000.w,a5                                  ; 2854C objetos
    cmpi.b  #$2,$1(a4)                                  ; 28550
    beq.b   loc_2856C                                   ; 28556
    move.w  #$6,d0                                      ; 28558
    move.w  #$2,d3                                      ; 2855C
    lea.l   $ed5e.w,a0                                  ; 28560 vaga_p2_esquerda
    lea.l   $c000.w,a3                                  ; 28564 objetos
    lea.l   $c200.w,a5                                  ; 28568 objeto_jogador2
loc_2856C:
    tst.w   (a4,d0.w)                                   ; 2856C
    bmi.b   loc_2857A                                   ; 28570
    tst.b   (a0)+                                       ; 28572
    beq.b   loc_285C2                                   ; 28574
    tst.b   (a0)+                                       ; 28576
    beq.b   loc_285C2                                   ; 28578
loc_2857A:
    movea.l a3,a5                                       ; 2857A
    move.w  $2c(a5),d1                                  ; 2857C
    sub.w   $2c(a6),d1                                  ; 28580 x_base
    move.w  $30(a5),d2                                  ; 28584
    sub.w   $30(a6),d2                                  ; 28588 z_base
    move.l  (a4,d3.w),d0                                ; 2858C
    lea.l   loc_28CC2(pc),a1                            ; 28590
    moveq   #$0,d3                                      ; 28594
    move.b  $3d(a6),d3                                  ; 28596 temperamento
    add.w   d3,d3                                       ; 2859A
    add.b   $8(a6),d3                                   ; 2859C numero_do_slot
    andi.w  #$e,d3                                      ; 285A0
    move.w  (a1,d3.w),d3                                ; 285A4
    sub.l   d0,d3                                       ; 285A8
    bcs.b   loc_28610                                   ; 285AA
    neg.w   d1                                          ; 285AC
    neg.w   d2                                          ; 285AE
    cmpi.w  #$200,d3                                    ; 285B0
    bcc.b   loc_28610                                   ; 285B4
    clr.w   $44(a6)                                     ; 285B6 alvo_vel_x
    clr.w   $4a(a6)                                     ; 285BA alvo_vel_z
    bra.w   loc_286B6                                   ; 285BE
loc_285C2:
    move.w  $2c(a5),d1                                  ; 285C2
    add.w   d7,d1                                       ; 285C6
    sub.w   $2c(a6),d1                                  ; 285C8 x_base
    move.w  $30(a5),d2                                  ; 285CC
    sub.w   $30(a6),d2                                  ; 285D0 z_base
    move.w  d2,d3                                       ; 285D4
    bpl.b   loc_285DA                                   ; 285D6
    neg.w   d3                                          ; 285D8
loc_285DA:
    cmpi.w  #$3,d3                                      ; 285DA
    bcc.b   loc_28610                                   ; 285DE
    tst.w   d7                                          ; 285E0
    beq.b   loc_28610                                   ; 285E2
    bpl.b   loc_285EC                                   ; 285E4
    move.w  d1,d3                                       ; 285E6
    bmi.b   loc_28610                                   ; 285E8
    bra.b   loc_285F2                                   ; 285EA
loc_285EC:
    move.w  d1,d3                                       ; 285EC
    bpl.b   loc_28610                                   ; 285EE
    neg.w   d3                                          ; 285F0
loc_285F2:
    cmpi.w  #$50,d3                                     ; 285F2
    bcs.b   loc_28610                                   ; 285F6
    move.w  $ed32.w,d4                                  ; 285F8 camera_x
    addi.w  #$a0,d4                                     ; 285FC
    sub.w   $2c(a6),d4                                  ; 28600 x_base
    bpl.b   loc_28608                                   ; 28604
    neg.w   d4                                          ; 28606
loc_28608:
    cmpi.w  #$80,d4                                     ; 28608
    bcs.w   loc_2876E                                   ; 2860C
loc_28610:
    moveq   #$0,d6                                      ; 28610
    tst.w   d7                                          ; 28612
    bmi.b   loc_2861C                                   ; 28614
    bne.b   loc_28628                                   ; 28616
    tst.w   d1                                          ; 28618
    bpl.b   loc_28628                                   ; 2861A
loc_2861C:
    bsr.b   sub_28638                                   ; 2861C
    tst.w   d0                                          ; 2861E
    bmi.w   loc_28758                                   ; 28620
    bra.w   loc_286B6                                   ; 28624
loc_28628:
    neg.w   d1                                          ; 28628
    bsr.b   sub_28638                                   ; 2862A
    tst.w   d0                                          ; 2862C
    bmi.w   loc_28758                                   ; 2862E
    neg.w   $44(a6)                                     ; 28632 alvo_vel_x
    bra.b   loc_286B6                                   ; 28636

sub_28638:
    tst.w   d1                                          ; 28638
    bpl.b   loc_2866E                                   ; 2863A
    neg.w   d1                                          ; 2863C
    cmpi.w  #$10,d1                                     ; 2863E
    bcc.b   loc_2864E                                   ; 28642
    tst.w   d2                                          ; 28644
    beq.b   loc_2866E                                   ; 28646
    bset.b  #$1,d6                                      ; 28648
    bra.b   loc_28672                                   ; 2864C
loc_2864E:
    bset.b  #$1,d6                                      ; 2864E
    move.w  d2,d3                                       ; 28652
    bpl.b   loc_28658                                   ; 28654
    neg.w   d3                                          ; 28656
loc_28658:
    cmpi.w  #$10,d3                                     ; 28658
    bcs.b   loc_2866A                                   ; 2865C
    tst.b   d7                                          ; 2865E
    beq.b   loc_28682                                   ; 28660
    cmpi.w  #$80,d1                                     ; 28662
    bcc.b   loc_286B2                                   ; 28666
    bra.b   loc_28682                                   ; 28668
loc_2866A:
    neg.w   d2                                          ; 2866A
    bra.b   loc_28676                                   ; 2866C
loc_2866E:
    bset.b  #$0,d6                                      ; 2866E
loc_28672:
    tst.w   d2                                          ; 28672
    beq.b   loc_28682                                   ; 28674
loc_28676:
    bpl.b   loc_2867E                                   ; 28676
    bset.b  #$2,d6                                      ; 28678
    bra.b   loc_28682                                   ; 2867C
loc_2867E:
    bset.b  #$3,d6                                      ; 2867E
loc_28682:
    lea.l   loc_198A4.l,a0                              ; 28682
    andi.w  #$f,d6                                      ; 28688
    add.w   d6,d6                                       ; 2868C
    add.w   d6,d6                                       ; 2868E
    adda.w  d6,a0                                       ; 28690
    move.w  (a0)+,d0                                    ; 28692
    move.w  (a0)+,d6                                    ; 28694
    btst.b  #$3,$0.w(a6)                                ; 28696 flags
    bne.b   loc_286A6                                   ; 2869C
    add.w   d0,d0                                       ; 2869E
    add.w   d0,d0                                       ; 286A0
    add.w   d6,d6                                       ; 286A2
    add.w   d6,d6                                       ; 286A4
loc_286A6:
    move.w  d0,$44(a6)                                  ; 286A6 alvo_vel_x
    move.w  d6,$4a(a6)                                  ; 286AA alvo_vel_z
    moveq   #$0,d0                                      ; 286AE
    rts                                                 ; 286B0
loc_286B2:
    moveq   #-$1,d0                                     ; 286B2
    rts                                                 ; 286B4
loc_286B6:
    moveq   #$0,d1                                      ; 286B6
    move.w  $2c(a5),d0                                  ; 286B8
    sub.w   $2c(a6),d0                                  ; 286BC x_base
    beq.b   loc_286E4                                   ; 286C0
    tst.w   d0                                          ; 286C2
    bpl.b   loc_286D6                                   ; 286C4
    bset.b  #$7,$c(a6)                                  ; 286C6 direcao(b7)/costas(b4)
    tst.w   $44(a6)                                     ; 286CC alvo_vel_x
    bmi.b   loc_286E4                                   ; 286D0
    moveq   #$1,d1                                      ; 286D2
    bra.b   loc_286E4                                   ; 286D4
loc_286D6:
    bclr.b  #$7,$c(a6)                                  ; 286D6 direcao(b7)/costas(b4)
    tst.w   $44(a6)                                     ; 286DC alvo_vel_x
    bpl.b   loc_286E4                                   ; 286E0
    moveq   #$1,d1                                      ; 286E2
loc_286E4:
    bset.b  #$4,$c(a6)                                  ; 286E4 direcao(b7)/costas(b4)
    move.w  $30(a5),d0                                  ; 286EA
    addq.w  #$4,d0                                      ; 286EE
    sub.w   $30(a6),d0                                  ; 286F0 z_base
    bpl.b   loc_286FC                                   ; 286F4
    bclr.b  #$4,$c(a6)                                  ; 286F6 direcao(b7)/costas(b4)
loc_286FC:
    btst.b  #$4,$c(a6)                                  ; 286FC direcao(b7)/costas(b4)
    beq.b   loc_28718                                   ; 28702
    lea.l   script_28DCE(pc),a0                         ; 28704 script_28DCE
    tst.w   $4a(a6)                                     ; 28708 alvo_vel_z
    bmi.b   loc_28712                                   ; 2870C
    tst.w   d1                                          ; 2870E
    beq.b   loc_2872A                                   ; 28710
loc_28712:
    lea.l   script_28E0A(pc),a0                         ; 28712 script_28E0A
    bra.b   loc_2872A                                   ; 28716
loc_28718:
    lea.l   script_28E46(pc),a0                         ; 28718 script_28E46
    tst.w   $4a(a6)                                     ; 2871C alvo_vel_z
    bpl.b   loc_28726                                   ; 28720
    tst.w   d1                                          ; 28722
    beq.b   loc_2872A                                   ; 28724
loc_28726:
    lea.l   script_28E82(pc),a0                         ; 28726 script_28E82
loc_2872A:
    cmp.b   $25(a6),d1                                  ; 2872A
    beq.b   loc_28738                                   ; 2872E
    neg.b   $23(a6)                                     ; 28730 passo_do_script
    addq.b  #$3,$23(a6)                                 ; 28734 passo_do_script
loc_28738:
    move.b  d1,$25(a6)                                  ; 28738
    move.l  a0,$28(a6)                                  ; 2873C script
    tst.w   $44(a6)                                     ; 28740 alvo_vel_x
    bne.w   loc_28C3E                                   ; 28744
    tst.w   $4a(a6)                                     ; 28748 alvo_vel_z
    bne.w   loc_28C3E                                   ; 2874C
    addq.b  #$1,$24(a6)                                 ; 28750 duracao_do_passo
    bra.w   loc_28C3E                                   ; 28754
loc_28758:
    clr.b   $3c(a6)                                     ; 28758
    move.w  #$20,d0                                     ; 2875C
    neg.w   d7                                          ; 28760
    move.w  #$300,$44(a6)                               ; 28762 alvo_vel_x
    lea.l   script_28EBE(pc),a0                         ; 28768 script_28EBE
    bra.b   loc_28782                                   ; 2876C
loc_2876E:
    move.b  #$1,$3c(a6)                                 ; 2876E
    move.w  #$ffa0,d0                                   ; 28774
    move.w  #$400,$44(a6)                               ; 28778 alvo_vel_x
    lea.l   script_28F12(pc),a0                         ; 2877E script_28F12
loc_28782:
    move.l  a0,$28(a6)                                  ; 28782 script
    bclr.b  #$7,$c(a6)                                  ; 28786 direcao(b7)/costas(b4)
    move.w  #$80,$42(a6)                                ; 2878C acel_x
    tst.w   d7                                          ; 28792
    bmi.b   loc_287A2                                   ; 28794
    bset.b  #$7,$c(a6)                                  ; 28796 direcao(b7)/costas(b4)
    neg.w   $44(a6)                                     ; 2879C alvo_vel_x
    neg.w   d0                                          ; 287A0
loc_287A2:
    add.w   $2c(a5),d0                                  ; 287A2
    move.w  d0,$3a(a6)                                  ; 287A6
    move.b  #$2,$22(a6)                                 ; 287AA estado
    moveq   #$0,d0                                      ; 287B0
    move.w  d0,$46(a6)                                  ; 287B2 vel_z
    move.w  d0,$4a(a6)                                  ; 287B6 alvo_vel_z
    move.b  d0,$23(a6)                                  ; 287BA passo_do_script
    move.b  #$1,$24(a6)                                 ; 287BE duracao_do_passo

gigante_verde_estado_02:
    move.w  $3a(a6),d0                                  ; 287C4
    sub.w   $2c(a6),d0                                  ; 287C8 x_base
    tst.w   $44(a6)                                     ; 287CC alvo_vel_x
    bmi.b   loc_287D8                                   ; 287D0
    tst.w   d0                                          ; 287D2
    bpl.b   loc_287DC                                   ; 287D4
    bra.b   loc_287F2                                   ; 287D6
loc_287D8:
    tst.w   d0                                          ; 287D8
    bpl.b   loc_287F2                                   ; 287DA
loc_287DC:
    move.b  $58(a6),d0                                  ; 287DC colisao
    andi.w  #$c0,d0                                     ; 287E0
    beq.w   loc_28C3E                                   ; 287E4
    move.b  #$1,$22(a6)                                 ; 287E8 estado
    bra.w   loc_28C3E                                   ; 287EE
loc_287F2:
    tst.b   $3c(a6)                                     ; 287F2
    bne.b   loc_287FC                                   ; 287F6
    bra.w   loc_284C8                                   ; 287F8
loc_287FC:
    move.b  #$3,$22(a6)                                 ; 287FC estado
    move.w  #$fd00,$4c(a6)                              ; 28802 vel_y
    clr.b   $23(a6)                                     ; 28808 passo_do_script
    move.b  #$1,$24(a6)                                 ; 2880C duracao_do_passo
    lea.l   script_291A2(pc),a0                         ; 28812 script_291A2
    move.l  a0,$28(a6)                                  ; 28816 script
    bclr.b  #$4,$58(a6)                                 ; 2881A colisao
    clr.b   $25(a6)                                     ; 28820

gigante_verde_estado_03:
    btst.b  #$4,$58(a6)                                 ; 28824 colisao
    bne.b   loc_28854                                   ; 2882A
    tst.b   $25(a6)                                     ; 2882C
    bne.b   loc_2884C                                   ; 28830
    move.b  $58(a6),d0                                  ; 28832 colisao
    andi.w  #$c0,d0                                     ; 28836
    bne.b   loc_2884C                                   ; 2883A
    moveq   #$1,d5                                      ; 2883C
    move.l  a5,-(a7)                                    ; 2883E
    moveq   #$0,d0                                      ; 28840
    movea.l (a7)+,a5                                    ; 28842
    tst.b   d0                                          ; 28844
    beq.w   loc_28C3E                                   ; 28846
    bra.b   loc_28854                                   ; 2884A
loc_2884C:
    clr.w   $40(a6)                                     ; 2884C vel_x
    clr.w   $44(a6)                                     ; 28850 alvo_vel_x
loc_28854:
    move.b  #$80,d6                                     ; 28854
    moveq   #$0,d7                                      ; 28858
    tst.w   $44(a6)                                     ; 2885A alvo_vel_x
    bmi.w   loc_284C8                                   ; 2885E
    move.b  #$40,d6                                     ; 28862
    bra.w   loc_284C8                                   ; 28866

gigante_verde_estado_04:
    move.w  $ec2a.w,d0                                  ; 2886A contador_de_quadros
    andi.w  #$7,d0                                      ; 2886E
    cmp.b   $f(a6),d0                                   ; 28872 fase_de_decisao
    beq.b   loc_2887C                                   ; 28876
    moveq   #-$1,d3                                     ; 28878
    rts                                                 ; 2887A
loc_2887C:
    lea.l   tabela_de_alcance_dos_golpes_gigante_verde(pc),a1; 2887C tabela_de_alcance_dos_golpes_gigante_verde
    jmp     ia_escolhe_ataque.l                         ; 28880
loc_28886:
    lea.l   tabela_de_golpes_gigante_verde(pc),a0       ; 28886 tabela_de_golpes_gigante_verde
    add.w   d3,d3                                       ; 2888A
    add.w   d3,d3                                       ; 2888C
    movea.l (a0,d3.w),a0                                ; 2888E
    jmp     (a0)                                        ; 28892

gigante_verde_golpe_5:
    move.b  #$16,$22(a6)                                ; 28894 estado
    lea.l   script_28FC6(pc),a0                         ; 2889A script_28FC6
    btst.b  #$0,$3d(a6)                                 ; 2889E temperamento
    beq.b   loc_288D4                                   ; 288A4
    move.b  #$98,$3e(a6)                                ; 288A6 som_do_golpe
    lea.l   script_28F66(pc),a0                         ; 288AC script_28F66
    bra.b   loc_288D4                                   ; 288B0

gigante_verde_golpe_0:
    move.b  #$15,$22(a6)                                ; 288B2 estado
    move.b  #$98,$3e(a6)                                ; 288B8 som_do_golpe
    lea.l   script_29090(pc),a0                         ; 288BE script_29090
    bra.b   loc_288D4                                   ; 288C2

gigante_verde_golpe_6:
    move.b  #$17,$22(a6)                                ; 288C4 estado
    bset.b  #$7,$d(a6)                                  ; 288CA
    lea.l   script_2915A(pc),a0                         ; 288D0 script_2915A
loc_288D4:
    move.l  a0,$28(a6)                                  ; 288D4 script
    move.b  #$1,$24(a6)                                 ; 288D8 duracao_do_passo
    moveq   #$0,d0                                      ; 288DE
    move.b  d0,$23(a6)                                  ; 288E0 passo_do_script
    move.w  d0,$40(a6)                                  ; 288E4 vel_x
    move.w  d0,$42(a6)                                  ; 288E8 acel_x
    move.w  d0,$44(a6)                                  ; 288EC alvo_vel_x
    move.w  d0,$46(a6)                                  ; 288F0 vel_z
    move.w  d0,$48(a6)                                  ; 288F4 acel_z
    move.w  d0,$4a(a6)                                  ; 288F8 alvo_vel_z
    bra.b   gigante_verde_estado_16                     ; 288FC

gigante_verde_estado_23:
    bset.b  #$7,$d(a6)                                  ; 288FE

gigante_verde_estado_16:
    tst.b   $23(a6)                                     ; 28904 passo_do_script
    bne.w   loc_28C3E                                   ; 28908
    cmpi.b  #$2,$24(a6)                                 ; 2890C duracao_do_passo
    bcs.w   loc_28C3E                                   ; 28912
    beq.w   loc_28460                                   ; 28916
    bsr.w   gigante_verde_estado_04                     ; 2891A
    tst.w   d3                                          ; 2891E
    bpl.w   loc_28886                                   ; 28920
    bra.w   loc_28C3E                                   ; 28924

gigante_verde_reacao_00:
    cmpi.b  #$2,$7b(a6)                                 ; 28928 vulnerabilidade
    bcc.w   gigante_verde_reacao_04                     ; 2892E
    tst.b   $70(a6)                                     ; 28932 energia
    beq.w   gigante_verde_reacao_04                     ; 28936
    moveq   #-$6d,d0                                    ; 2893A
    tst.b   $7b(a6)                                     ; 2893C vulnerabilidade
    bne.b   gigante_verde_reacao_01                     ; 28940
    move.b  #$6,$22(a6)                                 ; 28942 estado
    lea.l   script_291BA(pc),a0                         ; 28948 script_291BA
    bra.b   loc_28960                                   ; 2894C

gigante_verde_reacao_01:
    moveq   #-$6d,d0                                    ; 2894E
    move.b  #$4,$79(a6)                                 ; 28950 golpe_recebido
    move.b  #$9,$22(a6)                                 ; 28956 estado
    lea.l   script_291DE(pc),a0                         ; 2895C script_291DE
loc_28960:
    move.b  $79(a6),$7b(a6)                             ; 28960 golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                     ; 28966 golpe_recebido
    move.l  a0,$28(a6)                                  ; 2896A script
    jsr     toca_som.l                                  ; 2896E Poe o comando D0 na fila $EC40.
    clr.b   $23(a6)                                     ; 28974 passo_do_script
    move.b  #$1,$24(a6)                                 ; 28978 duracao_do_passo
    moveq   #$0,d0                                      ; 2897E
    move.w  d0,$40(a6)                                  ; 28980 vel_x
    move.w  d0,$44(a6)                                  ; 28984 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 28988 vel_z
    move.w  d0,$4a(a6)                                  ; 2898C alvo_vel_z
    move.b  $7a(a6),d0                                  ; 28990
    jmp     desconta_energia.l                          ; 28994

gigante_verde_estado_06:
    tst.b   $23(a6)                                     ; 2899A passo_do_script
    bne.w   loc_28C3E                                   ; 2899E
    cmpi.b  #$2,$24(a6)                                 ; 289A2 duracao_do_passo
    bne.w   loc_28C3E                                   ; 289A8
    clr.b   $7b(a6)                                     ; 289AC vulnerabilidade
    bra.w   loc_28460                                   ; 289B0

gigante_verde_reacao_04:
    move.b  #$ff,$79(a6)                                ; 289B4 golpe_recebido
    move.b  #$a,$22(a6)                                 ; 289BA estado
    lea.l   script_2920E(pc),a0                         ; 289C0 script_2920E
    bra.b   loc_289D6                                   ; 289C4
    move.b  #$ff,$79(a6)                                ; 289C6 golpe_recebido
    move.b  #$b,$22(a6)                                 ; 289CC estado
    lea.l   script_2920E(pc),a0                         ; 289D2 script_2920E
loc_289D6:
    move.b  $79(a6),$7b(a6)                             ; 289D6 golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                     ; 289DC golpe_recebido
    move.l  a0,$28(a6)                                  ; 289E0 script
    clr.b   $23(a6)                                     ; 289E4 passo_do_script
    move.b  #$1,$24(a6)                                 ; 289E8 duracao_do_passo
    moveq   #$0,d0                                      ; 289EE
    move.w  d0,$46(a6)                                  ; 289F0 vel_z
    move.w  d0,$4a(a6)                                  ; 289F4 alvo_vel_z
    move.w  #$fd00,d1                                   ; 289F8
    btst.b  #$7,$c(a6)                                  ; 289FC direcao(b7)/costas(b4)
    beq.b   loc_28A06                                   ; 28A02
    neg.w   d1                                          ; 28A04
loc_28A06:
    move.w  #$fc00,$4c(a6)                              ; 28A06 vel_y
    move.w  d1,$40(a6)                                  ; 28A0C vel_x
    move.w  d1,$44(a6)                                  ; 28A10 alvo_vel_x
    bclr.b  #$4,$58(a6)                                 ; 28A14 colisao
    move.b  $7a(a6),d0                                  ; 28A1A
    jsr     desconta_energia.l                          ; 28A1E Desconta D0 da energia +$70.
    moveq   #-$6b,d0                                    ; 28A24
    jsr     toca_som.l                                  ; 28A26 Poe o comando D0 na fila $EC40.
    tst.b   $70(a6)                                     ; 28A2C energia
    bne.b   loc_28A3C                                   ; 28A30
    moveq   #$2,d1                                      ; 28A32
    jsr     sub_195E2.l                                 ; 28A34
    moveq   #$4b,d0                                     ; 28A3A
loc_28A3C:
    jmp     toca_som.l                                  ; 28A3C

gigante_verde_estado_10:
    btst.b  #$4,$58(a6)                                 ; 28A42 colisao
    bne.w   loc_28AF6                                   ; 28A48
    bra.w   loc_28C3E                                   ; 28A4C

gigante_verde_reacao_06:
    move.b  #$ff,$7b(a6)                                ; 28A50 vulnerabilidade
    clr.b   $79(a6)                                     ; 28A56 golpe_recebido
    move.b  #$c,$22(a6)                                 ; 28A5A estado
    lea.l   script_29256(pc),a0                         ; 28A60 script_29256
    move.l  a0,$28(a6)                                  ; 28A64 script
    clr.b   $23(a6)                                     ; 28A68 passo_do_script
    move.b  #$d,$24(a6)                                 ; 28A6C duracao_do_passo
    moveq   #$0,d0                                      ; 28A72
    move.w  d0,$40(a6)                                  ; 28A74 vel_x
    move.w  d0,$44(a6)                                  ; 28A78 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 28A7C vel_z
    move.w  d0,$4a(a6)                                  ; 28A80 alvo_vel_z
    rts                                                 ; 28A84

gigante_verde_estado_12:
    cmpi.b  #$4,$23(a6)                                 ; 28A86 passo_do_script
    beq.b   loc_28AC6                                   ; 28A8C
    bcs.w   loc_28C3E                                   ; 28A8E
    btst.b  #$4,$58(a6)                                 ; 28A92 colisao
    beq.w   loc_28C3E                                   ; 28A98
    moveq   #$4,d0                                      ; 28A9C
    jsr     desconta_energia.l                          ; 28A9E Desconta D0 da energia +$70.
    bchg.b  #$7,$c(a6)                                  ; 28AA4 direcao(b7)/costas(b4)
    tst.b   $70(a6)                                     ; 28AAA energia
    bne.w   loc_28AF6                                   ; 28AAE
    moveq   #$1,d1                                      ; 28AB2
    jsr     sub_195E2.l                                 ; 28AB4
    moveq   #$4b,d0                                     ; 28ABA
    jsr     toca_som.l                                  ; 28ABC Poe o comando D0 na fila $EC40.
    bra.w   loc_28AF6                                   ; 28AC2
loc_28AC6:
    move.w  #$ffe0,d0                                   ; 28AC6
    move.w  #$fd00,d1                                   ; 28ACA
    btst.b  #$7,$c(a6)                                  ; 28ACE direcao(b7)/costas(b4)
    beq.b   loc_28ADA                                   ; 28AD4
    neg.w   d0                                          ; 28AD6
    neg.w   d1                                          ; 28AD8
loc_28ADA:
    add.w   d0,$10(a6)                                  ; 28ADA x
    subi.w  #$30,$18(a6)                                ; 28ADE y
    move.w  #$fe00,$4c(a6)                              ; 28AE4 vel_y
    move.w  d1,$40(a6)                                  ; 28AEA vel_x
    move.w  d1,$44(a6)                                  ; 28AEE alvo_vel_x
    bra.w   loc_28C3E                                   ; 28AF2
loc_28AF6:
    move.b  #$1,$eca5.w                                 ; 28AF6
    tst.b   $70(a6)                                     ; 28AFC energia
    beq.w   sub_28B5A                                   ; 28B00
    move.b  #$ff,$7b(a6)                                ; 28B04 vulnerabilidade
    clr.b   $79(a6)                                     ; 28B0A golpe_recebido
    move.b  #$d,$22(a6)                                 ; 28B0E estado
    lea.l   script_292B6(pc),a0                         ; 28B14 script_292B6
    move.l  a0,$28(a6)                                  ; 28B18 script
    clr.b   $23(a6)                                     ; 28B1C passo_do_script
    move.b  #$1,$24(a6)                                 ; 28B20 duracao_do_passo
    moveq   #$0,d0                                      ; 28B26
    move.w  d0,$40(a6)                                  ; 28B28 vel_x
    move.w  d0,$44(a6)                                  ; 28B2C alvo_vel_x
    move.w  d0,$46(a6)                                  ; 28B30 vel_z
    move.w  d0,$4a(a6)                                  ; 28B34 alvo_vel_z
    moveq   #-$60,d0                                    ; 28B38
    jmp     toca_som.l                                  ; 28B3A

gigante_verde_estado_13:
    tst.b   $23(a6)                                     ; 28B40 passo_do_script
    bne.w   loc_28C3E                                   ; 28B44
    cmpi.b  #$2,$24(a6)                                 ; 28B48 duracao_do_passo
    bne.w   loc_28C3E                                   ; 28B4E
    clr.b   $7b(a6)                                     ; 28B52 vulnerabilidade
    bra.w   loc_28460                                   ; 28B56

sub_28B5A:
    move.b  #$ff,$7b(a6)                                ; 28B5A vulnerabilidade
    clr.b   $79(a6)                                     ; 28B60 golpe_recebido
    move.b  #$e,$22(a6)                                 ; 28B64 estado
    lea.l   script_292E6(pc),a0                         ; 28B6A script_292E6
    move.l  a0,$28(a6)                                  ; 28B6E script
    clr.b   $23(a6)                                     ; 28B72 passo_do_script
    move.b  #$1,$24(a6)                                 ; 28B76 duracao_do_passo
    moveq   #$0,d0                                      ; 28B7C
    move.w  d0,$40(a6)                                  ; 28B7E vel_x
    move.w  d0,$44(a6)                                  ; 28B82 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 28B86 vel_z
    move.w  d0,$4a(a6)                                  ; 28B8A alvo_vel_z
    moveq   #-$60,d0                                    ; 28B8E
    jmp     toca_som.l                                  ; 28B90

gigante_verde_estado_14:
    tst.b   $23(a6)                                     ; 28B96 passo_do_script
    beq.w   loc_28C3E                                   ; 28B9A
    bsr.b   sub_28BA2                                   ; 28B9E
    bra.b   gigante_verde_estado_15                     ; 28BA0

sub_28BA2:
    move.b  #$ff,$7b(a6)                                ; 28BA2 vulnerabilidade
    clr.b   $79(a6)                                     ; 28BA8 golpe_recebido
    move.b  #$f,$22(a6)                                 ; 28BAC estado
    lea.l   script_2930A(pc),a0                         ; 28BB2 script_2930A
    move.l  a0,$28(a6)                                  ; 28BB6 script
    clr.b   $23(a6)                                     ; 28BBA passo_do_script
    move.b  #$1,$24(a6)                                 ; 28BBE duracao_do_passo
    moveq   #$0,d0                                      ; 28BC4
    move.w  d0,$40(a6)                                  ; 28BC6 vel_x
    move.w  d0,$44(a6)                                  ; 28BCA alvo_vel_x
    move.w  d0,$46(a6)                                  ; 28BCE vel_z
    move.w  d0,$4a(a6)                                  ; 28BD2 alvo_vel_z
    subq.w  #$1,$ed5a.w                                 ; 28BD6 inimigos_vivos
    move.b  $b(a6),$3f(a6)                              ; 28BDA paleta; variante
    move.b  #$1e,$26(a6)                                ; 28BE0 temporizador
    rts                                                 ; 28BE6

gigante_verde_estado_15:
    btst.b  #$3,$0.w(a6)                                ; 28BE8 flags
    beq.b   loc_28C2A                                   ; 28BEE
    tst.b   $26(a6)                                     ; 28BF0 temporizador
    beq.w   loc_28C3E                                   ; 28BF4
    subq.b  #$1,$26(a6)                                 ; 28BF8 temporizador
    bne.b   loc_28C06                                   ; 28BFC
    move.b  #$97,$b(a6)                                 ; 28BFE paleta
    bra.b   loc_28C1A                                   ; 28C04
loc_28C06:
    move.b  $3f(a6),$b(a6)                              ; 28C06 variante; paleta
    btst.b  #$0,$26(a6)                                 ; 28C0C temporizador
    bne.b   loc_28C1A                                   ; 28C12
    move.b  #$0,$b(a6)                                  ; 28C14 paleta
loc_28C1A:
    jsr     libera_paleta.l                             ; 28C1A Libera a linha de paleta do objeto.
    jsr     aloca_paleta.l                              ; 28C20 Procura ou carrega a paleta +$0B numa das linhas do hardware.
    bra.w   loc_28C3E                                   ; 28C26
loc_28C2A:
    clr.b   $7b(a6)                                     ; 28C2A vulnerabilidade
    clr.w   $0.w(a6)                                    ; 28C2E flags
    jsr     libera_paleta.l                             ; 28C32 Libera a linha de paleta do objeto.
    jmp     oculta_sprite.l                             ; 28C38
loc_28C3E:
    jsr     acelera_x.l                                 ; 28C3E Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z.l                                 ; 28C44 Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade.l                                 ; 28C4A Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao.l                           ; 28C50 Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     colisao_cenario.l                           ; 28C56 Compara com o mapa de alturas.
    jsr     ia_distancias.l                             ; 28C5C Distancia ao quadrado ate cada jogador e escolha do alvo.
    jsr     script_com_caixa_salvando.l                 ; 28C62 Salva a posicao base e cai em $BD66.
    jsr     toca_som_do_golpe.l                         ; 28C68 Toca +$3E no segundo passo do script.
    cmpi.b  #$17,$22(a6)                                ; 28C6E estado
    beq.b   loc_28CA4                                   ; 28C74
    jsr     sub_0ADB2.l                                 ; 28C76
    tst.b   d0                                          ; 28C7C
    beq.b   loc_28C8E                                   ; 28C7E
    cmpi.b  #$3,$22(a6)                                 ; 28C80 estado
    bne.b   loc_28C8E                                   ; 28C86
    move.b  #$1,$25(a6)                                 ; 28C88
loc_28C8E:
    cmpi.b  #$e,$22(a6)                                 ; 28C8E estado
    bne.b   loc_28CA4                                   ; 28C94
    btst.b  #$2,$24(a6)                                 ; 28C96 duracao_do_passo
    beq.b   loc_28CA4                                   ; 28C9C
    jmp     oculta_sprite.l                             ; 28C9E
loc_28CA4:
    jmp     desenha_base_centro.l                       ; 28CA4
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 28CAA
    dc.w    $4E71,$4E71,$4E71,$4E71                     ; 28CBA
loc_28CC2:
    dc.w    $5C00,$3C00,$4C00,$2C00,$2400,$4400,$3400,$5400; 28CC2
tabela_de_estados_gigante_verde:
    dc.l    gigante_verde_estado_00
    dc.l    gigante_verde_estado_01
    dc.l    gigante_verde_estado_02
    dc.l    gigante_verde_estado_03
    dc.l    gigante_verde_estado_04
    dc.l    gigante_verde_estado_04
    dc.l    gigante_verde_estado_06
    dc.l    gigante_verde_estado_06
    dc.l    gigante_verde_estado_06
    dc.l    gigante_verde_estado_06
    dc.l    gigante_verde_estado_10
    dc.l    gigante_verde_estado_10
    dc.l    gigante_verde_estado_12
    dc.l    gigante_verde_estado_13
    dc.l    gigante_verde_estado_14
    dc.l    gigante_verde_estado_15
    dc.l    gigante_verde_estado_16
    dc.l    gigante_verde_estado_16
    dc.l    gigante_verde_estado_16
    dc.l    gigante_verde_estado_16
    dc.l    gigante_verde_estado_16
    dc.l    gigante_verde_estado_16
    dc.l    gigante_verde_estado_16
    dc.l    gigante_verde_estado_23
    dc.l    gigante_verde_estado_04
    dc.l    gigante_verde_estado_04
    dc.l    gigante_verde_estado_04
tabela_de_reacoes_gigante_verde:
    dc.l    gigante_verde_reacao_00
    dc.l    gigante_verde_reacao_01
    dc.l    gigante_verde_reacao_01
    dc.l    gigante_verde_reacao_01
    dc.l    gigante_verde_reacao_04
    dc.l    gigante_verde_reacao_04
    dc.l    gigante_verde_reacao_06
    dc.l    gigante_verde_reacao_06
    dc.l    gigante_verde_reacao_06
    dc.l    gigante_verde_reacao_06
    dc.l    gigante_verde_reacao_06
tabela_de_alcance_dos_golpes_gigante_verde:
    dc.w    $0002,$9090,$0002,$9090,$0002,$9090,$0002,$9090; 28D6A
    dc.w    $0002,$9090,$0002,$8FC6,$0002,$915A         ; 28D7A
tabela_de_golpes_gigante_verde:
    dc.l    gigante_verde_golpe_0
    dc.l    gigante_verde_golpe_0
    dc.l    gigante_verde_golpe_0
    dc.l    gigante_verde_golpe_0
    dc.l    gigante_verde_golpe_0
    dc.l    gigante_verde_golpe_5
    dc.l    gigante_verde_golpe_6
    dc.w    $0000,$00FF,$0000,$0000                     ; 28DA2
script_28DAA:
* script de 12 bytes por passo, 2 passos
    dc.w    2
    dc.b    $0A,$01,$FF,$F9,$00,$06,$F8,$16,$B2,$FA,$01,$0F     ; dur 10 dx -7 dy 6 quadro 271
    dc.b    $0A,$01,$FF,$F8,$00,$06,$F9,$17,$B2,$FA,$01,$0E     ; dur 10 dx -8 dy 6 quadro 270
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 28DC4
script_28DCE:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $0C,$01,$00,$08,$00,$04,$E9,$07,$B4,$FC,$00,$E1     ; dur 12 dx 8 dy 4 quadro 225
    dc.b    $0C,$01,$00,$09,$00,$06,$E8,$06,$B2,$FA,$00,$E2     ; dur 12 dx 9 dy 6 quadro 226
    dc.b    $0C,$01,$00,$05,$00,$0D,$EC,$0A,$AB,$F3,$00,$E3     ; dur 12 dx 5 dy 13 quadro 227
    dc.b    $0C,$01,$00,$08,$00,$0B,$E9,$07,$AD,$F5,$00,$E4     ; dur 12 dx 8 dy 11 quadro 228
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 28E00
script_28E0A:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $0C,$01,$00,$08,$00,$0B,$E9,$07,$AD,$F5,$00,$E4     ; dur 12 dx 8 dy 11 quadro 228
    dc.b    $0C,$01,$00,$05,$00,$0D,$EC,$0A,$AB,$F3,$00,$E3     ; dur 12 dx 5 dy 13 quadro 227
    dc.b    $0C,$01,$00,$09,$00,$06,$E8,$06,$B2,$FA,$00,$E2     ; dur 12 dx 9 dy 6 quadro 226
    dc.b    $0C,$01,$00,$08,$00,$04,$E9,$07,$B4,$FC,$00,$E1     ; dur 12 dx 8 dy 4 quadro 225
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 28E3C
script_28E46:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $0C,$01,$00,$07,$00,$03,$EA,$08,$B5,$FD,$00,$E5     ; dur 12 dx 7 dy 3 quadro 229
    dc.b    $0C,$01,$00,$04,$00,$00,$ED,$0B,$B8,$00,$00,$E6     ; dur 12 dx 4 dy 0 quadro 230
    dc.b    $0C,$01,$00,$06,$00,$04,$EB,$09,$B4,$FC,$00,$E7     ; dur 12 dx 6 dy 4 quadro 231
    dc.b    $0C,$01,$00,$04,$00,$00,$ED,$0B,$B8,$00,$00,$E8     ; dur 12 dx 4 dy 0 quadro 232
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 28E78
script_28E82:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $0C,$01,$00,$04,$00,$00,$ED,$0B,$B8,$00,$00,$E8     ; dur 12 dx 4 dy 0 quadro 232
    dc.b    $0C,$01,$00,$06,$00,$04,$EB,$09,$B4,$FC,$00,$E7     ; dur 12 dx 6 dy 4 quadro 231
    dc.b    $0C,$01,$00,$04,$00,$00,$ED,$0B,$B8,$00,$00,$E6     ; dur 12 dx 4 dy 0 quadro 230
    dc.b    $0C,$01,$00,$07,$00,$03,$EA,$08,$B5,$FD,$00,$E5     ; dur 12 dx 7 dy 3 quadro 229
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 28EB4
script_28EBE:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $06,$01,$00,$00,$00,$00,$F1,$0F,$B8,$00,$00,$F7     ; dur 6 dx 0 dy 0 quadro 247
    dc.b    $06,$01,$00,$00,$00,$00,$F1,$0F,$B8,$00,$00,$F8     ; dur 6 dx 0 dy 0 quadro 248
    dc.b    $06,$01,$00,$00,$00,$00,$F1,$0F,$B8,$00,$00,$F9     ; dur 6 dx 0 dy 0 quadro 249
    dc.b    $06,$01,$00,$00,$00,$00,$F1,$0F,$B8,$00,$00,$FA     ; dur 6 dx 0 dy 0 quadro 250
    dc.b    $06,$01,$00,$00,$00,$00,$F1,$0F,$B8,$00,$00,$FB     ; dur 6 dx 0 dy 0 quadro 251
    dc.b    $06,$01,$00,$00,$00,$00,$F1,$0F,$B8,$00,$00,$FC     ; dur 6 dx 0 dy 0 quadro 252
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 28F08
script_28F12:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $04,$01,$00,$00,$00,$00,$F1,$0F,$B8,$00,$00,$F7     ; dur 4 dx 0 dy 0 quadro 247
    dc.b    $04,$01,$00,$00,$00,$00,$F1,$0F,$B8,$00,$00,$F8     ; dur 4 dx 0 dy 0 quadro 248
    dc.b    $04,$01,$00,$00,$00,$00,$F1,$0F,$B8,$00,$00,$F9     ; dur 4 dx 0 dy 0 quadro 249
    dc.b    $04,$01,$00,$00,$00,$00,$F1,$0F,$B8,$00,$00,$FA     ; dur 4 dx 0 dy 0 quadro 250
    dc.b    $04,$01,$00,$00,$00,$00,$F1,$0F,$B8,$00,$00,$FB     ; dur 4 dx 0 dy 0 quadro 251
    dc.b    $04,$01,$00,$00,$00,$00,$F1,$0F,$B8,$00,$00,$FC     ; dur 4 dx 0 dy 0 quadro 252
    dc.w    $FFFF,$0510,$0004,$0024,$D0E8               ; 28F5C
script_28F66:
* script de 12 bytes por passo, 7 passos
    dc.w    7
    dc.b    $08,$01,$00,$05,$00,$00,$EC,$0A,$B8,$00,$00,$F4     ; dur 8 dx 5 dy 0 quadro 244
    dc.b    $08,$01,$FF,$F0,$00,$00,$01,$1F,$B8,$00,$00,$F3     ; dur 8 dx -16 dy 0 quadro 243
    dc.b    $04,$01,$00,$05,$00,$00,$EC,$0A,$B8,$00,$00,$F4     ; dur 4 dx 5 dy 0 quadro 244
    dc.b    $04,$01,$00,$06,$00,$00,$EB,$09,$B8,$00,$00,$F5     ; dur 4 dx 6 dy 0 quadro 245
    dc.b    $01,$01,$00,$0E,$00,$00,$E3,$01,$B8,$00,$00,$F6     ; dur 1 dx 14 dy 0 quadro 246
    dc.b    $18,$01,$00,$0E,$00,$00,$E3,$01,$B8,$00,$00,$F6     ; dur 24 dx 14 dy 0 quadro 246
    dc.b    $08,$01,$00,$06,$00,$00,$EB,$09,$B8,$00,$00,$F5     ; dur 8 dx 6 dy 0 quadro 245
    dc.w    $FFFF,$0510,$0005,$0024,$D0E8               ; 28FBC
script_28FC6:
* script de 12 bytes por passo, 12 passos
    dc.w    12
    dc.b    $0C,$01,$00,$05,$00,$00,$EC,$0A,$B8,$00,$00,$F4     ; dur 12 dx 5 dy 0 quadro 244
    dc.b    $08,$01,$00,$05,$00,$00,$EC,$0A,$B8,$00,$00,$F4     ; dur 8 dx 5 dy 0 quadro 244
    dc.b    $08,$01,$FF,$FA,$00,$04,$F7,$15,$B4,$FC,$00,$E9     ; dur 8 dx -6 dy 4 quadro 233
    dc.b    $04,$01,$FF,$F4,$00,$04,$FD,$1B,$B4,$FC,$00,$EF     ; dur 4 dx -12 dy 4 quadro 239
    dc.b    $04,$01,$00,$03,$00,$04,$EE,$0C,$B4,$FC,$00,$F0     ; dur 4 dx 3 dy 4 quadro 240
    dc.b    $01,$01,$00,$0B,$00,$04,$E6,$04,$B4,$FC,$00,$F1     ; dur 1 dx 11 dy 4 quadro 241
    dc.b    $03,$01,$00,$0B,$00,$04,$E6,$04,$B4,$FC,$00,$F1     ; dur 3 dx 11 dy 4 quadro 241
    dc.b    $06,$01,$FF,$F9,$00,$04,$F8,$16,$B4,$FC,$00,$F2     ; dur 6 dx -7 dy 4 quadro 242
    dc.b    $06,$01,$FF,$F9,$00,$04,$F8,$16,$B4,$FC,$00,$F2     ; dur 6 dx -7 dy 4 quadro 242
    dc.b    $06,$01,$00,$0B,$00,$04,$E6,$04,$B4,$FC,$00,$F1     ; dur 6 dx 11 dy 4 quadro 241
    dc.b    $06,$01,$00,$03,$00,$04,$EE,$0C,$B4,$FC,$00,$F0     ; dur 6 dx 3 dy 4 quadro 240
    dc.b    $0C,$01,$00,$05,$00,$00,$EC,$0A,$B8,$00,$00,$F4     ; dur 12 dx 5 dy 0 quadro 244
    dc.w    $8000,$0000,$8000,$0000,$8000,$0000,$80CC,$EBC6; 29058
    dc.w    $80CD,$F5D1,$80CE,$1CD9,$80CE,$1CD9,$80CF,$06F0; 29068
    dc.w    $8000,$0000,$8000,$0000,$8000,$0000,$8000,$0000; 29078
    dc.w    $0C10,$0007,$0028,$B0E4                     ; 29088
script_29090:
* script de 12 bytes por passo, 12 passos
    dc.w    12
    dc.b    $0A,$01,$00,$05,$00,$00,$EC,$0A,$B8,$00,$00,$F4     ; dur 10 dx 5 dy 0 quadro 244
    dc.b    $04,$01,$00,$05,$00,$00,$EC,$0A,$B8,$00,$00,$F4     ; dur 4 dx 5 dy 0 quadro 244
    dc.b    $04,$01,$FF,$FA,$00,$04,$F7,$15,$B4,$FC,$00,$E9     ; dur 4 dx -6 dy 4 quadro 233
    dc.b    $04,$01,$00,$00,$00,$04,$F1,$0F,$B4,$FC,$00,$EA     ; dur 4 dx 0 dy 4 quadro 234
    dc.b    $04,$01,$FF,$FE,$00,$04,$F3,$11,$B4,$FC,$00,$EB     ; dur 4 dx -2 dy 4 quadro 235
    dc.b    $04,$01,$00,$03,$00,$04,$EE,$0C,$B4,$FC,$00,$EC     ; dur 4 dx 3 dy 4 quadro 236
    dc.b    $04,$01,$00,$0E,$00,$04,$E3,$01,$B4,$FC,$00,$ED     ; dur 4 dx 14 dy 4 quadro 237
    dc.b    $01,$01,$00,$12,$00,$04,$DF,$FD,$B4,$FC,$00,$EE     ; dur 1 dx 18 dy 4 quadro 238
    dc.b    $05,$01,$00,$12,$00,$04,$DF,$FD,$B4,$FC,$00,$EE     ; dur 5 dx 18 dy 4 quadro 238
    dc.b    $06,$01,$00,$12,$00,$04,$DF,$FD,$B4,$FC,$00,$EE     ; dur 6 dx 18 dy 4 quadro 238
    dc.b    $06,$01,$00,$0E,$00,$04,$E3,$01,$B4,$FC,$00,$ED     ; dur 6 dx 14 dy 4 quadro 237
    dc.b    $0C,$01,$00,$05,$00,$00,$EC,$0A,$B8,$00,$00,$F4     ; dur 12 dx 5 dy 0 quadro 244
    dc.w    $8000,$0000,$8000,$0000,$8000,$0000,$8000,$0000; 29122
    dc.w    $8000,$0000,$8065,$F3AD,$8066,$14B0,$8067,$25EA; 29132
    dc.w    $8067,$25EA,$8000,$0000,$8000,$0000,$8000,$0000; 29142
    dc.w    $0110,$0001,$0020,$D800                     ; 29152
script_2915A:
* script de 12 bytes por passo, 5 passos
    dc.w    5
    dc.b    $1E,$01,$FF,$F7,$00,$00,$09,$09,$00,$00,$01,$00     ; dur 30 dx -9 dy 0 quadro 256
    dc.b    $06,$01,$00,$00,$00,$00,$00,$00,$00,$00,$00,$FD     ; dur 6 dx 0 dy 0 quadro 253
    dc.b    $06,$01,$00,$06,$00,$00,$FA,$FA,$00,$00,$00,$FE     ; dur 6 dx 6 dy 0 quadro 254
    dc.b    $06,$01,$00,$03,$00,$00,$FD,$FD,$00,$00,$00,$FF     ; dur 6 dx 3 dy 0 quadro 255
    dc.b    $06,$01,$FF,$F7,$00,$00,$09,$09,$00,$00,$01,$00     ; dur 6 dx -9 dy 0 quadro 256
    dc.w    $FFFF,$0510,$0000,$0010,$BAE2               ; 29198
script_291A2:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $08,$01,$00,$00,$00,$00,$F1,$0F,$B8,$00,$01,$01     ; dur 8 dx 0 dy 0 quadro 257
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 291B0
script_291BA:
* script de 12 bytes por passo, 2 passos
    dc.w    2
    dc.b    $3C,$01,$00,$04,$00,$04,$ED,$0B,$B4,$FC,$01,$03     ; dur 60 dx 4 dy 4 quadro 259
    dc.b    $06,$01,$00,$0B,$00,$04,$E6,$04,$B4,$FC,$01,$02     ; dur 6 dx 11 dy 4 quadro 258
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 291D4
script_291DE:
* script de 12 bytes por passo, 3 passos
    dc.w    3
    dc.b    $3C,$01,$00,$04,$00,$00,$F2,$06,$D8,$00,$01,$04     ; dur 60 dx 4 dy 0 quadro 260
    dc.b    $10,$01,$00,$0B,$00,$04,$E6,$04,$B4,$FC,$01,$02     ; dur 16 dx 11 dy 4 quadro 258
    dc.b    $06,$01,$00,$04,$00,$04,$ED,$0B,$B4,$FC,$01,$03     ; dur 6 dx 4 dy 4 quadro 259
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 29204
script_2920E:
* script de 12 bytes por passo, 5 passos
    dc.w    5
    dc.b    $0C,$01,$00,$00,$00,$08,$00,$00,$F8,$F8,$01,$09     ; dur 12 dx 0 dy 8 quadro 265
    dc.b    $08,$01,$00,$0B,$00,$04,$F5,$F5,$FC,$FC,$01,$02     ; dur 8 dx 11 dy 4 quadro 258
    dc.b    $10,$01,$00,$00,$00,$00,$00,$00,$00,$00,$01,$0C     ; dur 16 dx 0 dy 0 quadro 268
    dc.b    $FF,$01,$00,$00,$00,$00,$00,$00,$00,$00,$01,$0D     ; dur 255 dx 0 dy 0 quadro 269
    dc.b    $FF,$01,$00,$00,$00,$00,$00,$00,$00,$00,$01,$0D     ; dur 255 dx 0 dy 0 quadro 269
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2924C
script_29256:
* script de 12 bytes por passo, 7 passos
    dc.w    7
    dc.b    $0C,$01,$FF,$DF,$00,$00,$21,$21,$00,$00,$01,$09     ; dur 12 dx -33 dy 0 quadro 265
    dc.b    $0C,$00,$FF,$FE,$FF,$F6,$02,$02,$0A,$0A,$01,$05     ; dur 12 dx -2 dy -10 quadro 261
    dc.b    $18,$00,$00,$04,$FF,$FE,$FC,$FC,$02,$02,$01,$06     ; dur 24 dx 4 dy -2 quadro 262
    dc.b    $08,$00,$FF,$F4,$FF,$FE,$0C,$0C,$02,$02,$01,$07     ; dur 8 dx -12 dy -2 quadro 263
    dc.b    $01,$00,$FF,$E0,$FF,$D0,$20,$20,$30,$30,$01,$08     ; dur 1 dx -32 dy -48 quadro 264
    dc.b    $FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$08     ; dur 255 dx 0 dy 0 quadro 264
    dc.b    $FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$08     ; dur 255 dx 0 dy 0 quadro 264
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 292AC
script_292B6:
* script de 12 bytes por passo, 3 passos
    dc.w    3
    dc.b    $08,$01,$00,$00,$00,$08,$00,$00,$F8,$F8,$01,$0B     ; dur 8 dx 0 dy 8 quadro 267
    dc.b    $3C,$01,$00,$00,$00,$08,$00,$00,$F8,$F8,$01,$09     ; dur 60 dx 0 dy 8 quadro 265
    dc.b    $08,$01,$00,$00,$00,$08,$00,$00,$F8,$F8,$01,$0A     ; dur 8 dx 0 dy 8 quadro 266
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 292DC
script_292E6:
* script de 12 bytes por passo, 2 passos
    dc.w    2
    dc.b    $01,$01,$00,$00,$00,$08,$00,$00,$F8,$F8,$01,$09     ; dur 1 dx 0 dy 8 quadro 265
    dc.b    $01,$01,$00,$00,$00,$08,$00,$00,$F8,$F8,$01,$09     ; dur 1 dx 0 dy 8 quadro 265
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 29300
script_2930A:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $3C,$01,$00,$00,$00,$08,$00,$00,$F8,$F8,$01,$09     ; dur 60 dx 0 dy 8 quadro 265
    dc.w    $FFFF                                       ; 29318
script_2931A:
* script de 8 bytes por passo, 4 passos
    dc.w    4
    dc.b    $02,$00,$00,$00,$00,$00,$00,$00                     ; dur 2 dx 0 dy 0 quadro 0
    dc.b    $08,$00,$00,$00,$FF,$F7,$03,$02                     ; dur 8 dx 0 dy -9 quadro 770
    dc.b    $10,$00,$00,$00,$FF,$FC,$03,$03                     ; dur 16 dx 0 dy -4 quadro 771
    dc.b    $08,$00,$00,$00,$FF,$F7,$03,$02                     ; dur 8 dx 0 dy -9 quadro 770
    dc.w    $0000,$00FF,$0000,$0000                     ; 2933C
script_29344:
* script de 12 bytes por passo, 2 passos
    dc.w    2
    dc.b    $02,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00     ; dur 2 dx 0 dy 0 quadro 0
    dc.b    $08,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00     ; dur 8 dx 0 dy 0 quadro 0
    dc.w    $FFFF,$4E71,$4E71                           ; 2935E

cria_objeto_29364:
    move.b  #$39,$b(a6)                                 ; 29364 paleta
    lea.l   gigante_vermelho(pc),a0                     ; 2936A gigante_vermelho
    move.l  a0,$2(a6)                                   ; 2936E manipulador
    lea.l   script_29DC4(pc),a0                         ; 29372 script_29DC4
    move.l  a0,$28(a6)                                  ; 29376 script
    move.w  #$f808,$52(a6)                              ; 2937A
    move.b  #$1,$24(a6)                                 ; 29380 duracao_do_passo
    move.b  #$30,$70(a6)                                ; 29386 energia
    move.b  #$3,$71(a6)                                 ; 2938C
    move.b  #$70,$73(a6)                                ; 29392 golpes_que_da
    move.b  #$73,$72(a6)                                ; 29398 golpes_que_recebe
    jsr     aloca_paleta.l                              ; 2939E Procura ou carrega a paleta +$0B numa das linhas do hardware.
    jsr     sub_0C174.l                                 ; 293A4
    moveq   #$39,d0                                     ; 293AA
    jmp     cria_arma.l                                 ; 293AC

* Manipulador de objeto.
gigante_vermelho:
    tst.b   $eccc.w                                     ; 293B2
    beq.b   loc_293CE                                   ; 293B6
    cmpi.b  #$e,$22(a6)                                 ; 293B8 estado
    beq.b   loc_293CE                                   ; 293BE
    cmpi.b  #$f,$22(a6)                                 ; 293C0 estado
    beq.b   loc_293CE                                   ; 293C6
    jmp     sub_0A83A.l                                 ; 293C8
loc_293CE:
    tst.b   $ec9f.w                                     ; 293CE magia_em_curso
    beq.b   loc_293F0                                   ; 293D2
    cmpi.b  #$e,$22(a6)                                 ; 293D4 estado
    beq.b   loc_293EA                                   ; 293DA
    cmpi.b  #$f,$22(a6)                                 ; 293DC estado
    beq.b   loc_293EA                                   ; 293E2
    jmp     sub_0A8A0.l                                 ; 293E4
loc_293EA:
    jmp     desenha_base_centro.l                       ; 293EA
loc_293F0:
    jsr     restaura_posicao.l                          ; 293F0 Volta a posicao base antes do deslocamento do script.
    jsr     ia_sorteia_temperamento.l                   ; 293F6 A cada 128 quadros troca +$3D.
    bclr.b  #$7,$d(a6)                                  ; 293FC
    tst.b   $79(a6)                                     ; 29402 golpe_recebido
    beq.b   loc_29422                                   ; 29406
    clr.w   $74(a6)                                     ; 29408 parametro_de_aparicao
    lea.l   tabela_de_reacoes_gigante_vermelho(pc),a0   ; 2940C tabela_de_reacoes_gigante_vermelho
    moveq   #$0,d0                                      ; 29410
    move.b  $79(a6),d0                                  ; 29412 golpe_recebido
    subq.w  #$1,d0                                      ; 29416
    add.w   d0,d0                                       ; 29418
    add.w   d0,d0                                       ; 2941A
    movea.l (a0,d0.w),a0                                ; 2941C
    jsr     (a0)                                        ; 29420
loc_29422:
    btst.b  #$3,$0.w(a6)                                ; 29422 flags
    bne.b   loc_29456                                   ; 29428
    cmpi.b  #$e,$22(a6)                                 ; 2942A estado
    beq.b   loc_29456                                   ; 29430
    cmpi.b  #$f,$22(a6)                                 ; 29432 estado
    beq.b   loc_29456                                   ; 29438
    cmpi.w  #$1500,$54(a6)                              ; 2943A altura_do_chao
    bcs.b   loc_29456                                   ; 29440
    cmpi.w  #$1400,$18(a6)                              ; 29442 y
    bcs.b   loc_29456                                   ; 29448
    moveq   #$4,d1                                      ; 2944A
    jsr     ia_perde_registro.l                         ; 2944C Libera o registro e conta a derrota.
    bsr.w   sub_29B74                                   ; 29452
loc_29456:
    moveq   #$0,d6                                      ; 29456
    moveq   #$0,d7                                      ; 29458
    movea.w $38(a6),a4                                  ; 2945A registro_de_ia
    lea.l   tabela_de_estados_gigante_vermelho(pc),a0   ; 2945E tabela_de_estados_gigante_vermelho
    moveq   #$0,d0                                      ; 29462
    move.b  $22(a6),d0                                  ; 29464 estado
    add.w   d0,d0                                       ; 29468
    add.w   d0,d0                                       ; 2946A
    movea.l (a0,d0.w),a0                                ; 2946C
    jmp     (a0)                                        ; 29470
loc_29472:
    move.b  #$0,$22(a6)                                 ; 29472 estado
    lea.l   script_29DC4(pc),a0                         ; 29478 script_29DC4
    move.l  a0,$28(a6)                                  ; 2947C script
    clr.b   $23(a6)                                     ; 29480 passo_do_script
    move.b  #$1,$24(a6)                                 ; 29484 duracao_do_passo
    moveq   #$0,d0                                      ; 2948A
    move.w  d0,$40(a6)                                  ; 2948C vel_x
    move.w  d0,$44(a6)                                  ; 29490 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 29494 vel_z
    move.w  d0,$4a(a6)                                  ; 29498 alvo_vel_z

gigante_vermelho_estado_00:
    tst.w   $74(a6)                                     ; 2949C parametro_de_aparicao
    beq.b   loc_294C8                                   ; 294A0
    cmpi.w  #$1000,$74(a6)                              ; 294A2 parametro_de_aparicao
    bcs.b   loc_294BC                                   ; 294A8
    move.w  $74(a6),d0                                  ; 294AA parametro_de_aparicao
    andi.w  #$f,d0                                      ; 294AE
    cmp.w   $ed5a.w,d0                                  ; 294B2 inimigos_vivos
    bcc.b   loc_294C4                                   ; 294B6
    bra.w   loc_29C58                                   ; 294B8
loc_294BC:
    subq.w  #$1,$74(a6)                                 ; 294BC parametro_de_aparicao
    bra.w   loc_29C58                                   ; 294C0
loc_294C4:
    clr.w   $74(a6)                                     ; 294C4 parametro_de_aparicao
loc_294C8:
    bsr.w   gigante_vermelho_estado_04                  ; 294C8
    tst.w   d3                                          ; 294CC
    bpl.w   loc_298A0                                   ; 294CE
    tst.b   $1(a4)                                      ; 294D2
    beq.w   loc_29C58                                   ; 294D6
loc_294DA:
    move.b  #$1,$22(a6)                                 ; 294DA estado
    clr.b   $23(a6)                                     ; 294E0 passo_do_script
    move.b  #$1,$24(a6)                                 ; 294E4 duracao_do_passo
    moveq   #$40,d0                                     ; 294EA
    move.w  d0,$42(a6)                                  ; 294EC acel_x
    move.w  d0,$48(a6)                                  ; 294F0 acel_z

gigante_vermelho_estado_01:
    bsr.w   gigante_vermelho_estado_04                  ; 294F4
    tst.w   d3                                          ; 294F8
    bpl.w   loc_298A0                                   ; 294FA
    cmpi.b  #$1,$24(a6)                                 ; 294FE duracao_do_passo
    bne.w   loc_29C58                                   ; 29504
    tst.b   $1(a4)                                      ; 29508
    beq.w   loc_29472                                   ; 2950C
    move.b  $8(a6),d0                                   ; 29510 numero_do_slot
    lea.l   $c000.w,a5                                  ; 29514 objetos
    move.w  #$ffd0,d7                                   ; 29518
    cmp.b   $ed5c.w,d0                                  ; 2951C vaga_p1_esquerda
    beq.w   loc_295D4                                   ; 29520
    move.w  #$30,d7                                     ; 29524
    cmp.b   $ed5d.w,d0                                  ; 29528 vaga_p1_direita
    beq.w   loc_295D4                                   ; 2952C
    lea.l   $c200.w,a5                                  ; 29530 objeto_jogador2
    move.w  #$ffd0,d7                                   ; 29534
    cmp.b   $ed5e.w,d0                                  ; 29538 vaga_p2_esquerda
    beq.w   loc_295D4                                   ; 2953C
    move.w  #$30,d7                                     ; 29540
    cmp.b   $ed5f.w,d0                                  ; 29544 vaga_p2_direita
    beq.w   loc_295D4                                   ; 29548
    moveq   #$0,d7                                      ; 2954C
    move.w  #$2,d0                                      ; 2954E
    move.w  #$6,d3                                      ; 29552
    lea.l   $ed5c.w,a0                                  ; 29556 vaga_p1_esquerda
    lea.l   $c200.w,a3                                  ; 2955A objeto_jogador2
    lea.l   $c000.w,a5                                  ; 2955E objetos
    cmpi.b  #$2,$1(a4)                                  ; 29562
    beq.b   loc_2957E                                   ; 29568
    move.w  #$6,d0                                      ; 2956A
    move.w  #$2,d3                                      ; 2956E
    lea.l   $ed5e.w,a0                                  ; 29572 vaga_p2_esquerda
    lea.l   $c000.w,a3                                  ; 29576 objetos
    lea.l   $c200.w,a5                                  ; 2957A objeto_jogador2
loc_2957E:
    tst.w   (a4,d0.w)                                   ; 2957E
    bmi.b   loc_2958C                                   ; 29582
    tst.b   (a0)+                                       ; 29584
    beq.b   loc_295D4                                   ; 29586
    tst.b   (a0)+                                       ; 29588
    beq.b   loc_295D4                                   ; 2958A
loc_2958C:
    movea.l a3,a5                                       ; 2958C
    move.w  $2c(a5),d1                                  ; 2958E
    sub.w   $2c(a6),d1                                  ; 29592 x_base
    move.w  $30(a5),d2                                  ; 29596
    sub.w   $30(a6),d2                                  ; 2959A z_base
    move.l  (a4,d3.w),d0                                ; 2959E
    lea.l   loc_29CDC(pc),a1                            ; 295A2
    moveq   #$0,d3                                      ; 295A6
    move.b  $3d(a6),d3                                  ; 295A8 temperamento
    add.w   d3,d3                                       ; 295AC
    add.b   $8(a6),d3                                   ; 295AE numero_do_slot
    andi.w  #$e,d3                                      ; 295B2
    move.w  (a1,d3.w),d3                                ; 295B6
    sub.l   d0,d3                                       ; 295BA
    bcs.b   loc_29622                                   ; 295BC
    neg.w   d1                                          ; 295BE
    neg.w   d2                                          ; 295C0
    cmpi.w  #$200,d3                                    ; 295C2
    bcc.b   loc_29622                                   ; 295C6
    clr.w   $44(a6)                                     ; 295C8 alvo_vel_x
    clr.w   $4a(a6)                                     ; 295CC alvo_vel_z
    bra.w   loc_296CA                                   ; 295D0
loc_295D4:
    move.w  $2c(a5),d1                                  ; 295D4
    add.w   d7,d1                                       ; 295D8
    sub.w   $2c(a6),d1                                  ; 295DA x_base
    move.w  $30(a5),d2                                  ; 295DE
    sub.w   $30(a6),d2                                  ; 295E2 z_base
    move.w  d2,d3                                       ; 295E6
    bpl.b   loc_295EC                                   ; 295E8
    neg.w   d3                                          ; 295EA
loc_295EC:
    cmpi.w  #$3,d3                                      ; 295EC
    bcc.b   loc_29622                                   ; 295F0
    tst.w   d7                                          ; 295F2
    beq.b   loc_29622                                   ; 295F4
    bpl.b   loc_295FE                                   ; 295F6
    move.w  d1,d3                                       ; 295F8
    bmi.b   loc_29622                                   ; 295FA
    bra.b   loc_29604                                   ; 295FC
loc_295FE:
    move.w  d1,d3                                       ; 295FE
    bpl.b   loc_29622                                   ; 29600
    neg.w   d3                                          ; 29602
loc_29604:
    cmpi.w  #$50,d3                                     ; 29604
    bcs.b   loc_29622                                   ; 29608
    move.w  $ed32.w,d4                                  ; 2960A camera_x
    addi.w  #$a0,d4                                     ; 2960E
    sub.w   $2c(a6),d4                                  ; 29612 x_base
    bpl.b   loc_2961A                                   ; 29616
    neg.w   d4                                          ; 29618
loc_2961A:
    cmpi.w  #$80,d4                                     ; 2961A
    bcs.w   loc_29782                                   ; 2961E
loc_29622:
    moveq   #$0,d6                                      ; 29622
    tst.w   d7                                          ; 29624
    bmi.b   loc_2962E                                   ; 29626
    bne.b   loc_2963A                                   ; 29628
    tst.w   d1                                          ; 2962A
    bpl.b   loc_2963A                                   ; 2962C
loc_2962E:
    bsr.b   sub_2964C                                   ; 2962E
    tst.w   d0                                          ; 29630
    bmi.w   loc_2976C                                   ; 29632
    bra.w   loc_296CA                                   ; 29636
loc_2963A:
    neg.w   d1                                          ; 2963A
    bsr.b   sub_2964C                                   ; 2963C
    tst.w   d0                                          ; 2963E
    bmi.w   loc_2976C                                   ; 29640
    neg.w   $44(a6)                                     ; 29644 alvo_vel_x
    bra.w   loc_296CA                                   ; 29648

sub_2964C:
    tst.w   d1                                          ; 2964C
    bpl.b   loc_29682                                   ; 2964E
    neg.w   d1                                          ; 29650
    cmpi.w  #$10,d1                                     ; 29652
    bcc.b   loc_29662                                   ; 29656
    tst.w   d2                                          ; 29658
    beq.b   loc_29682                                   ; 2965A
    bset.b  #$1,d6                                      ; 2965C
    bra.b   loc_29686                                   ; 29660
loc_29662:
    bset.b  #$1,d6                                      ; 29662
    move.w  d2,d3                                       ; 29666
    bpl.b   loc_2966C                                   ; 29668
    neg.w   d3                                          ; 2966A
loc_2966C:
    cmpi.w  #$10,d3                                     ; 2966C
    bcs.b   loc_2967E                                   ; 29670
    tst.b   d7                                          ; 29672
    beq.b   loc_29696                                   ; 29674
    cmpi.w  #$80,d1                                     ; 29676
    bcc.b   loc_296C6                                   ; 2967A
    bra.b   loc_29696                                   ; 2967C
loc_2967E:
    neg.w   d2                                          ; 2967E
    bra.b   loc_2968A                                   ; 29680
loc_29682:
    bset.b  #$0,d6                                      ; 29682
loc_29686:
    tst.w   d2                                          ; 29686
    beq.b   loc_29696                                   ; 29688
loc_2968A:
    bpl.b   loc_29692                                   ; 2968A
    bset.b  #$2,d6                                      ; 2968C
    bra.b   loc_29696                                   ; 29690
loc_29692:
    bset.b  #$3,d6                                      ; 29692
loc_29696:
    lea.l   loc_198A4.l,a0                              ; 29696
    andi.w  #$f,d6                                      ; 2969C
    add.w   d6,d6                                       ; 296A0
    add.w   d6,d6                                       ; 296A2
    adda.w  d6,a0                                       ; 296A4
    move.w  (a0)+,d0                                    ; 296A6
    move.w  (a0)+,d6                                    ; 296A8
    btst.b  #$3,$0.w(a6)                                ; 296AA flags
    bne.b   loc_296B6                                   ; 296B0
    add.w   d0,d0                                       ; 296B2
    add.w   d6,d6                                       ; 296B4
loc_296B6:
    add.w   d0,d0                                       ; 296B6
    add.w   d6,d6                                       ; 296B8
    move.w  d0,$44(a6)                                  ; 296BA alvo_vel_x
    move.w  d6,$4a(a6)                                  ; 296BE alvo_vel_z
    moveq   #$0,d0                                      ; 296C2
    rts                                                 ; 296C4
loc_296C6:
    moveq   #-$1,d0                                     ; 296C6
    rts                                                 ; 296C8
loc_296CA:
    moveq   #$0,d1                                      ; 296CA
    move.w  $2c(a5),d0                                  ; 296CC
    sub.w   $2c(a6),d0                                  ; 296D0 x_base
    beq.b   loc_296F8                                   ; 296D4
    tst.w   d0                                          ; 296D6
    bpl.b   loc_296EA                                   ; 296D8
    bset.b  #$7,$c(a6)                                  ; 296DA direcao(b7)/costas(b4)
    tst.w   $44(a6)                                     ; 296E0 alvo_vel_x
    bmi.b   loc_296F8                                   ; 296E4
    moveq   #$1,d1                                      ; 296E6
    bra.b   loc_296F8                                   ; 296E8
loc_296EA:
    bclr.b  #$7,$c(a6)                                  ; 296EA direcao(b7)/costas(b4)
    tst.w   $44(a6)                                     ; 296F0 alvo_vel_x
    bpl.b   loc_296F8                                   ; 296F4
    moveq   #$1,d1                                      ; 296F6
loc_296F8:
    bset.b  #$4,$c(a6)                                  ; 296F8 direcao(b7)/costas(b4)
    move.w  $30(a5),d0                                  ; 296FE
    addq.w  #$4,d0                                      ; 29702
    sub.w   $30(a6),d0                                  ; 29704 z_base
    bpl.b   loc_29710                                   ; 29708
    bclr.b  #$4,$c(a6)                                  ; 2970A direcao(b7)/costas(b4)
loc_29710:
    btst.b  #$4,$c(a6)                                  ; 29710 direcao(b7)/costas(b4)
    beq.b   loc_2972C                                   ; 29716
    lea.l   script_29DE8(pc),a0                         ; 29718 script_29DE8
    tst.w   $4a(a6)                                     ; 2971C alvo_vel_z
    bmi.b   loc_29726                                   ; 29720
    tst.w   d1                                          ; 29722
    beq.b   loc_2973E                                   ; 29724
loc_29726:
    lea.l   script_29E24(pc),a0                         ; 29726 script_29E24
    bra.b   loc_2973E                                   ; 2972A
loc_2972C:
    lea.l   script_29E60(pc),a0                         ; 2972C script_29E60
    tst.w   $4a(a6)                                     ; 29730 alvo_vel_z
    bpl.b   loc_2973A                                   ; 29734
    tst.w   d1                                          ; 29736
    beq.b   loc_2973E                                   ; 29738
loc_2973A:
    lea.l   script_29E9C(pc),a0                         ; 2973A script_29E9C
loc_2973E:
    cmp.b   $25(a6),d1                                  ; 2973E
    beq.b   loc_2974C                                   ; 29742
    neg.b   $23(a6)                                     ; 29744 passo_do_script
    addq.b  #$3,$23(a6)                                 ; 29748 passo_do_script
loc_2974C:
    move.b  d1,$25(a6)                                  ; 2974C
    move.l  a0,$28(a6)                                  ; 29750 script
    tst.w   $44(a6)                                     ; 29754 alvo_vel_x
    bne.w   loc_29C58                                   ; 29758
    tst.w   $4a(a6)                                     ; 2975C alvo_vel_z
    bne.w   loc_29C58                                   ; 29760
    addq.b  #$1,$24(a6)                                 ; 29764 duracao_do_passo
    bra.w   loc_29C58                                   ; 29768
loc_2976C:
    clr.b   $3c(a6)                                     ; 2976C
    move.w  #$20,d0                                     ; 29770
    neg.w   d7                                          ; 29774
    move.w  #$300,$44(a6)                               ; 29776 alvo_vel_x
    lea.l   script_29ED8(pc),a0                         ; 2977C script_29ED8
    bra.b   loc_29796                                   ; 29780
loc_29782:
    move.b  #$1,$3c(a6)                                 ; 29782
    move.w  #$ffa0,d0                                   ; 29788
    move.w  #$400,$44(a6)                               ; 2978C alvo_vel_x
    lea.l   script_29F2C(pc),a0                         ; 29792 script_29F2C
loc_29796:
    move.l  a0,$28(a6)                                  ; 29796 script
    bclr.b  #$7,$c(a6)                                  ; 2979A direcao(b7)/costas(b4)
    move.w  #$80,$42(a6)                                ; 297A0 acel_x
    tst.w   d7                                          ; 297A6
    bmi.b   loc_297B6                                   ; 297A8
    bset.b  #$7,$c(a6)                                  ; 297AA direcao(b7)/costas(b4)
    neg.w   $44(a6)                                     ; 297B0 alvo_vel_x
    neg.w   d0                                          ; 297B4
loc_297B6:
    add.w   $2c(a5),d0                                  ; 297B6
    move.w  d0,$3a(a6)                                  ; 297BA
    move.b  #$2,$22(a6)                                 ; 297BE estado
    moveq   #$0,d0                                      ; 297C4
    move.w  d0,$46(a6)                                  ; 297C6 vel_z
    move.w  d0,$4a(a6)                                  ; 297CA alvo_vel_z
    move.b  d0,$23(a6)                                  ; 297CE passo_do_script
    move.b  #$1,$24(a6)                                 ; 297D2 duracao_do_passo

gigante_vermelho_estado_02:
    move.w  $3a(a6),d0                                  ; 297D8
    sub.w   $2c(a6),d0                                  ; 297DC x_base
    tst.w   $44(a6)                                     ; 297E0 alvo_vel_x
    bmi.b   loc_297EC                                   ; 297E4
    tst.w   d0                                          ; 297E6
    bpl.b   loc_297F0                                   ; 297E8
    bra.b   loc_29806                                   ; 297EA
loc_297EC:
    tst.w   d0                                          ; 297EC
    bpl.b   loc_29806                                   ; 297EE
loc_297F0:
    move.b  $58(a6),d0                                  ; 297F0 colisao
    andi.w  #$c0,d0                                     ; 297F4
    beq.w   loc_29C58                                   ; 297F8
    move.b  #$1,$22(a6)                                 ; 297FC estado
    bra.w   loc_29C58                                   ; 29802
loc_29806:
    tst.b   $3c(a6)                                     ; 29806
    bne.b   loc_29810                                   ; 2980A
    bra.w   loc_294DA                                   ; 2980C
loc_29810:
    move.b  #$3,$22(a6)                                 ; 29810 estado
    move.w  #$fd00,$4c(a6)                              ; 29816 vel_y
    clr.b   $23(a6)                                     ; 2981C passo_do_script
    move.b  #$1,$24(a6)                                 ; 29820 duracao_do_passo
    lea.l   script_2A1BC(pc),a0                         ; 29826 script_2A1BC
    move.l  a0,$28(a6)                                  ; 2982A script
    bclr.b  #$4,$58(a6)                                 ; 2982E colisao
    clr.b   $25(a6)                                     ; 29834

gigante_vermelho_estado_03:
    btst.b  #$4,$58(a6)                                 ; 29838 colisao
    bne.b   loc_29868                                   ; 2983E
    tst.b   $25(a6)                                     ; 29840
    bne.b   loc_29860                                   ; 29844
    move.b  $58(a6),d0                                  ; 29846 colisao
    andi.w  #$c0,d0                                     ; 2984A
    bne.b   loc_29860                                   ; 2984E
    moveq   #$1,d5                                      ; 29850
    move.l  a5,-(a7)                                    ; 29852
    moveq   #$0,d0                                      ; 29854
    movea.l (a7)+,a5                                    ; 29856
    tst.b   d0                                          ; 29858
    beq.w   loc_29C58                                   ; 2985A
    bra.b   loc_29868                                   ; 2985E
loc_29860:
    clr.w   $40(a6)                                     ; 29860 vel_x
    clr.w   $44(a6)                                     ; 29864 alvo_vel_x
loc_29868:
    move.b  #$80,d6                                     ; 29868
    moveq   #$0,d7                                      ; 2986C
    tst.w   $44(a6)                                     ; 2986E alvo_vel_x
    bmi.w   loc_294DA                                   ; 29872
    move.b  #$40,d6                                     ; 29876
    bra.w   loc_294DA                                   ; 2987A

gigante_vermelho_estado_04:
    move.w  $ec2a.w,d0                                  ; 2987E contador_de_quadros
    andi.w  #$3,d0                                      ; 29882
    move.b  $f(a6),d1                                   ; 29886 fase_de_decisao
    andi.w  #$3,d1                                      ; 2988A
    cmp.b   d0,d1                                       ; 2988E
    beq.b   loc_29896                                   ; 29890
    moveq   #-$1,d3                                     ; 29892
    rts                                                 ; 29894
loc_29896:
    lea.l   tabela_de_alcance_dos_golpes_gigante_vermelho(pc),a1; 29896 tabela_de_alcance_dos_golpes_gigante_vermelho
    jmp     ia_escolhe_ataque.l                         ; 2989A
loc_298A0:
    lea.l   tabela_de_golpes_gigante_vermelho(pc),a0    ; 298A0 tabela_de_golpes_gigante_vermelho
    add.w   d3,d3                                       ; 298A4
    add.w   d3,d3                                       ; 298A6
    movea.l (a0,d3.w),a0                                ; 298A8
    jmp     (a0)                                        ; 298AC

gigante_vermelho_golpe_5:
    move.b  #$16,$22(a6)                                ; 298AE estado
    lea.l   script_29FE0(pc),a0                         ; 298B4 script_29FE0
    btst.b  #$0,$3d(a6)                                 ; 298B8 temperamento
    beq.b   loc_298EE                                   ; 298BE
    move.b  #$98,$3e(a6)                                ; 298C0 som_do_golpe
    lea.l   script_29F80(pc),a0                         ; 298C6 script_29F80
    bra.b   loc_298EE                                   ; 298CA

gigante_vermelho_golpe_0:
    move.b  #$15,$22(a6)                                ; 298CC estado
    move.b  #$98,$3e(a6)                                ; 298D2 som_do_golpe
    lea.l   script_2A0AA(pc),a0                         ; 298D8 script_2A0AA
    bra.b   loc_298EE                                   ; 298DC

gigante_vermelho_golpe_6:
    move.b  #$17,$22(a6)                                ; 298DE estado
    bset.b  #$7,$d(a6)                                  ; 298E4
    lea.l   script_2A174(pc),a0                         ; 298EA script_2A174
loc_298EE:
    move.l  a0,$28(a6)                                  ; 298EE script
    move.b  #$1,$24(a6)                                 ; 298F2 duracao_do_passo
    moveq   #$0,d0                                      ; 298F8
    move.b  d0,$23(a6)                                  ; 298FA passo_do_script
    move.w  d0,$40(a6)                                  ; 298FE vel_x
    move.w  d0,$42(a6)                                  ; 29902 acel_x
    move.w  d0,$44(a6)                                  ; 29906 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 2990A vel_z
    move.w  d0,$48(a6)                                  ; 2990E acel_z
    move.w  d0,$4a(a6)                                  ; 29912 alvo_vel_z
    bra.b   gigante_vermelho_estado_16                  ; 29916

gigante_vermelho_estado_23:
    bset.b  #$7,$d(a6)                                  ; 29918

gigante_vermelho_estado_16:
    tst.b   $23(a6)                                     ; 2991E passo_do_script
    bne.w   loc_29C58                                   ; 29922
    cmpi.b  #$2,$24(a6)                                 ; 29926 duracao_do_passo
    bcs.w   loc_29C58                                   ; 2992C
    beq.w   loc_29472                                   ; 29930
    bsr.w   gigante_vermelho_estado_04                  ; 29934
    tst.w   d3                                          ; 29938
    bpl.w   loc_298A0                                   ; 2993A
    bra.w   loc_29C58                                   ; 2993E

gigante_vermelho_reacao_00:
    cmpi.b  #$2,$7b(a6)                                 ; 29942 vulnerabilidade
    bcc.w   gigante_vermelho_reacao_04                  ; 29948
    tst.b   $70(a6)                                     ; 2994C energia
    beq.w   gigante_vermelho_reacao_04                  ; 29950
    moveq   #-$6d,d0                                    ; 29954
    tst.b   $7b(a6)                                     ; 29956 vulnerabilidade
    bne.b   gigante_vermelho_reacao_01                  ; 2995A
    move.b  #$6,$22(a6)                                 ; 2995C estado
    lea.l   script_2A1D4(pc),a0                         ; 29962 script_2A1D4
    bra.b   loc_2997A                                   ; 29966

gigante_vermelho_reacao_01:
    moveq   #-$6d,d0                                    ; 29968
    move.b  #$4,$79(a6)                                 ; 2996A golpe_recebido
    move.b  #$9,$22(a6)                                 ; 29970 estado
    lea.l   script_2A1F8(pc),a0                         ; 29976 script_2A1F8
loc_2997A:
    move.b  $79(a6),$7b(a6)                             ; 2997A golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                     ; 29980 golpe_recebido
    move.l  a0,$28(a6)                                  ; 29984 script
    jsr     toca_som.l                                  ; 29988 Poe o comando D0 na fila $EC40.
    clr.b   $23(a6)                                     ; 2998E passo_do_script
    move.b  #$1,$24(a6)                                 ; 29992 duracao_do_passo
    moveq   #$0,d0                                      ; 29998
    move.w  d0,$40(a6)                                  ; 2999A vel_x
    move.w  d0,$44(a6)                                  ; 2999E alvo_vel_x
    move.w  d0,$46(a6)                                  ; 299A2 vel_z
    move.w  d0,$4a(a6)                                  ; 299A6 alvo_vel_z
    move.b  $7a(a6),d0                                  ; 299AA
    jmp     desconta_energia.l                          ; 299AE

gigante_vermelho_estado_06:
    tst.b   $23(a6)                                     ; 299B4 passo_do_script
    bne.w   loc_29C58                                   ; 299B8
    cmpi.b  #$2,$24(a6)                                 ; 299BC duracao_do_passo
    bne.w   loc_29C58                                   ; 299C2
    clr.b   $7b(a6)                                     ; 299C6 vulnerabilidade
    bra.w   loc_29472                                   ; 299CA

gigante_vermelho_reacao_04:
    move.b  #$ff,$79(a6)                                ; 299CE golpe_recebido
    move.b  #$a,$22(a6)                                 ; 299D4 estado
    lea.l   script_2A228(pc),a0                         ; 299DA script_2A228
    bra.b   loc_299F0                                   ; 299DE
    move.b  #$ff,$79(a6)                                ; 299E0 golpe_recebido
    move.b  #$b,$22(a6)                                 ; 299E6 estado
    lea.l   script_2A228(pc),a0                         ; 299EC script_2A228
loc_299F0:
    move.b  $79(a6),$7b(a6)                             ; 299F0 golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                     ; 299F6 golpe_recebido
    move.l  a0,$28(a6)                                  ; 299FA script
    clr.b   $23(a6)                                     ; 299FE passo_do_script
    move.b  #$1,$24(a6)                                 ; 29A02 duracao_do_passo
    moveq   #$0,d0                                      ; 29A08
    move.w  d0,$46(a6)                                  ; 29A0A vel_z
    move.w  d0,$4a(a6)                                  ; 29A0E alvo_vel_z
    move.w  #$fd00,d1                                   ; 29A12
    btst.b  #$7,$c(a6)                                  ; 29A16 direcao(b7)/costas(b4)
    beq.b   loc_29A20                                   ; 29A1C
    neg.w   d1                                          ; 29A1E
loc_29A20:
    move.w  #$fc00,$4c(a6)                              ; 29A20 vel_y
    move.w  d1,$40(a6)                                  ; 29A26 vel_x
    move.w  d1,$44(a6)                                  ; 29A2A alvo_vel_x
    bclr.b  #$4,$58(a6)                                 ; 29A2E colisao
    move.b  $7a(a6),d0                                  ; 29A34
    jsr     desconta_energia.l                          ; 29A38 Desconta D0 da energia +$70.
    moveq   #-$6b,d0                                    ; 29A3E
    jsr     toca_som.l                                  ; 29A40 Poe o comando D0 na fila $EC40.
    tst.b   $70(a6)                                     ; 29A46 energia
    bne.b   loc_29A56                                   ; 29A4A
    moveq   #$2,d1                                      ; 29A4C
    jsr     sub_195E2.l                                 ; 29A4E
    moveq   #$4b,d0                                     ; 29A54
loc_29A56:
    jmp     toca_som.l                                  ; 29A56

gigante_vermelho_estado_10:
    btst.b  #$4,$58(a6)                                 ; 29A5C colisao
    bne.w   loc_29B10                                   ; 29A62
    bra.w   loc_29C58                                   ; 29A66

gigante_vermelho_reacao_06:
    move.b  #$ff,$7b(a6)                                ; 29A6A vulnerabilidade
    clr.b   $79(a6)                                     ; 29A70 golpe_recebido
    move.b  #$c,$22(a6)                                 ; 29A74 estado
    lea.l   script_2A270(pc),a0                         ; 29A7A script_2A270
    move.l  a0,$28(a6)                                  ; 29A7E script
    clr.b   $23(a6)                                     ; 29A82 passo_do_script
    move.b  #$d,$24(a6)                                 ; 29A86 duracao_do_passo
    moveq   #$0,d0                                      ; 29A8C
    move.w  d0,$40(a6)                                  ; 29A8E vel_x
    move.w  d0,$44(a6)                                  ; 29A92 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 29A96 vel_z
    move.w  d0,$4a(a6)                                  ; 29A9A alvo_vel_z
    rts                                                 ; 29A9E

gigante_vermelho_estado_12:
    cmpi.b  #$4,$23(a6)                                 ; 29AA0 passo_do_script
    beq.b   loc_29AE0                                   ; 29AA6
    bcs.w   loc_29C58                                   ; 29AA8
    btst.b  #$4,$58(a6)                                 ; 29AAC colisao
    beq.w   loc_29C58                                   ; 29AB2
    moveq   #$4,d0                                      ; 29AB6
    jsr     desconta_energia.l                          ; 29AB8 Desconta D0 da energia +$70.
    bchg.b  #$7,$c(a6)                                  ; 29ABE direcao(b7)/costas(b4)
    tst.b   $70(a6)                                     ; 29AC4 energia
    bne.w   loc_29B10                                   ; 29AC8
    moveq   #$1,d1                                      ; 29ACC
    jsr     sub_195E2.l                                 ; 29ACE
    moveq   #$4b,d0                                     ; 29AD4
    jsr     toca_som.l                                  ; 29AD6 Poe o comando D0 na fila $EC40.
    bra.w   loc_29B10                                   ; 29ADC
loc_29AE0:
    move.w  #$ffe0,d0                                   ; 29AE0
    move.w  #$fd00,d1                                   ; 29AE4
    btst.b  #$7,$c(a6)                                  ; 29AE8 direcao(b7)/costas(b4)
    beq.b   loc_29AF4                                   ; 29AEE
    neg.w   d0                                          ; 29AF0
    neg.w   d1                                          ; 29AF2
loc_29AF4:
    add.w   d0,$10(a6)                                  ; 29AF4 x
    subi.w  #$30,$18(a6)                                ; 29AF8 y
    move.w  #$fe00,$4c(a6)                              ; 29AFE vel_y
    move.w  d1,$40(a6)                                  ; 29B04 vel_x
    move.w  d1,$44(a6)                                  ; 29B08 alvo_vel_x
    bra.w   loc_29C58                                   ; 29B0C
loc_29B10:
    move.b  #$1,$eca5.w                                 ; 29B10
    tst.b   $70(a6)                                     ; 29B16 energia
    beq.w   sub_29B74                                   ; 29B1A
    move.b  #$ff,$7b(a6)                                ; 29B1E vulnerabilidade
    clr.b   $79(a6)                                     ; 29B24 golpe_recebido
    move.b  #$d,$22(a6)                                 ; 29B28 estado
    lea.l   script_2A2D0(pc),a0                         ; 29B2E script_2A2D0
    move.l  a0,$28(a6)                                  ; 29B32 script
    clr.b   $23(a6)                                     ; 29B36 passo_do_script
    move.b  #$1,$24(a6)                                 ; 29B3A duracao_do_passo
    moveq   #$0,d0                                      ; 29B40
    move.w  d0,$40(a6)                                  ; 29B42 vel_x
    move.w  d0,$44(a6)                                  ; 29B46 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 29B4A vel_z
    move.w  d0,$4a(a6)                                  ; 29B4E alvo_vel_z
    moveq   #-$60,d0                                    ; 29B52
    jmp     toca_som.l                                  ; 29B54

gigante_vermelho_estado_13:
    tst.b   $23(a6)                                     ; 29B5A passo_do_script
    bne.w   loc_29C58                                   ; 29B5E
    cmpi.b  #$2,$24(a6)                                 ; 29B62 duracao_do_passo
    bne.w   loc_29C58                                   ; 29B68
    clr.b   $7b(a6)                                     ; 29B6C vulnerabilidade
    bra.w   loc_29472                                   ; 29B70

sub_29B74:
    move.b  #$ff,$7b(a6)                                ; 29B74 vulnerabilidade
    clr.b   $79(a6)                                     ; 29B7A golpe_recebido
    move.b  #$e,$22(a6)                                 ; 29B7E estado
    lea.l   script_2A300(pc),a0                         ; 29B84 script_2A300
    move.l  a0,$28(a6)                                  ; 29B88 script
    clr.b   $23(a6)                                     ; 29B8C passo_do_script
    move.b  #$1,$24(a6)                                 ; 29B90 duracao_do_passo
    moveq   #$0,d0                                      ; 29B96
    move.w  d0,$40(a6)                                  ; 29B98 vel_x
    move.w  d0,$44(a6)                                  ; 29B9C alvo_vel_x
    move.w  d0,$46(a6)                                  ; 29BA0 vel_z
    move.w  d0,$4a(a6)                                  ; 29BA4 alvo_vel_z
    moveq   #-$60,d0                                    ; 29BA8
    jmp     toca_som.l                                  ; 29BAA

gigante_vermelho_estado_14:
    tst.b   $23(a6)                                     ; 29BB0 passo_do_script
    beq.w   loc_29C58                                   ; 29BB4
    bsr.b   sub_29BBC                                   ; 29BB8
    bra.b   gigante_vermelho_estado_15                  ; 29BBA

sub_29BBC:
    move.b  #$ff,$7b(a6)                                ; 29BBC vulnerabilidade
    clr.b   $79(a6)                                     ; 29BC2 golpe_recebido
    move.b  #$f,$22(a6)                                 ; 29BC6 estado
    lea.l   script_2A324(pc),a0                         ; 29BCC script_2A324
    move.l  a0,$28(a6)                                  ; 29BD0 script
    clr.b   $23(a6)                                     ; 29BD4 passo_do_script
    move.b  #$1,$24(a6)                                 ; 29BD8 duracao_do_passo
    moveq   #$0,d0                                      ; 29BDE
    move.w  d0,$40(a6)                                  ; 29BE0 vel_x
    move.w  d0,$44(a6)                                  ; 29BE4 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 29BE8 vel_z
    move.w  d0,$4a(a6)                                  ; 29BEC alvo_vel_z
    subq.w  #$1,$ed5a.w                                 ; 29BF0 inimigos_vivos
    move.b  $b(a6),$3f(a6)                              ; 29BF4 paleta; variante
    move.b  #$1e,$26(a6)                                ; 29BFA temporizador
    rts                                                 ; 29C00

gigante_vermelho_estado_15:
    btst.b  #$3,$0.w(a6)                                ; 29C02 flags
    beq.b   loc_29C44                                   ; 29C08
    tst.b   $26(a6)                                     ; 29C0A temporizador
    beq.w   loc_29C58                                   ; 29C0E
    subq.b  #$1,$26(a6)                                 ; 29C12 temporizador
    bne.b   loc_29C20                                   ; 29C16
    move.b  #$97,$b(a6)                                 ; 29C18 paleta
    bra.b   loc_29C34                                   ; 29C1E
loc_29C20:
    move.b  $3f(a6),$b(a6)                              ; 29C20 variante; paleta
    btst.b  #$0,$26(a6)                                 ; 29C26 temporizador
    bne.b   loc_29C34                                   ; 29C2C
    move.b  #$0,$b(a6)                                  ; 29C2E paleta
loc_29C34:
    jsr     libera_paleta.l                             ; 29C34 Libera a linha de paleta do objeto.
    jsr     aloca_paleta.l                              ; 29C3A Procura ou carrega a paleta +$0B numa das linhas do hardware.
    bra.w   loc_29C58                                   ; 29C40
loc_29C44:
    clr.b   $7b(a6)                                     ; 29C44 vulnerabilidade
    clr.w   $0.w(a6)                                    ; 29C48 flags
    jsr     libera_paleta.l                             ; 29C4C Libera a linha de paleta do objeto.
    jmp     oculta_sprite.l                             ; 29C52
loc_29C58:
    jsr     acelera_x.l                                 ; 29C58 Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z.l                                 ; 29C5E Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade.l                                 ; 29C64 Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao.l                           ; 29C6A Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     colisao_cenario.l                           ; 29C70 Compara com o mapa de alturas.
    jsr     ia_distancias.l                             ; 29C76 Distancia ao quadrado ate cada jogador e escolha do alvo.
    jsr     script_com_caixa_salvando.l                 ; 29C7C Salva a posicao base e cai em $BD66.
    jsr     toca_som_do_golpe.l                         ; 29C82 Toca +$3E no segundo passo do script.
    cmpi.b  #$17,$22(a6)                                ; 29C88 estado
    beq.b   loc_29CBE                                   ; 29C8E
    jsr     sub_0ADB2.l                                 ; 29C90
    tst.b   d0                                          ; 29C96
    beq.b   loc_29CA8                                   ; 29C98
    cmpi.b  #$3,$22(a6)                                 ; 29C9A estado
    bne.b   loc_29CA8                                   ; 29CA0
    move.b  #$1,$25(a6)                                 ; 29CA2
loc_29CA8:
    cmpi.b  #$e,$22(a6)                                 ; 29CA8 estado
    bne.b   loc_29CBE                                   ; 29CAE
    btst.b  #$2,$24(a6)                                 ; 29CB0 duracao_do_passo
    beq.b   loc_29CBE                                   ; 29CB6
    jmp     oculta_sprite.l                             ; 29CB8
loc_29CBE:
    jmp     desenha_base_centro.l                       ; 29CBE
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 29CC4
    dc.w    $4E71,$4E71,$4E71,$4E71                     ; 29CD4
loc_29CDC:
    dc.w    $5C00,$3C00,$4C00,$2C00,$2400,$4400,$3400,$5400; 29CDC
tabela_de_estados_gigante_vermelho:
    dc.l    gigante_vermelho_estado_00
    dc.l    gigante_vermelho_estado_01
    dc.l    gigante_vermelho_estado_02
    dc.l    gigante_vermelho_estado_03
    dc.l    gigante_vermelho_estado_04
    dc.l    gigante_vermelho_estado_04
    dc.l    gigante_vermelho_estado_06
    dc.l    gigante_vermelho_estado_06
    dc.l    gigante_vermelho_estado_06
    dc.l    gigante_vermelho_estado_06
    dc.l    gigante_vermelho_estado_10
    dc.l    gigante_vermelho_estado_10
    dc.l    gigante_vermelho_estado_12
    dc.l    gigante_vermelho_estado_13
    dc.l    gigante_vermelho_estado_14
    dc.l    gigante_vermelho_estado_15
    dc.l    gigante_vermelho_estado_16
    dc.l    gigante_vermelho_estado_16
    dc.l    gigante_vermelho_estado_16
    dc.l    gigante_vermelho_estado_16
    dc.l    gigante_vermelho_estado_16
    dc.l    gigante_vermelho_estado_16
    dc.l    gigante_vermelho_estado_16
    dc.l    gigante_vermelho_estado_23
    dc.l    gigante_vermelho_estado_04
    dc.l    gigante_vermelho_estado_04
    dc.l    gigante_vermelho_estado_04
tabela_de_reacoes_gigante_vermelho:
    dc.l    gigante_vermelho_reacao_00
    dc.l    gigante_vermelho_reacao_01
    dc.l    gigante_vermelho_reacao_01
    dc.l    gigante_vermelho_reacao_01
    dc.l    gigante_vermelho_reacao_04
    dc.l    gigante_vermelho_reacao_04
    dc.l    gigante_vermelho_reacao_06
    dc.l    gigante_vermelho_reacao_06
    dc.l    gigante_vermelho_reacao_06
    dc.l    gigante_vermelho_reacao_06
    dc.l    gigante_vermelho_reacao_06
tabela_de_alcance_dos_golpes_gigante_vermelho:
    dc.w    $0002,$A0AA,$0002,$A0AA,$0002,$A0AA,$0002,$A0AA; 29D84
    dc.w    $0002,$A0AA,$0002,$9FE0,$0002,$A174         ; 29D94
tabela_de_golpes_gigante_vermelho:
    dc.l    gigante_vermelho_golpe_0
    dc.l    gigante_vermelho_golpe_0
    dc.l    gigante_vermelho_golpe_0
    dc.l    gigante_vermelho_golpe_0
    dc.l    gigante_vermelho_golpe_0
    dc.l    gigante_vermelho_golpe_5
    dc.l    gigante_vermelho_golpe_6
    dc.w    $0000,$00FF,$0000,$0000                     ; 29DBC
script_29DC4:
* script de 12 bytes por passo, 2 passos
    dc.w    2
    dc.b    $0A,$01,$FF,$F9,$00,$06,$F8,$16,$B2,$FA,$01,$0F     ; dur 10 dx -7 dy 6 quadro 271
    dc.b    $0A,$01,$FF,$F8,$00,$06,$F9,$17,$B2,$FA,$01,$0E     ; dur 10 dx -8 dy 6 quadro 270
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 29DDE
script_29DE8:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $06,$01,$00,$08,$00,$04,$E9,$07,$B4,$FC,$00,$E1     ; dur 6 dx 8 dy 4 quadro 225
    dc.b    $06,$01,$00,$09,$00,$06,$E8,$06,$B2,$FA,$00,$E2     ; dur 6 dx 9 dy 6 quadro 226
    dc.b    $06,$01,$00,$05,$00,$0D,$EC,$0A,$AB,$F3,$00,$E3     ; dur 6 dx 5 dy 13 quadro 227
    dc.b    $06,$01,$00,$08,$00,$0B,$E9,$07,$AD,$F5,$00,$E4     ; dur 6 dx 8 dy 11 quadro 228
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 29E1A
script_29E24:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $06,$01,$00,$08,$00,$0B,$E9,$07,$AD,$F5,$00,$E4     ; dur 6 dx 8 dy 11 quadro 228
    dc.b    $06,$01,$00,$05,$00,$0D,$EC,$0A,$AB,$F3,$00,$E3     ; dur 6 dx 5 dy 13 quadro 227
    dc.b    $06,$01,$00,$09,$00,$06,$E8,$06,$B2,$FA,$00,$E2     ; dur 6 dx 9 dy 6 quadro 226
    dc.b    $06,$01,$00,$08,$00,$04,$E9,$07,$B4,$FC,$00,$E1     ; dur 6 dx 8 dy 4 quadro 225
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 29E56
script_29E60:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $06,$01,$00,$07,$00,$03,$EA,$08,$B5,$FD,$00,$E5     ; dur 6 dx 7 dy 3 quadro 229
    dc.b    $06,$01,$00,$04,$00,$00,$ED,$0B,$B8,$00,$00,$E6     ; dur 6 dx 4 dy 0 quadro 230
    dc.b    $06,$01,$00,$06,$00,$04,$EB,$09,$B4,$FC,$00,$E7     ; dur 6 dx 6 dy 4 quadro 231
    dc.b    $06,$01,$00,$04,$00,$00,$ED,$0B,$B8,$00,$00,$E8     ; dur 6 dx 4 dy 0 quadro 232
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 29E92
script_29E9C:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $06,$01,$00,$04,$00,$00,$ED,$0B,$B8,$00,$00,$E8     ; dur 6 dx 4 dy 0 quadro 232
    dc.b    $06,$01,$00,$06,$00,$04,$EB,$09,$B4,$FC,$00,$E7     ; dur 6 dx 6 dy 4 quadro 231
    dc.b    $06,$01,$00,$04,$00,$00,$ED,$0B,$B8,$00,$00,$E6     ; dur 6 dx 4 dy 0 quadro 230
    dc.b    $06,$01,$00,$07,$00,$03,$EA,$08,$B5,$FD,$00,$E5     ; dur 6 dx 7 dy 3 quadro 229
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 29ECE
script_29ED8:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $06,$01,$00,$00,$00,$00,$F1,$0F,$B8,$00,$00,$F7     ; dur 6 dx 0 dy 0 quadro 247
    dc.b    $06,$01,$00,$00,$00,$00,$F1,$0F,$B8,$00,$00,$F8     ; dur 6 dx 0 dy 0 quadro 248
    dc.b    $06,$01,$00,$00,$00,$00,$F1,$0F,$B8,$00,$00,$F9     ; dur 6 dx 0 dy 0 quadro 249
    dc.b    $06,$01,$00,$00,$00,$00,$F1,$0F,$B8,$00,$00,$FA     ; dur 6 dx 0 dy 0 quadro 250
    dc.b    $06,$01,$00,$00,$00,$00,$F1,$0F,$B8,$00,$00,$FB     ; dur 6 dx 0 dy 0 quadro 251
    dc.b    $06,$01,$00,$00,$00,$00,$F1,$0F,$B8,$00,$00,$FC     ; dur 6 dx 0 dy 0 quadro 252
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 29F22
script_29F2C:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $04,$01,$00,$00,$00,$00,$F1,$0F,$B8,$00,$00,$F7     ; dur 4 dx 0 dy 0 quadro 247
    dc.b    $04,$01,$00,$00,$00,$00,$F1,$0F,$B8,$00,$00,$F8     ; dur 4 dx 0 dy 0 quadro 248
    dc.b    $04,$01,$00,$00,$00,$00,$F1,$0F,$B8,$00,$00,$F9     ; dur 4 dx 0 dy 0 quadro 249
    dc.b    $04,$01,$00,$00,$00,$00,$F1,$0F,$B8,$00,$00,$FA     ; dur 4 dx 0 dy 0 quadro 250
    dc.b    $04,$01,$00,$00,$00,$00,$F1,$0F,$B8,$00,$00,$FB     ; dur 4 dx 0 dy 0 quadro 251
    dc.b    $04,$01,$00,$00,$00,$00,$F1,$0F,$B8,$00,$00,$FC     ; dur 4 dx 0 dy 0 quadro 252
    dc.w    $FFFF,$0510,$0004,$0024,$D0E8               ; 29F76
script_29F80:
* script de 12 bytes por passo, 7 passos
    dc.w    7
    dc.b    $04,$01,$00,$05,$00,$00,$EC,$0A,$B8,$00,$00,$F4     ; dur 4 dx 5 dy 0 quadro 244
    dc.b    $04,$01,$FF,$F0,$00,$00,$01,$1F,$B8,$00,$00,$F3     ; dur 4 dx -16 dy 0 quadro 243
    dc.b    $02,$01,$00,$05,$00,$00,$EC,$0A,$B8,$00,$00,$F4     ; dur 2 dx 5 dy 0 quadro 244
    dc.b    $02,$01,$00,$06,$00,$00,$EB,$09,$B8,$00,$00,$F5     ; dur 2 dx 6 dy 0 quadro 245
    dc.b    $01,$01,$00,$0E,$00,$00,$E3,$01,$B8,$00,$00,$F6     ; dur 1 dx 14 dy 0 quadro 246
    dc.b    $18,$01,$00,$0E,$00,$00,$E3,$01,$B8,$00,$00,$F6     ; dur 24 dx 14 dy 0 quadro 246
    dc.b    $08,$01,$00,$06,$00,$00,$EB,$09,$B8,$00,$00,$F5     ; dur 8 dx 6 dy 0 quadro 245
    dc.w    $FFFF,$0510,$0005,$0024,$D0E8               ; 29FD6
script_29FE0:
* script de 12 bytes por passo, 12 passos
    dc.w    12
    dc.b    $0C,$01,$00,$05,$00,$00,$EC,$0A,$B8,$00,$00,$F4     ; dur 12 dx 5 dy 0 quadro 244
    dc.b    $04,$01,$00,$05,$00,$00,$EC,$0A,$B8,$00,$00,$F4     ; dur 4 dx 5 dy 0 quadro 244
    dc.b    $04,$01,$FF,$FA,$00,$04,$F7,$15,$B4,$FC,$00,$E9     ; dur 4 dx -6 dy 4 quadro 233
    dc.b    $02,$01,$FF,$F4,$00,$04,$FD,$1B,$B4,$FC,$00,$EF     ; dur 2 dx -12 dy 4 quadro 239
    dc.b    $02,$01,$00,$03,$00,$04,$EE,$0C,$B4,$FC,$00,$F0     ; dur 2 dx 3 dy 4 quadro 240
    dc.b    $01,$01,$00,$0B,$00,$04,$E6,$04,$B4,$FC,$00,$F1     ; dur 1 dx 11 dy 4 quadro 241
    dc.b    $01,$01,$00,$0B,$00,$04,$E6,$04,$B4,$FC,$00,$F1     ; dur 1 dx 11 dy 4 quadro 241
    dc.b    $06,$01,$FF,$F9,$00,$04,$F8,$16,$B4,$FC,$00,$F2     ; dur 6 dx -7 dy 4 quadro 242
    dc.b    $06,$01,$FF,$F9,$00,$04,$F8,$16,$B4,$FC,$00,$F2     ; dur 6 dx -7 dy 4 quadro 242
    dc.b    $06,$01,$00,$0B,$00,$04,$E6,$04,$B4,$FC,$00,$F1     ; dur 6 dx 11 dy 4 quadro 241
    dc.b    $06,$01,$00,$03,$00,$04,$EE,$0C,$B4,$FC,$00,$F0     ; dur 6 dx 3 dy 4 quadro 240
    dc.b    $0C,$01,$00,$05,$00,$00,$EC,$0A,$B8,$00,$00,$F4     ; dur 12 dx 5 dy 0 quadro 244
    dc.w    $8000,$0000,$8000,$0000,$8000,$0000,$80CC,$EBC6; 2A072
    dc.w    $80CD,$F5D1,$80CE,$1CD9,$80CE,$1CD9,$80CF,$06F0; 2A082
    dc.w    $8000,$0000,$8000,$0000,$8000,$0000,$8000,$0000; 2A092
    dc.w    $0C10,$0007,$0028,$B0E4                     ; 2A0A2
script_2A0AA:
* script de 12 bytes por passo, 12 passos
    dc.w    12
    dc.b    $0A,$01,$00,$05,$00,$00,$EC,$0A,$B8,$00,$00,$F4     ; dur 10 dx 5 dy 0 quadro 244
    dc.b    $04,$01,$00,$05,$00,$00,$EC,$0A,$B8,$00,$00,$F4     ; dur 4 dx 5 dy 0 quadro 244
    dc.b    $04,$01,$FF,$FA,$00,$04,$F7,$15,$B4,$FC,$00,$E9     ; dur 4 dx -6 dy 4 quadro 233
    dc.b    $02,$01,$00,$00,$00,$04,$F1,$0F,$B4,$FC,$00,$EA     ; dur 2 dx 0 dy 4 quadro 234
    dc.b    $02,$01,$FF,$FE,$00,$04,$F3,$11,$B4,$FC,$00,$EB     ; dur 2 dx -2 dy 4 quadro 235
    dc.b    $02,$01,$00,$03,$00,$04,$EE,$0C,$B4,$FC,$00,$EC     ; dur 2 dx 3 dy 4 quadro 236
    dc.b    $02,$01,$00,$0E,$00,$04,$E3,$01,$B4,$FC,$00,$ED     ; dur 2 dx 14 dy 4 quadro 237
    dc.b    $01,$01,$00,$12,$00,$04,$DF,$FD,$B4,$FC,$00,$EE     ; dur 1 dx 18 dy 4 quadro 238
    dc.b    $05,$01,$00,$12,$00,$04,$DF,$FD,$B4,$FC,$00,$EE     ; dur 5 dx 18 dy 4 quadro 238
    dc.b    $06,$01,$00,$12,$00,$04,$DF,$FD,$B4,$FC,$00,$EE     ; dur 6 dx 18 dy 4 quadro 238
    dc.b    $06,$01,$00,$0E,$00,$04,$E3,$01,$B4,$FC,$00,$ED     ; dur 6 dx 14 dy 4 quadro 237
    dc.b    $0C,$01,$00,$05,$00,$00,$EC,$0A,$B8,$00,$00,$F4     ; dur 12 dx 5 dy 0 quadro 244
    dc.w    $8000,$0000,$8000,$0000,$8000,$0000,$8000,$0000; 2A13C
    dc.w    $8000,$0000,$8065,$F3AD,$8066,$14B0,$8067,$25EA; 2A14C
    dc.w    $8067,$25EA,$8000,$0000,$8000,$0000,$8000,$0000; 2A15C
    dc.w    $0110,$0001,$0020,$D800                     ; 2A16C
script_2A174:
* script de 12 bytes por passo, 5 passos
    dc.w    5
    dc.b    $1E,$01,$FF,$F7,$00,$00,$09,$09,$00,$00,$01,$00     ; dur 30 dx -9 dy 0 quadro 256
    dc.b    $06,$01,$00,$00,$00,$00,$00,$00,$00,$00,$00,$FD     ; dur 6 dx 0 dy 0 quadro 253
    dc.b    $06,$01,$00,$06,$00,$00,$FA,$FA,$00,$00,$00,$FE     ; dur 6 dx 6 dy 0 quadro 254
    dc.b    $06,$01,$00,$03,$00,$00,$FD,$FD,$00,$00,$00,$FF     ; dur 6 dx 3 dy 0 quadro 255
    dc.b    $06,$01,$FF,$F7,$00,$00,$09,$09,$00,$00,$01,$00     ; dur 6 dx -9 dy 0 quadro 256
    dc.w    $FFFF,$0510,$0000,$0010,$BAE2               ; 2A1B2
script_2A1BC:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $08,$01,$00,$00,$00,$00,$F1,$0F,$B8,$00,$01,$01     ; dur 8 dx 0 dy 0 quadro 257
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2A1CA
script_2A1D4:
* script de 12 bytes por passo, 2 passos
    dc.w    2
    dc.b    $3C,$01,$00,$04,$00,$04,$ED,$0B,$B4,$FC,$01,$03     ; dur 60 dx 4 dy 4 quadro 259
    dc.b    $06,$01,$00,$0B,$00,$04,$E6,$04,$B4,$FC,$01,$02     ; dur 6 dx 11 dy 4 quadro 258
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2A1EE
script_2A1F8:
* script de 12 bytes por passo, 3 passos
    dc.w    3
    dc.b    $3C,$01,$00,$04,$00,$00,$F2,$06,$D8,$00,$01,$04     ; dur 60 dx 4 dy 0 quadro 260
    dc.b    $10,$01,$00,$0B,$00,$04,$E6,$04,$B4,$FC,$01,$02     ; dur 16 dx 11 dy 4 quadro 258
    dc.b    $06,$01,$00,$04,$00,$04,$ED,$0B,$B4,$FC,$01,$03     ; dur 6 dx 4 dy 4 quadro 259
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2A21E
script_2A228:
* script de 12 bytes por passo, 5 passos
    dc.w    5
    dc.b    $0C,$01,$00,$00,$00,$08,$00,$00,$F8,$F8,$01,$09     ; dur 12 dx 0 dy 8 quadro 265
    dc.b    $08,$01,$00,$0B,$00,$04,$F5,$F5,$FC,$FC,$01,$02     ; dur 8 dx 11 dy 4 quadro 258
    dc.b    $10,$01,$00,$00,$00,$00,$00,$00,$00,$00,$01,$0C     ; dur 16 dx 0 dy 0 quadro 268
    dc.b    $FF,$01,$00,$00,$00,$00,$00,$00,$00,$00,$01,$0D     ; dur 255 dx 0 dy 0 quadro 269
    dc.b    $FF,$01,$00,$00,$00,$00,$00,$00,$00,$00,$01,$0D     ; dur 255 dx 0 dy 0 quadro 269
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2A266
script_2A270:
* script de 12 bytes por passo, 7 passos
    dc.w    7
    dc.b    $0C,$01,$FF,$DF,$00,$00,$21,$21,$00,$00,$01,$09     ; dur 12 dx -33 dy 0 quadro 265
    dc.b    $0C,$00,$FF,$FE,$FF,$F6,$02,$02,$0A,$0A,$01,$05     ; dur 12 dx -2 dy -10 quadro 261
    dc.b    $18,$00,$00,$04,$FF,$FE,$FC,$FC,$02,$02,$01,$06     ; dur 24 dx 4 dy -2 quadro 262
    dc.b    $08,$00,$FF,$F4,$FF,$FE,$0C,$0C,$02,$02,$01,$07     ; dur 8 dx -12 dy -2 quadro 263
    dc.b    $01,$00,$FF,$E0,$FF,$D0,$20,$20,$30,$30,$01,$08     ; dur 1 dx -32 dy -48 quadro 264
    dc.b    $FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$08     ; dur 255 dx 0 dy 0 quadro 264
    dc.b    $FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$08     ; dur 255 dx 0 dy 0 quadro 264
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2A2C6
script_2A2D0:
* script de 12 bytes por passo, 3 passos
    dc.w    3
    dc.b    $08,$01,$00,$00,$00,$08,$00,$00,$F8,$F8,$01,$0B     ; dur 8 dx 0 dy 8 quadro 267
    dc.b    $3C,$01,$00,$00,$00,$08,$00,$00,$F8,$F8,$01,$09     ; dur 60 dx 0 dy 8 quadro 265
    dc.b    $08,$01,$00,$00,$00,$08,$00,$00,$F8,$F8,$01,$0A     ; dur 8 dx 0 dy 8 quadro 266
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2A2F6
script_2A300:
* script de 12 bytes por passo, 2 passos
    dc.w    2
    dc.b    $01,$01,$00,$00,$00,$08,$00,$00,$F8,$F8,$01,$09     ; dur 1 dx 0 dy 8 quadro 265
    dc.b    $01,$01,$00,$00,$00,$08,$00,$00,$F8,$F8,$01,$09     ; dur 1 dx 0 dy 8 quadro 265
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2A31A
script_2A324:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $3C,$01,$00,$00,$00,$08,$00,$00,$F8,$F8,$01,$09     ; dur 60 dx 0 dy 8 quadro 265
    dc.w    $FFFF,$4E71,$4E71                           ; 2A332
