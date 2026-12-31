* Golden Axe (Sega System 16B): Abertura: decapitacao do soldado
* $370B8 a $37D35

tela_abertura:
    lea.l   $ff00.w,a7                                  ; 370B8
    move.w  #$2300,sr                                   ; 370BC
    jsr     sub_01C1A.l                                 ; 370C0
    clr.w   $ed4a.w                                     ; 370C6 fase
    bclr.b  #$5,$ec18.w                                 ; 370CA controle_de_video
    moveq   #$0,d0                                      ; 370D0
    jsr     espera_quadro.l                             ; 370D2 Espera a interrupcao de quadro.
    clr.b   $ec3c.w                                     ; 370D8
    move.w  #$ec40,$ec3e.w                              ; 370DC
    move.b  #$1,$ec95.w                                 ; 370E2 banco_de_tiles
    jsr     sub_03962.l                                 ; 370E8
    jsr     sub_0399E.l                                 ; 370EE
    jsr     sub_039B2.l                                 ; 370F4
    jsr     sub_03C64.l                                 ; 370FA
    jsr     sub_03F48.l                                 ; 37100
    jsr     sub_039E4.l                                 ; 37106
    jsr     sub_03A0A.l                                 ; 3710C
    jsr     sub_01C4C.l                                 ; 37112
    lea.l   loc_379F0(pc),a0                            ; 37118
    lea.l   $140020.l,a1                                ; 3711C
    move.l  (a0)+,(a1)+                                 ; 37122
    move.l  (a0)+,(a1)+                                 ; 37124
    move.l  (a0)+,(a1)+                                 ; 37126
    move.l  (a0),(a1)                                   ; 37128
    move.w  #$c51,$ec24.w                               ; 3712A
    moveq   #$0,d0                                      ; 37130
    move.w  d0,$ec2a.w                                  ; 37132 contador_de_quadros
    move.w  d0,$ec2c.w                                  ; 37136
    move.b  d0,$e01e.w                                  ; 3713A
    move.b  d0,$e020.w                                  ; 3713E
    move.b  d0,$e01f.w                                  ; 37142
    move.b  d0,$e09e.w                                  ; 37146
    move.b  d0,$e0a0.w                                  ; 3714A
    move.b  d0,$e09f.w                                  ; 3714E
    move.w  d0,$ed52.w                                  ; 37152
    move.b  d0,$ed44.w                                  ; 37156
    move.b  d0,$ec99.w                                  ; 3715A
    move.b  d0,$ec9f.w                                  ; 3715E magia_em_curso
    move.w  d0,$ed30.w                                  ; 37162
    move.w  d0,$ed38.w                                  ; 37166
    move.w  d0,$ed3a.w                                  ; 3716A
    move.w  d0,$ee00.w                                  ; 3716E
    move.w  d0,$ed48.w                                  ; 37172
    move.w  #$1000,$ed32.w                              ; 37176 camera_x
    move.w  #$1000,$ed3c.w                              ; 3717C
    lea.l   loc_0CCFC.l,a0                              ; 37182
    move.w  (a0),$ed36.w                                ; 37188
    jsr     sub_03D3A.l                                 ; 3718C
    jsr     sub_00A78.l                                 ; 37192
    move.w  #$1490,$ed32.w                              ; 37198 camera_x
    move.b  #$ff,$ecc9.w                                ; 3719E magia_pedida
    jsr     camera.l                                    ; 371A4 Rolagem e trechos travados.
    jsr     carrega_cenario.l                           ; 371AA Descomprime as duas camadas (0x3000 palavras cada) e o mapa de alturas.
    move.w  #$14c0,$ed3c.w                              ; 371B0
    move.w  #$200,$ee00.w                               ; 371B6
    move.b  #$1,$ecc0.w                                 ; 371BC bonus_dos_gnomos
    jsr     ciclos_de_paleta.l                          ; 371C2 Tres ciclos por fase, indice em $67E90.
    clr.b   $ecc0.w                                     ; 371C8 bonus_dos_gnomos
    move.b  #$0,$e037.w                                 ; 371CC
    jsr     cria_jogador_1.l                            ; 371D2
    move.w  #$1078,$c030.w                              ; 371D8
    jsr     sub_00942.l                                 ; 371DE
    lea.l   loc_37A94(pc),a0                            ; 371E4
    move.l  a0,$ed56.w                                  ; 371E8
    jsr     aparicao_le_tabela.l                        ; 371EC Cria objetos cujo X de camera ja foi atingido.
    jsr     laco_dos_objetos.l                          ; 371F2 64 objetos de $80 bytes em $C000 e 16 de $40 em $E100.
    jsr     transicao_preenche.l                        ; 371F8 Cobre a tela com o tile 1 na camada de texto.
    bset.b  #$5,$ec18.w                                 ; 371FE controle_de_video
    moveq   #$0,d0                                      ; 37204
    jsr     espera_quadro.l                             ; 37206 Espera a interrupcao de quadro.
    jsr     transicao_abre.l                            ; 3720C Abre a janela retangular.
loc_37212:
    addq.w  #$1,$ec2a.w                                 ; 37212 contador_de_quadros
    bsr.w   sub_37266                                   ; 37216
    jsr     sub_03F04.l                                 ; 3721A
    jsr     sub_01E7C.l                                 ; 37220
    jsr     camera.l                                    ; 37226 Rolagem e trechos travados.
    jsr     laco_dos_objetos.l                          ; 3722C 64 objetos de $80 bytes em $C000 e 16 de $40 em $E100.
    moveq   #$0,d0                                      ; 37232
    jsr     espera_quadro.l                             ; 37234 Espera a interrupcao de quadro.
    bsr.b   sub_3724E                                   ; 3723A
    tst.b   $ec2c.w                                     ; 3723C
    beq.b   loc_37212                                   ; 37240
    jsr     transicao_fecha.l                           ; 37242 Fecha a janela retangular.
    jmp     sub_00650.l                                 ; 37248

sub_3724E:
    lea.l   loc_37A00(pc),a0                            ; 3724E
    move.w  $ec2a.w,d0                                  ; 37252 contador_de_quadros
    andi.w  #$f,d0                                      ; 37256
    add.w   d0,d0                                       ; 3725A
    move.w  (a0,d0.w),$14001e.l                         ; 3725C
    rts                                                 ; 37264

sub_37266:
    move.b  $e01e.w,$e020.w                             ; 37266
    move.b  $e01f.w,$e01e.w                             ; 3726C
    moveq   #$0,d0                                      ; 37272
    cmpi.w  #$54,$ec2a.w                                ; 37274 contador_de_quadros
    bcs.b   loc_37290                                   ; 3727A
    beq.b   loc_372A8                                   ; 3727C
    cmpi.w  #$55,$ec2a.w                                ; 3727E contador_de_quadros
    beq.b   loc_372A4                                   ; 37284
    cmpi.w  #$72,$ec2a.w                                ; 37286 contador_de_quadros
    beq.b   loc_372A4                                   ; 3728C
    bra.b   loc_372AC                                   ; 3728E
loc_37290:
    move.w  #$40,d0                                     ; 37290
    cmpi.w  #$3c,$ec2a.w                                ; 37294 contador_de_quadros
    bne.b   loc_372AC                                   ; 3729A
    move.b  #$1,$e02d.w                                 ; 3729C
    bra.b   loc_372AC                                   ; 372A2
loc_372A4:
    move.w  #$2,d0                                      ; 372A4
loc_372A8:
    clr.b   $e02d.w                                     ; 372A8
loc_372AC:
    move.b  d0,$e01f.w                                  ; 372AC
    rts                                                 ; 372B0

cria_objeto_372B2:
    move.b  #$10,$70(a6)                                ; 372B2 energia
    move.b  #$18,$b(a6)                                 ; 372B8 paleta
    bsr.b   sub_372C6                                   ; 372BE
    jmp     sub_0C174.l                                 ; 372C0

sub_372C6:
    lea.l   soldado_da_abertura(pc),a0                  ; 372C6 soldado_da_abertura
    move.l  a0,$2(a6)                                   ; 372CA manipulador
    lea.l   loc_37D32(pc),a0                            ; 372CE
    move.l  a0,$28(a6)                                  ; 372D2 script
    move.w  #$f808,$52(a6)                              ; 372D6
    move.b  #$1,$24(a6)                                 ; 372DC duracao_do_passo
    move.b  #$0,$73(a6)                                 ; 372E2 golpes_que_da
    move.b  #$3,$72(a6)                                 ; 372E8 golpes_que_recebe
    jmp     aloca_paleta.l                              ; 372EE

* Manipulador de objeto.
soldado_da_abertura:
    jsr     restaura_posicao.l                          ; 372F4 Volta a posicao base antes do deslocamento do script.
    jsr     ia_sorteia_temperamento.l                   ; 372FA A cada 128 quadros troca +$3D.
    bclr.b  #$7,$d(a6)                                  ; 37300
    tst.b   $79(a6)                                     ; 37306 golpe_recebido
    beq.b   loc_37322                                   ; 3730A
    lea.l   tabela_37AD2(pc),a0                         ; 3730C tabela_37AD2
    moveq   #$0,d0                                      ; 37310
    move.b  $79(a6),d0                                  ; 37312 golpe_recebido
    subq.w  #$1,d0                                      ; 37316
    add.w   d0,d0                                       ; 37318
    add.w   d0,d0                                       ; 3731A
    movea.l (a0,d0.w),a0                                ; 3731C
    jsr     (a0)                                        ; 37320
loc_37322:
    moveq   #$0,d6                                      ; 37322
    moveq   #$0,d7                                      ; 37324
    movea.w $38(a6),a4                                  ; 37326 registro_de_ia
    lea.l   tabela_37AB2(pc),a0                         ; 3732A tabela_37AB2
    moveq   #$0,d0                                      ; 3732E
    move.b  $22(a6),d0                                  ; 37330 estado
    add.w   d0,d0                                       ; 37334
    add.w   d0,d0                                       ; 37336
    movea.l (a0,d0.w),a0                                ; 37338
    jmp     (a0)                                        ; 3733C
loc_3733E:
    move.b  #$0,$22(a6)                                 ; 3733E estado
    lea.l   loc_37D32(pc),a0                            ; 37344
    move.l  a0,$28(a6)                                  ; 37348 script
    andi.b  #$1,$23(a6)                                 ; 3734C passo_do_script
    move.b  #$1,$24(a6)                                 ; 37352 duracao_do_passo
    moveq   #$0,d0                                      ; 37358
    move.w  d0,$40(a6)                                  ; 3735A vel_x
    move.w  d0,$44(a6)                                  ; 3735E alvo_vel_x
    move.w  d0,$46(a6)                                  ; 37362 vel_z
    move.w  d0,$4a(a6)                                  ; 37366 alvo_vel_z

sub_3736A:
    tst.w   $74(a6)                                     ; 3736A parametro_de_aparicao
    beq.b   loc_37396                                   ; 3736E
    cmpi.w  #$1000,$74(a6)                              ; 37370 parametro_de_aparicao
    bcs.b   loc_3738A                                   ; 37376
    move.w  $74(a6),d0                                  ; 37378 parametro_de_aparicao
    andi.w  #$f,d0                                      ; 3737C
    cmp.w   $ed5a.w,d0                                  ; 37380 inimigos_vivos
    bcc.b   loc_37392                                   ; 37384
    bra.w   sub_377E0                                   ; 37386
loc_3738A:
    subq.w  #$1,$74(a6)                                 ; 3738A parametro_de_aparicao
    bra.w   sub_377E0                                   ; 3738E
loc_37392:
    clr.w   $74(a6)                                     ; 37392 parametro_de_aparicao
loc_37396:
    bsr.w   sub_37752                                   ; 37396
    tst.w   d3                                          ; 3739A
    bpl.w   sub_377E0                                   ; 3739C
    tst.b   $1(a4)                                      ; 373A0
    bne.w   loc_373B2                                   ; 373A4
    jsr     ia_montaria_livre.l                         ; 373A8 Procura montaria sem dono mais proxima que o jogador.
    bcc.w   sub_377E0                                   ; 373AE
loc_373B2:
    move.b  #$1,$22(a6)                                 ; 373B2 estado
    clr.b   $23(a6)                                     ; 373B8 passo_do_script
    move.b  #$1,$24(a6)                                 ; 373BC duracao_do_passo
    moveq   #$20,d0                                     ; 373C2
    move.w  d0,$42(a6)                                  ; 373C4 acel_x
    move.w  d0,$48(a6)                                  ; 373C8 acel_z

sub_373CC:
    bsr.w   sub_37752                                   ; 373CC
    tst.w   d3                                          ; 373D0
    bpl.w   sub_377E0                                   ; 373D2
    tst.b   $1(a4)                                      ; 373D6
    bne.b   loc_37442                                   ; 373DA
    jsr     ia_montaria_livre.l                         ; 373DC Procura montaria sem dono mais proxima que o jogador.
    bcc.w   loc_3733E                                   ; 373E2
    movea.l a3,a5                                       ; 373E6
    moveq   #$0,d7                                      ; 373E8
    move.w  $2c(a5),d0                                  ; 373EA
    addq.w  #$4,d0                                      ; 373EE
    sub.w   $2c(a6),d0                                  ; 373F0 x_base
    bcs.w   loc_37510                                   ; 373F4
    cmpi.w  #$8,d0                                      ; 373F8
    bcc.w   loc_37510                                   ; 373FC
    move.w  $30(a5),d0                                  ; 37400
    addq.w  #$2,d0                                      ; 37404
    sub.w   $30(a6),d0                                  ; 37406 z_base
    bcs.w   loc_37510                                   ; 3740A
    cmpi.w  #$4,d0                                      ; 3740E
    bcc.w   loc_37510                                   ; 37412
    bset.b  #$2,$0.w(a5)                                ; 37416
    move.b  $70(a6),$f0(a5)                             ; 3741C energia
    move.b  $3f(a6),$bf(a5)                             ; 37422 variante
    move.b  $b(a6),$8b(a5)                              ; 37428 paleta
    clr.b   $7b(a6)                                     ; 3742E vulnerabilidade
    clr.w   $0.w(a6)                                    ; 37432 flags
    jsr     libera_paleta.l                             ; 37436 Libera a linha de paleta do objeto.
    jmp     oculta_sprite.l                             ; 3743C
loc_37442:
    cmpi.b  #$1,$24(a6)                                 ; 37442 duracao_do_passo
    bne.w   sub_377E0                                   ; 37448
    move.b  $8(a6),d0                                   ; 3744C numero_do_slot
    lea.l   $c000.w,a5                                  ; 37450 objetos
    move.w  #$ffe0,d7                                   ; 37454
    cmp.b   $ed5c.w,d0                                  ; 37458 vaga_p1_esquerda
    beq.w   loc_37510                                   ; 3745C
    move.w  #$20,d7                                     ; 37460
    cmp.b   $ed5d.w,d0                                  ; 37464 vaga_p1_direita
    beq.w   loc_37510                                   ; 37468
    lea.l   $c200.w,a5                                  ; 3746C objeto_jogador2
    move.w  #$ffe0,d7                                   ; 37470
    cmp.b   $ed5e.w,d0                                  ; 37474 vaga_p2_esquerda
    beq.w   loc_37510                                   ; 37478
    move.w  #$20,d7                                     ; 3747C
    cmp.b   $ed5f.w,d0                                  ; 37480 vaga_p2_direita
    beq.w   loc_37510                                   ; 37484
    moveq   #$0,d7                                      ; 37488
    move.w  #$2,d0                                      ; 3748A
    move.w  #$6,d3                                      ; 3748E
    lea.l   $ed5c.w,a0                                  ; 37492 vaga_p1_esquerda
    lea.l   $c200.w,a3                                  ; 37496 objeto_jogador2
    lea.l   $c000.w,a5                                  ; 3749A objetos
    cmpi.b  #$2,$1(a4)                                  ; 3749E
    beq.b   loc_374BA                                   ; 374A4
    move.w  #$6,d0                                      ; 374A6
    move.w  #$2,d3                                      ; 374AA
    lea.l   $ed5e.w,a0                                  ; 374AE vaga_p2_esquerda
    lea.l   $c000.w,a3                                  ; 374B2 objetos
    lea.l   $c200.w,a5                                  ; 374B6 objeto_jogador2
loc_374BA:
    tst.w   (a4,d0.w)                                   ; 374BA
    bmi.b   loc_374C8                                   ; 374BE
    tst.b   (a0)+                                       ; 374C0
    beq.b   loc_37510                                   ; 374C2
    tst.b   (a0)+                                       ; 374C4
    beq.b   loc_37510                                   ; 374C6
loc_374C8:
    movea.l a3,a5                                       ; 374C8
    move.w  $2c(a5),d1                                  ; 374CA
    sub.w   $2c(a6),d1                                  ; 374CE x_base
    move.w  $30(a5),d2                                  ; 374D2
    sub.w   $30(a6),d2                                  ; 374D6 z_base
    move.l  (a4,d3.w),d0                                ; 374DA
    lea.l   loc_37AA2(pc),a1                            ; 374DE
    moveq   #$0,d3                                      ; 374E2
    move.b  $3d(a6),d3                                  ; 374E4 temperamento
    add.w   d3,d3                                       ; 374E8
    add.b   $8(a6),d3                                   ; 374EA numero_do_slot
    andi.w  #$e,d3                                      ; 374EE
    move.w  (a1,d3.w),d3                                ; 374F2
    sub.l   d0,d3                                       ; 374F6
    bcs.b   loc_37564                                   ; 374F8
    neg.w   d1                                          ; 374FA
    neg.w   d2                                          ; 374FC
    cmpi.w  #$200,d3                                    ; 374FE
    bcc.b   loc_37564                                   ; 37502
    clr.w   $44(a6)                                     ; 37504 alvo_vel_x
    clr.w   $4a(a6)                                     ; 37508 alvo_vel_z
    bra.w   loc_37610                                   ; 3750C
loc_37510:
    move.w  $2c(a5),d1                                  ; 37510
    add.w   d7,d1                                       ; 37514
    sub.w   $2c(a6),d1                                  ; 37516 x_base
    move.w  $30(a5),d2                                  ; 3751A
    tst.w   d7                                          ; 3751E
    bne.b   loc_37524                                   ; 37520
    addq.w  #$1,d2                                      ; 37522
loc_37524:
    sub.w   $30(a6),d2                                  ; 37524 z_base
    move.w  d2,d3                                       ; 37528
    bpl.b   loc_3752E                                   ; 3752A
    neg.w   d3                                          ; 3752C
loc_3752E:
    cmpi.w  #$3,d3                                      ; 3752E
    bcc.b   loc_37564                                   ; 37532
    tst.w   d7                                          ; 37534
    beq.b   loc_37564                                   ; 37536
    bpl.b   loc_37540                                   ; 37538
    move.w  d1,d3                                       ; 3753A
    bmi.b   loc_37564                                   ; 3753C
    bra.b   loc_37546                                   ; 3753E
loc_37540:
    move.w  d1,d3                                       ; 37540
    bpl.b   loc_37564                                   ; 37542
    neg.w   d3                                          ; 37544
loc_37546:
    cmpi.w  #$60,d3                                     ; 37546
    bcs.b   loc_37564                                   ; 3754A
    move.w  $ed32.w,d4                                  ; 3754C camera_x
    addi.w  #$a0,d4                                     ; 37550
    sub.w   $2c(a6),d4                                  ; 37554 x_base
    bpl.b   loc_3755C                                   ; 37558
    neg.w   d4                                          ; 3755A
loc_3755C:
    cmpi.w  #$80,d4                                     ; 3755C
    bcs.w   loc_376C8                                   ; 37560
loc_37564:
    moveq   #$0,d6                                      ; 37564
    tst.w   d7                                          ; 37566
    bmi.b   loc_37570                                   ; 37568
    bne.b   loc_3757C                                   ; 3756A
    tst.w   d1                                          ; 3756C
    bpl.b   loc_3757C                                   ; 3756E
loc_37570:
    bsr.b   sub_3758E                                   ; 37570
    tst.w   d0                                          ; 37572
    bmi.w   loc_376B2                                   ; 37574
    bra.w   loc_37610                                   ; 37578
loc_3757C:
    neg.w   d1                                          ; 3757C
    bsr.b   sub_3758E                                   ; 3757E
    tst.w   d0                                          ; 37580
    bmi.w   loc_376B2                                   ; 37582
    neg.w   $44(a6)                                     ; 37586 alvo_vel_x
    bra.w   loc_37610                                   ; 3758A

sub_3758E:
    tst.w   d1                                          ; 3758E
    bpl.b   loc_375C8                                   ; 37590
    neg.w   d1                                          ; 37592
    cmpi.w  #$10,d1                                     ; 37594
    bcc.b   loc_375A8                                   ; 37598
    tst.w   d7                                          ; 3759A
    beq.b   loc_375A8                                   ; 3759C
    tst.w   d2                                          ; 3759E
    beq.b   loc_375C8                                   ; 375A0
    bset.b  #$1,d6                                      ; 375A2
    bra.b   loc_375CC                                   ; 375A6
loc_375A8:
    bset.b  #$1,d6                                      ; 375A8
    move.w  d2,d3                                       ; 375AC
    bpl.b   loc_375B2                                   ; 375AE
    neg.w   d3                                          ; 375B0
loc_375B2:
    tst.b   d7                                          ; 375B2
    beq.b   loc_375CC                                   ; 375B4
    cmpi.w  #$10,d3                                     ; 375B6
    bcs.b   loc_375C4                                   ; 375BA
    cmpi.w  #$80,d1                                     ; 375BC
    bcc.b   loc_3760C                                   ; 375C0
    bra.b   loc_375DC                                   ; 375C2
loc_375C4:
    neg.w   d2                                          ; 375C4
    bra.b   loc_375D0                                   ; 375C6
loc_375C8:
    bset.b  #$0,d6                                      ; 375C8
loc_375CC:
    tst.w   d2                                          ; 375CC
    beq.b   loc_375DC                                   ; 375CE
loc_375D0:
    bpl.b   loc_375D8                                   ; 375D0
    bset.b  #$2,d6                                      ; 375D2
    bra.b   loc_375DC                                   ; 375D6
loc_375D8:
    bset.b  #$3,d6                                      ; 375D8
loc_375DC:
    lea.l   loc_198A4.l,a0                              ; 375DC
    andi.w  #$f,d6                                      ; 375E2
    add.w   d6,d6                                       ; 375E6
    add.w   d6,d6                                       ; 375E8
    adda.w  d6,a0                                       ; 375EA
    move.w  (a0)+,d0                                    ; 375EC
    move.w  (a0)+,d6                                    ; 375EE
    btst.b  #$3,$0.w(a6)                                ; 375F0 flags
    bne.b   loc_37600                                   ; 375F6
    add.w   d0,d0                                       ; 375F8
    add.w   d0,d0                                       ; 375FA
    add.w   d6,d6                                       ; 375FC
    add.w   d6,d6                                       ; 375FE
loc_37600:
    move.w  d0,$44(a6)                                  ; 37600 alvo_vel_x
    move.w  d6,$4a(a6)                                  ; 37604 alvo_vel_z
    moveq   #$0,d0                                      ; 37608
    rts                                                 ; 3760A
loc_3760C:
    moveq   #-$1,d0                                     ; 3760C
    rts                                                 ; 3760E
loc_37610:
    moveq   #$0,d1                                      ; 37610
    move.w  $2c(a5),d0                                  ; 37612
    sub.w   $2c(a6),d0                                  ; 37616 x_base
    beq.b   loc_3763E                                   ; 3761A
    tst.w   d0                                          ; 3761C
    bpl.b   loc_37630                                   ; 3761E
    bset.b  #$7,$c(a6)                                  ; 37620 direcao(b7)/costas(b4)
    tst.w   $44(a6)                                     ; 37626 alvo_vel_x
    bmi.b   loc_3763E                                   ; 3762A
    moveq   #$1,d1                                      ; 3762C
    bra.b   loc_3763E                                   ; 3762E
loc_37630:
    bclr.b  #$7,$c(a6)                                  ; 37630 direcao(b7)/costas(b4)
    tst.w   $44(a6)                                     ; 37636 alvo_vel_x
    bpl.b   loc_3763E                                   ; 3763A
    moveq   #$1,d1                                      ; 3763C
loc_3763E:
    bset.b  #$4,$c(a6)                                  ; 3763E direcao(b7)/costas(b4)
    move.w  $30(a5),d0                                  ; 37644
    addq.w  #$4,d0                                      ; 37648
    sub.w   $30(a6),d0                                  ; 3764A z_base
    bpl.b   loc_37656                                   ; 3764E
    bclr.b  #$4,$c(a6)                                  ; 37650 direcao(b7)/costas(b4)
loc_37656:
    btst.b  #$4,$c(a6)                                  ; 37656 direcao(b7)/costas(b4)
    beq.b   loc_37672                                   ; 3765C
    lea.l   script_37AE2(pc),a0                         ; 3765E script_37AE2
    tst.w   $4a(a6)                                     ; 37662 alvo_vel_z
    bmi.b   loc_3766C                                   ; 37666
    tst.w   d1                                          ; 37668
    beq.b   loc_37684                                   ; 3766A
loc_3766C:
    lea.l   script_37B36(pc),a0                         ; 3766C script_37B36
    bra.b   loc_37684                                   ; 37670
loc_37672:
    lea.l   script_37B8A(pc),a0                         ; 37672 script_37B8A
    tst.w   $4a(a6)                                     ; 37676 alvo_vel_z
    bpl.b   loc_37680                                   ; 3767A
    tst.w   d1                                          ; 3767C
    beq.b   loc_37684                                   ; 3767E
loc_37680:
    lea.l   script_37BDE(pc),a0                         ; 37680 script_37BDE
loc_37684:
    cmp.b   $25(a6),d1                                  ; 37684
    beq.b   loc_37692                                   ; 37688
    neg.b   $23(a6)                                     ; 3768A passo_do_script
    addq.b  #$5,$23(a6)                                 ; 3768E passo_do_script
loc_37692:
    move.b  d1,$25(a6)                                  ; 37692
    move.l  a0,$28(a6)                                  ; 37696 script
    tst.w   $44(a6)                                     ; 3769A alvo_vel_x
    bne.w   sub_377E0                                   ; 3769E
    tst.w   $4a(a6)                                     ; 376A2 alvo_vel_z
    bne.w   sub_377E0                                   ; 376A6
    addq.b  #$1,$24(a6)                                 ; 376AA duracao_do_passo
    bra.w   sub_377E0                                   ; 376AE
loc_376B2:
    clr.b   $3c(a6)                                     ; 376B2
    move.w  #$40,d0                                     ; 376B6
    neg.w   d7                                          ; 376BA
    move.w  #$300,$44(a6)                               ; 376BC alvo_vel_x
    lea.l   script_37C32(pc),a0                         ; 376C2 script_37C32
    bra.b   loc_376DC                                   ; 376C6
loc_376C8:
    move.b  #$1,$3c(a6)                                 ; 376C8
    move.w  #$ffa0,d0                                   ; 376CE
    move.w  #$400,$44(a6)                               ; 376D2 alvo_vel_x
    lea.l   script_37C86(pc),a0                         ; 376D8 script_37C86
loc_376DC:
    move.l  a0,$28(a6)                                  ; 376DC script
    bclr.b  #$7,$c(a6)                                  ; 376E0 direcao(b7)/costas(b4)
    move.w  #$80,$42(a6)                                ; 376E6 acel_x
    tst.w   d7                                          ; 376EC
    bmi.b   loc_376FC                                   ; 376EE
    bset.b  #$7,$c(a6)                                  ; 376F0 direcao(b7)/costas(b4)
    neg.w   $44(a6)                                     ; 376F6 alvo_vel_x
    neg.w   d0                                          ; 376FA
loc_376FC:
    add.w   $2c(a5),d0                                  ; 376FC
    move.w  d0,$3a(a6)                                  ; 37700
    move.b  #$2,$22(a6)                                 ; 37704 estado
    moveq   #$0,d0                                      ; 3770A
    move.w  d0,$46(a6)                                  ; 3770C vel_z
    move.w  d0,$4a(a6)                                  ; 37710 alvo_vel_z
    move.b  d0,$23(a6)                                  ; 37714 passo_do_script
    move.b  #$1,$24(a6)                                 ; 37718 duracao_do_passo

sub_3771E:
    move.w  $3a(a6),d0                                  ; 3771E
    sub.w   $2c(a6),d0                                  ; 37722 x_base
    tst.w   $44(a6)                                     ; 37726 alvo_vel_x
    bmi.b   loc_37732                                   ; 3772A
    tst.w   d0                                          ; 3772C
    bpl.b   loc_37736                                   ; 3772E
    bra.b   loc_37746                                   ; 37730
loc_37732:
    tst.w   d0                                          ; 37732
    bpl.b   loc_37746                                   ; 37734
loc_37736:
    move.b  $58(a6),d0                                  ; 37736 colisao
    andi.w  #$c0,d0                                     ; 3773A
    beq.w   sub_377E0                                   ; 3773E
    bra.w   sub_377E0                                   ; 37742
loc_37746:
    tst.b   $3c(a6)                                     ; 37746
    bne.w   sub_377E0                                   ; 3774A
    bra.w   loc_373B2                                   ; 3774E

sub_37752:
    moveq   #-$1,d3                                     ; 37752
    rts                                                 ; 37754

sub_37756:
    moveq   #-$6d,d0                                    ; 37756
    tst.b   $7b(a6)                                     ; 37758 vulnerabilidade
    bne.b   sub_3776A                                   ; 3775C
    move.b  #$6,$22(a6)                                 ; 3775E estado
    lea.l   script_37CDA(pc),a0                         ; 37764 script_37CDA
    bra.b   loc_3777C                                   ; 37768

sub_3776A:
    moveq   #-$6d,d0                                    ; 3776A
    move.b  #$2,$79(a6)                                 ; 3776C golpe_recebido
    move.b  #$7,$22(a6)                                 ; 37772 estado
    lea.l   script_37D0A(pc),a0                         ; 37778 script_37D0A
loc_3777C:
    move.b  $79(a6),$7b(a6)                             ; 3777C golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                     ; 37782 golpe_recebido
    move.l  a0,$28(a6)                                  ; 37786 script
    jsr     toca_som.l                                  ; 3778A Poe o comando D0 na fila $EC40.
    clr.b   $23(a6)                                     ; 37790 passo_do_script
    move.b  #$1,$24(a6)                                 ; 37794 duracao_do_passo
    moveq   #$0,d0                                      ; 3779A
    move.w  d0,$40(a6)                                  ; 3779C vel_x
    move.w  d0,$44(a6)                                  ; 377A0 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 377A4 vel_z
    move.w  d0,$4a(a6)                                  ; 377A8 alvo_vel_z
    move.b  $7a(a6),d0                                  ; 377AC
    jmp     desconta_energia.l                          ; 377B0

sub_377B6:
    cmpi.b  #$1,$23(a6)                                 ; 377B6 passo_do_script
    bne.b   sub_377E0                                   ; 377BC
    cmpi.b  #$1,$24(a6)                                 ; 377BE duracao_do_passo
    bne.b   sub_377E0                                   ; 377C4
    bsr.w   sub_37822                                   ; 377C6

sub_377CA:
    tst.b   $23(a6)                                     ; 377CA passo_do_script
    bne.b   sub_377E0                                   ; 377CE
    cmpi.b  #$2,$24(a6)                                 ; 377D0 duracao_do_passo
    bne.b   sub_377E0                                   ; 377D6
    clr.b   $7b(a6)                                     ; 377D8 vulnerabilidade
    bra.w   loc_3733E                                   ; 377DC

sub_377E0:
    jsr     acelera_x.l                                 ; 377E0 Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z.l                                 ; 377E6 Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade.l                                 ; 377EC Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao.l                           ; 377F2 Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     colisao_cenario.l                           ; 377F8 Compara com o mapa de alturas.
    jsr     ia_distancias.l                             ; 377FE Distancia ao quadrado ate cada jogador e escolha do alvo.
    jsr     ia_montaria_livre.l                         ; 37804 Procura montaria sem dono mais proxima que o jogador.
    jsr     script_com_caixa_salvando.l                 ; 3780A Salva a posicao base e cai em $BD66.
    jsr     toca_som_do_golpe.l                         ; 37810 Toca +$3E no segundo passo do script.
    jsr     sub_0ADB2.l                                 ; 37816
    jmp     desenha_base_centro.l                       ; 3781C

sub_37822:
    lea.l   $80(a6),a5                                  ; 37822 objeto_acoplado
    exg     a5,a6                                       ; 37826
    move.w  #$8000,$0.w(a6)                             ; 37828 flags
    lea.l   cabeca_cortada(pc),a0                       ; 3782E cabeca_cortada
    move.l  a0,$2(a6)                                   ; 37832 manipulador
    move.b  #$3,$d(a6)                                  ; 37836
    move.b  #$2,$9(a6)                                  ; 3783C ordem_de_desenho
    move.b  #$83,$b(a6)                                 ; 37842 paleta
    move.b  #$40,$e(a6)                                 ; 37848
    movea.w a5,a4                                       ; 3784E
    move.w  #$0,d0                                      ; 37850
    move.w  #$140,d1                                    ; 37854
    move.w  $10(a4),d2                                  ; 37858
    addi.w  #$c,d2                                      ; 3785C
    move.w  $14(a4),d3                                  ; 37860
    move.w  $18(a4),d4                                  ; 37864
    subi.w  #$33,d4                                     ; 37868
    jsr     sub_0799A.l                                 ; 3786C
    move.w  $64(a6),d2                                  ; 37872 espera
    sub.w   $2c(a6),d2                                  ; 37876 x_base
    asl.w   #$3,d2                                      ; 3787A
    move.w  d2,$40(a6)                                  ; 3787C vel_x
    jsr     aloca_paleta.l                              ; 37880 Procura ou carrega a paleta +$0B numa das linhas do hardware.
    exg     a5,a6                                       ; 37886
    rts                                                 ; 37888

* Manipulador de objeto.
cabeca_cortada:
    move.w  #$464,$6(a6)                                ; 3788A quadro
    subq.b  #$3,$e(a6)                                  ; 37890
    bpl.b   loc_378C6                                   ; 37894
    clr.b   $e(a6)                                      ; 37896
    tas.b   $46(a6)                                     ; 3789A vel_z
    bne.b   loc_378A4                                   ; 3789E
    bsr.b   sub_37900                                   ; 378A0
    bra.b   loc_378D4                                   ; 378A2
loc_378A4:
    addq.w  #$1,$48(a6)                                 ; 378A4 acel_z
    cmpi.w  #$32,$48(a6)                                ; 378A8 acel_z
    bcs.b   loc_378D4                                   ; 378AE
    bne.b   loc_378B6                                   ; 378B0
    bsr.w   sub_3798E                                   ; 378B2
loc_378B6:
    cmpi.w  #$aa,$48(a6)                                ; 378B6 acel_z
    bcs.b   loc_378D4                                   ; 378BC
    move.b  #$ff,$ec2c.w                                ; 378BE
    bra.b   loc_378D4                                   ; 378C4
loc_378C6:
    cmpi.b  #$20,$e(a6)                                 ; 378C6
    bcs.b   loc_378D4                                   ; 378CC
    move.w  #$465,$6(a6)                                ; 378CE quadro
loc_378D4:
    cmpi.b  #$3c,$e(a6)                                 ; 378D4
    beq.b   loc_378FA                                   ; 378DA
    move.w  #$4,d0                                      ; 378DC
    move.w  #$ff84,d2                                   ; 378E0
    move.w  #$0,d3                                      ; 378E4
    move.w  $6e(a6),d4                                  ; 378E8
    jsr     sub_0796C.l                                 ; 378EC
    beq.b   loc_378FA                                   ; 378F2
    jmp     oculta_sprite.l                             ; 378F4
loc_378FA:
    jmp     desenha_centro.l                            ; 378FA

sub_37900:
    lea.l   $80(a6),a5                                  ; 37900 objeto_acoplado
    exg     a5,a6                                       ; 37904
    lea.l   loc_37A70(pc),a2                            ; 37906
    moveq   #$5,d7                                      ; 3790A
loc_3790C:
    move.w  #$8000,$0.w(a6)                             ; 3790C flags
    lea.l   sangue_da_abertura(pc),a0                   ; 37912 sangue_da_abertura
    move.l  a0,$2(a6)                                   ; 37916 manipulador
    move.b  #$2,$d(a6)                                  ; 3791A
    move.b  #$2,$9(a6)                                  ; 37920 ordem_de_desenho
    move.b  #$85,$b(a6)                                 ; 37926 paleta
    move.w  #$433,$6(a6)                                ; 3792C quadro
    move.w  (a2)+,$10(a6)                               ; 37932 x
    move.w  #$1078,$14(a6)                              ; 37936 z
    move.w  (a2)+,$18(a6)                               ; 3793C y
    move.b  (a2)+,$24(a6)                               ; 37940 duracao_do_passo
    move.b  (a2)+,$23(a6)                               ; 37944 passo_do_script
    move.b  #$20,$e(a6)                                 ; 37948
    btst.b  #$0,$8(a6)                                  ; 3794E numero_do_slot
    beq.b   loc_3795C                                   ; 37954
    bset.b  #$1,$0.w(a6)                                ; 37956 flags
loc_3795C:
    jsr     aloca_paleta.l                              ; 3795C Procura ou carrega a paleta +$0B numa das linhas do hardware.
    lea.l   $80(a6),a6                                  ; 37962 objeto_acoplado
    dbra    d7,loc_3790C                                ; 37966
    exg     a5,a6                                       ; 3796A
    rts                                                 ; 3796C

* Manipulador de objeto.
sangue_da_abertura:
    tst.b   $24(a6)                                     ; 3796E duracao_do_passo
    beq.b   loc_3797A                                   ; 37972
    subq.b  #$1,$24(a6)                                 ; 37974 duracao_do_passo
    rts                                                 ; 37978
loc_3797A:
    move.b  $e(a6),d0                                   ; 3797A
    cmp.b   $23(a6),d0                                  ; 3797E passo_do_script
    beq.b   loc_37988                                   ; 37982
    subq.b  #$4,$e(a6)                                  ; 37984
loc_37988:
    jmp     desenha_centro.l                            ; 37988

sub_3798E:
    lea.l   loc_37A20(pc),a0                            ; 3798E
    lea.l   $110c66.l,a1                                ; 37992
    moveq   #$3,d7                                      ; 37998
loc_3799A:
    moveq   #$9,d6                                      ; 3799A
loc_3799C:
    move.w  (a0)+,d0                                    ; 3799C
    addi.w  #$84cc,d0                                   ; 3799E
    move.w  d0,(a1)+                                    ; 379A2
    dbra    d6,loc_3799C                                ; 379A4
    lea.l   $6c(a1),a1                                  ; 379A8
    dbra    d7,loc_3799A                                ; 379AC
    lea.l   $110cb4.l,a1                                ; 379B0
loc_379B6:
    move.w  #$83b8,d0                                   ; 379B6
    moveq   #$1,d7                                      ; 379BA
loc_379BC:
    moveq   #$d,d6                                      ; 379BC
loc_379BE:
    move.w  d0,(a1)+                                    ; 379BE
    addq.w  #$1,d0                                      ; 379C0
    dbra    d6,loc_379BE                                ; 379C2
    lea.l   $64(a1),a1                                  ; 379C6
    dbra    d7,loc_379BC                                ; 379CA
    rts                                                 ; 379CE

sub_379D0:
    lea.l   $11054a.l,a1                                ; 379D0
    bra.b   loc_379B6                                   ; 379D6
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 379D8
    dc.w    $4E71,$4E71,$4E71,$4E71                     ; 379E8
loc_379F0:
    dc.w    $FFFF,$0F00,$0F77,$0F99,$0FBB,$0FDD,$0FEE,$0FFF; 379F0
loc_37A00:
    dc.w    $100F,$000E,$000D,$000C,$000B,$000A,$0009,$0008; 37A00
    dc.w    $0007,$0006,$0005,$0004,$7FFF,$7FFF,$7FFF,$7FFF; 37A10
loc_37A20:
    dc.w    $0000,$0001,$0002,$0003,$0004,$0005,$0006,$0007; 37A20
    dc.w    $0008,$0009,$000A,$000B,$000C,$000D,$000E,$000F; 37A30
    dc.w    $0010,$0011,$0012,$0013,$0014,$0015,$0016,$0017; 37A40
    dc.w    $0018,$0019,$001A,$001B,$001C,$001D,$001E,$001F; 37A50
    dc.w    $0020,$0021,$0022,$0023,$0024,$0025,$0024,$0026; 37A60
loc_37A70:
    dc.w    $1570,$1290,$000C,$1568,$12A8,$0100,$1540,$12D0; 37A70
    dc.w    $0410,$1568,$12E0,$061C,$1550,$12F8,$0814,$1518; 37A80
    dc.w    $1300,$0A04                                 ; 37A90
loc_37A94:
    dc.w    $1490,$15D0,$1078,$0000,$0003,$72B2,$FFFF   ; 37A94
loc_37AA2:
    dc.w    $5100,$3100,$4100,$2100,$1900,$3900,$2900,$4900; 37AA2
tabela_37AB2:
    dc.l    sub_3736A
    dc.l    sub_373CC
    dc.l    sub_3771E
    dc.l    sub_377E0
    dc.l    sub_377E0
    dc.l    sub_377E0
    dc.l    sub_377CA
    dc.l    sub_377B6
tabela_37AD2:
    dc.l    sub_37756
    dc.l    sub_3776A
    dc.w    $0000,$00FF,$0000,$0000                     ; 37ADA
script_37AE2:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $08,$01,$00,$0A,$00,$00,$EC,$00,$CE,$00,$00,$6F     ; dur 8 dx 10 dy 0 quadro 111
    dc.b    $08,$01,$00,$0A,$00,$01,$EC,$00,$CD,$FF,$00,$70     ; dur 8 dx 10 dy 1 quadro 112
    dc.b    $08,$01,$00,$0B,$00,$04,$EB,$FF,$CA,$FC,$00,$71     ; dur 8 dx 11 dy 4 quadro 113
    dc.b    $08,$01,$00,$0B,$00,$07,$EB,$FF,$C7,$F9,$00,$72     ; dur 8 dx 11 dy 7 quadro 114
    dc.b    $08,$01,$00,$0A,$00,$04,$EC,$00,$CA,$FC,$00,$73     ; dur 8 dx 10 dy 4 quadro 115
    dc.b    $08,$01,$00,$0A,$00,$01,$EC,$00,$CD,$FF,$00,$74     ; dur 8 dx 10 dy 1 quadro 116
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 37B2C
script_37B36:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $08,$01,$00,$0A,$00,$01,$EC,$00,$CD,$FF,$00,$74     ; dur 8 dx 10 dy 1 quadro 116
    dc.b    $08,$01,$00,$0A,$00,$04,$EC,$00,$CA,$FC,$00,$73     ; dur 8 dx 10 dy 4 quadro 115
    dc.b    $08,$01,$00,$0B,$00,$07,$EB,$FF,$C7,$F9,$00,$72     ; dur 8 dx 11 dy 7 quadro 114
    dc.b    $08,$01,$00,$0B,$00,$04,$EB,$FF,$CA,$FC,$00,$71     ; dur 8 dx 11 dy 4 quadro 113
    dc.b    $08,$01,$00,$0A,$00,$01,$EC,$00,$CD,$FF,$00,$70     ; dur 8 dx 10 dy 1 quadro 112
    dc.b    $08,$01,$00,$0A,$00,$00,$EC,$00,$CE,$00,$00,$6F     ; dur 8 dx 10 dy 0 quadro 111
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 37B80
script_37B8A:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $08,$01,$00,$01,$00,$04,$F5,$09,$CA,$FC,$00,$75     ; dur 8 dx 1 dy 4 quadro 117
    dc.b    $08,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$00,$76     ; dur 8 dx 0 dy 0 quadro 118
    dc.b    $08,$01,$00,$02,$00,$05,$F4,$08,$C9,$FB,$00,$77     ; dur 8 dx 2 dy 5 quadro 119
    dc.b    $08,$01,$00,$01,$00,$04,$F5,$09,$CA,$FC,$00,$78     ; dur 8 dx 1 dy 4 quadro 120
    dc.b    $08,$01,$00,$03,$00,$04,$F3,$07,$CA,$FC,$00,$79     ; dur 8 dx 3 dy 4 quadro 121
    dc.b    $08,$01,$00,$02,$00,$05,$F4,$08,$C9,$FB,$00,$7A     ; dur 8 dx 2 dy 5 quadro 122
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 37BD4
script_37BDE:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $08,$01,$00,$02,$00,$05,$F4,$08,$C9,$FB,$00,$7A     ; dur 8 dx 2 dy 5 quadro 122
    dc.b    $08,$01,$00,$03,$00,$04,$F3,$07,$CA,$FC,$00,$79     ; dur 8 dx 3 dy 4 quadro 121
    dc.b    $08,$01,$00,$01,$00,$04,$F5,$09,$CA,$FC,$00,$78     ; dur 8 dx 1 dy 4 quadro 120
    dc.b    $08,$01,$00,$02,$00,$05,$F4,$08,$C9,$FB,$00,$77     ; dur 8 dx 2 dy 5 quadro 119
    dc.b    $08,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$00,$76     ; dur 8 dx 0 dy 0 quadro 118
    dc.b    $08,$01,$00,$01,$00,$04,$F5,$09,$CA,$FC,$00,$75     ; dur 8 dx 1 dy 4 quadro 117
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 37C28
script_37C32:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $06,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$00,$89     ; dur 6 dx 0 dy 0 quadro 137
    dc.b    $06,$01,$FF,$FA,$00,$00,$FC,$10,$CE,$00,$00,$8A     ; dur 6 dx -6 dy 0 quadro 138
    dc.b    $06,$01,$FF,$FD,$00,$00,$F9,$0D,$CE,$00,$00,$8B     ; dur 6 dx -3 dy 0 quadro 139
    dc.b    $06,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$00,$8C     ; dur 6 dx 0 dy 0 quadro 140
    dc.b    $06,$01,$FF,$F8,$00,$00,$FE,$12,$CE,$00,$00,$8D     ; dur 6 dx -8 dy 0 quadro 141
    dc.b    $06,$01,$FF,$FB,$00,$00,$FB,$0F,$CE,$00,$00,$8E     ; dur 6 dx -5 dy 0 quadro 142
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 37C7C
script_37C86:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $04,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$00,$89     ; dur 4 dx 0 dy 0 quadro 137
    dc.b    $04,$01,$FF,$FA,$00,$00,$FC,$10,$CE,$00,$00,$8A     ; dur 4 dx -6 dy 0 quadro 138
    dc.b    $04,$01,$FF,$FD,$00,$00,$F9,$0D,$CE,$00,$00,$8B     ; dur 4 dx -3 dy 0 quadro 139
    dc.b    $04,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$00,$8C     ; dur 4 dx 0 dy 0 quadro 140
    dc.b    $04,$01,$FF,$F8,$00,$00,$FE,$12,$CE,$00,$00,$8D     ; dur 4 dx -8 dy 0 quadro 141
    dc.b    $04,$01,$FF,$FB,$00,$00,$FB,$0F,$CE,$00,$00,$8E     ; dur 4 dx -5 dy 0 quadro 142
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 37CD0
script_37CDA:
* script de 12 bytes por passo, 3 passos
    dc.w    3
    dc.b    $3C,$01,$00,$05,$00,$00,$F1,$05,$CE,$00,$00,$97     ; dur 60 dx 5 dy 0 quadro 151
    dc.b    $06,$01,$FF,$FF,$00,$00,$F7,$0B,$CE,$00,$00,$95     ; dur 6 dx -1 dy 0 quadro 149
    dc.b    $10,$01,$FF,$FD,$00,$00,$F9,$0D,$CE,$00,$00,$96     ; dur 16 dx -3 dy 0 quadro 150
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 37D00
script_37D0A:
* script de 12 bytes por passo, 3 passos
    dc.w    3
    dc.b    $FF,$01,$FF,$FD,$00,$00,$F9,$0D,$CE,$00,$04,$66     ; dur 255 dx -3 dy 0 quadro 1126
    dc.b    $04,$01,$FF,$FD,$00,$00,$F9,$0D,$CE,$00,$00,$96     ; dur 4 dx -3 dy 0 quadro 150
    dc.b    $FF,$01,$FF,$FD,$00,$00,$F9,$0D,$CE,$00,$04,$66     ; dur 255 dx -3 dy 0 quadro 1126
    dc.w    $FFFF                                       ; 37D30
loc_37D32:
    dc.w    $4E71,$4E71                                 ; 37D32
