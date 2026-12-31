* Golden Axe (Sega System 16B): Dragao azul (sopro): livre e com cada inimigo montado
* $2E3C4 a $31787

sub_2E3C4:
    bsr.w   sub_2E3F4                                   ; 2E3C4
    move.b  #$ff,$5c(a6)                                ; 2E3C8
    move.b  #$c,$22(a6)                                 ; 2E3CE estado
    move.w  #$708,d0                                    ; 2E3D4
    sub.w   $74(a6),d0                                  ; 2E3D8 parametro_de_aparicao
    move.w  d0,$26(a6)                                  ; 2E3DC temporizador
    clr.w   $74(a6)                                     ; 2E3E0 parametro_de_aparicao
    bset.b  #$2,$80(a6)                                 ; 2E3E4 objeto_acoplado
    lea.l   script_2F5E4(pc),a0                         ; 2E3EA script_2F5E4
    move.l  a0,$28(a6)                                  ; 2E3EE script
    rts                                                 ; 2E3F2

sub_2E3F4:
    moveq   #$1b,d0                                     ; 2E3F4
    move.b  #$8,$f0(a6)                                 ; 2E3F6 acoplado.energia
    bsr.b   sub_2E44E                                   ; 2E3FC
    move.b  #$0,$bf(a6)                                 ; 2E3FE acoplado.variante
    rts                                                 ; 2E404
    moveq   #$18,d0                                     ; 2E406
    move.b  #$10,$f0(a6)                                ; 2E408 acoplado.energia
    bsr.b   sub_2E44E                                   ; 2E40E
    move.b  #$1,$bf(a6)                                 ; 2E410 acoplado.variante
    rts                                                 ; 2E416
    moveq   #$1d,d0                                     ; 2E418
    move.b  #$10,$f0(a6)                                ; 2E41A acoplado.energia
    bsr.b   sub_2E44E                                   ; 2E420
    move.b  #$2,$bf(a6)                                 ; 2E422 acoplado.variante
    rts                                                 ; 2E428
    moveq   #$1a,d0                                     ; 2E42A
    move.b  #$10,$f0(a6)                                ; 2E42C acoplado.energia
    bsr.b   sub_2E44E                                   ; 2E432
    move.b  #$3,$bf(a6)                                 ; 2E434 acoplado.variante
    rts                                                 ; 2E43A
    moveq   #$0,d0                                      ; 2E43C
    move.b  #$18,$f0(a6)                                ; 2E43E acoplado.energia
    bsr.b   sub_2E44E                                   ; 2E444
    move.b  #$4,$bf(a6)                                 ; 2E446 acoplado.variante
    rts                                                 ; 2E44C

sub_2E44E:
    move.w  d0,-(a7)                                    ; 2E44E
    lea.l   dragao_azul_a(pc),a0                        ; 2E450 dragao_azul_a
    move.l  a0,$2(a6)                                   ; 2E454 manipulador
    lea.l   script_2F11E(pc),a0                         ; 2E458 script_2F11E
    move.l  a0,$28(a6)                                  ; 2E45C script
    move.w  #$f40c,$52(a6)                              ; 2E460
    move.b  #$43,$b(a6)                                 ; 2E466 paleta
    move.b  #$1,$24(a6)                                 ; 2E46C duracao_do_passo
    move.b  #$20,$70(a6)                                ; 2E472 energia
    move.b  #$10,$73(a6)                                ; 2E478 golpes_que_da
    move.b  #$30,$72(a6)                                ; 2E47E golpes_que_recebe
    jsr     aloca_paleta.l                              ; 2E484 Procura ou carrega a paleta +$0B numa das linhas do hardware.
    jsr     sub_0C174.l                                 ; 2E48A
    move.w  (a7)+,d0                                    ; 2E490
    jmp     monta_cavaleiro.l                           ; 2E492

sub_2E498:
    move.l  a6,-(a7)                                    ; 2E498
    jsr     sub_0C18E.l                                 ; 2E49A
    bcc.b   loc_2E512                                   ; 2E4A0
    movea.l (a7),a5                                     ; 2E4A2
    lea.l   dragao_azul_a(pc),a0                        ; 2E4A4 dragao_azul_a
    move.l  a0,$2(a6)                                   ; 2E4A8 manipulador
    lea.l   script_2F11E(pc),a0                         ; 2E4AC script_2F11E
    move.l  a0,$28(a6)                                  ; 2E4B0 script
    move.w  #$f40c,$52(a6)                              ; 2E4B4
    move.b  #$43,$b(a6)                                 ; 2E4BA paleta
    move.b  #$1,$24(a6)                                 ; 2E4C0 duracao_do_passo
    move.b  #$20,$70(a6)                                ; 2E4C6 energia
    move.b  #$10,$73(a6)                                ; 2E4CC golpes_que_da
    move.b  #$30,$72(a6)                                ; 2E4D2 golpes_que_recebe
    move.w  $10(a5),$2c(a6)                             ; 2E4D8 x_base
    move.w  $14(a5),$30(a6)                             ; 2E4DE z_base
    move.w  $18(a5),$34(a6)                             ; 2E4E4 y_base
    move.b  $c(a5),$c(a6)                               ; 2E4EA direcao(b7)/costas(b4)
    move.b  $65(a5),$65(a6)                             ; 2E4F0
    addq.b  #$1,$65(a6)                                 ; 2E4F6
    move.w  #$690,$26(a6)                               ; 2E4FA temporizador
    bsr.w   sub_2ED96                                   ; 2E500
    jsr     aloca_paleta.l                              ; 2E504 Procura ou carrega a paleta +$0B numa das linhas do hardware.
    moveq   #$18,d0                                     ; 2E50A
    jsr     monta_cavaleiro.l                           ; 2E50C Mostra o cavaleiro sobre a montaria.
loc_2E512:
    movea.l (a7)+,a6                                    ; 2E512
    rts                                                 ; 2E514

* Manipulador de objeto.
dragao_azul_a:
    tst.b   $ec9f.w                                     ; 2E516 magia_em_curso
    beq.b   loc_2E522                                   ; 2E51A
    jmp     sub_0A8A0.l                                 ; 2E51C
loc_2E522:
    tst.b   $64(a6)                                     ; 2E522 espera
    beq.b   loc_2E544                                   ; 2E526
    subq.b  #$1,$64(a6)                                 ; 2E528 espera
    move.b  $58(a6),d0                                  ; 2E52C colisao
    andi.b  #$c0,d0                                     ; 2E530
    bne.b   loc_2E544                                   ; 2E534
    cmpi.b  #$8,$64(a6)                                 ; 2E536 espera
    bcs.b   loc_2E544                                   ; 2E53C
    move.b  #$7,$64(a6)                                 ; 2E53E espera
loc_2E544:
    bclr.b  #$2,$0.w(a6)                                ; 2E544 flags
    beq.b   loc_2E560                                   ; 2E54A
    jmp     sub_0CBD8.l                                 ; 2E54C
    bsr.w   sub_2ED30                                   ; 2E552
    move.b  $8b(a6),d0                                  ; 2E556 acoplado.paleta
    jsr     monta_cavaleiro.l                           ; 2E55A Mostra o cavaleiro sobre a montaria.
loc_2E560:
    jsr     restaura_posicao.l                          ; 2E560 Volta a posicao base antes do deslocamento do script.
    jsr     ia_sorteia_temperamento.l                   ; 2E566 A cada 128 quadros troca +$3D.
    addq.w  #$1,$26(a6)                                 ; 2E56C temporizador
    bclr.b  #$7,$d(a6)                                  ; 2E570
    tst.b   $79(a6)                                     ; 2E576 golpe_recebido
    beq.b   loc_2E5A2                                   ; 2E57A
    tst.b   $7b(a6)                                     ; 2E57C vulnerabilidade
    bpl.b   loc_2E58C                                   ; 2E580
    clr.b   $79(a6)                                     ; 2E582 golpe_recebido
    clr.b   $7a(a6)                                     ; 2E586
    bra.b   loc_2E5A2                                   ; 2E58A
loc_2E58C:
    lea.l   tabela_de_reacoes_azul_a(pc),a0             ; 2E58C tabela_de_reacoes_azul_a
    moveq   #$0,d0                                      ; 2E590
    move.b  $79(a6),d0                                  ; 2E592 golpe_recebido
    subq.w  #$1,d0                                      ; 2E596
    add.w   d0,d0                                       ; 2E598
    add.w   d0,d0                                       ; 2E59A
    movea.l (a0,d0.w),a0                                ; 2E59C
    jsr     (a0)                                        ; 2E5A0
loc_2E5A2:
    btst.b  #$3,$0.w(a6)                                ; 2E5A2 flags
    bne.b   loc_2E5E6                                   ; 2E5A8
    cmpi.b  #$c,$22(a6)                                 ; 2E5AA estado
    bne.b   loc_2E5B6                                   ; 2E5B0
    addq.w  #$8,$26(a6)                                 ; 2E5B2 temporizador
loc_2E5B6:
    cmpi.b  #$d,$22(a6)                                 ; 2E5B6 estado
    beq.b   loc_2E5E2                                   ; 2E5BC
    cmpi.b  #$e,$22(a6)                                 ; 2E5BE estado
    beq.b   loc_2E5E6                                   ; 2E5C4
    cmpi.w  #$1500,$54(a6)                              ; 2E5C6 altura_do_chao
    bcs.b   loc_2E5E6                                   ; 2E5CC
    cmpi.w  #$1400,$18(a6)                              ; 2E5CE y
    bcs.b   loc_2E5E6                                   ; 2E5D4
    subq.w  #$1,$ed5a.w                                 ; 2E5D6 inimigos_vivos
    moveq   #$2,d1                                      ; 2E5DA
    jsr     ia_perde_registro.l                         ; 2E5DC Libera o registro e conta a derrota.
loc_2E5E2:
    bsr.w   sub_2EF7A                                   ; 2E5E2
loc_2E5E6:
    moveq   #$0,d6                                      ; 2E5E6
    moveq   #$0,d7                                      ; 2E5E8
    movea.w $38(a6),a4                                  ; 2E5EA registro_de_ia
    lea.l   tabela_de_estados_azul_a(pc),a0             ; 2E5EE tabela_de_estados_azul_a
    moveq   #$0,d0                                      ; 2E5F2
    move.b  $22(a6),d0                                  ; 2E5F4 estado
    add.w   d0,d0                                       ; 2E5F8
    add.w   d0,d0                                       ; 2E5FA
    movea.l (a0,d0.w),a0                                ; 2E5FC
    jmp     (a0)                                        ; 2E600
loc_2E602:
    move.b  #$0,$22(a6)                                 ; 2E602 estado
    lea.l   script_2F11E(pc),a0                         ; 2E608 script_2F11E
    move.l  a0,$28(a6)                                  ; 2E60C script
    clr.b   $23(a6)                                     ; 2E610 passo_do_script
    move.b  #$1,$24(a6)                                 ; 2E614 duracao_do_passo
    moveq   #$0,d0                                      ; 2E61A
    move.w  d0,$40(a6)                                  ; 2E61C vel_x
    move.w  d0,$44(a6)                                  ; 2E620 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 2E624 vel_z
    move.w  d0,$4a(a6)                                  ; 2E628 alvo_vel_z

azul_a_estado_00:
    tst.w   $74(a6)                                     ; 2E62C parametro_de_aparicao
    beq.b   loc_2E658                                   ; 2E630
    cmpi.w  #$1000,$74(a6)                              ; 2E632 parametro_de_aparicao
    bcs.b   loc_2E64C                                   ; 2E638
    move.w  $74(a6),d0                                  ; 2E63A parametro_de_aparicao
    andi.w  #$f,d0                                      ; 2E63E
    cmp.w   $ed5a.w,d0                                  ; 2E642 inimigos_vivos
    bcc.b   loc_2E654                                   ; 2E646
    bra.w   loc_2EF96                                   ; 2E648
loc_2E64C:
    subq.w  #$1,$74(a6)                                 ; 2E64C parametro_de_aparicao
    bra.w   loc_2EF96                                   ; 2E650
loc_2E654:
    clr.w   $74(a6)                                     ; 2E654 parametro_de_aparicao
loc_2E658:
    bsr.w   azul_a_estado_25                            ; 2E658
    tst.w   d3                                          ; 2E65C
    bpl.w   loc_2EBFE                                   ; 2E65E
    tst.b   $1(a4)                                      ; 2E662
    beq.w   loc_2EF96                                   ; 2E666
loc_2E66A:
    move.b  #$1,$22(a6)                                 ; 2E66A estado
    clr.b   $23(a6)                                     ; 2E670 passo_do_script
    move.b  #$1,$24(a6)                                 ; 2E674 duracao_do_passo
    moveq   #$20,d0                                     ; 2E67A
    move.w  d0,$42(a6)                                  ; 2E67C acel_x
    move.w  d0,$48(a6)                                  ; 2E680 acel_z

azul_a_estado_01:
    bsr.w   azul_a_estado_25                            ; 2E684
    tst.w   d3                                          ; 2E688
    bpl.w   loc_2EBFE                                   ; 2E68A
    cmpi.b  #$1,$24(a6)                                 ; 2E68E duracao_do_passo
    bne.w   loc_2EF96                                   ; 2E694
    tst.b   $1(a4)                                      ; 2E698
    beq.w   loc_2E602                                   ; 2E69C
    move.b  $8(a6),d0                                   ; 2E6A0 numero_do_slot
    lea.l   $c000.w,a5                                  ; 2E6A4 objetos
    move.w  #$ffc0,d7                                   ; 2E6A8
    cmp.b   $ed5c.w,d0                                  ; 2E6AC vaga_p1_esquerda
    beq.w   loc_2E764                                   ; 2E6B0
    move.w  #$40,d7                                     ; 2E6B4
    cmp.b   $ed5d.w,d0                                  ; 2E6B8 vaga_p1_direita
    beq.w   loc_2E764                                   ; 2E6BC
    lea.l   $c200.w,a5                                  ; 2E6C0 objeto_jogador2
    move.w  #$ffc0,d7                                   ; 2E6C4
    cmp.b   $ed5e.w,d0                                  ; 2E6C8 vaga_p2_esquerda
    beq.w   loc_2E764                                   ; 2E6CC
    move.w  #$40,d7                                     ; 2E6D0
    cmp.b   $ed5f.w,d0                                  ; 2E6D4 vaga_p2_direita
    beq.w   loc_2E764                                   ; 2E6D8
    moveq   #$0,d7                                      ; 2E6DC
    move.w  #$2,d0                                      ; 2E6DE
    move.w  #$6,d3                                      ; 2E6E2
    lea.l   $ed5c.w,a0                                  ; 2E6E6 vaga_p1_esquerda
    lea.l   $c200.w,a3                                  ; 2E6EA objeto_jogador2
    lea.l   $c000.w,a5                                  ; 2E6EE objetos
    cmpi.b  #$2,$1(a4)                                  ; 2E6F2
    beq.b   loc_2E70E                                   ; 2E6F8
    move.w  #$6,d0                                      ; 2E6FA
    move.w  #$2,d3                                      ; 2E6FE
    lea.l   $ed5e.w,a0                                  ; 2E702 vaga_p2_esquerda
    lea.l   $c000.w,a3                                  ; 2E706 objetos
    lea.l   $c200.w,a5                                  ; 2E70A objeto_jogador2
loc_2E70E:
    tst.w   (a4,d0.w)                                   ; 2E70E
    bmi.b   loc_2E71C                                   ; 2E712
    tst.b   (a0)+                                       ; 2E714
    beq.b   loc_2E764                                   ; 2E716
    tst.b   (a0)+                                       ; 2E718
    beq.b   loc_2E764                                   ; 2E71A
loc_2E71C:
    movea.l a3,a5                                       ; 2E71C
    move.w  $2c(a5),d1                                  ; 2E71E
    sub.w   $2c(a6),d1                                  ; 2E722 x_base
    move.w  $30(a5),d2                                  ; 2E726
    sub.w   $30(a6),d2                                  ; 2E72A z_base
    move.l  (a4,d3.w),d0                                ; 2E72E
    lea.l   loc_2EFF6(pc),a1                            ; 2E732
    moveq   #$0,d3                                      ; 2E736
    move.b  $3d(a6),d3                                  ; 2E738 temperamento
    add.w   d3,d3                                       ; 2E73C
    add.b   $8(a6),d3                                   ; 2E73E numero_do_slot
    andi.w  #$e,d3                                      ; 2E742
    move.w  (a1,d3.w),d3                                ; 2E746
    sub.l   d0,d3                                       ; 2E74A
    bcs.b   loc_2E7B8                                   ; 2E74C
    neg.w   d1                                          ; 2E74E
    neg.w   d2                                          ; 2E750
    cmpi.w  #$200,d3                                    ; 2E752
    bcc.b   loc_2E7B8                                   ; 2E756
    clr.w   $44(a6)                                     ; 2E758 alvo_vel_x
    clr.w   $4a(a6)                                     ; 2E75C alvo_vel_z
    bra.w   loc_2E858                                   ; 2E760
loc_2E764:
    move.w  $2c(a5),d1                                  ; 2E764
    add.w   d7,d1                                       ; 2E768
    sub.w   $2c(a6),d1                                  ; 2E76A x_base
    move.w  $30(a5),d2                                  ; 2E76E
    sub.w   $30(a6),d2                                  ; 2E772 z_base
    move.w  d2,d3                                       ; 2E776
    bpl.b   loc_2E77C                                   ; 2E778
    neg.w   d3                                          ; 2E77A
loc_2E77C:
    cmpi.w  #$3,d3                                      ; 2E77C
    bcc.b   loc_2E7B8                                   ; 2E780
    tst.w   d7                                          ; 2E782
    beq.b   loc_2E7B8                                   ; 2E784
    bpl.b   loc_2E78E                                   ; 2E786
    move.w  d1,d3                                       ; 2E788
    bmi.b   loc_2E7B8                                   ; 2E78A
    bra.b   loc_2E794                                   ; 2E78C
loc_2E78E:
    move.w  d1,d3                                       ; 2E78E
    bpl.b   loc_2E7B8                                   ; 2E790
    neg.w   d3                                          ; 2E792
loc_2E794:
    cmpi.w  #$50,d3                                     ; 2E794
    bcs.b   loc_2E7B8                                   ; 2E798
    tst.b   $64(a6)                                     ; 2E79A espera
    bne.b   loc_2E7B8                                   ; 2E79E
    move.w  $ed32.w,d4                                  ; 2E7A0 camera_x
    addi.w  #$a0,d4                                     ; 2E7A4
    sub.w   $2c(a6),d4                                  ; 2E7A8 x_base
    bpl.b   loc_2E7B0                                   ; 2E7AC
    neg.w   d4                                          ; 2E7AE
loc_2E7B0:
    cmpi.w  #$80,d4                                     ; 2E7B0
    bcs.w   loc_2E934                                   ; 2E7B4
loc_2E7B8:
    moveq   #$0,d6                                      ; 2E7B8
    tst.w   d7                                          ; 2E7BA
    bmi.b   loc_2E7C4                                   ; 2E7BC
    bne.b   loc_2E7D0                                   ; 2E7BE
    tst.w   d1                                          ; 2E7C0
    bpl.b   loc_2E7D0                                   ; 2E7C2
loc_2E7C4:
    bsr.b   sub_2E7E0                                   ; 2E7C4
    tst.w   d0                                          ; 2E7C6
    bmi.w   loc_2E91E                                   ; 2E7C8
    bra.w   loc_2E858                                   ; 2E7CC
loc_2E7D0:
    neg.w   d1                                          ; 2E7D0
    bsr.b   sub_2E7E0                                   ; 2E7D2
    tst.w   d0                                          ; 2E7D4
    bmi.w   loc_2E91E                                   ; 2E7D6
    neg.w   $44(a6)                                     ; 2E7DA alvo_vel_x
    bra.b   loc_2E858                                   ; 2E7DE

sub_2E7E0:
    tst.w   d1                                          ; 2E7E0
    bpl.b   sub_2E826                                   ; 2E7E2
    tst.b   $64(a6)                                     ; 2E7E4 espera
    beq.b   loc_2E7F4                                   ; 2E7E8
    bsr.w   sub_2E826                                   ; 2E7EA
    neg.w   $44(a6)                                     ; 2E7EE alvo_vel_x
    rts                                                 ; 2E7F2
loc_2E7F4:
    neg.w   d1                                          ; 2E7F4
    cmpi.w  #$10,d1                                     ; 2E7F6
    bcc.b   loc_2E806                                   ; 2E7FA
    tst.w   d2                                          ; 2E7FC
    beq.b   sub_2E826                                   ; 2E7FE
    bset.b  #$1,d6                                      ; 2E800
    bra.b   loc_2E82A                                   ; 2E804
loc_2E806:
    bset.b  #$1,d6                                      ; 2E806
    move.w  d2,d3                                       ; 2E80A
    bpl.b   loc_2E810                                   ; 2E80C
    neg.w   d3                                          ; 2E80E
loc_2E810:
    cmpi.w  #$10,d3                                     ; 2E810
    bcs.b   loc_2E822                                   ; 2E814
    tst.b   d7                                          ; 2E816
    beq.b   loc_2E83A                                   ; 2E818
    cmpi.w  #$50,d1                                     ; 2E81A
    bcc.b   loc_2E854                                   ; 2E81E
    bra.b   loc_2E83A                                   ; 2E820
loc_2E822:
    neg.w   d2                                          ; 2E822
    bra.b   loc_2E82E                                   ; 2E824

sub_2E826:
    bset.b  #$0,d6                                      ; 2E826
loc_2E82A:
    tst.w   d2                                          ; 2E82A
    beq.b   loc_2E83A                                   ; 2E82C
loc_2E82E:
    bpl.b   loc_2E836                                   ; 2E82E
    bset.b  #$2,d6                                      ; 2E830
    bra.b   loc_2E83A                                   ; 2E834
loc_2E836:
    bset.b  #$3,d6                                      ; 2E836
loc_2E83A:
    lea.l   loc_2F01A(pc),a0                            ; 2E83A
    andi.w  #$f,d6                                      ; 2E83E
    add.w   d6,d6                                       ; 2E842
    add.w   d6,d6                                       ; 2E844
    adda.w  d6,a0                                       ; 2E846
    move.w  (a0)+,$44(a6)                               ; 2E848 alvo_vel_x
    move.w  (a0)+,$4a(a6)                               ; 2E84C alvo_vel_z
    moveq   #$0,d0                                      ; 2E850
    rts                                                 ; 2E852
loc_2E854:
    moveq   #-$1,d0                                     ; 2E854
    rts                                                 ; 2E856
loc_2E858:
    move.b  $58(a6),d0                                  ; 2E858 colisao
    andi.w  #$c0,d0                                     ; 2E85C
    beq.b   loc_2E87C                                   ; 2E860
    move.w  $40(a6),d1                                  ; 2E862 vel_x
    btst.b  #$6,d0                                      ; 2E866
    bne.b   loc_2E86E                                   ; 2E86A
    neg.w   d1                                          ; 2E86C
loc_2E86E:
    tst.w   d1                                          ; 2E86E
    bmi.b   loc_2E87C                                   ; 2E870
    cmpi.w  #$41,$66(a6)                                ; 2E872 altura_do_degrau
    bcs.w   loc_2EA42                                   ; 2E878
loc_2E87C:
    moveq   #$0,d1                                      ; 2E87C
    move.w  $2c(a5),d0                                  ; 2E87E
    sub.w   $2c(a6),d0                                  ; 2E882 x_base
    beq.b   loc_2E8AA                                   ; 2E886
    tst.w   d0                                          ; 2E888
    bpl.b   loc_2E89C                                   ; 2E88A
    bset.b  #$7,$c(a6)                                  ; 2E88C direcao(b7)/costas(b4)
    tst.w   $44(a6)                                     ; 2E892 alvo_vel_x
    bmi.b   loc_2E8AA                                   ; 2E896
    moveq   #$1,d1                                      ; 2E898
    bra.b   loc_2E8AA                                   ; 2E89A
loc_2E89C:
    bclr.b  #$7,$c(a6)                                  ; 2E89C direcao(b7)/costas(b4)
    tst.w   $44(a6)                                     ; 2E8A2 alvo_vel_x
    bpl.b   loc_2E8AA                                   ; 2E8A6
    moveq   #$1,d1                                      ; 2E8A8
loc_2E8AA:
    bset.b  #$4,$c(a6)                                  ; 2E8AA direcao(b7)/costas(b4)
    move.w  $30(a5),d0                                  ; 2E8B0
    addq.w  #$4,d0                                      ; 2E8B4
    sub.w   $30(a6),d0                                  ; 2E8B6 z_base
    bpl.b   loc_2E8C2                                   ; 2E8BA
    bclr.b  #$4,$c(a6)                                  ; 2E8BC direcao(b7)/costas(b4)
loc_2E8C2:
    btst.b  #$4,$c(a6)                                  ; 2E8C2 direcao(b7)/costas(b4)
    beq.b   loc_2E8DE                                   ; 2E8C8
    lea.l   script_2F138(pc),a0                         ; 2E8CA script_2F138
    tst.w   $4a(a6)                                     ; 2E8CE alvo_vel_z
    bmi.b   loc_2E8D8                                   ; 2E8D2
    tst.w   d1                                          ; 2E8D4
    beq.b   loc_2E8F0                                   ; 2E8D6
loc_2E8D8:
    lea.l   script_2F182(pc),a0                         ; 2E8D8 script_2F182
    bra.b   loc_2E8F0                                   ; 2E8DC
loc_2E8DE:
    lea.l   script_2F208(pc),a0                         ; 2E8DE script_2F208
    tst.w   $4a(a6)                                     ; 2E8E2 alvo_vel_z
    bpl.b   loc_2E8EC                                   ; 2E8E6
    tst.w   d1                                          ; 2E8E8
    beq.b   loc_2E8F0                                   ; 2E8EA
loc_2E8EC:
    lea.l   script_2F252(pc),a0                         ; 2E8EC script_2F252
loc_2E8F0:
    cmp.b   $25(a6),d1                                  ; 2E8F0
    beq.b   loc_2E8FE                                   ; 2E8F4
    neg.b   $23(a6)                                     ; 2E8F6 passo_do_script
    addq.b  #$3,$23(a6)                                 ; 2E8FA passo_do_script
loc_2E8FE:
    move.b  d1,$25(a6)                                  ; 2E8FE
    move.l  a0,$28(a6)                                  ; 2E902 script
    tst.w   $44(a6)                                     ; 2E906 alvo_vel_x
    bne.w   loc_2EF96                                   ; 2E90A
    tst.w   $4a(a6)                                     ; 2E90E alvo_vel_z
    bne.w   loc_2EF96                                   ; 2E912
    addq.b  #$1,$24(a6)                                 ; 2E916 duracao_do_passo
    bra.w   loc_2EF96                                   ; 2E91A
loc_2E91E:
    clr.b   $3c(a6)                                     ; 2E91E
    move.w  #$20,d0                                     ; 2E922
    neg.w   d7                                          ; 2E926
    move.w  #$300,$44(a6)                               ; 2E928 alvo_vel_x
    lea.l   script_2F2D8(pc),a0                         ; 2E92E script_2F2D8
    bra.b   loc_2E948                                   ; 2E932
loc_2E934:
    move.b  #$1,$3c(a6)                                 ; 2E934
    move.w  #$ffa0,d0                                   ; 2E93A
    move.w  #$400,$44(a6)                               ; 2E93E alvo_vel_x
    lea.l   script_2F322(pc),a0                         ; 2E944 script_2F322
loc_2E948:
    move.l  a0,$28(a6)                                  ; 2E948 script
    bclr.b  #$7,$c(a6)                                  ; 2E94C direcao(b7)/costas(b4)
    move.w  #$80,$42(a6)                                ; 2E952 acel_x
    tst.w   d7                                          ; 2E958
    bmi.b   loc_2E968                                   ; 2E95A
    bset.b  #$7,$c(a6)                                  ; 2E95C direcao(b7)/costas(b4)
    neg.w   $44(a6)                                     ; 2E962 alvo_vel_x
    neg.w   d0                                          ; 2E966
loc_2E968:
    add.w   $2c(a5),d0                                  ; 2E968
    move.w  d0,$3a(a6)                                  ; 2E96C
    move.b  #$2,$22(a6)                                 ; 2E970 estado
    moveq   #$0,d0                                      ; 2E976
    move.w  d0,$46(a6)                                  ; 2E978 vel_z
    move.w  d0,$4a(a6)                                  ; 2E97C alvo_vel_z
    move.b  d0,$23(a6)                                  ; 2E980 passo_do_script
    move.b  #$1,$24(a6)                                 ; 2E984 duracao_do_passo

azul_a_estado_02:
    move.w  $3a(a6),d0                                  ; 2E98A
    sub.w   $2c(a6),d0                                  ; 2E98E x_base
    tst.w   $44(a6)                                     ; 2E992 alvo_vel_x
    bmi.b   loc_2E99E                                   ; 2E996
    tst.w   d0                                          ; 2E998
    bpl.b   loc_2E9A2                                   ; 2E99A
    bra.b   loc_2E9C2                                   ; 2E99C
loc_2E99E:
    tst.w   d0                                          ; 2E99E
    bpl.b   loc_2E9C2                                   ; 2E9A0
loc_2E9A2:
    move.b  $58(a6),d0                                  ; 2E9A2 colisao
    andi.w  #$c0,d0                                     ; 2E9A6
    beq.w   loc_2EF96                                   ; 2E9AA
    cmpi.w  #$41,$66(a6)                                ; 2E9AE altura_do_degrau
    bcs.w   loc_2EA42                                   ; 2E9B4
    move.b  #$1e,$64(a6)                                ; 2E9B8 espera
    bra.w   loc_2E66A                                   ; 2E9BE
loc_2E9C2:
    tst.b   $3c(a6)                                     ; 2E9C2
    bne.b   loc_2E9CC                                   ; 2E9C6
    bra.w   loc_2E66A                                   ; 2E9C8
loc_2E9CC:
    move.b  #$3,$22(a6)                                 ; 2E9CC estado
    move.w  #$fd00,$4c(a6)                              ; 2E9D2 vel_y
    clr.b   $23(a6)                                     ; 2E9D8 passo_do_script
    move.b  #$1,$24(a6)                                 ; 2E9DC duracao_do_passo
    lea.l   script_2F49A(pc),a0                         ; 2E9E2 script_2F49A
    move.l  a0,$28(a6)                                  ; 2E9E6 script
    bclr.b  #$4,$58(a6)                                 ; 2E9EA colisao
    clr.b   $25(a6)                                     ; 2E9F0

azul_a_estado_03:
    btst.b  #$4,$58(a6)                                 ; 2E9F4 colisao
    bne.b   loc_2EA24                                   ; 2E9FA
    tst.b   $25(a6)                                     ; 2E9FC
    bne.b   loc_2EA1C                                   ; 2EA00
    move.b  $58(a6),d0                                  ; 2EA02 colisao
    andi.w  #$c0,d0                                     ; 2EA06
    bne.b   loc_2EA1C                                   ; 2EA0A
    moveq   #$1,d5                                      ; 2EA0C
    move.l  a5,-(a7)                                    ; 2EA0E
    moveq   #$0,d0                                      ; 2EA10
    movea.l (a7)+,a5                                    ; 2EA12
    tst.b   d0                                          ; 2EA14
    beq.w   loc_2EF96                                   ; 2EA16
    bra.b   loc_2EA24                                   ; 2EA1A
loc_2EA1C:
    clr.w   $40(a6)                                     ; 2EA1C vel_x
    clr.w   $44(a6)                                     ; 2EA20 alvo_vel_x
loc_2EA24:
    move.b  #$80,d6                                     ; 2EA24
    moveq   #$0,d7                                      ; 2EA28
    tst.w   $44(a6)                                     ; 2EA2A alvo_vel_x
    bmi.w   loc_2E66A                                   ; 2EA2E
    move.b  #$40,d6                                     ; 2EA32
    bra.w   loc_2E66A                                   ; 2EA36
    move.b  #$5,$22(a6)                                 ; 2EA3A estado
    bra.b   loc_2EA48                                   ; 2EA40
loc_2EA42:
    move.b  #$4,$22(a6)                                 ; 2EA42 estado
loc_2EA48:
    lea.l   script_2F4B4(pc),a0                         ; 2EA48 script_2F4B4
    move.l  a0,$28(a6)                                  ; 2EA4C script
    move.b  #$7,$24(a6)                                 ; 2EA50 duracao_do_passo
    moveq   #$0,d0                                      ; 2EA56
    move.b  d0,$23(a6)                                  ; 2EA58 passo_do_script
    move.w  d0,$40(a6)                                  ; 2EA5C vel_x
    move.w  d0,$42(a6)                                  ; 2EA60 acel_x
    move.w  d0,$44(a6)                                  ; 2EA64 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 2EA68 vel_z
    move.w  d0,$4a(a6)                                  ; 2EA6C alvo_vel_z
    move.w  #$10,$42(a6)                                ; 2EA70 acel_x
    bclr.b  #$4,$58(a6)                                 ; 2EA76 colisao

azul_a_estado_04:
    cmpi.b  #$1,$23(a6)                                 ; 2EA7C passo_do_script
    bcs.w   loc_2EF96                                   ; 2EA82
    bne.b   loc_2EAAC                                   ; 2EA86
    cmpi.b  #$1,$24(a6)                                 ; 2EA88 duracao_do_passo
    bne.w   loc_2EF96                                   ; 2EA8E
    move.w  #$fa00,d0                                   ; 2EA92
    cmpi.b  #$4,$22(a6)                                 ; 2EA96 estado
    beq.b   loc_2EAA2                                   ; 2EA9C
    move.w  #$f800,d0                                   ; 2EA9E
loc_2EAA2:
    move.w  d0,$4c(a6)                                  ; 2EAA2 vel_y
    bclr.b  #$4,$58(a6)                                 ; 2EAA6 colisao
loc_2EAAC:
    btst.b  #$4,$58(a6)                                 ; 2EAAC colisao
    bne.b   loc_2EAE2                                   ; 2EAB2
    move.b  #$ff,$24(a6)                                ; 2EAB4 duracao_do_passo
    move.b  #$2,$23(a6)                                 ; 2EABA passo_do_script
    tst.b   $4c(a6)                                     ; 2EAC0 vel_y
    bmi.b   loc_2EACC                                   ; 2EAC4
    move.b  #$3,$23(a6)                                 ; 2EAC6 passo_do_script
loc_2EACC:
    move.w  #$ff00,d1                                   ; 2EACC
    btst.b  #$7,$c(a6)                                  ; 2EAD0 direcao(b7)/costas(b4)
    bne.b   loc_2EADA                                   ; 2EAD6
    neg.w   d1                                          ; 2EAD8
loc_2EADA:
    move.w  d1,$44(a6)                                  ; 2EADA alvo_vel_x
    bra.w   loc_2EF96                                   ; 2EADE
loc_2EAE2:
    cmpi.b  #$4,$23(a6)                                 ; 2EAE2 passo_do_script
    beq.b   loc_2EB12                                   ; 2EAE8
    move.b  #$4,$22(a6)                                 ; 2EAEA estado
    lea.l   script_2F4B4(pc),a0                         ; 2EAF0 script_2F4B4
    move.l  a0,$28(a6)                                  ; 2EAF4 script
    move.b  #$4,$23(a6)                                 ; 2EAF8 passo_do_script
    move.b  #$7,$24(a6)                                 ; 2EAFE duracao_do_passo
    moveq   #$0,d0                                      ; 2EB04
    move.w  d0,$40(a6)                                  ; 2EB06 vel_x
    move.w  d0,$42(a6)                                  ; 2EB0A acel_x
    move.w  d0,$44(a6)                                  ; 2EB0E alvo_vel_x
loc_2EB12:
    cmpi.b  #$1,$24(a6)                                 ; 2EB12 duracao_do_passo
    beq.w   loc_2E602                                   ; 2EB18
    bra.w   loc_2EF96                                   ; 2EB1C
loc_2EB20:
    move.b  #$18,$22(a6)                                ; 2EB20 estado
    lea.l   script_2F50E(pc),a0                         ; 2EB26 script_2F50E
    move.l  a0,$28(a6)                                  ; 2EB2A script
    move.b  #$7,$24(a6)                                 ; 2EB2E duracao_do_passo
    moveq   #$0,d0                                      ; 2EB34
    move.b  d0,$23(a6)                                  ; 2EB36 passo_do_script
    move.w  d0,$40(a6)                                  ; 2EB3A vel_x
    move.w  d0,$42(a6)                                  ; 2EB3E acel_x
    move.w  d0,$44(a6)                                  ; 2EB42 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 2EB46 vel_z
    move.w  d0,$4a(a6)                                  ; 2EB4A alvo_vel_z
    move.w  #$10,$42(a6)                                ; 2EB4E acel_x
    bclr.b  #$4,$58(a6)                                 ; 2EB54 colisao

azul_a_estado_24:
    cmpi.b  #$1,$23(a6)                                 ; 2EB5A passo_do_script
    bcs.w   loc_2EF96                                   ; 2EB60
    bne.b   loc_2EB7C                                   ; 2EB64
    cmpi.b  #$1,$24(a6)                                 ; 2EB66 duracao_do_passo
    bne.w   loc_2EF96                                   ; 2EB6C
    move.w  #$fa00,$4c(a6)                              ; 2EB70 vel_y
    bclr.b  #$4,$58(a6)                                 ; 2EB76 colisao
loc_2EB7C:
    btst.b  #$4,$58(a6)                                 ; 2EB7C colisao
    bne.b   loc_2EBB2                                   ; 2EB82
    move.b  #$ff,$24(a6)                                ; 2EB84 duracao_do_passo
    move.b  #$2,$23(a6)                                 ; 2EB8A passo_do_script
    tst.b   $4c(a6)                                     ; 2EB90 vel_y
    bmi.b   loc_2EB9C                                   ; 2EB94
    move.b  #$3,$23(a6)                                 ; 2EB96 passo_do_script
loc_2EB9C:
    move.w  #$ff00,d1                                   ; 2EB9C
    btst.b  #$7,$c(a6)                                  ; 2EBA0 direcao(b7)/costas(b4)
    bne.b   loc_2EBAA                                   ; 2EBA6
    neg.w   d1                                          ; 2EBA8
loc_2EBAA:
    move.w  d1,$44(a6)                                  ; 2EBAA alvo_vel_x
    bra.w   loc_2EF96                                   ; 2EBAE
loc_2EBB2:
    cmpi.b  #$4,$23(a6)                                 ; 2EBB2 passo_do_script
    beq.b   loc_2EBD4                                   ; 2EBB8
    move.b  #$4,$23(a6)                                 ; 2EBBA passo_do_script
    move.b  #$7,$24(a6)                                 ; 2EBC0 duracao_do_passo
    moveq   #$0,d0                                      ; 2EBC6
    move.w  d0,$40(a6)                                  ; 2EBC8 vel_x
    move.w  d0,$42(a6)                                  ; 2EBCC acel_x
    move.w  d0,$44(a6)                                  ; 2EBD0 alvo_vel_x
loc_2EBD4:
    cmpi.b  #$1,$24(a6)                                 ; 2EBD4 duracao_do_passo
    beq.w   loc_2EEA8                                   ; 2EBDA
    bra.w   loc_2EF96                                   ; 2EBDE

azul_a_estado_25:
    move.w  $ec2a.w,d0                                  ; 2EBE2 contador_de_quadros
    andi.w  #$7,d0                                      ; 2EBE6
    cmp.b   $f(a6),d0                                   ; 2EBEA fase_de_decisao
    beq.b   loc_2EBF4                                   ; 2EBEE
    moveq   #-$1,d3                                     ; 2EBF0
    rts                                                 ; 2EBF2
loc_2EBF4:
    lea.l   tabela_de_alcance_dos_golpes_azul_a(pc),a1  ; 2EBF4 tabela_de_alcance_dos_golpes_azul_a
    jmp     ia_escolhe_ataque.l                         ; 2EBF8
loc_2EBFE:
    lea.l   tabela_de_golpes_azul_a(pc),a0              ; 2EBFE tabela_de_golpes_azul_a
    add.w   d3,d3                                       ; 2EC02
    add.w   d3,d3                                       ; 2EC04
    movea.l (a0,d3.w),a0                                ; 2EC06
    jmp     (a0)                                        ; 2EC0A

azul_a_estado_40:
    move.b  #$f,$22(a6)                                 ; 2EC0C estado
    lea.l   azul_a_estado_33(pc),a0                     ; 2EC12 script_2F3A8
    move.l  a0,$28(a6)                                  ; 2EC16 script
    move.b  #$1,$24(a6)                                 ; 2EC1A duracao_do_passo
    moveq   #$0,d0                                      ; 2EC20
    move.b  d0,$23(a6)                                  ; 2EC22 passo_do_script
    move.w  d0,$40(a6)                                  ; 2EC26 vel_x
    move.w  d0,$42(a6)                                  ; 2EC2A acel_x
    move.w  d0,$44(a6)                                  ; 2EC2E alvo_vel_x
    move.w  d0,$46(a6)                                  ; 2EC32 vel_z
    move.w  d0,$48(a6)                                  ; 2EC36 acel_z
    move.w  d0,$4a(a6)                                  ; 2EC3A alvo_vel_z

azul_a_estado_15:
    tst.b   $23(a6)                                     ; 2EC3E passo_do_script
    bne.b   loc_2EC60                                   ; 2EC42
    cmpi.b  #$2,$24(a6)                                 ; 2EC44 duracao_do_passo
    bcs.w   loc_2EF96                                   ; 2EC4A
    beq.w   loc_2E602                                   ; 2EC4E
    bsr.w   azul_a_estado_25                            ; 2EC52
    tst.w   d3                                          ; 2EC56
    bpl.w   loc_2EBFE                                   ; 2EC58
    bra.w   loc_2EF96                                   ; 2EC5C
loc_2EC60:
    cmpi.b  #$3,$23(a6)                                 ; 2EC60 passo_do_script
    bne.w   loc_2EF96                                   ; 2EC66
    cmpi.b  #$1,$24(a6)                                 ; 2EC6A duracao_do_passo
    bne.w   loc_2EF96                                   ; 2EC70
    move.l  a6,-(a7)                                    ; 2EC74
    jsr     sub_0C18E.l                                 ; 2EC76
    bcc.b   loc_2EC8A                                   ; 2EC7C
    subq.w  #$1,$ed5a.w                                 ; 2EC7E inimigos_vivos
    movea.l (a7),a5                                     ; 2EC82
    jsr     sub_2ECA8.l                                 ; 2EC84
loc_2EC8A:
    movea.l (a7)+,a6                                    ; 2EC8A
    bra.w   loc_2EF96                                   ; 2EC8C

sub_2EC90:
    move.l  a6,-(a7)                                    ; 2EC90
    movea.l a6,a5                                       ; 2EC92
    lea.l   $100(a6),a6                                 ; 2EC94 acoplado.objeto_acoplado
    tst.w   $0.w(a6)                                    ; 2EC98 flags
    bne.b   loc_2ECA4                                   ; 2EC9C
    jsr     sub_2ECA8.l                                 ; 2EC9E
loc_2ECA4:
    movea.l (a7)+,a6                                    ; 2ECA4
    rts                                                 ; 2ECA6

sub_2ECA8:
    move.w  #$8000,$0.w(a6)                             ; 2ECA8 flags
    lea.l   sopro_do_dragao_azul(pc),a0                 ; 2ECAE sopro_do_dragao_azul
    move.l  a0,$2(a6)                                   ; 2ECB2 manipulador
    move.b  $c(a5),$c(a6)                               ; 2ECB6 direcao(b7)/costas(b4)
    move.w  a5,$38(a6)                                  ; 2ECBC registro_de_ia
    move.w  $10(a5),$2c(a6)                             ; 2ECC0 x_base
    move.w  $14(a5),$30(a6)                             ; 2ECC6 z_base
    move.w  $18(a5),$34(a6)                             ; 2ECCC y_base
    clr.b   $e(a6)                                      ; 2ECD2
    clr.b   $23(a6)                                     ; 2ECD6 passo_do_script
    move.b  #$1,$24(a6)                                 ; 2ECDA duracao_do_passo
    move.b  #$81,$d(a6)                                 ; 2ECE0
    lea.l   script_2F422(pc),a0                         ; 2ECE6 script_2F422
    move.l  a0,$28(a6)                                  ; 2ECEA script
    move.b  #$45,$b(a6)                                 ; 2ECEE paleta
    jsr     aloca_paleta.l                              ; 2ECF4 Procura ou carrega a paleta +$0B numa das linhas do hardware.
    moveq   #-$57,d0                                    ; 2ECFA
    jmp     toca_som.l                                  ; 2ECFC

* Manipulador de objeto.
sopro_do_dragao_azul:
    jsr     restaura_posicao.l                          ; 2ED02 Volta a posicao base antes do deslocamento do script.
    movea.w $38(a6),a5                                  ; 2ED08 registro_de_ia
    tst.b   $7b(a5)                                     ; 2ED0C
    bmi.w   azul_a_estado_14                            ; 2ED10
    tst.b   $23(a6)                                     ; 2ED14 passo_do_script
    bne.b   loc_2ED24                                   ; 2ED18
    cmpi.b  #$2,$24(a6)                                 ; 2ED1A duracao_do_passo
    beq.w   azul_a_estado_14                            ; 2ED20
loc_2ED24:
    jsr     script_com_caixa_salvando.l                 ; 2ED24 Salva a posicao base e cai em $BD66.
    jmp     desenha_base_centro.l                       ; 2ED2A

sub_2ED30:
    move.b  #$b,$22(a6)                                 ; 2ED30 estado
    lea.l   script_2F5AA(pc),a0                         ; 2ED36 script_2F5AA
    clr.b   $79(a6)                                     ; 2ED3A golpe_recebido
    move.l  a0,$28(a6)                                  ; 2ED3E script
    clr.b   $23(a6)                                     ; 2ED42 passo_do_script
    move.b  #$1,$24(a6)                                 ; 2ED46 duracao_do_passo
    moveq   #$0,d0                                      ; 2ED4C
    move.b  d0,$7b(a6)                                  ; 2ED4E vulnerabilidade
    move.w  d0,$40(a6)                                  ; 2ED52 vel_x
    move.w  d0,$44(a6)                                  ; 2ED56 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 2ED5A vel_z
    move.w  d0,$4a(a6)                                  ; 2ED5E alvo_vel_z
    bra.b   sub_2ED7A                                   ; 2ED62

azul_a_estado_11:
    tst.b   $23(a6)                                     ; 2ED64 passo_do_script
    bne.w   loc_2EF96                                   ; 2ED68
    cmpi.b  #$2,$24(a6)                                 ; 2ED6C duracao_do_passo
    bne.w   loc_2EF96                                   ; 2ED72
    bra.w   loc_2E602                                   ; 2ED76

sub_2ED7A:
    lea.l   $e500.w,a0                                  ; 2ED7A montarias_livres
    moveq   #$f,d0                                      ; 2ED7E
    move.b  $8(a6),d1                                   ; 2ED80 numero_do_slot
loc_2ED84:
    cmp.b   (a0),d1                                     ; 2ED84
    beq.b   loc_2ED92                                   ; 2ED86
    addq.l  #$2,a0                                      ; 2ED88
    dbra    d0,loc_2ED84                                ; 2ED8A
    bra.w   azul_a_estado_13                            ; 2ED8E
loc_2ED92:
    clr.w   (a0)                                        ; 2ED92
    rts                                                 ; 2ED94

sub_2ED96:
    moveq   #-$6b,d0                                    ; 2ED96
    move.b  #$6,$22(a6)                                 ; 2ED98 estado
    lea.l   script_2F556(pc),a0                         ; 2ED9E script_2F556
    move.b  #$ff,$7b(a6)                                ; 2EDA2 vulnerabilidade
    clr.b   $79(a6)                                     ; 2EDA8 golpe_recebido
    move.l  a0,$28(a6)                                  ; 2EDAC script
    jsr     toca_som.l                                  ; 2EDB0 Poe o comando D0 na fila $EC40.
    clr.b   $23(a6)                                     ; 2EDB6 passo_do_script
    move.b  #$1,$24(a6)                                 ; 2EDBA duracao_do_passo
    moveq   #$0,d0                                      ; 2EDC0
    move.w  d0,$40(a6)                                  ; 2EDC2 vel_x
    move.w  d0,$44(a6)                                  ; 2EDC6 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 2EDCA vel_z
    move.w  d0,$4a(a6)                                  ; 2EDCE alvo_vel_z
    rts                                                 ; 2EDD2

azul_a_estado_26:
    bsr.b   sub_2ED96                                   ; 2EDD4
    move.l  a6,-(a7)                                    ; 2EDD6
    jsr     sub_0C18E.l                                 ; 2EDD8
    bcc.b   loc_2EE24                                   ; 2EDDE
    movea.l (a7),a5                                     ; 2EDE0
    move.w  $10(a5),$2c(a6)                             ; 2EDE2 x_base
    move.w  $14(a5),$30(a6)                             ; 2EDE8 z_base
    move.w  $18(a5),$34(a6)                             ; 2EDEE y_base
    move.b  $c(a5),$c(a6)                               ; 2EDF4 direcao(b7)/costas(b4)
    move.b  $f0(a5),$70(a6)                             ; 2EDFA energia
    move.b  $7a(a5),$7a(a6)                             ; 2EE00
    move.b  $5b(a5),$5b(a6)                             ; 2EE06
    moveq   #$0,d0                                      ; 2EE0C
    move.b  $bf(a5),d0                                  ; 2EE0E
    move.b  d0,$3f(a6)                                  ; 2EE12 variante
    add.w   d0,d0                                       ; 2EE16
    add.w   d0,d0                                       ; 2EE18
    lea.l   tabela_2F006(pc),a0                         ; 2EE1A tabela_2F006
    movea.l (a0,d0.w),a0                                ; 2EE1E
    jsr     (a0)                                        ; 2EE22
loc_2EE24:
    movea.l (a7)+,a6                                    ; 2EE24
    rts                                                 ; 2EE26

azul_a_estado_06:
    tst.b   $23(a6)                                     ; 2EE28 passo_do_script
    bne.w   loc_2EF96                                   ; 2EE2C
    cmpi.b  #$2,$24(a6)                                 ; 2EE30 duracao_do_passo
    bne.w   loc_2EF96                                   ; 2EE36

azul_a_estado_32:
    cmpi.w  #$654,$26(a6)                               ; 2EE3A temporizador
    bcs.b   loc_2EE48                                   ; 2EE40
    move.w  #$654,$26(a6)                               ; 2EE42 temporizador
loc_2EE48:
    bset.b  #$2,$80(a6)                                 ; 2EE48 objeto_acoplado
    move.b  #$c,$22(a6)                                 ; 2EE4E estado
    lea.l   script_2F5E4(pc),a0                         ; 2EE54 script_2F5E4
    move.l  a0,$28(a6)                                  ; 2EE58 script
    clr.b   $23(a6)                                     ; 2EE5C passo_do_script
    move.b  #$1,$24(a6)                                 ; 2EE60 duracao_do_passo
    subq.w  #$1,$ed5a.w                                 ; 2EE66 inimigos_vivos
    lea.l   $e500.w,a0                                  ; 2EE6A montarias_livres
    moveq   #$f,d0                                      ; 2EE6E
loc_2EE70:
    tst.b   (a0)                                        ; 2EE70
    beq.b   loc_2EE7E                                   ; 2EE72
    addq.l  #$2,a0                                      ; 2EE74
    dbra    d0,loc_2EE70                                ; 2EE76
    bra.w   azul_a_estado_12                            ; 2EE7A
loc_2EE7E:
    move.b  $8(a6),(a0)+                                ; 2EE7E numero_do_slot
    clr.b   (a0)                                        ; 2EE82

azul_a_estado_12:
    cmpi.b  #$3,$65(a6)                                 ; 2EE84
    bcc.b   loc_2EEA4                                   ; 2EE8A
    cmpi.w  #$708,$26(a6)                               ; 2EE8C temporizador
    bcc.b   loc_2EEA4                                   ; 2EE92
    moveq   #$2,d7                                      ; 2EE94
    jsr     sub_0C9BC.l                                 ; 2EE96
    bcs.w   sub_2ED7A                                   ; 2EE9C
    bra.w   loc_2EF96                                   ; 2EEA0
loc_2EEA4:
    bsr.w   sub_2ED7A                                   ; 2EEA4
loc_2EEA8:
    move.b  #$d,$22(a6)                                 ; 2EEA8 estado
    clr.b   $23(a6)                                     ; 2EEAE passo_do_script
    move.b  #$1,$24(a6)                                 ; 2EEB2 duracao_do_passo
    move.w  #$80,$42(a6)                                ; 2EEB8 acel_x
    move.w  #$80,$48(a6)                                ; 2EEBE acel_z

azul_a_estado_13:
    move.w  $14(a6),d6                                  ; 2EEC4 z
    tst.b   $5c(a6)                                     ; 2EEC8
    bmi.b   loc_2EED4                                   ; 2EECC
    jsr     sub_0C0DA.l                                 ; 2EECE
loc_2EED4:
    moveq   #$8,d0                                      ; 2EED4
    sub.w   $14(a6),d6                                  ; 2EED6 z
    bcc.b   loc_2EEE0                                   ; 2EEDA
    neg.w   d6                                          ; 2EEDC
    moveq   #$4,d0                                      ; 2EEDE
loc_2EEE0:
    cmpi.w  #$8,d6                                      ; 2EEE0
    bcc.b   loc_2EEE8                                   ; 2EEE4
    moveq   #$0,d0                                      ; 2EEE6
loc_2EEE8:
    bset.b  #$1,d0                                      ; 2EEE8
    move.w  $ed32.w,d6                                  ; 2EEEC camera_x
    cmpi.w  #$1200,d6                                   ; 2EEF0
    bcs.b   loc_2EF06                                   ; 2EEF4
    cmpi.w  #$12c0,d6                                   ; 2EEF6
    bcc.b   loc_2EF0E                                   ; 2EEFA
    addi.w  #$a0,d6                                     ; 2EEFC
    sub.w   $10(a6),d6                                  ; 2EF00 x
    bcc.b   loc_2EF0E                                   ; 2EF04
loc_2EF06:
    bset.b  #$0,d0                                      ; 2EF06
    bclr.b  #$1,d0                                      ; 2EF0A
loc_2EF0E:
    move.w  d0,d6                                       ; 2EF0E
    lea.l   loc_2F01A(pc),a0                            ; 2EF10
    andi.w  #$f,d6                                      ; 2EF14
    add.w   d6,d6                                       ; 2EF18
    add.w   d6,d6                                       ; 2EF1A
    adda.w  d6,a0                                       ; 2EF1C
    move.w  (a0)+,d1                                    ; 2EF1E
    add.w   d1,d1                                       ; 2EF20
    add.w   d1,d1                                       ; 2EF22
    move.w  d1,$44(a6)                                  ; 2EF24 alvo_vel_x
    move.w  (a0)+,d1                                    ; 2EF28
    add.w   d1,d1                                       ; 2EF2A
    add.w   d1,d1                                       ; 2EF2C
    move.w  d1,$4a(a6)                                  ; 2EF2E alvo_vel_z
    lea.l   script_2F29C(pc),a0                         ; 2EF32 script_2F29C
    btst.b  #$2,d0                                      ; 2EF36
    bne.b   loc_2EF4A                                   ; 2EF3A
    lea.l   script_2F1CC(pc),a0                         ; 2EF3C script_2F1CC
    btst.b  #$3,d0                                      ; 2EF40
    bne.b   loc_2EF4A                                   ; 2EF44
    lea.l   script_2F36C(pc),a0                         ; 2EF46 script_2F36C
loc_2EF4A:
    move.l  a0,$28(a6)                                  ; 2EF4A script
    bset.b  #$7,$c(a6)                                  ; 2EF4E direcao(b7)/costas(b4)
    btst.b  #$1,d0                                      ; 2EF54
    bne.b   loc_2EF60                                   ; 2EF58
    bclr.b  #$7,$c(a6)                                  ; 2EF5A direcao(b7)/costas(b4)
loc_2EF60:
    move.b  $58(a6),d0                                  ; 2EF60 colisao
    andi.b  #$c0,d0                                     ; 2EF64
    beq.w   loc_2EF96                                   ; 2EF68
    cmpi.w  #$41,$66(a6)                                ; 2EF6C altura_do_degrau
    bcs.w   loc_2EB20                                   ; 2EF72
    bra.w   loc_2EF96                                   ; 2EF76

sub_2EF7A:
    move.b  #$e,$22(a6)                                 ; 2EF7A estado
    rts                                                 ; 2EF80

azul_a_estado_14:
    clr.b   $7b(a6)                                     ; 2EF82 vulnerabilidade
    clr.w   $0.w(a6)                                    ; 2EF86 flags
    jsr     libera_paleta.l                             ; 2EF8A Libera a linha de paleta do objeto.
    jmp     oculta_sprite.l                             ; 2EF90
loc_2EF96:
    jsr     acelera_x.l                                 ; 2EF96 Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z.l                                 ; 2EF9C Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade.l                                 ; 2EFA2 Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao.l                           ; 2EFA8 Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     colisao_cenario.l                           ; 2EFAE Compara com o mapa de alturas.
    jsr     ia_distancias.l                             ; 2EFB4 Distancia ao quadrado ate cada jogador e escolha do alvo.
    jsr     script_com_caixa_salvando.l                 ; 2EFBA Salva a posicao base e cai em $BD66.
    jsr     sub_0ADB2.l                                 ; 2EFC0
    tst.b   d0                                          ; 2EFC6
    beq.b   loc_2EFD8                                   ; 2EFC8
    cmpi.b  #$3,$22(a6)                                 ; 2EFCA estado
    bne.b   loc_2EFD8                                   ; 2EFD0
    move.b  #$1,$25(a6)                                 ; 2EFD2
loc_2EFD8:
    jmp     desenha_base_centro.l                       ; 2EFD8
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 2EFDE
    dc.w    $4E71,$4E71,$4E71,$4E71                     ; 2EFEE
loc_2EFF6:
    dc.w    $2900,$1900,$2100,$1100,$0D00,$1D00,$1500,$2500; 2EFF6
tabela_2F006:
    dc.l    sub_18AD2
    dc.l    sub_18AF0
    dc.l    sub_18B0C
    dc.l    sub_1A092
    dc.l    sub_1B434
loc_2F01A:
    dc.w    $0000,$0000,$0180,$0000,$FE80,$0000,$0000,$0000; 2F01A
    dc.w    $0000,$FE80,$0110,$FEF0,$FEF0,$FEF0,$0000,$0000; 2F02A
    dc.w    $0000,$0180,$0110,$0110,$FEF0,$0110,$0000,$0000; 2F03A
    dc.w    $0000,$0000,$0000,$0000,$0000,$0000,$0000,$0000; 2F04A
tabela_de_estados_azul_a:
    dc.l    azul_a_estado_00
    dc.l    azul_a_estado_01
    dc.l    azul_a_estado_02
    dc.l    azul_a_estado_03
    dc.l    azul_a_estado_04
    dc.l    azul_a_estado_04
    dc.l    azul_a_estado_06
    dc.l    azul_a_estado_06
    dc.l    azul_a_estado_06
    dc.l    azul_a_estado_06
    dc.l    azul_a_estado_06
    dc.l    azul_a_estado_11
    dc.l    azul_a_estado_12
    dc.l    azul_a_estado_13
    dc.l    azul_a_estado_14
    dc.l    azul_a_estado_15
    dc.l    azul_a_estado_15
    dc.l    azul_a_estado_15
    dc.l    azul_a_estado_15
    dc.l    azul_a_estado_15
    dc.l    azul_a_estado_15
    dc.l    azul_a_estado_15
    dc.l    azul_a_estado_15
    dc.l    azul_a_estado_15
    dc.l    azul_a_estado_24
    dc.l    azul_a_estado_25
tabela_de_reacoes_azul_a:
    dc.l    azul_a_estado_26
    dc.l    azul_a_estado_26
    dc.l    azul_a_estado_26
    dc.l    azul_a_estado_26
    dc.l    azul_a_estado_26
    dc.l    azul_a_estado_26
    dc.l    azul_a_estado_32
tabela_de_alcance_dos_golpes_azul_a:
    dc.w    $0002,$F3A8,$0002,$F3A8,$0002,$F3A8,$0002,$F3A8; 2F0DE
    dc.w    $0002,$F3A8,$0002,$F3A8,$0002,$F3A8         ; 2F0EE
tabela_de_golpes_azul_a:
    dc.l    azul_a_estado_40
    dc.l    azul_a_estado_40
    dc.l    azul_a_estado_40
    dc.l    azul_a_estado_40
    dc.l    azul_a_estado_40
    dc.l    azul_a_estado_40
    dc.l    azul_a_estado_40
    dc.w    $0000,$00FF,$0000,$0000                     ; 2F116
script_2F11E:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $1E,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71     ; dur 30 dx -6 dy 0 quadro 625
    dc.w    $8126,$0EE8,$0000,$00FF,$0000,$0000         ; 2F12C
script_2F138:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $06,$01,$00,$0A,$00,$0B,$EA,$02,$B9,$F5,$02,$65     ; dur 6 dx 10 dy 11 quadro 613
    dc.b    $06,$01,$00,$09,$00,$0C,$EB,$03,$B8,$F4,$02,$66     ; dur 6 dx 9 dy 12 quadro 614
    dc.b    $06,$01,$00,$06,$00,$02,$EE,$06,$C2,$FE,$02,$67     ; dur 6 dx 6 dy 2 quadro 615
    dc.b    $06,$01,$00,$07,$00,$03,$ED,$05,$C1,$FD,$02,$68     ; dur 6 dx 7 dy 3 quadro 616
    dc.w    $8121,$FEE8,$8121,$FFE8,$8121,$02F1,$8121,$01F1; 2F16A
    dc.w    $0000,$00FF,$0000,$0000                     ; 2F17A
script_2F182:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $06,$01,$00,$07,$00,$03,$ED,$05,$C1,$FD,$02,$68     ; dur 6 dx 7 dy 3 quadro 616
    dc.b    $06,$01,$00,$06,$00,$02,$EE,$06,$C2,$FE,$02,$67     ; dur 6 dx 6 dy 2 quadro 615
    dc.b    $06,$01,$00,$09,$00,$0C,$EB,$03,$B8,$F4,$02,$66     ; dur 6 dx 9 dy 12 quadro 614
    dc.b    $06,$01,$00,$0A,$00,$0B,$EA,$02,$B9,$F5,$02,$65     ; dur 6 dx 10 dy 11 quadro 613
    dc.w    $8121,$01F1,$8121,$02F1,$8121,$FFE8,$8121,$FEE8; 2F1B4
    dc.w    $0000,$00FF,$0000,$0000                     ; 2F1C4
script_2F1CC:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $04,$01,$00,$0A,$00,$0B,$EA,$02,$B9,$F5,$02,$65     ; dur 4 dx 10 dy 11 quadro 613
    dc.b    $04,$01,$00,$09,$00,$0C,$EB,$03,$B8,$F4,$02,$66     ; dur 4 dx 9 dy 12 quadro 614
    dc.b    $04,$01,$00,$06,$00,$02,$EE,$06,$C2,$FE,$02,$67     ; dur 4 dx 6 dy 2 quadro 615
    dc.b    $04,$01,$00,$07,$00,$03,$ED,$05,$C1,$FD,$02,$68     ; dur 4 dx 7 dy 3 quadro 616
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2F1FE
script_2F208:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $06,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$69     ; dur 6 dx -5 dy 0 quadro 617
    dc.b    $06,$01,$FF,$FA,$00,$05,$FA,$12,$BF,$FB,$02,$6A     ; dur 6 dx -6 dy 5 quadro 618
    dc.b    $06,$01,$00,$04,$00,$03,$F0,$08,$C1,$FD,$02,$6B     ; dur 6 dx 4 dy 3 quadro 619
    dc.b    $06,$01,$FF,$FC,$00,$03,$F8,$10,$C1,$FD,$02,$6C     ; dur 6 dx -4 dy 3 quadro 620
    dc.w    $8122,$0BEE,$8122,$0CEA,$8122,$02EB,$8122,$0AEC; 2F23A
    dc.w    $0000,$00FF,$0000,$0000                     ; 2F24A
script_2F252:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $06,$01,$FF,$FC,$00,$03,$F8,$10,$C1,$FD,$02,$6C     ; dur 6 dx -4 dy 3 quadro 620
    dc.b    $06,$01,$00,$04,$00,$03,$F0,$08,$C1,$FD,$02,$6B     ; dur 6 dx 4 dy 3 quadro 619
    dc.b    $06,$01,$FF,$FA,$00,$05,$FA,$12,$BF,$FB,$02,$6A     ; dur 6 dx -6 dy 5 quadro 618
    dc.b    $06,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$69     ; dur 6 dx -5 dy 0 quadro 617
    dc.w    $8122,$0AEC,$8122,$02EB,$8122,$0CEA,$8122,$0BEE; 2F284
    dc.w    $0000,$00FF,$0000,$0000                     ; 2F294
script_2F29C:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $04,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$69     ; dur 4 dx -5 dy 0 quadro 617
    dc.b    $04,$01,$FF,$FA,$00,$05,$FA,$12,$BF,$FB,$02,$6A     ; dur 4 dx -6 dy 5 quadro 618
    dc.b    $04,$01,$00,$04,$00,$03,$F0,$08,$C1,$FD,$02,$6B     ; dur 4 dx 4 dy 3 quadro 619
    dc.b    $04,$01,$FF,$FC,$00,$03,$F8,$10,$C1,$FD,$02,$6C     ; dur 4 dx -4 dy 3 quadro 620
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2F2CE
script_2F2D8:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $06,$01,$00,$02,$00,$00,$F2,$0A,$C4,$00,$02,$6D     ; dur 6 dx 2 dy 0 quadro 621
    dc.b    $06,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$6E     ; dur 6 dx -5 dy 0 quadro 622
    dc.b    $06,$01,$FF,$FE,$FF,$FE,$F6,$0E,$C6,$02,$02,$6F     ; dur 6 dx -2 dy -2 quadro 623
    dc.b    $06,$01,$FF,$FB,$FF,$FE,$F9,$11,$C6,$02,$02,$70     ; dur 6 dx -5 dy -2 quadro 624
    dc.w    $8123,$07EC,$8123,$0EEA,$8123,$0BEE,$8123,$0EEC; 2F30A
    dc.w    $0000,$00FF,$0000,$0000                     ; 2F31A
script_2F322:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $04,$01,$00,$02,$00,$00,$F2,$0A,$C4,$00,$02,$6D     ; dur 4 dx 2 dy 0 quadro 621
    dc.b    $04,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$6E     ; dur 4 dx -5 dy 0 quadro 622
    dc.b    $04,$01,$FF,$FE,$FF,$FE,$F6,$0E,$C6,$02,$02,$6F     ; dur 4 dx -2 dy -2 quadro 623
    dc.b    $04,$01,$FF,$FB,$FF,$FE,$F9,$11,$C6,$02,$02,$70     ; dur 4 dx -5 dy -2 quadro 624
    dc.w    $8123,$07EC,$8123,$0EEA,$8123,$0BEE,$8123,$0EEC; 2F354
    dc.w    $0000,$00FF,$0000,$0000                     ; 2F364
script_2F36C:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $04,$01,$00,$02,$00,$00,$F2,$0A,$C4,$00,$02,$6D     ; dur 4 dx 2 dy 0 quadro 621
    dc.b    $04,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$6E     ; dur 4 dx -5 dy 0 quadro 622
    dc.b    $04,$01,$FF,$FE,$FF,$FE,$F6,$0E,$C6,$02,$02,$6F     ; dur 4 dx -2 dy -2 quadro 623
    dc.b    $04,$01,$FF,$FB,$FF,$FE,$F9,$11,$C6,$02,$02,$70     ; dur 4 dx -5 dy -2 quadro 624
    dc.w    $FFFF,$0508,$0005,$3060,$E8FE               ; 2F39E

azul_a_estado_33:
* script de 12 bytes por passo, 7 passos
    dc.w    7
    dc.b    $08,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71     ; dur 8 dx -6 dy 0 quadro 625
    dc.b    $08,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71     ; dur 8 dx -6 dy 0 quadro 625
    dc.b    $08,$01,$FF,$FC,$00,$00,$F8,$10,$C4,$00,$02,$75     ; dur 8 dx -4 dy 0 quadro 629
    dc.b    $10,$01,$FF,$FC,$00,$00,$F8,$10,$C4,$00,$02,$76     ; dur 16 dx -4 dy 0 quadro 630
    dc.b    $04,$01,$FF,$FE,$00,$00,$F6,$0E,$C4,$00,$02,$77     ; dur 4 dx -2 dy 0 quadro 631
    dc.b    $1A,$01,$FF,$FE,$00,$00,$F6,$0E,$C4,$00,$02,$77     ; dur 26 dx -2 dy 0 quadro 631
    dc.b    $02,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71     ; dur 2 dx -6 dy 0 quadro 625
    dc.w    $8126,$0EE8,$8126,$0EE8,$8126,$0BE8,$8126,$0BE7; 2F3FE
    dc.w    $8126,$0BE9,$8126,$0BE9,$8126,$0EE8,$0000,$00FF; 2F40E
    dc.w    $0000,$0000                                 ; 2F41E
script_2F422:
* script de 12 bytes por passo, 9 passos
    dc.w    9
    dc.b    $04,$01,$00,$3B,$FF,$E8,$C5,$C5,$18,$18,$02,$7F     ; dur 4 dx 59 dy -24 quadro 639
    dc.b    $02,$01,$00,$34,$FF,$DA,$CC,$CC,$26,$26,$02,$7E     ; dur 2 dx 52 dy -38 quadro 638
    dc.b    $02,$01,$00,$3B,$FF,$E8,$C5,$C5,$18,$18,$02,$7F     ; dur 2 dx 59 dy -24 quadro 639
    dc.b    $04,$01,$00,$4B,$FF,$FE,$B5,$B5,$02,$02,$02,$80     ; dur 4 dx 75 dy -2 quadro 640
    dc.b    $04,$01,$00,$4B,$FF,$FD,$B5,$B5,$03,$03,$02,$81     ; dur 4 dx 75 dy -3 quadro 641
    dc.b    $04,$01,$00,$4B,$FF,$FC,$B5,$B5,$04,$04,$02,$82     ; dur 4 dx 75 dy -4 quadro 642
    dc.b    $04,$01,$00,$4B,$FF,$FE,$B5,$B5,$02,$02,$02,$80     ; dur 4 dx 75 dy -2 quadro 640
    dc.b    $04,$01,$00,$4B,$FF,$FD,$B5,$B5,$03,$03,$02,$81     ; dur 4 dx 75 dy -3 quadro 641
    dc.b    $04,$01,$00,$4B,$FF,$FC,$B5,$B5,$04,$04,$02,$82     ; dur 4 dx 75 dy -4 quadro 642
    dc.w    $FFFF,$0504,$0000,$0034,$D0F0               ; 2F490
script_2F49A:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $FF,$01,$00,$00,$FF,$FC,$F4,$0C,$C8,$04,$02,$7C     ; dur 255 dx 0 dy -4 quadro 636
    dc.w    $8126,$09EC,$0000,$00FF,$0000,$0000         ; 2F4A8
script_2F4B4:
* script de 12 bytes por passo, 5 passos
    dc.w    5
    dc.b    $04,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A     ; dur 4 dx 13 dy 0 quadro 634
    dc.b    $02,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A     ; dur 2 dx 13 dy 0 quadro 634
    dc.b    $3C,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A     ; dur 60 dx 13 dy 0 quadro 634
    dc.b    $3C,$01,$00,$02,$00,$00,$F2,$0A,$C4,$00,$02,$7B     ; dur 60 dx 2 dy 0 quadro 635
    dc.b    $02,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A     ; dur 2 dx 13 dy 0 quadro 634
    dc.w    $8124,$F9E4,$8124,$F9E4,$8124,$F9E4,$8124,$03E2; 2F4F2
    dc.w    $8124,$F9E4,$0000,$00FF,$0000,$0000         ; 2F502
script_2F50E:
* script de 12 bytes por passo, 5 passos
    dc.w    5
    dc.b    $04,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A     ; dur 4 dx 13 dy 0 quadro 634
    dc.b    $02,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A     ; dur 2 dx 13 dy 0 quadro 634
    dc.b    $3C,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A     ; dur 60 dx 13 dy 0 quadro 634
    dc.b    $3C,$01,$00,$02,$00,$00,$F2,$0A,$C4,$00,$02,$7B     ; dur 60 dx 2 dy 0 quadro 635
    dc.b    $02,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A     ; dur 2 dx 13 dy 0 quadro 634
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2F54C
script_2F556:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $1E,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71     ; dur 30 dx -6 dy 0 quadro 625
    dc.b    $04,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71     ; dur 4 dx -6 dy 0 quadro 625
    dc.b    $04,$01,$FF,$FC,$00,$00,$F8,$10,$C4,$00,$02,$78     ; dur 4 dx -4 dy 0 quadro 632
    dc.b    $04,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$79     ; dur 4 dx -6 dy 0 quadro 633
    dc.b    $08,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$79     ; dur 8 dx -6 dy 0 quadro 633
    dc.b    $0C,$01,$FF,$FC,$00,$00,$F8,$10,$C4,$00,$02,$78     ; dur 12 dx -4 dy 0 quadro 632
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2F5A0
script_2F5AA:
* script de 12 bytes por passo, 3 passos
    dc.w    3
    dc.b    $0A,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71     ; dur 10 dx -6 dy 0 quadro 625
    dc.b    $08,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D     ; dur 8 dx 5 dy 0 quadro 637
    dc.b    $08,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D     ; dur 8 dx 5 dy 0 quadro 637
    dc.w    $8126,$0EE8,$8129,$F400,$812A,$0200,$0000,$00FF; 2F5D0
    dc.w    $0000,$0000                                 ; 2F5E0
script_2F5E4:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $08,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D     ; dur 8 dx 5 dy 0 quadro 637
    dc.w    $FFFF,$4E71,$4E71,$7063,$1D7C,$0010,$00F0,$612C; 2F5F2
    dc.w    $1D7C,$0010,$00BF,$4E75                     ; 2F602

cria_objeto_2F60A:
    moveq   #$64,d0                                     ; 2F60A
    move.b  #$10,$f0(a6)                                ; 2F60C acoplado.energia
    bsr.b   sub_2F62E                                   ; 2F612
    move.b  #$11,$bf(a6)                                ; 2F614 acoplado.variante
    rts                                                 ; 2F61A

cria_objeto_2F61C:
    moveq   #$65,d0                                     ; 2F61C
    move.b  #$10,$f0(a6)                                ; 2F61E acoplado.energia
    bsr.b   sub_2F62E                                   ; 2F624
    move.b  #$12,$bf(a6)                                ; 2F626 acoplado.variante
    rts                                                 ; 2F62C

sub_2F62E:
    move.w  d0,-(a7)                                    ; 2F62E
    lea.l   dragao_azul_b(pc),a0                        ; 2F630 dragao_azul_b
    move.l  a0,$2(a6)                                   ; 2F634 manipulador
    lea.l   script_301D0(pc),a0                         ; 2F638 script_301D0
    move.l  a0,$28(a6)                                  ; 2F63C script
    move.w  #$f40c,$52(a6)                              ; 2F640
    move.b  #$43,$b(a6)                                 ; 2F646 paleta
    move.b  #$1,$24(a6)                                 ; 2F64C duracao_do_passo
    move.b  #$20,$70(a6)                                ; 2F652 energia
    move.b  #$10,$73(a6)                                ; 2F658 golpes_que_da
    move.b  #$30,$72(a6)                                ; 2F65E golpes_que_recebe
    jsr     aloca_paleta.l                              ; 2F664 Procura ou carrega a paleta +$0B numa das linhas do hardware.
    jsr     sub_0C174.l                                 ; 2F66A
    move.w  (a7)+,d0                                    ; 2F670
    jmp     monta_cavaleiro.l                           ; 2F672

* Manipulador de objeto.
dragao_azul_b:
    tst.b   $ec9f.w                                     ; 2F678 magia_em_curso
    beq.b   loc_2F684                                   ; 2F67C
    jmp     sub_0A8A0.l                                 ; 2F67E
loc_2F684:
    tst.b   $64(a6)                                     ; 2F684 espera
    beq.b   loc_2F6A6                                   ; 2F688
    subq.b  #$1,$64(a6)                                 ; 2F68A espera
    move.b  $58(a6),d0                                  ; 2F68E colisao
    andi.b  #$c0,d0                                     ; 2F692
    bne.b   loc_2F6A6                                   ; 2F696
    cmpi.b  #$8,$64(a6)                                 ; 2F698 espera
    bcs.b   loc_2F6A6                                   ; 2F69E
    move.b  #$7,$64(a6)                                 ; 2F6A0 espera
loc_2F6A6:
    bclr.b  #$2,$0.w(a6)                                ; 2F6A6 flags
    beq.b   loc_2F6C2                                   ; 2F6AC
    jmp     sub_0CBD8.l                                 ; 2F6AE
    bsr.w   sub_2FDF2                                   ; 2F6B4
    move.b  $8b(a6),d0                                  ; 2F6B8 acoplado.paleta
    jsr     monta_cavaleiro.l                           ; 2F6BC Mostra o cavaleiro sobre a montaria.
loc_2F6C2:
    jsr     restaura_posicao.l                          ; 2F6C2 Volta a posicao base antes do deslocamento do script.
    jsr     ia_sorteia_temperamento.l                   ; 2F6C8 A cada 128 quadros troca +$3D.
    addq.w  #$1,$26(a6)                                 ; 2F6CE temporizador
    bclr.b  #$7,$d(a6)                                  ; 2F6D2
    tst.b   $79(a6)                                     ; 2F6D8 golpe_recebido
    beq.b   loc_2F704                                   ; 2F6DC
    tst.b   $7b(a6)                                     ; 2F6DE vulnerabilidade
    bpl.b   loc_2F6EE                                   ; 2F6E2
    clr.b   $79(a6)                                     ; 2F6E4 golpe_recebido
    clr.b   $7a(a6)                                     ; 2F6E8
    bra.b   loc_2F704                                   ; 2F6EC
loc_2F6EE:
    lea.l   tabela_de_reacoes_azul_b(pc),a0             ; 2F6EE tabela_de_reacoes_azul_b
    moveq   #$0,d0                                      ; 2F6F2
    move.b  $79(a6),d0                                  ; 2F6F4 golpe_recebido
    subq.w  #$1,d0                                      ; 2F6F8
    add.w   d0,d0                                       ; 2F6FA
    add.w   d0,d0                                       ; 2F6FC
    movea.l (a0,d0.w),a0                                ; 2F6FE
    jsr     (a0)                                        ; 2F702
loc_2F704:
    btst.b  #$3,$0.w(a6)                                ; 2F704 flags
    bne.b   loc_2F748                                   ; 2F70A
    cmpi.b  #$c,$22(a6)                                 ; 2F70C estado
    bne.b   loc_2F718                                   ; 2F712
    addq.w  #$8,$26(a6)                                 ; 2F714 temporizador
loc_2F718:
    cmpi.b  #$d,$22(a6)                                 ; 2F718 estado
    beq.b   loc_2F744                                   ; 2F71E
    cmpi.b  #$e,$22(a6)                                 ; 2F720 estado
    beq.b   loc_2F748                                   ; 2F726
    cmpi.w  #$1500,$54(a6)                              ; 2F728 altura_do_chao
    bcs.b   loc_2F748                                   ; 2F72E
    cmpi.w  #$1400,$18(a6)                              ; 2F730 y
    bcs.b   loc_2F748                                   ; 2F736
    subq.w  #$1,$ed5a.w                                 ; 2F738 inimigos_vivos
    moveq   #$2,d1                                      ; 2F73C
    jsr     ia_perde_registro.l                         ; 2F73E Libera o registro e conta a derrota.
loc_2F744:
    bsr.w   sub_30034                                   ; 2F744
loc_2F748:
    moveq   #$0,d6                                      ; 2F748
    moveq   #$0,d7                                      ; 2F74A
    movea.w $38(a6),a4                                  ; 2F74C registro_de_ia
    lea.l   tabela_de_estados_azul_b(pc),a0             ; 2F750 tabela_de_estados_azul_b
    moveq   #$0,d0                                      ; 2F754
    move.b  $22(a6),d0                                  ; 2F756 estado
    add.w   d0,d0                                       ; 2F75A
    add.w   d0,d0                                       ; 2F75C
    movea.l (a0,d0.w),a0                                ; 2F75E
    jmp     (a0)                                        ; 2F762
loc_2F764:
    move.b  #$0,$22(a6)                                 ; 2F764 estado
    lea.l   script_301D0(pc),a0                         ; 2F76A script_301D0
    move.l  a0,$28(a6)                                  ; 2F76E script
    clr.b   $23(a6)                                     ; 2F772 passo_do_script
    move.b  #$1,$24(a6)                                 ; 2F776 duracao_do_passo
    moveq   #$0,d0                                      ; 2F77C
    move.w  d0,$40(a6)                                  ; 2F77E vel_x
    move.w  d0,$44(a6)                                  ; 2F782 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 2F786 vel_z
    move.w  d0,$4a(a6)                                  ; 2F78A alvo_vel_z

azul_b_estado_00:
    tst.w   $74(a6)                                     ; 2F78E parametro_de_aparicao
    beq.b   loc_2F7BA                                   ; 2F792
    cmpi.w  #$1000,$74(a6)                              ; 2F794 parametro_de_aparicao
    bcs.b   loc_2F7AE                                   ; 2F79A
    move.w  $74(a6),d0                                  ; 2F79C parametro_de_aparicao
    andi.w  #$f,d0                                      ; 2F7A0
    cmp.w   $ed5a.w,d0                                  ; 2F7A4 inimigos_vivos
    bcc.b   loc_2F7B6                                   ; 2F7A8
    bra.w   loc_30050                                   ; 2F7AA
loc_2F7AE:
    subq.w  #$1,$74(a6)                                 ; 2F7AE parametro_de_aparicao
    bra.w   loc_30050                                   ; 2F7B2
loc_2F7B6:
    clr.w   $74(a6)                                     ; 2F7B6 parametro_de_aparicao
loc_2F7BA:
    bsr.w   azul_b_estado_25                            ; 2F7BA
    tst.w   d3                                          ; 2F7BE
    bpl.w   loc_2FD60                                   ; 2F7C0
    tst.b   $1(a4)                                      ; 2F7C4
    beq.w   loc_30050                                   ; 2F7C8
loc_2F7CC:
    move.b  #$1,$22(a6)                                 ; 2F7CC estado
    clr.b   $23(a6)                                     ; 2F7D2 passo_do_script
    move.b  #$1,$24(a6)                                 ; 2F7D6 duracao_do_passo
    moveq   #$20,d0                                     ; 2F7DC
    move.w  d0,$42(a6)                                  ; 2F7DE acel_x
    move.w  d0,$48(a6)                                  ; 2F7E2 acel_z

azul_b_estado_01:
    bsr.w   azul_b_estado_25                            ; 2F7E6
    tst.w   d3                                          ; 2F7EA
    bpl.w   loc_2FD60                                   ; 2F7EC
    cmpi.b  #$1,$24(a6)                                 ; 2F7F0 duracao_do_passo
    bne.w   loc_30050                                   ; 2F7F6
    tst.b   $1(a4)                                      ; 2F7FA
    beq.w   loc_2F764                                   ; 2F7FE
    move.b  $8(a6),d0                                   ; 2F802 numero_do_slot
    lea.l   $c000.w,a5                                  ; 2F806 objetos
    move.w  #$ffc0,d7                                   ; 2F80A
    cmp.b   $ed5c.w,d0                                  ; 2F80E vaga_p1_esquerda
    beq.w   loc_2F8C6                                   ; 2F812
    move.w  #$40,d7                                     ; 2F816
    cmp.b   $ed5d.w,d0                                  ; 2F81A vaga_p1_direita
    beq.w   loc_2F8C6                                   ; 2F81E
    lea.l   $c200.w,a5                                  ; 2F822 objeto_jogador2
    move.w  #$ffc0,d7                                   ; 2F826
    cmp.b   $ed5e.w,d0                                  ; 2F82A vaga_p2_esquerda
    beq.w   loc_2F8C6                                   ; 2F82E
    move.w  #$40,d7                                     ; 2F832
    cmp.b   $ed5f.w,d0                                  ; 2F836 vaga_p2_direita
    beq.w   loc_2F8C6                                   ; 2F83A
    moveq   #$0,d7                                      ; 2F83E
    move.w  #$2,d0                                      ; 2F840
    move.w  #$6,d3                                      ; 2F844
    lea.l   $ed5c.w,a0                                  ; 2F848 vaga_p1_esquerda
    lea.l   $c200.w,a3                                  ; 2F84C objeto_jogador2
    lea.l   $c000.w,a5                                  ; 2F850 objetos
    cmpi.b  #$2,$1(a4)                                  ; 2F854
    beq.b   loc_2F870                                   ; 2F85A
    move.w  #$6,d0                                      ; 2F85C
    move.w  #$2,d3                                      ; 2F860
    lea.l   $ed5e.w,a0                                  ; 2F864 vaga_p2_esquerda
    lea.l   $c000.w,a3                                  ; 2F868 objetos
    lea.l   $c200.w,a5                                  ; 2F86C objeto_jogador2
loc_2F870:
    tst.w   (a4,d0.w)                                   ; 2F870
    bmi.b   loc_2F87E                                   ; 2F874
    tst.b   (a0)+                                       ; 2F876
    beq.b   loc_2F8C6                                   ; 2F878
    tst.b   (a0)+                                       ; 2F87A
    beq.b   loc_2F8C6                                   ; 2F87C
loc_2F87E:
    movea.l a3,a5                                       ; 2F87E
    move.w  $2c(a5),d1                                  ; 2F880
    sub.w   $2c(a6),d1                                  ; 2F884 x_base
    move.w  $30(a5),d2                                  ; 2F888
    sub.w   $30(a6),d2                                  ; 2F88C z_base
    move.l  (a4,d3.w),d0                                ; 2F890
    lea.l   loc_300B0(pc),a1                            ; 2F894
    moveq   #$0,d3                                      ; 2F898
    move.b  $3d(a6),d3                                  ; 2F89A temperamento
    add.w   d3,d3                                       ; 2F89E
    add.b   $8(a6),d3                                   ; 2F8A0 numero_do_slot
    andi.w  #$e,d3                                      ; 2F8A4
    move.w  (a1,d3.w),d3                                ; 2F8A8
    sub.l   d0,d3                                       ; 2F8AC
    bcs.b   loc_2F91A                                   ; 2F8AE
    neg.w   d1                                          ; 2F8B0
    neg.w   d2                                          ; 2F8B2
    cmpi.w  #$200,d3                                    ; 2F8B4
    bcc.b   loc_2F91A                                   ; 2F8B8
    clr.w   $44(a6)                                     ; 2F8BA alvo_vel_x
    clr.w   $4a(a6)                                     ; 2F8BE alvo_vel_z
    bra.w   loc_2F9BA                                   ; 2F8C2
loc_2F8C6:
    move.w  $2c(a5),d1                                  ; 2F8C6
    add.w   d7,d1                                       ; 2F8CA
    sub.w   $2c(a6),d1                                  ; 2F8CC x_base
    move.w  $30(a5),d2                                  ; 2F8D0
    sub.w   $30(a6),d2                                  ; 2F8D4 z_base
    move.w  d2,d3                                       ; 2F8D8
    bpl.b   loc_2F8DE                                   ; 2F8DA
    neg.w   d3                                          ; 2F8DC
loc_2F8DE:
    cmpi.w  #$3,d3                                      ; 2F8DE
    bcc.b   loc_2F91A                                   ; 2F8E2
    tst.w   d7                                          ; 2F8E4
    beq.b   loc_2F91A                                   ; 2F8E6
    bpl.b   loc_2F8F0                                   ; 2F8E8
    move.w  d1,d3                                       ; 2F8EA
    bmi.b   loc_2F91A                                   ; 2F8EC
    bra.b   loc_2F8F6                                   ; 2F8EE
loc_2F8F0:
    move.w  d1,d3                                       ; 2F8F0
    bpl.b   loc_2F91A                                   ; 2F8F2
    neg.w   d3                                          ; 2F8F4
loc_2F8F6:
    cmpi.w  #$50,d3                                     ; 2F8F6
    bcs.b   loc_2F91A                                   ; 2F8FA
    tst.b   $64(a6)                                     ; 2F8FC espera
    bne.b   loc_2F91A                                   ; 2F900
    move.w  $ed32.w,d4                                  ; 2F902 camera_x
    addi.w  #$a0,d4                                     ; 2F906
    sub.w   $2c(a6),d4                                  ; 2F90A x_base
    bpl.b   loc_2F912                                   ; 2F90E
    neg.w   d4                                          ; 2F910
loc_2F912:
    cmpi.w  #$80,d4                                     ; 2F912
    bcs.w   loc_2FA96                                   ; 2F916
loc_2F91A:
    moveq   #$0,d6                                      ; 2F91A
    tst.w   d7                                          ; 2F91C
    bmi.b   loc_2F926                                   ; 2F91E
    bne.b   loc_2F932                                   ; 2F920
    tst.w   d1                                          ; 2F922
    bpl.b   loc_2F932                                   ; 2F924
loc_2F926:
    bsr.b   sub_2F942                                   ; 2F926
    tst.w   d0                                          ; 2F928
    bmi.w   loc_2FA80                                   ; 2F92A
    bra.w   loc_2F9BA                                   ; 2F92E
loc_2F932:
    neg.w   d1                                          ; 2F932
    bsr.b   sub_2F942                                   ; 2F934
    tst.w   d0                                          ; 2F936
    bmi.w   loc_2FA80                                   ; 2F938
    neg.w   $44(a6)                                     ; 2F93C alvo_vel_x
    bra.b   loc_2F9BA                                   ; 2F940

sub_2F942:
    tst.w   d1                                          ; 2F942
    bpl.b   sub_2F988                                   ; 2F944
    tst.b   $64(a6)                                     ; 2F946 espera
    beq.b   loc_2F956                                   ; 2F94A
    bsr.w   sub_2F988                                   ; 2F94C
    neg.w   $44(a6)                                     ; 2F950 alvo_vel_x
    rts                                                 ; 2F954
loc_2F956:
    neg.w   d1                                          ; 2F956
    cmpi.w  #$10,d1                                     ; 2F958
    bcc.b   loc_2F968                                   ; 2F95C
    tst.w   d2                                          ; 2F95E
    beq.b   sub_2F988                                   ; 2F960
    bset.b  #$1,d6                                      ; 2F962
    bra.b   loc_2F98C                                   ; 2F966
loc_2F968:
    bset.b  #$1,d6                                      ; 2F968
    move.w  d2,d3                                       ; 2F96C
    bpl.b   loc_2F972                                   ; 2F96E
    neg.w   d3                                          ; 2F970
loc_2F972:
    cmpi.w  #$10,d3                                     ; 2F972
    bcs.b   loc_2F984                                   ; 2F976
    tst.b   d7                                          ; 2F978
    beq.b   loc_2F99C                                   ; 2F97A
    cmpi.w  #$50,d1                                     ; 2F97C
    bcc.b   loc_2F9B6                                   ; 2F980
    bra.b   loc_2F99C                                   ; 2F982
loc_2F984:
    neg.w   d2                                          ; 2F984
    bra.b   loc_2F990                                   ; 2F986

sub_2F988:
    bset.b  #$0,d6                                      ; 2F988
loc_2F98C:
    tst.w   d2                                          ; 2F98C
    beq.b   loc_2F99C                                   ; 2F98E
loc_2F990:
    bpl.b   loc_2F998                                   ; 2F990
    bset.b  #$2,d6                                      ; 2F992
    bra.b   loc_2F99C                                   ; 2F996
loc_2F998:
    bset.b  #$3,d6                                      ; 2F998
loc_2F99C:
    lea.l   loc_300CC(pc),a0                            ; 2F99C
    andi.w  #$f,d6                                      ; 2F9A0
    add.w   d6,d6                                       ; 2F9A4
    add.w   d6,d6                                       ; 2F9A6
    adda.w  d6,a0                                       ; 2F9A8
    move.w  (a0)+,$44(a6)                               ; 2F9AA alvo_vel_x
    move.w  (a0)+,$4a(a6)                               ; 2F9AE alvo_vel_z
    moveq   #$0,d0                                      ; 2F9B2
    rts                                                 ; 2F9B4
loc_2F9B6:
    moveq   #-$1,d0                                     ; 2F9B6
    rts                                                 ; 2F9B8
loc_2F9BA:
    move.b  $58(a6),d0                                  ; 2F9BA colisao
    andi.w  #$c0,d0                                     ; 2F9BE
    beq.b   loc_2F9DE                                   ; 2F9C2
    move.w  $40(a6),d1                                  ; 2F9C4 vel_x
    btst.b  #$6,d0                                      ; 2F9C8
    bne.b   loc_2F9D0                                   ; 2F9CC
    neg.w   d1                                          ; 2F9CE
loc_2F9D0:
    tst.w   d1                                          ; 2F9D0
    bmi.b   loc_2F9DE                                   ; 2F9D2
    cmpi.w  #$41,$66(a6)                                ; 2F9D4 altura_do_degrau
    bcs.w   loc_2FBA4                                   ; 2F9DA
loc_2F9DE:
    moveq   #$0,d1                                      ; 2F9DE
    move.w  $2c(a5),d0                                  ; 2F9E0
    sub.w   $2c(a6),d0                                  ; 2F9E4 x_base
    beq.b   loc_2FA0C                                   ; 2F9E8
    tst.w   d0                                          ; 2F9EA
    bpl.b   loc_2F9FE                                   ; 2F9EC
    bset.b  #$7,$c(a6)                                  ; 2F9EE direcao(b7)/costas(b4)
    tst.w   $44(a6)                                     ; 2F9F4 alvo_vel_x
    bmi.b   loc_2FA0C                                   ; 2F9F8
    moveq   #$1,d1                                      ; 2F9FA
    bra.b   loc_2FA0C                                   ; 2F9FC
loc_2F9FE:
    bclr.b  #$7,$c(a6)                                  ; 2F9FE direcao(b7)/costas(b4)
    tst.w   $44(a6)                                     ; 2FA04 alvo_vel_x
    bpl.b   loc_2FA0C                                   ; 2FA08
    moveq   #$1,d1                                      ; 2FA0A
loc_2FA0C:
    bset.b  #$4,$c(a6)                                  ; 2FA0C direcao(b7)/costas(b4)
    move.w  $30(a5),d0                                  ; 2FA12
    addq.w  #$4,d0                                      ; 2FA16
    sub.w   $30(a6),d0                                  ; 2FA18 z_base
    bpl.b   loc_2FA24                                   ; 2FA1C
    bclr.b  #$4,$c(a6)                                  ; 2FA1E direcao(b7)/costas(b4)
loc_2FA24:
    btst.b  #$4,$c(a6)                                  ; 2FA24 direcao(b7)/costas(b4)
    beq.b   loc_2FA40                                   ; 2FA2A
    lea.l   script_301EA(pc),a0                         ; 2FA2C script_301EA
    tst.w   $4a(a6)                                     ; 2FA30 alvo_vel_z
    bmi.b   loc_2FA3A                                   ; 2FA34
    tst.w   d1                                          ; 2FA36
    beq.b   loc_2FA52                                   ; 2FA38
loc_2FA3A:
    lea.l   script_30234(pc),a0                         ; 2FA3A script_30234
    bra.b   loc_2FA52                                   ; 2FA3E
loc_2FA40:
    lea.l   script_302BA(pc),a0                         ; 2FA40 script_302BA
    tst.w   $4a(a6)                                     ; 2FA44 alvo_vel_z
    bpl.b   loc_2FA4E                                   ; 2FA48
    tst.w   d1                                          ; 2FA4A
    beq.b   loc_2FA52                                   ; 2FA4C
loc_2FA4E:
    lea.l   script_30304(pc),a0                         ; 2FA4E script_30304
loc_2FA52:
    cmp.b   $25(a6),d1                                  ; 2FA52
    beq.b   loc_2FA60                                   ; 2FA56
    neg.b   $23(a6)                                     ; 2FA58 passo_do_script
    addq.b  #$3,$23(a6)                                 ; 2FA5C passo_do_script
loc_2FA60:
    move.b  d1,$25(a6)                                  ; 2FA60
    move.l  a0,$28(a6)                                  ; 2FA64 script
    tst.w   $44(a6)                                     ; 2FA68 alvo_vel_x
    bne.w   loc_30050                                   ; 2FA6C
    tst.w   $4a(a6)                                     ; 2FA70 alvo_vel_z
    bne.w   loc_30050                                   ; 2FA74
    addq.b  #$1,$24(a6)                                 ; 2FA78 duracao_do_passo
    bra.w   loc_30050                                   ; 2FA7C
loc_2FA80:
    clr.b   $3c(a6)                                     ; 2FA80
    move.w  #$20,d0                                     ; 2FA84
    neg.w   d7                                          ; 2FA88
    move.w  #$300,$44(a6)                               ; 2FA8A alvo_vel_x
    lea.l   script_3038A(pc),a0                         ; 2FA90 script_3038A
    bra.b   loc_2FAAA                                   ; 2FA94
loc_2FA96:
    move.b  #$1,$3c(a6)                                 ; 2FA96
    move.w  #$ffa0,d0                                   ; 2FA9C
    move.w  #$400,$44(a6)                               ; 2FAA0 alvo_vel_x
    lea.l   script_303D4(pc),a0                         ; 2FAA6 script_303D4
loc_2FAAA:
    move.l  a0,$28(a6)                                  ; 2FAAA script
    bclr.b  #$7,$c(a6)                                  ; 2FAAE direcao(b7)/costas(b4)
    move.w  #$80,$42(a6)                                ; 2FAB4 acel_x
    tst.w   d7                                          ; 2FABA
    bmi.b   loc_2FACA                                   ; 2FABC
    bset.b  #$7,$c(a6)                                  ; 2FABE direcao(b7)/costas(b4)
    neg.w   $44(a6)                                     ; 2FAC4 alvo_vel_x
    neg.w   d0                                          ; 2FAC8
loc_2FACA:
    add.w   $2c(a5),d0                                  ; 2FACA
    move.w  d0,$3a(a6)                                  ; 2FACE
    move.b  #$2,$22(a6)                                 ; 2FAD2 estado
    moveq   #$0,d0                                      ; 2FAD8
    move.w  d0,$46(a6)                                  ; 2FADA vel_z
    move.w  d0,$4a(a6)                                  ; 2FADE alvo_vel_z
    move.b  d0,$23(a6)                                  ; 2FAE2 passo_do_script
    move.b  #$1,$24(a6)                                 ; 2FAE6 duracao_do_passo

azul_b_estado_02:
    move.w  $3a(a6),d0                                  ; 2FAEC
    sub.w   $2c(a6),d0                                  ; 2FAF0 x_base
    tst.w   $44(a6)                                     ; 2FAF4 alvo_vel_x
    bmi.b   loc_2FB00                                   ; 2FAF8
    tst.w   d0                                          ; 2FAFA
    bpl.b   loc_2FB04                                   ; 2FAFC
    bra.b   loc_2FB24                                   ; 2FAFE
loc_2FB00:
    tst.w   d0                                          ; 2FB00
    bpl.b   loc_2FB24                                   ; 2FB02
loc_2FB04:
    move.b  $58(a6),d0                                  ; 2FB04 colisao
    andi.w  #$c0,d0                                     ; 2FB08
    beq.w   loc_30050                                   ; 2FB0C
    cmpi.w  #$41,$66(a6)                                ; 2FB10 altura_do_degrau
    bcs.w   loc_2FBA4                                   ; 2FB16
    move.b  #$1e,$64(a6)                                ; 2FB1A espera
    bra.w   loc_2F7CC                                   ; 2FB20
loc_2FB24:
    tst.b   $3c(a6)                                     ; 2FB24
    bne.b   loc_2FB2E                                   ; 2FB28
    bra.w   loc_2F7CC                                   ; 2FB2A
loc_2FB2E:
    move.b  #$3,$22(a6)                                 ; 2FB2E estado
    move.w  #$fd00,$4c(a6)                              ; 2FB34 vel_y
    clr.b   $23(a6)                                     ; 2FB3A passo_do_script
    move.b  #$1,$24(a6)                                 ; 2FB3E duracao_do_passo
    lea.l   script_3054C(pc),a0                         ; 2FB44 script_3054C
    move.l  a0,$28(a6)                                  ; 2FB48 script
    bclr.b  #$4,$58(a6)                                 ; 2FB4C colisao
    clr.b   $25(a6)                                     ; 2FB52

azul_b_estado_03:
    btst.b  #$4,$58(a6)                                 ; 2FB56 colisao
    bne.b   loc_2FB86                                   ; 2FB5C
    tst.b   $25(a6)                                     ; 2FB5E
    bne.b   loc_2FB7E                                   ; 2FB62
    move.b  $58(a6),d0                                  ; 2FB64 colisao
    andi.w  #$c0,d0                                     ; 2FB68
    bne.b   loc_2FB7E                                   ; 2FB6C
    moveq   #$1,d5                                      ; 2FB6E
    move.l  a5,-(a7)                                    ; 2FB70
    moveq   #$0,d0                                      ; 2FB72
    movea.l (a7)+,a5                                    ; 2FB74
    tst.b   d0                                          ; 2FB76
    beq.w   loc_30050                                   ; 2FB78
    bra.b   loc_2FB86                                   ; 2FB7C
loc_2FB7E:
    clr.w   $40(a6)                                     ; 2FB7E vel_x
    clr.w   $44(a6)                                     ; 2FB82 alvo_vel_x
loc_2FB86:
    move.b  #$80,d6                                     ; 2FB86
    moveq   #$0,d7                                      ; 2FB8A
    tst.w   $44(a6)                                     ; 2FB8C alvo_vel_x
    bmi.w   loc_2F7CC                                   ; 2FB90
    move.b  #$40,d6                                     ; 2FB94
    bra.w   loc_2F7CC                                   ; 2FB98
    move.b  #$5,$22(a6)                                 ; 2FB9C estado
    bra.b   loc_2FBAA                                   ; 2FBA2
loc_2FBA4:
    move.b  #$4,$22(a6)                                 ; 2FBA4 estado
loc_2FBAA:
    lea.l   script_30566(pc),a0                         ; 2FBAA script_30566
    move.l  a0,$28(a6)                                  ; 2FBAE script
    move.b  #$7,$24(a6)                                 ; 2FBB2 duracao_do_passo
    moveq   #$0,d0                                      ; 2FBB8
    move.b  d0,$23(a6)                                  ; 2FBBA passo_do_script
    move.w  d0,$40(a6)                                  ; 2FBBE vel_x
    move.w  d0,$42(a6)                                  ; 2FBC2 acel_x
    move.w  d0,$44(a6)                                  ; 2FBC6 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 2FBCA vel_z
    move.w  d0,$4a(a6)                                  ; 2FBCE alvo_vel_z
    move.w  #$10,$42(a6)                                ; 2FBD2 acel_x
    bclr.b  #$4,$58(a6)                                 ; 2FBD8 colisao

azul_b_estado_04:
    cmpi.b  #$1,$23(a6)                                 ; 2FBDE passo_do_script
    bcs.w   loc_30050                                   ; 2FBE4
    bne.b   loc_2FC0E                                   ; 2FBE8
    cmpi.b  #$1,$24(a6)                                 ; 2FBEA duracao_do_passo
    bne.w   loc_30050                                   ; 2FBF0
    move.w  #$fa00,d0                                   ; 2FBF4
    cmpi.b  #$4,$22(a6)                                 ; 2FBF8 estado
    beq.b   loc_2FC04                                   ; 2FBFE
    move.w  #$f800,d0                                   ; 2FC00
loc_2FC04:
    move.w  d0,$4c(a6)                                  ; 2FC04 vel_y
    bclr.b  #$4,$58(a6)                                 ; 2FC08 colisao
loc_2FC0E:
    btst.b  #$4,$58(a6)                                 ; 2FC0E colisao
    bne.b   loc_2FC44                                   ; 2FC14
    move.b  #$ff,$24(a6)                                ; 2FC16 duracao_do_passo
    move.b  #$2,$23(a6)                                 ; 2FC1C passo_do_script
    tst.b   $4c(a6)                                     ; 2FC22 vel_y
    bmi.b   loc_2FC2E                                   ; 2FC26
    move.b  #$3,$23(a6)                                 ; 2FC28 passo_do_script
loc_2FC2E:
    move.w  #$ff00,d1                                   ; 2FC2E
    btst.b  #$7,$c(a6)                                  ; 2FC32 direcao(b7)/costas(b4)
    bne.b   loc_2FC3C                                   ; 2FC38
    neg.w   d1                                          ; 2FC3A
loc_2FC3C:
    move.w  d1,$44(a6)                                  ; 2FC3C alvo_vel_x
    bra.w   loc_30050                                   ; 2FC40
loc_2FC44:
    cmpi.b  #$4,$23(a6)                                 ; 2FC44 passo_do_script
    beq.b   loc_2FC74                                   ; 2FC4A
    move.b  #$4,$22(a6)                                 ; 2FC4C estado
    lea.l   script_30566(pc),a0                         ; 2FC52 script_30566
    move.l  a0,$28(a6)                                  ; 2FC56 script
    move.b  #$4,$23(a6)                                 ; 2FC5A passo_do_script
    move.b  #$7,$24(a6)                                 ; 2FC60 duracao_do_passo
    moveq   #$0,d0                                      ; 2FC66
    move.w  d0,$40(a6)                                  ; 2FC68 vel_x
    move.w  d0,$42(a6)                                  ; 2FC6C acel_x
    move.w  d0,$44(a6)                                  ; 2FC70 alvo_vel_x
loc_2FC74:
    cmpi.b  #$1,$24(a6)                                 ; 2FC74 duracao_do_passo
    beq.w   loc_2F764                                   ; 2FC7A
    bra.w   loc_30050                                   ; 2FC7E
loc_2FC82:
    move.b  #$18,$22(a6)                                ; 2FC82 estado
    lea.l   script_305C0(pc),a0                         ; 2FC88 script_305C0
    move.l  a0,$28(a6)                                  ; 2FC8C script
    move.b  #$7,$24(a6)                                 ; 2FC90 duracao_do_passo
    moveq   #$0,d0                                      ; 2FC96
    move.b  d0,$23(a6)                                  ; 2FC98 passo_do_script
    move.w  d0,$40(a6)                                  ; 2FC9C vel_x
    move.w  d0,$42(a6)                                  ; 2FCA0 acel_x
    move.w  d0,$44(a6)                                  ; 2FCA4 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 2FCA8 vel_z
    move.w  d0,$4a(a6)                                  ; 2FCAC alvo_vel_z
    move.w  #$10,$42(a6)                                ; 2FCB0 acel_x
    bclr.b  #$4,$58(a6)                                 ; 2FCB6 colisao

azul_b_estado_24:
    cmpi.b  #$1,$23(a6)                                 ; 2FCBC passo_do_script
    bcs.w   loc_30050                                   ; 2FCC2
    bne.b   loc_2FCDE                                   ; 2FCC6
    cmpi.b  #$1,$24(a6)                                 ; 2FCC8 duracao_do_passo
    bne.w   loc_30050                                   ; 2FCCE
    move.w  #$fa00,$4c(a6)                              ; 2FCD2 vel_y
    bclr.b  #$4,$58(a6)                                 ; 2FCD8 colisao
loc_2FCDE:
    btst.b  #$4,$58(a6)                                 ; 2FCDE colisao
    bne.b   loc_2FD14                                   ; 2FCE4
    move.b  #$ff,$24(a6)                                ; 2FCE6 duracao_do_passo
    move.b  #$2,$23(a6)                                 ; 2FCEC passo_do_script
    tst.b   $4c(a6)                                     ; 2FCF2 vel_y
    bmi.b   loc_2FCFE                                   ; 2FCF6
    move.b  #$3,$23(a6)                                 ; 2FCF8 passo_do_script
loc_2FCFE:
    move.w  #$ff00,d1                                   ; 2FCFE
    btst.b  #$7,$c(a6)                                  ; 2FD02 direcao(b7)/costas(b4)
    bne.b   loc_2FD0C                                   ; 2FD08
    neg.w   d1                                          ; 2FD0A
loc_2FD0C:
    move.w  d1,$44(a6)                                  ; 2FD0C alvo_vel_x
    bra.w   loc_30050                                   ; 2FD10
loc_2FD14:
    cmpi.b  #$4,$23(a6)                                 ; 2FD14 passo_do_script
    beq.b   loc_2FD36                                   ; 2FD1A
    move.b  #$4,$23(a6)                                 ; 2FD1C passo_do_script
    move.b  #$7,$24(a6)                                 ; 2FD22 duracao_do_passo
    moveq   #$0,d0                                      ; 2FD28
    move.w  d0,$40(a6)                                  ; 2FD2A vel_x
    move.w  d0,$42(a6)                                  ; 2FD2E acel_x
    move.w  d0,$44(a6)                                  ; 2FD32 alvo_vel_x
loc_2FD36:
    cmpi.b  #$1,$24(a6)                                 ; 2FD36 duracao_do_passo
    beq.w   loc_2FF6C                                   ; 2FD3C
    bra.w   loc_30050                                   ; 2FD40

azul_b_estado_25:
    move.w  $ec2a.w,d0                                  ; 2FD44 contador_de_quadros
    andi.w  #$7,d0                                      ; 2FD48
    cmp.b   $f(a6),d0                                   ; 2FD4C fase_de_decisao
    beq.b   loc_2FD56                                   ; 2FD50
    moveq   #-$1,d3                                     ; 2FD52
    rts                                                 ; 2FD54
loc_2FD56:
    lea.l   tabela_de_alcance_dos_golpes_azul_b(pc),a1  ; 2FD56 tabela_de_alcance_dos_golpes_azul_b
    jmp     ia_escolhe_ataque.l                         ; 2FD5A
loc_2FD60:
    lea.l   tabela_de_golpes_azul_b(pc),a0              ; 2FD60 tabela_de_golpes_azul_b
    add.w   d3,d3                                       ; 2FD64
    add.w   d3,d3                                       ; 2FD66
    movea.l (a0,d3.w),a0                                ; 2FD68
    jmp     (a0)                                        ; 2FD6C

azul_b_estado_40:
    move.b  #$f,$22(a6)                                 ; 2FD6E estado
    lea.l   azul_b_estado_33(pc),a0                     ; 2FD74 script_3045A
    move.l  a0,$28(a6)                                  ; 2FD78 script
    move.b  #$1,$24(a6)                                 ; 2FD7C duracao_do_passo
    moveq   #$0,d0                                      ; 2FD82
    move.b  d0,$23(a6)                                  ; 2FD84 passo_do_script
    move.w  d0,$40(a6)                                  ; 2FD88 vel_x
    move.w  d0,$42(a6)                                  ; 2FD8C acel_x
    move.w  d0,$44(a6)                                  ; 2FD90 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 2FD94 vel_z
    move.w  d0,$48(a6)                                  ; 2FD98 acel_z
    move.w  d0,$4a(a6)                                  ; 2FD9C alvo_vel_z

azul_b_estado_15:
    tst.b   $23(a6)                                     ; 2FDA0 passo_do_script
    bne.b   loc_2FDC2                                   ; 2FDA4
    cmpi.b  #$2,$24(a6)                                 ; 2FDA6 duracao_do_passo
    bcs.w   loc_30050                                   ; 2FDAC
    beq.w   loc_2F764                                   ; 2FDB0
    bsr.w   azul_b_estado_25                            ; 2FDB4
    tst.w   d3                                          ; 2FDB8
    bpl.w   loc_2FD60                                   ; 2FDBA
    bra.w   loc_30050                                   ; 2FDBE
loc_2FDC2:
    cmpi.b  #$3,$23(a6)                                 ; 2FDC2 passo_do_script
    bne.w   loc_30050                                   ; 2FDC8
    cmpi.b  #$1,$24(a6)                                 ; 2FDCC duracao_do_passo
    bne.w   loc_30050                                   ; 2FDD2
    move.l  a6,-(a7)                                    ; 2FDD6
    jsr     sub_0C18E.l                                 ; 2FDD8
    bcc.b   loc_2FDEC                                   ; 2FDDE
    subq.w  #$1,$ed5a.w                                 ; 2FDE0 inimigos_vivos
    movea.l (a7),a5                                     ; 2FDE4
    jsr     sub_2ECA8.l                                 ; 2FDE6
loc_2FDEC:
    movea.l (a7)+,a6                                    ; 2FDEC
    bra.w   loc_30050                                   ; 2FDEE

sub_2FDF2:
    move.b  #$b,$22(a6)                                 ; 2FDF2 estado
    lea.l   script_3065C(pc),a0                         ; 2FDF8 script_3065C
    clr.b   $79(a6)                                     ; 2FDFC golpe_recebido
    move.l  a0,$28(a6)                                  ; 2FE00 script
    clr.b   $23(a6)                                     ; 2FE04 passo_do_script
    move.b  #$1,$24(a6)                                 ; 2FE08 duracao_do_passo
    moveq   #$0,d0                                      ; 2FE0E
    move.b  d0,$7b(a6)                                  ; 2FE10 vulnerabilidade
    move.w  d0,$40(a6)                                  ; 2FE14 vel_x
    move.w  d0,$44(a6)                                  ; 2FE18 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 2FE1C vel_z
    move.w  d0,$4a(a6)                                  ; 2FE20 alvo_vel_z
    bra.b   sub_2FE3C                                   ; 2FE24

azul_b_estado_11:
    tst.b   $23(a6)                                     ; 2FE26 passo_do_script
    bne.w   loc_30050                                   ; 2FE2A
    cmpi.b  #$2,$24(a6)                                 ; 2FE2E duracao_do_passo
    bne.w   loc_30050                                   ; 2FE34
    bra.w   loc_2F764                                   ; 2FE38

sub_2FE3C:
    lea.l   $e500.w,a0                                  ; 2FE3C montarias_livres
    moveq   #$f,d0                                      ; 2FE40
    move.b  $8(a6),d1                                   ; 2FE42 numero_do_slot
loc_2FE46:
    cmp.b   (a0),d1                                     ; 2FE46
    beq.b   loc_2FE54                                   ; 2FE48
    addq.l  #$2,a0                                      ; 2FE4A
    dbra    d0,loc_2FE46                                ; 2FE4C
    bra.w   azul_b_estado_13                            ; 2FE50
loc_2FE54:
    clr.w   (a0)                                        ; 2FE54
    rts                                                 ; 2FE56

sub_2FE58:
    moveq   #-$6b,d0                                    ; 2FE58
    move.b  #$6,$22(a6)                                 ; 2FE5A estado
    lea.l   script_30608(pc),a0                         ; 2FE60 script_30608
    move.b  #$ff,$7b(a6)                                ; 2FE64 vulnerabilidade
    clr.b   $79(a6)                                     ; 2FE6A golpe_recebido
    move.l  a0,$28(a6)                                  ; 2FE6E script
    jsr     toca_som.l                                  ; 2FE72 Poe o comando D0 na fila $EC40.
    clr.b   $23(a6)                                     ; 2FE78 passo_do_script
    move.b  #$1,$24(a6)                                 ; 2FE7C duracao_do_passo
    moveq   #$0,d0                                      ; 2FE82
    move.w  d0,$40(a6)                                  ; 2FE84 vel_x
    move.w  d0,$44(a6)                                  ; 2FE88 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 2FE8C vel_z
    move.w  d0,$4a(a6)                                  ; 2FE90 alvo_vel_z
    rts                                                 ; 2FE94

azul_b_estado_26:
    bsr.b   sub_2FE58                                   ; 2FE96
    move.l  a6,-(a7)                                    ; 2FE98
    jsr     sub_0C18E.l                                 ; 2FE9A
    bcc.b   loc_2FEE8                                   ; 2FEA0
    movea.l (a7),a5                                     ; 2FEA2
    move.w  $10(a5),$2c(a6)                             ; 2FEA4 x_base
    move.w  $14(a5),$30(a6)                             ; 2FEAA z_base
    move.w  $18(a5),$34(a6)                             ; 2FEB0 y_base
    move.b  $c(a5),$c(a6)                               ; 2FEB6 direcao(b7)/costas(b4)
    move.b  $f0(a5),$70(a6)                             ; 2FEBC energia
    move.b  $7a(a5),$7a(a6)                             ; 2FEC2
    move.b  $5b(a5),$5b(a6)                             ; 2FEC8
    move.b  $bf(a5),d0                                  ; 2FECE
    move.b  d0,$3f(a6)                                  ; 2FED2 variante
    andi.w  #$f,d0                                      ; 2FED6
    add.w   d0,d0                                       ; 2FEDA
    add.w   d0,d0                                       ; 2FEDC
    lea.l   tabela_300C0(pc),a0                         ; 2FEDE tabela_300C0
    movea.l (a0,d0.w),a0                                ; 2FEE2
    jsr     (a0)                                        ; 2FEE6
loc_2FEE8:
    movea.l (a7)+,a6                                    ; 2FEE8
    rts                                                 ; 2FEEA

azul_b_estado_06:
    tst.b   $23(a6)                                     ; 2FEEC passo_do_script
    bne.w   loc_30050                                   ; 2FEF0
    cmpi.b  #$2,$24(a6)                                 ; 2FEF4 duracao_do_passo
    bne.w   loc_30050                                   ; 2FEFA

azul_b_estado_32:
    cmpi.w  #$654,$26(a6)                               ; 2FEFE temporizador
    bcs.b   loc_2FF0C                                   ; 2FF04
    move.w  #$654,$26(a6)                               ; 2FF06 temporizador
loc_2FF0C:
    bset.b  #$2,$80(a6)                                 ; 2FF0C objeto_acoplado
    move.b  #$c,$22(a6)                                 ; 2FF12 estado
    lea.l   script_30696(pc),a0                         ; 2FF18 script_30696
    move.l  a0,$28(a6)                                  ; 2FF1C script
    clr.b   $23(a6)                                     ; 2FF20 passo_do_script
    move.b  #$1,$24(a6)                                 ; 2FF24 duracao_do_passo
    subq.w  #$1,$ed5a.w                                 ; 2FF2A inimigos_vivos
    lea.l   $e500.w,a0                                  ; 2FF2E montarias_livres
    moveq   #$f,d0                                      ; 2FF32
loc_2FF34:
    tst.b   (a0)                                        ; 2FF34
    beq.b   loc_2FF42                                   ; 2FF36
    addq.l  #$2,a0                                      ; 2FF38
    dbra    d0,loc_2FF34                                ; 2FF3A
    bra.w   azul_b_estado_12                            ; 2FF3E
loc_2FF42:
    move.b  $8(a6),(a0)+                                ; 2FF42 numero_do_slot
    clr.b   (a0)                                        ; 2FF46

azul_b_estado_12:
    cmpi.b  #$3,$65(a6)                                 ; 2FF48
    bcc.b   loc_2FF68                                   ; 2FF4E
    cmpi.w  #$708,$26(a6)                               ; 2FF50 temporizador
    bcc.b   loc_2FF68                                   ; 2FF56
    moveq   #$2,d7                                      ; 2FF58
    jsr     sub_0C9BC.l                                 ; 2FF5A
    bcs.w   sub_2FE3C                                   ; 2FF60
    bra.w   loc_30050                                   ; 2FF64
loc_2FF68:
    bsr.w   sub_2FE3C                                   ; 2FF68
loc_2FF6C:
    move.b  #$d,$22(a6)                                 ; 2FF6C estado
    clr.b   $23(a6)                                     ; 2FF72 passo_do_script
    move.b  #$1,$24(a6)                                 ; 2FF76 duracao_do_passo
    move.w  #$80,$42(a6)                                ; 2FF7C acel_x
    move.w  #$80,$48(a6)                                ; 2FF82 acel_z

azul_b_estado_13:
    jsr     sub_0C0DA.l                                 ; 2FF88
    moveq   #$8,d0                                      ; 2FF8E
    sub.w   $14(a6),d6                                  ; 2FF90 z
    bcc.b   loc_2FF9A                                   ; 2FF94
    neg.w   d6                                          ; 2FF96
    moveq   #$4,d0                                      ; 2FF98
loc_2FF9A:
    cmpi.w  #$8,d6                                      ; 2FF9A
    bcc.b   loc_2FFA2                                   ; 2FF9E
    moveq   #$0,d0                                      ; 2FFA0
loc_2FFA2:
    bset.b  #$1,d0                                      ; 2FFA2
    move.w  $ed32.w,d6                                  ; 2FFA6 camera_x
    cmpi.w  #$1200,d6                                   ; 2FFAA
    bcs.b   loc_2FFC0                                   ; 2FFAE
    cmpi.w  #$12c0,d6                                   ; 2FFB0
    bcc.b   loc_2FFC8                                   ; 2FFB4
    addi.w  #$a0,d6                                     ; 2FFB6
    sub.w   $10(a6),d6                                  ; 2FFBA x
    bcc.b   loc_2FFC8                                   ; 2FFBE
loc_2FFC0:
    bset.b  #$0,d0                                      ; 2FFC0
    bclr.b  #$1,d0                                      ; 2FFC4
loc_2FFC8:
    move.w  d0,d6                                       ; 2FFC8
    lea.l   loc_300CC(pc),a0                            ; 2FFCA
    andi.w  #$f,d6                                      ; 2FFCE
    add.w   d6,d6                                       ; 2FFD2
    add.w   d6,d6                                       ; 2FFD4
    adda.w  d6,a0                                       ; 2FFD6
    move.w  (a0)+,d1                                    ; 2FFD8
    add.w   d1,d1                                       ; 2FFDA
    add.w   d1,d1                                       ; 2FFDC
    move.w  d1,$44(a6)                                  ; 2FFDE alvo_vel_x
    move.w  (a0)+,d1                                    ; 2FFE2
    add.w   d1,d1                                       ; 2FFE4
    add.w   d1,d1                                       ; 2FFE6
    move.w  d1,$4a(a6)                                  ; 2FFE8 alvo_vel_z
    lea.l   script_3034E(pc),a0                         ; 2FFEC script_3034E
    btst.b  #$2,d0                                      ; 2FFF0
    bne.b   loc_30004                                   ; 2FFF4
    lea.l   script_3027E(pc),a0                         ; 2FFF6 script_3027E
    btst.b  #$3,d0                                      ; 2FFFA
    bne.b   loc_30004                                   ; 2FFFE
    lea.l   script_3041E(pc),a0                         ; 30000 script_3041E
loc_30004:
    move.l  a0,$28(a6)                                  ; 30004 script
    bset.b  #$7,$c(a6)                                  ; 30008 direcao(b7)/costas(b4)
    btst.b  #$1,d0                                      ; 3000E
    bne.b   loc_3001A                                   ; 30012
    bclr.b  #$7,$c(a6)                                  ; 30014 direcao(b7)/costas(b4)
loc_3001A:
    move.b  $58(a6),d0                                  ; 3001A colisao
    andi.b  #$c0,d0                                     ; 3001E
    beq.w   loc_30050                                   ; 30022
    cmpi.w  #$41,$66(a6)                                ; 30026 altura_do_degrau
    bcs.w   loc_2FC82                                   ; 3002C
    bra.w   loc_30050                                   ; 30030

sub_30034:
    move.b  #$e,$22(a6)                                 ; 30034 estado
    rts                                                 ; 3003A

azul_b_estado_14:
    clr.b   $7b(a6)                                     ; 3003C vulnerabilidade
    clr.w   $0.w(a6)                                    ; 30040 flags
    jsr     libera_paleta.l                             ; 30044 Libera a linha de paleta do objeto.
    jmp     oculta_sprite.l                             ; 3004A
loc_30050:
    jsr     acelera_x.l                                 ; 30050 Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z.l                                 ; 30056 Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade.l                                 ; 3005C Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao.l                           ; 30062 Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     colisao_cenario.l                           ; 30068 Compara com o mapa de alturas.
    jsr     ia_distancias.l                             ; 3006E Distancia ao quadrado ate cada jogador e escolha do alvo.
    jsr     script_com_caixa_salvando.l                 ; 30074 Salva a posicao base e cai em $BD66.
    jsr     sub_0ADB2.l                                 ; 3007A
    tst.b   d0                                          ; 30080
    beq.b   loc_30092                                   ; 30082
    cmpi.b  #$3,$22(a6)                                 ; 30084 estado
    bne.b   loc_30092                                   ; 3008A
    move.b  #$1,$25(a6)                                 ; 3008C
loc_30092:
    jmp     desenha_base_centro.l                       ; 30092
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 30098
    dc.w    $4E71,$4E71,$4E71,$4E71                     ; 300A8
loc_300B0:
    dc.w    $2900,$1900,$2100,$1100,$0D00,$1D00,$1500,$2500; 300B0
tabela_300C0:
    dc.l    sub_2181C
    dc.l    sub_21838
    dc.l    sub_229B2
loc_300CC:
    dc.w    $0000,$0000,$0180,$0000,$FE80,$0000,$0000,$0000; 300CC
    dc.w    $0000,$FE80,$0110,$FEF0,$FEF0,$FEF0,$0000,$0000; 300DC
    dc.w    $0000,$0180,$0110,$0110,$FEF0,$0110,$0000,$0000; 300EC
    dc.w    $0000,$0000,$0000,$0000,$0000,$0000,$0000,$0000; 300FC
tabela_de_estados_azul_b:
    dc.l    azul_b_estado_00
    dc.l    azul_b_estado_01
    dc.l    azul_b_estado_02
    dc.l    azul_b_estado_03
    dc.l    azul_b_estado_04
    dc.l    azul_b_estado_04
    dc.l    azul_b_estado_06
    dc.l    azul_b_estado_06
    dc.l    azul_b_estado_06
    dc.l    azul_b_estado_06
    dc.l    azul_b_estado_06
    dc.l    azul_b_estado_11
    dc.l    azul_b_estado_12
    dc.l    azul_b_estado_13
    dc.l    azul_b_estado_14
    dc.l    azul_b_estado_15
    dc.l    azul_b_estado_15
    dc.l    azul_b_estado_15
    dc.l    azul_b_estado_15
    dc.l    azul_b_estado_15
    dc.l    azul_b_estado_15
    dc.l    azul_b_estado_15
    dc.l    azul_b_estado_15
    dc.l    azul_b_estado_15
    dc.l    azul_b_estado_24
    dc.l    azul_b_estado_25
tabela_de_reacoes_azul_b:
    dc.l    azul_b_estado_26
    dc.l    azul_b_estado_26
    dc.l    azul_b_estado_26
    dc.l    azul_b_estado_26
    dc.l    azul_b_estado_26
    dc.l    azul_b_estado_26
    dc.l    azul_b_estado_32
tabela_de_alcance_dos_golpes_azul_b:
    dc.w    $0003,$045A,$0003,$045A,$0003,$045A,$0003,$045A; 30190
    dc.w    $0003,$045A,$0003,$045A,$0003,$045A         ; 301A0
tabela_de_golpes_azul_b:
    dc.l    azul_b_estado_40
    dc.l    azul_b_estado_40
    dc.l    azul_b_estado_40
    dc.l    azul_b_estado_40
    dc.l    azul_b_estado_40
    dc.l    azul_b_estado_40
    dc.l    azul_b_estado_40
    dc.w    $0000,$00FF,$0000,$0000                     ; 301C8
script_301D0:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $1E,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71     ; dur 30 dx -6 dy 0 quadro 625
    dc.w    $82E9,$06ED,$0000,$00FF,$0000,$0000         ; 301DE
script_301EA:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $06,$01,$00,$0A,$00,$0B,$EA,$02,$B9,$F5,$02,$65     ; dur 6 dx 10 dy 11 quadro 613
    dc.b    $06,$01,$00,$09,$00,$0C,$EB,$03,$B8,$F4,$02,$66     ; dur 6 dx 9 dy 12 quadro 614
    dc.b    $06,$01,$00,$06,$00,$02,$EE,$06,$C2,$FE,$02,$67     ; dur 6 dx 6 dy 2 quadro 615
    dc.b    $06,$01,$00,$07,$00,$03,$ED,$05,$C1,$FD,$02,$68     ; dur 6 dx 7 dy 3 quadro 616
    dc.w    $82E7,$F9EA,$82E7,$FBE9,$82E7,$FDF2,$82E7,$FDF2; 3021C
    dc.w    $0000,$00FF,$0000,$0000                     ; 3022C
script_30234:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $06,$01,$00,$07,$00,$03,$ED,$05,$C1,$FD,$02,$68     ; dur 6 dx 7 dy 3 quadro 616
    dc.b    $06,$01,$00,$06,$00,$02,$EE,$06,$C2,$FE,$02,$67     ; dur 6 dx 6 dy 2 quadro 615
    dc.b    $06,$01,$00,$09,$00,$0C,$EB,$03,$B8,$F4,$02,$66     ; dur 6 dx 9 dy 12 quadro 614
    dc.b    $06,$01,$00,$0A,$00,$0B,$EA,$02,$B9,$F5,$02,$65     ; dur 6 dx 10 dy 11 quadro 613
    dc.w    $82E7,$FDF2,$82E7,$FDF2,$82E7,$FBE9,$82E7,$F9EA; 30266
    dc.w    $0000,$00FF,$0000,$0000                     ; 30276
script_3027E:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $04,$01,$00,$0A,$00,$0B,$EA,$02,$B9,$F5,$02,$65     ; dur 4 dx 10 dy 11 quadro 613
    dc.b    $04,$01,$00,$09,$00,$0C,$EB,$03,$B8,$F4,$02,$66     ; dur 4 dx 9 dy 12 quadro 614
    dc.b    $04,$01,$00,$06,$00,$02,$EE,$06,$C2,$FE,$02,$67     ; dur 4 dx 6 dy 2 quadro 615
    dc.b    $04,$01,$00,$07,$00,$03,$ED,$05,$C1,$FD,$02,$68     ; dur 4 dx 7 dy 3 quadro 616
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 302B0
script_302BA:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $06,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$69     ; dur 6 dx -5 dy 0 quadro 617
    dc.b    $06,$01,$FF,$FA,$00,$05,$FA,$12,$BF,$FB,$02,$6A     ; dur 6 dx -6 dy 5 quadro 618
    dc.b    $06,$01,$00,$04,$00,$03,$F0,$08,$C1,$FD,$02,$6B     ; dur 6 dx 4 dy 3 quadro 619
    dc.b    $06,$01,$FF,$FC,$00,$03,$F8,$10,$C1,$FD,$02,$6C     ; dur 6 dx -4 dy 3 quadro 620
    dc.w    $82E8,$07F2,$82E8,$08EE,$82E8,$FEEF,$82E8,$06F0; 302EC
    dc.w    $0000,$00FF,$0000,$0000                     ; 302FC
script_30304:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $06,$01,$FF,$FC,$00,$03,$F8,$10,$C1,$FD,$02,$6C     ; dur 6 dx -4 dy 3 quadro 620
    dc.b    $06,$01,$00,$04,$00,$03,$F0,$08,$C1,$FD,$02,$6B     ; dur 6 dx 4 dy 3 quadro 619
    dc.b    $06,$01,$FF,$FA,$00,$05,$FA,$12,$BF,$FB,$02,$6A     ; dur 6 dx -6 dy 5 quadro 618
    dc.b    $06,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$69     ; dur 6 dx -5 dy 0 quadro 617
    dc.w    $82E8,$06F0,$82E8,$FEEF,$82E8,$08EE,$82E8,$07F2; 30336
    dc.w    $0000,$00FF,$0000,$0000                     ; 30346
script_3034E:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $04,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$69     ; dur 4 dx -5 dy 0 quadro 617
    dc.b    $04,$01,$FF,$FA,$00,$05,$FA,$12,$BF,$FB,$02,$6A     ; dur 4 dx -6 dy 5 quadro 618
    dc.b    $04,$01,$00,$04,$00,$03,$F0,$08,$C1,$FD,$02,$6B     ; dur 4 dx 4 dy 3 quadro 619
    dc.b    $04,$01,$FF,$FC,$00,$03,$F8,$10,$C1,$FD,$02,$6C     ; dur 4 dx -4 dy 3 quadro 620
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 30380
script_3038A:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $06,$01,$00,$02,$00,$00,$F2,$0A,$C4,$00,$02,$6D     ; dur 6 dx 2 dy 0 quadro 621
    dc.b    $06,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$6E     ; dur 6 dx -5 dy 0 quadro 622
    dc.b    $06,$01,$FF,$FE,$FF,$FE,$F6,$0E,$C6,$02,$02,$6F     ; dur 6 dx -2 dy -2 quadro 623
    dc.b    $06,$01,$FF,$FB,$FF,$FE,$F9,$11,$C6,$02,$02,$70     ; dur 6 dx -5 dy -2 quadro 624
    dc.w    $82E9,$FEED,$82E9,$05EB,$82E9,$02EF,$82E9,$05ED; 303BC
    dc.w    $0000,$00FF,$0000,$0000                     ; 303CC
script_303D4:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $04,$01,$00,$02,$00,$00,$F2,$0A,$C4,$00,$02,$6D     ; dur 4 dx 2 dy 0 quadro 621
    dc.b    $04,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$6E     ; dur 4 dx -5 dy 0 quadro 622
    dc.b    $04,$01,$FF,$FE,$FF,$FE,$F6,$0E,$C6,$02,$02,$6F     ; dur 4 dx -2 dy -2 quadro 623
    dc.b    $04,$01,$FF,$FB,$FF,$FE,$F9,$11,$C6,$02,$02,$70     ; dur 4 dx -5 dy -2 quadro 624
    dc.w    $82E9,$FEED,$82E9,$05EB,$82E9,$02EF,$82E9,$05ED; 30406
    dc.w    $0000,$00FF,$0000,$0000                     ; 30416
script_3041E:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $04,$01,$00,$02,$00,$00,$F2,$0A,$C4,$00,$02,$6D     ; dur 4 dx 2 dy 0 quadro 621
    dc.b    $04,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$6E     ; dur 4 dx -5 dy 0 quadro 622
    dc.b    $04,$01,$FF,$FE,$FF,$FE,$F6,$0E,$C6,$02,$02,$6F     ; dur 4 dx -2 dy -2 quadro 623
    dc.b    $04,$01,$FF,$FB,$FF,$FE,$F9,$11,$C6,$02,$02,$70     ; dur 4 dx -5 dy -2 quadro 624
    dc.w    $FFFF,$0508,$0005,$3060,$E8FE               ; 30450

azul_b_estado_33:
* script de 12 bytes por passo, 7 passos
    dc.w    7
    dc.b    $08,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71     ; dur 8 dx -6 dy 0 quadro 625
    dc.b    $08,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71     ; dur 8 dx -6 dy 0 quadro 625
    dc.b    $08,$01,$FF,$FC,$00,$00,$F8,$10,$C4,$00,$02,$75     ; dur 8 dx -4 dy 0 quadro 629
    dc.b    $10,$01,$FF,$FC,$00,$00,$F8,$10,$C4,$00,$02,$76     ; dur 16 dx -4 dy 0 quadro 630
    dc.b    $04,$01,$FF,$FE,$00,$00,$F6,$0E,$C4,$00,$02,$77     ; dur 4 dx -2 dy 0 quadro 631
    dc.b    $1A,$01,$FF,$FE,$00,$00,$F6,$0E,$C4,$00,$02,$77     ; dur 26 dx -2 dy 0 quadro 631
    dc.b    $02,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71     ; dur 2 dx -6 dy 0 quadro 625
    dc.w    $82E9,$06ED,$82E9,$06ED,$82E9,$03ED,$82E9,$03EC; 304B0
    dc.w    $82E9,$03EE,$82E9,$03EE,$82E9,$06ED,$0000,$00FF; 304C0
    dc.w    $0000,$0000                                 ; 304D0
script_304D4:
* script de 12 bytes por passo, 9 passos
    dc.w    9
    dc.b    $04,$01,$00,$3B,$FF,$E8,$C5,$C5,$18,$18,$02,$7F     ; dur 4 dx 59 dy -24 quadro 639
    dc.b    $02,$01,$00,$34,$FF,$DA,$CC,$CC,$26,$26,$02,$7E     ; dur 2 dx 52 dy -38 quadro 638
    dc.b    $02,$01,$00,$3B,$FF,$E8,$C5,$C5,$18,$18,$02,$7F     ; dur 2 dx 59 dy -24 quadro 639
    dc.b    $04,$01,$00,$4B,$FF,$FE,$B5,$B5,$02,$02,$02,$80     ; dur 4 dx 75 dy -2 quadro 640
    dc.b    $04,$01,$00,$4B,$FF,$FD,$B5,$B5,$03,$03,$02,$81     ; dur 4 dx 75 dy -3 quadro 641
    dc.b    $04,$01,$00,$4B,$FF,$FC,$B5,$B5,$04,$04,$02,$82     ; dur 4 dx 75 dy -4 quadro 642
    dc.b    $04,$01,$00,$4B,$FF,$FE,$B5,$B5,$02,$02,$02,$80     ; dur 4 dx 75 dy -2 quadro 640
    dc.b    $04,$01,$00,$4B,$FF,$FD,$B5,$B5,$03,$03,$02,$81     ; dur 4 dx 75 dy -3 quadro 641
    dc.b    $04,$01,$00,$4B,$FF,$FC,$B5,$B5,$04,$04,$02,$82     ; dur 4 dx 75 dy -4 quadro 642
    dc.w    $FFFF,$0504,$0000,$0034,$D0F0               ; 30542
script_3054C:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $FF,$01,$00,$00,$FF,$FC,$F4,$0C,$C8,$04,$02,$7C     ; dur 255 dx 0 dy -4 quadro 636
    dc.w    $82EA,$FDF8,$0000,$00FF,$0000,$0000         ; 3055A
script_30566:
* script de 12 bytes por passo, 5 passos
    dc.w    5
    dc.b    $04,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A     ; dur 4 dx 13 dy 0 quadro 634
    dc.b    $02,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A     ; dur 2 dx 13 dy 0 quadro 634
    dc.b    $3C,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A     ; dur 60 dx 13 dy 0 quadro 634
    dc.b    $3C,$01,$00,$02,$00,$00,$F2,$0A,$C4,$00,$02,$7B     ; dur 60 dx 2 dy 0 quadro 635
    dc.b    $02,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A     ; dur 2 dx 13 dy 0 quadro 634
    dc.w    $82EA,$F0EA,$82EA,$F0EA,$82EA,$F0EA,$82EA,$FBE7; 305A4
    dc.w    $82EA,$F0EA,$0000,$00FF,$0000,$0000         ; 305B4
script_305C0:
* script de 12 bytes por passo, 5 passos
    dc.w    5
    dc.b    $04,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A     ; dur 4 dx 13 dy 0 quadro 634
    dc.b    $02,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A     ; dur 2 dx 13 dy 0 quadro 634
    dc.b    $3C,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A     ; dur 60 dx 13 dy 0 quadro 634
    dc.b    $3C,$01,$00,$02,$00,$00,$F2,$0A,$C4,$00,$02,$7B     ; dur 60 dx 2 dy 0 quadro 635
    dc.b    $02,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A     ; dur 2 dx 13 dy 0 quadro 634
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 305FE
script_30608:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $1E,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71     ; dur 30 dx -6 dy 0 quadro 625
    dc.b    $04,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71     ; dur 4 dx -6 dy 0 quadro 625
    dc.b    $04,$01,$FF,$FC,$00,$00,$F8,$10,$C4,$00,$02,$78     ; dur 4 dx -4 dy 0 quadro 632
    dc.b    $04,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$79     ; dur 4 dx -6 dy 0 quadro 633
    dc.b    $08,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$79     ; dur 8 dx -6 dy 0 quadro 633
    dc.b    $0C,$01,$FF,$FC,$00,$00,$F8,$10,$C4,$00,$02,$78     ; dur 12 dx -4 dy 0 quadro 632
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 30652
script_3065C:
* script de 12 bytes por passo, 3 passos
    dc.w    3
    dc.b    $0A,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71     ; dur 10 dx -6 dy 0 quadro 625
    dc.b    $08,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D     ; dur 8 dx 5 dy 0 quadro 637
    dc.b    $08,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D     ; dur 8 dx 5 dy 0 quadro 637
    dc.w    $82E9,$06ED,$82EB,$F900,$82EC,$FD00,$0000,$00FF; 30682
    dc.w    $0000,$0000                                 ; 30692
script_30696:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $08,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D     ; dur 8 dx 5 dy 0 quadro 637
    dc.w    $FFFF,$4E71,$4E71                           ; 306A4

cria_objeto_306AA:
    moveq   #$79,d0                                     ; 306AA
    move.b  #$8,$f0(a6)                                 ; 306AC acoplado.energia
    bsr.b   sub_30704                                   ; 306B2
    move.b  #$20,$bf(a6)                                ; 306B4 acoplado.variante
    rts                                                 ; 306BA
    moveq   #$78,d0                                     ; 306BC
    move.b  #$10,$f0(a6)                                ; 306BE acoplado.energia
    bsr.b   sub_30704                                   ; 306C4
    move.b  #$21,$bf(a6)                                ; 306C6 acoplado.variante
    rts                                                 ; 306CC
    moveq   #$77,d0                                     ; 306CE
    move.b  #$10,$f0(a6)                                ; 306D0 acoplado.energia
    bsr.b   sub_30704                                   ; 306D6
    move.b  #$22,$bf(a6)                                ; 306D8 acoplado.variante
    rts                                                 ; 306DE
    moveq   #$7b,d0                                     ; 306E0
    move.b  #$10,$f0(a6)                                ; 306E2 acoplado.energia
    bsr.b   sub_30704                                   ; 306E8
    move.b  #$23,$bf(a6)                                ; 306EA acoplado.variante
    rts                                                 ; 306F0
    moveq   #$0,d0                                      ; 306F2
    move.b  #$18,$f0(a6)                                ; 306F4 acoplado.energia
    bsr.b   sub_30704                                   ; 306FA
    move.b  #$24,$bf(a6)                                ; 306FC acoplado.variante
    rts                                                 ; 30702

sub_30704:
    move.w  d0,-(a7)                                    ; 30704
    lea.l   dragao_azul_c(pc),a0                        ; 30706 dragao_azul_c
    move.l  a0,$2(a6)                                   ; 3070A manipulador
    lea.l   script_312AE(pc),a0                         ; 3070E script_312AE
    move.l  a0,$28(a6)                                  ; 30712 script
    move.w  #$f40c,$52(a6)                              ; 30716
    move.b  #$43,$b(a6)                                 ; 3071C paleta
    move.b  #$1,$24(a6)                                 ; 30722 duracao_do_passo
    move.b  #$20,$70(a6)                                ; 30728 energia
    move.b  #$10,$73(a6)                                ; 3072E golpes_que_da
    move.b  #$30,$72(a6)                                ; 30734 golpes_que_recebe
    jsr     aloca_paleta.l                              ; 3073A Procura ou carrega a paleta +$0B numa das linhas do hardware.
    jsr     sub_0C174.l                                 ; 30740
    move.w  (a7)+,d0                                    ; 30746
    jmp     monta_cavaleiro.l                           ; 30748

* Manipulador de objeto.
dragao_azul_c:
    tst.b   $ec9f.w                                     ; 3074E magia_em_curso
    beq.b   loc_3075A                                   ; 30752
    jmp     sub_0A8A0.l                                 ; 30754
loc_3075A:
    tst.b   $64(a6)                                     ; 3075A espera
    beq.b   loc_3077C                                   ; 3075E
    subq.b  #$1,$64(a6)                                 ; 30760 espera
    move.b  $58(a6),d0                                  ; 30764 colisao
    andi.b  #$c0,d0                                     ; 30768
    bne.b   loc_3077C                                   ; 3076C
    cmpi.b  #$8,$64(a6)                                 ; 3076E espera
    bcs.b   loc_3077C                                   ; 30774
    move.b  #$7,$64(a6)                                 ; 30776 espera
loc_3077C:
    bclr.b  #$2,$0.w(a6)                                ; 3077C flags
    beq.b   loc_30798                                   ; 30782
    jmp     sub_0CBD8.l                                 ; 30784
    bsr.w   sub_30EC8                                   ; 3078A
    move.b  $8b(a6),d0                                  ; 3078E acoplado.paleta
    jsr     monta_cavaleiro.l                           ; 30792 Mostra o cavaleiro sobre a montaria.
loc_30798:
    jsr     restaura_posicao.l                          ; 30798 Volta a posicao base antes do deslocamento do script.
    jsr     ia_sorteia_temperamento.l                   ; 3079E A cada 128 quadros troca +$3D.
    addq.w  #$1,$26(a6)                                 ; 307A4 temporizador
    bclr.b  #$7,$d(a6)                                  ; 307A8
    tst.b   $79(a6)                                     ; 307AE golpe_recebido
    beq.b   loc_307DA                                   ; 307B2
    tst.b   $7b(a6)                                     ; 307B4 vulnerabilidade
    bpl.b   loc_307C4                                   ; 307B8
    clr.b   $79(a6)                                     ; 307BA golpe_recebido
    clr.b   $7a(a6)                                     ; 307BE
    bra.b   loc_307DA                                   ; 307C2
loc_307C4:
    lea.l   tabela_de_reacoes_azul_c(pc),a0             ; 307C4 tabela_de_reacoes_azul_c
    moveq   #$0,d0                                      ; 307C8
    move.b  $79(a6),d0                                  ; 307CA golpe_recebido
    subq.w  #$1,d0                                      ; 307CE
    add.w   d0,d0                                       ; 307D0
    add.w   d0,d0                                       ; 307D2
    movea.l (a0,d0.w),a0                                ; 307D4
    jsr     (a0)                                        ; 307D8
loc_307DA:
    btst.b  #$3,$0.w(a6)                                ; 307DA flags
    bne.b   loc_3081E                                   ; 307E0
    cmpi.b  #$c,$22(a6)                                 ; 307E2 estado
    bne.b   loc_307EE                                   ; 307E8
    addq.w  #$8,$26(a6)                                 ; 307EA temporizador
loc_307EE:
    cmpi.b  #$d,$22(a6)                                 ; 307EE estado
    beq.b   loc_3081A                                   ; 307F4
    cmpi.b  #$e,$22(a6)                                 ; 307F6 estado
    beq.b   loc_3081E                                   ; 307FC
    cmpi.w  #$1500,$54(a6)                              ; 307FE altura_do_chao
    bcs.b   loc_3081E                                   ; 30804
    cmpi.w  #$1400,$18(a6)                              ; 30806 y
    bcs.b   loc_3081E                                   ; 3080C
    subq.w  #$1,$ed5a.w                                 ; 3080E inimigos_vivos
    moveq   #$2,d1                                      ; 30812
    jsr     ia_perde_registro.l                         ; 30814 Libera o registro e conta a derrota.
loc_3081A:
    bsr.w   sub_3110A                                   ; 3081A
loc_3081E:
    moveq   #$0,d6                                      ; 3081E
    moveq   #$0,d7                                      ; 30820
    movea.w $38(a6),a4                                  ; 30822 registro_de_ia
    lea.l   tabela_de_estados_azul_c(pc),a0             ; 30826 tabela_de_estados_azul_c
    moveq   #$0,d0                                      ; 3082A
    move.b  $22(a6),d0                                  ; 3082C estado
    add.w   d0,d0                                       ; 30830
    add.w   d0,d0                                       ; 30832
    movea.l (a0,d0.w),a0                                ; 30834
    jmp     (a0)                                        ; 30838
loc_3083A:
    move.b  #$0,$22(a6)                                 ; 3083A estado
    lea.l   script_312AE(pc),a0                         ; 30840 script_312AE
    move.l  a0,$28(a6)                                  ; 30844 script
    clr.b   $23(a6)                                     ; 30848 passo_do_script
    move.b  #$1,$24(a6)                                 ; 3084C duracao_do_passo
    moveq   #$0,d0                                      ; 30852
    move.w  d0,$40(a6)                                  ; 30854 vel_x
    move.w  d0,$44(a6)                                  ; 30858 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 3085C vel_z
    move.w  d0,$4a(a6)                                  ; 30860 alvo_vel_z

azul_c_estado_00:
    tst.w   $74(a6)                                     ; 30864 parametro_de_aparicao
    beq.b   loc_30890                                   ; 30868
    cmpi.w  #$1000,$74(a6)                              ; 3086A parametro_de_aparicao
    bcs.b   loc_30884                                   ; 30870
    move.w  $74(a6),d0                                  ; 30872 parametro_de_aparicao
    andi.w  #$f,d0                                      ; 30876
    cmp.w   $ed5a.w,d0                                  ; 3087A inimigos_vivos
    bcc.b   loc_3088C                                   ; 3087E
    bra.w   loc_31126                                   ; 30880
loc_30884:
    subq.w  #$1,$74(a6)                                 ; 30884 parametro_de_aparicao
    bra.w   loc_31126                                   ; 30888
loc_3088C:
    clr.w   $74(a6)                                     ; 3088C parametro_de_aparicao
loc_30890:
    bsr.w   azul_c_estado_25                            ; 30890
    tst.w   d3                                          ; 30894
    bpl.w   loc_30E36                                   ; 30896
    tst.b   $1(a4)                                      ; 3089A
    beq.w   loc_31126                                   ; 3089E
loc_308A2:
    move.b  #$1,$22(a6)                                 ; 308A2 estado
    clr.b   $23(a6)                                     ; 308A8 passo_do_script
    move.b  #$1,$24(a6)                                 ; 308AC duracao_do_passo
    moveq   #$20,d0                                     ; 308B2
    move.w  d0,$42(a6)                                  ; 308B4 acel_x
    move.w  d0,$48(a6)                                  ; 308B8 acel_z

azul_c_estado_01:
    bsr.w   azul_c_estado_25                            ; 308BC
    tst.w   d3                                          ; 308C0
    bpl.w   loc_30E36                                   ; 308C2
    cmpi.b  #$1,$24(a6)                                 ; 308C6 duracao_do_passo
    bne.w   loc_31126                                   ; 308CC
    tst.b   $1(a4)                                      ; 308D0
    beq.w   loc_3083A                                   ; 308D4
    move.b  $8(a6),d0                                   ; 308D8 numero_do_slot
    lea.l   $c000.w,a5                                  ; 308DC objetos
    move.w  #$ffc0,d7                                   ; 308E0
    cmp.b   $ed5c.w,d0                                  ; 308E4 vaga_p1_esquerda
    beq.w   loc_3099C                                   ; 308E8
    move.w  #$40,d7                                     ; 308EC
    cmp.b   $ed5d.w,d0                                  ; 308F0 vaga_p1_direita
    beq.w   loc_3099C                                   ; 308F4
    lea.l   $c200.w,a5                                  ; 308F8 objeto_jogador2
    move.w  #$ffc0,d7                                   ; 308FC
    cmp.b   $ed5e.w,d0                                  ; 30900 vaga_p2_esquerda
    beq.w   loc_3099C                                   ; 30904
    move.w  #$40,d7                                     ; 30908
    cmp.b   $ed5f.w,d0                                  ; 3090C vaga_p2_direita
    beq.w   loc_3099C                                   ; 30910
    moveq   #$0,d7                                      ; 30914
    move.w  #$2,d0                                      ; 30916
    move.w  #$6,d3                                      ; 3091A
    lea.l   $ed5c.w,a0                                  ; 3091E vaga_p1_esquerda
    lea.l   $c200.w,a3                                  ; 30922 objeto_jogador2
    lea.l   $c000.w,a5                                  ; 30926 objetos
    cmpi.b  #$2,$1(a4)                                  ; 3092A
    beq.b   loc_30946                                   ; 30930
    move.w  #$6,d0                                      ; 30932
    move.w  #$2,d3                                      ; 30936
    lea.l   $ed5e.w,a0                                  ; 3093A vaga_p2_esquerda
    lea.l   $c000.w,a3                                  ; 3093E objetos
    lea.l   $c200.w,a5                                  ; 30942 objeto_jogador2
loc_30946:
    tst.w   (a4,d0.w)                                   ; 30946
    bmi.b   loc_30954                                   ; 3094A
    tst.b   (a0)+                                       ; 3094C
    beq.b   loc_3099C                                   ; 3094E
    tst.b   (a0)+                                       ; 30950
    beq.b   loc_3099C                                   ; 30952
loc_30954:
    movea.l a3,a5                                       ; 30954
    move.w  $2c(a5),d1                                  ; 30956
    sub.w   $2c(a6),d1                                  ; 3095A x_base
    move.w  $30(a5),d2                                  ; 3095E
    sub.w   $30(a6),d2                                  ; 30962 z_base
    move.l  (a4,d3.w),d0                                ; 30966
    lea.l   loc_31186(pc),a1                            ; 3096A
    moveq   #$0,d3                                      ; 3096E
    move.b  $3d(a6),d3                                  ; 30970 temperamento
    add.w   d3,d3                                       ; 30974
    add.b   $8(a6),d3                                   ; 30976 numero_do_slot
    andi.w  #$e,d3                                      ; 3097A
    move.w  (a1,d3.w),d3                                ; 3097E
    sub.l   d0,d3                                       ; 30982
    bcs.b   loc_309F0                                   ; 30984
    neg.w   d1                                          ; 30986
    neg.w   d2                                          ; 30988
    cmpi.w  #$200,d3                                    ; 3098A
    bcc.b   loc_309F0                                   ; 3098E
    clr.w   $44(a6)                                     ; 30990 alvo_vel_x
    clr.w   $4a(a6)                                     ; 30994 alvo_vel_z
    bra.w   loc_30A90                                   ; 30998
loc_3099C:
    move.w  $2c(a5),d1                                  ; 3099C
    add.w   d7,d1                                       ; 309A0
    sub.w   $2c(a6),d1                                  ; 309A2 x_base
    move.w  $30(a5),d2                                  ; 309A6
    sub.w   $30(a6),d2                                  ; 309AA z_base
    move.w  d2,d3                                       ; 309AE
    bpl.b   loc_309B4                                   ; 309B0
    neg.w   d3                                          ; 309B2
loc_309B4:
    cmpi.w  #$3,d3                                      ; 309B4
    bcc.b   loc_309F0                                   ; 309B8
    tst.w   d7                                          ; 309BA
    beq.b   loc_309F0                                   ; 309BC
    bpl.b   loc_309C6                                   ; 309BE
    move.w  d1,d3                                       ; 309C0
    bmi.b   loc_309F0                                   ; 309C2
    bra.b   loc_309CC                                   ; 309C4
loc_309C6:
    move.w  d1,d3                                       ; 309C6
    bpl.b   loc_309F0                                   ; 309C8
    neg.w   d3                                          ; 309CA
loc_309CC:
    cmpi.w  #$50,d3                                     ; 309CC
    bcs.b   loc_309F0                                   ; 309D0
    tst.b   $64(a6)                                     ; 309D2 espera
    bne.b   loc_309F0                                   ; 309D6
    move.w  $ed32.w,d4                                  ; 309D8 camera_x
    addi.w  #$a0,d4                                     ; 309DC
    sub.w   $2c(a6),d4                                  ; 309E0 x_base
    bpl.b   loc_309E8                                   ; 309E4
    neg.w   d4                                          ; 309E6
loc_309E8:
    cmpi.w  #$80,d4                                     ; 309E8
    bcs.w   loc_30B6C                                   ; 309EC
loc_309F0:
    moveq   #$0,d6                                      ; 309F0
    tst.w   d7                                          ; 309F2
    bmi.b   loc_309FC                                   ; 309F4
    bne.b   loc_30A08                                   ; 309F6
    tst.w   d1                                          ; 309F8
    bpl.b   loc_30A08                                   ; 309FA
loc_309FC:
    bsr.b   sub_30A18                                   ; 309FC
    tst.w   d0                                          ; 309FE
    bmi.w   loc_30B56                                   ; 30A00
    bra.w   loc_30A90                                   ; 30A04
loc_30A08:
    neg.w   d1                                          ; 30A08
    bsr.b   sub_30A18                                   ; 30A0A
    tst.w   d0                                          ; 30A0C
    bmi.w   loc_30B56                                   ; 30A0E
    neg.w   $44(a6)                                     ; 30A12 alvo_vel_x
    bra.b   loc_30A90                                   ; 30A16

sub_30A18:
    tst.w   d1                                          ; 30A18
    bpl.b   sub_30A5E                                   ; 30A1A
    tst.b   $64(a6)                                     ; 30A1C espera
    beq.b   loc_30A2C                                   ; 30A20
    bsr.w   sub_30A5E                                   ; 30A22
    neg.w   $44(a6)                                     ; 30A26 alvo_vel_x
    rts                                                 ; 30A2A
loc_30A2C:
    neg.w   d1                                          ; 30A2C
    cmpi.w  #$10,d1                                     ; 30A2E
    bcc.b   loc_30A3E                                   ; 30A32
    tst.w   d2                                          ; 30A34
    beq.b   sub_30A5E                                   ; 30A36
    bset.b  #$1,d6                                      ; 30A38
    bra.b   loc_30A62                                   ; 30A3C
loc_30A3E:
    bset.b  #$1,d6                                      ; 30A3E
    move.w  d2,d3                                       ; 30A42
    bpl.b   loc_30A48                                   ; 30A44
    neg.w   d3                                          ; 30A46
loc_30A48:
    cmpi.w  #$10,d3                                     ; 30A48
    bcs.b   loc_30A5A                                   ; 30A4C
    tst.b   d7                                          ; 30A4E
    beq.b   loc_30A72                                   ; 30A50
    cmpi.w  #$50,d1                                     ; 30A52
    bcc.b   loc_30A8C                                   ; 30A56
    bra.b   loc_30A72                                   ; 30A58
loc_30A5A:
    neg.w   d2                                          ; 30A5A
    bra.b   loc_30A66                                   ; 30A5C

sub_30A5E:
    bset.b  #$0,d6                                      ; 30A5E
loc_30A62:
    tst.w   d2                                          ; 30A62
    beq.b   loc_30A72                                   ; 30A64
loc_30A66:
    bpl.b   loc_30A6E                                   ; 30A66
    bset.b  #$2,d6                                      ; 30A68
    bra.b   loc_30A72                                   ; 30A6C
loc_30A6E:
    bset.b  #$3,d6                                      ; 30A6E
loc_30A72:
    lea.l   loc_311AA(pc),a0                            ; 30A72
    andi.w  #$f,d6                                      ; 30A76
    add.w   d6,d6                                       ; 30A7A
    add.w   d6,d6                                       ; 30A7C
    adda.w  d6,a0                                       ; 30A7E
    move.w  (a0)+,$44(a6)                               ; 30A80 alvo_vel_x
    move.w  (a0)+,$4a(a6)                               ; 30A84 alvo_vel_z
    moveq   #$0,d0                                      ; 30A88
    rts                                                 ; 30A8A
loc_30A8C:
    moveq   #-$1,d0                                     ; 30A8C
    rts                                                 ; 30A8E
loc_30A90:
    move.b  $58(a6),d0                                  ; 30A90 colisao
    andi.w  #$c0,d0                                     ; 30A94
    beq.b   loc_30AB4                                   ; 30A98
    move.w  $40(a6),d1                                  ; 30A9A vel_x
    btst.b  #$6,d0                                      ; 30A9E
    bne.b   loc_30AA6                                   ; 30AA2
    neg.w   d1                                          ; 30AA4
loc_30AA6:
    tst.w   d1                                          ; 30AA6
    bmi.b   loc_30AB4                                   ; 30AA8
    cmpi.w  #$41,$66(a6)                                ; 30AAA altura_do_degrau
    bcs.w   loc_30C7A                                   ; 30AB0
loc_30AB4:
    moveq   #$0,d1                                      ; 30AB4
    move.w  $2c(a5),d0                                  ; 30AB6
    sub.w   $2c(a6),d0                                  ; 30ABA x_base
    beq.b   loc_30AE2                                   ; 30ABE
    tst.w   d0                                          ; 30AC0
    bpl.b   loc_30AD4                                   ; 30AC2
    bset.b  #$7,$c(a6)                                  ; 30AC4 direcao(b7)/costas(b4)
    tst.w   $44(a6)                                     ; 30ACA alvo_vel_x
    bmi.b   loc_30AE2                                   ; 30ACE
    moveq   #$1,d1                                      ; 30AD0
    bra.b   loc_30AE2                                   ; 30AD2
loc_30AD4:
    bclr.b  #$7,$c(a6)                                  ; 30AD4 direcao(b7)/costas(b4)
    tst.w   $44(a6)                                     ; 30ADA alvo_vel_x
    bpl.b   loc_30AE2                                   ; 30ADE
    moveq   #$1,d1                                      ; 30AE0
loc_30AE2:
    bset.b  #$4,$c(a6)                                  ; 30AE2 direcao(b7)/costas(b4)
    move.w  $30(a5),d0                                  ; 30AE8
    addq.w  #$4,d0                                      ; 30AEC
    sub.w   $30(a6),d0                                  ; 30AEE z_base
    bpl.b   loc_30AFA                                   ; 30AF2
    bclr.b  #$4,$c(a6)                                  ; 30AF4 direcao(b7)/costas(b4)
loc_30AFA:
    btst.b  #$4,$c(a6)                                  ; 30AFA direcao(b7)/costas(b4)
    beq.b   loc_30B16                                   ; 30B00
    lea.l   script_312C8(pc),a0                         ; 30B02 script_312C8
    tst.w   $4a(a6)                                     ; 30B06 alvo_vel_z
    bmi.b   loc_30B10                                   ; 30B0A
    tst.w   d1                                          ; 30B0C
    beq.b   loc_30B28                                   ; 30B0E
loc_30B10:
    lea.l   script_31312(pc),a0                         ; 30B10 script_31312
    bra.b   loc_30B28                                   ; 30B14
loc_30B16:
    lea.l   script_31398(pc),a0                         ; 30B16 script_31398
    tst.w   $4a(a6)                                     ; 30B1A alvo_vel_z
    bpl.b   loc_30B24                                   ; 30B1E
    tst.w   d1                                          ; 30B20
    beq.b   loc_30B28                                   ; 30B22
loc_30B24:
    lea.l   script_313E2(pc),a0                         ; 30B24 script_313E2
loc_30B28:
    cmp.b   $25(a6),d1                                  ; 30B28
    beq.b   loc_30B36                                   ; 30B2C
    neg.b   $23(a6)                                     ; 30B2E passo_do_script
    addq.b  #$3,$23(a6)                                 ; 30B32 passo_do_script
loc_30B36:
    move.b  d1,$25(a6)                                  ; 30B36
    move.l  a0,$28(a6)                                  ; 30B3A script
    tst.w   $44(a6)                                     ; 30B3E alvo_vel_x
    bne.w   loc_31126                                   ; 30B42
    tst.w   $4a(a6)                                     ; 30B46 alvo_vel_z
    bne.w   loc_31126                                   ; 30B4A
    addq.b  #$1,$24(a6)                                 ; 30B4E duracao_do_passo
    bra.w   loc_31126                                   ; 30B52
loc_30B56:
    clr.b   $3c(a6)                                     ; 30B56
    move.w  #$20,d0                                     ; 30B5A
    neg.w   d7                                          ; 30B5E
    move.w  #$300,$44(a6)                               ; 30B60 alvo_vel_x
    lea.l   script_31468(pc),a0                         ; 30B66 script_31468
    bra.b   loc_30B80                                   ; 30B6A
loc_30B6C:
    move.b  #$1,$3c(a6)                                 ; 30B6C
    move.w  #$ffa0,d0                                   ; 30B72
    move.w  #$400,$44(a6)                               ; 30B76 alvo_vel_x
    lea.l   script_314B2(pc),a0                         ; 30B7C script_314B2
loc_30B80:
    move.l  a0,$28(a6)                                  ; 30B80 script
    bclr.b  #$7,$c(a6)                                  ; 30B84 direcao(b7)/costas(b4)
    move.w  #$80,$42(a6)                                ; 30B8A acel_x
    tst.w   d7                                          ; 30B90
    bmi.b   loc_30BA0                                   ; 30B92
    bset.b  #$7,$c(a6)                                  ; 30B94 direcao(b7)/costas(b4)
    neg.w   $44(a6)                                     ; 30B9A alvo_vel_x
    neg.w   d0                                          ; 30B9E
loc_30BA0:
    add.w   $2c(a5),d0                                  ; 30BA0
    move.w  d0,$3a(a6)                                  ; 30BA4
    move.b  #$2,$22(a6)                                 ; 30BA8 estado
    moveq   #$0,d0                                      ; 30BAE
    move.w  d0,$46(a6)                                  ; 30BB0 vel_z
    move.w  d0,$4a(a6)                                  ; 30BB4 alvo_vel_z
    move.b  d0,$23(a6)                                  ; 30BB8 passo_do_script
    move.b  #$1,$24(a6)                                 ; 30BBC duracao_do_passo

azul_c_estado_02:
    move.w  $3a(a6),d0                                  ; 30BC2
    sub.w   $2c(a6),d0                                  ; 30BC6 x_base
    tst.w   $44(a6)                                     ; 30BCA alvo_vel_x
    bmi.b   loc_30BD6                                   ; 30BCE
    tst.w   d0                                          ; 30BD0
    bpl.b   loc_30BDA                                   ; 30BD2
    bra.b   loc_30BFA                                   ; 30BD4
loc_30BD6:
    tst.w   d0                                          ; 30BD6
    bpl.b   loc_30BFA                                   ; 30BD8
loc_30BDA:
    move.b  $58(a6),d0                                  ; 30BDA colisao
    andi.w  #$c0,d0                                     ; 30BDE
    beq.w   loc_31126                                   ; 30BE2
    cmpi.w  #$41,$66(a6)                                ; 30BE6 altura_do_degrau
    bcs.w   loc_30C7A                                   ; 30BEC
    move.b  #$1e,$64(a6)                                ; 30BF0 espera
    bra.w   loc_308A2                                   ; 30BF6
loc_30BFA:
    tst.b   $3c(a6)                                     ; 30BFA
    bne.b   loc_30C04                                   ; 30BFE
    bra.w   loc_308A2                                   ; 30C00
loc_30C04:
    move.b  #$3,$22(a6)                                 ; 30C04 estado
    move.w  #$fd00,$4c(a6)                              ; 30C0A vel_y
    clr.b   $23(a6)                                     ; 30C10 passo_do_script
    move.b  #$1,$24(a6)                                 ; 30C14 duracao_do_passo
    lea.l   script_3162A(pc),a0                         ; 30C1A script_3162A
    move.l  a0,$28(a6)                                  ; 30C1E script
    bclr.b  #$4,$58(a6)                                 ; 30C22 colisao
    clr.b   $25(a6)                                     ; 30C28

azul_c_estado_03:
    btst.b  #$4,$58(a6)                                 ; 30C2C colisao
    bne.b   loc_30C5C                                   ; 30C32
    tst.b   $25(a6)                                     ; 30C34
    bne.b   loc_30C54                                   ; 30C38
    move.b  $58(a6),d0                                  ; 30C3A colisao
    andi.w  #$c0,d0                                     ; 30C3E
    bne.b   loc_30C54                                   ; 30C42
    moveq   #$1,d5                                      ; 30C44
    move.l  a5,-(a7)                                    ; 30C46
    moveq   #$0,d0                                      ; 30C48
    movea.l (a7)+,a5                                    ; 30C4A
    tst.b   d0                                          ; 30C4C
    beq.w   loc_31126                                   ; 30C4E
    bra.b   loc_30C5C                                   ; 30C52
loc_30C54:
    clr.w   $40(a6)                                     ; 30C54 vel_x
    clr.w   $44(a6)                                     ; 30C58 alvo_vel_x
loc_30C5C:
    move.b  #$80,d6                                     ; 30C5C
    moveq   #$0,d7                                      ; 30C60
    tst.w   $44(a6)                                     ; 30C62 alvo_vel_x
    bmi.w   loc_308A2                                   ; 30C66
    move.b  #$40,d6                                     ; 30C6A
    bra.w   loc_308A2                                   ; 30C6E
    move.b  #$5,$22(a6)                                 ; 30C72 estado
    bra.b   loc_30C80                                   ; 30C78
loc_30C7A:
    move.b  #$4,$22(a6)                                 ; 30C7A estado
loc_30C80:
    lea.l   script_31644(pc),a0                         ; 30C80 script_31644
    move.l  a0,$28(a6)                                  ; 30C84 script
    move.b  #$7,$24(a6)                                 ; 30C88 duracao_do_passo
    moveq   #$0,d0                                      ; 30C8E
    move.b  d0,$23(a6)                                  ; 30C90 passo_do_script
    move.w  d0,$40(a6)                                  ; 30C94 vel_x
    move.w  d0,$42(a6)                                  ; 30C98 acel_x
    move.w  d0,$44(a6)                                  ; 30C9C alvo_vel_x
    move.w  d0,$46(a6)                                  ; 30CA0 vel_z
    move.w  d0,$4a(a6)                                  ; 30CA4 alvo_vel_z
    move.w  #$10,$42(a6)                                ; 30CA8 acel_x
    bclr.b  #$4,$58(a6)                                 ; 30CAE colisao

azul_c_estado_04:
    cmpi.b  #$1,$23(a6)                                 ; 30CB4 passo_do_script
    bcs.w   loc_31126                                   ; 30CBA
    bne.b   loc_30CE4                                   ; 30CBE
    cmpi.b  #$1,$24(a6)                                 ; 30CC0 duracao_do_passo
    bne.w   loc_31126                                   ; 30CC6
    move.w  #$fa00,d0                                   ; 30CCA
    cmpi.b  #$4,$22(a6)                                 ; 30CCE estado
    beq.b   loc_30CDA                                   ; 30CD4
    move.w  #$f800,d0                                   ; 30CD6
loc_30CDA:
    move.w  d0,$4c(a6)                                  ; 30CDA vel_y
    bclr.b  #$4,$58(a6)                                 ; 30CDE colisao
loc_30CE4:
    btst.b  #$4,$58(a6)                                 ; 30CE4 colisao
    bne.b   loc_30D1A                                   ; 30CEA
    move.b  #$ff,$24(a6)                                ; 30CEC duracao_do_passo
    move.b  #$2,$23(a6)                                 ; 30CF2 passo_do_script
    tst.b   $4c(a6)                                     ; 30CF8 vel_y
    bmi.b   loc_30D04                                   ; 30CFC
    move.b  #$3,$23(a6)                                 ; 30CFE passo_do_script
loc_30D04:
    move.w  #$ff00,d1                                   ; 30D04
    btst.b  #$7,$c(a6)                                  ; 30D08 direcao(b7)/costas(b4)
    bne.b   loc_30D12                                   ; 30D0E
    neg.w   d1                                          ; 30D10
loc_30D12:
    move.w  d1,$44(a6)                                  ; 30D12 alvo_vel_x
    bra.w   loc_31126                                   ; 30D16
loc_30D1A:
    cmpi.b  #$4,$23(a6)                                 ; 30D1A passo_do_script
    beq.b   loc_30D4A                                   ; 30D20
    move.b  #$4,$22(a6)                                 ; 30D22 estado
    lea.l   script_31644(pc),a0                         ; 30D28 script_31644
    move.l  a0,$28(a6)                                  ; 30D2C script
    move.b  #$4,$23(a6)                                 ; 30D30 passo_do_script
    move.b  #$7,$24(a6)                                 ; 30D36 duracao_do_passo
    moveq   #$0,d0                                      ; 30D3C
    move.w  d0,$40(a6)                                  ; 30D3E vel_x
    move.w  d0,$42(a6)                                  ; 30D42 acel_x
    move.w  d0,$44(a6)                                  ; 30D46 alvo_vel_x
loc_30D4A:
    cmpi.b  #$1,$24(a6)                                 ; 30D4A duracao_do_passo
    beq.w   loc_3083A                                   ; 30D50
    bra.w   loc_31126                                   ; 30D54
loc_30D58:
    move.b  #$18,$22(a6)                                ; 30D58 estado
    lea.l   script_3169E(pc),a0                         ; 30D5E script_3169E
    move.l  a0,$28(a6)                                  ; 30D62 script
    move.b  #$7,$24(a6)                                 ; 30D66 duracao_do_passo
    moveq   #$0,d0                                      ; 30D6C
    move.b  d0,$23(a6)                                  ; 30D6E passo_do_script
    move.w  d0,$40(a6)                                  ; 30D72 vel_x
    move.w  d0,$42(a6)                                  ; 30D76 acel_x
    move.w  d0,$44(a6)                                  ; 30D7A alvo_vel_x
    move.w  d0,$46(a6)                                  ; 30D7E vel_z
    move.w  d0,$4a(a6)                                  ; 30D82 alvo_vel_z
    move.w  #$10,$42(a6)                                ; 30D86 acel_x
    bclr.b  #$4,$58(a6)                                 ; 30D8C colisao

azul_c_estado_24:
    cmpi.b  #$1,$23(a6)                                 ; 30D92 passo_do_script
    bcs.w   loc_31126                                   ; 30D98
    bne.b   loc_30DB4                                   ; 30D9C
    cmpi.b  #$1,$24(a6)                                 ; 30D9E duracao_do_passo
    bne.w   loc_31126                                   ; 30DA4
    move.w  #$fa00,$4c(a6)                              ; 30DA8 vel_y
    bclr.b  #$4,$58(a6)                                 ; 30DAE colisao
loc_30DB4:
    btst.b  #$4,$58(a6)                                 ; 30DB4 colisao
    bne.b   loc_30DEA                                   ; 30DBA
    move.b  #$ff,$24(a6)                                ; 30DBC duracao_do_passo
    move.b  #$2,$23(a6)                                 ; 30DC2 passo_do_script
    tst.b   $4c(a6)                                     ; 30DC8 vel_y
    bmi.b   loc_30DD4                                   ; 30DCC
    move.b  #$3,$23(a6)                                 ; 30DCE passo_do_script
loc_30DD4:
    move.w  #$ff00,d1                                   ; 30DD4
    btst.b  #$7,$c(a6)                                  ; 30DD8 direcao(b7)/costas(b4)
    bne.b   loc_30DE2                                   ; 30DDE
    neg.w   d1                                          ; 30DE0
loc_30DE2:
    move.w  d1,$44(a6)                                  ; 30DE2 alvo_vel_x
    bra.w   loc_31126                                   ; 30DE6
loc_30DEA:
    cmpi.b  #$4,$23(a6)                                 ; 30DEA passo_do_script
    beq.b   loc_30E0C                                   ; 30DF0
    move.b  #$4,$23(a6)                                 ; 30DF2 passo_do_script
    move.b  #$7,$24(a6)                                 ; 30DF8 duracao_do_passo
    moveq   #$0,d0                                      ; 30DFE
    move.w  d0,$40(a6)                                  ; 30E00 vel_x
    move.w  d0,$42(a6)                                  ; 30E04 acel_x
    move.w  d0,$44(a6)                                  ; 30E08 alvo_vel_x
loc_30E0C:
    cmpi.b  #$1,$24(a6)                                 ; 30E0C duracao_do_passo
    beq.w   loc_31042                                   ; 30E12
    bra.w   loc_31126                                   ; 30E16

azul_c_estado_25:
    move.w  $ec2a.w,d0                                  ; 30E1A contador_de_quadros
    andi.w  #$7,d0                                      ; 30E1E
    cmp.b   $f(a6),d0                                   ; 30E22 fase_de_decisao
    beq.b   loc_30E2C                                   ; 30E26
    moveq   #-$1,d3                                     ; 30E28
    rts                                                 ; 30E2A
loc_30E2C:
    lea.l   tabela_de_alcance_dos_golpes_azul_c(pc),a1  ; 30E2C tabela_de_alcance_dos_golpes_azul_c
    jmp     ia_escolhe_ataque.l                         ; 30E30
loc_30E36:
    lea.l   tabela_de_golpes_azul_c(pc),a0              ; 30E36 tabela_de_golpes_azul_c
    add.w   d3,d3                                       ; 30E3A
    add.w   d3,d3                                       ; 30E3C
    movea.l (a0,d3.w),a0                                ; 30E3E
    jmp     (a0)                                        ; 30E42

azul_c_estado_40:
    move.b  #$f,$22(a6)                                 ; 30E44 estado
    lea.l   azul_c_estado_33(pc),a0                     ; 30E4A script_31538
    move.l  a0,$28(a6)                                  ; 30E4E script
    move.b  #$1,$24(a6)                                 ; 30E52 duracao_do_passo
    moveq   #$0,d0                                      ; 30E58
    move.b  d0,$23(a6)                                  ; 30E5A passo_do_script
    move.w  d0,$40(a6)                                  ; 30E5E vel_x
    move.w  d0,$42(a6)                                  ; 30E62 acel_x
    move.w  d0,$44(a6)                                  ; 30E66 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 30E6A vel_z
    move.w  d0,$48(a6)                                  ; 30E6E acel_z
    move.w  d0,$4a(a6)                                  ; 30E72 alvo_vel_z

azul_c_estado_15:
    tst.b   $23(a6)                                     ; 30E76 passo_do_script
    bne.b   loc_30E98                                   ; 30E7A
    cmpi.b  #$2,$24(a6)                                 ; 30E7C duracao_do_passo
    bcs.w   loc_31126                                   ; 30E82
    beq.w   loc_3083A                                   ; 30E86
    bsr.w   azul_c_estado_25                            ; 30E8A
    tst.w   d3                                          ; 30E8E
    bpl.w   loc_30E36                                   ; 30E90
    bra.w   loc_31126                                   ; 30E94
loc_30E98:
    cmpi.b  #$3,$23(a6)                                 ; 30E98 passo_do_script
    bne.w   loc_31126                                   ; 30E9E
    cmpi.b  #$1,$24(a6)                                 ; 30EA2 duracao_do_passo
    bne.w   loc_31126                                   ; 30EA8
    move.l  a6,-(a7)                                    ; 30EAC
    jsr     sub_0C18E.l                                 ; 30EAE
    bcc.b   loc_30EC2                                   ; 30EB4
    subq.w  #$1,$ed5a.w                                 ; 30EB6 inimigos_vivos
    movea.l (a7),a5                                     ; 30EBA
    jsr     sub_2ECA8.l                                 ; 30EBC
loc_30EC2:
    movea.l (a7)+,a6                                    ; 30EC2
    bra.w   loc_31126                                   ; 30EC4

sub_30EC8:
    move.b  #$b,$22(a6)                                 ; 30EC8 estado
    lea.l   script_3173A(pc),a0                         ; 30ECE script_3173A
    clr.b   $79(a6)                                     ; 30ED2 golpe_recebido
    move.l  a0,$28(a6)                                  ; 30ED6 script
    clr.b   $23(a6)                                     ; 30EDA passo_do_script
    move.b  #$1,$24(a6)                                 ; 30EDE duracao_do_passo
    moveq   #$0,d0                                      ; 30EE4
    move.b  d0,$7b(a6)                                  ; 30EE6 vulnerabilidade
    move.w  d0,$40(a6)                                  ; 30EEA vel_x
    move.w  d0,$44(a6)                                  ; 30EEE alvo_vel_x
    move.w  d0,$46(a6)                                  ; 30EF2 vel_z
    move.w  d0,$4a(a6)                                  ; 30EF6 alvo_vel_z
    bra.b   sub_30F12                                   ; 30EFA

azul_c_estado_11:
    tst.b   $23(a6)                                     ; 30EFC passo_do_script
    bne.w   loc_31126                                   ; 30F00
    cmpi.b  #$2,$24(a6)                                 ; 30F04 duracao_do_passo
    bne.w   loc_31126                                   ; 30F0A
    bra.w   loc_3083A                                   ; 30F0E

sub_30F12:
    lea.l   $e500.w,a0                                  ; 30F12 montarias_livres
    moveq   #$f,d0                                      ; 30F16
    move.b  $8(a6),d1                                   ; 30F18 numero_do_slot
loc_30F1C:
    cmp.b   (a0),d1                                     ; 30F1C
    beq.b   loc_30F2A                                   ; 30F1E
    addq.l  #$2,a0                                      ; 30F20
    dbra    d0,loc_30F1C                                ; 30F22
    bra.w   azul_c_estado_13                            ; 30F26
loc_30F2A:
    clr.w   (a0)                                        ; 30F2A
    rts                                                 ; 30F2C

sub_30F2E:
    moveq   #-$6b,d0                                    ; 30F2E
    move.b  #$6,$22(a6)                                 ; 30F30 estado
    lea.l   script_316E6(pc),a0                         ; 30F36 script_316E6
    move.b  #$ff,$7b(a6)                                ; 30F3A vulnerabilidade
    clr.b   $79(a6)                                     ; 30F40 golpe_recebido
    move.l  a0,$28(a6)                                  ; 30F44 script
    jsr     toca_som.l                                  ; 30F48 Poe o comando D0 na fila $EC40.
    clr.b   $23(a6)                                     ; 30F4E passo_do_script
    move.b  #$1,$24(a6)                                 ; 30F52 duracao_do_passo
    moveq   #$0,d0                                      ; 30F58
    move.w  d0,$40(a6)                                  ; 30F5A vel_x
    move.w  d0,$44(a6)                                  ; 30F5E alvo_vel_x
    move.w  d0,$46(a6)                                  ; 30F62 vel_z
    move.w  d0,$4a(a6)                                  ; 30F66 alvo_vel_z
    rts                                                 ; 30F6A

azul_c_estado_26:
    bsr.b   sub_30F2E                                   ; 30F6C
    move.l  a6,-(a7)                                    ; 30F6E
    jsr     sub_0C18E.l                                 ; 30F70
    bcc.b   loc_30FBE                                   ; 30F76
    movea.l (a7),a5                                     ; 30F78
    move.w  $10(a5),$2c(a6)                             ; 30F7A x_base
    move.w  $14(a5),$30(a6)                             ; 30F80 z_base
    move.w  $18(a5),$34(a6)                             ; 30F86 y_base
    move.b  $c(a5),$c(a6)                               ; 30F8C direcao(b7)/costas(b4)
    move.b  $f0(a5),$70(a6)                             ; 30F92 energia
    move.b  $7a(a5),$7a(a6)                             ; 30F98
    move.b  $5b(a5),$5b(a6)                             ; 30F9E
    move.b  $bf(a5),d0                                  ; 30FA4
    move.b  d0,$3f(a6)                                  ; 30FA8 variante
    andi.w  #$f,d0                                      ; 30FAC
    add.w   d0,d0                                       ; 30FB0
    add.w   d0,d0                                       ; 30FB2
    lea.l   tabela_31196(pc),a0                         ; 30FB4 tabela_31196
    movea.l (a0,d0.w),a0                                ; 30FB8
    jsr     (a0)                                        ; 30FBC
loc_30FBE:
    movea.l (a7)+,a6                                    ; 30FBE
    rts                                                 ; 30FC0

azul_c_estado_06:
    tst.b   $23(a6)                                     ; 30FC2 passo_do_script
    bne.w   loc_31126                                   ; 30FC6
    cmpi.b  #$2,$24(a6)                                 ; 30FCA duracao_do_passo
    bne.w   loc_31126                                   ; 30FD0

azul_c_estado_32:
    cmpi.w  #$654,$26(a6)                               ; 30FD4 temporizador
    bcs.b   loc_30FE2                                   ; 30FDA
    move.w  #$654,$26(a6)                               ; 30FDC temporizador
loc_30FE2:
    bset.b  #$2,$80(a6)                                 ; 30FE2 objeto_acoplado
    move.b  #$c,$22(a6)                                 ; 30FE8 estado
    lea.l   script_31774(pc),a0                         ; 30FEE script_31774
    move.l  a0,$28(a6)                                  ; 30FF2 script
    clr.b   $23(a6)                                     ; 30FF6 passo_do_script
    move.b  #$1,$24(a6)                                 ; 30FFA duracao_do_passo
    subq.w  #$1,$ed5a.w                                 ; 31000 inimigos_vivos
    lea.l   $e500.w,a0                                  ; 31004 montarias_livres
    moveq   #$f,d0                                      ; 31008
loc_3100A:
    tst.b   (a0)                                        ; 3100A
    beq.b   loc_31018                                   ; 3100C
    addq.l  #$2,a0                                      ; 3100E
    dbra    d0,loc_3100A                                ; 31010
    bra.w   azul_c_estado_12                            ; 31014
loc_31018:
    move.b  $8(a6),(a0)+                                ; 31018 numero_do_slot
    clr.b   (a0)                                        ; 3101C

azul_c_estado_12:
    cmpi.b  #$3,$65(a6)                                 ; 3101E
    bcc.b   loc_3103E                                   ; 31024
    cmpi.w  #$708,$26(a6)                               ; 31026 temporizador
    bcc.b   loc_3103E                                   ; 3102C
    moveq   #$2,d7                                      ; 3102E
    jsr     sub_0C9BC.l                                 ; 31030
    bcs.w   sub_30F12                                   ; 31036
    bra.w   loc_31126                                   ; 3103A
loc_3103E:
    bsr.w   sub_30F12                                   ; 3103E
loc_31042:
    move.b  #$d,$22(a6)                                 ; 31042 estado
    clr.b   $23(a6)                                     ; 31048 passo_do_script
    move.b  #$1,$24(a6)                                 ; 3104C duracao_do_passo
    move.w  #$80,$42(a6)                                ; 31052 acel_x
    move.w  #$80,$48(a6)                                ; 31058 acel_z

azul_c_estado_13:
    jsr     sub_0C0DA.l                                 ; 3105E
    moveq   #$8,d0                                      ; 31064
    sub.w   $14(a6),d6                                  ; 31066 z
    bcc.b   loc_31070                                   ; 3106A
    neg.w   d6                                          ; 3106C
    moveq   #$4,d0                                      ; 3106E
loc_31070:
    cmpi.w  #$8,d6                                      ; 31070
    bcc.b   loc_31078                                   ; 31074
    moveq   #$0,d0                                      ; 31076
loc_31078:
    bset.b  #$1,d0                                      ; 31078
    move.w  $ed32.w,d6                                  ; 3107C camera_x
    cmpi.w  #$1200,d6                                   ; 31080
    bcs.b   loc_31096                                   ; 31084
    cmpi.w  #$12c0,d6                                   ; 31086
    bcc.b   loc_3109E                                   ; 3108A
    addi.w  #$a0,d6                                     ; 3108C
    sub.w   $10(a6),d6                                  ; 31090 x
    bcc.b   loc_3109E                                   ; 31094
loc_31096:
    bset.b  #$0,d0                                      ; 31096
    bclr.b  #$1,d0                                      ; 3109A
loc_3109E:
    move.w  d0,d6                                       ; 3109E
    lea.l   loc_311AA(pc),a0                            ; 310A0
    andi.w  #$f,d6                                      ; 310A4
    add.w   d6,d6                                       ; 310A8
    add.w   d6,d6                                       ; 310AA
    adda.w  d6,a0                                       ; 310AC
    move.w  (a0)+,d1                                    ; 310AE
    add.w   d1,d1                                       ; 310B0
    add.w   d1,d1                                       ; 310B2
    move.w  d1,$44(a6)                                  ; 310B4 alvo_vel_x
    move.w  (a0)+,d1                                    ; 310B8
    add.w   d1,d1                                       ; 310BA
    add.w   d1,d1                                       ; 310BC
    move.w  d1,$4a(a6)                                  ; 310BE alvo_vel_z
    lea.l   script_3142C(pc),a0                         ; 310C2 script_3142C
    btst.b  #$2,d0                                      ; 310C6
    bne.b   loc_310DA                                   ; 310CA
    lea.l   script_3135C(pc),a0                         ; 310CC script_3135C
    btst.b  #$3,d0                                      ; 310D0
    bne.b   loc_310DA                                   ; 310D4
    lea.l   script_314FC(pc),a0                         ; 310D6 script_314FC
loc_310DA:
    move.l  a0,$28(a6)                                  ; 310DA script
    bset.b  #$7,$c(a6)                                  ; 310DE direcao(b7)/costas(b4)
    btst.b  #$1,d0                                      ; 310E4
    bne.b   loc_310F0                                   ; 310E8
    bclr.b  #$7,$c(a6)                                  ; 310EA direcao(b7)/costas(b4)
loc_310F0:
    move.b  $58(a6),d0                                  ; 310F0 colisao
    andi.b  #$c0,d0                                     ; 310F4
    beq.w   loc_31126                                   ; 310F8
    cmpi.w  #$41,$66(a6)                                ; 310FC altura_do_degrau
    bcs.w   loc_30D58                                   ; 31102
    bra.w   loc_31126                                   ; 31106

sub_3110A:
    move.b  #$e,$22(a6)                                 ; 3110A estado
    rts                                                 ; 31110

azul_c_estado_14:
    clr.b   $7b(a6)                                     ; 31112 vulnerabilidade
    clr.w   $0.w(a6)                                    ; 31116 flags
    jsr     libera_paleta.l                             ; 3111A Libera a linha de paleta do objeto.
    jmp     oculta_sprite.l                             ; 31120
loc_31126:
    jsr     acelera_x.l                                 ; 31126 Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z.l                                 ; 3112C Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade.l                                 ; 31132 Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao.l                           ; 31138 Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     colisao_cenario.l                           ; 3113E Compara com o mapa de alturas.
    jsr     ia_distancias.l                             ; 31144 Distancia ao quadrado ate cada jogador e escolha do alvo.
    jsr     script_com_caixa_salvando.l                 ; 3114A Salva a posicao base e cai em $BD66.
    jsr     sub_0ADB2.l                                 ; 31150
    tst.b   d0                                          ; 31156
    beq.b   loc_31168                                   ; 31158
    cmpi.b  #$3,$22(a6)                                 ; 3115A estado
    bne.b   loc_31168                                   ; 31160
    move.b  #$1,$25(a6)                                 ; 31162
loc_31168:
    jmp     desenha_base_centro.l                       ; 31168
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 3116E
    dc.w    $4E71,$4E71,$4E71,$4E71                     ; 3117E
loc_31186:
    dc.w    $2900,$1900,$2100,$1100,$0D00,$1D00,$1500,$2500; 31186
tabela_31196:
    dc.l    sub_1C80A
    dc.l    sub_1C828
    dc.l    sub_1DC2C
    dc.l    sub_1F006
    dc.l    sub_203FA
loc_311AA:
    dc.w    $0000,$0000,$0180,$0000,$FE80,$0000,$0000,$0000; 311AA
    dc.w    $0000,$FE80,$0110,$FEF0,$FEF0,$FEF0,$0000,$0000; 311BA
    dc.w    $0000,$0180,$0110,$0110,$FEF0,$0110,$0000,$0000; 311CA
    dc.w    $0000,$0000,$0000,$0000,$0000,$0000,$0000,$0000; 311DA
tabela_de_estados_azul_c:
    dc.l    azul_c_estado_00
    dc.l    azul_c_estado_01
    dc.l    azul_c_estado_02
    dc.l    azul_c_estado_03
    dc.l    azul_c_estado_04
    dc.l    azul_c_estado_04
    dc.l    azul_c_estado_06
    dc.l    azul_c_estado_06
    dc.l    azul_c_estado_06
    dc.l    azul_c_estado_06
    dc.l    azul_c_estado_06
    dc.l    azul_c_estado_11
    dc.l    azul_c_estado_12
    dc.l    azul_c_estado_13
    dc.l    azul_c_estado_14
    dc.l    azul_c_estado_15
    dc.l    azul_c_estado_15
    dc.l    azul_c_estado_15
    dc.l    azul_c_estado_15
    dc.l    azul_c_estado_15
    dc.l    azul_c_estado_15
    dc.l    azul_c_estado_15
    dc.l    azul_c_estado_15
    dc.l    azul_c_estado_15
    dc.l    azul_c_estado_24
    dc.l    azul_c_estado_25
tabela_de_reacoes_azul_c:
    dc.l    azul_c_estado_26
    dc.l    azul_c_estado_26
    dc.l    azul_c_estado_26
    dc.l    azul_c_estado_26
    dc.l    azul_c_estado_26
    dc.l    azul_c_estado_26
    dc.l    azul_c_estado_32
tabela_de_alcance_dos_golpes_azul_c:
    dc.w    $0003,$1538,$0003,$1538,$0003,$1538,$0003,$1538; 3126E
    dc.w    $0003,$1538,$0003,$1538,$0003,$1538         ; 3127E
tabela_de_golpes_azul_c:
    dc.l    azul_c_estado_40
    dc.l    azul_c_estado_40
    dc.l    azul_c_estado_40
    dc.l    azul_c_estado_40
    dc.l    azul_c_estado_40
    dc.l    azul_c_estado_40
    dc.l    azul_c_estado_40
    dc.w    $0000,$00FF,$0000,$0000                     ; 312A6
script_312AE:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $1E,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71     ; dur 30 dx -6 dy 0 quadro 625
    dc.w    $83CF,$0EE4,$0000,$00FF,$0000,$0000         ; 312BC
script_312C8:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $06,$01,$00,$0A,$00,$0B,$EA,$02,$B9,$F5,$02,$65     ; dur 6 dx 10 dy 11 quadro 613
    dc.b    $06,$01,$00,$09,$00,$0C,$EB,$03,$B8,$F4,$02,$66     ; dur 6 dx 9 dy 12 quadro 614
    dc.b    $06,$01,$00,$06,$00,$02,$EE,$06,$C2,$FE,$02,$67     ; dur 6 dx 6 dy 2 quadro 615
    dc.b    $06,$01,$00,$07,$00,$03,$ED,$05,$C1,$FD,$02,$68     ; dur 6 dx 7 dy 3 quadro 616
    dc.w    $83CC,$FFE5,$83CC,$00E5,$83CC,$03EE,$83CC,$02EE; 312FA
    dc.w    $0000,$00FF,$0000,$0000                     ; 3130A
script_31312:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $06,$01,$00,$07,$00,$03,$ED,$05,$C1,$FD,$02,$68     ; dur 6 dx 7 dy 3 quadro 616
    dc.b    $06,$01,$00,$06,$00,$02,$EE,$06,$C2,$FE,$02,$67     ; dur 6 dx 6 dy 2 quadro 615
    dc.b    $06,$01,$00,$09,$00,$0C,$EB,$03,$B8,$F4,$02,$66     ; dur 6 dx 9 dy 12 quadro 614
    dc.b    $06,$01,$00,$0A,$00,$0B,$EA,$02,$B9,$F5,$02,$65     ; dur 6 dx 10 dy 11 quadro 613
    dc.w    $83CC,$02EE,$83CC,$03EE,$83CC,$00E5,$83CC,$FFE5; 31344
    dc.w    $0000,$00FF,$0000,$0000                     ; 31354
script_3135C:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $04,$01,$00,$0A,$00,$0B,$EA,$02,$B9,$F5,$02,$65     ; dur 4 dx 10 dy 11 quadro 613
    dc.b    $04,$01,$00,$09,$00,$0C,$EB,$03,$B8,$F4,$02,$66     ; dur 4 dx 9 dy 12 quadro 614
    dc.b    $04,$01,$00,$06,$00,$02,$EE,$06,$C2,$FE,$02,$67     ; dur 4 dx 6 dy 2 quadro 615
    dc.b    $04,$01,$00,$07,$00,$03,$ED,$05,$C1,$FD,$02,$68     ; dur 4 dx 7 dy 3 quadro 616
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 3138E
script_31398:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $06,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$69     ; dur 6 dx -5 dy 0 quadro 617
    dc.b    $06,$01,$FF,$FA,$00,$05,$FA,$12,$BF,$FB,$02,$6A     ; dur 6 dx -6 dy 5 quadro 618
    dc.b    $06,$01,$00,$04,$00,$03,$F0,$08,$C1,$FD,$02,$6B     ; dur 6 dx 4 dy 3 quadro 619
    dc.b    $06,$01,$FF,$FC,$00,$03,$F8,$10,$C1,$FD,$02,$6C     ; dur 6 dx -4 dy 3 quadro 620
    dc.w    $83CD,$0AEF,$83CD,$0CEB,$83CD,$03EC,$83CD,$0AED; 313CA
    dc.w    $0000,$00FF,$0000,$0000                     ; 313DA
script_313E2:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $06,$01,$FF,$FC,$00,$03,$F8,$10,$C1,$FD,$02,$6C     ; dur 6 dx -4 dy 3 quadro 620
    dc.b    $06,$01,$00,$04,$00,$03,$F0,$08,$C1,$FD,$02,$6B     ; dur 6 dx 4 dy 3 quadro 619
    dc.b    $06,$01,$FF,$FA,$00,$05,$FA,$12,$BF,$FB,$02,$6A     ; dur 6 dx -6 dy 5 quadro 618
    dc.b    $06,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$69     ; dur 6 dx -5 dy 0 quadro 617
    dc.w    $83CD,$0AED,$83CD,$03EC,$83CD,$0CEB,$83CD,$0AEF; 31414
    dc.w    $0000,$00FF,$0000,$0000                     ; 31424
script_3142C:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $04,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$69     ; dur 4 dx -5 dy 0 quadro 617
    dc.b    $04,$01,$FF,$FA,$00,$05,$FA,$12,$BF,$FB,$02,$6A     ; dur 4 dx -6 dy 5 quadro 618
    dc.b    $04,$01,$00,$04,$00,$03,$F0,$08,$C1,$FD,$02,$6B     ; dur 4 dx 4 dy 3 quadro 619
    dc.b    $04,$01,$FF,$FC,$00,$03,$F8,$10,$C1,$FD,$02,$6C     ; dur 4 dx -4 dy 3 quadro 620
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 3145E
script_31468:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $06,$01,$00,$02,$00,$00,$F2,$0A,$C4,$00,$02,$6D     ; dur 6 dx 2 dy 0 quadro 621
    dc.b    $06,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$6E     ; dur 6 dx -5 dy 0 quadro 622
    dc.b    $06,$01,$FF,$FE,$FF,$FE,$F6,$0E,$C6,$02,$02,$6F     ; dur 6 dx -2 dy -2 quadro 623
    dc.b    $06,$01,$FF,$FB,$FF,$FE,$F9,$11,$C6,$02,$02,$70     ; dur 6 dx -5 dy -2 quadro 624
    dc.w    $83CF,$06E4,$83CF,$0DE2,$83CF,$0AE6,$83CF,$0DE4; 3149A
    dc.w    $0000,$00FF,$0000,$0000                     ; 314AA
script_314B2:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $04,$01,$00,$02,$00,$00,$F2,$0A,$C4,$00,$02,$6D     ; dur 4 dx 2 dy 0 quadro 621
    dc.b    $04,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$6E     ; dur 4 dx -5 dy 0 quadro 622
    dc.b    $04,$01,$FF,$FE,$FF,$FE,$F6,$0E,$C6,$02,$02,$6F     ; dur 4 dx -2 dy -2 quadro 623
    dc.b    $04,$01,$FF,$FB,$FF,$FE,$F9,$11,$C6,$02,$02,$70     ; dur 4 dx -5 dy -2 quadro 624
    dc.w    $83CF,$06E4,$83CF,$0DE2,$83CF,$0AE6,$83CF,$0DE4; 314E4
    dc.w    $0000,$00FF,$0000,$0000                     ; 314F4
script_314FC:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $04,$01,$00,$02,$00,$00,$F2,$0A,$C4,$00,$02,$6D     ; dur 4 dx 2 dy 0 quadro 621
    dc.b    $04,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$6E     ; dur 4 dx -5 dy 0 quadro 622
    dc.b    $04,$01,$FF,$FE,$FF,$FE,$F6,$0E,$C6,$02,$02,$6F     ; dur 4 dx -2 dy -2 quadro 623
    dc.b    $04,$01,$FF,$FB,$FF,$FE,$F9,$11,$C6,$02,$02,$70     ; dur 4 dx -5 dy -2 quadro 624
    dc.w    $FFFF,$0508,$0005,$3060,$E8FE               ; 3152E

azul_c_estado_33:
* script de 12 bytes por passo, 7 passos
    dc.w    7
    dc.b    $08,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71     ; dur 8 dx -6 dy 0 quadro 625
    dc.b    $08,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71     ; dur 8 dx -6 dy 0 quadro 625
    dc.b    $08,$01,$FF,$FC,$00,$00,$F8,$10,$C4,$00,$02,$75     ; dur 8 dx -4 dy 0 quadro 629
    dc.b    $10,$01,$FF,$FC,$00,$00,$F8,$10,$C4,$00,$02,$76     ; dur 16 dx -4 dy 0 quadro 630
    dc.b    $04,$01,$FF,$FE,$00,$00,$F6,$0E,$C4,$00,$02,$77     ; dur 4 dx -2 dy 0 quadro 631
    dc.b    $1A,$01,$FF,$FE,$00,$00,$F6,$0E,$C4,$00,$02,$77     ; dur 26 dx -2 dy 0 quadro 631
    dc.b    $02,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71     ; dur 2 dx -6 dy 0 quadro 625
    dc.w    $83CF,$0EE4,$83CF,$0EE4,$83CF,$0BE4,$83CF,$0BE4; 3158E
    dc.w    $83CF,$0BE5,$83CF,$0BE5,$83CF,$0EE4,$0000,$00FF; 3159E
    dc.w    $0000,$0000                                 ; 315AE
script_315B2:
* script de 12 bytes por passo, 9 passos
    dc.w    9
    dc.b    $04,$01,$00,$3B,$FF,$E8,$C5,$C5,$18,$18,$02,$7F     ; dur 4 dx 59 dy -24 quadro 639
    dc.b    $02,$01,$00,$34,$FF,$DA,$CC,$CC,$26,$26,$02,$7E     ; dur 2 dx 52 dy -38 quadro 638
    dc.b    $02,$01,$00,$3B,$FF,$E8,$C5,$C5,$18,$18,$02,$7F     ; dur 2 dx 59 dy -24 quadro 639
    dc.b    $04,$01,$00,$4B,$FF,$FE,$B5,$B5,$02,$02,$02,$80     ; dur 4 dx 75 dy -2 quadro 640
    dc.b    $04,$01,$00,$4B,$FF,$FD,$B5,$B5,$03,$03,$02,$81     ; dur 4 dx 75 dy -3 quadro 641
    dc.b    $04,$01,$00,$4B,$FF,$FC,$B5,$B5,$04,$04,$02,$82     ; dur 4 dx 75 dy -4 quadro 642
    dc.b    $04,$01,$00,$4B,$FF,$FE,$B5,$B5,$02,$02,$02,$80     ; dur 4 dx 75 dy -2 quadro 640
    dc.b    $04,$01,$00,$4B,$FF,$FD,$B5,$B5,$03,$03,$02,$81     ; dur 4 dx 75 dy -3 quadro 641
    dc.b    $04,$01,$00,$4B,$FF,$FC,$B5,$B5,$04,$04,$02,$82     ; dur 4 dx 75 dy -4 quadro 642
    dc.w    $FFFF,$0504,$0000,$0034,$D0F0               ; 31620
script_3162A:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $FF,$01,$00,$00,$FF,$FC,$F4,$0C,$C8,$04,$02,$7C     ; dur 255 dx 0 dy -4 quadro 636
    dc.w    $83CE,$02EF,$0000,$00FF,$0000,$0000         ; 31638
script_31644:
* script de 12 bytes por passo, 5 passos
    dc.w    5
    dc.b    $04,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A     ; dur 4 dx 13 dy 0 quadro 634
    dc.b    $02,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A     ; dur 2 dx 13 dy 0 quadro 634
    dc.b    $3C,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A     ; dur 60 dx 13 dy 0 quadro 634
    dc.b    $3C,$01,$00,$02,$00,$00,$F2,$0A,$C4,$00,$02,$7B     ; dur 60 dx 2 dy 0 quadro 635
    dc.b    $02,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A     ; dur 2 dx 13 dy 0 quadro 634
    dc.w    $83CE,$F5E1,$83CE,$F5E1,$83CE,$F5E1,$83CE,$00DE; 31682
    dc.w    $83CE,$F5E1,$0000,$00FF,$0000,$0000         ; 31692
script_3169E:
* script de 12 bytes por passo, 5 passos
    dc.w    5
    dc.b    $04,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A     ; dur 4 dx 13 dy 0 quadro 634
    dc.b    $02,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A     ; dur 2 dx 13 dy 0 quadro 634
    dc.b    $3C,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A     ; dur 60 dx 13 dy 0 quadro 634
    dc.b    $3C,$01,$00,$02,$00,$00,$F2,$0A,$C4,$00,$02,$7B     ; dur 60 dx 2 dy 0 quadro 635
    dc.b    $02,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A     ; dur 2 dx 13 dy 0 quadro 634
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 316DC
script_316E6:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $1E,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71     ; dur 30 dx -6 dy 0 quadro 625
    dc.b    $04,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71     ; dur 4 dx -6 dy 0 quadro 625
    dc.b    $04,$01,$FF,$FC,$00,$00,$F8,$10,$C4,$00,$02,$78     ; dur 4 dx -4 dy 0 quadro 632
    dc.b    $04,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$79     ; dur 4 dx -6 dy 0 quadro 633
    dc.b    $08,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$79     ; dur 8 dx -6 dy 0 quadro 633
    dc.b    $0C,$01,$FF,$FC,$00,$00,$F8,$10,$C4,$00,$02,$78     ; dur 12 dx -4 dy 0 quadro 632
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 31730
script_3173A:
* script de 12 bytes por passo, 3 passos
    dc.w    3
    dc.b    $0A,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71     ; dur 10 dx -6 dy 0 quadro 625
    dc.b    $08,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D     ; dur 8 dx 5 dy 0 quadro 637
    dc.b    $08,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D     ; dur 8 dx 5 dy 0 quadro 637
    dc.w    $83CF,$0EE4,$83D0,$F200,$83D1,$FC00,$0000,$00FF; 31760
    dc.w    $0000,$0000                                 ; 31770
script_31774:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $08,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D     ; dur 8 dx 5 dy 0 quadro 637
    dc.w    $FFFF,$4E71,$4E71                           ; 31782
