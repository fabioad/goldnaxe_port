* Golden Axe (Sega System 16B): Cavaleiro de armadura e escudo
* $2A338 a $2B0AD

cria_objeto_2A338:
    move.b  #$88,$b(a6)                                 ; 2A338 paleta
    bra.b   loc_2A346                                   ; 2A33E
    dc.w    $1D7C,$0086,$000B                           ; 2A340
loc_2A346:
    lea.l   cavaleiro(pc),a0                            ; 2A346 cavaleiro
    move.l  a0,$2(a6)                                   ; 2A34A manipulador
    lea.l   script_2AC72(pc),a0                         ; 2A34E script_2AC72
    move.l  a0,$28(a6)                                  ; 2A352 script
    bra.b   loc_2A37A                                   ; 2A356

cria_objeto_2A358:
    tst.w   $74(a6)                                     ; 2A358 parametro_de_aparicao
    bne.b   loc_2A364                                   ; 2A35C
    move.w  #$1,$74(a6)                                 ; 2A35E parametro_de_aparicao
loc_2A364:
    lea.l   cavaleiro_entrada(pc),a0                    ; 2A364 cavaleiro_entrada
    move.l  a0,$2(a6)                                   ; 2A368 manipulador
    lea.l   script_2B08E(pc),a0                         ; 2A36C script_2B08E
    move.l  a0,$28(a6)                                  ; 2A370 script
    move.b  #$86,$b(a6)                                 ; 2A374 paleta
loc_2A37A:
    move.w  #$f808,$52(a6)                              ; 2A37A
    move.b  #$1,$24(a6)                                 ; 2A380 duracao_do_passo
    move.b  #$30,$70(a6)                                ; 2A386 energia
    move.b  #$3,$71(a6)                                 ; 2A38C
    move.b  #$70,$73(a6)                                ; 2A392 golpes_que_da
    move.b  #$3f,$72(a6)                                ; 2A398 golpes_que_recebe
    jsr     aloca_paleta.l                              ; 2A39E Procura ou carrega a paleta +$0B numa das linhas do hardware.
    jsr     sub_0C174.l                                 ; 2A3A4
    moveq   #-$77,d0                                    ; 2A3AA
    jmp     cria_arma.l                                 ; 2A3AC

* Manipulador de objeto.
cavaleiro_entrada:
    jsr     restaura_posicao.l                          ; 2A3B2 Volta a posicao base antes do deslocamento do script.
    move.b  #$ff,$79(a6)                                ; 2A3B8 golpe_recebido
    tst.w   $74(a6)                                     ; 2A3BE parametro_de_aparicao
    beq.b   loc_2A3EE                                   ; 2A3C2
    cmpi.w  #$1000,$74(a6)                              ; 2A3C4 parametro_de_aparicao
    bcs.b   loc_2A3DC                                   ; 2A3CA
    move.w  $74(a6),d0                                  ; 2A3CC parametro_de_aparicao
    andi.w  #$f,d0                                      ; 2A3D0
    cmp.w   $ed5a.w,d0                                  ; 2A3D4 inimigos_vivos
    bcc.b   loc_2A3E4                                   ; 2A3D8
    rts                                                 ; 2A3DA
loc_2A3DC:
    subq.w  #$1,$74(a6)                                 ; 2A3DC parametro_de_aparicao
    beq.b   loc_2A3E4                                   ; 2A3E0
    rts                                                 ; 2A3E2
loc_2A3E4:
    clr.w   $74(a6)                                     ; 2A3E4 parametro_de_aparicao
    jsr     sub_2821C.l                                 ; 2A3E8
loc_2A3EE:
    tst.b   $23(a6)                                     ; 2A3EE passo_do_script
    bne.w   loc_2AB06                                   ; 2A3F2
    cmpi.b  #$2,$24(a6)                                 ; 2A3F6 duracao_do_passo
    bne.w   loc_2AB06                                   ; 2A3FC
    clr.b   $79(a6)                                     ; 2A400 golpe_recebido
    lea.l   cavaleiro(pc),a0                            ; 2A404 cavaleiro
    move.l  a0,$2(a6)                                   ; 2A408 manipulador
    move.b  #$0,$22(a6)                                 ; 2A40C estado
    lea.l   script_2AC72(pc),a0                         ; 2A412 script_2AC72
    move.l  a0,$28(a6)                                  ; 2A416 script
    clr.b   $23(a6)                                     ; 2A41A passo_do_script
    move.b  #$1,$24(a6)                                 ; 2A41E duracao_do_passo
    move.b  #$80,$c(a6)                                 ; 2A424 direcao(b7)/costas(b4)

* Manipulador de objeto.
cavaleiro:
    tst.b   $ec9f.w                                     ; 2A42A magia_em_curso
    beq.b   loc_2A44C                                   ; 2A42E
    cmpi.b  #$e,$22(a6)                                 ; 2A430 estado
    beq.b   loc_2A446                                   ; 2A436
    cmpi.b  #$f,$22(a6)                                 ; 2A438 estado
    beq.b   loc_2A446                                   ; 2A43E
    jmp     sub_0A8A0.l                                 ; 2A440
loc_2A446:
    jmp     desenha_base_centro.l                       ; 2A446
loc_2A44C:
    jsr     restaura_posicao.l                          ; 2A44C Volta a posicao base antes do deslocamento do script.
    jsr     ia_sorteia_temperamento.l                   ; 2A452 A cada 128 quadros troca +$3D.
    bclr.b  #$7,$d(a6)                                  ; 2A458
    tst.b   $79(a6)                                     ; 2A45E golpe_recebido
    beq.b   loc_2A47E                                   ; 2A462
    clr.w   $74(a6)                                     ; 2A464 parametro_de_aparicao
    lea.l   tabela_de_reacoes_cavaleiro(pc),a0          ; 2A468 tabela_de_reacoes_cavaleiro
    moveq   #$0,d0                                      ; 2A46C
    move.b  $79(a6),d0                                  ; 2A46E golpe_recebido
    subq.w  #$1,d0                                      ; 2A472
    add.w   d0,d0                                       ; 2A474
    add.w   d0,d0                                       ; 2A476
    movea.l (a0,d0.w),a0                                ; 2A478
    jsr     (a0)                                        ; 2A47C
loc_2A47E:
    btst.b  #$3,$0.w(a6)                                ; 2A47E flags
    bne.b   loc_2A4B2                                   ; 2A484
    cmpi.b  #$e,$22(a6)                                 ; 2A486 estado
    beq.b   loc_2A4B2                                   ; 2A48C
    cmpi.b  #$f,$22(a6)                                 ; 2A48E estado
    beq.b   loc_2A4B2                                   ; 2A494
    cmpi.w  #$1500,$54(a6)                              ; 2A496 altura_do_chao
    bcs.b   loc_2A4B2                                   ; 2A49C
    cmpi.w  #$1400,$18(a6)                              ; 2A49E y
    bcs.b   loc_2A4B2                                   ; 2A4A4
    moveq   #$4,d1                                      ; 2A4A6
    jsr     ia_perde_registro.l                         ; 2A4A8 Libera o registro e conta a derrota.
    bsr.w   sub_2AA22                                   ; 2A4AE
loc_2A4B2:
    moveq   #$0,d6                                      ; 2A4B2
    moveq   #$0,d7                                      ; 2A4B4
    movea.w $38(a6),a4                                  ; 2A4B6 registro_de_ia
    lea.l   tabela_de_estados_cavaleiro(pc),a0          ; 2A4BA tabela_de_estados_cavaleiro
    moveq   #$0,d0                                      ; 2A4BE
    move.b  $22(a6),d0                                  ; 2A4C0 estado
    add.w   d0,d0                                       ; 2A4C4
    add.w   d0,d0                                       ; 2A4C6
    movea.l (a0,d0.w),a0                                ; 2A4C8
    jmp     (a0)                                        ; 2A4CC
loc_2A4CE:
    move.b  #$0,$22(a6)                                 ; 2A4CE estado
    lea.l   script_2AC72(pc),a0                         ; 2A4D4 script_2AC72
    move.l  a0,$28(a6)                                  ; 2A4D8 script
    clr.b   $23(a6)                                     ; 2A4DC passo_do_script
    move.b  #$1,$24(a6)                                 ; 2A4E0 duracao_do_passo
    moveq   #$0,d0                                      ; 2A4E6
    move.w  d0,$40(a6)                                  ; 2A4E8 vel_x
    move.w  d0,$44(a6)                                  ; 2A4EC alvo_vel_x
    move.w  d0,$46(a6)                                  ; 2A4F0 vel_z
    move.w  d0,$4a(a6)                                  ; 2A4F4 alvo_vel_z

cavaleiro_estado_00:
    tst.w   $74(a6)                                     ; 2A4F8 parametro_de_aparicao
    beq.b   loc_2A524                                   ; 2A4FC
    cmpi.w  #$1000,$74(a6)                              ; 2A4FE parametro_de_aparicao
    bcs.b   loc_2A518                                   ; 2A504
    move.w  $74(a6),d0                                  ; 2A506 parametro_de_aparicao
    andi.w  #$f,d0                                      ; 2A50A
    cmp.w   $ed5a.w,d0                                  ; 2A50E inimigos_vivos
    bcc.b   loc_2A520                                   ; 2A512
    bra.w   loc_2AB06                                   ; 2A514
loc_2A518:
    subq.w  #$1,$74(a6)                                 ; 2A518 parametro_de_aparicao
    bra.w   loc_2AB06                                   ; 2A51C
loc_2A520:
    clr.w   $74(a6)                                     ; 2A520 parametro_de_aparicao
loc_2A524:
    bsr.w   cavaleiro_estado_02                         ; 2A524
    tst.w   d3                                          ; 2A528
    bpl.w   loc_2A7CC                                   ; 2A52A
    tst.b   $1(a4)                                      ; 2A52E
    beq.w   loc_2AB06                                   ; 2A532
    move.b  #$1,$22(a6)                                 ; 2A536 estado
    clr.b   $23(a6)                                     ; 2A53C passo_do_script
    move.b  #$1,$24(a6)                                 ; 2A540 duracao_do_passo
    move.w  #$20,d0                                     ; 2A546
    move.w  d0,$42(a6)                                  ; 2A54A acel_x
    move.w  d0,$48(a6)                                  ; 2A54E acel_z

cavaleiro_estado_01:
    bsr.w   cavaleiro_estado_02                         ; 2A552
    tst.w   d3                                          ; 2A556
    bpl.w   loc_2A7CC                                   ; 2A558
    cmpi.b  #$1,$24(a6)                                 ; 2A55C duracao_do_passo
    bne.w   loc_2AB06                                   ; 2A562
    tst.b   $1(a4)                                      ; 2A566
    beq.w   loc_2A4CE                                   ; 2A56A
    move.b  $8(a6),d0                                   ; 2A56E numero_do_slot
    lea.l   $c000.w,a5                                  ; 2A572 objetos
    move.w  #$ffcc,d7                                   ; 2A576
    cmp.b   $ed5c.w,d0                                  ; 2A57A vaga_p1_esquerda
    beq.w   loc_2A632                                   ; 2A57E
    move.w  #$34,d7                                     ; 2A582
    cmp.b   $ed5d.w,d0                                  ; 2A586 vaga_p1_direita
    beq.w   loc_2A632                                   ; 2A58A
    lea.l   $c200.w,a5                                  ; 2A58E objeto_jogador2
    move.w  #$ffcc,d7                                   ; 2A592
    cmp.b   $ed5e.w,d0                                  ; 2A596 vaga_p2_esquerda
    beq.w   loc_2A632                                   ; 2A59A
    move.w  #$34,d7                                     ; 2A59E
    cmp.b   $ed5f.w,d0                                  ; 2A5A2 vaga_p2_direita
    beq.w   loc_2A632                                   ; 2A5A6
    moveq   #$0,d7                                      ; 2A5AA
    move.w  #$2,d0                                      ; 2A5AC
    move.w  #$6,d3                                      ; 2A5B0
    lea.l   $ed5c.w,a0                                  ; 2A5B4 vaga_p1_esquerda
    lea.l   $c200.w,a3                                  ; 2A5B8 objeto_jogador2
    lea.l   $c000.w,a5                                  ; 2A5BC objetos
    cmpi.b  #$2,$1(a4)                                  ; 2A5C0
    beq.b   loc_2A5DC                                   ; 2A5C6
    move.w  #$6,d0                                      ; 2A5C8
    move.w  #$2,d3                                      ; 2A5CC
    lea.l   $ed5e.w,a0                                  ; 2A5D0 vaga_p2_esquerda
    lea.l   $c000.w,a3                                  ; 2A5D4 objetos
    lea.l   $c200.w,a5                                  ; 2A5D8 objeto_jogador2
loc_2A5DC:
    tst.w   (a4,d0.w)                                   ; 2A5DC
    bmi.b   loc_2A5EA                                   ; 2A5E0
    tst.b   (a0)+                                       ; 2A5E2
    beq.b   loc_2A632                                   ; 2A5E4
    tst.b   (a0)+                                       ; 2A5E6
    beq.b   loc_2A632                                   ; 2A5E8
loc_2A5EA:
    movea.l a3,a5                                       ; 2A5EA
    move.w  $2c(a5),d1                                  ; 2A5EC
    sub.w   $2c(a6),d1                                  ; 2A5F0 x_base
    move.w  $30(a5),d2                                  ; 2A5F4
    sub.w   $30(a6),d2                                  ; 2A5F8 z_base
    move.l  (a4,d3.w),d0                                ; 2A5FC
    lea.l   loc_2AB8A(pc),a1                            ; 2A600
    moveq   #$0,d3                                      ; 2A604
    move.b  $3d(a6),d3                                  ; 2A606 temperamento
    add.w   d3,d3                                       ; 2A60A
    add.b   $8(a6),d3                                   ; 2A60C numero_do_slot
    andi.w  #$e,d3                                      ; 2A610
    move.w  (a1,d3.w),d3                                ; 2A614
    sub.l   d0,d3                                       ; 2A618
    bcs.b   loc_2A678                                   ; 2A61A
    neg.w   d1                                          ; 2A61C
    neg.w   d2                                          ; 2A61E
    cmpi.w  #$200,d3                                    ; 2A620
    bcc.b   loc_2A678                                   ; 2A624
    clr.w   $44(a6)                                     ; 2A626 alvo_vel_x
    clr.w   $4a(a6)                                     ; 2A62A alvo_vel_z
    bra.w   loc_2A708                                   ; 2A62E
loc_2A632:
    move.w  $2c(a5),d1                                  ; 2A632
    add.w   d7,d1                                       ; 2A636
    sub.w   $2c(a6),d1                                  ; 2A638 x_base
    move.w  $30(a5),d2                                  ; 2A63C
    sub.w   $30(a6),d2                                  ; 2A640 z_base
    move.w  d2,d3                                       ; 2A644
    bpl.b   loc_2A64A                                   ; 2A646
    neg.w   d3                                          ; 2A648
loc_2A64A:
    cmpi.w  #$3,d3                                      ; 2A64A
    bcc.b   loc_2A678                                   ; 2A64E
    tst.w   d7                                          ; 2A650
    beq.b   loc_2A678                                   ; 2A652
    bpl.b   loc_2A65C                                   ; 2A654
    move.w  d1,d3                                       ; 2A656
    bmi.b   loc_2A678                                   ; 2A658
    bra.b   loc_2A662                                   ; 2A65A
loc_2A65C:
    move.w  d1,d3                                       ; 2A65C
    bpl.b   loc_2A678                                   ; 2A65E
    neg.w   d3                                          ; 2A660
loc_2A662:
    cmpi.w  #$50,d3                                     ; 2A662
    bcs.b   loc_2A678                                   ; 2A666
    move.w  $ed32.w,d4                                  ; 2A668 camera_x
    addi.w  #$a0,d4                                     ; 2A66C
    sub.w   $2c(a6),d4                                  ; 2A670 x_base
    bpl.b   loc_2A678                                   ; 2A674
    neg.w   d4                                          ; 2A676
loc_2A678:
    moveq   #$0,d6                                      ; 2A678
    tst.w   d7                                          ; 2A67A
    bmi.b   loc_2A684                                   ; 2A67C
    bne.b   loc_2A68A                                   ; 2A67E
    tst.w   d1                                          ; 2A680
    bpl.b   loc_2A68A                                   ; 2A682
loc_2A684:
    bsr.b   sub_2A696                                   ; 2A684
    bra.w   loc_2A708                                   ; 2A686
loc_2A68A:
    neg.w   d1                                          ; 2A68A
    bsr.b   sub_2A696                                   ; 2A68C
    neg.w   $44(a6)                                     ; 2A68E alvo_vel_x
    bra.w   loc_2A708                                   ; 2A692

sub_2A696:
    tst.w   d1                                          ; 2A696
    bpl.b   loc_2A6CC                                   ; 2A698
    neg.w   d1                                          ; 2A69A
    cmpi.w  #$10,d1                                     ; 2A69C
    bcc.b   loc_2A6AC                                   ; 2A6A0
    tst.w   d2                                          ; 2A6A2
    beq.b   loc_2A6CC                                   ; 2A6A4
    bset.b  #$1,d6                                      ; 2A6A6
    bra.b   loc_2A6D0                                   ; 2A6AA
loc_2A6AC:
    bset.b  #$1,d6                                      ; 2A6AC
    move.w  d2,d3                                       ; 2A6B0
    bpl.b   loc_2A6B6                                   ; 2A6B2
    neg.w   d3                                          ; 2A6B4
loc_2A6B6:
    cmpi.w  #$10,d3                                     ; 2A6B6
    bcs.b   loc_2A6C8                                   ; 2A6BA
    tst.b   d7                                          ; 2A6BC
    beq.b   loc_2A6E0                                   ; 2A6BE
    cmpi.w  #$80,d1                                     ; 2A6C0
    bcc.b   loc_2A704                                   ; 2A6C4
    bra.b   loc_2A6E0                                   ; 2A6C6
loc_2A6C8:
    neg.w   d2                                          ; 2A6C8
    bra.b   loc_2A6D4                                   ; 2A6CA
loc_2A6CC:
    bset.b  #$0,d6                                      ; 2A6CC
loc_2A6D0:
    tst.w   d2                                          ; 2A6D0
    beq.b   loc_2A6E0                                   ; 2A6D2
loc_2A6D4:
    bpl.b   loc_2A6DC                                   ; 2A6D4
    bset.b  #$2,d6                                      ; 2A6D6
    bra.b   loc_2A6E0                                   ; 2A6DA
loc_2A6DC:
    bset.b  #$3,d6                                      ; 2A6DC
loc_2A6E0:
    lea.l   loc_198A4.l,a0                              ; 2A6E0
    andi.w  #$f,d6                                      ; 2A6E6
    add.w   d6,d6                                       ; 2A6EA
    add.w   d6,d6                                       ; 2A6EC
    adda.w  d6,a0                                       ; 2A6EE
    move.w  (a0)+,d0                                    ; 2A6F0
    add.w   d0,d0                                       ; 2A6F2
    move.w  d0,$44(a6)                                  ; 2A6F4 alvo_vel_x
    move.w  (a0)+,d6                                    ; 2A6F8
    add.w   d6,d6                                       ; 2A6FA
    move.w  d6,$4a(a6)                                  ; 2A6FC alvo_vel_z
    moveq   #$0,d0                                      ; 2A700
    rts                                                 ; 2A702
loc_2A704:
    moveq   #-$1,d0                                     ; 2A704
    rts                                                 ; 2A706
loc_2A708:
    moveq   #$0,d1                                      ; 2A708
    move.w  $2c(a5),d0                                  ; 2A70A
    sub.w   $2c(a6),d0                                  ; 2A70E x_base
    beq.b   loc_2A736                                   ; 2A712
    tst.w   d0                                          ; 2A714
    bpl.b   loc_2A728                                   ; 2A716
    bset.b  #$7,$c(a6)                                  ; 2A718 direcao(b7)/costas(b4)
    tst.w   $44(a6)                                     ; 2A71E alvo_vel_x
    bmi.b   loc_2A736                                   ; 2A722
    moveq   #$1,d1                                      ; 2A724
    bra.b   loc_2A736                                   ; 2A726
loc_2A728:
    bclr.b  #$7,$c(a6)                                  ; 2A728 direcao(b7)/costas(b4)
    tst.w   $44(a6)                                     ; 2A72E alvo_vel_x
    bpl.b   loc_2A736                                   ; 2A732
    moveq   #$1,d1                                      ; 2A734
loc_2A736:
    bset.b  #$4,$c(a6)                                  ; 2A736 direcao(b7)/costas(b4)
    move.w  $30(a5),d0                                  ; 2A73C
    addq.w  #$4,d0                                      ; 2A740
    sub.w   $30(a6),d0                                  ; 2A742 z_base
    bpl.b   loc_2A74E                                   ; 2A746
    bclr.b  #$4,$c(a6)                                  ; 2A748 direcao(b7)/costas(b4)
loc_2A74E:
    btst.b  #$4,$c(a6)                                  ; 2A74E direcao(b7)/costas(b4)
    beq.b   loc_2A76A                                   ; 2A754
    lea.l   script_2AC96(pc),a0                         ; 2A756 script_2AC96
    tst.w   $4a(a6)                                     ; 2A75A alvo_vel_z
    bmi.b   loc_2A764                                   ; 2A75E
    tst.w   d1                                          ; 2A760
    beq.b   loc_2A77C                                   ; 2A762
loc_2A764:
    lea.l   script_2ACEA(pc),a0                         ; 2A764 script_2ACEA
    bra.b   loc_2A77C                                   ; 2A768
loc_2A76A:
    lea.l   script_2AD3E(pc),a0                         ; 2A76A script_2AD3E
    tst.w   $4a(a6)                                     ; 2A76E alvo_vel_z
    bpl.b   loc_2A778                                   ; 2A772
    tst.w   d1                                          ; 2A774
    beq.b   loc_2A77C                                   ; 2A776
loc_2A778:
    lea.l   script_2AD92(pc),a0                         ; 2A778 script_2AD92
loc_2A77C:
    cmp.b   $25(a6),d1                                  ; 2A77C
    beq.b   loc_2A78A                                   ; 2A780
    neg.b   $23(a6)                                     ; 2A782 passo_do_script
    addq.b  #$5,$23(a6)                                 ; 2A786 passo_do_script
loc_2A78A:
    move.b  d1,$25(a6)                                  ; 2A78A
    move.l  a0,$28(a6)                                  ; 2A78E script
    tst.w   $44(a6)                                     ; 2A792 alvo_vel_x
    bne.w   loc_2AB06                                   ; 2A796
    tst.w   $4a(a6)                                     ; 2A79A alvo_vel_z
    bne.w   loc_2AB06                                   ; 2A79E
    addq.b  #$1,$24(a6)                                 ; 2A7A2 duracao_do_passo
    bra.w   loc_2AB06                                   ; 2A7A6

cavaleiro_estado_02:
    move.w  $ec2a.w,d0                                  ; 2A7AA contador_de_quadros
    andi.w  #$3,d0                                      ; 2A7AE
    move.b  $f(a6),d1                                   ; 2A7B2 fase_de_decisao
    andi.w  #$3,d1                                      ; 2A7B6
    cmp.w   d0,d1                                       ; 2A7BA
    beq.b   loc_2A7C2                                   ; 2A7BC
    moveq   #-$1,d3                                     ; 2A7BE
    rts                                                 ; 2A7C0
loc_2A7C2:
    lea.l   tabela_de_alcance_dos_golpes_cavaleiro(pc),a1; 2A7C2 tabela_de_alcance_dos_golpes_cavaleiro
    jmp     ia_escolhe_ataque.l                         ; 2A7C6
loc_2A7CC:
    cmpi.w  #$5,d3                                      ; 2A7CC
    bcc.b   loc_2A7E4                                   ; 2A7D0
    move.w  $2c(a5),d0                                  ; 2A7D2
    sub.w   $2c(a6),d0                                  ; 2A7D6 x_base
    bpl.b   loc_2A7DE                                   ; 2A7DA
    neg.w   d0                                          ; 2A7DC
loc_2A7DE:
    cmpi.w  #$34,d0                                     ; 2A7DE
    bcs.b   cavaleiro_golpe_5                           ; 2A7E2
loc_2A7E4:
    lea.l   tabela_de_golpes_cavaleiro(pc),a0           ; 2A7E4 tabela_de_golpes_cavaleiro
    add.w   d3,d3                                       ; 2A7E8
    add.w   d3,d3                                       ; 2A7EA
    movea.l (a0,d3.w),a0                                ; 2A7EC
    jmp     (a0)                                        ; 2A7F0

cavaleiro_golpe_0:
    move.b  #$98,$3e(a6)                                ; 2A7F2 som_do_golpe
    move.b  #$15,$22(a6)                                ; 2A7F8 estado
    lea.l   script_2AE60(pc),a0                         ; 2A7FE script_2AE60
    bra.b   loc_2A826                                   ; 2A802

cavaleiro_golpe_5:
    move.b  #$98,$3e(a6)                                ; 2A804 som_do_golpe
    move.b  #$16,$22(a6)                                ; 2A80A estado
    lea.l   script_2ADE6(pc),a0                         ; 2A810 script_2ADE6
    bra.b   loc_2A826                                   ; 2A814

cavaleiro_golpe_6:
    move.b  #$17,$22(a6)                                ; 2A816 estado
    bset.b  #$7,$d(a6)                                  ; 2A81C
    lea.l   script_2AF1A(pc),a0                         ; 2A822 script_2AF1A
loc_2A826:
    move.l  a0,$28(a6)                                  ; 2A826 script
    move.b  #$1,$24(a6)                                 ; 2A82A duracao_do_passo
    moveq   #$0,d0                                      ; 2A830
    move.b  d0,$23(a6)                                  ; 2A832 passo_do_script
    move.w  d0,$40(a6)                                  ; 2A836 vel_x
    move.w  d0,$42(a6)                                  ; 2A83A acel_x
    move.w  d0,$44(a6)                                  ; 2A83E alvo_vel_x
    move.w  d0,$46(a6)                                  ; 2A842 vel_z
    move.w  d0,$48(a6)                                  ; 2A846 acel_z
    move.w  d0,$4a(a6)                                  ; 2A84A alvo_vel_z
    bra.b   cavaleiro_estado_16                         ; 2A84E

cavaleiro_estado_23:
    bset.b  #$7,$d(a6)                                  ; 2A850

cavaleiro_estado_16:
    tst.b   $23(a6)                                     ; 2A856 passo_do_script
    bne.w   loc_2AB06                                   ; 2A85A
    cmpi.b  #$2,$24(a6)                                 ; 2A85E duracao_do_passo
    bcs.w   loc_2AB06                                   ; 2A864
    beq.w   loc_2A4CE                                   ; 2A868
    bsr.w   cavaleiro_estado_02                         ; 2A86C
    tst.w   d3                                          ; 2A870
    bpl.w   loc_2A7CC                                   ; 2A872
    bra.w   loc_2AB06                                   ; 2A876

cavaleiro_reacao_00:
    cmpi.b  #$2,$7b(a6)                                 ; 2A87A vulnerabilidade
    bcc.w   cavaleiro_reacao_04                         ; 2A880
    tst.b   $70(a6)                                     ; 2A884 energia
    beq.w   cavaleiro_reacao_04                         ; 2A888
    moveq   #-$6d,d0                                    ; 2A88C
    tst.b   $7b(a6)                                     ; 2A88E vulnerabilidade
    bne.b   cavaleiro_reacao_01                         ; 2A892
    move.b  #$6,$22(a6)                                 ; 2A894 estado
    lea.l   script_2AF62(pc),a0                         ; 2A89A script_2AF62
    bra.b   loc_2A8CE                                   ; 2A89E

cavaleiro_reacao_01:
    moveq   #-$6d,d0                                    ; 2A8A0
    move.b  #$2,$79(a6)                                 ; 2A8A2 golpe_recebido
    move.b  #$7,$22(a6)                                 ; 2A8A8 estado
    lea.l   script_2AF86(pc),a0                         ; 2A8AE script_2AF86
    bra.b   loc_2A8CE                                   ; 2A8B2

cavaleiro_reacao_02:
    moveq   #-$6c,d0                                    ; 2A8B4
    move.b  #$8,$22(a6)                                 ; 2A8B6 estado
    lea.l   script_2AFB6(pc),a0                         ; 2A8BC script_2AFB6
    bra.b   loc_2A8CE                                   ; 2A8C0

cavaleiro_reacao_03:
    moveq   #-$6c,d0                                    ; 2A8C2
    move.b  #$9,$22(a6)                                 ; 2A8C4 estado
    lea.l   script_2AFB6(pc),a0                         ; 2A8CA script_2AFB6
loc_2A8CE:
    move.b  $79(a6),$7b(a6)                             ; 2A8CE golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                     ; 2A8D4 golpe_recebido
    move.l  a0,$28(a6)                                  ; 2A8D8 script
    jsr     toca_som.l                                  ; 2A8DC Poe o comando D0 na fila $EC40.
    clr.b   $23(a6)                                     ; 2A8E2 passo_do_script
    move.b  #$1,$24(a6)                                 ; 2A8E6 duracao_do_passo
    moveq   #$0,d0                                      ; 2A8EC
    move.w  d0,$40(a6)                                  ; 2A8EE vel_x
    move.w  d0,$44(a6)                                  ; 2A8F2 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 2A8F6 vel_z
    move.w  d0,$4a(a6)                                  ; 2A8FA alvo_vel_z
    move.b  $7a(a6),d0                                  ; 2A8FE
    jmp     desconta_energia.l                          ; 2A902

cavaleiro_estado_06:
    tst.b   $23(a6)                                     ; 2A908 passo_do_script
    bne.w   loc_2AB06                                   ; 2A90C
    cmpi.b  #$2,$24(a6)                                 ; 2A910 duracao_do_passo
    bne.w   loc_2AB06                                   ; 2A916
    clr.b   $7b(a6)                                     ; 2A91A vulnerabilidade
    bra.w   loc_2A4CE                                   ; 2A91E

cavaleiro_reacao_04:
    move.b  #$ff,$79(a6)                                ; 2A922 golpe_recebido
    move.b  #$a,$22(a6)                                 ; 2A928 estado
    lea.l   script_2AFDA(pc),a0                         ; 2A92E script_2AFDA
    bra.b   loc_2A944                                   ; 2A932

cavaleiro_reacao_06:
    move.b  #$ff,$79(a6)                                ; 2A934 golpe_recebido
    move.b  #$b,$22(a6)                                 ; 2A93A estado
    lea.l   script_2AFDA(pc),a0                         ; 2A940 script_2AFDA
loc_2A944:
    move.b  $79(a6),$7b(a6)                             ; 2A944 golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                     ; 2A94A golpe_recebido
    move.l  a0,$28(a6)                                  ; 2A94E script
    clr.b   $23(a6)                                     ; 2A952 passo_do_script
    move.b  #$1,$24(a6)                                 ; 2A956 duracao_do_passo
    moveq   #$0,d0                                      ; 2A95C
    move.w  d0,$46(a6)                                  ; 2A95E vel_z
    move.w  d0,$4a(a6)                                  ; 2A962 alvo_vel_z
    move.w  #$fd00,d1                                   ; 2A966
    btst.b  #$7,$c(a6)                                  ; 2A96A direcao(b7)/costas(b4)
    beq.b   loc_2A974                                   ; 2A970
    neg.w   d1                                          ; 2A972
loc_2A974:
    move.w  #$fd00,$4c(a6)                              ; 2A974 vel_y
    move.w  d1,$40(a6)                                  ; 2A97A vel_x
    move.w  d1,$44(a6)                                  ; 2A97E alvo_vel_x
    bclr.b  #$4,$58(a6)                                 ; 2A982 colisao
    move.b  $7a(a6),d0                                  ; 2A988
    jsr     desconta_energia.l                          ; 2A98C Desconta D0 da energia +$70.
    moveq   #-$6b,d0                                    ; 2A992
    jsr     toca_som.l                                  ; 2A994 Poe o comando D0 na fila $EC40.
    tst.b   $70(a6)                                     ; 2A99A energia
    bne.b   loc_2A9AA                                   ; 2A99E
    moveq   #$2,d1                                      ; 2A9A0
    jsr     sub_195E2.l                                 ; 2A9A2
    moveq   #$4b,d0                                     ; 2A9A8
loc_2A9AA:
    jmp     toca_som.l                                  ; 2A9AA

cavaleiro_estado_10:
    btst.b  #$4,$58(a6)                                 ; 2A9B0 colisao
    bne.w   loc_2A9BE                                   ; 2A9B6
    bra.w   loc_2AB06                                   ; 2A9BA
loc_2A9BE:
    move.b  #$1,$eca5.w                                 ; 2A9BE
    tst.b   $70(a6)                                     ; 2A9C4 energia
    beq.w   sub_2AA22                                   ; 2A9C8
    move.b  #$ff,$7b(a6)                                ; 2A9CC vulnerabilidade
    clr.b   $79(a6)                                     ; 2A9D2 golpe_recebido
    move.b  #$d,$22(a6)                                 ; 2A9D6 estado
    lea.l   script_2B022(pc),a0                         ; 2A9DC script_2B022
    move.l  a0,$28(a6)                                  ; 2A9E0 script
    clr.b   $23(a6)                                     ; 2A9E4 passo_do_script
    move.b  #$1,$24(a6)                                 ; 2A9E8 duracao_do_passo
    moveq   #$0,d0                                      ; 2A9EE
    move.w  d0,$40(a6)                                  ; 2A9F0 vel_x
    move.w  d0,$44(a6)                                  ; 2A9F4 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 2A9F8 vel_z
    move.w  d0,$4a(a6)                                  ; 2A9FC alvo_vel_z
    moveq   #-$60,d0                                    ; 2AA00
    jmp     toca_som.l                                  ; 2AA02

cavaleiro_estado_13:
    tst.b   $23(a6)                                     ; 2AA08 passo_do_script
    bne.w   loc_2AB06                                   ; 2AA0C
    cmpi.b  #$2,$24(a6)                                 ; 2AA10 duracao_do_passo
    bne.w   loc_2AB06                                   ; 2AA16
    clr.b   $7b(a6)                                     ; 2AA1A vulnerabilidade
    bra.w   loc_2A4CE                                   ; 2AA1E

sub_2AA22:
    move.b  #$ff,$7b(a6)                                ; 2AA22 vulnerabilidade
    clr.b   $79(a6)                                     ; 2AA28 golpe_recebido
    move.b  #$e,$22(a6)                                 ; 2AA2C estado
    lea.l   script_2B052(pc),a0                         ; 2AA32 script_2B052
    move.l  a0,$28(a6)                                  ; 2AA36 script
    clr.b   $23(a6)                                     ; 2AA3A passo_do_script
    move.b  #$1,$24(a6)                                 ; 2AA3E duracao_do_passo
    moveq   #$0,d0                                      ; 2AA44
    move.w  d0,$40(a6)                                  ; 2AA46 vel_x
    move.w  d0,$44(a6)                                  ; 2AA4A alvo_vel_x
    move.w  d0,$46(a6)                                  ; 2AA4E vel_z
    move.w  d0,$4a(a6)                                  ; 2AA52 alvo_vel_z
    moveq   #-$60,d0                                    ; 2AA56
    jmp     toca_som.l                                  ; 2AA58

cavaleiro_estado_14:
    tst.b   $23(a6)                                     ; 2AA5E passo_do_script
    beq.w   loc_2AB06                                   ; 2AA62
    bsr.b   sub_2AA6A                                   ; 2AA66
    bra.b   cavaleiro_estado_15                         ; 2AA68

sub_2AA6A:
    move.b  #$ff,$7b(a6)                                ; 2AA6A vulnerabilidade
    clr.b   $79(a6)                                     ; 2AA70 golpe_recebido
    move.b  #$f,$22(a6)                                 ; 2AA74 estado
    lea.l   script_2B076(pc),a0                         ; 2AA7A script_2B076
    move.l  a0,$28(a6)                                  ; 2AA7E script
    clr.b   $23(a6)                                     ; 2AA82 passo_do_script
    move.b  #$1,$24(a6)                                 ; 2AA86 duracao_do_passo
    moveq   #$0,d0                                      ; 2AA8C
    move.w  d0,$40(a6)                                  ; 2AA8E vel_x
    move.w  d0,$44(a6)                                  ; 2AA92 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 2AA96 vel_z
    move.w  d0,$4a(a6)                                  ; 2AA9A alvo_vel_z
    subq.w  #$1,$ed5a.w                                 ; 2AA9E inimigos_vivos
    move.b  $b(a6),$3f(a6)                              ; 2AAA2 paleta; variante
    move.b  #$1e,$26(a6)                                ; 2AAA8 temporizador
    rts                                                 ; 2AAAE

cavaleiro_estado_15:
    btst.b  #$3,$0.w(a6)                                ; 2AAB0 flags
    beq.b   loc_2AAF2                                   ; 2AAB6
    tst.b   $26(a6)                                     ; 2AAB8 temporizador
    beq.w   loc_2AB06                                   ; 2AABC
    subq.b  #$1,$26(a6)                                 ; 2AAC0 temporizador
    bne.b   loc_2AACE                                   ; 2AAC4
    move.b  #$87,$b(a6)                                 ; 2AAC6 paleta
    bra.b   loc_2AAE2                                   ; 2AACC
loc_2AACE:
    move.b  $3f(a6),$b(a6)                              ; 2AACE variante; paleta
    btst.b  #$0,$26(a6)                                 ; 2AAD4 temporizador
    bne.b   loc_2AAE2                                   ; 2AADA
    move.b  #$0,$b(a6)                                  ; 2AADC paleta
loc_2AAE2:
    jsr     libera_paleta.l                             ; 2AAE2 Libera a linha de paleta do objeto.
    jsr     aloca_paleta.l                              ; 2AAE8 Procura ou carrega a paleta +$0B numa das linhas do hardware.
    bra.w   loc_2AB06                                   ; 2AAEE
loc_2AAF2:
    clr.b   $7b(a6)                                     ; 2AAF2 vulnerabilidade
    clr.w   $0.w(a6)                                    ; 2AAF6 flags
    jsr     libera_paleta.l                             ; 2AAFA Libera a linha de paleta do objeto.
    jmp     oculta_sprite.l                             ; 2AB00
loc_2AB06:
    jsr     acelera_x.l                                 ; 2AB06 Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z.l                                 ; 2AB0C Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade.l                                 ; 2AB12 Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao.l                           ; 2AB18 Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     colisao_cenario.l                           ; 2AB1E Compara com o mapa de alturas.
    jsr     ia_distancias.l                             ; 2AB24 Distancia ao quadrado ate cada jogador e escolha do alvo.
    jsr     script_com_caixa_salvando.l                 ; 2AB2A Salva a posicao base e cai em $BD66.
    jsr     toca_som_do_golpe.l                         ; 2AB30 Toca +$3E no segundo passo do script.
    cmpi.b  #$17,$22(a6)                                ; 2AB36 estado
    beq.b   loc_2AB6C                                   ; 2AB3C
    jsr     sub_0ADB2.l                                 ; 2AB3E
    tst.b   d0                                          ; 2AB44
    beq.b   loc_2AB56                                   ; 2AB46
    cmpi.b  #$3,$22(a6)                                 ; 2AB48 estado
    bne.b   loc_2AB56                                   ; 2AB4E
    move.b  #$1,$25(a6)                                 ; 2AB50
loc_2AB56:
    cmpi.b  #$e,$22(a6)                                 ; 2AB56 estado
    bne.b   loc_2AB6C                                   ; 2AB5C
    btst.b  #$2,$24(a6)                                 ; 2AB5E duracao_do_passo
    beq.b   loc_2AB6C                                   ; 2AB64
    jmp     oculta_sprite.l                             ; 2AB66
loc_2AB6C:
    jmp     desenha_base_centro.l                       ; 2AB6C
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 2AB72
    dc.w    $4E71,$4E71,$4E71,$4E71                     ; 2AB82
loc_2AB8A:
    dc.w    $5C00,$3C00,$4C00,$2C00,$2400,$4400,$3400,$5400; 2AB8A
tabela_de_estados_cavaleiro:
    dc.l    cavaleiro_estado_00
    dc.l    cavaleiro_estado_01
    dc.l    cavaleiro_estado_02
    dc.l    cavaleiro_estado_02
    dc.l    cavaleiro_estado_02
    dc.l    cavaleiro_estado_02
    dc.l    cavaleiro_estado_06
    dc.l    cavaleiro_estado_06
    dc.l    cavaleiro_estado_06
    dc.l    cavaleiro_estado_06
    dc.l    cavaleiro_estado_10
    dc.l    cavaleiro_estado_10
    dc.l    cavaleiro_estado_10
    dc.l    cavaleiro_estado_13
    dc.l    cavaleiro_estado_14
    dc.l    cavaleiro_estado_15
    dc.l    cavaleiro_estado_16
    dc.l    cavaleiro_estado_16
    dc.l    cavaleiro_estado_16
    dc.l    cavaleiro_estado_16
    dc.l    cavaleiro_estado_16
    dc.l    cavaleiro_estado_16
    dc.l    cavaleiro_estado_16
    dc.l    cavaleiro_estado_23
    dc.l    cavaleiro_estado_02
    dc.l    cavaleiro_estado_02
    dc.l    cavaleiro_estado_02
tabela_de_reacoes_cavaleiro:
    dc.l    cavaleiro_reacao_00
    dc.l    cavaleiro_reacao_01
    dc.l    cavaleiro_reacao_02
    dc.l    cavaleiro_reacao_03
    dc.l    cavaleiro_reacao_04
    dc.l    cavaleiro_reacao_04
    dc.l    cavaleiro_reacao_06
    dc.l    cavaleiro_reacao_06
    dc.l    cavaleiro_reacao_06
    dc.l    cavaleiro_reacao_06
    dc.l    cavaleiro_reacao_06
tabela_de_alcance_dos_golpes_cavaleiro:
    dc.w    $0002,$AE60,$0002,$AE60,$0002,$AE60,$0002,$AE60; 2AC32
    dc.w    $0002,$AE60,$0002,$ADE6,$0002,$AF1A         ; 2AC42
tabela_de_golpes_cavaleiro:
    dc.l    cavaleiro_golpe_0
    dc.l    cavaleiro_golpe_0
    dc.l    cavaleiro_golpe_0
    dc.l    cavaleiro_golpe_0
    dc.l    cavaleiro_golpe_0
    dc.l    cavaleiro_golpe_5
    dc.l    cavaleiro_golpe_6
    dc.w    $0000,$00FF,$0000,$0000                     ; 2AC6A
script_2AC72:
* script de 12 bytes por passo, 2 passos
    dc.w    2
    dc.b    $10,$01,$00,$00,$00,$05,$F4,$0C,$B2,$F6,$04,$40     ; dur 16 dx 0 dy 5 quadro 1088
    dc.b    $20,$01,$FF,$FF,$00,$06,$F6,$0E,$B0,$F4,$04,$41     ; dur 32 dx -1 dy 6 quadro 1089
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2AC8C
script_2AC96:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $08,$01,$00,$00,$00,$06,$F4,$0C,$B0,$F4,$04,$3E     ; dur 8 dx 0 dy 6 quadro 1086
    dc.b    $08,$01,$FF,$FF,$00,$05,$F6,$0E,$B2,$F6,$04,$3F     ; dur 8 dx -1 dy 5 quadro 1087
    dc.b    $08,$01,$00,$00,$00,$05,$F4,$0C,$B2,$F6,$04,$40     ; dur 8 dx 0 dy 5 quadro 1088
    dc.b    $08,$01,$FF,$FF,$00,$06,$F6,$0E,$B0,$F4,$04,$41     ; dur 8 dx -1 dy 6 quadro 1089
    dc.b    $08,$01,$00,$00,$00,$03,$F4,$0C,$B6,$FA,$04,$42     ; dur 8 dx 0 dy 3 quadro 1090
    dc.b    $08,$01,$FF,$FF,$00,$02,$F6,$0E,$B8,$FC,$04,$43     ; dur 8 dx -1 dy 2 quadro 1091
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2ACE0
script_2ACEA:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $08,$01,$FF,$FF,$00,$02,$F6,$0E,$B8,$FC,$04,$43     ; dur 8 dx -1 dy 2 quadro 1091
    dc.b    $08,$01,$00,$00,$00,$03,$F4,$0C,$B6,$FA,$04,$42     ; dur 8 dx 0 dy 3 quadro 1090
    dc.b    $08,$01,$FF,$FF,$00,$06,$F6,$0E,$B0,$F4,$04,$41     ; dur 8 dx -1 dy 6 quadro 1089
    dc.b    $08,$01,$00,$00,$00,$05,$F4,$0C,$B2,$F6,$04,$40     ; dur 8 dx 0 dy 5 quadro 1088
    dc.b    $08,$01,$FF,$FF,$00,$05,$F6,$0E,$B2,$F6,$04,$3F     ; dur 8 dx -1 dy 5 quadro 1087
    dc.b    $08,$01,$00,$00,$00,$06,$F4,$0C,$B0,$F4,$04,$3E     ; dur 8 dx 0 dy 6 quadro 1086
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2AD34
script_2AD3E:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $08,$01,$00,$02,$00,$02,$F0,$08,$B8,$FC,$04,$44     ; dur 8 dx 2 dy 2 quadro 1092
    dc.b    $08,$01,$00,$01,$00,$02,$F2,$0A,$B8,$FC,$04,$45     ; dur 8 dx 1 dy 2 quadro 1093
    dc.b    $08,$01,$00,$00,$00,$05,$F4,$0C,$B2,$F6,$04,$46     ; dur 8 dx 0 dy 5 quadro 1094
    dc.b    $08,$01,$FF,$FF,$00,$06,$F6,$0E,$B0,$F4,$04,$47     ; dur 8 dx -1 dy 6 quadro 1095
    dc.b    $08,$01,$00,$00,$00,$06,$F4,$0C,$B0,$F4,$04,$48     ; dur 8 dx 0 dy 6 quadro 1096
    dc.b    $08,$01,$00,$01,$00,$04,$F2,$0A,$B4,$F8,$04,$49     ; dur 8 dx 1 dy 4 quadro 1097
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2AD88
script_2AD92:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $08,$01,$00,$01,$00,$04,$F2,$0A,$B4,$F8,$04,$49     ; dur 8 dx 1 dy 4 quadro 1097
    dc.b    $08,$01,$00,$00,$00,$06,$F4,$0C,$B0,$F4,$04,$48     ; dur 8 dx 0 dy 6 quadro 1096
    dc.b    $08,$01,$FF,$FF,$00,$06,$F6,$0E,$B0,$F4,$04,$47     ; dur 8 dx -1 dy 6 quadro 1095
    dc.b    $08,$01,$00,$00,$00,$05,$F4,$0C,$B2,$F6,$04,$46     ; dur 8 dx 0 dy 5 quadro 1094
    dc.b    $08,$01,$00,$01,$00,$02,$F2,$0A,$B8,$FC,$04,$45     ; dur 8 dx 1 dy 2 quadro 1093
    dc.b    $08,$01,$00,$02,$00,$02,$F0,$08,$B8,$FC,$04,$44     ; dur 8 dx 2 dy 2 quadro 1092
    dc.w    $FFFF,$0510,$0003,$0022,$BAF8               ; 2ADDC
script_2ADE6:
* script de 12 bytes por passo, 7 passos
    dc.w    7
    dc.b    $0C,$01,$FF,$FC,$00,$01,$FC,$14,$BA,$FE,$04,$5E     ; dur 12 dx -4 dy 1 quadro 1118
    dc.b    $04,$01,$00,$00,$00,$00,$F4,$0C,$BC,$00,$04,$5A     ; dur 4 dx 0 dy 0 quadro 1114
    dc.b    $04,$01,$00,$04,$00,$00,$EC,$04,$BC,$00,$04,$5B     ; dur 4 dx 4 dy 0 quadro 1115
    dc.b    $01,$01,$00,$0B,$00,$00,$DE,$F6,$BC,$00,$04,$5C     ; dur 1 dx 11 dy 0 quadro 1116
    dc.b    $03,$01,$00,$0B,$00,$00,$DE,$F6,$BC,$00,$04,$5C     ; dur 3 dx 11 dy 0 quadro 1116
    dc.b    $06,$01,$FF,$FE,$00,$01,$F8,$10,$BA,$FE,$04,$5D     ; dur 6 dx -2 dy 1 quadro 1117
    dc.b    $0A,$01,$FF,$FC,$00,$01,$FC,$14,$BA,$FE,$04,$5E     ; dur 10 dx -4 dy 1 quadro 1118
    dc.w    $8000,$0000,$8000,$0000,$8000,$0000,$8000,$0000; 2AE3C
    dc.w    $8000,$0000,$8463,$01F4,$8000,$0000,$0C10,$0003; 2AE4C
    dc.w    $0036,$95EC                                 ; 2AE5C
script_2AE60:
* script de 12 bytes por passo, 11 passos
    dc.w    11
    dc.b    $0A,$01,$FF,$FC,$00,$00,$FC,$14,$BC,$00,$04,$4A     ; dur 10 dx -4 dy 0 quadro 1098
    dc.b    $07,$01,$FF,$FC,$00,$00,$FC,$14,$BC,$00,$04,$4A     ; dur 7 dx -4 dy 0 quadro 1098
    dc.b    $06,$01,$FF,$FC,$00,$00,$FC,$14,$BC,$00,$04,$4B     ; dur 6 dx -4 dy 0 quadro 1099
    dc.b    $01,$01,$00,$1E,$00,$00,$B8,$D0,$BC,$00,$04,$4C     ; dur 1 dx 30 dy 0 quadro 1100
    dc.b    $03,$01,$00,$1E,$00,$00,$B8,$D0,$BC,$00,$04,$4C     ; dur 3 dx 30 dy 0 quadro 1100
    dc.b    $04,$01,$00,$03,$00,$00,$EE,$06,$BC,$00,$04,$4D     ; dur 4 dx 3 dy 0 quadro 1101
    dc.b    $06,$01,$00,$04,$00,$00,$EC,$04,$BC,$00,$04,$4E     ; dur 6 dx 4 dy 0 quadro 1102
    dc.b    $07,$01,$00,$03,$00,$00,$EE,$06,$BC,$00,$04,$4D     ; dur 7 dx 3 dy 0 quadro 1101
    dc.b    $08,$01,$00,$1E,$00,$00,$B8,$D0,$BC,$00,$04,$4C     ; dur 8 dx 30 dy 0 quadro 1100
    dc.b    $08,$01,$FF,$FC,$00,$00,$FC,$14,$BC,$00,$04,$4B     ; dur 8 dx -4 dy 0 quadro 1099
    dc.b    $09,$01,$FF,$FC,$00,$00,$FC,$14,$BC,$00,$04,$4A     ; dur 9 dx -4 dy 0 quadro 1098
    dc.w    $8000,$0000,$8000,$0000,$8000,$0000,$8461,$F9DD; 2AEE6
    dc.w    $8461,$F9DD,$8462,$33EF,$8000,$0000,$8000,$0000; 2AEF6
    dc.w    $8000,$0000,$8000,$0000,$8000,$0000,$0110,$0001; 2AF06
    dc.w    $001A,$D800                                 ; 2AF16
script_2AF1A:
* script de 12 bytes por passo, 5 passos
    dc.w    5
    dc.b    $1E,$01,$00,$01,$00,$00,$FF,$FF,$00,$00,$04,$56     ; dur 30 dx 1 dy 0 quadro 1110
    dc.b    $06,$01,$00,$04,$00,$00,$FC,$FC,$00,$00,$04,$53     ; dur 6 dx 4 dy 0 quadro 1107
    dc.b    $06,$01,$00,$02,$00,$00,$FE,$FE,$00,$00,$04,$54     ; dur 6 dx 2 dy 0 quadro 1108
    dc.b    $08,$01,$00,$01,$00,$00,$FF,$FF,$00,$00,$04,$55     ; dur 8 dx 1 dy 0 quadro 1109
    dc.b    $0E,$01,$00,$01,$00,$00,$FF,$FF,$00,$00,$04,$56     ; dur 14 dx 1 dy 0 quadro 1110
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2AF58
script_2AF62:
* script de 12 bytes por passo, 2 passos
    dc.w    2
    dc.b    $3C,$01,$FF,$FC,$00,$00,$F8,$10,$BC,$00,$04,$4F     ; dur 60 dx -4 dy 0 quadro 1103
    dc.b    $06,$01,$FF,$F8,$00,$00,$FC,$14,$BC,$00,$04,$50     ; dur 6 dx -8 dy 0 quadro 1104
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2AF7C
script_2AF86:
* script de 12 bytes por passo, 3 passos
    dc.w    3
    dc.b    $3C,$01,$FF,$FC,$00,$01,$FA,$0E,$D7,$FF,$04,$60     ; dur 60 dx -4 dy 1 quadro 1120
    dc.b    $10,$01,$FF,$F8,$00,$00,$FC,$14,$BC,$00,$04,$50     ; dur 16 dx -8 dy 0 quadro 1104
    dc.b    $06,$01,$FF,$FC,$00,$00,$F8,$10,$BC,$00,$04,$4F     ; dur 6 dx -4 dy 0 quadro 1103
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2AFAC
script_2AFB6:
* script de 12 bytes por passo, 2 passos
    dc.w    2
    dc.b    $3C,$01,$FF,$FC,$00,$01,$FA,$0E,$D7,$FF,$04,$60     ; dur 60 dx -4 dy 1 quadro 1120
    dc.b    $10,$01,$FF,$FB,$00,$01,$FB,$0F,$D7,$FF,$04,$5F     ; dur 16 dx -5 dy 1 quadro 1119
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2AFD0
script_2AFDA:
* script de 12 bytes por passo, 5 passos
    dc.w    5
    dc.b    $0C,$01,$00,$00,$00,$04,$00,$00,$FC,$FC,$04,$59     ; dur 12 dx 0 dy 4 quadro 1113
    dc.b    $06,$01,$FF,$F8,$00,$00,$08,$08,$00,$00,$04,$50     ; dur 6 dx -8 dy 0 quadro 1104
    dc.b    $08,$01,$00,$02,$FF,$F6,$FE,$FE,$0A,$0A,$04,$51     ; dur 8 dx 2 dy -10 quadro 1105
    dc.b    $FF,$01,$00,$00,$00,$03,$00,$00,$FD,$FD,$04,$52     ; dur 255 dx 0 dy 3 quadro 1106
    dc.b    $FF,$01,$00,$00,$00,$03,$00,$00,$FD,$FD,$04,$52     ; dur 255 dx 0 dy 3 quadro 1106
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2B018
script_2B022:
* script de 12 bytes por passo, 3 passos
    dc.w    3
    dc.b    $08,$01,$FF,$FD,$00,$00,$03,$03,$00,$00,$04,$58     ; dur 8 dx -3 dy 0 quadro 1112
    dc.b    $3C,$01,$00,$00,$00,$04,$00,$00,$FC,$FC,$04,$59     ; dur 60 dx 0 dy 4 quadro 1113
    dc.b    $08,$01,$00,$00,$00,$00,$00,$00,$00,$00,$04,$57     ; dur 8 dx 0 dy 0 quadro 1111
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2B048
script_2B052:
* script de 12 bytes por passo, 2 passos
    dc.w    2
    dc.b    $01,$01,$00,$00,$00,$04,$00,$00,$FC,$FC,$04,$59     ; dur 1 dx 0 dy 4 quadro 1113
    dc.b    $01,$01,$00,$00,$00,$04,$00,$00,$FC,$FC,$04,$59     ; dur 1 dx 0 dy 4 quadro 1113
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2B06C
script_2B076:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $3C,$01,$00,$00,$00,$04,$00,$00,$FC,$FC,$04,$59     ; dur 60 dx 0 dy 4 quadro 1113
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2B084
script_2B08E:
* script de 12 bytes por passo, 2 passos
    dc.w    2
    dc.b    $02,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00     ; dur 2 dx 0 dy 0 quadro 0
    dc.b    $08,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00     ; dur 8 dx 0 dy 0 quadro 0
    dc.w    $FFFF,$4E71,$4E71                           ; 2B0A8
