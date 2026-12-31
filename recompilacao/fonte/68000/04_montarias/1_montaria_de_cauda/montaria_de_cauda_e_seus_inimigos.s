* Golden Axe (Sega System 16B): Montaria de cauda: livre e com cada inimigo montado
* $2B0AE a $2E3C3

cria_objeto_2B0AE:
    lea.l   $e000.w,a0                                  ; 2B0AE jogador1
    bra.b   loc_2B0B8                                   ; 2B0B2

cria_objeto_2B0B4:
    lea.l   $e080.w,a0                                  ; 2B0B4 jogador2
loc_2B0B8:
    subq.w  #$1,$ed5a.w                                 ; 2B0B8 inimigos_vivos
    move.b  $39(a0),d0                                  ; 2B0BC
    beq.b   loc_2B0D6                                   ; 2B0C0
    andi.w  #$3,d0                                      ; 2B0C2
    subq.w  #$1,d0                                      ; 2B0C6
    add.w   d0,d0                                       ; 2B0C8
    add.w   d0,d0                                       ; 2B0CA
    lea.l   tabela_2C254(pc),a0                         ; 2B0CC tabela_2C254
    movea.l (a0,d0.w),a0                                ; 2B0D0
    jmp     (a0)                                        ; 2B0D4
loc_2B0D6:
    clr.w   $0.w(a6)                                    ; 2B0D6 flags
    rts                                                 ; 2B0DA

sub_2B0DC:
    bsr.w   cria_objeto_2B10C                           ; 2B0DC
    move.b  #$ff,$5c(a6)                                ; 2B0E0
    move.b  #$c,$22(a6)                                 ; 2B0E6 estado
    move.w  #$708,d0                                    ; 2B0EC
    sub.w   $74(a6),d0                                  ; 2B0F0 parametro_de_aparicao
    move.w  d0,$26(a6)                                  ; 2B0F4 temporizador
    clr.w   $74(a6)                                     ; 2B0F8 parametro_de_aparicao
    bset.b  #$2,$80(a6)                                 ; 2B0FC objeto_acoplado
    lea.l   script_2C244(pc),a0                         ; 2B102 script_2C244
    move.l  a0,$28(a6)                                  ; 2B106 script
    rts                                                 ; 2B10A

cria_objeto_2B10C:
    moveq   #$1b,d0                                     ; 2B10C
    move.b  #$8,$f0(a6)                                 ; 2B10E acoplado.energia
    bsr.b   sub_2B166                                   ; 2B114
    move.b  #$0,$bf(a6)                                 ; 2B116 acoplado.variante
    rts                                                 ; 2B11C
    moveq   #$18,d0                                     ; 2B11E
    move.b  #$10,$f0(a6)                                ; 2B120 acoplado.energia
    bsr.b   sub_2B166                                   ; 2B126
    move.b  #$1,$bf(a6)                                 ; 2B128 acoplado.variante
    rts                                                 ; 2B12E
    moveq   #$1d,d0                                     ; 2B130
    move.b  #$10,$f0(a6)                                ; 2B132 acoplado.energia
    bsr.b   sub_2B166                                   ; 2B138
    move.b  #$2,$bf(a6)                                 ; 2B13A acoplado.variante
    rts                                                 ; 2B140
    moveq   #$1a,d0                                     ; 2B142
    move.b  #$10,$f0(a6)                                ; 2B144 acoplado.energia
    bsr.b   sub_2B166                                   ; 2B14A
    move.b  #$3,$bf(a6)                                 ; 2B14C acoplado.variante
    rts                                                 ; 2B152
    moveq   #$0,d0                                      ; 2B154
    move.b  #$18,$f0(a6)                                ; 2B156 acoplado.energia
    bsr.b   sub_2B166                                   ; 2B15C
    move.b  #$4,$bf(a6)                                 ; 2B15E acoplado.variante
    rts                                                 ; 2B164

sub_2B166:
    move.w  d0,-(a7)                                    ; 2B166
    lea.l   montaria_de_cauda_a(pc),a0                  ; 2B168 montaria_de_cauda_a
    move.l  a0,$2(a6)                                   ; 2B16C manipulador
    lea.l   script_2BD70(pc),a0                         ; 2B170 script_2BD70
    move.l  a0,$28(a6)                                  ; 2B174 script
    move.w  #$f40c,$52(a6)                              ; 2B178
    move.b  #$23,$b(a6)                                 ; 2B17E paleta
    move.b  #$1,$24(a6)                                 ; 2B184 duracao_do_passo
    move.b  #$20,$70(a6)                                ; 2B18A energia
    move.b  #$10,$73(a6)                                ; 2B190 golpes_que_da
    move.b  #$30,$72(a6)                                ; 2B196 golpes_que_recebe
    jsr     aloca_paleta.l                              ; 2B19C Procura ou carrega a paleta +$0B numa das linhas do hardware.
    jsr     sub_0C174.l                                 ; 2B1A2
    move.w  (a7)+,d0                                    ; 2B1A8
    jmp     monta_cavaleiro.l                           ; 2B1AA

sub_2B1B0:
    move.l  a6,-(a7)                                    ; 2B1B0
    jsr     sub_0C18E.l                                 ; 2B1B2
    bcc.b   loc_2B22A                                   ; 2B1B8
    movea.l (a7),a5                                     ; 2B1BA
    lea.l   montaria_de_cauda_a(pc),a0                  ; 2B1BC montaria_de_cauda_a
    move.l  a0,$2(a6)                                   ; 2B1C0 manipulador
    lea.l   script_2BD70(pc),a0                         ; 2B1C4 script_2BD70
    move.l  a0,$28(a6)                                  ; 2B1C8 script
    move.w  #$f40c,$52(a6)                              ; 2B1CC
    move.b  #$23,$b(a6)                                 ; 2B1D2 paleta
    move.b  #$1,$24(a6)                                 ; 2B1D8 duracao_do_passo
    move.b  #$20,$70(a6)                                ; 2B1DE energia
    move.b  #$10,$73(a6)                                ; 2B1E4 golpes_que_da
    move.b  #$30,$72(a6)                                ; 2B1EA golpes_que_recebe
    move.w  $10(a5),$2c(a6)                             ; 2B1F0 x_base
    move.w  $14(a5),$30(a6)                             ; 2B1F6 z_base
    move.w  $18(a5),$34(a6)                             ; 2B1FC y_base
    move.b  $c(a5),$c(a6)                               ; 2B202 direcao(b7)/costas(b4)
    move.b  $65(a5),$65(a6)                             ; 2B208
    addq.b  #$1,$65(a6)                                 ; 2B20E
    move.w  #$690,$26(a6)                               ; 2B212 temporizador
    bsr.w   sub_2B9E8                                   ; 2B218
    jsr     aloca_paleta.l                              ; 2B21C Procura ou carrega a paleta +$0B numa das linhas do hardware.
    moveq   #$18,d0                                     ; 2B222
    jsr     monta_cavaleiro.l                           ; 2B224 Mostra o cavaleiro sobre a montaria.
loc_2B22A:
    movea.l (a7)+,a6                                    ; 2B22A
    rts                                                 ; 2B22C

* Manipulador de objeto.
montaria_de_cauda_a:
    tst.b   $ec9f.w                                     ; 2B22E magia_em_curso
    beq.b   loc_2B23A                                   ; 2B232
    jmp     sub_0A8A0.l                                 ; 2B234
loc_2B23A:
    tst.b   $64(a6)                                     ; 2B23A espera
    beq.b   loc_2B25C                                   ; 2B23E
    subq.b  #$1,$64(a6)                                 ; 2B240 espera
    move.b  $58(a6),d0                                  ; 2B244 colisao
    andi.b  #$c0,d0                                     ; 2B248
    bne.b   loc_2B25C                                   ; 2B24C
    cmpi.b  #$8,$64(a6)                                 ; 2B24E espera
    bcs.b   loc_2B25C                                   ; 2B254
    move.b  #$7,$64(a6)                                 ; 2B256 espera
loc_2B25C:
    bclr.b  #$2,$0.w(a6)                                ; 2B25C flags
    beq.b   loc_2B278                                   ; 2B262
    jmp     sub_0CBD2.l                                 ; 2B264
    bsr.w   sub_2B982                                   ; 2B26A
    move.b  $8b(a6),d0                                  ; 2B26E acoplado.paleta
    jsr     monta_cavaleiro.l                           ; 2B272 Mostra o cavaleiro sobre a montaria.
loc_2B278:
    jsr     restaura_posicao.l                          ; 2B278 Volta a posicao base antes do deslocamento do script.
    jsr     ia_sorteia_temperamento.l                   ; 2B27E A cada 128 quadros troca +$3D.
    addq.w  #$1,$26(a6)                                 ; 2B284 temporizador
    bclr.b  #$7,$d(a6)                                  ; 2B288
    tst.b   $79(a6)                                     ; 2B28E golpe_recebido
    beq.b   loc_2B2BA                                   ; 2B292
    tst.b   $7b(a6)                                     ; 2B294 vulnerabilidade
    bpl.b   loc_2B2A4                                   ; 2B298
    clr.b   $79(a6)                                     ; 2B29A golpe_recebido
    clr.b   $7a(a6)                                     ; 2B29E
    bra.b   loc_2B2BA                                   ; 2B2A2
loc_2B2A4:
    lea.l   tabela_de_reacoes_cauda_a(pc),a0            ; 2B2A4 tabela_de_reacoes_cauda_a
    moveq   #$0,d0                                      ; 2B2A8
    move.b  $79(a6),d0                                  ; 2B2AA golpe_recebido
    subq.w  #$1,d0                                      ; 2B2AE
    add.w   d0,d0                                       ; 2B2B0
    add.w   d0,d0                                       ; 2B2B2
    movea.l (a0,d0.w),a0                                ; 2B2B4
    jsr     (a0)                                        ; 2B2B8
loc_2B2BA:
    btst.b  #$3,$0.w(a6)                                ; 2B2BA flags
    bne.b   loc_2B2FE                                   ; 2B2C0
    cmpi.b  #$c,$22(a6)                                 ; 2B2C2 estado
    bne.b   loc_2B2CE                                   ; 2B2C8
    addq.w  #$8,$26(a6)                                 ; 2B2CA temporizador
loc_2B2CE:
    cmpi.b  #$d,$22(a6)                                 ; 2B2CE estado
    beq.b   loc_2B2FA                                   ; 2B2D4
    cmpi.b  #$e,$22(a6)                                 ; 2B2D6 estado
    beq.b   loc_2B2FE                                   ; 2B2DC
    cmpi.w  #$1500,$54(a6)                              ; 2B2DE altura_do_chao
    bcs.b   loc_2B2FE                                   ; 2B2E4
    cmpi.w  #$1400,$18(a6)                              ; 2B2E6 y
    bcs.b   loc_2B2FE                                   ; 2B2EC
    subq.w  #$1,$ed5a.w                                 ; 2B2EE inimigos_vivos
    moveq   #$2,d1                                      ; 2B2F2
    jsr     ia_perde_registro.l                         ; 2B2F4 Libera o registro e conta a derrota.
loc_2B2FA:
    bsr.w   sub_2BBCC                                   ; 2B2FA
loc_2B2FE:
    moveq   #$0,d6                                      ; 2B2FE
    moveq   #$0,d7                                      ; 2B300
    movea.w $38(a6),a4                                  ; 2B302 registro_de_ia
    lea.l   tabela_de_estados_cauda_a(pc),a0            ; 2B306 tabela_de_estados_cauda_a
    moveq   #$0,d0                                      ; 2B30A
    move.b  $22(a6),d0                                  ; 2B30C estado
    add.w   d0,d0                                       ; 2B310
    add.w   d0,d0                                       ; 2B312
    movea.l (a0,d0.w),a0                                ; 2B314
    jmp     (a0)                                        ; 2B318
loc_2B31A:
    move.b  #$0,$22(a6)                                 ; 2B31A estado
    lea.l   script_2BD70(pc),a0                         ; 2B320 script_2BD70
    move.l  a0,$28(a6)                                  ; 2B324 script
    clr.b   $23(a6)                                     ; 2B328 passo_do_script
    move.b  #$1,$24(a6)                                 ; 2B32C duracao_do_passo
    moveq   #$0,d0                                      ; 2B332
    move.w  d0,$40(a6)                                  ; 2B334 vel_x
    move.w  d0,$44(a6)                                  ; 2B338 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 2B33C vel_z
    move.w  d0,$4a(a6)                                  ; 2B340 alvo_vel_z

cauda_a_estado_00:
    tst.w   $74(a6)                                     ; 2B344 parametro_de_aparicao
    beq.b   loc_2B370                                   ; 2B348
    cmpi.w  #$1000,$74(a6)                              ; 2B34A parametro_de_aparicao
    bcs.b   loc_2B364                                   ; 2B350
    move.w  $74(a6),d0                                  ; 2B352 parametro_de_aparicao
    andi.w  #$f,d0                                      ; 2B356
    cmp.w   $ed5a.w,d0                                  ; 2B35A inimigos_vivos
    bcc.b   loc_2B36C                                   ; 2B35E
    bra.w   loc_2BBE8                                   ; 2B360
loc_2B364:
    subq.w  #$1,$74(a6)                                 ; 2B364 parametro_de_aparicao
    bra.w   loc_2BBE8                                   ; 2B368
loc_2B36C:
    clr.w   $74(a6)                                     ; 2B36C parametro_de_aparicao
loc_2B370:
    bsr.w   cauda_a_estado_25                           ; 2B370
    tst.w   d3                                          ; 2B374
    bpl.w   loc_2B916                                   ; 2B376
    tst.b   $1(a4)                                      ; 2B37A
    beq.w   loc_2BBE8                                   ; 2B37E
loc_2B382:
    move.b  #$1,$22(a6)                                 ; 2B382 estado
    clr.b   $23(a6)                                     ; 2B388 passo_do_script
    move.b  #$1,$24(a6)                                 ; 2B38C duracao_do_passo
    moveq   #$20,d0                                     ; 2B392
    move.w  d0,$42(a6)                                  ; 2B394 acel_x
    move.w  d0,$48(a6)                                  ; 2B398 acel_z

cauda_a_estado_01:
    bsr.w   cauda_a_estado_25                           ; 2B39C
    tst.w   d3                                          ; 2B3A0
    bpl.w   loc_2B916                                   ; 2B3A2
    cmpi.b  #$1,$24(a6)                                 ; 2B3A6 duracao_do_passo
    bne.w   loc_2BBE8                                   ; 2B3AC
    tst.b   $1(a4)                                      ; 2B3B0
    beq.w   loc_2B31A                                   ; 2B3B4
    move.b  $8(a6),d0                                   ; 2B3B8 numero_do_slot
    lea.l   $c000.w,a5                                  ; 2B3BC objetos
    move.w  #$ffd0,d7                                   ; 2B3C0
    cmp.b   $ed5c.w,d0                                  ; 2B3C4 vaga_p1_esquerda
    beq.w   loc_2B47C                                   ; 2B3C8
    move.w  #$30,d7                                     ; 2B3CC
    cmp.b   $ed5d.w,d0                                  ; 2B3D0 vaga_p1_direita
    beq.w   loc_2B47C                                   ; 2B3D4
    lea.l   $c200.w,a5                                  ; 2B3D8 objeto_jogador2
    move.w  #$ffd0,d7                                   ; 2B3DC
    cmp.b   $ed5e.w,d0                                  ; 2B3E0 vaga_p2_esquerda
    beq.w   loc_2B47C                                   ; 2B3E4
    move.w  #$30,d7                                     ; 2B3E8
    cmp.b   $ed5f.w,d0                                  ; 2B3EC vaga_p2_direita
    beq.w   loc_2B47C                                   ; 2B3F0
    moveq   #$0,d7                                      ; 2B3F4
    move.w  #$2,d0                                      ; 2B3F6
    move.w  #$6,d3                                      ; 2B3FA
    lea.l   $ed5c.w,a0                                  ; 2B3FE vaga_p1_esquerda
    lea.l   $c200.w,a3                                  ; 2B402 objeto_jogador2
    lea.l   $c000.w,a5                                  ; 2B406 objetos
    cmpi.b  #$2,$1(a4)                                  ; 2B40A
    beq.b   loc_2B426                                   ; 2B410
    move.w  #$6,d0                                      ; 2B412
    move.w  #$2,d3                                      ; 2B416
    lea.l   $ed5e.w,a0                                  ; 2B41A vaga_p2_esquerda
    lea.l   $c000.w,a3                                  ; 2B41E objetos
    lea.l   $c200.w,a5                                  ; 2B422 objeto_jogador2
loc_2B426:
    tst.w   (a4,d0.w)                                   ; 2B426
    bmi.b   loc_2B434                                   ; 2B42A
    tst.b   (a0)+                                       ; 2B42C
    beq.b   loc_2B47C                                   ; 2B42E
    tst.b   (a0)+                                       ; 2B430
    beq.b   loc_2B47C                                   ; 2B432
loc_2B434:
    movea.l a3,a5                                       ; 2B434
    move.w  $2c(a5),d1                                  ; 2B436
    sub.w   $2c(a6),d1                                  ; 2B43A x_base
    move.w  $30(a5),d2                                  ; 2B43E
    sub.w   $30(a6),d2                                  ; 2B442 z_base
    move.l  (a4,d3.w),d0                                ; 2B446
    lea.l   loc_2BC48(pc),a1                            ; 2B44A
    moveq   #$0,d3                                      ; 2B44E
    move.b  $3d(a6),d3                                  ; 2B450 temperamento
    add.w   d3,d3                                       ; 2B454
    add.b   $8(a6),d3                                   ; 2B456 numero_do_slot
    andi.w  #$e,d3                                      ; 2B45A
    move.w  (a1,d3.w),d3                                ; 2B45E
    sub.l   d0,d3                                       ; 2B462
    bcs.b   loc_2B4D0                                   ; 2B464
    neg.w   d1                                          ; 2B466
    neg.w   d2                                          ; 2B468
    cmpi.w  #$200,d3                                    ; 2B46A
    bcc.b   loc_2B4D0                                   ; 2B46E
    clr.w   $44(a6)                                     ; 2B470 alvo_vel_x
    clr.w   $4a(a6)                                     ; 2B474 alvo_vel_z
    bra.w   loc_2B570                                   ; 2B478
loc_2B47C:
    move.w  $2c(a5),d1                                  ; 2B47C
    add.w   d7,d1                                       ; 2B480
    sub.w   $2c(a6),d1                                  ; 2B482 x_base
    move.w  $30(a5),d2                                  ; 2B486
    sub.w   $30(a6),d2                                  ; 2B48A z_base
    move.w  d2,d3                                       ; 2B48E
    bpl.b   loc_2B494                                   ; 2B490
    neg.w   d3                                          ; 2B492
loc_2B494:
    cmpi.w  #$3,d3                                      ; 2B494
    bcc.b   loc_2B4D0                                   ; 2B498
    tst.w   d7                                          ; 2B49A
    beq.b   loc_2B4D0                                   ; 2B49C
    bpl.b   loc_2B4A6                                   ; 2B49E
    move.w  d1,d3                                       ; 2B4A0
    bmi.b   loc_2B4D0                                   ; 2B4A2
    bra.b   loc_2B4AC                                   ; 2B4A4
loc_2B4A6:
    move.w  d1,d3                                       ; 2B4A6
    bpl.b   loc_2B4D0                                   ; 2B4A8
    neg.w   d3                                          ; 2B4AA
loc_2B4AC:
    cmpi.w  #$50,d3                                     ; 2B4AC
    bcs.b   loc_2B4D0                                   ; 2B4B0
    tst.b   $64(a6)                                     ; 2B4B2 espera
    bne.b   loc_2B4D0                                   ; 2B4B6
    move.w  $ed32.w,d4                                  ; 2B4B8 camera_x
    addi.w  #$a0,d4                                     ; 2B4BC
    sub.w   $2c(a6),d4                                  ; 2B4C0 x_base
    bpl.b   loc_2B4C8                                   ; 2B4C4
    neg.w   d4                                          ; 2B4C6
loc_2B4C8:
    cmpi.w  #$80,d4                                     ; 2B4C8
    bcs.w   loc_2B64C                                   ; 2B4CC
loc_2B4D0:
    moveq   #$0,d6                                      ; 2B4D0
    tst.w   d7                                          ; 2B4D2
    bmi.b   loc_2B4DC                                   ; 2B4D4
    bne.b   loc_2B4E8                                   ; 2B4D6
    tst.w   d1                                          ; 2B4D8
    bpl.b   loc_2B4E8                                   ; 2B4DA
loc_2B4DC:
    bsr.b   sub_2B4F8                                   ; 2B4DC
    tst.w   d0                                          ; 2B4DE
    bmi.w   loc_2B636                                   ; 2B4E0
    bra.w   loc_2B570                                   ; 2B4E4
loc_2B4E8:
    neg.w   d1                                          ; 2B4E8
    bsr.b   sub_2B4F8                                   ; 2B4EA
    tst.w   d0                                          ; 2B4EC
    bmi.w   loc_2B636                                   ; 2B4EE
    neg.w   $44(a6)                                     ; 2B4F2 alvo_vel_x
    bra.b   loc_2B570                                   ; 2B4F6

sub_2B4F8:
    tst.w   d1                                          ; 2B4F8
    bpl.b   sub_2B53E                                   ; 2B4FA
    tst.b   $64(a6)                                     ; 2B4FC espera
    beq.b   loc_2B50C                                   ; 2B500
    bsr.w   sub_2B53E                                   ; 2B502
    neg.w   $44(a6)                                     ; 2B506 alvo_vel_x
    rts                                                 ; 2B50A
loc_2B50C:
    neg.w   d1                                          ; 2B50C
    cmpi.w  #$10,d1                                     ; 2B50E
    bcc.b   loc_2B51E                                   ; 2B512
    tst.w   d2                                          ; 2B514
    beq.b   sub_2B53E                                   ; 2B516
    bset.b  #$1,d6                                      ; 2B518
    bra.b   loc_2B542                                   ; 2B51C
loc_2B51E:
    bset.b  #$1,d6                                      ; 2B51E
    move.w  d2,d3                                       ; 2B522
    bpl.b   loc_2B528                                   ; 2B524
    neg.w   d3                                          ; 2B526
loc_2B528:
    cmpi.w  #$10,d3                                     ; 2B528
    bcs.b   loc_2B53A                                   ; 2B52C
    tst.b   d7                                          ; 2B52E
    beq.b   loc_2B552                                   ; 2B530
    cmpi.w  #$50,d1                                     ; 2B532
    bcc.b   loc_2B56C                                   ; 2B536
    bra.b   loc_2B552                                   ; 2B538
loc_2B53A:
    neg.w   d2                                          ; 2B53A
    bra.b   loc_2B546                                   ; 2B53C

sub_2B53E:
    bset.b  #$0,d6                                      ; 2B53E
loc_2B542:
    tst.w   d2                                          ; 2B542
    beq.b   loc_2B552                                   ; 2B544
loc_2B546:
    bpl.b   loc_2B54E                                   ; 2B546
    bset.b  #$2,d6                                      ; 2B548
    bra.b   loc_2B552                                   ; 2B54C
loc_2B54E:
    bset.b  #$3,d6                                      ; 2B54E
loc_2B552:
    lea.l   loc_2BC6C(pc),a0                            ; 2B552
    andi.w  #$f,d6                                      ; 2B556
    add.w   d6,d6                                       ; 2B55A
    add.w   d6,d6                                       ; 2B55C
    adda.w  d6,a0                                       ; 2B55E
    move.w  (a0)+,$44(a6)                               ; 2B560 alvo_vel_x
    move.w  (a0)+,$4a(a6)                               ; 2B564 alvo_vel_z
    moveq   #$0,d0                                      ; 2B568
    rts                                                 ; 2B56A
loc_2B56C:
    moveq   #-$1,d0                                     ; 2B56C
    rts                                                 ; 2B56E
loc_2B570:
    move.b  $58(a6),d0                                  ; 2B570 colisao
    andi.w  #$c0,d0                                     ; 2B574
    beq.b   loc_2B594                                   ; 2B578
    move.w  $40(a6),d1                                  ; 2B57A vel_x
    btst.b  #$6,d0                                      ; 2B57E
    bne.b   loc_2B586                                   ; 2B582
    neg.w   d1                                          ; 2B584
loc_2B586:
    tst.w   d1                                          ; 2B586
    bmi.b   loc_2B594                                   ; 2B588
    cmpi.w  #$41,$66(a6)                                ; 2B58A altura_do_degrau
    bcs.w   loc_2B75A                                   ; 2B590
loc_2B594:
    moveq   #$0,d1                                      ; 2B594
    move.w  $2c(a5),d0                                  ; 2B596
    sub.w   $2c(a6),d0                                  ; 2B59A x_base
    beq.b   loc_2B5C2                                   ; 2B59E
    tst.w   d0                                          ; 2B5A0
    bpl.b   loc_2B5B4                                   ; 2B5A2
    bset.b  #$7,$c(a6)                                  ; 2B5A4 direcao(b7)/costas(b4)
    tst.w   $44(a6)                                     ; 2B5AA alvo_vel_x
    bmi.b   loc_2B5C2                                   ; 2B5AE
    moveq   #$1,d1                                      ; 2B5B0
    bra.b   loc_2B5C2                                   ; 2B5B2
loc_2B5B4:
    bclr.b  #$7,$c(a6)                                  ; 2B5B4 direcao(b7)/costas(b4)
    tst.w   $44(a6)                                     ; 2B5BA alvo_vel_x
    bpl.b   loc_2B5C2                                   ; 2B5BE
    moveq   #$1,d1                                      ; 2B5C0
loc_2B5C2:
    bset.b  #$4,$c(a6)                                  ; 2B5C2 direcao(b7)/costas(b4)
    move.w  $30(a5),d0                                  ; 2B5C8
    addq.w  #$4,d0                                      ; 2B5CC
    sub.w   $30(a6),d0                                  ; 2B5CE z_base
    bpl.b   loc_2B5DA                                   ; 2B5D2
    bclr.b  #$4,$c(a6)                                  ; 2B5D4 direcao(b7)/costas(b4)
loc_2B5DA:
    btst.b  #$4,$c(a6)                                  ; 2B5DA direcao(b7)/costas(b4)
    beq.b   loc_2B5F6                                   ; 2B5E0
    lea.l   script_2BD8A(pc),a0                         ; 2B5E2 script_2BD8A
    tst.w   $4a(a6)                                     ; 2B5E6 alvo_vel_z
    bmi.b   loc_2B5F0                                   ; 2B5EA
    tst.w   d1                                          ; 2B5EC
    beq.b   loc_2B608                                   ; 2B5EE
loc_2B5F0:
    lea.l   script_2BDD4(pc),a0                         ; 2B5F0 script_2BDD4
    bra.b   loc_2B608                                   ; 2B5F4
loc_2B5F6:
    lea.l   script_2BE5A(pc),a0                         ; 2B5F6 script_2BE5A
    tst.w   $4a(a6)                                     ; 2B5FA alvo_vel_z
    bpl.b   loc_2B604                                   ; 2B5FE
    tst.w   d1                                          ; 2B600
    beq.b   loc_2B608                                   ; 2B602
loc_2B604:
    lea.l   script_2BEA4(pc),a0                         ; 2B604 script_2BEA4
loc_2B608:
    cmp.b   $25(a6),d1                                  ; 2B608
    beq.b   loc_2B616                                   ; 2B60C
    neg.b   $23(a6)                                     ; 2B60E passo_do_script
    addq.b  #$3,$23(a6)                                 ; 2B612 passo_do_script
loc_2B616:
    move.b  d1,$25(a6)                                  ; 2B616
    move.l  a0,$28(a6)                                  ; 2B61A script
    tst.w   $44(a6)                                     ; 2B61E alvo_vel_x
    bne.w   loc_2BBE8                                   ; 2B622
    tst.w   $4a(a6)                                     ; 2B626 alvo_vel_z
    bne.w   loc_2BBE8                                   ; 2B62A
    addq.b  #$1,$24(a6)                                 ; 2B62E duracao_do_passo
    bra.w   loc_2BBE8                                   ; 2B632
loc_2B636:
    clr.b   $3c(a6)                                     ; 2B636
    move.w  #$20,d0                                     ; 2B63A
    neg.w   d7                                          ; 2B63E
    move.w  #$300,$44(a6)                               ; 2B640 alvo_vel_x
    lea.l   script_2BF2A(pc),a0                         ; 2B646 script_2BF2A
    bra.b   loc_2B660                                   ; 2B64A
loc_2B64C:
    move.b  #$1,$3c(a6)                                 ; 2B64C
    move.w  #$ffa0,d0                                   ; 2B652
    move.w  #$400,$44(a6)                               ; 2B656 alvo_vel_x
    lea.l   script_2BF74(pc),a0                         ; 2B65C script_2BF74
loc_2B660:
    move.l  a0,$28(a6)                                  ; 2B660 script
    bclr.b  #$7,$c(a6)                                  ; 2B664 direcao(b7)/costas(b4)
    move.w  #$80,$42(a6)                                ; 2B66A acel_x
    tst.w   d7                                          ; 2B670
    bmi.b   loc_2B680                                   ; 2B672
    bset.b  #$7,$c(a6)                                  ; 2B674 direcao(b7)/costas(b4)
    neg.w   $44(a6)                                     ; 2B67A alvo_vel_x
    neg.w   d0                                          ; 2B67E
loc_2B680:
    add.w   $2c(a5),d0                                  ; 2B680
    move.w  d0,$3a(a6)                                  ; 2B684
    move.b  #$2,$22(a6)                                 ; 2B688 estado
    moveq   #$0,d0                                      ; 2B68E
    move.w  d0,$46(a6)                                  ; 2B690 vel_z
    move.w  d0,$4a(a6)                                  ; 2B694 alvo_vel_z
    move.b  d0,$23(a6)                                  ; 2B698 passo_do_script
    move.b  #$1,$24(a6)                                 ; 2B69C duracao_do_passo

cauda_a_estado_02:
    move.w  $3a(a6),d0                                  ; 2B6A2
    sub.w   $2c(a6),d0                                  ; 2B6A6 x_base
    tst.w   $44(a6)                                     ; 2B6AA alvo_vel_x
    bmi.b   loc_2B6B6                                   ; 2B6AE
    tst.w   d0                                          ; 2B6B0
    bpl.b   loc_2B6BA                                   ; 2B6B2
    bra.b   loc_2B6DA                                   ; 2B6B4
loc_2B6B6:
    tst.w   d0                                          ; 2B6B6
    bpl.b   loc_2B6DA                                   ; 2B6B8
loc_2B6BA:
    move.b  $58(a6),d0                                  ; 2B6BA colisao
    andi.w  #$c0,d0                                     ; 2B6BE
    beq.w   loc_2BBE8                                   ; 2B6C2
    cmpi.w  #$41,$66(a6)                                ; 2B6C6 altura_do_degrau
    bcs.w   loc_2B75A                                   ; 2B6CC
    move.b  #$1e,$64(a6)                                ; 2B6D0 espera
    bra.w   loc_2B382                                   ; 2B6D6
loc_2B6DA:
    tst.b   $3c(a6)                                     ; 2B6DA
    bne.b   loc_2B6E4                                   ; 2B6DE
    bra.w   loc_2B382                                   ; 2B6E0
loc_2B6E4:
    move.b  #$3,$22(a6)                                 ; 2B6E4 estado
    move.w  #$fd00,$4c(a6)                              ; 2B6EA vel_y
    clr.b   $23(a6)                                     ; 2B6F0 passo_do_script
    move.b  #$1,$24(a6)                                 ; 2B6F4 duracao_do_passo
    lea.l   script_2C0D4(pc),a0                         ; 2B6FA script_2C0D4
    move.l  a0,$28(a6)                                  ; 2B6FE script
    bclr.b  #$4,$58(a6)                                 ; 2B702 colisao
    clr.b   $25(a6)                                     ; 2B708

cauda_a_estado_03:
    btst.b  #$4,$58(a6)                                 ; 2B70C colisao
    bne.b   loc_2B73C                                   ; 2B712
    tst.b   $25(a6)                                     ; 2B714
    bne.b   loc_2B734                                   ; 2B718
    move.b  $58(a6),d0                                  ; 2B71A colisao
    andi.w  #$c0,d0                                     ; 2B71E
    bne.b   loc_2B734                                   ; 2B722
    moveq   #$1,d5                                      ; 2B724
    move.l  a5,-(a7)                                    ; 2B726
    moveq   #$0,d0                                      ; 2B728
    movea.l (a7)+,a5                                    ; 2B72A
    tst.b   d0                                          ; 2B72C
    beq.w   loc_2BBE8                                   ; 2B72E
    bra.b   loc_2B73C                                   ; 2B732
loc_2B734:
    clr.w   $40(a6)                                     ; 2B734 vel_x
    clr.w   $44(a6)                                     ; 2B738 alvo_vel_x
loc_2B73C:
    move.b  #$80,d6                                     ; 2B73C
    moveq   #$0,d7                                      ; 2B740
    tst.w   $44(a6)                                     ; 2B742 alvo_vel_x
    bmi.w   loc_2B382                                   ; 2B746
    move.b  #$40,d6                                     ; 2B74A
    bra.w   loc_2B382                                   ; 2B74E
    move.b  #$5,$22(a6)                                 ; 2B752 estado
    bra.b   loc_2B760                                   ; 2B758
loc_2B75A:
    move.b  #$4,$22(a6)                                 ; 2B75A estado
loc_2B760:
    lea.l   script_2C0FE(pc),a0                         ; 2B760 script_2C0FE
    move.l  a0,$28(a6)                                  ; 2B764 script
    move.b  #$7,$24(a6)                                 ; 2B768 duracao_do_passo
    moveq   #$0,d0                                      ; 2B76E
    move.b  d0,$23(a6)                                  ; 2B770 passo_do_script
    move.w  d0,$40(a6)                                  ; 2B774 vel_x
    move.w  d0,$42(a6)                                  ; 2B778 acel_x
    move.w  d0,$44(a6)                                  ; 2B77C alvo_vel_x
    move.w  d0,$46(a6)                                  ; 2B780 vel_z
    move.w  d0,$4a(a6)                                  ; 2B784 alvo_vel_z
    move.w  #$10,$42(a6)                                ; 2B788 acel_x
    bclr.b  #$4,$58(a6)                                 ; 2B78E colisao

cauda_a_estado_04:
    cmpi.b  #$1,$23(a6)                                 ; 2B794 passo_do_script
    bcs.w   loc_2BBE8                                   ; 2B79A
    bne.b   loc_2B7C4                                   ; 2B79E
    cmpi.b  #$1,$24(a6)                                 ; 2B7A0 duracao_do_passo
    bne.w   loc_2BBE8                                   ; 2B7A6
    move.w  #$fa00,d0                                   ; 2B7AA
    cmpi.b  #$4,$22(a6)                                 ; 2B7AE estado
    beq.b   loc_2B7BA                                   ; 2B7B4
    move.w  #$f800,d0                                   ; 2B7B6
loc_2B7BA:
    move.w  d0,$4c(a6)                                  ; 2B7BA vel_y
    bclr.b  #$4,$58(a6)                                 ; 2B7BE colisao
loc_2B7C4:
    btst.b  #$4,$58(a6)                                 ; 2B7C4 colisao
    bne.b   loc_2B7FA                                   ; 2B7CA
    move.b  #$ff,$24(a6)                                ; 2B7CC duracao_do_passo
    move.b  #$2,$23(a6)                                 ; 2B7D2 passo_do_script
    tst.b   $4c(a6)                                     ; 2B7D8 vel_y
    bmi.b   loc_2B7E4                                   ; 2B7DC
    move.b  #$3,$23(a6)                                 ; 2B7DE passo_do_script
loc_2B7E4:
    move.w  #$ff00,d1                                   ; 2B7E4
    btst.b  #$7,$c(a6)                                  ; 2B7E8 direcao(b7)/costas(b4)
    bne.b   loc_2B7F2                                   ; 2B7EE
    neg.w   d1                                          ; 2B7F0
loc_2B7F2:
    move.w  d1,$44(a6)                                  ; 2B7F2 alvo_vel_x
    bra.w   loc_2BBE8                                   ; 2B7F6
loc_2B7FA:
    cmpi.b  #$4,$23(a6)                                 ; 2B7FA passo_do_script
    beq.b   loc_2B82A                                   ; 2B800
    move.b  #$4,$22(a6)                                 ; 2B802 estado
    lea.l   script_2C0FE(pc),a0                         ; 2B808 script_2C0FE
    move.l  a0,$28(a6)                                  ; 2B80C script
    move.b  #$4,$23(a6)                                 ; 2B810 passo_do_script
    move.b  #$7,$24(a6)                                 ; 2B816 duracao_do_passo
    moveq   #$0,d0                                      ; 2B81C
    move.w  d0,$40(a6)                                  ; 2B81E vel_x
    move.w  d0,$42(a6)                                  ; 2B822 acel_x
    move.w  d0,$44(a6)                                  ; 2B826 alvo_vel_x
loc_2B82A:
    cmpi.b  #$1,$24(a6)                                 ; 2B82A duracao_do_passo
    beq.w   loc_2B31A                                   ; 2B830
    bra.w   loc_2BBE8                                   ; 2B834
loc_2B838:
    move.b  #$18,$22(a6)                                ; 2B838 estado
    lea.l   script_2C158(pc),a0                         ; 2B83E script_2C158
    move.l  a0,$28(a6)                                  ; 2B842 script
    move.b  #$7,$24(a6)                                 ; 2B846 duracao_do_passo
    moveq   #$0,d0                                      ; 2B84C
    move.b  d0,$23(a6)                                  ; 2B84E passo_do_script
    move.w  d0,$40(a6)                                  ; 2B852 vel_x
    move.w  d0,$42(a6)                                  ; 2B856 acel_x
    move.w  d0,$44(a6)                                  ; 2B85A alvo_vel_x
    move.w  d0,$46(a6)                                  ; 2B85E vel_z
    move.w  d0,$4a(a6)                                  ; 2B862 alvo_vel_z
    move.w  #$10,$42(a6)                                ; 2B866 acel_x
    bclr.b  #$4,$58(a6)                                 ; 2B86C colisao

cauda_a_estado_24:
    cmpi.b  #$1,$23(a6)                                 ; 2B872 passo_do_script
    bcs.w   loc_2BBE8                                   ; 2B878
    bne.b   loc_2B894                                   ; 2B87C
    cmpi.b  #$1,$24(a6)                                 ; 2B87E duracao_do_passo
    bne.w   loc_2BBE8                                   ; 2B884
    move.w  #$fa00,$4c(a6)                              ; 2B888 vel_y
    bclr.b  #$4,$58(a6)                                 ; 2B88E colisao
loc_2B894:
    btst.b  #$4,$58(a6)                                 ; 2B894 colisao
    bne.b   loc_2B8CA                                   ; 2B89A
    move.b  #$ff,$24(a6)                                ; 2B89C duracao_do_passo
    move.b  #$2,$23(a6)                                 ; 2B8A2 passo_do_script
    tst.b   $4c(a6)                                     ; 2B8A8 vel_y
    bmi.b   loc_2B8B4                                   ; 2B8AC
    move.b  #$3,$23(a6)                                 ; 2B8AE passo_do_script
loc_2B8B4:
    move.w  #$ff00,d1                                   ; 2B8B4
    btst.b  #$7,$c(a6)                                  ; 2B8B8 direcao(b7)/costas(b4)
    bne.b   loc_2B8C2                                   ; 2B8BE
    neg.w   d1                                          ; 2B8C0
loc_2B8C2:
    move.w  d1,$44(a6)                                  ; 2B8C2 alvo_vel_x
    bra.w   loc_2BBE8                                   ; 2B8C6
loc_2B8CA:
    cmpi.b  #$4,$23(a6)                                 ; 2B8CA passo_do_script
    beq.b   loc_2B8EC                                   ; 2B8D0
    move.b  #$4,$23(a6)                                 ; 2B8D2 passo_do_script
    move.b  #$7,$24(a6)                                 ; 2B8D8 duracao_do_passo
    moveq   #$0,d0                                      ; 2B8DE
    move.w  d0,$40(a6)                                  ; 2B8E0 vel_x
    move.w  d0,$42(a6)                                  ; 2B8E4 acel_x
    move.w  d0,$44(a6)                                  ; 2B8E8 alvo_vel_x
loc_2B8EC:
    cmpi.b  #$1,$24(a6)                                 ; 2B8EC duracao_do_passo
    beq.w   loc_2BAFA                                   ; 2B8F2
    bra.w   loc_2BBE8                                   ; 2B8F6

cauda_a_estado_25:
    move.w  $ec2a.w,d0                                  ; 2B8FA contador_de_quadros
    andi.w  #$7,d0                                      ; 2B8FE
    cmp.b   $f(a6),d0                                   ; 2B902 fase_de_decisao
    beq.b   loc_2B90C                                   ; 2B906
    moveq   #-$1,d3                                     ; 2B908
    rts                                                 ; 2B90A
loc_2B90C:
    lea.l   tabela_de_alcance_dos_golpes_cauda_a(pc),a1 ; 2B90C tabela_de_alcance_dos_golpes_cauda_a
    jmp     ia_escolhe_ataque.l                         ; 2B910
loc_2B916:
    lea.l   tabela_de_golpes_cauda_a(pc),a0             ; 2B916 tabela_de_golpes_cauda_a
    add.w   d3,d3                                       ; 2B91A
    add.w   d3,d3                                       ; 2B91C
    movea.l (a0,d3.w),a0                                ; 2B91E
    jmp     (a0)                                        ; 2B922

cauda_a_estado_40:
    move.b  #$f,$22(a6)                                 ; 2B924 estado
    lea.l   cauda_a_estado_33(pc),a0                    ; 2B92A script_2BFFA
    move.l  a0,$28(a6)                                  ; 2B92E script
    move.b  #$1,$24(a6)                                 ; 2B932 duracao_do_passo
    moveq   #$0,d0                                      ; 2B938
    move.b  d0,$23(a6)                                  ; 2B93A passo_do_script
    move.w  d0,$40(a6)                                  ; 2B93E vel_x
    move.w  d0,$42(a6)                                  ; 2B942 acel_x
    move.w  d0,$44(a6)                                  ; 2B946 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 2B94A vel_z
    move.w  d0,$48(a6)                                  ; 2B94E acel_z
    move.w  d0,$4a(a6)                                  ; 2B952 alvo_vel_z
    moveq   #-$5e,d0                                    ; 2B956
    jsr     toca_som.l                                  ; 2B958 Poe o comando D0 na fila $EC40.

cauda_a_estado_15:
    tst.b   $23(a6)                                     ; 2B95E passo_do_script
    bne.w   loc_2BBE8                                   ; 2B962
    cmpi.b  #$2,$24(a6)                                 ; 2B966 duracao_do_passo
    bcs.w   loc_2BBE8                                   ; 2B96C
    beq.w   loc_2B31A                                   ; 2B970
    bsr.w   cauda_a_estado_25                           ; 2B974
    tst.w   d3                                          ; 2B978
    bpl.w   loc_2B916                                   ; 2B97A
    bra.w   loc_2BBE8                                   ; 2B97E

sub_2B982:
    move.b  #$b,$22(a6)                                 ; 2B982 estado
    lea.l   script_2C20A(pc),a0                         ; 2B988 script_2C20A
    clr.b   $79(a6)                                     ; 2B98C golpe_recebido
    move.l  a0,$28(a6)                                  ; 2B990 script
    clr.b   $23(a6)                                     ; 2B994 passo_do_script
    move.b  #$1,$24(a6)                                 ; 2B998 duracao_do_passo
    moveq   #$0,d0                                      ; 2B99E
    move.b  d0,$7b(a6)                                  ; 2B9A0 vulnerabilidade
    move.w  d0,$40(a6)                                  ; 2B9A4 vel_x
    move.w  d0,$44(a6)                                  ; 2B9A8 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 2B9AC vel_z
    move.w  d0,$4a(a6)                                  ; 2B9B0 alvo_vel_z
    bra.b   sub_2B9CC                                   ; 2B9B4

cauda_a_estado_11:
    tst.b   $23(a6)                                     ; 2B9B6 passo_do_script
    bne.w   loc_2BBE8                                   ; 2B9BA
    cmpi.b  #$2,$24(a6)                                 ; 2B9BE duracao_do_passo
    bne.w   loc_2BBE8                                   ; 2B9C4
    bra.w   loc_2B31A                                   ; 2B9C8

sub_2B9CC:
    lea.l   $e500.w,a0                                  ; 2B9CC montarias_livres
    moveq   #$f,d0                                      ; 2B9D0
    move.b  $8(a6),d1                                   ; 2B9D2 numero_do_slot
loc_2B9D6:
    cmp.b   (a0),d1                                     ; 2B9D6
    beq.b   loc_2B9E4                                   ; 2B9D8
    addq.l  #$2,a0                                      ; 2B9DA
    dbra    d0,loc_2B9D6                                ; 2B9DC
    bra.w   cauda_a_estado_13                           ; 2B9E0
loc_2B9E4:
    clr.w   (a0)                                        ; 2B9E4
    rts                                                 ; 2B9E6

sub_2B9E8:
    moveq   #-$6b,d0                                    ; 2B9E8
    move.b  #$6,$22(a6)                                 ; 2B9EA estado
    lea.l   script_2C1A0(pc),a0                         ; 2B9F0 script_2C1A0
    move.b  #$ff,$7b(a6)                                ; 2B9F4 vulnerabilidade
    clr.b   $79(a6)                                     ; 2B9FA golpe_recebido
    move.l  a0,$28(a6)                                  ; 2B9FE script
    jsr     toca_som.l                                  ; 2BA02 Poe o comando D0 na fila $EC40.
    clr.b   $23(a6)                                     ; 2BA08 passo_do_script
    move.b  #$1,$24(a6)                                 ; 2BA0C duracao_do_passo
    moveq   #$0,d0                                      ; 2BA12
    move.w  d0,$40(a6)                                  ; 2BA14 vel_x
    move.w  d0,$44(a6)                                  ; 2BA18 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 2BA1C vel_z
    move.w  d0,$4a(a6)                                  ; 2BA20 alvo_vel_z
    rts                                                 ; 2BA24

cauda_a_estado_26:
    bsr.b   sub_2B9E8                                   ; 2BA26
    move.l  a6,-(a7)                                    ; 2BA28
    jsr     sub_0C18E.l                                 ; 2BA2A
    bcc.b   loc_2BA76                                   ; 2BA30
    movea.l (a7),a5                                     ; 2BA32
    move.w  $10(a5),$2c(a6)                             ; 2BA34 x_base
    move.w  $14(a5),$30(a6)                             ; 2BA3A z_base
    move.w  $18(a5),$34(a6)                             ; 2BA40 y_base
    move.b  $c(a5),$c(a6)                               ; 2BA46 direcao(b7)/costas(b4)
    move.b  $f0(a5),$70(a6)                             ; 2BA4C energia
    move.b  $7a(a5),$7a(a6)                             ; 2BA52
    move.b  $5b(a5),$5b(a6)                             ; 2BA58
    moveq   #$0,d0                                      ; 2BA5E
    move.b  $bf(a5),d0                                  ; 2BA60
    move.b  d0,$3f(a6)                                  ; 2BA64 variante
    add.w   d0,d0                                       ; 2BA68
    add.w   d0,d0                                       ; 2BA6A
    lea.l   tabela_2BC58(pc),a0                         ; 2BA6C tabela_2BC58
    movea.l (a0,d0.w),a0                                ; 2BA70
    jsr     (a0)                                        ; 2BA74
loc_2BA76:
    movea.l (a7)+,a6                                    ; 2BA76
    rts                                                 ; 2BA78

cauda_a_estado_06:
    tst.b   $23(a6)                                     ; 2BA7A passo_do_script
    bne.w   loc_2BBE8                                   ; 2BA7E
    cmpi.b  #$2,$24(a6)                                 ; 2BA82 duracao_do_passo
    bne.w   loc_2BBE8                                   ; 2BA88

cauda_a_estado_32:
    cmpi.w  #$654,$26(a6)                               ; 2BA8C temporizador
    bcs.b   loc_2BA9A                                   ; 2BA92
    move.w  #$654,$26(a6)                               ; 2BA94 temporizador
loc_2BA9A:
    bset.b  #$2,$80(a6)                                 ; 2BA9A objeto_acoplado
    move.b  #$c,$22(a6)                                 ; 2BAA0 estado
    lea.l   script_2C244(pc),a0                         ; 2BAA6 script_2C244
    move.l  a0,$28(a6)                                  ; 2BAAA script
    clr.b   $23(a6)                                     ; 2BAAE passo_do_script
    move.b  #$1,$24(a6)                                 ; 2BAB2 duracao_do_passo
    subq.w  #$1,$ed5a.w                                 ; 2BAB8 inimigos_vivos
    lea.l   $e500.w,a0                                  ; 2BABC montarias_livres
    moveq   #$f,d0                                      ; 2BAC0
loc_2BAC2:
    tst.b   (a0)                                        ; 2BAC2
    beq.b   loc_2BAD0                                   ; 2BAC4
    addq.l  #$2,a0                                      ; 2BAC6
    dbra    d0,loc_2BAC2                                ; 2BAC8
    bra.w   cauda_a_estado_12                           ; 2BACC
loc_2BAD0:
    move.b  $8(a6),(a0)+                                ; 2BAD0 numero_do_slot
    clr.b   (a0)                                        ; 2BAD4

cauda_a_estado_12:
    cmpi.b  #$3,$65(a6)                                 ; 2BAD6
    bcc.b   loc_2BAF6                                   ; 2BADC
    cmpi.w  #$708,$26(a6)                               ; 2BADE temporizador
    bcc.b   loc_2BAF6                                   ; 2BAE4
    moveq   #$1,d7                                      ; 2BAE6
    jsr     sub_0C9BC.l                                 ; 2BAE8
    bcs.w   sub_2B9CC                                   ; 2BAEE
    bra.w   loc_2BBE8                                   ; 2BAF2
loc_2BAF6:
    bsr.w   sub_2B9CC                                   ; 2BAF6
loc_2BAFA:
    move.b  #$d,$22(a6)                                 ; 2BAFA estado
    clr.b   $23(a6)                                     ; 2BB00 passo_do_script
    move.b  #$1,$24(a6)                                 ; 2BB04 duracao_do_passo
    move.w  #$80,$42(a6)                                ; 2BB0A acel_x
    move.w  #$80,$48(a6)                                ; 2BB10 acel_z

cauda_a_estado_13:
    move.w  $14(a6),d6                                  ; 2BB16 z
    tst.b   $5c(a6)                                     ; 2BB1A
    bmi.b   loc_2BB26                                   ; 2BB1E
    jsr     sub_0C0DA.l                                 ; 2BB20
loc_2BB26:
    moveq   #$8,d0                                      ; 2BB26
    sub.w   $14(a6),d6                                  ; 2BB28 z
    bcc.b   loc_2BB32                                   ; 2BB2C
    neg.w   d6                                          ; 2BB2E
    moveq   #$4,d0                                      ; 2BB30
loc_2BB32:
    cmpi.w  #$8,d6                                      ; 2BB32
    bcc.b   loc_2BB3A                                   ; 2BB36
    moveq   #$0,d0                                      ; 2BB38
loc_2BB3A:
    bset.b  #$1,d0                                      ; 2BB3A
    move.w  $ed32.w,d6                                  ; 2BB3E camera_x
    cmpi.w  #$1200,d6                                   ; 2BB42
    bcs.b   loc_2BB58                                   ; 2BB46
    cmpi.w  #$12c0,d6                                   ; 2BB48
    bcc.b   loc_2BB60                                   ; 2BB4C
    addi.w  #$a0,d6                                     ; 2BB4E
    sub.w   $10(a6),d6                                  ; 2BB52 x
    bcc.b   loc_2BB60                                   ; 2BB56
loc_2BB58:
    bset.b  #$0,d0                                      ; 2BB58
    bclr.b  #$1,d0                                      ; 2BB5C
loc_2BB60:
    move.w  d0,d6                                       ; 2BB60
    lea.l   loc_2BC6C(pc),a0                            ; 2BB62
    andi.w  #$f,d6                                      ; 2BB66
    add.w   d6,d6                                       ; 2BB6A
    add.w   d6,d6                                       ; 2BB6C
    adda.w  d6,a0                                       ; 2BB6E
    move.w  (a0)+,d1                                    ; 2BB70
    add.w   d1,d1                                       ; 2BB72
    add.w   d1,d1                                       ; 2BB74
    move.w  d1,$44(a6)                                  ; 2BB76 alvo_vel_x
    move.w  (a0)+,d1                                    ; 2BB7A
    add.w   d1,d1                                       ; 2BB7C
    add.w   d1,d1                                       ; 2BB7E
    move.w  d1,$4a(a6)                                  ; 2BB80 alvo_vel_z
    lea.l   script_2BEEE(pc),a0                         ; 2BB84 script_2BEEE
    btst.b  #$2,d0                                      ; 2BB88
    bne.b   loc_2BB9C                                   ; 2BB8C
    lea.l   script_2BE1E(pc),a0                         ; 2BB8E script_2BE1E
    btst.b  #$3,d0                                      ; 2BB92
    bne.b   loc_2BB9C                                   ; 2BB96
    lea.l   script_2BFBE(pc),a0                         ; 2BB98 script_2BFBE
loc_2BB9C:
    move.l  a0,$28(a6)                                  ; 2BB9C script
    bset.b  #$7,$c(a6)                                  ; 2BBA0 direcao(b7)/costas(b4)
    btst.b  #$1,d0                                      ; 2BBA6
    bne.b   loc_2BBB2                                   ; 2BBAA
    bclr.b  #$7,$c(a6)                                  ; 2BBAC direcao(b7)/costas(b4)
loc_2BBB2:
    move.b  $58(a6),d0                                  ; 2BBB2 colisao
    andi.b  #$c0,d0                                     ; 2BBB6
    beq.w   loc_2BBE8                                   ; 2BBBA
    cmpi.w  #$41,$66(a6)                                ; 2BBBE altura_do_degrau
    bcs.w   loc_2B838                                   ; 2BBC4
    bra.w   loc_2BBE8                                   ; 2BBC8

sub_2BBCC:
    move.b  #$e,$22(a6)                                 ; 2BBCC estado
    rts                                                 ; 2BBD2

cauda_a_estado_14:
    clr.b   $7b(a6)                                     ; 2BBD4 vulnerabilidade
    clr.w   $0.w(a6)                                    ; 2BBD8 flags
    jsr     libera_paleta.l                             ; 2BBDC Libera a linha de paleta do objeto.
    jmp     oculta_sprite.l                             ; 2BBE2
loc_2BBE8:
    jsr     acelera_x.l                                 ; 2BBE8 Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z.l                                 ; 2BBEE Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade.l                                 ; 2BBF4 Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao.l                           ; 2BBFA Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     colisao_cenario.l                           ; 2BC00 Compara com o mapa de alturas.
    jsr     ia_distancias.l                             ; 2BC06 Distancia ao quadrado ate cada jogador e escolha do alvo.
    jsr     script_com_caixa_salvando.l                 ; 2BC0C Salva a posicao base e cai em $BD66.
    jsr     sub_0ADB2.l                                 ; 2BC12
    tst.b   d0                                          ; 2BC18
    beq.b   loc_2BC2A                                   ; 2BC1A
    cmpi.b  #$3,$22(a6)                                 ; 2BC1C estado
    bne.b   loc_2BC2A                                   ; 2BC22
    move.b  #$1,$25(a6)                                 ; 2BC24
loc_2BC2A:
    jmp     desenha_base_centro.l                       ; 2BC2A
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 2BC30
    dc.w    $4E71,$4E71,$4E71,$4E71                     ; 2BC40
loc_2BC48:
    dc.w    $2900,$1900,$2100,$1100,$0D00,$1D00,$1500,$2500; 2BC48
tabela_2BC58:
    dc.l    sub_18AD2
    dc.l    sub_18AF0
    dc.l    sub_18B0C
    dc.l    sub_1A092
    dc.l    sub_1B434
loc_2BC6C:
    dc.w    $0000,$0000,$0180,$0000,$FE80,$0000,$0000,$0000; 2BC6C
    dc.w    $0000,$FE80,$0110,$FEF0,$FEF0,$FEF0,$0000,$0000; 2BC7C
    dc.w    $0000,$0180,$0110,$0110,$FEF0,$0110,$0000,$0000; 2BC8C
    dc.w    $0000,$0000,$0000,$0000,$0000,$0000,$0000,$0000; 2BC9C
tabela_de_estados_cauda_a:
    dc.l    cauda_a_estado_00
    dc.l    cauda_a_estado_01
    dc.l    cauda_a_estado_02
    dc.l    cauda_a_estado_03
    dc.l    cauda_a_estado_04
    dc.l    cauda_a_estado_04
    dc.l    cauda_a_estado_06
    dc.l    cauda_a_estado_06
    dc.l    cauda_a_estado_06
    dc.l    cauda_a_estado_06
    dc.l    cauda_a_estado_06
    dc.l    cauda_a_estado_11
    dc.l    cauda_a_estado_12
    dc.l    cauda_a_estado_13
    dc.l    cauda_a_estado_14
    dc.l    cauda_a_estado_15
    dc.l    cauda_a_estado_15
    dc.l    cauda_a_estado_15
    dc.l    cauda_a_estado_15
    dc.l    cauda_a_estado_15
    dc.l    cauda_a_estado_15
    dc.l    cauda_a_estado_15
    dc.l    cauda_a_estado_15
    dc.l    cauda_a_estado_15
    dc.l    cauda_a_estado_24
    dc.l    cauda_a_estado_25
tabela_de_reacoes_cauda_a:
    dc.l    cauda_a_estado_26
    dc.l    cauda_a_estado_26
    dc.l    cauda_a_estado_26
    dc.l    cauda_a_estado_26
    dc.l    cauda_a_estado_26
    dc.l    cauda_a_estado_26
    dc.l    cauda_a_estado_32
tabela_de_alcance_dos_golpes_cauda_a:
    dc.w    $0002,$BFFA,$0002,$BFFA,$0002,$BFFA,$0002,$BFFA; 2BD30
    dc.w    $0002,$BFFA,$0002,$BFFA,$0002,$BFFA         ; 2BD40
tabela_de_golpes_cauda_a:
    dc.l    cauda_a_estado_40
    dc.l    cauda_a_estado_40
    dc.l    cauda_a_estado_40
    dc.l    cauda_a_estado_40
    dc.l    cauda_a_estado_40
    dc.l    cauda_a_estado_40
    dc.l    cauda_a_estado_40
    dc.w    $0000,$00FF,$0000,$0000                     ; 2BD68
script_2BD70:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $01,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$BF     ; dur 1 dx -8 dy 0 quadro 191
    dc.w    $8126,$0FF3,$0000,$00FF,$0000,$0000         ; 2BD7E
script_2BD8A:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $06,$01,$FF,$F6,$00,$06,$FE,$16,$BE,$FA,$00,$B5     ; dur 6 dx -10 dy 6 quadro 181
    dc.b    $06,$01,$FF,$F9,$00,$05,$FB,$13,$BF,$FB,$00,$B6     ; dur 6 dx -7 dy 5 quadro 182
    dc.b    $06,$01,$FF,$FA,$00,$02,$FA,$12,$C2,$FE,$00,$B7     ; dur 6 dx -6 dy 2 quadro 183
    dc.b    $06,$01,$FF,$F9,$00,$00,$FB,$13,$C4,$00,$00,$B8     ; dur 6 dx -7 dy 0 quadro 184
    dc.w    $8121,$10F1,$8121,$0DF3,$8121,$0DF6,$8121,$0DF8; 2BDBC
    dc.w    $0000,$00FF,$0000,$0000                     ; 2BDCC
script_2BDD4:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $06,$01,$FF,$F9,$00,$00,$FB,$13,$C4,$00,$00,$B8     ; dur 6 dx -7 dy 0 quadro 184
    dc.b    $06,$01,$FF,$FA,$00,$02,$FA,$12,$C2,$FE,$00,$B7     ; dur 6 dx -6 dy 2 quadro 183
    dc.b    $06,$01,$FF,$F9,$00,$05,$FB,$13,$BF,$FB,$00,$B6     ; dur 6 dx -7 dy 5 quadro 182
    dc.b    $06,$01,$FF,$F6,$00,$06,$FE,$16,$BE,$FA,$00,$B5     ; dur 6 dx -10 dy 6 quadro 181
    dc.w    $8121,$0DF8,$8121,$0DF6,$8121,$0DF3,$8121,$10F1; 2BE06
    dc.w    $0000,$00FF,$0000,$0000                     ; 2BE16
script_2BE1E:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $04,$01,$FF,$F6,$00,$06,$0A,$0A,$22,$22,$00,$B5     ; dur 4 dx -10 dy 6 quadro 181
    dc.b    $04,$01,$FF,$F9,$00,$05,$07,$07,$23,$23,$00,$B6     ; dur 4 dx -7 dy 5 quadro 182
    dc.b    $04,$01,$FF,$FA,$00,$02,$06,$06,$26,$26,$00,$B7     ; dur 4 dx -6 dy 2 quadro 183
    dc.b    $04,$01,$FF,$F9,$00,$00,$07,$07,$28,$28,$00,$B8     ; dur 4 dx -7 dy 0 quadro 184
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2BE50
script_2BE5A:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $06,$01,$FF,$FB,$00,$03,$F9,$11,$C1,$FD,$00,$B9     ; dur 6 dx -5 dy 3 quadro 185
    dc.b    $06,$01,$FF,$F9,$00,$04,$FB,$13,$C0,$FC,$00,$BA     ; dur 6 dx -7 dy 4 quadro 186
    dc.b    $06,$01,$FF,$FD,$00,$04,$F7,$0F,$C0,$FC,$00,$BB     ; dur 6 dx -3 dy 4 quadro 187
    dc.b    $06,$01,$FF,$FA,$00,$04,$FA,$12,$C0,$FC,$00,$BC     ; dur 6 dx -6 dy 4 quadro 188
    dc.w    $8122,$07F0,$8122,$09F0,$8122,$06F0,$8122,$08F0; 2BE8C
    dc.w    $0000,$00FF,$0000,$0000                     ; 2BE9C
script_2BEA4:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $06,$01,$FF,$FA,$00,$04,$FA,$12,$C0,$FC,$00,$BC     ; dur 6 dx -6 dy 4 quadro 188
    dc.b    $06,$01,$FF,$FD,$00,$04,$F7,$0F,$C0,$FC,$00,$BB     ; dur 6 dx -3 dy 4 quadro 187
    dc.b    $06,$01,$FF,$F9,$00,$04,$FB,$13,$C0,$FC,$00,$BA     ; dur 6 dx -7 dy 4 quadro 186
    dc.b    $06,$01,$FF,$FB,$00,$03,$F9,$11,$C1,$FD,$00,$B9     ; dur 6 dx -5 dy 3 quadro 185
    dc.w    $8122,$08F0,$8122,$06F0,$8122,$09F0,$8122,$07F0; 2BED6
    dc.w    $0000,$00FF,$0000,$0000                     ; 2BEE6
script_2BEEE:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $04,$01,$FF,$FB,$00,$03,$05,$05,$25,$25,$00,$B9     ; dur 4 dx -5 dy 3 quadro 185
    dc.b    $04,$01,$FF,$F9,$00,$04,$07,$07,$24,$24,$00,$BA     ; dur 4 dx -7 dy 4 quadro 186
    dc.b    $04,$01,$FF,$FD,$00,$04,$03,$03,$24,$24,$00,$BB     ; dur 4 dx -3 dy 4 quadro 187
    dc.b    $04,$01,$FF,$FA,$00,$04,$06,$06,$24,$24,$00,$BC     ; dur 4 dx -6 dy 4 quadro 188
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2BF20
script_2BF2A:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $06,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$BD     ; dur 6 dx -8 dy 0 quadro 189
    dc.b    $06,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$C2     ; dur 6 dx -8 dy 0 quadro 194
    dc.b    $06,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$BE     ; dur 6 dx -8 dy 0 quadro 190
    dc.b    $06,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$C3     ; dur 6 dx -8 dy 0 quadro 195
    dc.w    $8123,$12F3,$8123,$11F2,$8123,$11F3,$8123,$11F2; 2BF5C
    dc.w    $0000,$00FF,$0000,$0000                     ; 2BF6C
script_2BF74:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $04,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$BD     ; dur 4 dx -8 dy 0 quadro 189
    dc.b    $04,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$C2     ; dur 4 dx -8 dy 0 quadro 194
    dc.b    $04,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$BE     ; dur 4 dx -8 dy 0 quadro 190
    dc.b    $04,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$C3     ; dur 4 dx -8 dy 0 quadro 195
    dc.w    $8123,$12F3,$8123,$11F2,$8123,$11F3,$8123,$11F2; 2BFA6
    dc.w    $0000,$00FF,$0000,$0000                     ; 2BFB6
script_2BFBE:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $04,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$BD     ; dur 4 dx -8 dy 0 quadro 189
    dc.b    $04,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$C2     ; dur 4 dx -8 dy 0 quadro 194
    dc.b    $04,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$BE     ; dur 4 dx -8 dy 0 quadro 190
    dc.b    $04,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$C3     ; dur 4 dx -8 dy 0 quadro 195
    dc.w    $FFFF,$0508,$0005,$F828,$F8FE               ; 2BFF0

cauda_a_estado_33:
* script de 12 bytes por passo, 13 passos
    dc.w    13
    dc.b    $08,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$BF     ; dur 8 dx -8 dy 0 quadro 191
    dc.b    $08,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$BF     ; dur 8 dx -8 dy 0 quadro 191
    dc.b    $04,$01,$FF,$F2,$00,$00,$02,$1A,$C4,$00,$00,$C4     ; dur 4 dx -14 dy 0 quadro 196
    dc.b    $04,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$00,$C5     ; dur 4 dx -6 dy 0 quadro 197
    dc.b    $04,$01,$00,$08,$00,$00,$EC,$04,$C4,$00,$00,$C6     ; dur 4 dx 8 dy 0 quadro 198
    dc.b    $01,$01,$00,$14,$00,$00,$E0,$F8,$C4,$00,$00,$C7     ; dur 1 dx 20 dy 0 quadro 199
    dc.b    $03,$01,$00,$14,$00,$00,$E0,$F8,$C4,$00,$00,$C7     ; dur 3 dx 20 dy 0 quadro 199
    dc.b    $08,$00,$00,$08,$00,$00,$EC,$04,$C4,$00,$00,$BF     ; dur 8 dx 8 dy 0 quadro 191
    dc.b    $04,$00,$00,$0E,$00,$00,$E6,$FE,$C4,$00,$00,$C4     ; dur 4 dx 14 dy 0 quadro 196
    dc.b    $04,$00,$00,$06,$00,$00,$EE,$06,$C4,$00,$00,$C5     ; dur 4 dx 6 dy 0 quadro 197
    dc.b    $04,$00,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$C6     ; dur 4 dx -8 dy 0 quadro 198
    dc.b    $04,$00,$FF,$EC,$00,$00,$08,$20,$C4,$00,$00,$C7     ; dur 4 dx -20 dy 0 quadro 199
    dc.b    $08,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$BF     ; dur 8 dx -8 dy 0 quadro 191
    dc.w    $8126,$0FF3,$8126,$0FF3,$8127,$10F1,$0127,$05F1; 2C098
    dc.w    $8128,$F2F3,$0126,$E5F3,$0126,$E5F3,$0126,$F1F3; 2C0A8
    dc.w    $0127,$F0F1,$8127,$FBF1,$0128,$0EF3,$8126,$1BF3; 2C0B8
    dc.w    $8126,$0FF3,$0504,$0000,$102E,$E0F8         ; 2C0C8
script_2C0D4:
* script de 12 bytes por passo, 2 passos
    dc.w    2
    dc.b    $FF,$01,$FF,$EC,$00,$00,$08,$20,$C4,$00,$00,$CA     ; dur 255 dx -20 dy 0 quadro 202
    dc.b    $08,$01,$00,$00,$00,$0C,$F4,$0C,$B8,$F4,$00,$C8     ; dur 8 dx 0 dy 12 quadro 200
    dc.w    $8125,$16FB,$8124,$08EF,$0000,$00FF,$0000,$0000; 2C0EE
script_2C0FE:
* script de 12 bytes por passo, 5 passos
    dc.w    5
    dc.b    $04,$01,$00,$00,$00,$00,$F4,$0C,$C4,$00,$00,$C8     ; dur 4 dx 0 dy 0 quadro 200
    dc.b    $02,$01,$00,$00,$00,$00,$F4,$0C,$C4,$00,$00,$C8     ; dur 2 dx 0 dy 0 quadro 200
    dc.b    $3C,$01,$00,$06,$00,$04,$EE,$06,$C0,$FC,$00,$C9     ; dur 60 dx 6 dy 4 quadro 201
    dc.b    $3C,$01,$00,$06,$00,$04,$EE,$06,$C0,$FC,$00,$C9     ; dur 60 dx 6 dy 4 quadro 201
    dc.b    $02,$01,$00,$00,$00,$00,$F4,$0C,$C4,$00,$00,$C8     ; dur 2 dx 0 dy 0 quadro 200
    dc.w    $8124,$08EF,$8124,$08EF,$8124,$02E4,$8124,$02E4; 2C13C
    dc.w    $8124,$08EF,$0000,$00FF,$0000,$0000         ; 2C14C
script_2C158:
* script de 12 bytes por passo, 5 passos
    dc.w    5
    dc.b    $04,$01,$00,$00,$00,$00,$F4,$0C,$C4,$00,$00,$C8     ; dur 4 dx 0 dy 0 quadro 200
    dc.b    $02,$01,$00,$00,$00,$00,$F4,$0C,$C4,$00,$00,$C8     ; dur 2 dx 0 dy 0 quadro 200
    dc.b    $3C,$01,$00,$06,$00,$04,$EE,$06,$C0,$FC,$00,$C9     ; dur 60 dx 6 dy 4 quadro 201
    dc.b    $3C,$01,$00,$06,$00,$04,$EE,$06,$C0,$FC,$00,$C9     ; dur 60 dx 6 dy 4 quadro 201
    dc.b    $02,$01,$00,$00,$00,$00,$F4,$0C,$C4,$00,$00,$C8     ; dur 2 dx 0 dy 0 quadro 200
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2C196
script_2C1A0:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $1E,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$BF     ; dur 30 dx -8 dy 0 quadro 191
    dc.b    $04,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$BF     ; dur 4 dx -8 dy 0 quadro 191
    dc.b    $04,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$C0     ; dur 4 dx -8 dy 0 quadro 192
    dc.b    $04,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$C1     ; dur 4 dx -8 dy 0 quadro 193
    dc.b    $08,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$C1     ; dur 8 dx -8 dy 0 quadro 193
    dc.b    $0C,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$C0     ; dur 12 dx -8 dy 0 quadro 192
    dc.w    $8000,$0000,$8126,$0FF3,$8000,$0FF0,$8000,$0FF0; 2C1EA
    dc.w    $8000,$0000,$8000,$0000,$0000,$00FF,$0000,$0000; 2C1FA
script_2C20A:
* script de 12 bytes por passo, 3 passos
    dc.w    3
    dc.b    $0A,$01,$FF,$F6,$00,$06,$FE,$16,$BE,$FA,$00,$B5     ; dur 10 dx -10 dy 6 quadro 181
    dc.b    $08,$01,$FF,$FC,$00,$00,$04,$04,$28,$28,$00,$CB     ; dur 8 dx -4 dy 0 quadro 203
    dc.b    $08,$01,$FF,$FC,$00,$00,$04,$04,$28,$28,$00,$CB     ; dur 8 dx -4 dy 0 quadro 203
    dc.w    $8121,$10F1,$8129,$0000,$812A,$0F00,$0000,$00FF; 2C230
    dc.w    $0000,$0000                                 ; 2C240
script_2C244:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $0C,$01,$FF,$FC,$00,$00,$04,$04,$28,$28,$00,$CB     ; dur 12 dx -4 dy 0 quadro 203
    dc.w    $FFFF                                       ; 2C252
tabela_2C254:
    dc.l    sub_2B0DC
    dc.l    sub_2E3C4
    dc.l    sub_31788
    dc.w    $4E71,$4E71                                 ; 2C260

cria_objeto_2C264:
    moveq   #$63,d0                                     ; 2C264
    move.b  #$10,$f0(a6)                                ; 2C266 acoplado.energia
    bsr.b   sub_2C29A                                   ; 2C26C
    move.b  #$10,$bf(a6)                                ; 2C26E acoplado.variante
    rts                                                 ; 2C274

cria_objeto_2C276:
    moveq   #$64,d0                                     ; 2C276
    move.b  #$10,$f0(a6)                                ; 2C278 acoplado.energia
    bsr.b   sub_2C29A                                   ; 2C27E
    move.b  #$11,$bf(a6)                                ; 2C280 acoplado.variante
    rts                                                 ; 2C286
    moveq   #$65,d0                                     ; 2C288
    move.b  #$10,$f0(a6)                                ; 2C28A acoplado.energia
    bsr.b   sub_2C29A                                   ; 2C290
    move.b  #$12,$bf(a6)                                ; 2C292 acoplado.variante
    rts                                                 ; 2C298

sub_2C29A:
    move.w  d0,-(a7)                                    ; 2C29A
    lea.l   montaria_de_cauda_b(pc),a0                  ; 2C29C montaria_de_cauda_b
    move.l  a0,$2(a6)                                   ; 2C2A0 manipulador
    lea.l   script_2CE16(pc),a0                         ; 2C2A4 script_2CE16
    move.l  a0,$28(a6)                                  ; 2C2A8 script
    move.w  #$f40c,$52(a6)                              ; 2C2AC
    move.b  #$23,$b(a6)                                 ; 2C2B2 paleta
    move.b  #$1,$24(a6)                                 ; 2C2B8 duracao_do_passo
    move.b  #$20,$70(a6)                                ; 2C2BE energia
    move.b  #$10,$73(a6)                                ; 2C2C4 golpes_que_da
    move.b  #$30,$72(a6)                                ; 2C2CA golpes_que_recebe
    jsr     aloca_paleta.l                              ; 2C2D0 Procura ou carrega a paleta +$0B numa das linhas do hardware.
    jsr     sub_0C174.l                                 ; 2C2D6
    move.w  (a7)+,d0                                    ; 2C2DC
    jmp     monta_cavaleiro.l                           ; 2C2DE

* Manipulador de objeto.
montaria_de_cauda_b:
    tst.b   $ec9f.w                                     ; 2C2E4 magia_em_curso
    beq.b   loc_2C2F0                                   ; 2C2E8
    jmp     sub_0A8A0.l                                 ; 2C2EA
loc_2C2F0:
    tst.b   $64(a6)                                     ; 2C2F0 espera
    beq.b   loc_2C312                                   ; 2C2F4
    subq.b  #$1,$64(a6)                                 ; 2C2F6 espera
    move.b  $58(a6),d0                                  ; 2C2FA colisao
    andi.b  #$c0,d0                                     ; 2C2FE
    bne.b   loc_2C312                                   ; 2C302
    cmpi.b  #$8,$64(a6)                                 ; 2C304 espera
    bcs.b   loc_2C312                                   ; 2C30A
    move.b  #$7,$64(a6)                                 ; 2C30C espera
loc_2C312:
    bclr.b  #$2,$0.w(a6)                                ; 2C312 flags
    beq.b   loc_2C32E                                   ; 2C318
    jmp     sub_0CBD2.l                                 ; 2C31A
    bsr.w   sub_2CA38                                   ; 2C320
    move.b  $8b(a6),d0                                  ; 2C324 acoplado.paleta
    jsr     monta_cavaleiro.l                           ; 2C328 Mostra o cavaleiro sobre a montaria.
loc_2C32E:
    jsr     restaura_posicao.l                          ; 2C32E Volta a posicao base antes do deslocamento do script.
    jsr     ia_sorteia_temperamento.l                   ; 2C334 A cada 128 quadros troca +$3D.
    addq.w  #$1,$26(a6)                                 ; 2C33A temporizador
    bclr.b  #$7,$d(a6)                                  ; 2C33E
    tst.b   $79(a6)                                     ; 2C344 golpe_recebido
    beq.b   loc_2C370                                   ; 2C348
    tst.b   $7b(a6)                                     ; 2C34A vulnerabilidade
    bpl.b   loc_2C35A                                   ; 2C34E
    clr.b   $79(a6)                                     ; 2C350 golpe_recebido
    clr.b   $7a(a6)                                     ; 2C354
    bra.b   loc_2C370                                   ; 2C358
loc_2C35A:
    lea.l   tabela_de_reacoes_cauda_b(pc),a0            ; 2C35A tabela_de_reacoes_cauda_b
    moveq   #$0,d0                                      ; 2C35E
    move.b  $79(a6),d0                                  ; 2C360 golpe_recebido
    subq.w  #$1,d0                                      ; 2C364
    add.w   d0,d0                                       ; 2C366
    add.w   d0,d0                                       ; 2C368
    movea.l (a0,d0.w),a0                                ; 2C36A
    jsr     (a0)                                        ; 2C36E
loc_2C370:
    btst.b  #$3,$0.w(a6)                                ; 2C370 flags
    bne.b   loc_2C3B4                                   ; 2C376
    cmpi.b  #$c,$22(a6)                                 ; 2C378 estado
    bne.b   loc_2C384                                   ; 2C37E
    addq.w  #$8,$26(a6)                                 ; 2C380 temporizador
loc_2C384:
    cmpi.b  #$d,$22(a6)                                 ; 2C384 estado
    beq.b   loc_2C3B0                                   ; 2C38A
    cmpi.b  #$e,$22(a6)                                 ; 2C38C estado
    beq.b   loc_2C3B4                                   ; 2C392
    cmpi.w  #$1500,$54(a6)                              ; 2C394 altura_do_chao
    bcs.b   loc_2C3B4                                   ; 2C39A
    cmpi.w  #$1400,$18(a6)                              ; 2C39C y
    bcs.b   loc_2C3B4                                   ; 2C3A2
    subq.w  #$1,$ed5a.w                                 ; 2C3A4 inimigos_vivos
    moveq   #$2,d1                                      ; 2C3A8
    jsr     ia_perde_registro.l                         ; 2C3AA Libera o registro e conta a derrota.
loc_2C3B0:
    bsr.w   sub_2CC7A                                   ; 2C3B0
loc_2C3B4:
    moveq   #$0,d6                                      ; 2C3B4
    moveq   #$0,d7                                      ; 2C3B6
    movea.w $38(a6),a4                                  ; 2C3B8 registro_de_ia
    lea.l   tabela_de_estados_cauda_b(pc),a0            ; 2C3BC tabela_de_estados_cauda_b
    moveq   #$0,d0                                      ; 2C3C0
    move.b  $22(a6),d0                                  ; 2C3C2 estado
    add.w   d0,d0                                       ; 2C3C6
    add.w   d0,d0                                       ; 2C3C8
    movea.l (a0,d0.w),a0                                ; 2C3CA
    jmp     (a0)                                        ; 2C3CE
loc_2C3D0:
    move.b  #$0,$22(a6)                                 ; 2C3D0 estado
    lea.l   script_2CE16(pc),a0                         ; 2C3D6 script_2CE16
    move.l  a0,$28(a6)                                  ; 2C3DA script
    clr.b   $23(a6)                                     ; 2C3DE passo_do_script
    move.b  #$1,$24(a6)                                 ; 2C3E2 duracao_do_passo
    moveq   #$0,d0                                      ; 2C3E8
    move.w  d0,$40(a6)                                  ; 2C3EA vel_x
    move.w  d0,$44(a6)                                  ; 2C3EE alvo_vel_x
    move.w  d0,$46(a6)                                  ; 2C3F2 vel_z
    move.w  d0,$4a(a6)                                  ; 2C3F6 alvo_vel_z

cauda_b_estado_00:
    tst.w   $74(a6)                                     ; 2C3FA parametro_de_aparicao
    beq.b   loc_2C426                                   ; 2C3FE
    cmpi.w  #$1000,$74(a6)                              ; 2C400 parametro_de_aparicao
    bcs.b   loc_2C41A                                   ; 2C406
    move.w  $74(a6),d0                                  ; 2C408 parametro_de_aparicao
    andi.w  #$f,d0                                      ; 2C40C
    cmp.w   $ed5a.w,d0                                  ; 2C410 inimigos_vivos
    bcc.b   loc_2C422                                   ; 2C414
    bra.w   loc_2CC96                                   ; 2C416
loc_2C41A:
    subq.w  #$1,$74(a6)                                 ; 2C41A parametro_de_aparicao
    bra.w   loc_2CC96                                   ; 2C41E
loc_2C422:
    clr.w   $74(a6)                                     ; 2C422 parametro_de_aparicao
loc_2C426:
    bsr.w   cauda_b_estado_25                           ; 2C426
    tst.w   d3                                          ; 2C42A
    bpl.w   loc_2C9CC                                   ; 2C42C
    tst.b   $1(a4)                                      ; 2C430
    beq.w   loc_2CC96                                   ; 2C434
loc_2C438:
    move.b  #$1,$22(a6)                                 ; 2C438 estado
    clr.b   $23(a6)                                     ; 2C43E passo_do_script
    move.b  #$1,$24(a6)                                 ; 2C442 duracao_do_passo
    moveq   #$20,d0                                     ; 2C448
    move.w  d0,$42(a6)                                  ; 2C44A acel_x
    move.w  d0,$48(a6)                                  ; 2C44E acel_z

cauda_b_estado_01:
    bsr.w   cauda_b_estado_25                           ; 2C452
    tst.w   d3                                          ; 2C456
    bpl.w   loc_2C9CC                                   ; 2C458
    cmpi.b  #$1,$24(a6)                                 ; 2C45C duracao_do_passo
    bne.w   loc_2CC96                                   ; 2C462
    tst.b   $1(a4)                                      ; 2C466
    beq.w   loc_2C3D0                                   ; 2C46A
    move.b  $8(a6),d0                                   ; 2C46E numero_do_slot
    lea.l   $c000.w,a5                                  ; 2C472 objetos
    move.w  #$ffd0,d7                                   ; 2C476
    cmp.b   $ed5c.w,d0                                  ; 2C47A vaga_p1_esquerda
    beq.w   loc_2C532                                   ; 2C47E
    move.w  #$30,d7                                     ; 2C482
    cmp.b   $ed5d.w,d0                                  ; 2C486 vaga_p1_direita
    beq.w   loc_2C532                                   ; 2C48A
    lea.l   $c200.w,a5                                  ; 2C48E objeto_jogador2
    move.w  #$ffd0,d7                                   ; 2C492
    cmp.b   $ed5e.w,d0                                  ; 2C496 vaga_p2_esquerda
    beq.w   loc_2C532                                   ; 2C49A
    move.w  #$30,d7                                     ; 2C49E
    cmp.b   $ed5f.w,d0                                  ; 2C4A2 vaga_p2_direita
    beq.w   loc_2C532                                   ; 2C4A6
    moveq   #$0,d7                                      ; 2C4AA
    move.w  #$2,d0                                      ; 2C4AC
    move.w  #$6,d3                                      ; 2C4B0
    lea.l   $ed5c.w,a0                                  ; 2C4B4 vaga_p1_esquerda
    lea.l   $c200.w,a3                                  ; 2C4B8 objeto_jogador2
    lea.l   $c000.w,a5                                  ; 2C4BC objetos
    cmpi.b  #$2,$1(a4)                                  ; 2C4C0
    beq.b   loc_2C4DC                                   ; 2C4C6
    move.w  #$6,d0                                      ; 2C4C8
    move.w  #$2,d3                                      ; 2C4CC
    lea.l   $ed5e.w,a0                                  ; 2C4D0 vaga_p2_esquerda
    lea.l   $c000.w,a3                                  ; 2C4D4 objetos
    lea.l   $c200.w,a5                                  ; 2C4D8 objeto_jogador2
loc_2C4DC:
    tst.w   (a4,d0.w)                                   ; 2C4DC
    bmi.b   loc_2C4EA                                   ; 2C4E0
    tst.b   (a0)+                                       ; 2C4E2
    beq.b   loc_2C532                                   ; 2C4E4
    tst.b   (a0)+                                       ; 2C4E6
    beq.b   loc_2C532                                   ; 2C4E8
loc_2C4EA:
    movea.l a3,a5                                       ; 2C4EA
    move.w  $2c(a5),d1                                  ; 2C4EC
    sub.w   $2c(a6),d1                                  ; 2C4F0 x_base
    move.w  $30(a5),d2                                  ; 2C4F4
    sub.w   $30(a6),d2                                  ; 2C4F8 z_base
    move.l  (a4,d3.w),d0                                ; 2C4FC
    lea.l   loc_2CCF6(pc),a1                            ; 2C500
    moveq   #$0,d3                                      ; 2C504
    move.b  $3d(a6),d3                                  ; 2C506 temperamento
    add.w   d3,d3                                       ; 2C50A
    add.b   $8(a6),d3                                   ; 2C50C numero_do_slot
    andi.w  #$e,d3                                      ; 2C510
    move.w  (a1,d3.w),d3                                ; 2C514
    sub.l   d0,d3                                       ; 2C518
    bcs.b   loc_2C586                                   ; 2C51A
    neg.w   d1                                          ; 2C51C
    neg.w   d2                                          ; 2C51E
    cmpi.w  #$200,d3                                    ; 2C520
    bcc.b   loc_2C586                                   ; 2C524
    clr.w   $44(a6)                                     ; 2C526 alvo_vel_x
    clr.w   $4a(a6)                                     ; 2C52A alvo_vel_z
    bra.w   loc_2C626                                   ; 2C52E
loc_2C532:
    move.w  $2c(a5),d1                                  ; 2C532
    add.w   d7,d1                                       ; 2C536
    sub.w   $2c(a6),d1                                  ; 2C538 x_base
    move.w  $30(a5),d2                                  ; 2C53C
    sub.w   $30(a6),d2                                  ; 2C540 z_base
    move.w  d2,d3                                       ; 2C544
    bpl.b   loc_2C54A                                   ; 2C546
    neg.w   d3                                          ; 2C548
loc_2C54A:
    cmpi.w  #$3,d3                                      ; 2C54A
    bcc.b   loc_2C586                                   ; 2C54E
    tst.w   d7                                          ; 2C550
    beq.b   loc_2C586                                   ; 2C552
    bpl.b   loc_2C55C                                   ; 2C554
    move.w  d1,d3                                       ; 2C556
    bmi.b   loc_2C586                                   ; 2C558
    bra.b   loc_2C562                                   ; 2C55A
loc_2C55C:
    move.w  d1,d3                                       ; 2C55C
    bpl.b   loc_2C586                                   ; 2C55E
    neg.w   d3                                          ; 2C560
loc_2C562:
    cmpi.w  #$50,d3                                     ; 2C562
    bcs.b   loc_2C586                                   ; 2C566
    tst.b   $64(a6)                                     ; 2C568 espera
    bne.b   loc_2C586                                   ; 2C56C
    move.w  $ed32.w,d4                                  ; 2C56E camera_x
    addi.w  #$a0,d4                                     ; 2C572
    sub.w   $2c(a6),d4                                  ; 2C576 x_base
    bpl.b   loc_2C57E                                   ; 2C57A
    neg.w   d4                                          ; 2C57C
loc_2C57E:
    cmpi.w  #$80,d4                                     ; 2C57E
    bcs.w   loc_2C702                                   ; 2C582
loc_2C586:
    moveq   #$0,d6                                      ; 2C586
    tst.w   d7                                          ; 2C588
    bmi.b   loc_2C592                                   ; 2C58A
    bne.b   loc_2C59E                                   ; 2C58C
    tst.w   d1                                          ; 2C58E
    bpl.b   loc_2C59E                                   ; 2C590
loc_2C592:
    bsr.b   sub_2C5AE                                   ; 2C592
    tst.w   d0                                          ; 2C594
    bmi.w   loc_2C6EC                                   ; 2C596
    bra.w   loc_2C626                                   ; 2C59A
loc_2C59E:
    neg.w   d1                                          ; 2C59E
    bsr.b   sub_2C5AE                                   ; 2C5A0
    tst.w   d0                                          ; 2C5A2
    bmi.w   loc_2C6EC                                   ; 2C5A4
    neg.w   $44(a6)                                     ; 2C5A8 alvo_vel_x
    bra.b   loc_2C626                                   ; 2C5AC

sub_2C5AE:
    tst.w   d1                                          ; 2C5AE
    bpl.b   sub_2C5F4                                   ; 2C5B0
    tst.b   $64(a6)                                     ; 2C5B2 espera
    beq.b   loc_2C5C2                                   ; 2C5B6
    bsr.w   sub_2C5F4                                   ; 2C5B8
    neg.w   $44(a6)                                     ; 2C5BC alvo_vel_x
    rts                                                 ; 2C5C0
loc_2C5C2:
    neg.w   d1                                          ; 2C5C2
    cmpi.w  #$10,d1                                     ; 2C5C4
    bcc.b   loc_2C5D4                                   ; 2C5C8
    tst.w   d2                                          ; 2C5CA
    beq.b   sub_2C5F4                                   ; 2C5CC
    bset.b  #$1,d6                                      ; 2C5CE
    bra.b   loc_2C5F8                                   ; 2C5D2
loc_2C5D4:
    bset.b  #$1,d6                                      ; 2C5D4
    move.w  d2,d3                                       ; 2C5D8
    bpl.b   loc_2C5DE                                   ; 2C5DA
    neg.w   d3                                          ; 2C5DC
loc_2C5DE:
    cmpi.w  #$10,d3                                     ; 2C5DE
    bcs.b   loc_2C5F0                                   ; 2C5E2
    tst.b   d7                                          ; 2C5E4
    beq.b   loc_2C608                                   ; 2C5E6
    cmpi.w  #$50,d1                                     ; 2C5E8
    bcc.b   loc_2C622                                   ; 2C5EC
    bra.b   loc_2C608                                   ; 2C5EE
loc_2C5F0:
    neg.w   d2                                          ; 2C5F0
    bra.b   loc_2C5FC                                   ; 2C5F2

sub_2C5F4:
    bset.b  #$0,d6                                      ; 2C5F4
loc_2C5F8:
    tst.w   d2                                          ; 2C5F8
    beq.b   loc_2C608                                   ; 2C5FA
loc_2C5FC:
    bpl.b   loc_2C604                                   ; 2C5FC
    bset.b  #$2,d6                                      ; 2C5FE
    bra.b   loc_2C608                                   ; 2C602
loc_2C604:
    bset.b  #$3,d6                                      ; 2C604
loc_2C608:
    lea.l   loc_2CD12(pc),a0                            ; 2C608
    andi.w  #$f,d6                                      ; 2C60C
    add.w   d6,d6                                       ; 2C610
    add.w   d6,d6                                       ; 2C612
    adda.w  d6,a0                                       ; 2C614
    move.w  (a0)+,$44(a6)                               ; 2C616 alvo_vel_x
    move.w  (a0)+,$4a(a6)                               ; 2C61A alvo_vel_z
    moveq   #$0,d0                                      ; 2C61E
    rts                                                 ; 2C620
loc_2C622:
    moveq   #-$1,d0                                     ; 2C622
    rts                                                 ; 2C624
loc_2C626:
    move.b  $58(a6),d0                                  ; 2C626 colisao
    andi.w  #$c0,d0                                     ; 2C62A
    beq.b   loc_2C64A                                   ; 2C62E
    move.w  $40(a6),d1                                  ; 2C630 vel_x
    btst.b  #$6,d0                                      ; 2C634
    bne.b   loc_2C63C                                   ; 2C638
    neg.w   d1                                          ; 2C63A
loc_2C63C:
    tst.w   d1                                          ; 2C63C
    bmi.b   loc_2C64A                                   ; 2C63E
    cmpi.w  #$41,$66(a6)                                ; 2C640 altura_do_degrau
    bcs.w   loc_2C810                                   ; 2C646
loc_2C64A:
    moveq   #$0,d1                                      ; 2C64A
    move.w  $2c(a5),d0                                  ; 2C64C
    sub.w   $2c(a6),d0                                  ; 2C650 x_base
    beq.b   loc_2C678                                   ; 2C654
    tst.w   d0                                          ; 2C656
    bpl.b   loc_2C66A                                   ; 2C658
    bset.b  #$7,$c(a6)                                  ; 2C65A direcao(b7)/costas(b4)
    tst.w   $44(a6)                                     ; 2C660 alvo_vel_x
    bmi.b   loc_2C678                                   ; 2C664
    moveq   #$1,d1                                      ; 2C666
    bra.b   loc_2C678                                   ; 2C668
loc_2C66A:
    bclr.b  #$7,$c(a6)                                  ; 2C66A direcao(b7)/costas(b4)
    tst.w   $44(a6)                                     ; 2C670 alvo_vel_x
    bpl.b   loc_2C678                                   ; 2C674
    moveq   #$1,d1                                      ; 2C676
loc_2C678:
    bset.b  #$4,$c(a6)                                  ; 2C678 direcao(b7)/costas(b4)
    move.w  $30(a5),d0                                  ; 2C67E
    addq.w  #$4,d0                                      ; 2C682
    sub.w   $30(a6),d0                                  ; 2C684 z_base
    bpl.b   loc_2C690                                   ; 2C688
    bclr.b  #$4,$c(a6)                                  ; 2C68A direcao(b7)/costas(b4)
loc_2C690:
    btst.b  #$4,$c(a6)                                  ; 2C690 direcao(b7)/costas(b4)
    beq.b   loc_2C6AC                                   ; 2C696
    lea.l   script_2CE30(pc),a0                         ; 2C698 script_2CE30
    tst.w   $4a(a6)                                     ; 2C69C alvo_vel_z
    bmi.b   loc_2C6A6                                   ; 2C6A0
    tst.w   d1                                          ; 2C6A2
    beq.b   loc_2C6BE                                   ; 2C6A4
loc_2C6A6:
    lea.l   script_2CE7A(pc),a0                         ; 2C6A6 script_2CE7A
    bra.b   loc_2C6BE                                   ; 2C6AA
loc_2C6AC:
    lea.l   script_2CF00(pc),a0                         ; 2C6AC script_2CF00
    tst.w   $4a(a6)                                     ; 2C6B0 alvo_vel_z
    bpl.b   loc_2C6BA                                   ; 2C6B4
    tst.w   d1                                          ; 2C6B6
    beq.b   loc_2C6BE                                   ; 2C6B8
loc_2C6BA:
    lea.l   script_2CF4A(pc),a0                         ; 2C6BA script_2CF4A
loc_2C6BE:
    cmp.b   $25(a6),d1                                  ; 2C6BE
    beq.b   loc_2C6CC                                   ; 2C6C2
    neg.b   $23(a6)                                     ; 2C6C4 passo_do_script
    addq.b  #$3,$23(a6)                                 ; 2C6C8 passo_do_script
loc_2C6CC:
    move.b  d1,$25(a6)                                  ; 2C6CC
    move.l  a0,$28(a6)                                  ; 2C6D0 script
    tst.w   $44(a6)                                     ; 2C6D4 alvo_vel_x
    bne.w   loc_2CC96                                   ; 2C6D8
    tst.w   $4a(a6)                                     ; 2C6DC alvo_vel_z
    bne.w   loc_2CC96                                   ; 2C6E0
    addq.b  #$1,$24(a6)                                 ; 2C6E4 duracao_do_passo
    bra.w   loc_2CC96                                   ; 2C6E8
loc_2C6EC:
    clr.b   $3c(a6)                                     ; 2C6EC
    move.w  #$20,d0                                     ; 2C6F0
    neg.w   d7                                          ; 2C6F4
    move.w  #$300,$44(a6)                               ; 2C6F6 alvo_vel_x
    lea.l   script_2CFD0(pc),a0                         ; 2C6FC script_2CFD0
    bra.b   loc_2C716                                   ; 2C700
loc_2C702:
    move.b  #$1,$3c(a6)                                 ; 2C702
    move.w  #$ffa0,d0                                   ; 2C708
    move.w  #$400,$44(a6)                               ; 2C70C alvo_vel_x
    lea.l   script_2D01A(pc),a0                         ; 2C712 script_2D01A
loc_2C716:
    move.l  a0,$28(a6)                                  ; 2C716 script
    bclr.b  #$7,$c(a6)                                  ; 2C71A direcao(b7)/costas(b4)
    move.w  #$80,$42(a6)                                ; 2C720 acel_x
    tst.w   d7                                          ; 2C726
    bmi.b   loc_2C736                                   ; 2C728
    bset.b  #$7,$c(a6)                                  ; 2C72A direcao(b7)/costas(b4)
    neg.w   $44(a6)                                     ; 2C730 alvo_vel_x
    neg.w   d0                                          ; 2C734
loc_2C736:
    add.w   $2c(a5),d0                                  ; 2C736
    move.w  d0,$3a(a6)                                  ; 2C73A
    move.b  #$2,$22(a6)                                 ; 2C73E estado
    moveq   #$0,d0                                      ; 2C744
    move.w  d0,$46(a6)                                  ; 2C746 vel_z
    move.w  d0,$4a(a6)                                  ; 2C74A alvo_vel_z
    move.b  d0,$23(a6)                                  ; 2C74E passo_do_script
    move.b  #$1,$24(a6)                                 ; 2C752 duracao_do_passo

cauda_b_estado_02:
    move.w  $3a(a6),d0                                  ; 2C758
    sub.w   $2c(a6),d0                                  ; 2C75C x_base
    tst.w   $44(a6)                                     ; 2C760 alvo_vel_x
    bmi.b   loc_2C76C                                   ; 2C764
    tst.w   d0                                          ; 2C766
    bpl.b   loc_2C770                                   ; 2C768
    bra.b   loc_2C790                                   ; 2C76A
loc_2C76C:
    tst.w   d0                                          ; 2C76C
    bpl.b   loc_2C790                                   ; 2C76E
loc_2C770:
    move.b  $58(a6),d0                                  ; 2C770 colisao
    andi.w  #$c0,d0                                     ; 2C774
    beq.w   loc_2CC96                                   ; 2C778
    cmpi.w  #$41,$66(a6)                                ; 2C77C altura_do_degrau
    bcs.w   loc_2C810                                   ; 2C782
    move.b  #$1e,$64(a6)                                ; 2C786 espera
    bra.w   loc_2C438                                   ; 2C78C
loc_2C790:
    tst.b   $3c(a6)                                     ; 2C790
    bne.b   loc_2C79A                                   ; 2C794
    bra.w   loc_2C438                                   ; 2C796
loc_2C79A:
    move.b  #$3,$22(a6)                                 ; 2C79A estado
    move.w  #$fd00,$4c(a6)                              ; 2C7A0 vel_y
    clr.b   $23(a6)                                     ; 2C7A6 passo_do_script
    move.b  #$1,$24(a6)                                 ; 2C7AA duracao_do_passo
    lea.l   script_2D17A(pc),a0                         ; 2C7B0 script_2D17A
    move.l  a0,$28(a6)                                  ; 2C7B4 script
    bclr.b  #$4,$58(a6)                                 ; 2C7B8 colisao
    clr.b   $25(a6)                                     ; 2C7BE

cauda_b_estado_03:
    btst.b  #$4,$58(a6)                                 ; 2C7C2 colisao
    bne.b   loc_2C7F2                                   ; 2C7C8
    tst.b   $25(a6)                                     ; 2C7CA
    bne.b   loc_2C7EA                                   ; 2C7CE
    move.b  $58(a6),d0                                  ; 2C7D0 colisao
    andi.w  #$c0,d0                                     ; 2C7D4
    bne.b   loc_2C7EA                                   ; 2C7D8
    moveq   #$1,d5                                      ; 2C7DA
    move.l  a5,-(a7)                                    ; 2C7DC
    moveq   #$0,d0                                      ; 2C7DE
    movea.l (a7)+,a5                                    ; 2C7E0
    tst.b   d0                                          ; 2C7E2
    beq.w   loc_2CC96                                   ; 2C7E4
    bra.b   loc_2C7F2                                   ; 2C7E8
loc_2C7EA:
    clr.w   $40(a6)                                     ; 2C7EA vel_x
    clr.w   $44(a6)                                     ; 2C7EE alvo_vel_x
loc_2C7F2:
    move.b  #$80,d6                                     ; 2C7F2
    moveq   #$0,d7                                      ; 2C7F6
    tst.w   $44(a6)                                     ; 2C7F8 alvo_vel_x
    bmi.w   loc_2C438                                   ; 2C7FC
    move.b  #$40,d6                                     ; 2C800
    bra.w   loc_2C438                                   ; 2C804
    move.b  #$5,$22(a6)                                 ; 2C808 estado
    bra.b   loc_2C816                                   ; 2C80E
loc_2C810:
    move.b  #$4,$22(a6)                                 ; 2C810 estado
loc_2C816:
    lea.l   script_2D1A4(pc),a0                         ; 2C816 script_2D1A4
    move.l  a0,$28(a6)                                  ; 2C81A script
    move.b  #$7,$24(a6)                                 ; 2C81E duracao_do_passo
    moveq   #$0,d0                                      ; 2C824
    move.b  d0,$23(a6)                                  ; 2C826 passo_do_script
    move.w  d0,$40(a6)                                  ; 2C82A vel_x
    move.w  d0,$42(a6)                                  ; 2C82E acel_x
    move.w  d0,$44(a6)                                  ; 2C832 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 2C836 vel_z
    move.w  d0,$4a(a6)                                  ; 2C83A alvo_vel_z
    move.w  #$10,$42(a6)                                ; 2C83E acel_x
    bclr.b  #$4,$58(a6)                                 ; 2C844 colisao

cauda_b_estado_04:
    cmpi.b  #$1,$23(a6)                                 ; 2C84A passo_do_script
    bcs.w   loc_2CC96                                   ; 2C850
    bne.b   loc_2C87A                                   ; 2C854
    cmpi.b  #$1,$24(a6)                                 ; 2C856 duracao_do_passo
    bne.w   loc_2CC96                                   ; 2C85C
    move.w  #$fa00,d0                                   ; 2C860
    cmpi.b  #$4,$22(a6)                                 ; 2C864 estado
    beq.b   loc_2C870                                   ; 2C86A
    move.w  #$f800,d0                                   ; 2C86C
loc_2C870:
    move.w  d0,$4c(a6)                                  ; 2C870 vel_y
    bclr.b  #$4,$58(a6)                                 ; 2C874 colisao
loc_2C87A:
    btst.b  #$4,$58(a6)                                 ; 2C87A colisao
    bne.b   loc_2C8B0                                   ; 2C880
    move.b  #$ff,$24(a6)                                ; 2C882 duracao_do_passo
    move.b  #$2,$23(a6)                                 ; 2C888 passo_do_script
    tst.b   $4c(a6)                                     ; 2C88E vel_y
    bmi.b   loc_2C89A                                   ; 2C892
    move.b  #$3,$23(a6)                                 ; 2C894 passo_do_script
loc_2C89A:
    move.w  #$ff00,d1                                   ; 2C89A
    btst.b  #$7,$c(a6)                                  ; 2C89E direcao(b7)/costas(b4)
    bne.b   loc_2C8A8                                   ; 2C8A4
    neg.w   d1                                          ; 2C8A6
loc_2C8A8:
    move.w  d1,$44(a6)                                  ; 2C8A8 alvo_vel_x
    bra.w   loc_2CC96                                   ; 2C8AC
loc_2C8B0:
    cmpi.b  #$4,$23(a6)                                 ; 2C8B0 passo_do_script
    beq.b   loc_2C8E0                                   ; 2C8B6
    move.b  #$4,$22(a6)                                 ; 2C8B8 estado
    lea.l   script_2D1A4(pc),a0                         ; 2C8BE script_2D1A4
    move.l  a0,$28(a6)                                  ; 2C8C2 script
    move.b  #$4,$23(a6)                                 ; 2C8C6 passo_do_script
    move.b  #$7,$24(a6)                                 ; 2C8CC duracao_do_passo
    moveq   #$0,d0                                      ; 2C8D2
    move.w  d0,$40(a6)                                  ; 2C8D4 vel_x
    move.w  d0,$42(a6)                                  ; 2C8D8 acel_x
    move.w  d0,$44(a6)                                  ; 2C8DC alvo_vel_x
loc_2C8E0:
    cmpi.b  #$1,$24(a6)                                 ; 2C8E0 duracao_do_passo
    beq.w   loc_2C3D0                                   ; 2C8E6
    bra.w   loc_2CC96                                   ; 2C8EA
loc_2C8EE:
    move.b  #$18,$22(a6)                                ; 2C8EE estado
    lea.l   script_2D1FE(pc),a0                         ; 2C8F4 script_2D1FE
    move.l  a0,$28(a6)                                  ; 2C8F8 script
    move.b  #$7,$24(a6)                                 ; 2C8FC duracao_do_passo
    moveq   #$0,d0                                      ; 2C902
    move.b  d0,$23(a6)                                  ; 2C904 passo_do_script
    move.w  d0,$40(a6)                                  ; 2C908 vel_x
    move.w  d0,$42(a6)                                  ; 2C90C acel_x
    move.w  d0,$44(a6)                                  ; 2C910 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 2C914 vel_z
    move.w  d0,$4a(a6)                                  ; 2C918 alvo_vel_z
    move.w  #$10,$42(a6)                                ; 2C91C acel_x
    bclr.b  #$4,$58(a6)                                 ; 2C922 colisao

cauda_b_estado_24:
    cmpi.b  #$1,$23(a6)                                 ; 2C928 passo_do_script
    bcs.w   loc_2CC96                                   ; 2C92E
    bne.b   loc_2C94A                                   ; 2C932
    cmpi.b  #$1,$24(a6)                                 ; 2C934 duracao_do_passo
    bne.w   loc_2CC96                                   ; 2C93A
    move.w  #$fa00,$4c(a6)                              ; 2C93E vel_y
    bclr.b  #$4,$58(a6)                                 ; 2C944 colisao
loc_2C94A:
    btst.b  #$4,$58(a6)                                 ; 2C94A colisao
    bne.b   loc_2C980                                   ; 2C950
    move.b  #$ff,$24(a6)                                ; 2C952 duracao_do_passo
    move.b  #$2,$23(a6)                                 ; 2C958 passo_do_script
    tst.b   $4c(a6)                                     ; 2C95E vel_y
    bmi.b   loc_2C96A                                   ; 2C962
    move.b  #$3,$23(a6)                                 ; 2C964 passo_do_script
loc_2C96A:
    move.w  #$ff00,d1                                   ; 2C96A
    btst.b  #$7,$c(a6)                                  ; 2C96E direcao(b7)/costas(b4)
    bne.b   loc_2C978                                   ; 2C974
    neg.w   d1                                          ; 2C976
loc_2C978:
    move.w  d1,$44(a6)                                  ; 2C978 alvo_vel_x
    bra.w   loc_2CC96                                   ; 2C97C
loc_2C980:
    cmpi.b  #$4,$23(a6)                                 ; 2C980 passo_do_script
    beq.b   loc_2C9A2                                   ; 2C986
    move.b  #$4,$23(a6)                                 ; 2C988 passo_do_script
    move.b  #$7,$24(a6)                                 ; 2C98E duracao_do_passo
    moveq   #$0,d0                                      ; 2C994
    move.w  d0,$40(a6)                                  ; 2C996 vel_x
    move.w  d0,$42(a6)                                  ; 2C99A acel_x
    move.w  d0,$44(a6)                                  ; 2C99E alvo_vel_x
loc_2C9A2:
    cmpi.b  #$1,$24(a6)                                 ; 2C9A2 duracao_do_passo
    beq.w   loc_2CBB2                                   ; 2C9A8
    bra.w   loc_2CC96                                   ; 2C9AC

cauda_b_estado_25:
    move.w  $ec2a.w,d0                                  ; 2C9B0 contador_de_quadros
    andi.w  #$7,d0                                      ; 2C9B4
    cmp.b   $f(a6),d0                                   ; 2C9B8 fase_de_decisao
    beq.b   loc_2C9C2                                   ; 2C9BC
    moveq   #-$1,d3                                     ; 2C9BE
    rts                                                 ; 2C9C0
loc_2C9C2:
    lea.l   tabela_de_alcance_dos_golpes_cauda_b(pc),a1 ; 2C9C2 tabela_de_alcance_dos_golpes_cauda_b
    jmp     ia_escolhe_ataque.l                         ; 2C9C6
loc_2C9CC:
    lea.l   tabela_de_golpes_cauda_b(pc),a0             ; 2C9CC tabela_de_golpes_cauda_b
    add.w   d3,d3                                       ; 2C9D0
    add.w   d3,d3                                       ; 2C9D2
    movea.l (a0,d3.w),a0                                ; 2C9D4
    jmp     (a0)                                        ; 2C9D8

cauda_b_estado_40:
    move.b  #$f,$22(a6)                                 ; 2C9DA estado
    lea.l   cauda_b_estado_33(pc),a0                    ; 2C9E0 script_2D0A0
    move.l  a0,$28(a6)                                  ; 2C9E4 script
    move.b  #$1,$24(a6)                                 ; 2C9E8 duracao_do_passo
    moveq   #$0,d0                                      ; 2C9EE
    move.b  d0,$23(a6)                                  ; 2C9F0 passo_do_script
    move.w  d0,$40(a6)                                  ; 2C9F4 vel_x
    move.w  d0,$42(a6)                                  ; 2C9F8 acel_x
    move.w  d0,$44(a6)                                  ; 2C9FC alvo_vel_x
    move.w  d0,$46(a6)                                  ; 2CA00 vel_z
    move.w  d0,$48(a6)                                  ; 2CA04 acel_z
    move.w  d0,$4a(a6)                                  ; 2CA08 alvo_vel_z
    moveq   #-$5e,d0                                    ; 2CA0C
    jsr     toca_som.l                                  ; 2CA0E Poe o comando D0 na fila $EC40.

cauda_b_estado_15:
    tst.b   $23(a6)                                     ; 2CA14 passo_do_script
    bne.w   loc_2CC96                                   ; 2CA18
    cmpi.b  #$2,$24(a6)                                 ; 2CA1C duracao_do_passo
    bcs.w   loc_2CC96                                   ; 2CA22
    beq.w   loc_2C3D0                                   ; 2CA26
    bsr.w   cauda_b_estado_25                           ; 2CA2A
    tst.w   d3                                          ; 2CA2E
    bpl.w   loc_2C9CC                                   ; 2CA30
    bra.w   loc_2CC96                                   ; 2CA34

sub_2CA38:
    move.b  #$b,$22(a6)                                 ; 2CA38 estado
    lea.l   script_2D2B0(pc),a0                         ; 2CA3E script_2D2B0
    clr.b   $79(a6)                                     ; 2CA42 golpe_recebido
    move.l  a0,$28(a6)                                  ; 2CA46 script
    clr.b   $23(a6)                                     ; 2CA4A passo_do_script
    move.b  #$1,$24(a6)                                 ; 2CA4E duracao_do_passo
    moveq   #$0,d0                                      ; 2CA54
    move.b  d0,$7b(a6)                                  ; 2CA56 vulnerabilidade
    move.w  d0,$40(a6)                                  ; 2CA5A vel_x
    move.w  d0,$44(a6)                                  ; 2CA5E alvo_vel_x
    move.w  d0,$46(a6)                                  ; 2CA62 vel_z
    move.w  d0,$4a(a6)                                  ; 2CA66 alvo_vel_z
    bra.b   sub_2CA82                                   ; 2CA6A

cauda_b_estado_11:
    tst.b   $23(a6)                                     ; 2CA6C passo_do_script
    bne.w   loc_2CC96                                   ; 2CA70
    cmpi.b  #$2,$24(a6)                                 ; 2CA74 duracao_do_passo
    bne.w   loc_2CC96                                   ; 2CA7A
    bra.w   loc_2C3D0                                   ; 2CA7E

sub_2CA82:
    lea.l   $e500.w,a0                                  ; 2CA82 montarias_livres
    moveq   #$f,d0                                      ; 2CA86
    move.b  $8(a6),d1                                   ; 2CA88 numero_do_slot
loc_2CA8C:
    cmp.b   (a0),d1                                     ; 2CA8C
    beq.b   loc_2CA9A                                   ; 2CA8E
    addq.l  #$2,a0                                      ; 2CA90
    dbra    d0,loc_2CA8C                                ; 2CA92
    bra.w   cauda_b_estado_13                           ; 2CA96
loc_2CA9A:
    clr.w   (a0)                                        ; 2CA9A
    rts                                                 ; 2CA9C

sub_2CA9E:
    moveq   #-$6b,d0                                    ; 2CA9E
    move.b  #$6,$22(a6)                                 ; 2CAA0 estado
    lea.l   script_2D246(pc),a0                         ; 2CAA6 script_2D246
    move.b  #$ff,$7b(a6)                                ; 2CAAA vulnerabilidade
    clr.b   $79(a6)                                     ; 2CAB0 golpe_recebido
    move.l  a0,$28(a6)                                  ; 2CAB4 script
    jsr     toca_som.l                                  ; 2CAB8 Poe o comando D0 na fila $EC40.
    clr.b   $23(a6)                                     ; 2CABE passo_do_script
    move.b  #$1,$24(a6)                                 ; 2CAC2 duracao_do_passo
    moveq   #$0,d0                                      ; 2CAC8
    move.w  d0,$40(a6)                                  ; 2CACA vel_x
    move.w  d0,$44(a6)                                  ; 2CACE alvo_vel_x
    move.w  d0,$46(a6)                                  ; 2CAD2 vel_z
    move.w  d0,$4a(a6)                                  ; 2CAD6 alvo_vel_z
    rts                                                 ; 2CADA

cauda_b_estado_26:
    bsr.b   sub_2CA9E                                   ; 2CADC
    move.l  a6,-(a7)                                    ; 2CADE
    jsr     sub_0C18E.l                                 ; 2CAE0
    bcc.b   loc_2CB2E                                   ; 2CAE6
    movea.l (a7),a5                                     ; 2CAE8
    move.w  $10(a5),$2c(a6)                             ; 2CAEA x_base
    move.w  $14(a5),$30(a6)                             ; 2CAF0 z_base
    move.w  $18(a5),$34(a6)                             ; 2CAF6 y_base
    move.b  $c(a5),$c(a6)                               ; 2CAFC direcao(b7)/costas(b4)
    move.b  $f0(a5),$70(a6)                             ; 2CB02 energia
    move.b  $7a(a5),$7a(a6)                             ; 2CB08
    move.b  $5b(a5),$5b(a6)                             ; 2CB0E
    move.b  $bf(a5),d0                                  ; 2CB14
    move.b  d0,$3f(a6)                                  ; 2CB18 variante
    andi.w  #$f,d0                                      ; 2CB1C
    add.w   d0,d0                                       ; 2CB20
    add.w   d0,d0                                       ; 2CB22
    lea.l   tabela_2CD06(pc),a0                         ; 2CB24 tabela_2CD06
    movea.l (a0,d0.w),a0                                ; 2CB28
    jsr     (a0)                                        ; 2CB2C
loc_2CB2E:
    movea.l (a7)+,a6                                    ; 2CB2E
    rts                                                 ; 2CB30

cauda_b_estado_06:
    tst.b   $23(a6)                                     ; 2CB32 passo_do_script
    bne.w   loc_2CC96                                   ; 2CB36
    cmpi.b  #$2,$24(a6)                                 ; 2CB3A duracao_do_passo
    bne.w   loc_2CC96                                   ; 2CB40

cauda_b_estado_32:
    cmpi.w  #$654,$26(a6)                               ; 2CB44 temporizador
    bcs.b   loc_2CB52                                   ; 2CB4A
    move.w  #$654,$26(a6)                               ; 2CB4C temporizador
loc_2CB52:
    bset.b  #$2,$80(a6)                                 ; 2CB52 objeto_acoplado
    move.b  #$c,$22(a6)                                 ; 2CB58 estado
    lea.l   script_2D2EA(pc),a0                         ; 2CB5E script_2D2EA
    move.l  a0,$28(a6)                                  ; 2CB62 script
    clr.b   $23(a6)                                     ; 2CB66 passo_do_script
    move.b  #$1,$24(a6)                                 ; 2CB6A duracao_do_passo
    subq.w  #$1,$ed5a.w                                 ; 2CB70 inimigos_vivos
    lea.l   $e500.w,a0                                  ; 2CB74 montarias_livres
    moveq   #$f,d0                                      ; 2CB78
loc_2CB7A:
    tst.b   (a0)                                        ; 2CB7A
    beq.b   loc_2CB88                                   ; 2CB7C
    addq.l  #$2,a0                                      ; 2CB7E
    dbra    d0,loc_2CB7A                                ; 2CB80
    bra.w   cauda_b_estado_12                           ; 2CB84
loc_2CB88:
    move.b  $8(a6),(a0)+                                ; 2CB88 numero_do_slot
    clr.b   (a0)                                        ; 2CB8C

cauda_b_estado_12:
    cmpi.b  #$3,$65(a6)                                 ; 2CB8E
    bcc.b   loc_2CBAE                                   ; 2CB94
    cmpi.w  #$708,$26(a6)                               ; 2CB96 temporizador
    bcc.b   loc_2CBAE                                   ; 2CB9C
    moveq   #$1,d7                                      ; 2CB9E
    jsr     sub_0C9BC.l                                 ; 2CBA0
    bcs.w   sub_2CA82                                   ; 2CBA6
    bra.w   loc_2CC96                                   ; 2CBAA
loc_2CBAE:
    bsr.w   sub_2CA82                                   ; 2CBAE
loc_2CBB2:
    move.b  #$d,$22(a6)                                 ; 2CBB2 estado
    clr.b   $23(a6)                                     ; 2CBB8 passo_do_script
    move.b  #$1,$24(a6)                                 ; 2CBBC duracao_do_passo
    move.w  #$80,$42(a6)                                ; 2CBC2 acel_x
    move.w  #$80,$48(a6)                                ; 2CBC8 acel_z

cauda_b_estado_13:
    jsr     sub_0C0DA.l                                 ; 2CBCE
    moveq   #$8,d0                                      ; 2CBD4
    sub.w   $14(a6),d6                                  ; 2CBD6 z
    bcc.b   loc_2CBE0                                   ; 2CBDA
    neg.w   d6                                          ; 2CBDC
    moveq   #$4,d0                                      ; 2CBDE
loc_2CBE0:
    cmpi.w  #$8,d6                                      ; 2CBE0
    bcc.b   loc_2CBE8                                   ; 2CBE4
    moveq   #$0,d0                                      ; 2CBE6
loc_2CBE8:
    bset.b  #$1,d0                                      ; 2CBE8
    move.w  $ed32.w,d6                                  ; 2CBEC camera_x
    cmpi.w  #$1200,d6                                   ; 2CBF0
    bcs.b   loc_2CC06                                   ; 2CBF4
    cmpi.w  #$12c0,d6                                   ; 2CBF6
    bcc.b   loc_2CC0E                                   ; 2CBFA
    addi.w  #$a0,d6                                     ; 2CBFC
    sub.w   $10(a6),d6                                  ; 2CC00 x
    bcc.b   loc_2CC0E                                   ; 2CC04
loc_2CC06:
    bset.b  #$0,d0                                      ; 2CC06
    bclr.b  #$1,d0                                      ; 2CC0A
loc_2CC0E:
    move.w  d0,d6                                       ; 2CC0E
    lea.l   loc_2CD12(pc),a0                            ; 2CC10
    andi.w  #$f,d6                                      ; 2CC14
    add.w   d6,d6                                       ; 2CC18
    add.w   d6,d6                                       ; 2CC1A
    adda.w  d6,a0                                       ; 2CC1C
    move.w  (a0)+,d1                                    ; 2CC1E
    add.w   d1,d1                                       ; 2CC20
    add.w   d1,d1                                       ; 2CC22
    move.w  d1,$44(a6)                                  ; 2CC24 alvo_vel_x
    move.w  (a0)+,d1                                    ; 2CC28
    add.w   d1,d1                                       ; 2CC2A
    add.w   d1,d1                                       ; 2CC2C
    move.w  d1,$4a(a6)                                  ; 2CC2E alvo_vel_z
    lea.l   script_2CF94(pc),a0                         ; 2CC32 script_2CF94
    btst.b  #$2,d0                                      ; 2CC36
    bne.b   loc_2CC4A                                   ; 2CC3A
    lea.l   script_2CEC4(pc),a0                         ; 2CC3C script_2CEC4
    btst.b  #$3,d0                                      ; 2CC40
    bne.b   loc_2CC4A                                   ; 2CC44
    lea.l   script_2D064(pc),a0                         ; 2CC46 script_2D064
loc_2CC4A:
    move.l  a0,$28(a6)                                  ; 2CC4A script
    bset.b  #$7,$c(a6)                                  ; 2CC4E direcao(b7)/costas(b4)
    btst.b  #$1,d0                                      ; 2CC54
    bne.b   loc_2CC60                                   ; 2CC58
    bclr.b  #$7,$c(a6)                                  ; 2CC5A direcao(b7)/costas(b4)
loc_2CC60:
    move.b  $58(a6),d0                                  ; 2CC60 colisao
    andi.b  #$c0,d0                                     ; 2CC64
    beq.w   loc_2CC96                                   ; 2CC68
    cmpi.w  #$41,$66(a6)                                ; 2CC6C altura_do_degrau
    bcs.w   loc_2C8EE                                   ; 2CC72
    bra.w   loc_2CC96                                   ; 2CC76

sub_2CC7A:
    move.b  #$e,$22(a6)                                 ; 2CC7A estado
    rts                                                 ; 2CC80

cauda_b_estado_14:
    clr.b   $7b(a6)                                     ; 2CC82 vulnerabilidade
    clr.w   $0.w(a6)                                    ; 2CC86 flags
    jsr     libera_paleta.l                             ; 2CC8A Libera a linha de paleta do objeto.
    jmp     oculta_sprite.l                             ; 2CC90
loc_2CC96:
    jsr     acelera_x.l                                 ; 2CC96 Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z.l                                 ; 2CC9C Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade.l                                 ; 2CCA2 Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao.l                           ; 2CCA8 Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     colisao_cenario.l                           ; 2CCAE Compara com o mapa de alturas.
    jsr     ia_distancias.l                             ; 2CCB4 Distancia ao quadrado ate cada jogador e escolha do alvo.
    jsr     script_com_caixa_salvando.l                 ; 2CCBA Salva a posicao base e cai em $BD66.
    jsr     sub_0ADB2.l                                 ; 2CCC0
    tst.b   d0                                          ; 2CCC6
    beq.b   loc_2CCD8                                   ; 2CCC8
    cmpi.b  #$3,$22(a6)                                 ; 2CCCA estado
    bne.b   loc_2CCD8                                   ; 2CCD0
    move.b  #$1,$25(a6)                                 ; 2CCD2
loc_2CCD8:
    jmp     desenha_base_centro.l                       ; 2CCD8
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 2CCDE
    dc.w    $4E71,$4E71,$4E71,$4E71                     ; 2CCEE
loc_2CCF6:
    dc.w    $2900,$1900,$2100,$1100,$0D00,$1D00,$1500,$2500; 2CCF6
tabela_2CD06:
    dc.l    sub_2181C
    dc.l    sub_21838
    dc.l    sub_229B2
loc_2CD12:
    dc.w    $0000,$0000,$0180,$0000,$FE80,$0000,$0000,$0000; 2CD12
    dc.w    $0000,$FE80,$0110,$FEF0,$FEF0,$FEF0,$0000,$0000; 2CD22
    dc.w    $0000,$0180,$0110,$0110,$FEF0,$0110,$0000,$0000; 2CD32
    dc.w    $0000,$0000,$0000,$0000,$0000,$0000,$0000,$0000; 2CD42
tabela_de_estados_cauda_b:
    dc.l    cauda_b_estado_00
    dc.l    cauda_b_estado_01
    dc.l    cauda_b_estado_02
    dc.l    cauda_b_estado_03
    dc.l    cauda_b_estado_04
    dc.l    cauda_b_estado_04
    dc.l    cauda_b_estado_06
    dc.l    cauda_b_estado_06
    dc.l    cauda_b_estado_06
    dc.l    cauda_b_estado_06
    dc.l    cauda_b_estado_06
    dc.l    cauda_b_estado_11
    dc.l    cauda_b_estado_12
    dc.l    cauda_b_estado_13
    dc.l    cauda_b_estado_14
    dc.l    cauda_b_estado_15
    dc.l    cauda_b_estado_15
    dc.l    cauda_b_estado_15
    dc.l    cauda_b_estado_15
    dc.l    cauda_b_estado_15
    dc.l    cauda_b_estado_15
    dc.l    cauda_b_estado_15
    dc.l    cauda_b_estado_15
    dc.l    cauda_b_estado_15
    dc.l    cauda_b_estado_24
    dc.l    cauda_b_estado_25
tabela_de_reacoes_cauda_b:
    dc.l    cauda_b_estado_26
    dc.l    cauda_b_estado_26
    dc.l    cauda_b_estado_26
    dc.l    cauda_b_estado_26
    dc.l    cauda_b_estado_26
    dc.l    cauda_b_estado_26
    dc.l    cauda_b_estado_32
tabela_de_alcance_dos_golpes_cauda_b:
    dc.w    $0002,$D0A0,$0002,$D0A0,$0002,$D0A0,$0002,$D0A0; 2CDD6
    dc.w    $0002,$D0A0,$0002,$D0A0,$0002,$D0A0         ; 2CDE6
tabela_de_golpes_cauda_b:
    dc.l    cauda_b_estado_40
    dc.l    cauda_b_estado_40
    dc.l    cauda_b_estado_40
    dc.l    cauda_b_estado_40
    dc.l    cauda_b_estado_40
    dc.l    cauda_b_estado_40
    dc.l    cauda_b_estado_40
    dc.w    $0000,$00FF,$0000,$0000                     ; 2CE0E
script_2CE16:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $01,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$BF     ; dur 1 dx -8 dy 0 quadro 191
    dc.w    $82E9,$08F9,$0000,$00FF,$0000,$0000         ; 2CE24
script_2CE30:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $06,$01,$FF,$F6,$00,$06,$FE,$16,$BE,$FA,$00,$B5     ; dur 6 dx -10 dy 6 quadro 181
    dc.b    $06,$01,$FF,$F9,$00,$05,$FB,$13,$BF,$FB,$00,$B6     ; dur 6 dx -7 dy 5 quadro 182
    dc.b    $06,$01,$FF,$FA,$00,$02,$FA,$12,$C2,$FE,$00,$B7     ; dur 6 dx -6 dy 2 quadro 183
    dc.b    $06,$01,$FF,$F9,$00,$00,$FB,$13,$C4,$00,$00,$B8     ; dur 6 dx -7 dy 0 quadro 184
    dc.w    $82E7,$08F4,$82E7,$06F5,$82E7,$06F7,$82E7,$07FA; 2CE62
    dc.w    $0000,$00FF,$0000,$0000                     ; 2CE72
script_2CE7A:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $06,$01,$FF,$F9,$00,$00,$FB,$13,$C4,$00,$00,$B8     ; dur 6 dx -7 dy 0 quadro 184
    dc.b    $06,$01,$FF,$FA,$00,$02,$FA,$12,$C2,$FE,$00,$B7     ; dur 6 dx -6 dy 2 quadro 183
    dc.b    $06,$01,$FF,$F9,$00,$05,$FB,$13,$BF,$FB,$00,$B6     ; dur 6 dx -7 dy 5 quadro 182
    dc.b    $06,$01,$FF,$F6,$00,$06,$FE,$16,$BE,$FA,$00,$B5     ; dur 6 dx -10 dy 6 quadro 181
    dc.w    $82E7,$07FA,$82E7,$06F7,$82E7,$06F5,$82E7,$08F4; 2CEAC
    dc.w    $0000,$00FF,$0000,$0000                     ; 2CEBC
script_2CEC4:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $04,$01,$FF,$F6,$00,$06,$0A,$0A,$22,$22,$00,$B5     ; dur 4 dx -10 dy 6 quadro 181
    dc.b    $04,$01,$FF,$F9,$00,$05,$07,$07,$23,$23,$00,$B6     ; dur 4 dx -7 dy 5 quadro 182
    dc.b    $04,$01,$FF,$FA,$00,$02,$06,$06,$26,$26,$00,$B7     ; dur 4 dx -6 dy 2 quadro 183
    dc.b    $04,$01,$FF,$F9,$00,$00,$07,$07,$28,$28,$00,$B8     ; dur 4 dx -7 dy 0 quadro 184
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2CEF6
script_2CF00:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $06,$01,$FF,$FB,$00,$03,$F9,$11,$C1,$FD,$00,$B9     ; dur 6 dx -5 dy 3 quadro 185
    dc.b    $06,$01,$FF,$F9,$00,$04,$FB,$13,$C0,$FC,$00,$BA     ; dur 6 dx -7 dy 4 quadro 186
    dc.b    $06,$01,$FF,$FD,$00,$04,$F7,$0F,$C0,$FC,$00,$BB     ; dur 6 dx -3 dy 4 quadro 187
    dc.b    $06,$01,$FF,$FA,$00,$04,$FA,$12,$C0,$FC,$00,$BC     ; dur 6 dx -6 dy 4 quadro 188
    dc.w    $82E8,$02F4,$82E8,$04F4,$82E8,$01F3,$82E8,$03F4; 2CF32
    dc.w    $0000,$00FF,$0000,$0000                     ; 2CF42
script_2CF4A:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $06,$01,$FF,$FA,$00,$04,$FA,$12,$C0,$FC,$00,$BC     ; dur 6 dx -6 dy 4 quadro 188
    dc.b    $06,$01,$FF,$FD,$00,$04,$F7,$0F,$C0,$FC,$00,$BB     ; dur 6 dx -3 dy 4 quadro 187
    dc.b    $06,$01,$FF,$F9,$00,$04,$FB,$13,$C0,$FC,$00,$BA     ; dur 6 dx -7 dy 4 quadro 186
    dc.b    $06,$01,$FF,$FB,$00,$03,$F9,$11,$C1,$FD,$00,$B9     ; dur 6 dx -5 dy 3 quadro 185
    dc.w    $82E8,$04F4,$82E8,$03F3,$82E8,$05F4,$82E8,$01F4; 2CF7C
    dc.w    $0000,$00FF,$0000,$0000                     ; 2CF8C
script_2CF94:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $04,$01,$FF,$FB,$00,$03,$05,$05,$25,$25,$00,$B9     ; dur 4 dx -5 dy 3 quadro 185
    dc.b    $04,$01,$FF,$F9,$00,$04,$07,$07,$24,$24,$00,$BA     ; dur 4 dx -7 dy 4 quadro 186
    dc.b    $04,$01,$FF,$FD,$00,$04,$03,$03,$24,$24,$00,$BB     ; dur 4 dx -3 dy 4 quadro 187
    dc.b    $04,$01,$FF,$FA,$00,$04,$06,$06,$24,$24,$00,$BC     ; dur 4 dx -6 dy 4 quadro 188
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2CFC6
script_2CFD0:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $06,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$BD     ; dur 6 dx -8 dy 0 quadro 189
    dc.b    $06,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$C2     ; dur 6 dx -8 dy 0 quadro 194
    dc.b    $06,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$BE     ; dur 6 dx -8 dy 0 quadro 190
    dc.b    $06,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$C3     ; dur 6 dx -8 dy 0 quadro 195
    dc.w    $82E9,$08F9,$82E9,$08F9,$82E9,$08F9,$82E9,$08F9; 2D002
    dc.w    $0000,$00FF,$0000,$0000                     ; 2D012
script_2D01A:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $04,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$BD     ; dur 4 dx -8 dy 0 quadro 189
    dc.b    $04,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$C2     ; dur 4 dx -8 dy 0 quadro 194
    dc.b    $04,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$BE     ; dur 4 dx -8 dy 0 quadro 190
    dc.b    $04,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$C3     ; dur 4 dx -8 dy 0 quadro 195
    dc.w    $82E9,$08F9,$82E9,$08F9,$82E9,$08F9,$82E9,$08F9; 2D04C
    dc.w    $0000,$00FF,$0000,$0000                     ; 2D05C
script_2D064:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $04,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$BD     ; dur 4 dx -8 dy 0 quadro 189
    dc.b    $04,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$C2     ; dur 4 dx -8 dy 0 quadro 194
    dc.b    $04,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$BE     ; dur 4 dx -8 dy 0 quadro 190
    dc.b    $04,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$C3     ; dur 4 dx -8 dy 0 quadro 195
    dc.w    $FFFF,$0508,$0005,$F828,$F8FE               ; 2D096

cauda_b_estado_33:
* script de 12 bytes por passo, 13 passos
    dc.w    13
    dc.b    $08,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$BF     ; dur 8 dx -8 dy 0 quadro 191
    dc.b    $08,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$BF     ; dur 8 dx -8 dy 0 quadro 191
    dc.b    $04,$01,$FF,$F2,$00,$00,$02,$1A,$C4,$00,$00,$C4     ; dur 4 dx -14 dy 0 quadro 196
    dc.b    $04,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$00,$C5     ; dur 4 dx -6 dy 0 quadro 197
    dc.b    $04,$01,$00,$08,$00,$00,$EC,$04,$C4,$00,$00,$C6     ; dur 4 dx 8 dy 0 quadro 198
    dc.b    $01,$01,$00,$14,$00,$00,$E0,$F8,$C4,$00,$00,$C7     ; dur 1 dx 20 dy 0 quadro 199
    dc.b    $03,$01,$00,$14,$00,$00,$E0,$F8,$C4,$00,$00,$C7     ; dur 3 dx 20 dy 0 quadro 199
    dc.b    $08,$00,$00,$08,$00,$00,$EC,$04,$C4,$00,$00,$BF     ; dur 8 dx 8 dy 0 quadro 191
    dc.b    $04,$00,$00,$0E,$00,$00,$E6,$FE,$C4,$00,$00,$C4     ; dur 4 dx 14 dy 0 quadro 196
    dc.b    $04,$00,$00,$06,$00,$00,$EE,$06,$C4,$00,$00,$C5     ; dur 4 dx 6 dy 0 quadro 197
    dc.b    $04,$00,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$C6     ; dur 4 dx -8 dy 0 quadro 198
    dc.b    $04,$00,$FF,$EC,$00,$00,$08,$20,$C4,$00,$00,$C7     ; dur 4 dx -20 dy 0 quadro 199
    dc.b    $08,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$BF     ; dur 8 dx -8 dy 0 quadro 191
    dc.w    $82E9,$08F9,$82E9,$08F9,$82E8,$0EF5,$02E8,$06F5; 2D13E
    dc.w    $02E9,$F8F9,$02E9,$ECF9,$02E9,$ECF9,$02E9,$F8F9; 2D14E
    dc.w    $82E8,$F2F5,$82E8,$FAF5,$82E9,$08F9,$82E9,$14F9; 2D15E
    dc.w    $82E9,$08F9,$0504,$0000,$102E,$E0F8         ; 2D16E
script_2D17A:
* script de 12 bytes por passo, 2 passos
    dc.w    2
    dc.b    $FF,$01,$FF,$EC,$00,$00,$08,$20,$C4,$00,$00,$CA     ; dur 255 dx -20 dy 0 quadro 202
    dc.b    $08,$01,$00,$00,$00,$0C,$F4,$0C,$B8,$F4,$00,$C8     ; dur 8 dx 0 dy 12 quadro 200
    dc.w    $82EA,$0800,$82EA,$FEF4,$0000,$00FF,$0000,$0000; 2D194
script_2D1A4:
* script de 12 bytes por passo, 5 passos
    dc.w    5
    dc.b    $04,$01,$00,$00,$00,$00,$F4,$0C,$C4,$00,$00,$C8     ; dur 4 dx 0 dy 0 quadro 200
    dc.b    $02,$01,$00,$00,$00,$00,$F4,$0C,$C4,$00,$00,$C8     ; dur 2 dx 0 dy 0 quadro 200
    dc.b    $3C,$01,$00,$06,$00,$04,$EE,$06,$C0,$FC,$00,$C9     ; dur 60 dx 6 dy 4 quadro 201
    dc.b    $3C,$01,$00,$06,$00,$04,$EE,$06,$C0,$FC,$00,$C9     ; dur 60 dx 6 dy 4 quadro 201
    dc.b    $02,$01,$00,$00,$00,$00,$F4,$0C,$C4,$00,$00,$C8     ; dur 2 dx 0 dy 0 quadro 200
    dc.w    $82EA,$FEF4,$82EA,$FE04,$82EA,$F2E9,$82EA,$F2E9; 2D1E2
    dc.w    $82EA,$FE04,$0000,$00FF,$0000,$0000         ; 2D1F2
script_2D1FE:
* script de 12 bytes por passo, 5 passos
    dc.w    5
    dc.b    $04,$01,$00,$00,$00,$00,$F4,$0C,$C4,$00,$00,$C8     ; dur 4 dx 0 dy 0 quadro 200
    dc.b    $02,$01,$00,$00,$00,$00,$F4,$0C,$C4,$00,$00,$C8     ; dur 2 dx 0 dy 0 quadro 200
    dc.b    $3C,$01,$00,$06,$00,$04,$EE,$06,$C0,$FC,$00,$C9     ; dur 60 dx 6 dy 4 quadro 201
    dc.b    $3C,$01,$00,$06,$00,$04,$EE,$06,$C0,$FC,$00,$C9     ; dur 60 dx 6 dy 4 quadro 201
    dc.b    $02,$01,$00,$00,$00,$00,$F4,$0C,$C4,$00,$00,$C8     ; dur 2 dx 0 dy 0 quadro 200
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2D23C
script_2D246:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $1E,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$BF     ; dur 30 dx -8 dy 0 quadro 191
    dc.b    $04,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$BF     ; dur 4 dx -8 dy 0 quadro 191
    dc.b    $04,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$C0     ; dur 4 dx -8 dy 0 quadro 192
    dc.b    $04,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$C1     ; dur 4 dx -8 dy 0 quadro 193
    dc.b    $08,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$C1     ; dur 8 dx -8 dy 0 quadro 193
    dc.b    $0C,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$C0     ; dur 12 dx -8 dy 0 quadro 192
    dc.w    $8000,$0000,$82E9,$04F9,$8000,$0000,$8000,$0000; 2D290
    dc.w    $8000,$0000,$8000,$0000,$0000,$00FF,$0000,$0000; 2D2A0
script_2D2B0:
* script de 12 bytes por passo, 3 passos
    dc.w    3
    dc.b    $0A,$01,$FF,$F6,$00,$06,$FE,$16,$BE,$FA,$00,$B5     ; dur 10 dx -10 dy 6 quadro 181
    dc.b    $08,$01,$FF,$FC,$00,$00,$04,$04,$28,$28,$00,$CB     ; dur 8 dx -4 dy 0 quadro 203
    dc.b    $08,$01,$FF,$FC,$00,$00,$04,$04,$28,$28,$00,$CB     ; dur 8 dx -4 dy 0 quadro 203
    dc.w    $82E7,$07F4,$82EB,$0300,$82EC,$0900,$0000,$00FF; 2D2D6
    dc.w    $0000,$0000                                 ; 2D2E6
script_2D2EA:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $0C,$01,$FF,$FC,$00,$00,$04,$04,$28,$28,$00,$CB     ; dur 12 dx -4 dy 0 quadro 203
    dc.w    $FFFF,$4E71,$4E71,$7079,$1D7C,$0008,$00F0   ; 2D2F8
    bsr.b   sub_2D358                                   ; 2D306
    move.b  #$20,$bf(a6)                                ; 2D308 acoplado.variante
    rts                                                 ; 2D30E
    moveq   #$78,d0                                     ; 2D310
    move.b  #$10,$f0(a6)                                ; 2D312 acoplado.energia
    bsr.b   sub_2D358                                   ; 2D318
    move.b  #$21,$bf(a6)                                ; 2D31A acoplado.variante
    rts                                                 ; 2D320
    moveq   #$77,d0                                     ; 2D322
    move.b  #$10,$f0(a6)                                ; 2D324 acoplado.energia
    bsr.b   sub_2D358                                   ; 2D32A
    move.b  #$22,$bf(a6)                                ; 2D32C acoplado.variante
    rts                                                 ; 2D332
    moveq   #$7b,d0                                     ; 2D334
    move.b  #$10,$f0(a6)                                ; 2D336 acoplado.energia
    bsr.b   sub_2D358                                   ; 2D33C
    move.b  #$23,$bf(a6)                                ; 2D33E acoplado.variante
    rts                                                 ; 2D344
    moveq   #$0,d0                                      ; 2D346
    move.b  #$18,$f0(a6)                                ; 2D348 acoplado.energia
    bsr.b   sub_2D358                                   ; 2D34E
    move.b  #$24,$bf(a6)                                ; 2D350 acoplado.variante
    rts                                                 ; 2D356

sub_2D358:
    move.w  d0,-(a7)                                    ; 2D358
    lea.l   montaria_de_cauda_c(pc),a0                  ; 2D35A montaria_de_cauda_c
    move.l  a0,$2(a6)                                   ; 2D35E manipulador
    lea.l   script_2DEDC(pc),a0                         ; 2D362 script_2DEDC
    move.l  a0,$28(a6)                                  ; 2D366 script
    move.w  #$f40c,$52(a6)                              ; 2D36A
    move.b  #$23,$b(a6)                                 ; 2D370 paleta
    move.b  #$1,$24(a6)                                 ; 2D376 duracao_do_passo
    move.b  #$20,$70(a6)                                ; 2D37C energia
    move.b  #$10,$73(a6)                                ; 2D382 golpes_que_da
    move.b  #$30,$72(a6)                                ; 2D388 golpes_que_recebe
    jsr     aloca_paleta.l                              ; 2D38E Procura ou carrega a paleta +$0B numa das linhas do hardware.
    jsr     sub_0C174.l                                 ; 2D394
    move.w  (a7)+,d0                                    ; 2D39A
    jmp     monta_cavaleiro.l                           ; 2D39C

* Manipulador de objeto.
montaria_de_cauda_c:
    tst.b   $ec9f.w                                     ; 2D3A2 magia_em_curso
    beq.b   loc_2D3AE                                   ; 2D3A6
    jmp     sub_0A8A0.l                                 ; 2D3A8
loc_2D3AE:
    tst.b   $64(a6)                                     ; 2D3AE espera
    beq.b   loc_2D3D0                                   ; 2D3B2
    subq.b  #$1,$64(a6)                                 ; 2D3B4 espera
    move.b  $58(a6),d0                                  ; 2D3B8 colisao
    andi.b  #$c0,d0                                     ; 2D3BC
    bne.b   loc_2D3D0                                   ; 2D3C0
    cmpi.b  #$8,$64(a6)                                 ; 2D3C2 espera
    bcs.b   loc_2D3D0                                   ; 2D3C8
    move.b  #$7,$64(a6)                                 ; 2D3CA espera
loc_2D3D0:
    bclr.b  #$2,$0.w(a6)                                ; 2D3D0 flags
    beq.b   loc_2D3EC                                   ; 2D3D6
    jmp     sub_0CBD2.l                                 ; 2D3D8
    bsr.w   sub_2DAF6                                   ; 2D3DE
    move.b  $8b(a6),d0                                  ; 2D3E2 acoplado.paleta
    jsr     monta_cavaleiro.l                           ; 2D3E6 Mostra o cavaleiro sobre a montaria.
loc_2D3EC:
    jsr     restaura_posicao.l                          ; 2D3EC Volta a posicao base antes do deslocamento do script.
    jsr     ia_sorteia_temperamento.l                   ; 2D3F2 A cada 128 quadros troca +$3D.
    addq.w  #$1,$26(a6)                                 ; 2D3F8 temporizador
    bclr.b  #$7,$d(a6)                                  ; 2D3FC
    tst.b   $79(a6)                                     ; 2D402 golpe_recebido
    beq.b   loc_2D42E                                   ; 2D406
    tst.b   $7b(a6)                                     ; 2D408 vulnerabilidade
    bpl.b   loc_2D418                                   ; 2D40C
    clr.b   $79(a6)                                     ; 2D40E golpe_recebido
    clr.b   $7a(a6)                                     ; 2D412
    bra.b   loc_2D42E                                   ; 2D416
loc_2D418:
    lea.l   tabela_de_reacoes_cauda_c(pc),a0            ; 2D418 tabela_de_reacoes_cauda_c
    moveq   #$0,d0                                      ; 2D41C
    move.b  $79(a6),d0                                  ; 2D41E golpe_recebido
    subq.w  #$1,d0                                      ; 2D422
    add.w   d0,d0                                       ; 2D424
    add.w   d0,d0                                       ; 2D426
    movea.l (a0,d0.w),a0                                ; 2D428
    jsr     (a0)                                        ; 2D42C
loc_2D42E:
    btst.b  #$3,$0.w(a6)                                ; 2D42E flags
    bne.b   loc_2D472                                   ; 2D434
    cmpi.b  #$c,$22(a6)                                 ; 2D436 estado
    bne.b   loc_2D442                                   ; 2D43C
    addq.w  #$8,$26(a6)                                 ; 2D43E temporizador
loc_2D442:
    cmpi.b  #$d,$22(a6)                                 ; 2D442 estado
    beq.b   loc_2D46E                                   ; 2D448
    cmpi.b  #$e,$22(a6)                                 ; 2D44A estado
    beq.b   loc_2D472                                   ; 2D450
    cmpi.w  #$1500,$54(a6)                              ; 2D452 altura_do_chao
    bcs.b   loc_2D472                                   ; 2D458
    cmpi.w  #$1400,$18(a6)                              ; 2D45A y
    bcs.b   loc_2D472                                   ; 2D460
    subq.w  #$1,$ed5a.w                                 ; 2D462 inimigos_vivos
    moveq   #$2,d1                                      ; 2D466
    jsr     ia_perde_registro.l                         ; 2D468 Libera o registro e conta a derrota.
loc_2D46E:
    bsr.w   sub_2DD38                                   ; 2D46E
loc_2D472:
    moveq   #$0,d6                                      ; 2D472
    moveq   #$0,d7                                      ; 2D474
    movea.w $38(a6),a4                                  ; 2D476 registro_de_ia
    lea.l   tabela_de_estados_cauda_c(pc),a0            ; 2D47A tabela_de_estados_cauda_c
    moveq   #$0,d0                                      ; 2D47E
    move.b  $22(a6),d0                                  ; 2D480 estado
    add.w   d0,d0                                       ; 2D484
    add.w   d0,d0                                       ; 2D486
    movea.l (a0,d0.w),a0                                ; 2D488
    jmp     (a0)                                        ; 2D48C
loc_2D48E:
    move.b  #$0,$22(a6)                                 ; 2D48E estado
    lea.l   script_2DEDC(pc),a0                         ; 2D494 script_2DEDC
    move.l  a0,$28(a6)                                  ; 2D498 script
    clr.b   $23(a6)                                     ; 2D49C passo_do_script
    move.b  #$1,$24(a6)                                 ; 2D4A0 duracao_do_passo
    moveq   #$0,d0                                      ; 2D4A6
    move.w  d0,$40(a6)                                  ; 2D4A8 vel_x
    move.w  d0,$44(a6)                                  ; 2D4AC alvo_vel_x
    move.w  d0,$46(a6)                                  ; 2D4B0 vel_z
    move.w  d0,$4a(a6)                                  ; 2D4B4 alvo_vel_z

cauda_c_estado_00:
    tst.w   $74(a6)                                     ; 2D4B8 parametro_de_aparicao
    beq.b   loc_2D4E4                                   ; 2D4BC
    cmpi.w  #$1000,$74(a6)                              ; 2D4BE parametro_de_aparicao
    bcs.b   loc_2D4D8                                   ; 2D4C4
    move.w  $74(a6),d0                                  ; 2D4C6 parametro_de_aparicao
    andi.w  #$f,d0                                      ; 2D4CA
    cmp.w   $ed5a.w,d0                                  ; 2D4CE inimigos_vivos
    bcc.b   loc_2D4E0                                   ; 2D4D2
    bra.w   loc_2DD54                                   ; 2D4D4
loc_2D4D8:
    subq.w  #$1,$74(a6)                                 ; 2D4D8 parametro_de_aparicao
    bra.w   loc_2DD54                                   ; 2D4DC
loc_2D4E0:
    clr.w   $74(a6)                                     ; 2D4E0 parametro_de_aparicao
loc_2D4E4:
    bsr.w   cauda_c_estado_25                           ; 2D4E4
    tst.w   d3                                          ; 2D4E8
    bpl.w   loc_2DA8A                                   ; 2D4EA
    tst.b   $1(a4)                                      ; 2D4EE
    beq.w   loc_2DD54                                   ; 2D4F2
loc_2D4F6:
    move.b  #$1,$22(a6)                                 ; 2D4F6 estado
    clr.b   $23(a6)                                     ; 2D4FC passo_do_script
    move.b  #$1,$24(a6)                                 ; 2D500 duracao_do_passo
    moveq   #$20,d0                                     ; 2D506
    move.w  d0,$42(a6)                                  ; 2D508 acel_x
    move.w  d0,$48(a6)                                  ; 2D50C acel_z

cauda_c_estado_01:
    bsr.w   cauda_c_estado_25                           ; 2D510
    tst.w   d3                                          ; 2D514
    bpl.w   loc_2DA8A                                   ; 2D516
    cmpi.b  #$1,$24(a6)                                 ; 2D51A duracao_do_passo
    bne.w   loc_2DD54                                   ; 2D520
    tst.b   $1(a4)                                      ; 2D524
    beq.w   loc_2D48E                                   ; 2D528
    move.b  $8(a6),d0                                   ; 2D52C numero_do_slot
    lea.l   $c000.w,a5                                  ; 2D530 objetos
    move.w  #$ffd0,d7                                   ; 2D534
    cmp.b   $ed5c.w,d0                                  ; 2D538 vaga_p1_esquerda
    beq.w   loc_2D5F0                                   ; 2D53C
    move.w  #$30,d7                                     ; 2D540
    cmp.b   $ed5d.w,d0                                  ; 2D544 vaga_p1_direita
    beq.w   loc_2D5F0                                   ; 2D548
    lea.l   $c200.w,a5                                  ; 2D54C objeto_jogador2
    move.w  #$ffd0,d7                                   ; 2D550
    cmp.b   $ed5e.w,d0                                  ; 2D554 vaga_p2_esquerda
    beq.w   loc_2D5F0                                   ; 2D558
    move.w  #$30,d7                                     ; 2D55C
    cmp.b   $ed5f.w,d0                                  ; 2D560 vaga_p2_direita
    beq.w   loc_2D5F0                                   ; 2D564
    moveq   #$0,d7                                      ; 2D568
    move.w  #$2,d0                                      ; 2D56A
    move.w  #$6,d3                                      ; 2D56E
    lea.l   $ed5c.w,a0                                  ; 2D572 vaga_p1_esquerda
    lea.l   $c200.w,a3                                  ; 2D576 objeto_jogador2
    lea.l   $c000.w,a5                                  ; 2D57A objetos
    cmpi.b  #$2,$1(a4)                                  ; 2D57E
    beq.b   loc_2D59A                                   ; 2D584
    move.w  #$6,d0                                      ; 2D586
    move.w  #$2,d3                                      ; 2D58A
    lea.l   $ed5e.w,a0                                  ; 2D58E vaga_p2_esquerda
    lea.l   $c000.w,a3                                  ; 2D592 objetos
    lea.l   $c200.w,a5                                  ; 2D596 objeto_jogador2
loc_2D59A:
    tst.w   (a4,d0.w)                                   ; 2D59A
    bmi.b   loc_2D5A8                                   ; 2D59E
    tst.b   (a0)+                                       ; 2D5A0
    beq.b   loc_2D5F0                                   ; 2D5A2
    tst.b   (a0)+                                       ; 2D5A4
    beq.b   loc_2D5F0                                   ; 2D5A6
loc_2D5A8:
    movea.l a3,a5                                       ; 2D5A8
    move.w  $2c(a5),d1                                  ; 2D5AA
    sub.w   $2c(a6),d1                                  ; 2D5AE x_base
    move.w  $30(a5),d2                                  ; 2D5B2
    sub.w   $30(a6),d2                                  ; 2D5B6 z_base
    move.l  (a4,d3.w),d0                                ; 2D5BA
    lea.l   loc_2DDB4(pc),a1                            ; 2D5BE
    moveq   #$0,d3                                      ; 2D5C2
    move.b  $3d(a6),d3                                  ; 2D5C4 temperamento
    add.w   d3,d3                                       ; 2D5C8
    add.b   $8(a6),d3                                   ; 2D5CA numero_do_slot
    andi.w  #$e,d3                                      ; 2D5CE
    move.w  (a1,d3.w),d3                                ; 2D5D2
    sub.l   d0,d3                                       ; 2D5D6
    bcs.b   loc_2D644                                   ; 2D5D8
    neg.w   d1                                          ; 2D5DA
    neg.w   d2                                          ; 2D5DC
    cmpi.w  #$200,d3                                    ; 2D5DE
    bcc.b   loc_2D644                                   ; 2D5E2
    clr.w   $44(a6)                                     ; 2D5E4 alvo_vel_x
    clr.w   $4a(a6)                                     ; 2D5E8 alvo_vel_z
    bra.w   loc_2D6E4                                   ; 2D5EC
loc_2D5F0:
    move.w  $2c(a5),d1                                  ; 2D5F0
    add.w   d7,d1                                       ; 2D5F4
    sub.w   $2c(a6),d1                                  ; 2D5F6 x_base
    move.w  $30(a5),d2                                  ; 2D5FA
    sub.w   $30(a6),d2                                  ; 2D5FE z_base
    move.w  d2,d3                                       ; 2D602
    bpl.b   loc_2D608                                   ; 2D604
    neg.w   d3                                          ; 2D606
loc_2D608:
    cmpi.w  #$3,d3                                      ; 2D608
    bcc.b   loc_2D644                                   ; 2D60C
    tst.w   d7                                          ; 2D60E
    beq.b   loc_2D644                                   ; 2D610
    bpl.b   loc_2D61A                                   ; 2D612
    move.w  d1,d3                                       ; 2D614
    bmi.b   loc_2D644                                   ; 2D616
    bra.b   loc_2D620                                   ; 2D618
loc_2D61A:
    move.w  d1,d3                                       ; 2D61A
    bpl.b   loc_2D644                                   ; 2D61C
    neg.w   d3                                          ; 2D61E
loc_2D620:
    cmpi.w  #$50,d3                                     ; 2D620
    bcs.b   loc_2D644                                   ; 2D624
    tst.b   $64(a6)                                     ; 2D626 espera
    bne.b   loc_2D644                                   ; 2D62A
    move.w  $ed32.w,d4                                  ; 2D62C camera_x
    addi.w  #$a0,d4                                     ; 2D630
    sub.w   $2c(a6),d4                                  ; 2D634 x_base
    bpl.b   loc_2D63C                                   ; 2D638
    neg.w   d4                                          ; 2D63A
loc_2D63C:
    cmpi.w  #$80,d4                                     ; 2D63C
    bcs.w   loc_2D7C0                                   ; 2D640
loc_2D644:
    moveq   #$0,d6                                      ; 2D644
    tst.w   d7                                          ; 2D646
    bmi.b   loc_2D650                                   ; 2D648
    bne.b   loc_2D65C                                   ; 2D64A
    tst.w   d1                                          ; 2D64C
    bpl.b   loc_2D65C                                   ; 2D64E
loc_2D650:
    bsr.b   sub_2D66C                                   ; 2D650
    tst.w   d0                                          ; 2D652
    bmi.w   loc_2D7AA                                   ; 2D654
    bra.w   loc_2D6E4                                   ; 2D658
loc_2D65C:
    neg.w   d1                                          ; 2D65C
    bsr.b   sub_2D66C                                   ; 2D65E
    tst.w   d0                                          ; 2D660
    bmi.w   loc_2D7AA                                   ; 2D662
    neg.w   $44(a6)                                     ; 2D666 alvo_vel_x
    bra.b   loc_2D6E4                                   ; 2D66A

sub_2D66C:
    tst.w   d1                                          ; 2D66C
    bpl.b   sub_2D6B2                                   ; 2D66E
    tst.b   $64(a6)                                     ; 2D670 espera
    beq.b   loc_2D680                                   ; 2D674
    bsr.w   sub_2D6B2                                   ; 2D676
    neg.w   $44(a6)                                     ; 2D67A alvo_vel_x
    rts                                                 ; 2D67E
loc_2D680:
    neg.w   d1                                          ; 2D680
    cmpi.w  #$10,d1                                     ; 2D682
    bcc.b   loc_2D692                                   ; 2D686
    tst.w   d2                                          ; 2D688
    beq.b   sub_2D6B2                                   ; 2D68A
    bset.b  #$1,d6                                      ; 2D68C
    bra.b   loc_2D6B6                                   ; 2D690
loc_2D692:
    bset.b  #$1,d6                                      ; 2D692
    move.w  d2,d3                                       ; 2D696
    bpl.b   loc_2D69C                                   ; 2D698
    neg.w   d3                                          ; 2D69A
loc_2D69C:
    cmpi.w  #$10,d3                                     ; 2D69C
    bcs.b   loc_2D6AE                                   ; 2D6A0
    tst.b   d7                                          ; 2D6A2
    beq.b   loc_2D6C6                                   ; 2D6A4
    cmpi.w  #$50,d1                                     ; 2D6A6
    bcc.b   loc_2D6E0                                   ; 2D6AA
    bra.b   loc_2D6C6                                   ; 2D6AC
loc_2D6AE:
    neg.w   d2                                          ; 2D6AE
    bra.b   loc_2D6BA                                   ; 2D6B0

sub_2D6B2:
    bset.b  #$0,d6                                      ; 2D6B2
loc_2D6B6:
    tst.w   d2                                          ; 2D6B6
    beq.b   loc_2D6C6                                   ; 2D6B8
loc_2D6BA:
    bpl.b   loc_2D6C2                                   ; 2D6BA
    bset.b  #$2,d6                                      ; 2D6BC
    bra.b   loc_2D6C6                                   ; 2D6C0
loc_2D6C2:
    bset.b  #$3,d6                                      ; 2D6C2
loc_2D6C6:
    lea.l   loc_2DDD8(pc),a0                            ; 2D6C6
    andi.w  #$f,d6                                      ; 2D6CA
    add.w   d6,d6                                       ; 2D6CE
    add.w   d6,d6                                       ; 2D6D0
    adda.w  d6,a0                                       ; 2D6D2
    move.w  (a0)+,$44(a6)                               ; 2D6D4 alvo_vel_x
    move.w  (a0)+,$4a(a6)                               ; 2D6D8 alvo_vel_z
    moveq   #$0,d0                                      ; 2D6DC
    rts                                                 ; 2D6DE
loc_2D6E0:
    moveq   #-$1,d0                                     ; 2D6E0
    rts                                                 ; 2D6E2
loc_2D6E4:
    move.b  $58(a6),d0                                  ; 2D6E4 colisao
    andi.w  #$c0,d0                                     ; 2D6E8
    beq.b   loc_2D708                                   ; 2D6EC
    move.w  $40(a6),d1                                  ; 2D6EE vel_x
    btst.b  #$6,d0                                      ; 2D6F2
    bne.b   loc_2D6FA                                   ; 2D6F6
    neg.w   d1                                          ; 2D6F8
loc_2D6FA:
    tst.w   d1                                          ; 2D6FA
    bmi.b   loc_2D708                                   ; 2D6FC
    cmpi.w  #$41,$66(a6)                                ; 2D6FE altura_do_degrau
    bcs.w   loc_2D8CE                                   ; 2D704
loc_2D708:
    moveq   #$0,d1                                      ; 2D708
    move.w  $2c(a5),d0                                  ; 2D70A
    sub.w   $2c(a6),d0                                  ; 2D70E x_base
    beq.b   loc_2D736                                   ; 2D712
    tst.w   d0                                          ; 2D714
    bpl.b   loc_2D728                                   ; 2D716
    bset.b  #$7,$c(a6)                                  ; 2D718 direcao(b7)/costas(b4)
    tst.w   $44(a6)                                     ; 2D71E alvo_vel_x
    bmi.b   loc_2D736                                   ; 2D722
    moveq   #$1,d1                                      ; 2D724
    bra.b   loc_2D736                                   ; 2D726
loc_2D728:
    bclr.b  #$7,$c(a6)                                  ; 2D728 direcao(b7)/costas(b4)
    tst.w   $44(a6)                                     ; 2D72E alvo_vel_x
    bpl.b   loc_2D736                                   ; 2D732
    moveq   #$1,d1                                      ; 2D734
loc_2D736:
    bset.b  #$4,$c(a6)                                  ; 2D736 direcao(b7)/costas(b4)
    move.w  $30(a5),d0                                  ; 2D73C
    addq.w  #$4,d0                                      ; 2D740
    sub.w   $30(a6),d0                                  ; 2D742 z_base
    bpl.b   loc_2D74E                                   ; 2D746
    bclr.b  #$4,$c(a6)                                  ; 2D748 direcao(b7)/costas(b4)
loc_2D74E:
    btst.b  #$4,$c(a6)                                  ; 2D74E direcao(b7)/costas(b4)
    beq.b   loc_2D76A                                   ; 2D754
    lea.l   script_2DEF6(pc),a0                         ; 2D756 script_2DEF6
    tst.w   $4a(a6)                                     ; 2D75A alvo_vel_z
    bmi.b   loc_2D764                                   ; 2D75E
    tst.w   d1                                          ; 2D760
    beq.b   loc_2D77C                                   ; 2D762
loc_2D764:
    lea.l   script_2DF40(pc),a0                         ; 2D764 script_2DF40
    bra.b   loc_2D77C                                   ; 2D768
loc_2D76A:
    lea.l   script_2DFC6(pc),a0                         ; 2D76A script_2DFC6
    tst.w   $4a(a6)                                     ; 2D76E alvo_vel_z
    bpl.b   loc_2D778                                   ; 2D772
    tst.w   d1                                          ; 2D774
    beq.b   loc_2D77C                                   ; 2D776
loc_2D778:
    lea.l   script_2E010(pc),a0                         ; 2D778 script_2E010
loc_2D77C:
    cmp.b   $25(a6),d1                                  ; 2D77C
    beq.b   loc_2D78A                                   ; 2D780
    neg.b   $23(a6)                                     ; 2D782 passo_do_script
    addq.b  #$3,$23(a6)                                 ; 2D786 passo_do_script
loc_2D78A:
    move.b  d1,$25(a6)                                  ; 2D78A
    move.l  a0,$28(a6)                                  ; 2D78E script
    tst.w   $44(a6)                                     ; 2D792 alvo_vel_x
    bne.w   loc_2DD54                                   ; 2D796
    tst.w   $4a(a6)                                     ; 2D79A alvo_vel_z
    bne.w   loc_2DD54                                   ; 2D79E
    addq.b  #$1,$24(a6)                                 ; 2D7A2 duracao_do_passo
    bra.w   loc_2DD54                                   ; 2D7A6
loc_2D7AA:
    clr.b   $3c(a6)                                     ; 2D7AA
    move.w  #$20,d0                                     ; 2D7AE
    neg.w   d7                                          ; 2D7B2
    move.w  #$300,$44(a6)                               ; 2D7B4 alvo_vel_x
    lea.l   script_2E096(pc),a0                         ; 2D7BA script_2E096
    bra.b   loc_2D7D4                                   ; 2D7BE
loc_2D7C0:
    move.b  #$1,$3c(a6)                                 ; 2D7C0
    move.w  #$ffa0,d0                                   ; 2D7C6
    move.w  #$400,$44(a6)                               ; 2D7CA alvo_vel_x
    lea.l   script_2E0E0(pc),a0                         ; 2D7D0 script_2E0E0
loc_2D7D4:
    move.l  a0,$28(a6)                                  ; 2D7D4 script
    bclr.b  #$7,$c(a6)                                  ; 2D7D8 direcao(b7)/costas(b4)
    move.w  #$80,$42(a6)                                ; 2D7DE acel_x
    tst.w   d7                                          ; 2D7E4
    bmi.b   loc_2D7F4                                   ; 2D7E6
    bset.b  #$7,$c(a6)                                  ; 2D7E8 direcao(b7)/costas(b4)
    neg.w   $44(a6)                                     ; 2D7EE alvo_vel_x
    neg.w   d0                                          ; 2D7F2
loc_2D7F4:
    add.w   $2c(a5),d0                                  ; 2D7F4
    move.w  d0,$3a(a6)                                  ; 2D7F8
    move.b  #$2,$22(a6)                                 ; 2D7FC estado
    moveq   #$0,d0                                      ; 2D802
    move.w  d0,$46(a6)                                  ; 2D804 vel_z
    move.w  d0,$4a(a6)                                  ; 2D808 alvo_vel_z
    move.b  d0,$23(a6)                                  ; 2D80C passo_do_script
    move.b  #$1,$24(a6)                                 ; 2D810 duracao_do_passo

cauda_c_estado_02:
    move.w  $3a(a6),d0                                  ; 2D816
    sub.w   $2c(a6),d0                                  ; 2D81A x_base
    tst.w   $44(a6)                                     ; 2D81E alvo_vel_x
    bmi.b   loc_2D82A                                   ; 2D822
    tst.w   d0                                          ; 2D824
    bpl.b   loc_2D82E                                   ; 2D826
    bra.b   loc_2D84E                                   ; 2D828
loc_2D82A:
    tst.w   d0                                          ; 2D82A
    bpl.b   loc_2D84E                                   ; 2D82C
loc_2D82E:
    move.b  $58(a6),d0                                  ; 2D82E colisao
    andi.w  #$c0,d0                                     ; 2D832
    beq.w   loc_2DD54                                   ; 2D836
    cmpi.w  #$41,$66(a6)                                ; 2D83A altura_do_degrau
    bcs.w   loc_2D8CE                                   ; 2D840
    move.b  #$1e,$64(a6)                                ; 2D844 espera
    bra.w   loc_2D4F6                                   ; 2D84A
loc_2D84E:
    tst.b   $3c(a6)                                     ; 2D84E
    bne.b   loc_2D858                                   ; 2D852
    bra.w   loc_2D4F6                                   ; 2D854
loc_2D858:
    move.b  #$3,$22(a6)                                 ; 2D858 estado
    move.w  #$fd00,$4c(a6)                              ; 2D85E vel_y
    clr.b   $23(a6)                                     ; 2D864 passo_do_script
    move.b  #$1,$24(a6)                                 ; 2D868 duracao_do_passo
    lea.l   script_2E240(pc),a0                         ; 2D86E script_2E240
    move.l  a0,$28(a6)                                  ; 2D872 script
    bclr.b  #$4,$58(a6)                                 ; 2D876 colisao
    clr.b   $25(a6)                                     ; 2D87C

cauda_c_estado_03:
    btst.b  #$4,$58(a6)                                 ; 2D880 colisao
    bne.b   loc_2D8B0                                   ; 2D886
    tst.b   $25(a6)                                     ; 2D888
    bne.b   loc_2D8A8                                   ; 2D88C
    move.b  $58(a6),d0                                  ; 2D88E colisao
    andi.w  #$c0,d0                                     ; 2D892
    bne.b   loc_2D8A8                                   ; 2D896
    moveq   #$1,d5                                      ; 2D898
    move.l  a5,-(a7)                                    ; 2D89A
    moveq   #$0,d0                                      ; 2D89C
    movea.l (a7)+,a5                                    ; 2D89E
    tst.b   d0                                          ; 2D8A0
    beq.w   loc_2DD54                                   ; 2D8A2
    bra.b   loc_2D8B0                                   ; 2D8A6
loc_2D8A8:
    clr.w   $40(a6)                                     ; 2D8A8 vel_x
    clr.w   $44(a6)                                     ; 2D8AC alvo_vel_x
loc_2D8B0:
    move.b  #$80,d6                                     ; 2D8B0
    moveq   #$0,d7                                      ; 2D8B4
    tst.w   $44(a6)                                     ; 2D8B6 alvo_vel_x
    bmi.w   loc_2D4F6                                   ; 2D8BA
    move.b  #$40,d6                                     ; 2D8BE
    bra.w   loc_2D4F6                                   ; 2D8C2
    move.b  #$5,$22(a6)                                 ; 2D8C6 estado
    bra.b   loc_2D8D4                                   ; 2D8CC
loc_2D8CE:
    move.b  #$4,$22(a6)                                 ; 2D8CE estado
loc_2D8D4:
    lea.l   script_2E26A(pc),a0                         ; 2D8D4 script_2E26A
    move.l  a0,$28(a6)                                  ; 2D8D8 script
    move.b  #$7,$24(a6)                                 ; 2D8DC duracao_do_passo
    moveq   #$0,d0                                      ; 2D8E2
    move.b  d0,$23(a6)                                  ; 2D8E4 passo_do_script
    move.w  d0,$40(a6)                                  ; 2D8E8 vel_x
    move.w  d0,$42(a6)                                  ; 2D8EC acel_x
    move.w  d0,$44(a6)                                  ; 2D8F0 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 2D8F4 vel_z
    move.w  d0,$4a(a6)                                  ; 2D8F8 alvo_vel_z
    move.w  #$10,$42(a6)                                ; 2D8FC acel_x
    bclr.b  #$4,$58(a6)                                 ; 2D902 colisao

cauda_c_estado_04:
    cmpi.b  #$1,$23(a6)                                 ; 2D908 passo_do_script
    bcs.w   loc_2DD54                                   ; 2D90E
    bne.b   loc_2D938                                   ; 2D912
    cmpi.b  #$1,$24(a6)                                 ; 2D914 duracao_do_passo
    bne.w   loc_2DD54                                   ; 2D91A
    move.w  #$fa00,d0                                   ; 2D91E
    cmpi.b  #$4,$22(a6)                                 ; 2D922 estado
    beq.b   loc_2D92E                                   ; 2D928
    move.w  #$f800,d0                                   ; 2D92A
loc_2D92E:
    move.w  d0,$4c(a6)                                  ; 2D92E vel_y
    bclr.b  #$4,$58(a6)                                 ; 2D932 colisao
loc_2D938:
    btst.b  #$4,$58(a6)                                 ; 2D938 colisao
    bne.b   loc_2D96E                                   ; 2D93E
    move.b  #$ff,$24(a6)                                ; 2D940 duracao_do_passo
    move.b  #$2,$23(a6)                                 ; 2D946 passo_do_script
    tst.b   $4c(a6)                                     ; 2D94C vel_y
    bmi.b   loc_2D958                                   ; 2D950
    move.b  #$3,$23(a6)                                 ; 2D952 passo_do_script
loc_2D958:
    move.w  #$ff00,d1                                   ; 2D958
    btst.b  #$7,$c(a6)                                  ; 2D95C direcao(b7)/costas(b4)
    bne.b   loc_2D966                                   ; 2D962
    neg.w   d1                                          ; 2D964
loc_2D966:
    move.w  d1,$44(a6)                                  ; 2D966 alvo_vel_x
    bra.w   loc_2DD54                                   ; 2D96A
loc_2D96E:
    cmpi.b  #$4,$23(a6)                                 ; 2D96E passo_do_script
    beq.b   loc_2D99E                                   ; 2D974
    move.b  #$4,$22(a6)                                 ; 2D976 estado
    lea.l   script_2E26A(pc),a0                         ; 2D97C script_2E26A
    move.l  a0,$28(a6)                                  ; 2D980 script
    move.b  #$4,$23(a6)                                 ; 2D984 passo_do_script
    move.b  #$7,$24(a6)                                 ; 2D98A duracao_do_passo
    moveq   #$0,d0                                      ; 2D990
    move.w  d0,$40(a6)                                  ; 2D992 vel_x
    move.w  d0,$42(a6)                                  ; 2D996 acel_x
    move.w  d0,$44(a6)                                  ; 2D99A alvo_vel_x
loc_2D99E:
    cmpi.b  #$1,$24(a6)                                 ; 2D99E duracao_do_passo
    beq.w   loc_2D48E                                   ; 2D9A4
    bra.w   loc_2DD54                                   ; 2D9A8
loc_2D9AC:
    move.b  #$18,$22(a6)                                ; 2D9AC estado
    lea.l   script_2E2C4(pc),a0                         ; 2D9B2 script_2E2C4
    move.l  a0,$28(a6)                                  ; 2D9B6 script
    move.b  #$7,$24(a6)                                 ; 2D9BA duracao_do_passo
    moveq   #$0,d0                                      ; 2D9C0
    move.b  d0,$23(a6)                                  ; 2D9C2 passo_do_script
    move.w  d0,$40(a6)                                  ; 2D9C6 vel_x
    move.w  d0,$42(a6)                                  ; 2D9CA acel_x
    move.w  d0,$44(a6)                                  ; 2D9CE alvo_vel_x
    move.w  d0,$46(a6)                                  ; 2D9D2 vel_z
    move.w  d0,$4a(a6)                                  ; 2D9D6 alvo_vel_z
    move.w  #$10,$42(a6)                                ; 2D9DA acel_x
    bclr.b  #$4,$58(a6)                                 ; 2D9E0 colisao

cauda_c_estado_24:
    cmpi.b  #$1,$23(a6)                                 ; 2D9E6 passo_do_script
    bcs.w   loc_2DD54                                   ; 2D9EC
    bne.b   loc_2DA08                                   ; 2D9F0
    cmpi.b  #$1,$24(a6)                                 ; 2D9F2 duracao_do_passo
    bne.w   loc_2DD54                                   ; 2D9F8
    move.w  #$fa00,$4c(a6)                              ; 2D9FC vel_y
    bclr.b  #$4,$58(a6)                                 ; 2DA02 colisao
loc_2DA08:
    btst.b  #$4,$58(a6)                                 ; 2DA08 colisao
    bne.b   loc_2DA3E                                   ; 2DA0E
    move.b  #$ff,$24(a6)                                ; 2DA10 duracao_do_passo
    move.b  #$2,$23(a6)                                 ; 2DA16 passo_do_script
    tst.b   $4c(a6)                                     ; 2DA1C vel_y
    bmi.b   loc_2DA28                                   ; 2DA20
    move.b  #$3,$23(a6)                                 ; 2DA22 passo_do_script
loc_2DA28:
    move.w  #$ff00,d1                                   ; 2DA28
    btst.b  #$7,$c(a6)                                  ; 2DA2C direcao(b7)/costas(b4)
    bne.b   loc_2DA36                                   ; 2DA32
    neg.w   d1                                          ; 2DA34
loc_2DA36:
    move.w  d1,$44(a6)                                  ; 2DA36 alvo_vel_x
    bra.w   loc_2DD54                                   ; 2DA3A
loc_2DA3E:
    cmpi.b  #$4,$23(a6)                                 ; 2DA3E passo_do_script
    beq.b   loc_2DA60                                   ; 2DA44
    move.b  #$4,$23(a6)                                 ; 2DA46 passo_do_script
    move.b  #$7,$24(a6)                                 ; 2DA4C duracao_do_passo
    moveq   #$0,d0                                      ; 2DA52
    move.w  d0,$40(a6)                                  ; 2DA54 vel_x
    move.w  d0,$42(a6)                                  ; 2DA58 acel_x
    move.w  d0,$44(a6)                                  ; 2DA5C alvo_vel_x
loc_2DA60:
    cmpi.b  #$1,$24(a6)                                 ; 2DA60 duracao_do_passo
    beq.w   loc_2DC70                                   ; 2DA66
    bra.w   loc_2DD54                                   ; 2DA6A

cauda_c_estado_25:
    move.w  $ec2a.w,d0                                  ; 2DA6E contador_de_quadros
    andi.w  #$7,d0                                      ; 2DA72
    cmp.b   $f(a6),d0                                   ; 2DA76 fase_de_decisao
    beq.b   loc_2DA80                                   ; 2DA7A
    moveq   #-$1,d3                                     ; 2DA7C
    rts                                                 ; 2DA7E
loc_2DA80:
    lea.l   tabela_de_alcance_dos_golpes_cauda_c(pc),a1 ; 2DA80 tabela_de_alcance_dos_golpes_cauda_c
    jmp     ia_escolhe_ataque.l                         ; 2DA84
loc_2DA8A:
    lea.l   tabela_de_golpes_cauda_c(pc),a0             ; 2DA8A tabela_de_golpes_cauda_c
    add.w   d3,d3                                       ; 2DA8E
    add.w   d3,d3                                       ; 2DA90
    movea.l (a0,d3.w),a0                                ; 2DA92
    jmp     (a0)                                        ; 2DA96

cauda_c_estado_40:
    move.b  #$f,$22(a6)                                 ; 2DA98 estado
    lea.l   cauda_c_estado_33(pc),a0                    ; 2DA9E script_2E166
    move.l  a0,$28(a6)                                  ; 2DAA2 script
    move.b  #$1,$24(a6)                                 ; 2DAA6 duracao_do_passo
    moveq   #$0,d0                                      ; 2DAAC
    move.b  d0,$23(a6)                                  ; 2DAAE passo_do_script
    move.w  d0,$40(a6)                                  ; 2DAB2 vel_x
    move.w  d0,$42(a6)                                  ; 2DAB6 acel_x
    move.w  d0,$44(a6)                                  ; 2DABA alvo_vel_x
    move.w  d0,$46(a6)                                  ; 2DABE vel_z
    move.w  d0,$48(a6)                                  ; 2DAC2 acel_z
    move.w  d0,$4a(a6)                                  ; 2DAC6 alvo_vel_z
    moveq   #-$5e,d0                                    ; 2DACA
    jsr     toca_som.l                                  ; 2DACC Poe o comando D0 na fila $EC40.

cauda_c_estado_15:
    tst.b   $23(a6)                                     ; 2DAD2 passo_do_script
    bne.w   loc_2DD54                                   ; 2DAD6
    cmpi.b  #$2,$24(a6)                                 ; 2DADA duracao_do_passo
    bcs.w   loc_2DD54                                   ; 2DAE0
    beq.w   loc_2D48E                                   ; 2DAE4
    bsr.w   cauda_c_estado_25                           ; 2DAE8
    tst.w   d3                                          ; 2DAEC
    bpl.w   loc_2DA8A                                   ; 2DAEE
    bra.w   loc_2DD54                                   ; 2DAF2

sub_2DAF6:
    move.b  #$b,$22(a6)                                 ; 2DAF6 estado
    lea.l   script_2E376(pc),a0                         ; 2DAFC script_2E376
    clr.b   $79(a6)                                     ; 2DB00 golpe_recebido
    move.l  a0,$28(a6)                                  ; 2DB04 script
    clr.b   $23(a6)                                     ; 2DB08 passo_do_script
    move.b  #$1,$24(a6)                                 ; 2DB0C duracao_do_passo
    moveq   #$0,d0                                      ; 2DB12
    move.b  d0,$7b(a6)                                  ; 2DB14 vulnerabilidade
    move.w  d0,$40(a6)                                  ; 2DB18 vel_x
    move.w  d0,$44(a6)                                  ; 2DB1C alvo_vel_x
    move.w  d0,$46(a6)                                  ; 2DB20 vel_z
    move.w  d0,$4a(a6)                                  ; 2DB24 alvo_vel_z
    bra.b   sub_2DB40                                   ; 2DB28

cauda_c_estado_11:
    tst.b   $23(a6)                                     ; 2DB2A passo_do_script
    bne.w   loc_2DD54                                   ; 2DB2E
    cmpi.b  #$2,$24(a6)                                 ; 2DB32 duracao_do_passo
    bne.w   loc_2DD54                                   ; 2DB38
    bra.w   loc_2D48E                                   ; 2DB3C

sub_2DB40:
    lea.l   $e500.w,a0                                  ; 2DB40 montarias_livres
    moveq   #$f,d0                                      ; 2DB44
    move.b  $8(a6),d1                                   ; 2DB46 numero_do_slot
loc_2DB4A:
    cmp.b   (a0),d1                                     ; 2DB4A
    beq.b   loc_2DB58                                   ; 2DB4C
    addq.l  #$2,a0                                      ; 2DB4E
    dbra    d0,loc_2DB4A                                ; 2DB50
    bra.w   cauda_c_estado_13                           ; 2DB54
loc_2DB58:
    clr.w   (a0)                                        ; 2DB58
    rts                                                 ; 2DB5A

sub_2DB5C:
    moveq   #-$6b,d0                                    ; 2DB5C
    move.b  #$6,$22(a6)                                 ; 2DB5E estado
    lea.l   script_2E30C(pc),a0                         ; 2DB64 script_2E30C
    move.b  #$ff,$7b(a6)                                ; 2DB68 vulnerabilidade
    clr.b   $79(a6)                                     ; 2DB6E golpe_recebido
    move.l  a0,$28(a6)                                  ; 2DB72 script
    jsr     toca_som.l                                  ; 2DB76 Poe o comando D0 na fila $EC40.
    clr.b   $23(a6)                                     ; 2DB7C passo_do_script
    move.b  #$1,$24(a6)                                 ; 2DB80 duracao_do_passo
    moveq   #$0,d0                                      ; 2DB86
    move.w  d0,$40(a6)                                  ; 2DB88 vel_x
    move.w  d0,$44(a6)                                  ; 2DB8C alvo_vel_x
    move.w  d0,$46(a6)                                  ; 2DB90 vel_z
    move.w  d0,$4a(a6)                                  ; 2DB94 alvo_vel_z
    rts                                                 ; 2DB98

cauda_c_estado_26:
    bsr.b   sub_2DB5C                                   ; 2DB9A
    move.l  a6,-(a7)                                    ; 2DB9C
    jsr     sub_0C18E.l                                 ; 2DB9E
    bcc.b   loc_2DBEC                                   ; 2DBA4
    movea.l (a7),a5                                     ; 2DBA6
    move.w  $10(a5),$2c(a6)                             ; 2DBA8 x_base
    move.w  $14(a5),$30(a6)                             ; 2DBAE z_base
    move.w  $18(a5),$34(a6)                             ; 2DBB4 y_base
    move.b  $c(a5),$c(a6)                               ; 2DBBA direcao(b7)/costas(b4)
    move.b  $f0(a5),$70(a6)                             ; 2DBC0 energia
    move.b  $7a(a5),$7a(a6)                             ; 2DBC6
    move.b  $5b(a5),$5b(a6)                             ; 2DBCC
    move.b  $bf(a5),d0                                  ; 2DBD2
    move.b  d0,$3f(a6)                                  ; 2DBD6 variante
    andi.w  #$f,d0                                      ; 2DBDA
    add.w   d0,d0                                       ; 2DBDE
    add.w   d0,d0                                       ; 2DBE0
    lea.l   tabela_2DDC4(pc),a0                         ; 2DBE2 tabela_2DDC4
    movea.l (a0,d0.w),a0                                ; 2DBE6
    jsr     (a0)                                        ; 2DBEA
loc_2DBEC:
    movea.l (a7)+,a6                                    ; 2DBEC
    rts                                                 ; 2DBEE

cauda_c_estado_06:
    tst.b   $23(a6)                                     ; 2DBF0 passo_do_script
    bne.w   loc_2DD54                                   ; 2DBF4
    cmpi.b  #$2,$24(a6)                                 ; 2DBF8 duracao_do_passo
    bne.w   loc_2DD54                                   ; 2DBFE

cauda_c_estado_32:
    cmpi.w  #$654,$26(a6)                               ; 2DC02 temporizador
    bcs.b   loc_2DC10                                   ; 2DC08
    move.w  #$654,$26(a6)                               ; 2DC0A temporizador
loc_2DC10:
    bset.b  #$2,$80(a6)                                 ; 2DC10 objeto_acoplado
    move.b  #$c,$22(a6)                                 ; 2DC16 estado
    lea.l   script_2E3B0(pc),a0                         ; 2DC1C script_2E3B0
    move.l  a0,$28(a6)                                  ; 2DC20 script
    clr.b   $23(a6)                                     ; 2DC24 passo_do_script
    move.b  #$1,$24(a6)                                 ; 2DC28 duracao_do_passo
    subq.w  #$1,$ed5a.w                                 ; 2DC2E inimigos_vivos
    lea.l   $e500.w,a0                                  ; 2DC32 montarias_livres
    moveq   #$f,d0                                      ; 2DC36
loc_2DC38:
    tst.b   (a0)                                        ; 2DC38
    beq.b   loc_2DC46                                   ; 2DC3A
    addq.l  #$2,a0                                      ; 2DC3C
    dbra    d0,loc_2DC38                                ; 2DC3E
    bra.w   cauda_c_estado_12                           ; 2DC42
loc_2DC46:
    move.b  $8(a6),(a0)+                                ; 2DC46 numero_do_slot
    clr.b   (a0)                                        ; 2DC4A

cauda_c_estado_12:
    cmpi.b  #$3,$65(a6)                                 ; 2DC4C
    bcc.b   loc_2DC6C                                   ; 2DC52
    cmpi.w  #$708,$26(a6)                               ; 2DC54 temporizador
    bcc.b   loc_2DC6C                                   ; 2DC5A
    moveq   #$1,d7                                      ; 2DC5C
    jsr     sub_0C9BC.l                                 ; 2DC5E
    bcs.w   sub_2DB40                                   ; 2DC64
    bra.w   loc_2DD54                                   ; 2DC68
loc_2DC6C:
    bsr.w   sub_2DB40                                   ; 2DC6C
loc_2DC70:
    move.b  #$d,$22(a6)                                 ; 2DC70 estado
    clr.b   $23(a6)                                     ; 2DC76 passo_do_script
    move.b  #$1,$24(a6)                                 ; 2DC7A duracao_do_passo
    move.w  #$80,$42(a6)                                ; 2DC80 acel_x
    move.w  #$80,$48(a6)                                ; 2DC86 acel_z

cauda_c_estado_13:
    jsr     sub_0C0DA.l                                 ; 2DC8C
    moveq   #$8,d0                                      ; 2DC92
    sub.w   $14(a6),d6                                  ; 2DC94 z
    bcc.b   loc_2DC9E                                   ; 2DC98
    neg.w   d6                                          ; 2DC9A
    moveq   #$4,d0                                      ; 2DC9C
loc_2DC9E:
    cmpi.w  #$8,d6                                      ; 2DC9E
    bcc.b   loc_2DCA6                                   ; 2DCA2
    moveq   #$0,d0                                      ; 2DCA4
loc_2DCA6:
    bset.b  #$1,d0                                      ; 2DCA6
    move.w  $ed32.w,d6                                  ; 2DCAA camera_x
    cmpi.w  #$1200,d6                                   ; 2DCAE
    bcs.b   loc_2DCC4                                   ; 2DCB2
    cmpi.w  #$12c0,d6                                   ; 2DCB4
    bcc.b   loc_2DCCC                                   ; 2DCB8
    addi.w  #$a0,d6                                     ; 2DCBA
    sub.w   $10(a6),d6                                  ; 2DCBE x
    bcc.b   loc_2DCCC                                   ; 2DCC2
loc_2DCC4:
    bset.b  #$0,d0                                      ; 2DCC4
    bclr.b  #$1,d0                                      ; 2DCC8
loc_2DCCC:
    move.w  d0,d6                                       ; 2DCCC
    lea.l   loc_2DDD8(pc),a0                            ; 2DCCE
    andi.w  #$f,d6                                      ; 2DCD2
    add.w   d6,d6                                       ; 2DCD6
    add.w   d6,d6                                       ; 2DCD8
    adda.w  d6,a0                                       ; 2DCDA
    move.w  (a0)+,d1                                    ; 2DCDC
    add.w   d1,d1                                       ; 2DCDE
    add.w   d1,d1                                       ; 2DCE0
    move.w  d1,$44(a6)                                  ; 2DCE2 alvo_vel_x
    move.w  (a0)+,d1                                    ; 2DCE6
    add.w   d1,d1                                       ; 2DCE8
    add.w   d1,d1                                       ; 2DCEA
    move.w  d1,$4a(a6)                                  ; 2DCEC alvo_vel_z
    lea.l   script_2E05A(pc),a0                         ; 2DCF0 script_2E05A
    btst.b  #$2,d0                                      ; 2DCF4
    bne.b   loc_2DD08                                   ; 2DCF8
    lea.l   script_2DF8A(pc),a0                         ; 2DCFA script_2DF8A
    btst.b  #$3,d0                                      ; 2DCFE
    bne.b   loc_2DD08                                   ; 2DD02
    lea.l   script_2E12A(pc),a0                         ; 2DD04 script_2E12A
loc_2DD08:
    move.l  a0,$28(a6)                                  ; 2DD08 script
    bset.b  #$7,$c(a6)                                  ; 2DD0C direcao(b7)/costas(b4)
    btst.b  #$1,d0                                      ; 2DD12
    bne.b   loc_2DD1E                                   ; 2DD16
    bclr.b  #$7,$c(a6)                                  ; 2DD18 direcao(b7)/costas(b4)
loc_2DD1E:
    move.b  $58(a6),d0                                  ; 2DD1E colisao
    andi.b  #$c0,d0                                     ; 2DD22
    beq.w   loc_2DD54                                   ; 2DD26
    cmpi.w  #$41,$66(a6)                                ; 2DD2A altura_do_degrau
    bcs.w   loc_2D9AC                                   ; 2DD30
    bra.w   loc_2DD54                                   ; 2DD34

sub_2DD38:
    move.b  #$e,$22(a6)                                 ; 2DD38 estado
    rts                                                 ; 2DD3E

cauda_c_estado_14:
    clr.b   $7b(a6)                                     ; 2DD40 vulnerabilidade
    clr.w   $0.w(a6)                                    ; 2DD44 flags
    jsr     libera_paleta.l                             ; 2DD48 Libera a linha de paleta do objeto.
    jmp     oculta_sprite.l                             ; 2DD4E
loc_2DD54:
    jsr     acelera_x.l                                 ; 2DD54 Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z.l                                 ; 2DD5A Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade.l                                 ; 2DD60 Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao.l                           ; 2DD66 Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     colisao_cenario.l                           ; 2DD6C Compara com o mapa de alturas.
    jsr     ia_distancias.l                             ; 2DD72 Distancia ao quadrado ate cada jogador e escolha do alvo.
    jsr     script_com_caixa_salvando.l                 ; 2DD78 Salva a posicao base e cai em $BD66.
    jsr     sub_0ADB2.l                                 ; 2DD7E
    tst.b   d0                                          ; 2DD84
    beq.b   loc_2DD96                                   ; 2DD86
    cmpi.b  #$3,$22(a6)                                 ; 2DD88 estado
    bne.b   loc_2DD96                                   ; 2DD8E
    move.b  #$1,$25(a6)                                 ; 2DD90
loc_2DD96:
    jmp     desenha_base_centro.l                       ; 2DD96
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 2DD9C
    dc.w    $4E71,$4E71,$4E71,$4E71                     ; 2DDAC
loc_2DDB4:
    dc.w    $2900,$1900,$2100,$1100,$0D00,$1D00,$1500,$2500; 2DDB4
tabela_2DDC4:
    dc.l    sub_1C80A
    dc.l    sub_1C828
    dc.l    sub_1DC2C
    dc.l    sub_1F006
    dc.l    sub_203FA
loc_2DDD8:
    dc.w    $0000,$0000,$0180,$0000,$FE80,$0000,$0000,$0000; 2DDD8
    dc.w    $0000,$FE80,$0110,$FEF0,$FEF0,$FEF0,$0000,$0000; 2DDE8
    dc.w    $0000,$0180,$0110,$0110,$FEF0,$0110,$0000,$0000; 2DDF8
    dc.w    $0000,$0000,$0000,$0000,$0000,$0000,$0000,$0000; 2DE08
tabela_de_estados_cauda_c:
    dc.l    cauda_c_estado_00
    dc.l    cauda_c_estado_01
    dc.l    cauda_c_estado_02
    dc.l    cauda_c_estado_03
    dc.l    cauda_c_estado_04
    dc.l    cauda_c_estado_04
    dc.l    cauda_c_estado_06
    dc.l    cauda_c_estado_06
    dc.l    cauda_c_estado_06
    dc.l    cauda_c_estado_06
    dc.l    cauda_c_estado_06
    dc.l    cauda_c_estado_11
    dc.l    cauda_c_estado_12
    dc.l    cauda_c_estado_13
    dc.l    cauda_c_estado_14
    dc.l    cauda_c_estado_15
    dc.l    cauda_c_estado_15
    dc.l    cauda_c_estado_15
    dc.l    cauda_c_estado_15
    dc.l    cauda_c_estado_15
    dc.l    cauda_c_estado_15
    dc.l    cauda_c_estado_15
    dc.l    cauda_c_estado_15
    dc.l    cauda_c_estado_15
    dc.l    cauda_c_estado_24
    dc.l    cauda_c_estado_25
tabela_de_reacoes_cauda_c:
    dc.l    cauda_c_estado_26
    dc.l    cauda_c_estado_26
    dc.l    cauda_c_estado_26
    dc.l    cauda_c_estado_26
    dc.l    cauda_c_estado_26
    dc.l    cauda_c_estado_26
    dc.l    cauda_c_estado_32
tabela_de_alcance_dos_golpes_cauda_c:
    dc.w    $0002,$E166,$0002,$E166,$0002,$E166,$0002,$E166; 2DE9C
    dc.w    $0002,$E166,$0002,$E166,$0002,$E166         ; 2DEAC
tabela_de_golpes_cauda_c:
    dc.l    cauda_c_estado_40
    dc.l    cauda_c_estado_40
    dc.l    cauda_c_estado_40
    dc.l    cauda_c_estado_40
    dc.l    cauda_c_estado_40
    dc.l    cauda_c_estado_40
    dc.l    cauda_c_estado_40
    dc.w    $0000,$00FF,$0000,$0000                     ; 2DED4
script_2DEDC:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $01,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$BF     ; dur 1 dx -8 dy 0 quadro 191
    dc.w    $83CF,$12EF,$0000,$00FF,$0000,$0000         ; 2DEEA
script_2DEF6:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $06,$01,$FF,$F6,$00,$06,$FE,$16,$BE,$FA,$00,$B5     ; dur 6 dx -10 dy 6 quadro 181
    dc.b    $06,$01,$FF,$F9,$00,$05,$FB,$13,$BF,$FB,$00,$B6     ; dur 6 dx -7 dy 5 quadro 182
    dc.b    $06,$01,$FF,$FA,$00,$02,$FA,$12,$C2,$FE,$00,$B7     ; dur 6 dx -6 dy 2 quadro 183
    dc.b    $06,$01,$FF,$F9,$00,$00,$FB,$13,$C4,$00,$00,$B8     ; dur 6 dx -7 dy 0 quadro 184
    dc.w    $83CC,$0FEF,$83CC,$0DF1,$83CC,$0DF4,$83CC,$0DF6; 2DF28
    dc.w    $0000,$00FF,$0000,$0000                     ; 2DF38
script_2DF40:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $06,$01,$FF,$F9,$00,$00,$FB,$13,$C4,$00,$00,$B8     ; dur 6 dx -7 dy 0 quadro 184
    dc.b    $06,$01,$FF,$FA,$00,$02,$FA,$12,$C2,$FE,$00,$B7     ; dur 6 dx -6 dy 2 quadro 183
    dc.b    $06,$01,$FF,$F9,$00,$05,$FB,$13,$BF,$FB,$00,$B6     ; dur 6 dx -7 dy 5 quadro 182
    dc.b    $06,$01,$FF,$F6,$00,$06,$FE,$16,$BE,$FA,$00,$B5     ; dur 6 dx -10 dy 6 quadro 181
    dc.w    $83CC,$0DF6,$83CC,$0DF4,$83CC,$0DF1,$83CC,$0FEF; 2DF72
    dc.w    $0000,$00FF,$0000,$0000                     ; 2DF82
script_2DF8A:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $04,$01,$FF,$F6,$00,$06,$0A,$0A,$22,$22,$00,$B5     ; dur 4 dx -10 dy 6 quadro 181
    dc.b    $04,$01,$FF,$F9,$00,$05,$07,$07,$23,$23,$00,$B6     ; dur 4 dx -7 dy 5 quadro 182
    dc.b    $04,$01,$FF,$FA,$00,$02,$06,$06,$26,$26,$00,$B7     ; dur 4 dx -6 dy 2 quadro 183
    dc.b    $04,$01,$FF,$F9,$00,$00,$07,$07,$28,$28,$00,$B8     ; dur 4 dx -7 dy 0 quadro 184
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2DFBC
script_2DFC6:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $06,$01,$FF,$FB,$00,$03,$F9,$11,$C1,$FD,$00,$B9     ; dur 6 dx -5 dy 3 quadro 185
    dc.b    $06,$01,$FF,$F9,$00,$04,$FB,$13,$C0,$FC,$00,$BA     ; dur 6 dx -7 dy 4 quadro 186
    dc.b    $06,$01,$FF,$FD,$00,$04,$F7,$0F,$C0,$FC,$00,$BB     ; dur 6 dx -3 dy 4 quadro 187
    dc.b    $06,$01,$FF,$FA,$00,$04,$FA,$12,$C0,$FC,$00,$BC     ; dur 6 dx -6 dy 4 quadro 188
    dc.w    $83CD,$07F1,$83CD,$09F1,$83CD,$06F0,$83CD,$08F1; 2DFF8
    dc.w    $0000,$00FF,$0000,$0000                     ; 2E008
script_2E010:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $06,$01,$FF,$FA,$00,$04,$FA,$12,$C0,$FC,$00,$BC     ; dur 6 dx -6 dy 4 quadro 188
    dc.b    $06,$01,$FF,$FD,$00,$04,$F7,$0F,$C0,$FC,$00,$BB     ; dur 6 dx -3 dy 4 quadro 187
    dc.b    $06,$01,$FF,$F9,$00,$04,$FB,$13,$C0,$FC,$00,$BA     ; dur 6 dx -7 dy 4 quadro 186
    dc.b    $06,$01,$FF,$FB,$00,$03,$F9,$11,$C1,$FD,$00,$B9     ; dur 6 dx -5 dy 3 quadro 185
    dc.w    $83CD,$08F1,$83CD,$06F0,$83CD,$09F1,$83CD,$07F1; 2E042
    dc.w    $0000,$00FF,$0000,$0000                     ; 2E052
script_2E05A:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $04,$01,$FF,$FB,$00,$03,$05,$05,$25,$25,$00,$B9     ; dur 4 dx -5 dy 3 quadro 185
    dc.b    $04,$01,$FF,$F9,$00,$04,$07,$07,$24,$24,$00,$BA     ; dur 4 dx -7 dy 4 quadro 186
    dc.b    $04,$01,$FF,$FD,$00,$04,$03,$03,$24,$24,$00,$BB     ; dur 4 dx -3 dy 4 quadro 187
    dc.b    $04,$01,$FF,$FA,$00,$04,$06,$06,$24,$24,$00,$BC     ; dur 4 dx -6 dy 4 quadro 188
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2E08C
script_2E096:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $06,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$BD     ; dur 6 dx -8 dy 0 quadro 189
    dc.b    $06,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$C2     ; dur 6 dx -8 dy 0 quadro 194
    dc.b    $06,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$BE     ; dur 6 dx -8 dy 0 quadro 190
    dc.b    $06,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$C3     ; dur 6 dx -8 dy 0 quadro 195
    dc.w    $83CF,$12F3,$83CF,$11F2,$83CF,$11F3,$83CF,$11F2; 2E0C8
    dc.w    $0000,$00FF,$0000,$0000                     ; 2E0D8
script_2E0E0:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $04,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$BD     ; dur 4 dx -8 dy 0 quadro 189
    dc.b    $04,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$C2     ; dur 4 dx -8 dy 0 quadro 194
    dc.b    $04,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$BE     ; dur 4 dx -8 dy 0 quadro 190
    dc.b    $04,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$C3     ; dur 4 dx -8 dy 0 quadro 195
    dc.w    $83CF,$11F0,$83CF,$12EF,$83CF,$11F0,$83CF,$12EF; 2E112
    dc.w    $0000,$00FF,$0000,$0000                     ; 2E122
script_2E12A:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $04,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$BD     ; dur 4 dx -8 dy 0 quadro 189
    dc.b    $04,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$C2     ; dur 4 dx -8 dy 0 quadro 194
    dc.b    $04,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$BE     ; dur 4 dx -8 dy 0 quadro 190
    dc.b    $04,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$C3     ; dur 4 dx -8 dy 0 quadro 195
    dc.w    $FFFF,$0508,$0005,$F828,$F8FE               ; 2E15C

cauda_c_estado_33:
* script de 12 bytes por passo, 13 passos
    dc.w    13
    dc.b    $08,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$BF     ; dur 8 dx -8 dy 0 quadro 191
    dc.b    $08,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$BF     ; dur 8 dx -8 dy 0 quadro 191
    dc.b    $04,$01,$FF,$F2,$00,$00,$02,$1A,$C4,$00,$00,$C4     ; dur 4 dx -14 dy 0 quadro 196
    dc.b    $04,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$00,$C5     ; dur 4 dx -6 dy 0 quadro 197
    dc.b    $04,$01,$00,$08,$00,$00,$EC,$04,$C4,$00,$00,$C6     ; dur 4 dx 8 dy 0 quadro 198
    dc.b    $01,$01,$00,$14,$00,$00,$E0,$F8,$C4,$00,$00,$C7     ; dur 1 dx 20 dy 0 quadro 199
    dc.b    $03,$01,$00,$14,$00,$00,$E0,$F8,$C4,$00,$00,$C7     ; dur 3 dx 20 dy 0 quadro 199
    dc.b    $08,$00,$00,$08,$00,$00,$EC,$04,$C4,$00,$00,$BF     ; dur 8 dx 8 dy 0 quadro 191
    dc.b    $04,$00,$00,$0E,$00,$00,$E6,$FE,$C4,$00,$00,$C4     ; dur 4 dx 14 dy 0 quadro 196
    dc.b    $04,$00,$00,$06,$00,$00,$EE,$06,$C4,$00,$00,$C5     ; dur 4 dx 6 dy 0 quadro 197
    dc.b    $04,$00,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$C6     ; dur 4 dx -8 dy 0 quadro 198
    dc.b    $04,$00,$FF,$EC,$00,$00,$08,$20,$C4,$00,$00,$C7     ; dur 4 dx -20 dy 0 quadro 199
    dc.b    $08,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$BF     ; dur 8 dx -8 dy 0 quadro 191
    dc.w    $83CF,$12EF,$83CF,$12EF,$83CD,$10F2,$03CD,$05F2; 2E204
    dc.w    $03CF,$F2F0,$03CF,$E2EF,$03CF,$E2EF,$03CF,$EEEF; 2E214
    dc.w    $83CD,$F0F2,$83CD,$FBF2,$83CF,$0EF0,$83CF,$1EEF; 2E224
    dc.w    $83CF,$12EF,$0504,$0000,$102E,$E0F8         ; 2E234
script_2E240:
* script de 12 bytes por passo, 2 passos
    dc.w    2
    dc.b    $FF,$01,$FF,$EC,$00,$00,$08,$20,$C4,$00,$00,$CA     ; dur 255 dx -20 dy 0 quadro 202
    dc.b    $08,$01,$00,$00,$00,$0C,$F4,$0C,$B8,$F4,$00,$C8     ; dur 8 dx 0 dy 12 quadro 200
    dc.w    $83CE,$0BF7,$83CE,$01EB,$0000,$00FF,$0000,$0000; 2E25A
script_2E26A:
* script de 12 bytes por passo, 5 passos
    dc.w    5
    dc.b    $04,$01,$00,$00,$00,$00,$F4,$0C,$C4,$00,$00,$C8     ; dur 4 dx 0 dy 0 quadro 200
    dc.b    $02,$01,$00,$00,$00,$00,$F4,$0C,$C4,$00,$00,$C8     ; dur 2 dx 0 dy 0 quadro 200
    dc.b    $3C,$01,$00,$06,$00,$04,$EE,$06,$C0,$FC,$00,$C9     ; dur 60 dx 6 dy 4 quadro 201
    dc.b    $3C,$01,$00,$06,$00,$04,$EE,$06,$C0,$FC,$00,$C9     ; dur 60 dx 6 dy 4 quadro 201
    dc.b    $02,$01,$00,$00,$00,$00,$F4,$0C,$C4,$00,$00,$C8     ; dur 2 dx 0 dy 0 quadro 200
    dc.w    $83CE,$01EB,$83CE,$01EB,$83CE,$FCDE,$83CE,$FCDE; 2E2A8
    dc.w    $83CE,$01EB,$0000,$00FF,$0000,$0000         ; 2E2B8
script_2E2C4:
* script de 12 bytes por passo, 5 passos
    dc.w    5
    dc.b    $04,$01,$00,$00,$00,$00,$F4,$0C,$C4,$00,$00,$C8     ; dur 4 dx 0 dy 0 quadro 200
    dc.b    $02,$01,$00,$00,$00,$00,$F4,$0C,$C4,$00,$00,$C8     ; dur 2 dx 0 dy 0 quadro 200
    dc.b    $3C,$01,$00,$06,$00,$04,$EE,$06,$C0,$FC,$00,$C9     ; dur 60 dx 6 dy 4 quadro 201
    dc.b    $3C,$01,$00,$06,$00,$04,$EE,$06,$C0,$FC,$00,$C9     ; dur 60 dx 6 dy 4 quadro 201
    dc.b    $02,$01,$00,$00,$00,$00,$F4,$0C,$C4,$00,$00,$C8     ; dur 2 dx 0 dy 0 quadro 200
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2E302
script_2E30C:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $1E,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$BF     ; dur 30 dx -8 dy 0 quadro 191
    dc.b    $04,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$BF     ; dur 4 dx -8 dy 0 quadro 191
    dc.b    $04,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$C0     ; dur 4 dx -8 dy 0 quadro 192
    dc.b    $04,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$C1     ; dur 4 dx -8 dy 0 quadro 193
    dc.b    $08,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$C1     ; dur 8 dx -8 dy 0 quadro 193
    dc.b    $0C,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$C0     ; dur 12 dx -8 dy 0 quadro 192
    dc.w    $8000,$0000,$83CF,$12EF,$8000,$0000,$8000,$0000; 2E356
    dc.w    $8000,$0000,$8000,$0000,$0000,$00FF,$0000,$0000; 2E366
script_2E376:
* script de 12 bytes por passo, 3 passos
    dc.w    3
    dc.b    $0A,$01,$FF,$F6,$00,$06,$FE,$16,$BE,$FA,$00,$B5     ; dur 10 dx -10 dy 6 quadro 181
    dc.b    $08,$01,$FF,$FC,$00,$00,$04,$04,$28,$28,$00,$CB     ; dur 8 dx -4 dy 0 quadro 203
    dc.b    $08,$01,$FF,$FC,$00,$00,$04,$04,$28,$28,$00,$CB     ; dur 8 dx -4 dy 0 quadro 203
    dc.w    $83CC,$0FEF,$83D0,$FD00,$83D1,$0700,$0000,$00FF; 2E39C
    dc.w    $0000,$0000                                 ; 2E3AC
script_2E3B0:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $0C,$01,$FF,$FC,$00,$00,$04,$04,$28,$28,$00,$CB     ; dur 12 dx -4 dy 0 quadro 203
    dc.w    $FFFF,$4E71,$4E71                           ; 2E3BE
