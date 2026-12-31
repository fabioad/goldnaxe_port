* Golden Axe (Sega System 16B): Selecao de personagem: carrossel, placas e espadas
* $020FC a $028D7

sub_020FC:
    move.w  #$35,$140000.l                              ; 020FC
    lea.l   loc_6395E.l,a0                              ; 02104
    moveq   #$8,d0                                      ; 0210A
loc_0210C:
    bsr.w   sub_02166                                   ; 0210C
    dbra    d0,loc_0210C                                ; 02110
    lea.l   $c180.w,a6                                  ; 02114
    moveq   #$0,d0                                      ; 02118
    moveq   #$2,d7                                      ; 0211A
loc_0211C:
    move.b  d0,-$13a(a6)                                ; 0211C
    move.b  d0,$46(a6)                                  ; 02120 vel_z
    move.b  #$80,-$174(a6)                              ; 02124
    lea.l   $80(a6),a6                                  ; 0212A objeto_acoplado
    addq.w  #$1,d0                                      ; 0212E
    dbra    d7,loc_0211C                                ; 02130
    lea.l   loc_0D33A.l,a0                              ; 02134
    move.w  (a0),d0                                     ; 0213A
    lea.l   loc_0D345.l,a0                              ; 0213C
    btst.l  d0,(a0)                                     ; 02142
    bne.b   loc_02148                                   ; 02144
    rts                                                 ; 02146
loc_02148:
    move.w  #$8000,$0.w(a6)                             ; 02148 flags
    lea.l   sub_0218E.l,a0                              ; 0214E
    move.w  #$1494,$1e(a6)                              ; 02154
    move.w  #$1000,$20(a6)                              ; 0215A
    move.l  a0,$2(a6)                                   ; 02160 manipulador
    rts                                                 ; 02164

sub_02166:
    lea.l   $100c00.l,a1                                ; 02166
    adda.w  (a0)+,a1                                    ; 0216C
    move.l  (a0)+,d7                                    ; 0216E
    movea.l (a0)+,a2                                    ; 02170
    move.w  d7,d6                                       ; 02172
    swap    d7                                          ; 02174
loc_02176:
    swap    d7                                          ; 02176
    lea.l   (a1),a3                                     ; 02178
loc_0217A:
    move.w  (a2)+,(a1)+                                 ; 0217A
    dbra    d7,loc_0217A                                ; 0217C
    lea.l   $80(a3),a1                                  ; 02180
    move.w  d6,d7                                       ; 02184
    swap    d7                                          ; 02186
    dbra    d7,loc_02176                                ; 02188
    rts                                                 ; 0218C

sub_0218E:
    jsr     aleatorio.l                                 ; 0218E Gerador pseudoaleatorio.
    andi.w  #$3,d0                                      ; 02194
    bne.b   loc_021B2                                   ; 02198
    move.w  $40(a6),d0                                  ; 0219A vel_x
    addq.w  #$1,$40(a6)                                 ; 0219E vel_x
    andi.w  #$f,d0                                      ; 021A2
    lea.l   $80(a6),a5                                  ; 021A6 objeto_acoplado
    exg     a5,a6                                       ; 021AA
    bsr.w   sub_021B4                                   ; 021AC
    exg     a5,a6                                       ; 021B0
loc_021B2:
    rts                                                 ; 021B2

sub_021B4:
    moveq   #$f,d1                                      ; 021B4
loc_021B6:
    tst.w   $0.w(a6)                                    ; 021B6 flags
    bpl.b   loc_021C6                                   ; 021BA
    lea.l   $80(a6),a6                                  ; 021BC objeto_acoplado
    dbra    d1,loc_021B6                                ; 021C0
    rts                                                 ; 021C4
loc_021C6:
    move.w  #$8000,$0.w(a6)                             ; 021C6 flags
    lea.l   sub_0224C(pc),a0                            ; 021CC
    move.l  a0,$2(a6)                                   ; 021D0 manipulador
    move.b  #$1,$9(a6)                                  ; 021D4 ordem_de_desenho
    move.b  #$0,$d(a6)                                  ; 021DA
    clr.b   $23(a6)                                     ; 021E0 passo_do_script
    clr.b   $24(a6)                                     ; 021E4 duracao_do_passo
    move.b  #$6,$40(a6)                                 ; 021E8 vel_x
    lea.l   loc_02916(pc),a0                            ; 021EE
    adda.w  d0,a0                                       ; 021F2
    add.w   d0,d0                                       ; 021F4
    adda.w  d0,a0                                       ; 021F6
    moveq   #$0,d0                                      ; 021F8
    move.w  d0,d1                                       ; 021FA
    move.b  (a0)+,d1                                    ; 021FC
    move.b  (a0)+,d0                                    ; 021FE
    move.b  (a0)+,d2                                    ; 02200
    btst.b  #$0,d2                                      ; 02202
    beq.b   loc_0220E                                   ; 02206
    bset.b  #$0,$0.w(a6)                                ; 02208 flags
loc_0220E:
    move.w  #$287,d3                                    ; 0220E
    btst.b  #$1,d2                                      ; 02212
    beq.b   loc_0221C                                   ; 02216
    move.w  #$28d,d3                                    ; 02218
loc_0221C:
    move.w  d3,$6(a6)                                   ; 0221C quadro
    movea.w a5,a4                                       ; 02220
    dc.w    $D07C,$0018                                 ; 02222 add.w #$18, d0
    dc.w    $D27C,$0038                                 ; 02226 add.w #$38, d1
    jsr     sub_079B4.l                                 ; 0222A
    clr.w   $4c(a6)                                     ; 02230 vel_y
    move.w  #$30,$4e(a6)                                ; 02234
    move.w  #$800,$50(a6)                               ; 0223A
    move.b  #$59,$b(a6)                                 ; 02240 paleta
    jmp     aloca_paleta.l                              ; 02246

sub_0224C:
    tst.w   $4c(a6)                                     ; 0224C vel_y
    bne.b   loc_02290                                   ; 02250
    addq.b  #$1,$24(a6)                                 ; 02252 duracao_do_passo
    move.b  $24(a6),d0                                  ; 02256 duracao_do_passo
    cmp.b   $40(a6),d0                                  ; 0225A vel_x
    bcs.b   loc_022B4                                   ; 0225E
    clr.b   $24(a6)                                     ; 02260 duracao_do_passo
    addq.w  #$1,$6(a6)                                  ; 02264 quadro
    addq.b  #$1,$23(a6)                                 ; 02268 passo_do_script
    cmpi.b  #$5,$23(a6)                                 ; 0226C passo_do_script
    bcs.b   loc_022B4                                   ; 02272
    move.w  #$f,d0                                      ; 02274
    cmpi.w  #$28c,$6(a6)                                ; 02278 quadro
    beq.b   loc_02284                                   ; 0227E
    move.w  #$1b,d0                                     ; 02280
loc_02284:
    add.w   d0,$18(a6)                                  ; 02284 y
    move.w  #$200,$4c(a6)                               ; 02288 vel_y
    bra.b   loc_022A8                                   ; 0228E
loc_02290:
    btst.b  #$3,$0.w(a6)                                ; 02290 flags
    bne.b   loc_022A8                                   ; 02296
    clr.w   $0.w(a6)                                    ; 02298 flags
    jsr     libera_paleta.l                             ; 0229C Libera a linha de paleta do objeto.
    jmp     oculta_sprite.l                             ; 022A2
loc_022A8:
    jsr     sub_045EC.l                                 ; 022A8
    jsr     integra_y.l                                 ; 022AE
loc_022B4:
    jmp     desenha_topo_centro.l                       ; 022B4

sub_022BA:
    lea.l   $c000.w,a6                                  ; 022BA objetos
    lea.l   $e000.w,a5                                  ; 022BE jogador1
    lea.l   $c180.w,a4                                  ; 022C2
    move.w  #$1050,d6                                   ; 022C6
    bra.b   loc_022DC                                   ; 022CA

sub_022CC:
    lea.l   $c180.w,a6                                  ; 022CC
    lea.l   $e080.w,a5                                  ; 022D0 jogador2
    lea.l   $c000.w,a4                                  ; 022D4 objetos
    move.w  #$10e8,d6                                   ; 022D8
loc_022DC:
    tst.b   $ec2a.w                                     ; 022DC contador_de_quadros
    beq.b   loc_022F2                                   ; 022E0
    move.b  $ec2b.w,d0                                  ; 022E2 contador_de_quadros_baixo
    cmpi.b  #$1,d0                                      ; 022E6
    bcc.b   loc_022EE                                   ; 022EA
    moveq   #$1,d0                                      ; 022EC
loc_022EE:
    move.b  d0,$ec2c.w                                  ; 022EE
loc_022F2:
    move.w  a5,$38(a6)                                  ; 022F2 registro_de_ia
    move.w  a4,$3c(a6)                                  ; 022F6
    movea.w a6,a5                                       ; 022FA
    lea.l   loc_02946(pc),a2                            ; 022FC
    moveq   #$0,d0                                      ; 02300
    moveq   #$2,d7                                      ; 02302
loc_02304:
    move.w  #$8000,$0.w(a6)                             ; 02304 flags
    lea.l   carrossel_personagem(pc),a0                 ; 0230A carrossel_personagem
    move.l  a0,$2(a6)                                   ; 0230E manipulador
    move.w  a5,$3a(a6)                                  ; 02312
    move.b  #$2,$9(a6)                                  ; 02316 ordem_de_desenho
    move.b  #$81,$d(a6)                                 ; 0231C
    clr.b   $23(a6)                                     ; 02322 passo_do_script
    move.b  #$1,$24(a6)                                 ; 02326 duracao_do_passo
    move.b  #$ff,$4c(a6)                                ; 0232C vel_y
    move.l  (a2)+,$28(a6)                               ; 02332 script
    move.l  (a2)+,$4a(a6)                               ; 02336 alvo_vel_z
    move.w  (a2)+,d0                                    ; 0233A
    move.b  d0,$b(a6)                                   ; 0233C paleta
    move.w  (a2)+,$40(a6)                               ; 02340 vel_x
    move.w  d6,$4e(a6)                                  ; 02344
    move.w  #$1494,$50(a6)                              ; 02348
    move.w  #$1000,$34(a6)                              ; 0234E y_base
    move.w  #$20,$42(a6)                                ; 02354 acel_x
    jsr     aloca_paleta.l                              ; 0235A Procura ou carrega a paleta +$0B numa das linhas do hardware.
    lea.l   $80(a6),a6                                  ; 02360 objeto_acoplado
    dbra    d7,loc_02304                                ; 02364
    rts                                                 ; 02368

sub_0236A:
    move.w  a6,-(a7)                                    ; 0236A
    bsr.b   sub_0238E                                   ; 0236C
    movea.w (a7)+,a6                                    ; 0236E
    rts                                                 ; 02370

sub_02372:
    btst.b  #$0,$ec28.w                                 ; 02372
    beq.b   loc_02380                                   ; 02378
    lea.l   $c000.w,a6                                  ; 0237A objetos
    bsr.b   sub_0238E                                   ; 0237E
loc_02380:
    btst.b  #$0,$ec29.w                                 ; 02380
    beq.w   loc_02402                                   ; 02386
    lea.l   $c180.w,a6                                  ; 0238A

sub_0238E:
    movea.w $3c(a6),a4                                  ; 0238E
    movea.w $38(a6),a5                                  ; 02392 registro_de_ia
    tst.b   $48(a6)                                     ; 02396 acel_z
    bmi.b   loc_02402                                   ; 0239A
    move.b  $22(a6),d1                                  ; 0239C estado
    tst.b   $48(a4)                                     ; 023A0
    beq.b   loc_023CC                                   ; 023A4
    moveq   #$1,d2                                      ; 023A6
    tst.w   $44(a6)                                     ; 023A8 alvo_vel_x
    beq.b   loc_023B4                                   ; 023AC
    bpl.b   loc_023BA                                   ; 023AE
    neg.b   d2                                          ; 023B0
    bra.b   loc_023BA                                   ; 023B2
loc_023B4:
    cmp.b   $22(a4),d1                                  ; 023B4
    bne.b   loc_023CC                                   ; 023B8
loc_023BA:
    add.b   d2,d1                                       ; 023BA
    bpl.b   loc_023C2                                   ; 023BC
    moveq   #$2,d1                                      ; 023BE
    bra.b   loc_023B4                                   ; 023C0
loc_023C2:
    cmpi.b  #$3,d1                                      ; 023C2
    bcs.b   loc_023B4                                   ; 023C6
    moveq   #$0,d1                                      ; 023C8
    bra.b   loc_023B4                                   ; 023CA
loc_023CC:
    move.b  d1,$37(a5)                                  ; 023CC
    move.w  d1,-(a7)                                    ; 023D0
    move.w  (a7)+,d1                                    ; 023D2
    moveq   #$1,d2                                      ; 023D4
    move.b  #$ff,$48(a6)                                ; 023D6 acel_z
    bsr.b   sub_023E8                                   ; 023DC
    tst.b   $48(a4)                                     ; 023DE
    bmi.b   loc_02402                                   ; 023E2
    movea.w a4,a6                                       ; 023E4
    moveq   #$0,d2                                      ; 023E6

sub_023E8:
    move.b  d2,$47(a6)                                  ; 023E8
    cmp.b   $46(a6),d1                                  ; 023EC vel_z
    bne.b   loc_023F6                                   ; 023F0
    addq.b  #$1,$47(a6)                                 ; 023F2
loc_023F6:
    lea.l   $80(a6),a6                                  ; 023F6 objeto_acoplado
    cmpi.b  #$2,-$3a(a6)                                ; 023FA
    bne.b   sub_023E8                                   ; 02400
loc_02402:
    rts                                                 ; 02402

sub_02404:
    cmpi.b  #$2,$47(a6)                                 ; 02404
    beq.b   loc_02440                                   ; 0240A
    tas.b   $49(a6)                                     ; 0240C
    bne.b   loc_0247C                                   ; 02410
    move.b  #$9f,d0                                     ; 02412
    jsr     toca_som.l                                  ; 02416 Poe o comando D0 na fila $EC40.
    lea.l   script_02988(pc),a0                         ; 0241C script_02988
    move.l  a0,$28(a6)                                  ; 02420 script
    clr.b   $23(a6)                                     ; 02424 passo_do_script
    move.b  #$1,$24(a6)                                 ; 02428 duracao_do_passo
    move.b  #$45,$b(a6)                                 ; 0242E paleta
    jsr     libera_paleta.l                             ; 02434 Libera a linha de paleta do objeto.
    jmp     aloca_paleta.l                              ; 0243A
loc_02440:
    movea.w $3a(a6),a1                                  ; 02440
    movea.w $38(a1),a2                                  ; 02444
    move.b  $37(a2),d0                                  ; 02448
    cmp.b   $22(a1),d0                                  ; 0244C
    bne.b   loc_0247A                                   ; 02450
    tst.w   $44(a1)                                     ; 02452
    bne.b   loc_0247A                                   ; 02456
    tas.b   $49(a6)                                     ; 02458
    bne.b   loc_0247C                                   ; 0245C
    move.b  #$9e,d0                                     ; 0245E
    jsr     toca_som.l                                  ; 02462 Poe o comando D0 na fila $EC40.
    movea.l $4a(a6),a0                                  ; 02468 alvo_vel_z
    move.l  a0,$28(a6)                                  ; 0246C script
    clr.b   $23(a6)                                     ; 02470 passo_do_script
    move.b  #$1,$24(a6)                                 ; 02474 duracao_do_passo
loc_0247A:
    rts                                                 ; 0247A
loc_0247C:
    tst.b   $23(a6)                                     ; 0247C passo_do_script
    bne.b   loc_0247A                                   ; 02480
    cmpi.b  #$1,$24(a6)                                 ; 02482 duracao_do_passo
    bne.b   loc_0247A                                   ; 02488
    clr.b   $4c(a6)                                     ; 0248A vel_y
    rts                                                 ; 0248E

* Move o personagem na elipse do carrossel usando a tabela de seno.
carrossel_personagem:
    jsr     restaura_posicao.l                          ; 02490 Volta a posicao base antes do deslocamento do script.
    tst.b   $47(a6)                                     ; 02496
    beq.b   loc_024A0                                   ; 0249A
    bsr.w   sub_02404                                   ; 0249C
loc_024A0:
    cmpi.b  #$1,$46(a6)                                 ; 024A0 vel_z
    bhi.w   loc_0258C                                   ; 024A6
    beq.w   sub_02510                                   ; 024AA
    tst.b   $48(a6)                                     ; 024AE acel_z
    bmi.b   sub_02510                                   ; 024B2
    movea.w $38(a6),a5                                  ; 024B4 registro_de_ia
    tst.w   $44(a6)                                     ; 024B8 alvo_vel_x
    bne.b   sub_02510                                   ; 024BC
    move.b  $1e(a5),d0                                  ; 024BE
    move.b  $20(a5),d1                                  ; 024C2
    moveq   #$7,d2                                      ; 024C6
    and.b   d0,d2                                       ; 024C8
    beq.b   loc_024FA                                   ; 024CA
    bsr.w   sub_0236A                                   ; 024CC
    tst.b   $48(a6)                                     ; 024D0 acel_z
    bpl.b   loc_024FA                                   ; 024D4
    tst.w   $0.w(a4)                                    ; 024D6
    bpl.b   loc_024E2                                   ; 024DA
    tst.b   $48(a4)                                     ; 024DC
    bpl.b   loc_024F4                                   ; 024E0
loc_024E2:
    tas.b   $ec2a.w                                     ; 024E2 contador_de_quadros
    bne.b   loc_024EE                                   ; 024E6
    move.b  $ec2c.w,$ec2b.w                             ; 024E8 contador_de_quadros_baixo
loc_024EE:
    move.w  #$100,$ec2c.w                               ; 024EE
loc_024F4:
    bsr.w   sub_02404                                   ; 024F4
    bra.b   sub_02510                                   ; 024F8
loc_024FA:
    moveq   #-$40,d2                                    ; 024FA
    and.b   d0,d2                                       ; 024FC
    beq.b   sub_02510                                   ; 024FE
    move.w  #$3,d1                                      ; 02500
    andi.b  #$80,d2                                     ; 02504
    bne.b   loc_0250C                                   ; 02508
    neg.w   d1                                          ; 0250A
loc_0250C:
    move.w  d1,$44(a6)                                  ; 0250C alvo_vel_x

sub_02510:
    movea.w $3a(a6),a4                                  ; 02510
    move.w  $44(a4),d1                                  ; 02514
    add.w   $40(a6),d1                                  ; 02518 vel_x
    cmpi.w  #$202,d1                                    ; 0251C
    bne.b   loc_02528                                   ; 02520
    move.w  #$201,d1                                    ; 02522
    bra.b   loc_02532                                   ; 02526
loc_02528:
    cmpi.w  #$fffe,d1                                   ; 02528
    bne.b   loc_02532                                   ; 0252C
    move.w  #$ffff,d1                                   ; 0252E
loc_02532:
    andi.w  #$1ff,d1                                    ; 02532
    move.w  d1,$40(a6)                                  ; 02536 vel_x
    jsr     seno_cosseno.l                              ; 0253A Tabela de seno.
    muls.w  $42(a6),d1                                  ; 02540 acel_x
    asr.w   #$8,d1                                      ; 02544
    move.w  $4e(a6),d2                                  ; 02546
    addx.w  d2,d1                                       ; 0254A
    move.w  d1,$10(a6)                                  ; 0254C x
    move.w  d0,d1                                       ; 02550
    neg.w   d0                                          ; 02552
    ext.l   d0                                          ; 02554
    divs.w  #$a,d0                                      ; 02556
    add.w   $50(a6),d0                                  ; 0255A
    move.w  d0,$14(a6)                                  ; 0255E z
    addi.w  #$100,d1                                    ; 02562
    cmpi.w  #$200,d1                                    ; 02566
    bne.b   loc_02570                                   ; 0256A
    move.w  #$1ff,d1                                    ; 0256C
loc_02570:
    asr.w   #$5,d1                                      ; 02570
    move.b  d1,$e(a6)                                   ; 02572
    tst.b   $4c(a6)                                     ; 02576 vel_y
    bne.b   loc_02580                                   ; 0257A
    addq.b  #$1,$24(a6)                                 ; 0257C duracao_do_passo
loc_02580:
    jsr     script_simples_salvando.l                   ; 02580 Salva a posicao base e cai em $BE34.
    jmp     desenha_base_centro.l                       ; 02586
loc_0258C:
    bsr.b   sub_02510                                   ; 0258C
    moveq   #$0,d7                                      ; 0258E
    move.w  $40(a4),d6                                  ; 02590
    cmpi.w  #$100,d6                                    ; 02594
    beq.b   loc_025AA                                   ; 02598
    addq.b  #$1,d7                                      ; 0259A
    cmpi.w  #$1ab,d6                                    ; 0259C
    beq.b   loc_025AA                                   ; 025A0
    addq.b  #$1,d7                                      ; 025A2
    cmpi.w  #$55,d6                                     ; 025A4
    bne.b   loc_025E2                                   ; 025A8
loc_025AA:
    tst.b   $48(a4)                                     ; 025AA
    bpl.b   loc_025BC                                   ; 025AE
    movea.w $38(a4),a0                                  ; 025B0
    cmp.b   $37(a0),d7                                  ; 025B4
    beq.b   loc_025DA                                   ; 025B8
    bra.b   loc_025CC                                   ; 025BA
loc_025BC:
    movea.w $3c(a4),a1                                  ; 025BC
    tst.b   $48(a1)                                     ; 025C0
    bpl.b   loc_025DA                                   ; 025C4
    cmp.b   $22(a1),d7                                  ; 025C6
    bne.b   loc_025DA                                   ; 025CA
loc_025CC:
    tst.w   $44(a4)                                     ; 025CC
    bne.b   loc_025E2                                   ; 025D0
    move.w  #$3,$44(a4)                                 ; 025D2
    bra.b   loc_025E2                                   ; 025D8
loc_025DA:
    move.b  d7,$22(a4)                                  ; 025DA
    clr.w   $44(a4)                                     ; 025DE
loc_025E2:
    rts                                                 ; 025E2

sub_025E4:
    lea.l   $110ce0.l,a0                                ; 025E4
    lea.l   $c300.w,a6                                  ; 025EA
    lea.l   $e080.w,a4                                  ; 025EE jogador2
    move.w  #$b8,d5                                     ; 025F2
    move.b  $e037.w,d6                                  ; 025F6
    bra.b   loc_02612                                   ; 025FA

sub_025FC:
    lea.l   $110cb2.l,a0                                ; 025FC
    lea.l   $c100.w,a6                                  ; 02602
    lea.l   $e000.w,a4                                  ; 02606 jogador1
    move.w  #$88,d5                                     ; 0260A
    move.b  $e0b7.w,d6                                  ; 0260E
loc_02612:
    move.w  a0,$3a(a6)                                  ; 02612
    lea.l   loc_02A20(pc),a1                            ; 02616
    moveq   #$0,d0                                      ; 0261A
loc_0261C:
    move.b  (a1)+,d0                                    ; 0261C
    beq.b   loc_02624                                   ; 0261E
    move.w  d0,(a0)+                                    ; 02620
    bra.b   loc_0261C                                   ; 02622
loc_02624:
    andi.w  #$3,d6                                      ; 02624
    move.b  #$81,$d(a6)                                 ; 02628
    move.b  #$1,$8d(a6)                                 ; 0262E
    clr.b   $24(a6)                                     ; 02634 duracao_do_passo
    move.b  #$20,$a4(a6)                                ; 02638 acoplado.duracao_do_passo
    moveq   #$1,d7                                      ; 0263E
loc_02640:
    move.w  a4,$38(a6)                                  ; 02640 registro_de_ia
    move.w  #$8000,$0.w(a6)                             ; 02644 flags
    lea.l   sub_02722(pc),a0                            ; 0264A
    move.l  a0,$2(a6)                                   ; 0264E manipulador
    move.b  #$2,$9(a6)                                  ; 02652 ordem_de_desenho
    moveq   #$0,d0                                      ; 02658
    move.b  d0,$23(a6)                                  ; 0265A passo_do_script
    move.b  d0,$e(a6)                                   ; 0265E
    move.w  d0,$42(a6)                                  ; 02662 acel_x
    move.w  d5,$40(a6)                                  ; 02666 vel_x
    move.w  #$478,$4c(a6)                               ; 0266A vel_y
    move.w  #$1800,d0                                   ; 02670
    move.w  d0,$14(a6)                                  ; 02674 z
    move.w  d0,$30(a6)                                  ; 02678 z_base
    move.w  d0,$1e(a6)                                  ; 0267C
    move.w  #$e0,d1                                     ; 02680
    add.w   $ed28.w,d1                                  ; 02684
    sub.w   $ecfa.w,d1                                  ; 02688
    subi.w  #$1000,d0                                   ; 0268C
    move.w  d0,d2                                       ; 02690
    lsr.w   #$2,d2                                      ; 02692
    sub.w   d2,d0                                       ; 02694
    sub.w   d0,d1                                       ; 02696
    addi.w  #$1000,d1                                   ; 02698
    move.w  d1,$18(a6)                                  ; 0269C y
    move.w  d1,$34(a6)                                  ; 026A0 y_base
    move.w  d0,$20(a6)                                  ; 026A4
    move.b  d6,$22(a6)                                  ; 026A8 estado
    lea.l   loc_029D8(pc),a0                            ; 026AC
    move.w  d6,d0                                       ; 026B0
    add.w   d0,d0                                       ; 026B2
    move.b  (a0,d0.w),d1                                ; 026B4
    move.b  d1,$b(a6)                                   ; 026B8 paleta
    move.b  d1,$44(a6)                                  ; 026BC alvo_vel_x
    move.b  $1(a0,d0.w),$45(a6)                         ; 026C0
    add.w   d0,d0                                       ; 026C6
    move.l  $8(a0,d0.w),$28(a6)                         ; 026C8 script
    jsr     aloca_paleta.l                              ; 026CE Procura ou carrega a paleta +$0B numa das linhas do hardware.
    lea.l   $80(a6),a6                                  ; 026D4 objeto_acoplado
    addq.w  #$1,d6                                      ; 026D8
    dbra    d7,loc_02640                                ; 026DA
    subq.b  #$1,d6                                      ; 026DE
    cmpi.b  #$3,d6                                      ; 026E0
    bcs.b   loc_026E8                                   ; 026E4
    subq.b  #$3,d6                                      ; 026E6
loc_026E8:
    move.b  d6,$37(a4)                                  ; 026E8
    move.b  $ec20.w,d7                                  ; 026EC
    bclr.b  #$0,$ec20.w                                 ; 026F0
    bsr.b   sub_026FE                                   ; 026F6
    move.b  d7,$ec20.w                                  ; 026F8
    rts                                                 ; 026FC

sub_026FE:
    lea.l   $110001.l,a1                                ; 026FE
    adda.w  $3a(a6),a1                                  ; 02704
    lea.l   loc_02A20(pc),a0                            ; 02708
    moveq   #$e,d0                                      ; 0270C
    btst.b  #$0,$ec20.w                                 ; 0270E
    beq.b   loc_0271C                                   ; 02714
    jmp     sub_03EB0.l                                 ; 02716
loc_0271C:
    jmp     sub_03EBA.l                                 ; 0271C

sub_02722:
    bsr.b   sub_026FE                                   ; 02722
    movea.w $38(a6),a4                                  ; 02724 registro_de_ia
    tst.b   $42(a6)                                     ; 02728 acel_x
    beq.b   loc_02742                                   ; 0272C
    move.b  $24(a6),d1                                  ; 0272E duracao_do_passo
    andi.b  #$1f,d1                                     ; 02732
    bne.w   loc_02894                                   ; 02736
    clr.b   $23(a6)                                     ; 0273A passo_do_script
    bra.w   loc_027B0                                   ; 0273E
loc_02742:
    subq.b  #$1,$4d(a6)                                 ; 02742
    bcc.b   loc_02756                                   ; 02746
    move.b  #$78,$4d(a6)                                ; 02748
    subq.b  #$1,$4c(a6)                                 ; 0274E vel_y
    bcs.w   loc_027A2                                   ; 02752
loc_02756:
    moveq   #$0,d0                                      ; 02756
    move.b  $4c(a6),d0                                  ; 02758 vel_y
    ori.b   #$30,d0                                     ; 0275C
    lea.l   $110000.l,a0                                ; 02760
    move.w  $3a(a6),d1                                  ; 02766
    addi.w  #$8c,d1                                     ; 0276A
    adda.w  d1,a0                                       ; 0276E
    move.w  d0,(a0)                                     ; 02770
    move.b  $24(a6),d1                                  ; 02772 duracao_do_passo
    andi.b  #$1f,d1                                     ; 02776
    bne.w   loc_02894                                   ; 0277A
    clr.b   $23(a6)                                     ; 0277E passo_do_script
    move.b  $1e(a4),d0                                  ; 02782
    tst.b   $eccc.w                                     ; 02786
    beq.b   loc_02790                                   ; 0278A
    move.b  #$2,d0                                      ; 0278C
loc_02790:
    andi.b  #$c7,d0                                     ; 02790
    beq.w   loc_02894                                   ; 02794
    move.b  d0,d1                                       ; 02798
    andi.b  #$7,d1                                      ; 0279A
    beq.w   loc_02866                                   ; 0279E
loc_027A2:
    move.b  #$ff,$42(a6)                                ; 027A2 acel_x
    tst.b   $23(a6)                                     ; 027A8 passo_do_script
    bne.w   loc_02894                                   ; 027AC
loc_027B0:
    btst.b  #$7,$d(a6)                                  ; 027B0
    beq.b   loc_027F0                                   ; 027B6
    addq.b  #$1,$43(a6)                                 ; 027B8
    cmpi.b  #$18,$43(a6)                                ; 027BC
    bcc.b   loc_027F0                                   ; 027C2
    move.b  $44(a6),$b(a6)                              ; 027C4 alvo_vel_x; paleta
    btst.b  #$1,$ec2b.w                                 ; 027CA contador_de_quadros_baixo
    beq.b   loc_027D8                                   ; 027D0
    move.b  $45(a6),$b(a6)                              ; 027D2 paleta
loc_027D8:
    jsr     aloca_paleta.l                              ; 027D8 Procura ou carrega a paleta +$0B numa das linhas do hardware.
    jsr     libera_paleta.l                             ; 027DE Libera a linha de paleta do objeto.
    moveq   #$1,d0                                      ; 027E4
    bsr.w   sub_02830                                   ; 027E6
    jmp     desenha_base_centro.l                       ; 027EA
loc_027F0:
    clr.w   $0.w(a6)                                    ; 027F0 flags
    jsr     libera_paleta.l                             ; 027F4 Libera a linha de paleta do objeto.
    jsr     oculta_sprite.l                             ; 027FA Marca o registro de sprite como escondido.
    btst.b  #$7,$d(a6)                                  ; 02800
    bne.b   loc_0280A                                   ; 02806
    rts                                                 ; 02808
loc_0280A:
    move.w  a6,-(a7)                                    ; 0280A
    cmpa.w  #$e000,a4                                   ; 0280C
    bne.b   loc_02820                                   ; 02810
    move.b  #$1,$ec28.w                                 ; 02812
    jsr     cria_jogador_1.l                            ; 02818
    bra.b   loc_0282C                                   ; 0281E
loc_02820:
    move.b  #$1,$ec29.w                                 ; 02820
    jsr     cria_jogador_2.l                            ; 02826
loc_0282C:
    movea.w (a7)+,a6                                    ; 0282C
    rts                                                 ; 0282E

sub_02830:
    add.w   $40(a6),d0                                  ; 02830 vel_x
    add.w   $ed32.w,d0                                  ; 02834 camera_x
    move.w  d0,$10(a6)                                  ; 02838 x
    move.w  d0,$2c(a6)                                  ; 0283C x_base
    move.w  d0,$1c(a6)                                  ; 02840
    move.w  #$800,d0                                    ; 02844
    move.w  #$e0,d1                                     ; 02848
    add.w   $ed28.w,d1                                  ; 0284C
    sub.w   $ecfa.w,d1                                  ; 02850
    move.w  d0,d2                                       ; 02854
    lsr.w   #$2,d2                                      ; 02856
    sub.w   d2,d0                                       ; 02858
    sub.w   d0,d1                                       ; 0285A
    addi.w  #$1000,d1                                   ; 0285C
    move.w  d1,$18(a6)                                  ; 02860 y
    rts                                                 ; 02864
loc_02866:
    andi.b  #$c0,d0                                     ; 02866
    beq.b   loc_02894                                   ; 0286A
    moveq   #$1,d1                                      ; 0286C
    andi.b  #$80,d0                                     ; 0286E
    beq.b   loc_02876                                   ; 02872
    neg.b   d1                                          ; 02874
loc_02876:
    move.b  d1,$23(a6)                                  ; 02876 passo_do_script
    cmpi.b  #$20,$24(a6)                                ; 0287A duracao_do_passo
    bne.b   loc_02894                                   ; 02880
    move.b  $22(a6),d2                                  ; 02882 estado
    addq.b  #$1,d2                                      ; 02886
    cmpi.b  #$3,d2                                      ; 02888
    bcs.b   loc_02890                                   ; 0288C
    subq.b  #$3,d2                                      ; 0288E
loc_02890:
    move.b  d2,$37(a4)                                  ; 02890
loc_02894:
    moveq   #$0,d0                                      ; 02894
    move.b  $23(a6),d1                                  ; 02896 passo_do_script
    add.b   $24(a6),d1                                  ; 0289A duracao_do_passo
    andi.b  #$3f,d1                                     ; 0289E
    move.b  d1,$24(a6)                                  ; 028A2 duracao_do_passo
    move.b  #$1,$d(a6)                                  ; 028A6
    btst.b  #$5,d1                                      ; 028AC
    bne.b   loc_028C0                                   ; 028B0
    move.w  d1,d0                                       ; 028B2
    lsr.b   #$1,d0                                      ; 028B4
    andi.w  #$e,d0                                      ; 028B6
    bset.b  #$7,$d(a6)                                  ; 028BA
loc_028C0:
    movea.l $28(a6),a0                                  ; 028C0 script
    move.w  (a0,d0.w),$6(a6)                            ; 028C4 quadro
    lsl.w   #$1,d0                                      ; 028CA
    addq.w  #$1,d0                                      ; 028CC
    bsr.w   sub_02830                                   ; 028CE
    jmp     desenha_base_centro.l                       ; 028D2
