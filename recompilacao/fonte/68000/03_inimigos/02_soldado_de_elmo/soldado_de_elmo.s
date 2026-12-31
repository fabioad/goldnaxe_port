* Golden Axe (Sega System 16B): Soldado de elmo e clava, todas as cores
* $18B28 a $1C845

cria_objeto_18B28:
    move.b  #$8,$70(a6)                                 ; 18B28 energia
    move.b  #$1b,$b(a6)                                 ; 18B2E paleta
    move.b  #$0,$3f(a6)                                 ; 18B34 variante
    bra.b   loc_18B62                                   ; 18B3A

cria_objeto_18B3C:
    move.b  #$10,$70(a6)                                ; 18B3C energia
    move.b  #$18,$b(a6)                                 ; 18B42 paleta
    move.b  #$1,$3f(a6)                                 ; 18B48 variante
    bra.b   loc_18B62                                   ; 18B4E

cria_objeto_18B50:
    move.b  #$10,$70(a6)                                ; 18B50 energia
    move.b  #$1d,$b(a6)                                 ; 18B56 paleta
    move.b  #$2,$3f(a6)                                 ; 18B5C variante
loc_18B62:
    bsr.b   sub_18B72                                   ; 18B62
    jsr     sub_0C174.l                                 ; 18B64
    moveq   #$20,d0                                     ; 18B6A
    jmp     cria_arma.l                                 ; 18B6C

sub_18B72:
    lea.l   soldado_de_elmo(pc),a0                      ; 18B72 soldado_de_elmo
    move.l  a0,$2(a6)                                   ; 18B76 manipulador
    lea.l   script_199E0(pc),a0                         ; 18B7A script_199E0
    move.l  a0,$28(a6)                                  ; 18B7E script
    move.w  #$f808,$52(a6)                              ; 18B82
    move.b  #$1,$24(a6)                                 ; 18B88 duracao_do_passo
    move.b  #$ff,$71(a6)                                ; 18B8E
    move.b  #$13,$73(a6)                                ; 18B94 golpes_que_da
    move.b  #$7f,$72(a6)                                ; 18B9A golpes_que_recebe
    jmp     aloca_paleta.l                              ; 18BA0

cria_objeto_18BA6:
    move.b  #$10,$70(a6)                                ; 18BA6 energia
    move.b  #$18,$b(a6)                                 ; 18BAC paleta
    move.b  #$1,$3f(a6)                                 ; 18BB2 variante
    bsr.b   sub_18B72                                   ; 18BB8
    addi.w  #$1c,$10(a6)                                ; 18BBA x
    lea.l   soldado_de_elmo_de_costas(pc),a0            ; 18BC0 soldado_de_elmo_de_costas
    move.l  a0,$2(a6)                                   ; 18BC4 manipulador
    lea.l   script_199BC(pc),a0                         ; 18BC8 script_199BC
    move.l  a0,$28(a6)                                  ; 18BCC script
    move.b  #$80,$c(a6)                                 ; 18BD0 direcao(b7)/costas(b4)
    move.w  #$1e0,$26(a6)                               ; 18BD6 temporizador
    lea.l   $eca8.w,a0                                  ; 18BDC
    move.w  $74(a6),d0                                  ; 18BE0 parametro_de_aparicao
    andi.w  #$7,d0                                      ; 18BE4
    move.b  #$ff,(a0,d0.w)                              ; 18BE8
    jsr     sub_0C174.l                                 ; 18BEE
    moveq   #$20,d0                                     ; 18BF4
    jmp     cria_arma.l                                 ; 18BF6

* Manipulador de objeto.
soldado_de_elmo_de_costas:
    tst.b   $ec9f.w                                     ; 18BFC magia_em_curso
    beq.b   loc_18C08                                   ; 18C00
    jmp     sub_0A8A0.l                                 ; 18C02
loc_18C08:
    jsr     restaura_posicao.l                          ; 18C08 Volta a posicao base antes do deslocamento do script.
    jsr     ia_sorteia_temperamento.l                   ; 18C0E A cada 128 quadros troca +$3D.
    bclr.b  #$7,$d(a6)                                  ; 18C14
    subq.w  #$1,$26(a6)                                 ; 18C1A temporizador
    tst.b   $79(a6)                                     ; 18C1E golpe_recebido
    bne.b   loc_18C42                                   ; 18C22
    tst.b   $23(a6)                                     ; 18C24 passo_do_script
    bne.w   inimigo_atualiza                            ; 18C28
    tst.w   $26(a6)                                     ; 18C2C temporizador
    bmi.b   loc_18C42                                   ; 18C30
    move.w  $ed32.w,d0                                  ; 18C32 camera_x
    addi.w  #$bc,d0                                     ; 18C36
    cmp.w   $10(a6),d0                                  ; 18C3A x
    bcs.w   inimigo_atualiza                            ; 18C3E
loc_18C42:
    lea.l   $eca8.w,a0                                  ; 18C42
    move.w  $74(a6),d0                                  ; 18C46 parametro_de_aparicao
    andi.w  #$7,d0                                      ; 18C4A
    clr.b   (a0,d0.w)                                   ; 18C4E
    lea.l   soldado_de_elmo(pc),a0                      ; 18C52 soldado_de_elmo
    move.l  a0,$2(a6)                                   ; 18C56 manipulador
    move.b  #$0,$22(a6)                                 ; 18C5A estado
    lea.l   script_199E0(pc),a0                         ; 18C60 script_199E0
    move.l  a0,$28(a6)                                  ; 18C64 script
    clr.b   $23(a6)                                     ; 18C68 passo_do_script
    move.b  #$1,$24(a6)                                 ; 18C6C duracao_do_passo
    bra.w   soldado_de_elmo                             ; 18C72

* A cada 128 quadros troca +$3D.
ia_sorteia_temperamento:
    move.b  $8(a6),d0                                   ; 18C76 numero_do_slot
    rol.w   #$3,d0                                      ; 18C7A
    andi.w  #$70,d0                                     ; 18C7C
    move.b  $ec2b.w,d1                                  ; 18C80 contador_de_quadros_baixo
    andi.w  #$7f,d1                                     ; 18C84
    cmp.b   d0,d1                                       ; 18C88
    bne.b   loc_18C96                                   ; 18C8A
    move.w  $ec2a.w,d0                                  ; 18C8C contador_de_quadros
    ror.w   #$7,d0                                      ; 18C90
    move.b  d0,$3d(a6)                                  ; 18C92 temperamento
loc_18C96:
    rts                                                 ; 18C96

* Manipulador: dano, estado e IA.
soldado_de_elmo:
    tst.b   $eccc.w                                     ; 18C98
    beq.b   loc_18CB4                                   ; 18C9C
    cmpi.b  #$e,$22(a6)                                 ; 18C9E estado
    beq.b   loc_18CB4                                   ; 18CA4
    cmpi.b  #$f,$22(a6)                                 ; 18CA6 estado
    beq.b   loc_18CB4                                   ; 18CAC
    jmp     sub_0A83A.l                                 ; 18CAE
loc_18CB4:
    tst.b   $ec9f.w                                     ; 18CB4 magia_em_curso
    beq.b   loc_18CD6                                   ; 18CB8
    cmpi.b  #$e,$22(a6)                                 ; 18CBA estado
    beq.b   loc_18CD0                                   ; 18CC0
    cmpi.b  #$f,$22(a6)                                 ; 18CC2 estado
    beq.b   loc_18CD0                                   ; 18CC8
    jmp     sub_0A8A0.l                                 ; 18CCA
loc_18CD0:
    jmp     desenha_base_centro.l                       ; 18CD0
loc_18CD6:
    tst.b   $64(a6)                                     ; 18CD6 espera
    beq.b   loc_18CF8                                   ; 18CDA
    subq.b  #$1,$64(a6)                                 ; 18CDC espera
    move.b  $58(a6),d0                                  ; 18CE0 colisao
    andi.b  #$c0,d0                                     ; 18CE4
    bne.b   loc_18CF8                                   ; 18CE8
    cmpi.b  #$8,$64(a6)                                 ; 18CEA espera
    bcs.b   loc_18CF8                                   ; 18CF0
    move.b  #$7,$64(a6)                                 ; 18CF2 espera
loc_18CF8:
    jsr     restaura_posicao.l                          ; 18CF8 Volta a posicao base antes do deslocamento do script.
    jsr     ia_sorteia_temperamento.l                   ; 18CFE A cada 128 quadros troca +$3D.
    bclr.b  #$7,$d(a6)                                  ; 18D04
    tst.b   $79(a6)                                     ; 18D0A golpe_recebido
    beq.b   loc_18D26                                   ; 18D0E
    lea.l   tabela_de_reacoes_elmo_1(pc),a0             ; 18D10 tabela_de_reacoes_elmo_1
    moveq   #$0,d0                                      ; 18D14
    move.b  $79(a6),d0                                  ; 18D16 golpe_recebido
    subq.w  #$1,d0                                      ; 18D1A
    add.w   d0,d0                                       ; 18D1C
    add.w   d0,d0                                       ; 18D1E
    movea.l (a0,d0.w),a0                                ; 18D20
    jsr     (a0)                                        ; 18D24
loc_18D26:
    btst.b  #$3,$0.w(a6)                                ; 18D26 flags
    bne.b   loc_18D5A                                   ; 18D2C
    cmpi.b  #$e,$22(a6)                                 ; 18D2E estado
    beq.b   loc_18D5A                                   ; 18D34
    cmpi.b  #$f,$22(a6)                                 ; 18D36 estado
    beq.b   loc_18D5A                                   ; 18D3C
    cmpi.w  #$1500,$54(a6)                              ; 18D3E altura_do_chao
    bcs.b   loc_18D5A                                   ; 18D44
    cmpi.w  #$1400,$18(a6)                              ; 18D46 y
    bcs.b   loc_18D5A                                   ; 18D4C
    moveq   #$2,d1                                      ; 18D4E
    jsr     ia_perde_registro.l                         ; 18D50 Libera o registro e conta a derrota.
    bsr.w   soldado_morre                               ; 18D56 Estado de morte.
loc_18D5A:
    moveq   #$0,d6                                      ; 18D5A
    moveq   #$0,d7                                      ; 18D5C
    movea.w $38(a6),a4                                  ; 18D5E registro_de_ia
    lea.l   tabela_de_estados_elmo_1(pc),a0             ; 18D62 tabela_de_estados_elmo_1
    moveq   #$0,d0                                      ; 18D66
    move.b  $22(a6),d0                                  ; 18D68 estado
    add.w   d0,d0                                       ; 18D6C
    add.w   d0,d0                                       ; 18D6E
    movea.l (a0,d0.w),a0                                ; 18D70
    jmp     (a0)                                        ; 18D74
loc_18D76:
    move.b  #$0,$22(a6)                                 ; 18D76 estado
    lea.l   script_199E0(pc),a0                         ; 18D7C script_199E0
    move.l  a0,$28(a6)                                  ; 18D80 script
    andi.b  #$1,$23(a6)                                 ; 18D84 passo_do_script
    move.b  #$1,$24(a6)                                 ; 18D8A duracao_do_passo
    moveq   #$0,d0                                      ; 18D90
    move.w  d0,$40(a6)                                  ; 18D92 vel_x
    move.w  d0,$44(a6)                                  ; 18D96 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 18D9A vel_z
    move.w  d0,$4a(a6)                                  ; 18D9E alvo_vel_z

elmo_1_estado_00_parado:
    tst.w   $74(a6)                                     ; 18DA2 parametro_de_aparicao
    beq.b   loc_18DCE                                   ; 18DA6
    cmpi.w  #$1000,$74(a6)                              ; 18DA8 parametro_de_aparicao
    bcs.b   loc_18DC2                                   ; 18DAE
    move.w  $74(a6),d0                                  ; 18DB0 parametro_de_aparicao
    andi.w  #$f,d0                                      ; 18DB4
    cmp.w   $ed5a.w,d0                                  ; 18DB8 inimigos_vivos
    bcc.b   loc_18DCA                                   ; 18DBC
    bra.w   inimigo_atualiza                            ; 18DBE
loc_18DC2:
    subq.w  #$1,$74(a6)                                 ; 18DC2 parametro_de_aparicao
    bra.w   inimigo_atualiza                            ; 18DC6
loc_18DCA:
    clr.w   $74(a6)                                     ; 18DCA parametro_de_aparicao
loc_18DCE:
    bsr.w   ia_pode_atacar                              ; 18DCE So no quadro (contador & 7) = +$0F e para dono de vaga.
    tst.w   d3                                          ; 18DD2
    bpl.w   loc_193C4                                   ; 18DD4
    tst.b   $1(a4)                                      ; 18DD8
    bne.w   loc_18DEA                                   ; 18DDC
    jsr     ia_montaria_livre.l                         ; 18DE0 Procura montaria sem dono mais proxima que o jogador.
    bcc.w   inimigo_atualiza                            ; 18DE6
loc_18DEA:
    move.b  #$1,$22(a6)                                 ; 18DEA estado
    clr.b   $23(a6)                                     ; 18DF0 passo_do_script
    move.b  #$1,$24(a6)                                 ; 18DF4 duracao_do_passo
    moveq   #$20,d0                                     ; 18DFA
    move.w  d0,$42(a6)                                  ; 18DFC acel_x
    move.w  d0,$48(a6)                                  ; 18E00 acel_z

elmo_1_estado_01_perseguindo:
    bsr.w   ia_pode_atacar                              ; 18E04 So no quadro (contador & 7) = +$0F e para dono de vaga.
    tst.w   d3                                          ; 18E08
    bpl.w   loc_193C4                                   ; 18E0A
    tst.b   $1(a4)                                      ; 18E0E
    bne.b   loc_18E7A                                   ; 18E12
    jsr     ia_montaria_livre.l                         ; 18E14 Procura montaria sem dono mais proxima que o jogador.
    bcc.w   loc_18D76                                   ; 18E1A
    movea.l a3,a5                                       ; 18E1E
    moveq   #$0,d7                                      ; 18E20
    move.w  $2c(a5),d0                                  ; 18E22
    addq.w  #$4,d0                                      ; 18E26
    sub.w   $2c(a6),d0                                  ; 18E28 x_base
    bcs.w   loc_18F48                                   ; 18E2C
    cmpi.w  #$8,d0                                      ; 18E30
    bcc.w   loc_18F48                                   ; 18E34
    move.w  $30(a5),d0                                  ; 18E38
    addq.w  #$2,d0                                      ; 18E3C
    sub.w   $30(a6),d0                                  ; 18E3E z_base
    bcs.w   loc_18F48                                   ; 18E42
    cmpi.w  #$4,d0                                      ; 18E46
    bcc.w   loc_18F48                                   ; 18E4A
    bset.b  #$2,$0.w(a5)                                ; 18E4E
    move.b  $70(a6),$f0(a5)                             ; 18E54 energia
    move.b  $3f(a6),$bf(a5)                             ; 18E5A variante
    move.b  $b(a6),$8b(a5)                              ; 18E60 paleta
    clr.b   $7b(a6)                                     ; 18E66 vulnerabilidade
    clr.w   $0.w(a6)                                    ; 18E6A flags
    jsr     libera_paleta.l                             ; 18E6E Libera a linha de paleta do objeto.
    jmp     oculta_sprite.l                             ; 18E74
loc_18E7A:
    cmpi.b  #$1,$24(a6)                                 ; 18E7A duracao_do_passo
    bne.w   inimigo_atualiza                            ; 18E80
    move.b  $8(a6),d0                                   ; 18E84 numero_do_slot
    lea.l   $c000.w,a5                                  ; 18E88 objetos
    move.w  #$ffd8,d7                                   ; 18E8C
    cmp.b   $ed5c.w,d0                                  ; 18E90 vaga_p1_esquerda
    beq.w   loc_18F48                                   ; 18E94
    move.w  #$28,d7                                     ; 18E98
    cmp.b   $ed5d.w,d0                                  ; 18E9C vaga_p1_direita
    beq.w   loc_18F48                                   ; 18EA0
    lea.l   $c200.w,a5                                  ; 18EA4 objeto_jogador2
    move.w  #$ffd8,d7                                   ; 18EA8
    cmp.b   $ed5e.w,d0                                  ; 18EAC vaga_p2_esquerda
    beq.w   loc_18F48                                   ; 18EB0
    move.w  #$28,d7                                     ; 18EB4
    cmp.b   $ed5f.w,d0                                  ; 18EB8 vaga_p2_direita
    beq.w   loc_18F48                                   ; 18EBC
    moveq   #$0,d7                                      ; 18EC0
    move.w  #$2,d0                                      ; 18EC2
    move.w  #$6,d3                                      ; 18EC6
    lea.l   $ed5c.w,a0                                  ; 18ECA vaga_p1_esquerda
    lea.l   $c200.w,a3                                  ; 18ECE objeto_jogador2
    lea.l   $c000.w,a5                                  ; 18ED2 objetos
    cmpi.b  #$2,$1(a4)                                  ; 18ED6
    beq.b   loc_18EF2                                   ; 18EDC
    move.w  #$6,d0                                      ; 18EDE
    move.w  #$2,d3                                      ; 18EE2
    lea.l   $ed5e.w,a0                                  ; 18EE6 vaga_p2_esquerda
    lea.l   $c000.w,a3                                  ; 18EEA objetos
    lea.l   $c200.w,a5                                  ; 18EEE objeto_jogador2
loc_18EF2:
    tst.w   (a4,d0.w)                                   ; 18EF2
    bmi.b   loc_18F00                                   ; 18EF6
    tst.b   (a0)+                                       ; 18EF8
    beq.b   loc_18F48                                   ; 18EFA
    tst.b   (a0)+                                       ; 18EFC
    beq.b   loc_18F48                                   ; 18EFE
loc_18F00:
    movea.l a3,a5                                       ; 18F00
    move.w  $2c(a5),d1                                  ; 18F02
    sub.w   $2c(a6),d1                                  ; 18F06 x_base
    move.w  $30(a5),d2                                  ; 18F0A
    sub.w   $30(a6),d2                                  ; 18F0E z_base
    move.l  (a4,d3.w),d0                                ; 18F12
    lea.l   loc_19894(pc),a1                            ; 18F16
    moveq   #$0,d3                                      ; 18F1A
    move.b  $3d(a6),d3                                  ; 18F1C temperamento
    add.w   d3,d3                                       ; 18F20
    add.b   $8(a6),d3                                   ; 18F22 numero_do_slot
    andi.w  #$e,d3                                      ; 18F26
    move.w  (a1,d3.w),d3                                ; 18F2A
    sub.l   d0,d3                                       ; 18F2E
    bcs.b   loc_18FA6                                   ; 18F30
    neg.w   d1                                          ; 18F32
    neg.w   d2                                          ; 18F34
    cmpi.w  #$200,d3                                    ; 18F36
    bcc.b   loc_18FA6                                   ; 18F3A
    clr.w   $44(a6)                                     ; 18F3C alvo_vel_x
    clr.w   $4a(a6)                                     ; 18F40 alvo_vel_z
    bra.w   loc_19062                                   ; 18F44
loc_18F48:
    move.w  $2c(a5),d1                                  ; 18F48
    add.w   d7,d1                                       ; 18F4C
    sub.w   $2c(a6),d1                                  ; 18F4E x_base
    move.w  $30(a5),d2                                  ; 18F52
    tst.w   d7                                          ; 18F56
    bne.b   loc_18F60                                   ; 18F58
    bset.b  #$7,$d(a6)                                  ; 18F5A
loc_18F60:
    sub.w   $30(a6),d2                                  ; 18F60 z_base
    move.w  d2,d3                                       ; 18F64
    bpl.b   loc_18F6A                                   ; 18F66
    neg.w   d3                                          ; 18F68
loc_18F6A:
    cmpi.w  #$3,d3                                      ; 18F6A
    bcc.b   loc_18FA6                                   ; 18F6E
    tst.w   d7                                          ; 18F70
    beq.b   loc_18FA6                                   ; 18F72
    bpl.b   loc_18F7C                                   ; 18F74
    move.w  d1,d3                                       ; 18F76
    bmi.b   loc_18FA6                                   ; 18F78
    bra.b   loc_18F82                                   ; 18F7A
loc_18F7C:
    move.w  d1,d3                                       ; 18F7C
    bpl.b   loc_18FA6                                   ; 18F7E
    neg.w   d3                                          ; 18F80
loc_18F82:
    cmpi.w  #$60,d3                                     ; 18F82
    bcs.b   loc_18FA6                                   ; 18F86
    tst.b   $64(a6)                                     ; 18F88 espera
    bne.b   loc_18FA6                                   ; 18F8C
    move.w  $ed32.w,d4                                  ; 18F8E camera_x
    addi.w  #$a0,d4                                     ; 18F92
    sub.w   $2c(a6),d4                                  ; 18F96 x_base
    bpl.b   loc_18F9E                                   ; 18F9A
    neg.w   d4                                          ; 18F9C
loc_18F9E:
    cmpi.w  #$80,d4                                     ; 18F9E
    bcs.w   loc_1913E                                   ; 18FA2
loc_18FA6:
    moveq   #$0,d6                                      ; 18FA6
    tst.w   d7                                          ; 18FA8
    bmi.b   loc_18FB2                                   ; 18FAA
    bne.b   loc_18FBE                                   ; 18FAC
    tst.w   d1                                          ; 18FAE
    bpl.b   loc_18FBE                                   ; 18FB0
loc_18FB2:
    bsr.b   ia_direcao                                  ; 18FB2 Direcao de perseguicao em 16 combinacoes ($198A4).
    tst.w   d0                                          ; 18FB4
    bmi.w   loc_19128                                   ; 18FB6
    bra.w   loc_19062                                   ; 18FBA
loc_18FBE:
    neg.w   d1                                          ; 18FBE
    bsr.b   ia_direcao                                  ; 18FC0 Direcao de perseguicao em 16 combinacoes ($198A4).
    tst.w   d0                                          ; 18FC2
    bmi.w   loc_19128                                   ; 18FC4
    neg.w   $44(a6)                                     ; 18FC8 alvo_vel_x
    bra.w   loc_19062                                   ; 18FCC

* Direcao de perseguicao em 16 combinacoes ($198A4).
ia_direcao:
    tst.w   d1                                          ; 18FD0
    bpl.b   sub_1901A                                   ; 18FD2
    tst.b   $64(a6)                                     ; 18FD4 espera
    beq.b   loc_18FE4                                   ; 18FD8
    bsr.w   sub_1901A                                   ; 18FDA
    neg.w   $44(a6)                                     ; 18FDE alvo_vel_x
    rts                                                 ; 18FE2
loc_18FE4:
    neg.w   d1                                          ; 18FE4
    cmpi.w  #$10,d1                                     ; 18FE6
    bcc.b   loc_18FFA                                   ; 18FEA
    tst.w   d7                                          ; 18FEC
    beq.b   loc_18FFA                                   ; 18FEE
    tst.w   d2                                          ; 18FF0
    beq.b   sub_1901A                                   ; 18FF2
    bset.b  #$1,d6                                      ; 18FF4
    bra.b   loc_1901E                                   ; 18FF8
loc_18FFA:
    bset.b  #$1,d6                                      ; 18FFA
    move.w  d2,d3                                       ; 18FFE
    bpl.b   loc_19004                                   ; 19000
    neg.w   d3                                          ; 19002
loc_19004:
    tst.b   d7                                          ; 19004
    beq.b   loc_1901E                                   ; 19006
    cmpi.w  #$10,d3                                     ; 19008
    bcs.b   loc_19016                                   ; 1900C
    cmpi.w  #$80,d1                                     ; 1900E
    bcc.b   loc_1905E                                   ; 19012
    bra.b   loc_1902E                                   ; 19014
loc_19016:
    neg.w   d2                                          ; 19016
    bra.b   loc_19022                                   ; 19018

sub_1901A:
    bset.b  #$0,d6                                      ; 1901A
loc_1901E:
    tst.w   d2                                          ; 1901E
    beq.b   loc_1902E                                   ; 19020
loc_19022:
    bpl.b   loc_1902A                                   ; 19022
    bset.b  #$2,d6                                      ; 19024
    bra.b   loc_1902E                                   ; 19028
loc_1902A:
    bset.b  #$3,d6                                      ; 1902A
loc_1902E:
    lea.l   loc_198A4.l,a0                              ; 1902E
    andi.w  #$f,d6                                      ; 19034
    add.w   d6,d6                                       ; 19038
    add.w   d6,d6                                       ; 1903A
    adda.w  d6,a0                                       ; 1903C
    move.w  (a0)+,d0                                    ; 1903E
    move.w  (a0)+,d6                                    ; 19040
    btst.b  #$3,$0.w(a6)                                ; 19042 flags
    bne.b   loc_19052                                   ; 19048
    add.w   d0,d0                                       ; 1904A
    add.w   d0,d0                                       ; 1904C
    add.w   d6,d6                                       ; 1904E
    add.w   d6,d6                                       ; 19050
loc_19052:
    move.w  d0,$44(a6)                                  ; 19052 alvo_vel_x
    move.w  d6,$4a(a6)                                  ; 19056 alvo_vel_z
    moveq   #$0,d0                                      ; 1905A
    rts                                                 ; 1905C
loc_1905E:
    moveq   #-$1,d0                                     ; 1905E
    rts                                                 ; 19060
loc_19062:
    move.b  $58(a6),d0                                  ; 19062 colisao
    andi.w  #$c0,d0                                     ; 19066
    beq.b   loc_19086                                   ; 1906A
    move.w  $40(a6),d1                                  ; 1906C vel_x
    btst.b  #$6,d0                                      ; 19070
    bne.b   loc_19078                                   ; 19074
    neg.w   d1                                          ; 19076
loc_19078:
    tst.w   d1                                          ; 19078
    bmi.b   loc_19086                                   ; 1907A
    cmpi.w  #$41,$66(a6)                                ; 1907C altura_do_degrau
    bcs.w   loc_1924C                                   ; 19082
loc_19086:
    moveq   #$0,d1                                      ; 19086
    move.w  $2c(a5),d0                                  ; 19088
    sub.w   $2c(a6),d0                                  ; 1908C x_base
    beq.b   loc_190B4                                   ; 19090
    tst.w   d0                                          ; 19092
    bpl.b   loc_190A6                                   ; 19094
    bset.b  #$7,$c(a6)                                  ; 19096 direcao(b7)/costas(b4)
    tst.w   $44(a6)                                     ; 1909C alvo_vel_x
    bmi.b   loc_190B4                                   ; 190A0
    moveq   #$1,d1                                      ; 190A2
    bra.b   loc_190B4                                   ; 190A4
loc_190A6:
    bclr.b  #$7,$c(a6)                                  ; 190A6 direcao(b7)/costas(b4)
    tst.w   $44(a6)                                     ; 190AC alvo_vel_x
    bpl.b   loc_190B4                                   ; 190B0
    moveq   #$1,d1                                      ; 190B2
loc_190B4:
    bset.b  #$4,$c(a6)                                  ; 190B4 direcao(b7)/costas(b4)
    move.w  $30(a5),d0                                  ; 190BA
    addq.w  #$4,d0                                      ; 190BE
    sub.w   $30(a6),d0                                  ; 190C0 z_base
    bpl.b   loc_190CC                                   ; 190C4
    bclr.b  #$4,$c(a6)                                  ; 190C6 direcao(b7)/costas(b4)
loc_190CC:
    btst.b  #$4,$c(a6)                                  ; 190CC direcao(b7)/costas(b4)
    beq.b   loc_190E8                                   ; 190D2
    lea.l   script_19A04(pc),a0                         ; 190D4 script_19A04
    tst.w   $4a(a6)                                     ; 190D8 alvo_vel_z
    bmi.b   loc_190E2                                   ; 190DC
    tst.w   d1                                          ; 190DE
    beq.b   loc_190FA                                   ; 190E0
loc_190E2:
    lea.l   script_19A58(pc),a0                         ; 190E2 script_19A58
    bra.b   loc_190FA                                   ; 190E6
loc_190E8:
    lea.l   script_19AAC(pc),a0                         ; 190E8 script_19AAC
    tst.w   $4a(a6)                                     ; 190EC alvo_vel_z
    bpl.b   loc_190F6                                   ; 190F0
    tst.w   d1                                          ; 190F2
    beq.b   loc_190FA                                   ; 190F4
loc_190F6:
    lea.l   script_19B00(pc),a0                         ; 190F6 script_19B00
loc_190FA:
    cmp.b   $25(a6),d1                                  ; 190FA
    beq.b   loc_19108                                   ; 190FE
    neg.b   $23(a6)                                     ; 19100 passo_do_script
    addq.b  #$5,$23(a6)                                 ; 19104 passo_do_script
loc_19108:
    move.b  d1,$25(a6)                                  ; 19108
    move.l  a0,$28(a6)                                  ; 1910C script
    tst.w   $44(a6)                                     ; 19110 alvo_vel_x
    bne.w   inimigo_atualiza                            ; 19114
    tst.w   $4a(a6)                                     ; 19118 alvo_vel_z
    bne.w   inimigo_atualiza                            ; 1911C
    addq.b  #$1,$24(a6)                                 ; 19120 duracao_do_passo
    bra.w   inimigo_atualiza                            ; 19124
loc_19128:
    clr.b   $3c(a6)                                     ; 19128
    move.w  #$40,d0                                     ; 1912C
    neg.w   d7                                          ; 19130
    move.w  #$300,$44(a6)                               ; 19132 alvo_vel_x
    lea.l   script_19B54(pc),a0                         ; 19138 script_19B54
    bra.b   loc_19152                                   ; 1913C
loc_1913E:
    move.b  #$1,$3c(a6)                                 ; 1913E
    move.w  #$ffa0,d0                                   ; 19144
    move.w  #$400,$44(a6)                               ; 19148 alvo_vel_x
    lea.l   script_19BA8(pc),a0                         ; 1914E script_19BA8
loc_19152:
    move.l  a0,$28(a6)                                  ; 19152 script
    bclr.b  #$7,$c(a6)                                  ; 19156 direcao(b7)/costas(b4)
    move.w  #$80,$42(a6)                                ; 1915C acel_x
    tst.w   d7                                          ; 19162
    bmi.b   loc_19172                                   ; 19164
    bset.b  #$7,$c(a6)                                  ; 19166 direcao(b7)/costas(b4)
    neg.w   $44(a6)                                     ; 1916C alvo_vel_x
    neg.w   d0                                          ; 19170
loc_19172:
    add.w   $2c(a5),d0                                  ; 19172
    move.w  d0,$3a(a6)                                  ; 19176
    move.b  #$2,$22(a6)                                 ; 1917A estado
    moveq   #$0,d0                                      ; 19180
    move.w  d0,$46(a6)                                  ; 19182 vel_z
    move.w  d0,$4a(a6)                                  ; 19186 alvo_vel_z
    move.b  d0,$23(a6)                                  ; 1918A passo_do_script
    move.b  #$1,$24(a6)                                 ; 1918E duracao_do_passo

elmo_1_estado_02_investida:
    move.w  $3a(a6),d0                                  ; 19194
    sub.w   $2c(a6),d0                                  ; 19198 x_base
    tst.w   $44(a6)                                     ; 1919C alvo_vel_x
    bmi.b   loc_191A8                                   ; 191A0
    tst.w   d0                                          ; 191A2
    bpl.b   loc_191AC                                   ; 191A4
    bra.b   loc_191CC                                   ; 191A6
loc_191A8:
    tst.w   d0                                          ; 191A8
    bpl.b   loc_191CC                                   ; 191AA
loc_191AC:
    move.b  $58(a6),d0                                  ; 191AC colisao
    andi.w  #$c0,d0                                     ; 191B0
    beq.w   inimigo_atualiza                            ; 191B4
    cmpi.w  #$41,$66(a6)                                ; 191B8 altura_do_degrau
    bcs.w   loc_1924C                                   ; 191BE
    move.b  #$1e,$64(a6)                                ; 191C2 espera
    bra.w   loc_18DEA                                   ; 191C8
loc_191CC:
    tst.b   $3c(a6)                                     ; 191CC
    bne.b   loc_191D6                                   ; 191D0
    bra.w   loc_18DEA                                   ; 191D2
loc_191D6:
    move.b  #$3,$22(a6)                                 ; 191D6 estado
    move.w  #$fd00,$4c(a6)                              ; 191DC vel_y
    clr.b   $23(a6)                                     ; 191E2 passo_do_script
    move.b  #$1,$24(a6)                                 ; 191E6 duracao_do_passo
    lea.l   script_19E24(pc),a0                         ; 191EC script_19E24
    move.l  a0,$28(a6)                                  ; 191F0 script
    bclr.b  #$4,$58(a6)                                 ; 191F4 colisao
    clr.b   $25(a6)                                     ; 191FA

elmo_1_estado_03_salto_da_investida:
    btst.b  #$4,$58(a6)                                 ; 191FE colisao
    bne.b   loc_1922E                                   ; 19204
    tst.b   $25(a6)                                     ; 19206
    bne.b   loc_19226                                   ; 1920A
    move.b  $58(a6),d0                                  ; 1920C colisao
    andi.w  #$c0,d0                                     ; 19210
    bne.b   loc_19226                                   ; 19214
    moveq   #$1,d5                                      ; 19216
    move.l  a5,-(a7)                                    ; 19218
    moveq   #$0,d0                                      ; 1921A
    movea.l (a7)+,a5                                    ; 1921C
    tst.b   d0                                          ; 1921E
    beq.w   inimigo_atualiza                            ; 19220
    bra.b   loc_1922E                                   ; 19224
loc_19226:
    clr.w   $40(a6)                                     ; 19226 vel_x
    clr.w   $44(a6)                                     ; 1922A alvo_vel_x
loc_1922E:
    move.b  #$80,d6                                     ; 1922E
    moveq   #$0,d7                                      ; 19232
    tst.w   $44(a6)                                     ; 19234 alvo_vel_x
    bmi.w   loc_18DEA                                   ; 19238
    move.b  #$40,d6                                     ; 1923C
    bra.w   loc_18DEA                                   ; 19240
    move.b  #$5,$22(a6)                                 ; 19244 estado
    bra.b   loc_19252                                   ; 1924A
loc_1924C:
    move.b  #$4,$22(a6)                                 ; 1924C estado
loc_19252:
    lea.l   script_19E3C(pc),a0                         ; 19252 script_19E3C
    move.l  a0,$28(a6)                                  ; 19256 script
    move.b  #$7,$24(a6)                                 ; 1925A duracao_do_passo
    moveq   #$0,d0                                      ; 19260
    move.b  d0,$23(a6)                                  ; 19262 passo_do_script
    move.w  d0,$40(a6)                                  ; 19266 vel_x
    move.w  d0,$42(a6)                                  ; 1926A acel_x
    move.w  d0,$44(a6)                                  ; 1926E alvo_vel_x
    move.w  d0,$46(a6)                                  ; 19272 vel_z
    move.w  d0,$4a(a6)                                  ; 19276 alvo_vel_z
    move.w  #$10,$42(a6)                                ; 1927A acel_x
    bclr.b  #$4,$58(a6)                                 ; 19280 colisao

elmo_1_estado_04_salto_de_degrau:
    cmpi.b  #$1,$23(a6)                                 ; 19286 passo_do_script
    bcs.w   inimigo_atualiza                            ; 1928C
    bne.b   loc_192B6                                   ; 19290
    cmpi.b  #$1,$24(a6)                                 ; 19292 duracao_do_passo
    bne.w   inimigo_atualiza                            ; 19298
    move.w  #$fa00,d0                                   ; 1929C
    cmpi.b  #$4,$22(a6)                                 ; 192A0 estado
    beq.b   loc_192AC                                   ; 192A6
    move.w  #$f800,d0                                   ; 192A8
loc_192AC:
    move.w  d0,$4c(a6)                                  ; 192AC vel_y
    bclr.b  #$4,$58(a6)                                 ; 192B0 colisao
loc_192B6:
    btst.b  #$4,$58(a6)                                 ; 192B6 colisao
    bne.b   loc_192EC                                   ; 192BC
    move.b  #$ff,$24(a6)                                ; 192BE duracao_do_passo
    move.b  #$2,$23(a6)                                 ; 192C4 passo_do_script
    tst.b   $4c(a6)                                     ; 192CA vel_y
    bmi.b   loc_192D6                                   ; 192CE
    move.b  #$3,$23(a6)                                 ; 192D0 passo_do_script
loc_192D6:
    move.w  #$ff00,d1                                   ; 192D6
    btst.b  #$7,$c(a6)                                  ; 192DA direcao(b7)/costas(b4)
    bne.b   loc_192E4                                   ; 192E0
    neg.w   d1                                          ; 192E2
loc_192E4:
    move.w  d1,$44(a6)                                  ; 192E4 alvo_vel_x
    bra.w   inimigo_atualiza                            ; 192E8
loc_192EC:
    cmpi.b  #$4,$23(a6)                                 ; 192EC passo_do_script
    beq.b   loc_1931C                                   ; 192F2
    move.b  #$4,$22(a6)                                 ; 192F4 estado
    lea.l   script_19E3C(pc),a0                         ; 192FA script_19E3C
    move.l  a0,$28(a6)                                  ; 192FE script
    move.b  #$4,$23(a6)                                 ; 19302 passo_do_script
    move.b  #$7,$24(a6)                                 ; 19308 duracao_do_passo
    moveq   #$0,d0                                      ; 1930E
    move.w  d0,$40(a6)                                  ; 19310 vel_x
    move.w  d0,$42(a6)                                  ; 19314 acel_x
    move.w  d0,$44(a6)                                  ; 19318 alvo_vel_x
loc_1931C:
    cmpi.b  #$1,$24(a6)                                 ; 1931C duracao_do_passo
    beq.w   loc_18D76                                   ; 19322
    bra.w   inimigo_atualiza                            ; 19326
loc_1932A:
    move.b  #$19,$22(a6)                                ; 1932A estado
    lea.l   script_19E84(pc),a0                         ; 19330 script_19E84
    move.l  a0,$28(a6)                                  ; 19334 script
    move.b  #$1,$24(a6)                                 ; 19338 duracao_do_passo
    moveq   #$0,d0                                      ; 1933E
    move.b  d0,$23(a6)                                  ; 19340 passo_do_script
    move.w  d0,$40(a6)                                  ; 19344 vel_x
    move.w  d0,$42(a6)                                  ; 19348 acel_x
    move.w  d0,$44(a6)                                  ; 1934C alvo_vel_x
    move.w  d0,$46(a6)                                  ; 19350 vel_z
    move.w  d0,$48(a6)                                  ; 19354 acel_z
    move.w  d0,$4a(a6)                                  ; 19358 alvo_vel_z

elmo_1_estado_25_pulo_contra_montado:
    cmpi.b  #$1,$23(a6)                                 ; 1935C passo_do_script
    bcs.w   inimigo_atualiza                            ; 19362
    bne.b   loc_1937E                                   ; 19366
    cmpi.b  #$1,$24(a6)                                 ; 19368 duracao_do_passo
    bne.w   inimigo_atualiza                            ; 1936E
    move.w  #$fc00,$4c(a6)                              ; 19372 vel_y
    bclr.b  #$4,$58(a6)                                 ; 19378 colisao
loc_1937E:
    btst.b  #$4,$58(a6)                                 ; 1937E colisao
    bne.w   loc_18D76                                   ; 19384
    bra.w   inimigo_atualiza                            ; 19388

* So no quadro (contador & 7) = +$0F e para dono de vaga.
ia_pode_atacar:
    move.w  $ec2a.w,d0                                  ; 1938C contador_de_quadros
    andi.w  #$7,d0                                      ; 19390
    cmp.b   $f(a6),d0                                   ; 19394 fase_de_decisao
    bne.b   loc_193B6                                   ; 19398
    move.b  $8(a6),d0                                   ; 1939A numero_do_slot
    cmp.b   $ed5c.w,d0                                  ; 1939E vaga_p1_esquerda
    beq.b   loc_193BA                                   ; 193A2
    cmp.b   $ed5d.w,d0                                  ; 193A4 vaga_p1_direita
    beq.b   loc_193BA                                   ; 193A8
    cmp.b   $ed5e.w,d0                                  ; 193AA vaga_p2_esquerda
    beq.b   loc_193BA                                   ; 193AE
    cmp.b   $ed5f.w,d0                                  ; 193B0 vaga_p2_direita
    beq.b   loc_193BA                                   ; 193B4
loc_193B6:
    moveq   #-$1,d3                                     ; 193B6
    rts                                                 ; 193B8
loc_193BA:
    lea.l   tabela_de_alcance_dos_golpes_elmo_1(pc),a1  ; 193BA tabela_de_alcance_dos_golpes_elmo_1
    jmp     ia_escolhe_ataque.l                         ; 193BE
loc_193C4:
    move.b  $3d(a6),d0                                  ; 193C4 temperamento
    andi.b  #$3,d0                                      ; 193C8
    bne.b   loc_193D6                                   ; 193CC
    tst.b   $1(a5)                                      ; 193CE
    bne.w   loc_1932A                                   ; 193D2
loc_193D6:
    lea.l   tabela_de_golpes_elmo_1(pc),a0              ; 193D6 tabela_de_golpes_elmo_1
    add.w   d3,d3                                       ; 193DA
    add.w   d3,d3                                       ; 193DC
    movea.l (a0,d3.w),a0                                ; 193DE
    jmp     (a0)                                        ; 193E2

elmo_1_golpe_0:
    cmpi.b  #$11,$22(a6)                                ; 193E4 estado
    beq.b   elmo_1_golpe_1                              ; 193EA
    move.b  #$10,$22(a6)                                ; 193EC estado
    lea.l   script_19BFC(pc),a0                         ; 193F2 script_19BFC
    bra.b   loc_19420                                   ; 193F6

elmo_1_golpe_1:
    move.b  #$12,$22(a6)                                ; 193F8 estado
    lea.l   script_19D20(pc),a0                         ; 193FE script_19D20
    bra.b   loc_19420                                   ; 19402

elmo_1_golpe_2:
    move.b  #$15,$22(a6)                                ; 19404 estado
    lea.l   script_19D9A(pc),a0                         ; 1940A script_19D9A
    bra.b   loc_19420                                   ; 1940E
    move.b  #$18,$22(a6)                                ; 19410 estado
    bchg.b  #$7,$c(a6)                                  ; 19416 direcao(b7)/costas(b4)
    lea.l   loc_19E1C(pc),a0                            ; 1941C
loc_19420:
    move.l  a0,$28(a6)                                  ; 19420 script
    move.b  #$1,$24(a6)                                 ; 19424 duracao_do_passo
    moveq   #$0,d0                                      ; 1942A
    move.b  d0,$23(a6)                                  ; 1942C passo_do_script
    move.w  d0,$40(a6)                                  ; 19430 vel_x
    move.w  d0,$42(a6)                                  ; 19434 acel_x
    move.w  d0,$44(a6)                                  ; 19438 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 1943C vel_z
    move.w  d0,$48(a6)                                  ; 19440 acel_z
    move.w  d0,$4a(a6)                                  ; 19444 alvo_vel_z
    move.b  #$98,$3e(a6)                                ; 19448 som_do_golpe

elmo_1_estado_16_ataque_1:
    tst.b   $23(a6)                                     ; 1944E passo_do_script
    bne.w   inimigo_atualiza                            ; 19452
    cmpi.b  #$2,$24(a6)                                 ; 19456 duracao_do_passo
    bcs.w   inimigo_atualiza                            ; 1945C
    beq.w   loc_18D76                                   ; 19460
    bsr.w   ia_pode_atacar                              ; 19464 So no quadro (contador & 7) = +$0F e para dono de vaga.
    tst.w   d3                                          ; 19468
    bpl.w   loc_193C4                                   ; 1946A
    bra.w   inimigo_atualiza                            ; 1946E

elmo_1_reacao_00:
    cmpi.b  #$2,$7b(a6)                                 ; 19472 vulnerabilidade
    bcc.w   elmo_1_reacao_04                            ; 19478
    tst.b   $70(a6)                                     ; 1947C energia
    beq.w   elmo_1_reacao_04                            ; 19480
    moveq   #-$6d,d0                                    ; 19484
    tst.b   $7b(a6)                                     ; 19486 vulnerabilidade
    bne.b   elmo_1_reacao_01                            ; 1948A
    move.b  #$6,$22(a6)                                 ; 1948C estado
    lea.l   script_19EFE(pc),a0                         ; 19492 script_19EFE
    bra.b   loc_194C6                                   ; 19496

elmo_1_reacao_01:
    moveq   #-$6d,d0                                    ; 19498
    move.b  #$2,$79(a6)                                 ; 1949A golpe_recebido
    move.b  #$7,$22(a6)                                 ; 194A0 estado
    lea.l   script_19F2E(pc),a0                         ; 194A6 script_19F2E
    bra.b   loc_194C6                                   ; 194AA

elmo_1_reacao_02:
    moveq   #-$6c,d0                                    ; 194AC
    move.b  #$8,$22(a6)                                 ; 194AE estado
    lea.l   script_19F5E(pc),a0                         ; 194B4 script_19F5E
    bra.b   loc_194C6                                   ; 194B8

elmo_1_reacao_03:
    moveq   #-$6c,d0                                    ; 194BA
    move.b  #$9,$22(a6)                                 ; 194BC estado
    lea.l   script_19F5E(pc),a0                         ; 194C2 script_19F5E
loc_194C6:
    move.b  $79(a6),$7b(a6)                             ; 194C6 golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                     ; 194CC golpe_recebido
    move.l  a0,$28(a6)                                  ; 194D0 script
    jsr     toca_som.l                                  ; 194D4 Poe o comando D0 na fila $EC40.
    clr.b   $23(a6)                                     ; 194DA passo_do_script
    move.b  #$1,$24(a6)                                 ; 194DE duracao_do_passo
    moveq   #$0,d0                                      ; 194E4
    move.w  d0,$40(a6)                                  ; 194E6 vel_x
    move.w  d0,$44(a6)                                  ; 194EA alvo_vel_x
    move.w  d0,$46(a6)                                  ; 194EE vel_z
    move.w  d0,$4a(a6)                                  ; 194F2 alvo_vel_z
    move.b  $7a(a6),d0                                  ; 194F6
    jmp     desconta_energia.l                          ; 194FA

elmo_1_estado_06_atingido_1:
    tst.b   $23(a6)                                     ; 19500 passo_do_script
    bne.w   inimigo_atualiza                            ; 19504
    cmpi.b  #$2,$24(a6)                                 ; 19508 duracao_do_passo
    bne.w   inimigo_atualiza                            ; 1950E
    clr.b   $7b(a6)                                     ; 19512 vulnerabilidade
    bra.w   loc_18D76                                   ; 19516

elmo_1_reacao_04:
    move.b  #$ff,$79(a6)                                ; 1951A golpe_recebido
    move.b  #$a,$22(a6)                                 ; 19520 estado
    lea.l   script_19F82(pc),a0                         ; 19526 script_19F82
    bra.b   loc_1953C                                   ; 1952A
    move.b  #$ff,$79(a6)                                ; 1952C golpe_recebido
    move.b  #$b,$22(a6)                                 ; 19532 estado
    lea.l   script_19F82(pc),a0                         ; 19538 script_19F82
loc_1953C:
    move.b  $79(a6),$7b(a6)                             ; 1953C golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                     ; 19542 golpe_recebido
    move.l  a0,$28(a6)                                  ; 19546 script
    clr.b   $23(a6)                                     ; 1954A passo_do_script
    move.b  #$1,$24(a6)                                 ; 1954E duracao_do_passo
    moveq   #$0,d0                                      ; 19554
    move.w  d0,$46(a6)                                  ; 19556 vel_z
    move.w  d0,$4a(a6)                                  ; 1955A alvo_vel_z
    move.w  #$fe80,d1                                   ; 1955E
    btst.b  #$7,$c(a6)                                  ; 19562 direcao(b7)/costas(b4)
    beq.b   loc_1956C                                   ; 19568
    neg.w   d1                                          ; 1956A
loc_1956C:
    move.w  #$fc00,$4c(a6)                              ; 1956C vel_y
    move.w  d1,$40(a6)                                  ; 19572 vel_x
    move.w  d1,$44(a6)                                  ; 19576 alvo_vel_x
    bclr.b  #$4,$58(a6)                                 ; 1957A colisao
    move.b  $7a(a6),d0                                  ; 19580
    jsr     desconta_energia.l                          ; 19584 Desconta D0 da energia +$70.
    moveq   #-$6b,d0                                    ; 1958A
    jsr     toca_som.l                                  ; 1958C Poe o comando D0 na fila $EC40.
    tst.b   $70(a6)                                     ; 19592 energia
    bne.b   loc_1959E                                   ; 19596
    moveq   #$1,d1                                      ; 19598
    bsr.b   sub_195E2                                   ; 1959A
    moveq   #$54,d0                                     ; 1959C
loc_1959E:
    jmp     toca_som.l                                  ; 1959E

elmo_1_estado_10_derrubado_1:
    btst.b  #$4,$58(a6)                                 ; 195A4 colisao
    bne.w   loc_196A4                                   ; 195AA
    bra.w   inimigo_atualiza                            ; 195AE

* Libera o registro e conta a derrota.
ia_perde_registro:
    movea.w $38(a6),a0                                  ; 195B2 registro_de_ia
    clr.b   $1(a0)                                      ; 195B6
    moveq   #-$1,d0                                     ; 195BA
    move.l  d0,$2(a0)                                   ; 195BC
    move.l  d0,$6(a0)                                   ; 195C0
    clr.b   $5b(a6)                                     ; 195C4
    cmpi.b  #$1,$ec28.w                                 ; 195C8
    bne.b   loc_195D2                                   ; 195CE
    bsr.b   sub_195E2                                   ; 195D0
loc_195D2:
    move.b  #$1,$5b(a6)                                 ; 195D2
    cmpi.b  #$1,$ec29.w                                 ; 195D8
    beq.b   sub_195E2                                   ; 195DE
    rts                                                 ; 195E0

sub_195E2:
    lea.l   $e03a.w,a0                                  ; 195E2
    tst.b   $5b(a6)                                     ; 195E6
    beq.b   loc_195F0                                   ; 195EA
    lea.l   $e0ba.w,a0                                  ; 195EC
loc_195F0:
    moveq   #$0,d0                                      ; 195F0
    move.b  $ed4a.w,d0                                  ; 195F2 fase
    add.w   d0,d0                                       ; 195F6
    add.b   d1,(a0,d0.w)                                ; 195F8
    rts                                                 ; 195FC

elmo_1_reacao_06:
    move.b  #$ff,$7b(a6)                                ; 195FE vulnerabilidade
    clr.b   $79(a6)                                     ; 19604 golpe_recebido
    move.b  #$c,$22(a6)                                 ; 19608 estado
    lea.l   script_19FCA(pc),a0                         ; 1960E script_19FCA
    move.l  a0,$28(a6)                                  ; 19612 script
    clr.b   $23(a6)                                     ; 19616 passo_do_script
    move.b  #$d,$24(a6)                                 ; 1961A duracao_do_passo
    moveq   #$0,d0                                      ; 19620
    move.w  d0,$40(a6)                                  ; 19622 vel_x
    move.w  d0,$44(a6)                                  ; 19626 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 1962A vel_z
    move.w  d0,$4a(a6)                                  ; 1962E alvo_vel_z
    rts                                                 ; 19632

elmo_1_estado_12_arremessado:
    cmpi.b  #$4,$23(a6)                                 ; 19634 passo_do_script
    beq.b   loc_19674                                   ; 1963A
    bcs.w   inimigo_atualiza                            ; 1963C
    btst.b  #$4,$58(a6)                                 ; 19640 colisao
    beq.w   inimigo_atualiza                            ; 19646
    moveq   #$4,d0                                      ; 1964A
    jsr     desconta_energia.l                          ; 1964C Desconta D0 da energia +$70.
    bchg.b  #$7,$c(a6)                                  ; 19652 direcao(b7)/costas(b4)
    tst.b   $70(a6)                                     ; 19658 energia
    bne.w   loc_196A4                                   ; 1965C
    moveq   #$1,d1                                      ; 19660
    jsr     sub_195E2.l                                 ; 19662
    moveq   #$54,d0                                     ; 19668
    jsr     toca_som.l                                  ; 1966A Poe o comando D0 na fila $EC40.
    bra.w   loc_196A4                                   ; 19670
loc_19674:
    move.w  #$ffe0,d0                                   ; 19674
    move.w  #$fd00,d1                                   ; 19678
    btst.b  #$7,$c(a6)                                  ; 1967C direcao(b7)/costas(b4)
    beq.b   loc_19688                                   ; 19682
    neg.w   d0                                          ; 19684
    neg.w   d1                                          ; 19686
loc_19688:
    add.w   d0,$10(a6)                                  ; 19688 x
    subi.w  #$30,$18(a6)                                ; 1968C y
    move.w  #$fe00,$4c(a6)                              ; 19692 vel_y
    move.w  d1,$40(a6)                                  ; 19698 vel_x
    move.w  d1,$44(a6)                                  ; 1969C alvo_vel_x
    bra.w   inimigo_atualiza                            ; 196A0
loc_196A4:
    move.b  #$1,$eca5.w                                 ; 196A4
    tst.b   $70(a6)                                     ; 196AA energia
    beq.w   soldado_morre                               ; 196AE
    move.b  #$ff,$7b(a6)                                ; 196B2 vulnerabilidade
    clr.b   $79(a6)                                     ; 196B8 golpe_recebido
    move.b  #$d,$22(a6)                                 ; 196BC estado
    lea.l   script_1A02A(pc),a0                         ; 196C2 script_1A02A
    move.l  a0,$28(a6)                                  ; 196C6 script
    clr.b   $23(a6)                                     ; 196CA passo_do_script
    move.b  #$1,$24(a6)                                 ; 196CE duracao_do_passo
    moveq   #$0,d0                                      ; 196D4
    move.w  d0,$40(a6)                                  ; 196D6 vel_x
    move.w  d0,$44(a6)                                  ; 196DA alvo_vel_x
    move.w  d0,$46(a6)                                  ; 196DE vel_z
    move.w  d0,$4a(a6)                                  ; 196E2 alvo_vel_z
    moveq   #-$69,d0                                    ; 196E6
    jmp     toca_som.l                                  ; 196E8

elmo_1_estado_13_levantando:
    tst.b   $23(a6)                                     ; 196EE passo_do_script
    bne.w   inimigo_atualiza                            ; 196F2
    cmpi.b  #$2,$24(a6)                                 ; 196F6 duracao_do_passo
    bne.w   inimigo_atualiza                            ; 196FC
    clr.b   $7b(a6)                                     ; 19700 vulnerabilidade
    bra.w   loc_18D76                                   ; 19704

* Estado de morte.
soldado_morre:
    move.b  #$ff,$7b(a6)                                ; 19708 vulnerabilidade
    clr.b   $79(a6)                                     ; 1970E golpe_recebido
    move.b  #$e,$22(a6)                                 ; 19712 estado
    lea.l   script_1A05A(pc),a0                         ; 19718 script_1A05A
    move.l  a0,$28(a6)                                  ; 1971C script
    clr.b   $23(a6)                                     ; 19720 passo_do_script
    move.b  #$1,$24(a6)                                 ; 19724 duracao_do_passo
    moveq   #$0,d0                                      ; 1972A
    move.w  d0,$40(a6)                                  ; 1972C vel_x
    move.w  d0,$44(a6)                                  ; 19730 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 19734 vel_z
    move.w  d0,$4a(a6)                                  ; 19738 alvo_vel_z
    moveq   #-$69,d0                                    ; 1973C
    jmp     toca_som.l                                  ; 1973E

elmo_1_estado_14_morrendo:
    tst.b   $23(a6)                                     ; 19744 passo_do_script
    beq.w   inimigo_atualiza                            ; 19748
    bsr.b   sub_19750                                   ; 1974C
    bra.b   elmo_1_estado_15_sumindo                    ; 1974E

sub_19750:
    move.b  #$ff,$7b(a6)                                ; 19750 vulnerabilidade
    clr.b   $79(a6)                                     ; 19756 golpe_recebido
    move.b  #$f,$22(a6)                                 ; 1975A estado
    lea.l   script_1A07E(pc),a0                         ; 19760 script_1A07E
    move.l  a0,$28(a6)                                  ; 19764 script
    clr.b   $23(a6)                                     ; 19768 passo_do_script
    move.b  #$1,$24(a6)                                 ; 1976C duracao_do_passo
    moveq   #$0,d0                                      ; 19772
    move.w  d0,$40(a6)                                  ; 19774 vel_x
    move.w  d0,$44(a6)                                  ; 19778 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 1977C vel_z
    move.w  d0,$4a(a6)                                  ; 19780 alvo_vel_z
    subq.w  #$1,$ed5a.w                                 ; 19784 inimigos_vivos
    move.b  $b(a6),$3f(a6)                              ; 19788 paleta; variante
    move.b  #$1e,$26(a6)                                ; 1978E temporizador
    rts                                                 ; 19794

elmo_1_estado_15_sumindo:
    btst.b  #$3,$0.w(a6)                                ; 19796 flags
    beq.b   loc_197D8                                   ; 1979C
    tst.b   $26(a6)                                     ; 1979E temporizador
    beq.w   inimigo_atualiza                            ; 197A2
    subq.b  #$1,$26(a6)                                 ; 197A6 temporizador
    bne.b   loc_197B4                                   ; 197AA
    move.b  #$97,$b(a6)                                 ; 197AC paleta
    bra.b   loc_197C8                                   ; 197B2
loc_197B4:
    move.b  $3f(a6),$b(a6)                              ; 197B4 variante; paleta
    btst.b  #$0,$26(a6)                                 ; 197BA temporizador
    bne.b   loc_197C8                                   ; 197C0
    move.b  #$0,$b(a6)                                  ; 197C2 paleta
loc_197C8:
    jsr     libera_paleta.l                             ; 197C8 Libera a linha de paleta do objeto.
    jsr     aloca_paleta.l                              ; 197CE Procura ou carrega a paleta +$0B numa das linhas do hardware.
    bra.w   inimigo_atualiza                            ; 197D4
loc_197D8:
    clr.b   $7b(a6)                                     ; 197D8 vulnerabilidade
    clr.w   $0.w(a6)                                    ; 197DC flags
    jsr     libera_paleta.l                             ; 197E0 Libera a linha de paleta do objeto.
    jmp     oculta_sprite.l                             ; 197E6

* Fisica, cenario, script, golpe e desenho.
inimigo_atualiza:
    jsr     acelera_x.l                                 ; 197EC Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z.l                                 ; 197F2 Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade.l                                 ; 197F8 Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao.l                           ; 197FE Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     colisao_cenario.l                           ; 19804 Compara com o mapa de alturas.
    jsr     ia_distancias.l                             ; 1980A Distancia ao quadrado ate cada jogador e escolha do alvo.
    jsr     ia_montaria_livre.l                         ; 19810 Procura montaria sem dono mais proxima que o jogador.
    jsr     script_com_caixa_salvando.l                 ; 19816 Salva a posicao base e cai em $BD66.
    jsr     toca_som_do_golpe.l                         ; 1981C Toca +$3E no segundo passo do script.
    cmpi.b  #$17,$22(a6)                                ; 19822 estado
    beq.b   loc_1984C                                   ; 19828
    jsr     sub_0ADB2.l                                 ; 1982A
    tst.b   d0                                          ; 19830
    beq.b   loc_1985A                                   ; 19832
    cmpi.b  #$10,$22(a6)                                ; 19834 estado
    bne.b   loc_1984C                                   ; 1983A
    move.b  #$11,$22(a6)                                ; 1983C estado
    lea.l   script_19CA6(pc),a0                         ; 19842 script_19CA6
    move.l  a0,$28(a6)                                  ; 19846 script
    bra.b   loc_1985A                                   ; 1984A
loc_1984C:
    cmpi.b  #$3,$22(a6)                                 ; 1984C estado
    bne.b   loc_1985A                                   ; 19852
    move.b  #$1,$25(a6)                                 ; 19854
loc_1985A:
    jmp     desenha_base_centro.l                       ; 1985A
    cmpi.b  #$e,$22(a6)                                 ; 19860 estado
    bne.b   loc_19876                                   ; 19866
    btst.b  #$0,$24(a6)                                 ; 19868 duracao_do_passo
    beq.b   loc_19876                                   ; 1986E
    jmp     oculta_sprite.l                             ; 19870
loc_19876:
    jmp     desenha_base_centro.l                       ; 19876
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 1987C
    dc.w    $4E71,$4E71,$4E71,$4E71                     ; 1988C
loc_19894:
    dc.w    $5100,$3100,$4100,$2100,$1900,$3900,$2900,$4900; 19894
loc_198A4:
    dc.w    $0000,$0000,$0080,$0000,$FF80,$0000,$0000,$0000; 198A4
    dc.w    $0000,$FF80,$005A,$FFA6,$FFA6,$FFA6,$0000,$0000; 198B4
    dc.w    $0000,$0080,$005A,$005A,$FFA6,$005A,$0000,$0000; 198C4
    dc.w    $0000,$0000,$0000,$0000,$0000,$0000,$0000,$0000; 198D4
tabela_de_estados_elmo_1:
    dc.l    elmo_1_estado_00_parado
    dc.l    elmo_1_estado_01_perseguindo
    dc.l    elmo_1_estado_02_investida
    dc.l    elmo_1_estado_03_salto_da_investida
    dc.l    elmo_1_estado_04_salto_de_degrau
    dc.l    elmo_1_estado_04_salto_de_degrau
    dc.l    elmo_1_estado_06_atingido_1
    dc.l    elmo_1_estado_06_atingido_1
    dc.l    elmo_1_estado_06_atingido_1
    dc.l    elmo_1_estado_06_atingido_1
    dc.l    elmo_1_estado_10_derrubado_1
    dc.l    elmo_1_estado_10_derrubado_1
    dc.l    elmo_1_estado_12_arremessado
    dc.l    elmo_1_estado_13_levantando
    dc.l    elmo_1_estado_14_morrendo
    dc.l    elmo_1_estado_15_sumindo
    dc.l    elmo_1_estado_16_ataque_1
    dc.l    elmo_1_estado_16_ataque_1
    dc.l    elmo_1_estado_16_ataque_1
    dc.l    elmo_1_estado_16_ataque_1
    dc.l    elmo_1_estado_16_ataque_1
    dc.l    elmo_1_estado_16_ataque_1
    dc.l    elmo_1_estado_16_ataque_1
    dc.l    elmo_1_estado_16_ataque_1
    dc.l    elmo_1_estado_16_ataque_1
    dc.l    elmo_1_estado_25_pulo_contra_montado
    dc.l    ia_pode_atacar
tabela_de_reacoes_elmo_1:
    dc.l    elmo_1_reacao_00
    dc.l    elmo_1_reacao_01
    dc.l    elmo_1_reacao_02
    dc.l    elmo_1_reacao_03
    dc.l    elmo_1_reacao_04
    dc.l    elmo_1_reacao_04
    dc.l    elmo_1_reacao_06
    dc.l    elmo_1_reacao_06
    dc.l    elmo_1_reacao_06
    dc.l    elmo_1_reacao_06
    dc.l    elmo_1_reacao_06
tabela_de_alcance_dos_golpes_elmo_1:
    dc.w    $0001,$9BFC,$0001,$9D20,$0001,$9D9A,$0001,$9D9A; 1997C
    dc.w    $0001,$9D9A,$0001,$9D9A,$0001,$9D9A         ; 1998C
tabela_de_golpes_elmo_1:
    dc.l    elmo_1_golpe_0
    dc.l    elmo_1_golpe_1
    dc.l    elmo_1_golpe_2
    dc.l    elmo_1_golpe_2
    dc.l    elmo_1_golpe_2
    dc.l    elmo_1_golpe_2
    dc.l    elmo_1_golpe_2
    dc.w    $0000,$00FF,$0000,$0000                     ; 199B4
script_199BC:
* script de 12 bytes por passo, 2 passos
    dc.w    2
    dc.b    $1E,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$00,$A4     ; dur 30 dx 0 dy 0 quadro 164
    dc.b    $08,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$00,$A5     ; dur 8 dx 0 dy 0 quadro 165
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 199D6
script_199E0:
* script de 12 bytes por passo, 2 passos
    dc.w    2
    dc.b    $10,$01,$FF,$F8,$00,$02,$FE,$12,$CC,$FE,$00,$7B     ; dur 16 dx -8 dy 2 quadro 123
    dc.b    $20,$01,$FF,$FE,$00,$05,$F8,$0C,$C9,$FB,$00,$A3     ; dur 32 dx -2 dy 5 quadro 163
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 199FA
script_19A04:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $08,$01,$00,$0A,$00,$00,$EC,$00,$CE,$00,$00,$6F     ; dur 8 dx 10 dy 0 quadro 111
    dc.b    $08,$01,$00,$0A,$00,$01,$EC,$00,$CD,$FF,$00,$70     ; dur 8 dx 10 dy 1 quadro 112
    dc.b    $08,$01,$00,$0B,$00,$04,$EB,$FF,$CA,$FC,$00,$71     ; dur 8 dx 11 dy 4 quadro 113
    dc.b    $08,$01,$00,$0B,$00,$07,$EB,$FF,$C7,$F9,$00,$72     ; dur 8 dx 11 dy 7 quadro 114
    dc.b    $08,$01,$00,$0A,$00,$04,$EC,$00,$CA,$FC,$00,$73     ; dur 8 dx 10 dy 4 quadro 115
    dc.b    $08,$01,$00,$0A,$00,$01,$EC,$00,$CD,$FF,$00,$74     ; dur 8 dx 10 dy 1 quadro 116
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 19A4E
script_19A58:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $08,$01,$00,$0A,$00,$01,$EC,$00,$CD,$FF,$00,$74     ; dur 8 dx 10 dy 1 quadro 116
    dc.b    $08,$01,$00,$0A,$00,$04,$EC,$00,$CA,$FC,$00,$73     ; dur 8 dx 10 dy 4 quadro 115
    dc.b    $08,$01,$00,$0B,$00,$07,$EB,$FF,$C7,$F9,$00,$72     ; dur 8 dx 11 dy 7 quadro 114
    dc.b    $08,$01,$00,$0B,$00,$04,$EB,$FF,$CA,$FC,$00,$71     ; dur 8 dx 11 dy 4 quadro 113
    dc.b    $08,$01,$00,$0A,$00,$01,$EC,$00,$CD,$FF,$00,$70     ; dur 8 dx 10 dy 1 quadro 112
    dc.b    $08,$01,$00,$0A,$00,$00,$EC,$00,$CE,$00,$00,$6F     ; dur 8 dx 10 dy 0 quadro 111
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 19AA2
script_19AAC:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $08,$01,$00,$01,$00,$04,$F5,$09,$CA,$FC,$00,$75     ; dur 8 dx 1 dy 4 quadro 117
    dc.b    $08,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$00,$76     ; dur 8 dx 0 dy 0 quadro 118
    dc.b    $08,$01,$00,$02,$00,$05,$F4,$08,$C9,$FB,$00,$77     ; dur 8 dx 2 dy 5 quadro 119
    dc.b    $08,$01,$00,$01,$00,$04,$F5,$09,$CA,$FC,$00,$78     ; dur 8 dx 1 dy 4 quadro 120
    dc.b    $08,$01,$00,$03,$00,$04,$F3,$07,$CA,$FC,$00,$79     ; dur 8 dx 3 dy 4 quadro 121
    dc.b    $08,$01,$00,$02,$00,$05,$F4,$08,$C9,$FB,$00,$7A     ; dur 8 dx 2 dy 5 quadro 122
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 19AF6
script_19B00:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $08,$01,$00,$02,$00,$05,$F4,$08,$C9,$FB,$00,$7A     ; dur 8 dx 2 dy 5 quadro 122
    dc.b    $08,$01,$00,$03,$00,$04,$F3,$07,$CA,$FC,$00,$79     ; dur 8 dx 3 dy 4 quadro 121
    dc.b    $08,$01,$00,$01,$00,$04,$F5,$09,$CA,$FC,$00,$78     ; dur 8 dx 1 dy 4 quadro 120
    dc.b    $08,$01,$00,$02,$00,$05,$F4,$08,$C9,$FB,$00,$77     ; dur 8 dx 2 dy 5 quadro 119
    dc.b    $08,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$00,$76     ; dur 8 dx 0 dy 0 quadro 118
    dc.b    $08,$01,$00,$01,$00,$04,$F5,$09,$CA,$FC,$00,$75     ; dur 8 dx 1 dy 4 quadro 117
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 19B4A
script_19B54:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $06,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$00,$89     ; dur 6 dx 0 dy 0 quadro 137
    dc.b    $06,$01,$FF,$FA,$00,$00,$FC,$10,$CE,$00,$00,$8A     ; dur 6 dx -6 dy 0 quadro 138
    dc.b    $06,$01,$FF,$FD,$00,$00,$F9,$0D,$CE,$00,$00,$8B     ; dur 6 dx -3 dy 0 quadro 139
    dc.b    $06,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$00,$8C     ; dur 6 dx 0 dy 0 quadro 140
    dc.b    $06,$01,$FF,$F8,$00,$00,$FE,$12,$CE,$00,$00,$8D     ; dur 6 dx -8 dy 0 quadro 141
    dc.b    $06,$01,$FF,$FB,$00,$00,$FB,$0F,$CE,$00,$00,$8E     ; dur 6 dx -5 dy 0 quadro 142
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 19B9E
script_19BA8:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $04,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$00,$89     ; dur 4 dx 0 dy 0 quadro 137
    dc.b    $04,$01,$FF,$FA,$00,$00,$FC,$10,$CE,$00,$00,$8A     ; dur 4 dx -6 dy 0 quadro 138
    dc.b    $04,$01,$FF,$FD,$00,$00,$F9,$0D,$CE,$00,$00,$8B     ; dur 4 dx -3 dy 0 quadro 139
    dc.b    $04,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$00,$8C     ; dur 4 dx 0 dy 0 quadro 140
    dc.b    $04,$01,$FF,$F8,$00,$00,$FE,$12,$CE,$00,$00,$8D     ; dur 4 dx -8 dy 0 quadro 141
    dc.b    $04,$01,$FF,$FB,$00,$00,$FB,$0F,$CE,$00,$00,$8E     ; dur 4 dx -5 dy 0 quadro 142
    dc.w    $FFFF,$0102,$0003,$001E,$C4E0               ; 19BF2
script_19BFC:
* script de 12 bytes por passo, 10 passos
    dc.w    10
    dc.b    $0A,$01,$FF,$F3,$00,$02,$03,$17,$CC,$FE,$00,$7C     ; dur 10 dx -13 dy 2 quadro 124
    dc.b    $18,$01,$FF,$F3,$00,$02,$03,$17,$CC,$FE,$00,$7C     ; dur 24 dx -13 dy 2 quadro 124
    dc.b    $06,$01,$FF,$FB,$00,$02,$FB,$0F,$CC,$FE,$00,$7D     ; dur 6 dx -5 dy 2 quadro 125
    dc.b    $01,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$00,$7E     ; dur 1 dx 4 dy 2 quadro 126
    dc.b    $03,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$00,$7E     ; dur 3 dx 4 dy 2 quadro 126
    dc.b    $06,$01,$FF,$FB,$00,$02,$FB,$0F,$CC,$FE,$00,$7F     ; dur 6 dx -5 dy 2 quadro 127
    dc.b    $06,$01,$FF,$FB,$00,$02,$FB,$0F,$CC,$FE,$00,$7F     ; dur 6 dx -5 dy 2 quadro 127
    dc.b    $06,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$00,$7E     ; dur 6 dx 4 dy 2 quadro 126
    dc.b    $0A,$01,$FF,$FB,$00,$02,$FB,$0F,$CC,$FE,$00,$7D     ; dur 10 dx -5 dy 2 quadro 125
    dc.b    $05,$01,$FF,$F3,$00,$02,$03,$17,$CC,$FE,$00,$7C     ; dur 5 dx -13 dy 2 quadro 124
    dc.w    $8000,$0000,$8000,$0000,$80A6,$EFDD,$80A7,$0CCF; 19C76
    dc.w    $80A7,$0CCF,$80A8,$1AE4,$8000,$0000,$8000,$0000; 19C86
    dc.w    $8000,$0000,$8000,$0000,$0102,$0003,$001E,$C4E0; 19C96
script_19CA6:
* script de 12 bytes por passo, 7 passos
    dc.w    7
    dc.b    $1E,$01,$FF,$F7,$00,$02,$FF,$13,$CC,$FE,$00,$80     ; dur 30 dx -9 dy 2 quadro 128
    dc.b    $18,$01,$FF,$F3,$00,$02,$03,$17,$CC,$FE,$00,$7C     ; dur 24 dx -13 dy 2 quadro 124
    dc.b    $06,$01,$FF,$FB,$00,$02,$FB,$0F,$CC,$FE,$00,$7D     ; dur 6 dx -5 dy 2 quadro 125
    dc.b    $01,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$00,$7E     ; dur 1 dx 4 dy 2 quadro 126
    dc.b    $03,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$00,$7E     ; dur 3 dx 4 dy 2 quadro 126
    dc.b    $06,$01,$FF,$FB,$00,$02,$FB,$0F,$CC,$FE,$00,$7F     ; dur 6 dx -5 dy 2 quadro 127
    dc.b    $06,$01,$FF,$F7,$00,$02,$FF,$13,$CC,$FE,$00,$80     ; dur 6 dx -9 dy 2 quadro 128
    dc.w    $8000,$0000,$8000,$0000,$80A6,$EFDD,$80A7,$0CCF; 19CFC
    dc.w    $80A7,$0CCF,$80A8,$1AE4,$80A9,$01E5,$0202,$0003; 19D0C
    dc.w    $0018,$C4E0                                 ; 19D1C
script_19D20:
* script de 12 bytes por passo, 7 passos
    dc.w    7
    dc.b    $1E,$01,$FF,$F8,$00,$02,$FE,$12,$CC,$FE,$00,$7B     ; dur 30 dx -8 dy 2 quadro 123
    dc.b    $0A,$01,$FF,$F8,$00,$02,$FE,$12,$CC,$FE,$00,$81     ; dur 10 dx -8 dy 2 quadro 129
    dc.b    $06,$01,$FF,$FE,$00,$02,$F8,$0C,$CC,$FE,$00,$82     ; dur 6 dx -2 dy 2 quadro 130
    dc.b    $01,$01,$00,$0A,$00,$02,$EC,$00,$CC,$FE,$00,$83     ; dur 1 dx 10 dy 2 quadro 131
    dc.b    $03,$01,$00,$0A,$00,$02,$EC,$00,$CC,$FE,$00,$83     ; dur 3 dx 10 dy 2 quadro 131
    dc.b    $06,$01,$FF,$FC,$00,$02,$FA,$0E,$CC,$FE,$00,$84     ; dur 6 dx -4 dy 2 quadro 132
    dc.b    $06,$01,$FF,$F8,$00,$02,$FE,$12,$CC,$FE,$00,$7B     ; dur 6 dx -8 dy 2 quadro 123
    dc.w    $8000,$0000,$8000,$0000,$80AA,$03E6,$80AB,$17E3; 19D76
    dc.w    $80AB,$17E3,$80AC,$19C0,$80AD,$F9D9,$0504,$0004; 19D86
    dc.w    $0021,$C4F0                                 ; 19D96
script_19D9A:
* script de 12 bytes por passo, 8 passos
    dc.w    8
    dc.b    $04,$01,$FF,$F8,$00,$02,$FE,$12,$CC,$FE,$00,$7B     ; dur 4 dx -8 dy 2 quadro 123
    dc.b    $06,$01,$FF,$F3,$00,$02,$03,$17,$CC,$FE,$00,$85     ; dur 6 dx -13 dy 2 quadro 133
    dc.b    $04,$01,$FF,$F5,$00,$02,$01,$15,$CC,$FE,$00,$86     ; dur 4 dx -11 dy 2 quadro 134
    dc.b    $03,$01,$FF,$FE,$00,$02,$F8,$0C,$CC,$FE,$00,$87     ; dur 3 dx -2 dy 2 quadro 135
    dc.b    $01,$01,$00,$01,$00,$02,$F5,$09,$CC,$FE,$00,$88     ; dur 1 dx 1 dy 2 quadro 136
    dc.b    $06,$01,$00,$01,$00,$02,$F5,$09,$CC,$FE,$00,$88     ; dur 6 dx 1 dy 2 quadro 136
    dc.b    $06,$01,$FF,$FC,$00,$02,$FA,$0E,$CC,$FE,$00,$84     ; dur 6 dx -4 dy 2 quadro 132
    dc.b    $06,$01,$FF,$F8,$00,$02,$FE,$12,$CC,$FE,$00,$7B     ; dur 6 dx -8 dy 2 quadro 123
    dc.w    $8000,$0000,$8000,$0000,$80AE,$EFE7,$80AF,$F7F2; 19DFC
    dc.w    $80B0,$16E8,$80B0,$16E8,$80B1,$10C9,$80B2,$F8D6; 19E0C
loc_19E1C:
    dc.w    $0504,$0000,$0010,$D0F0                     ; 19E1C
script_19E24:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $08,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$00,$94     ; dur 8 dx 0 dy 0 quadro 148
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 19E32
script_19E3C:
* script de 12 bytes por passo, 5 passos
    dc.w    5
    dc.b    $08,$01,$FF,$FC,$00,$02,$FA,$0E,$CC,$FE,$00,$8F     ; dur 8 dx -4 dy 2 quadro 143
    dc.b    $04,$01,$FF,$F9,$00,$02,$FD,$11,$CC,$FE,$00,$90     ; dur 4 dx -7 dy 2 quadro 144
    dc.b    $3C,$01,$FF,$F5,$00,$02,$01,$15,$CC,$FE,$00,$91     ; dur 60 dx -11 dy 2 quadro 145
    dc.b    $3C,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$00,$92     ; dur 60 dx 0 dy 0 quadro 146
    dc.b    $08,$01,$FF,$FC,$00,$02,$FA,$0E,$CC,$FE,$00,$8F     ; dur 8 dx -4 dy 2 quadro 143
    dc.w    $FFFF,$0504,$0004,$0024,$BA00               ; 19E7A
script_19E84:
* script de 12 bytes por passo, 7 passos
    dc.w    7
    dc.b    $08,$01,$FF,$FC,$00,$02,$FA,$0E,$CC,$FE,$00,$8F     ; dur 8 dx -4 dy 2 quadro 143
    dc.b    $04,$01,$FF,$F9,$00,$02,$FD,$11,$CC,$FE,$00,$90     ; dur 4 dx -7 dy 2 quadro 144
    dc.b    $10,$01,$FF,$F5,$00,$02,$01,$15,$CC,$FE,$00,$91     ; dur 16 dx -11 dy 2 quadro 145
    dc.b    $04,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$00,$92     ; dur 4 dx 0 dy 0 quadro 146
    dc.b    $04,$01,$00,$09,$00,$00,$ED,$01,$CE,$00,$00,$93     ; dur 4 dx 9 dy 0 quadro 147
    dc.b    $FF,$01,$00,$09,$00,$00,$ED,$01,$CE,$00,$00,$93     ; dur 255 dx 9 dy 0 quadro 147
    dc.b    $FF,$01,$00,$09,$00,$00,$ED,$01,$CE,$00,$00,$93     ; dur 255 dx 9 dy 0 quadro 147
    dc.w    $8000,$0000,$8000,$0000,$8000,$0000,$805C,$EFCE; 19EDA
    dc.w    $805D,$11FE,$8000,$0000,$8000,$0000,$0000,$00FF; 19EEA
    dc.w    $0000,$0000                                 ; 19EFA
script_19EFE:
* script de 12 bytes por passo, 3 passos
    dc.w    3
    dc.b    $3C,$01,$00,$05,$00,$00,$F1,$05,$CE,$00,$00,$97     ; dur 60 dx 5 dy 0 quadro 151
    dc.b    $06,$01,$FF,$FF,$00,$00,$F7,$0B,$CE,$00,$00,$95     ; dur 6 dx -1 dy 0 quadro 149
    dc.b    $10,$01,$FF,$FD,$00,$00,$F9,$0D,$CE,$00,$00,$96     ; dur 16 dx -3 dy 0 quadro 150
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 19F24
script_19F2E:
* script de 12 bytes por passo, 3 passos
    dc.w    3
    dc.b    $3C,$01,$00,$01,$FF,$FE,$F5,$09,$DA,$02,$00,$98     ; dur 60 dx 1 dy -2 quadro 152
    dc.b    $10,$01,$FF,$FC,$00,$00,$FA,$0E,$CE,$00,$00,$96     ; dur 16 dx -4 dy 0 quadro 150
    dc.b    $06,$01,$00,$05,$00,$00,$F1,$05,$CE,$00,$00,$97     ; dur 6 dx 5 dy 0 quadro 151
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 19F54
script_19F5E:
* script de 12 bytes por passo, 2 passos
    dc.w    2
    dc.b    $3C,$01,$00,$01,$FF,$FE,$F5,$09,$DA,$02,$00,$98     ; dur 60 dx 1 dy -2 quadro 152
    dc.b    $10,$01,$00,$07,$FF,$FE,$EF,$03,$DA,$02,$00,$99     ; dur 16 dx 7 dy -2 quadro 153
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 19F78
script_19F82:
* script de 12 bytes por passo, 5 passos
    dc.w    5
    dc.b    $0C,$01,$00,$08,$00,$00,$F8,$F8,$00,$00,$00,$9E     ; dur 12 dx 8 dy 0 quadro 158
    dc.b    $08,$01,$FF,$F8,$00,$00,$08,$08,$00,$00,$00,$96     ; dur 8 dx -8 dy 0 quadro 150
    dc.b    $10,$01,$00,$00,$00,$00,$00,$00,$00,$00,$00,$A1     ; dur 16 dx 0 dy 0 quadro 161
    dc.b    $FF,$01,$00,$00,$00,$00,$00,$00,$00,$00,$00,$A2     ; dur 255 dx 0 dy 0 quadro 162
    dc.b    $FF,$01,$00,$00,$00,$00,$00,$00,$00,$00,$00,$A2     ; dur 255 dx 0 dy 0 quadro 162
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 19FC0
script_19FCA:
* script de 12 bytes por passo, 7 passos
    dc.w    7
    dc.b    $0C,$01,$FF,$DC,$FF,$FE,$1A,$2E,$DA,$02,$00,$98     ; dur 12 dx -36 dy -2 quadro 152
    dc.b    $0C,$00,$00,$00,$FF,$F0,$00,$00,$10,$10,$00,$9A     ; dur 12 dx 0 dy -16 quadro 154
    dc.b    $18,$00,$00,$0A,$FF,$EE,$F6,$F6,$12,$12,$00,$9B     ; dur 24 dx 10 dy -18 quadro 155
    dc.b    $08,$00,$FF,$FE,$FF,$F6,$02,$02,$0A,$0A,$00,$9C     ; dur 8 dx -2 dy -10 quadro 156
    dc.b    $01,$00,$FF,$E0,$FF,$D0,$20,$20,$30,$30,$00,$9D     ; dur 1 dx -32 dy -48 quadro 157
    dc.b    $FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$9D     ; dur 255 dx 0 dy 0 quadro 157
    dc.b    $FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$9D     ; dur 255 dx 0 dy 0 quadro 157
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1A020
script_1A02A:
* script de 12 bytes por passo, 3 passos
    dc.w    3
    dc.b    $08,$01,$00,$00,$00,$04,$00,$00,$FC,$FC,$00,$A0     ; dur 8 dx 0 dy 4 quadro 160
    dc.b    $3C,$01,$00,$00,$00,$04,$00,$00,$FC,$FC,$00,$9E     ; dur 60 dx 0 dy 4 quadro 158
    dc.b    $08,$01,$00,$00,$00,$04,$00,$00,$FC,$FC,$00,$9F     ; dur 8 dx 0 dy 4 quadro 159
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1A050
script_1A05A:
* script de 12 bytes por passo, 2 passos
    dc.w    2
    dc.b    $01,$01,$00,$00,$00,$04,$00,$00,$FC,$FC,$00,$9E     ; dur 1 dx 0 dy 4 quadro 158
    dc.b    $01,$01,$00,$00,$00,$04,$00,$00,$FC,$FC,$00,$9E     ; dur 1 dx 0 dy 4 quadro 158
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1A074
script_1A07E:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $3C,$01,$00,$00,$00,$04,$00,$00,$FC,$FC,$00,$9E     ; dur 60 dx 0 dy 4 quadro 158
    dc.w    $FFFF,$4E71,$4E71                           ; 1A08C

sub_1A092:
    move.b  #$1a,$b(a6)                                 ; 1A092 paleta
    bsr.b   sub_1A0C4                                   ; 1A098
    move.b  #$5,$79(a6)                                 ; 1A09A golpe_recebido
    moveq   #$20,d0                                     ; 1A0A0
    jmp     cria_arma.l                                 ; 1A0A2

cria_objeto_1A0A8:
    move.b  #$10,$70(a6)                                ; 1A0A8 energia
    move.b  #$1a,$b(a6)                                 ; 1A0AE paleta
    bsr.b   sub_1A0C4                                   ; 1A0B4
    jsr     sub_0C174.l                                 ; 1A0B6
    moveq   #$20,d0                                     ; 1A0BC
    jmp     cria_arma.l                                 ; 1A0BE

sub_1A0C4:
    move.b  #$3,$3f(a6)                                 ; 1A0C4 variante
    lea.l   soldado_de_elmo_2(pc),a0                    ; 1A0CA soldado_de_elmo_2
    move.l  a0,$2(a6)                                   ; 1A0CE manipulador
    lea.l   script_1AD82(pc),a0                         ; 1A0D2 script_1AD82
    move.l  a0,$28(a6)                                  ; 1A0D6 script
    move.w  #$f808,$52(a6)                              ; 1A0DA
    move.b  #$1,$24(a6)                                 ; 1A0E0 duracao_do_passo
    move.b  #$ff,$71(a6)                                ; 1A0E6
    move.b  #$13,$73(a6)                                ; 1A0EC golpes_que_da
    move.b  #$7f,$72(a6)                                ; 1A0F2 golpes_que_recebe
    jmp     aloca_paleta.l                              ; 1A0F8

* Manipulador de objeto.
soldado_de_elmo_2:
    tst.b   $eccc.w                                     ; 1A0FE
    beq.b   loc_1A11A                                   ; 1A102
    cmpi.b  #$e,$22(a6)                                 ; 1A104 estado
    beq.b   loc_1A11A                                   ; 1A10A
    cmpi.b  #$f,$22(a6)                                 ; 1A10C estado
    beq.b   loc_1A11A                                   ; 1A112
    jmp     sub_0A83A.l                                 ; 1A114
loc_1A11A:
    tst.b   $ec9f.w                                     ; 1A11A magia_em_curso
    beq.b   loc_1A13C                                   ; 1A11E
    cmpi.b  #$e,$22(a6)                                 ; 1A120 estado
    beq.b   loc_1A136                                   ; 1A126
    cmpi.b  #$f,$22(a6)                                 ; 1A128 estado
    beq.b   loc_1A136                                   ; 1A12E
    jmp     sub_0A8A0.l                                 ; 1A130
loc_1A136:
    jmp     desenha_base_centro.l                       ; 1A136
loc_1A13C:
    tst.b   $64(a6)                                     ; 1A13C espera
    beq.b   loc_1A15E                                   ; 1A140
    subq.b  #$1,$64(a6)                                 ; 1A142 espera
    move.b  $58(a6),d0                                  ; 1A146 colisao
    andi.b  #$c0,d0                                     ; 1A14A
    bne.b   loc_1A15E                                   ; 1A14E
    cmpi.b  #$8,$64(a6)                                 ; 1A150 espera
    bcs.b   loc_1A15E                                   ; 1A156
    move.b  #$7,$64(a6)                                 ; 1A158 espera
loc_1A15E:
    jsr     restaura_posicao.l                          ; 1A15E Volta a posicao base antes do deslocamento do script.
    jsr     ia_sorteia_temperamento.l                   ; 1A164 A cada 128 quadros troca +$3D.
    bclr.b  #$7,$d(a6)                                  ; 1A16A
    tst.b   $79(a6)                                     ; 1A170 golpe_recebido
    beq.b   loc_1A18C                                   ; 1A174
    lea.l   tabela_de_reacoes_elmo_2(pc),a0             ; 1A176 tabela_de_reacoes_elmo_2
    moveq   #$0,d0                                      ; 1A17A
    move.b  $79(a6),d0                                  ; 1A17C golpe_recebido
    subq.w  #$1,d0                                      ; 1A180
    add.w   d0,d0                                       ; 1A182
    add.w   d0,d0                                       ; 1A184
    movea.l (a0,d0.w),a0                                ; 1A186
    jsr     (a0)                                        ; 1A18A
loc_1A18C:
    btst.b  #$3,$0.w(a6)                                ; 1A18C flags
    bne.b   loc_1A1C0                                   ; 1A192
    cmpi.b  #$e,$22(a6)                                 ; 1A194 estado
    beq.b   loc_1A1C0                                   ; 1A19A
    cmpi.b  #$f,$22(a6)                                 ; 1A19C estado
    beq.b   loc_1A1C0                                   ; 1A1A2
    cmpi.w  #$1500,$54(a6)                              ; 1A1A4 altura_do_chao
    bcs.b   loc_1A1C0                                   ; 1A1AA
    cmpi.w  #$1400,$18(a6)                              ; 1A1AC y
    bcs.b   loc_1A1C0                                   ; 1A1B2
    moveq   #$2,d1                                      ; 1A1B4
    jsr     ia_perde_registro.l                         ; 1A1B6 Libera o registro e conta a derrota.
    bsr.w   sub_1AB0E                                   ; 1A1BC
loc_1A1C0:
    moveq   #$0,d6                                      ; 1A1C0
    moveq   #$0,d7                                      ; 1A1C2
    movea.w $38(a6),a4                                  ; 1A1C4 registro_de_ia
    lea.l   tabela_de_estados_elmo_2(pc),a0             ; 1A1C8 tabela_de_estados_elmo_2
    moveq   #$0,d0                                      ; 1A1CC
    move.b  $22(a6),d0                                  ; 1A1CE estado
    add.w   d0,d0                                       ; 1A1D2
    add.w   d0,d0                                       ; 1A1D4
    movea.l (a0,d0.w),a0                                ; 1A1D6
    jmp     (a0)                                        ; 1A1DA
loc_1A1DC:
    move.b  #$0,$22(a6)                                 ; 1A1DC estado
    lea.l   script_1AD82(pc),a0                         ; 1A1E2 script_1AD82
    move.l  a0,$28(a6)                                  ; 1A1E6 script
    andi.b  #$1,$23(a6)                                 ; 1A1EA passo_do_script
    move.b  #$1,$24(a6)                                 ; 1A1F0 duracao_do_passo
    moveq   #$0,d0                                      ; 1A1F6
    move.w  d0,$40(a6)                                  ; 1A1F8 vel_x
    move.w  d0,$44(a6)                                  ; 1A1FC alvo_vel_x
    move.w  d0,$46(a6)                                  ; 1A200 vel_z
    move.w  d0,$4a(a6)                                  ; 1A204 alvo_vel_z

elmo_2_estado_00_parado:
    tst.w   $74(a6)                                     ; 1A208 parametro_de_aparicao
    beq.b   loc_1A234                                   ; 1A20C
    cmpi.w  #$1000,$74(a6)                              ; 1A20E parametro_de_aparicao
    bcs.b   loc_1A228                                   ; 1A214
    move.w  $74(a6),d0                                  ; 1A216 parametro_de_aparicao
    andi.w  #$f,d0                                      ; 1A21A
    cmp.w   $ed5a.w,d0                                  ; 1A21E inimigos_vivos
    bcc.b   loc_1A230                                   ; 1A222
    bra.w   loc_1ABF2                                   ; 1A224
loc_1A228:
    subq.w  #$1,$74(a6)                                 ; 1A228 parametro_de_aparicao
    bra.w   loc_1ABF2                                   ; 1A22C
loc_1A230:
    clr.w   $74(a6)                                     ; 1A230 parametro_de_aparicao
loc_1A234:
    bsr.w   elmo_2_estado_26_sem_uso                    ; 1A234
    tst.w   d3                                          ; 1A238
    bpl.w   loc_1A812                                   ; 1A23A
    tst.b   $1(a4)                                      ; 1A23E
    bne.w   loc_1A250                                   ; 1A242
    jsr     ia_montaria_livre.l                         ; 1A246 Procura montaria sem dono mais proxima que o jogador.
    bcc.w   loc_1ABF2                                   ; 1A24C
loc_1A250:
    move.b  #$1,$22(a6)                                 ; 1A250 estado
    clr.b   $23(a6)                                     ; 1A256 passo_do_script
    move.b  #$1,$24(a6)                                 ; 1A25A duracao_do_passo
    moveq   #$20,d0                                     ; 1A260
    move.w  d0,$42(a6)                                  ; 1A262 acel_x
    move.w  d0,$48(a6)                                  ; 1A266 acel_z

elmo_2_estado_01_perseguindo:
    bsr.w   elmo_2_estado_26_sem_uso                    ; 1A26A
    tst.w   d3                                          ; 1A26E
    bpl.w   loc_1A812                                   ; 1A270
    tst.b   $1(a4)                                      ; 1A274
    bne.b   loc_1A2E0                                   ; 1A278
    jsr     ia_montaria_livre.l                         ; 1A27A Procura montaria sem dono mais proxima que o jogador.
    bcc.w   loc_1A1DC                                   ; 1A280
    movea.l a3,a5                                       ; 1A284
    moveq   #$0,d7                                      ; 1A286
    move.w  $2c(a5),d0                                  ; 1A288
    addq.w  #$4,d0                                      ; 1A28C
    sub.w   $2c(a6),d0                                  ; 1A28E x_base
    bcs.w   loc_1A3AE                                   ; 1A292
    cmpi.w  #$8,d0                                      ; 1A296
    bcc.w   loc_1A3AE                                   ; 1A29A
    move.w  $30(a5),d0                                  ; 1A29E
    addq.w  #$2,d0                                      ; 1A2A2
    sub.w   $30(a6),d0                                  ; 1A2A4 z_base
    bcs.w   loc_1A3AE                                   ; 1A2A8
    cmpi.w  #$4,d0                                      ; 1A2AC
    bcc.w   loc_1A3AE                                   ; 1A2B0
    bset.b  #$2,$0.w(a5)                                ; 1A2B4
    move.b  $70(a6),$f0(a5)                             ; 1A2BA energia
    move.b  $3f(a6),$bf(a5)                             ; 1A2C0 variante
    move.b  $b(a6),$8b(a5)                              ; 1A2C6 paleta
    clr.b   $7b(a6)                                     ; 1A2CC vulnerabilidade
    clr.w   $0.w(a6)                                    ; 1A2D0 flags
    jsr     libera_paleta.l                             ; 1A2D4 Libera a linha de paleta do objeto.
    jmp     oculta_sprite.l                             ; 1A2DA
loc_1A2E0:
    cmpi.b  #$1,$24(a6)                                 ; 1A2E0 duracao_do_passo
    bne.w   loc_1ABF2                                   ; 1A2E6
    move.b  $8(a6),d0                                   ; 1A2EA numero_do_slot
    lea.l   $c000.w,a5                                  ; 1A2EE objetos
    move.w  #$ffd8,d7                                   ; 1A2F2
    cmp.b   $ed5c.w,d0                                  ; 1A2F6 vaga_p1_esquerda
    beq.w   loc_1A3AE                                   ; 1A2FA
    move.w  #$28,d7                                     ; 1A2FE
    cmp.b   $ed5d.w,d0                                  ; 1A302 vaga_p1_direita
    beq.w   loc_1A3AE                                   ; 1A306
    lea.l   $c200.w,a5                                  ; 1A30A objeto_jogador2
    move.w  #$ffd8,d7                                   ; 1A30E
    cmp.b   $ed5e.w,d0                                  ; 1A312 vaga_p2_esquerda
    beq.w   loc_1A3AE                                   ; 1A316
    move.w  #$28,d7                                     ; 1A31A
    cmp.b   $ed5f.w,d0                                  ; 1A31E vaga_p2_direita
    beq.w   loc_1A3AE                                   ; 1A322
    moveq   #$0,d7                                      ; 1A326
    move.w  #$2,d0                                      ; 1A328
    move.w  #$6,d3                                      ; 1A32C
    lea.l   $ed5c.w,a0                                  ; 1A330 vaga_p1_esquerda
    lea.l   $c200.w,a3                                  ; 1A334 objeto_jogador2
    lea.l   $c000.w,a5                                  ; 1A338 objetos
    cmpi.b  #$2,$1(a4)                                  ; 1A33C
    beq.b   loc_1A358                                   ; 1A342
    move.w  #$6,d0                                      ; 1A344
    move.w  #$2,d3                                      ; 1A348
    lea.l   $ed5e.w,a0                                  ; 1A34C vaga_p2_esquerda
    lea.l   $c000.w,a3                                  ; 1A350 objetos
    lea.l   $c200.w,a5                                  ; 1A354 objeto_jogador2
loc_1A358:
    tst.w   (a4,d0.w)                                   ; 1A358
    bmi.b   loc_1A366                                   ; 1A35C
    tst.b   (a0)+                                       ; 1A35E
    beq.b   loc_1A3AE                                   ; 1A360
    tst.b   (a0)+                                       ; 1A362
    beq.b   loc_1A3AE                                   ; 1A364
loc_1A366:
    movea.l a3,a5                                       ; 1A366
    move.w  $2c(a5),d1                                  ; 1A368
    sub.w   $2c(a6),d1                                  ; 1A36C x_base
    move.w  $30(a5),d2                                  ; 1A370
    sub.w   $30(a6),d2                                  ; 1A374 z_base
    move.l  (a4,d3.w),d0                                ; 1A378
    lea.l   loc_1AC9A(pc),a1                            ; 1A37C
    moveq   #$0,d3                                      ; 1A380
    move.b  $3d(a6),d3                                  ; 1A382 temperamento
    add.w   d3,d3                                       ; 1A386
    add.b   $8(a6),d3                                   ; 1A388 numero_do_slot
    andi.w  #$e,d3                                      ; 1A38C
    move.w  (a1,d3.w),d3                                ; 1A390
    sub.l   d0,d3                                       ; 1A394
    bcs.b   loc_1A40C                                   ; 1A396
    neg.w   d1                                          ; 1A398
    neg.w   d2                                          ; 1A39A
    cmpi.w  #$200,d3                                    ; 1A39C
    bcc.b   loc_1A40C                                   ; 1A3A0
    clr.w   $44(a6)                                     ; 1A3A2 alvo_vel_x
    clr.w   $4a(a6)                                     ; 1A3A6 alvo_vel_z
    bra.w   loc_1A4CC                                   ; 1A3AA
loc_1A3AE:
    move.w  $2c(a5),d1                                  ; 1A3AE
    add.w   d7,d1                                       ; 1A3B2
    sub.w   $2c(a6),d1                                  ; 1A3B4 x_base
    move.w  $30(a5),d2                                  ; 1A3B8
    tst.w   d7                                          ; 1A3BC
    bne.b   loc_1A3C6                                   ; 1A3BE
    bset.b  #$7,$d(a6)                                  ; 1A3C0
loc_1A3C6:
    sub.w   $30(a6),d2                                  ; 1A3C6 z_base
    move.w  d2,d3                                       ; 1A3CA
    bpl.b   loc_1A3D0                                   ; 1A3CC
    neg.w   d3                                          ; 1A3CE
loc_1A3D0:
    cmpi.w  #$3,d3                                      ; 1A3D0
    bcc.b   loc_1A40C                                   ; 1A3D4
    tst.w   d7                                          ; 1A3D6
    beq.b   loc_1A40C                                   ; 1A3D8
    bpl.b   loc_1A3E2                                   ; 1A3DA
    move.w  d1,d3                                       ; 1A3DC
    bmi.b   loc_1A40C                                   ; 1A3DE
    bra.b   loc_1A3E8                                   ; 1A3E0
loc_1A3E2:
    move.w  d1,d3                                       ; 1A3E2
    bpl.b   loc_1A40C                                   ; 1A3E4
    neg.w   d3                                          ; 1A3E6
loc_1A3E8:
    cmpi.w  #$60,d3                                     ; 1A3E8
    bcs.b   loc_1A40C                                   ; 1A3EC
    tst.b   $64(a6)                                     ; 1A3EE espera
    bne.b   loc_1A40C                                   ; 1A3F2
    move.w  $ed32.w,d4                                  ; 1A3F4 camera_x
    addi.w  #$a0,d4                                     ; 1A3F8
    sub.w   $2c(a6),d4                                  ; 1A3FC x_base
    bpl.b   loc_1A404                                   ; 1A400
    neg.w   d4                                          ; 1A402
loc_1A404:
    cmpi.w  #$80,d4                                     ; 1A404
    bcs.w   loc_1A5A8                                   ; 1A408
loc_1A40C:
    moveq   #$0,d6                                      ; 1A40C
    tst.w   d7                                          ; 1A40E
    bmi.b   loc_1A418                                   ; 1A410
    bne.b   loc_1A424                                   ; 1A412
    tst.w   d1                                          ; 1A414
    bpl.b   loc_1A424                                   ; 1A416
loc_1A418:
    bsr.b   sub_1A436                                   ; 1A418
    tst.w   d0                                          ; 1A41A
    bmi.w   loc_1A592                                   ; 1A41C
    bra.w   loc_1A4CC                                   ; 1A420
loc_1A424:
    neg.w   d1                                          ; 1A424
    bsr.b   sub_1A436                                   ; 1A426
    tst.w   d0                                          ; 1A428
    bmi.w   loc_1A592                                   ; 1A42A
    neg.w   $44(a6)                                     ; 1A42E alvo_vel_x
    bra.w   loc_1A4CC                                   ; 1A432

sub_1A436:
    tst.w   d1                                          ; 1A436
    bpl.b   sub_1A480                                   ; 1A438
    tst.b   $64(a6)                                     ; 1A43A espera
    beq.b   loc_1A44A                                   ; 1A43E
    bsr.w   sub_1A480                                   ; 1A440
    neg.w   $44(a6)                                     ; 1A444 alvo_vel_x
    rts                                                 ; 1A448
loc_1A44A:
    neg.w   d1                                          ; 1A44A
    cmpi.w  #$10,d1                                     ; 1A44C
    bcc.b   loc_1A460                                   ; 1A450
    tst.w   d7                                          ; 1A452
    beq.b   loc_1A460                                   ; 1A454
    tst.w   d2                                          ; 1A456
    beq.b   sub_1A480                                   ; 1A458
    bset.b  #$1,d6                                      ; 1A45A
    bra.b   loc_1A484                                   ; 1A45E
loc_1A460:
    bset.b  #$1,d6                                      ; 1A460
    move.w  d2,d3                                       ; 1A464
    bpl.b   loc_1A46A                                   ; 1A466
    neg.w   d3                                          ; 1A468
loc_1A46A:
    tst.b   d7                                          ; 1A46A
    beq.b   loc_1A484                                   ; 1A46C
    cmpi.w  #$10,d3                                     ; 1A46E
    bcs.b   loc_1A47C                                   ; 1A472
    cmpi.w  #$80,d1                                     ; 1A474
    bcc.b   loc_1A4C8                                   ; 1A478
    bra.b   loc_1A494                                   ; 1A47A
loc_1A47C:
    neg.w   d2                                          ; 1A47C
    bra.b   loc_1A488                                   ; 1A47E

sub_1A480:
    bset.b  #$0,d6                                      ; 1A480
loc_1A484:
    tst.w   d2                                          ; 1A484
    beq.b   loc_1A494                                   ; 1A486
loc_1A488:
    bpl.b   loc_1A490                                   ; 1A488
    bset.b  #$2,d6                                      ; 1A48A
    bra.b   loc_1A494                                   ; 1A48E
loc_1A490:
    bset.b  #$3,d6                                      ; 1A490
loc_1A494:
    lea.l   loc_198A4.l,a0                              ; 1A494
    andi.w  #$f,d6                                      ; 1A49A
    add.w   d6,d6                                       ; 1A49E
    add.w   d6,d6                                       ; 1A4A0
    adda.w  d6,a0                                       ; 1A4A2
    move.w  (a0)+,d0                                    ; 1A4A4
    move.w  (a0)+,d6                                    ; 1A4A6
    btst.b  #$3,$0.w(a6)                                ; 1A4A8 flags
    bne.b   loc_1A4B8                                   ; 1A4AE
    add.w   d0,d0                                       ; 1A4B0
    add.w   d0,d0                                       ; 1A4B2
    add.w   d6,d6                                       ; 1A4B4
    add.w   d6,d6                                       ; 1A4B6
loc_1A4B8:
    add.w   d0,d0                                       ; 1A4B8
    add.w   d6,d6                                       ; 1A4BA
    move.w  d0,$44(a6)                                  ; 1A4BC alvo_vel_x
    move.w  d6,$4a(a6)                                  ; 1A4C0 alvo_vel_z
    moveq   #$0,d0                                      ; 1A4C4
    rts                                                 ; 1A4C6
loc_1A4C8:
    moveq   #-$1,d0                                     ; 1A4C8
    rts                                                 ; 1A4CA
loc_1A4CC:
    move.b  $58(a6),d0                                  ; 1A4CC colisao
    andi.w  #$c0,d0                                     ; 1A4D0
    beq.b   loc_1A4F0                                   ; 1A4D4
    move.w  $40(a6),d1                                  ; 1A4D6 vel_x
    btst.b  #$6,d0                                      ; 1A4DA
    bne.b   loc_1A4E2                                   ; 1A4DE
    neg.w   d1                                          ; 1A4E0
loc_1A4E2:
    tst.w   d1                                          ; 1A4E2
    bmi.b   loc_1A4F0                                   ; 1A4E4
    cmpi.w  #$41,$66(a6)                                ; 1A4E6 altura_do_degrau
    bcs.w   loc_1A6B6                                   ; 1A4EC
loc_1A4F0:
    moveq   #$0,d1                                      ; 1A4F0
    move.w  $2c(a5),d0                                  ; 1A4F2
    sub.w   $2c(a6),d0                                  ; 1A4F6 x_base
    beq.b   loc_1A51E                                   ; 1A4FA
    tst.w   d0                                          ; 1A4FC
    bpl.b   loc_1A510                                   ; 1A4FE
    bset.b  #$7,$c(a6)                                  ; 1A500 direcao(b7)/costas(b4)
    tst.w   $44(a6)                                     ; 1A506 alvo_vel_x
    bmi.b   loc_1A51E                                   ; 1A50A
    moveq   #$1,d1                                      ; 1A50C
    bra.b   loc_1A51E                                   ; 1A50E
loc_1A510:
    bclr.b  #$7,$c(a6)                                  ; 1A510 direcao(b7)/costas(b4)
    tst.w   $44(a6)                                     ; 1A516 alvo_vel_x
    bpl.b   loc_1A51E                                   ; 1A51A
    moveq   #$1,d1                                      ; 1A51C
loc_1A51E:
    bset.b  #$4,$c(a6)                                  ; 1A51E direcao(b7)/costas(b4)
    move.w  $30(a5),d0                                  ; 1A524
    addq.w  #$4,d0                                      ; 1A528
    sub.w   $30(a6),d0                                  ; 1A52A z_base
    bpl.b   loc_1A536                                   ; 1A52E
    bclr.b  #$4,$c(a6)                                  ; 1A530 direcao(b7)/costas(b4)
loc_1A536:
    btst.b  #$4,$c(a6)                                  ; 1A536 direcao(b7)/costas(b4)
    beq.b   loc_1A552                                   ; 1A53C
    lea.l   script_1ADA6(pc),a0                         ; 1A53E script_1ADA6
    tst.w   $4a(a6)                                     ; 1A542 alvo_vel_z
    bmi.b   loc_1A54C                                   ; 1A546
    tst.w   d1                                          ; 1A548
    beq.b   loc_1A564                                   ; 1A54A
loc_1A54C:
    lea.l   script_1ADFA(pc),a0                         ; 1A54C script_1ADFA
    bra.b   loc_1A564                                   ; 1A550
loc_1A552:
    lea.l   script_1AE4E(pc),a0                         ; 1A552 script_1AE4E
    tst.w   $4a(a6)                                     ; 1A556 alvo_vel_z
    bpl.b   loc_1A560                                   ; 1A55A
    tst.w   d1                                          ; 1A55C
    beq.b   loc_1A564                                   ; 1A55E
loc_1A560:
    lea.l   script_1AEA2(pc),a0                         ; 1A560 script_1AEA2
loc_1A564:
    cmp.b   $25(a6),d1                                  ; 1A564
    beq.b   loc_1A572                                   ; 1A568
    neg.b   $23(a6)                                     ; 1A56A passo_do_script
    addq.b  #$5,$23(a6)                                 ; 1A56E passo_do_script
loc_1A572:
    move.b  d1,$25(a6)                                  ; 1A572
    move.l  a0,$28(a6)                                  ; 1A576 script
    tst.w   $44(a6)                                     ; 1A57A alvo_vel_x
    bne.w   loc_1ABF2                                   ; 1A57E
    tst.w   $4a(a6)                                     ; 1A582 alvo_vel_z
    bne.w   loc_1ABF2                                   ; 1A586
    addq.b  #$1,$24(a6)                                 ; 1A58A duracao_do_passo
    bra.w   loc_1ABF2                                   ; 1A58E
loc_1A592:
    clr.b   $3c(a6)                                     ; 1A592
    move.w  #$20,d0                                     ; 1A596
    neg.w   d7                                          ; 1A59A
    move.w  #$300,$44(a6)                               ; 1A59C alvo_vel_x
    lea.l   script_1AEF6(pc),a0                         ; 1A5A2 script_1AEF6
    bra.b   loc_1A5BC                                   ; 1A5A6
loc_1A5A8:
    move.b  #$1,$3c(a6)                                 ; 1A5A8
    move.w  #$ffa0,d0                                   ; 1A5AE
    move.w  #$400,$44(a6)                               ; 1A5B2 alvo_vel_x
    lea.l   script_1AF4A(pc),a0                         ; 1A5B8 script_1AF4A
loc_1A5BC:
    move.l  a0,$28(a6)                                  ; 1A5BC script
    bclr.b  #$7,$c(a6)                                  ; 1A5C0 direcao(b7)/costas(b4)
    move.w  #$80,$42(a6)                                ; 1A5C6 acel_x
    tst.w   d7                                          ; 1A5CC
    bmi.b   loc_1A5DC                                   ; 1A5CE
    bset.b  #$7,$c(a6)                                  ; 1A5D0 direcao(b7)/costas(b4)
    neg.w   $44(a6)                                     ; 1A5D6 alvo_vel_x
    neg.w   d0                                          ; 1A5DA
loc_1A5DC:
    add.w   $2c(a5),d0                                  ; 1A5DC
    move.w  d0,$3a(a6)                                  ; 1A5E0
    move.b  #$2,$22(a6)                                 ; 1A5E4 estado
    moveq   #$0,d0                                      ; 1A5EA
    move.w  d0,$46(a6)                                  ; 1A5EC vel_z
    move.w  d0,$4a(a6)                                  ; 1A5F0 alvo_vel_z
    move.b  d0,$23(a6)                                  ; 1A5F4 passo_do_script
    move.b  #$1,$24(a6)                                 ; 1A5F8 duracao_do_passo

elmo_2_estado_02_investida:
    move.w  $3a(a6),d0                                  ; 1A5FE
    sub.w   $2c(a6),d0                                  ; 1A602 x_base
    tst.w   $44(a6)                                     ; 1A606 alvo_vel_x
    bmi.b   loc_1A612                                   ; 1A60A
    tst.w   d0                                          ; 1A60C
    bpl.b   loc_1A616                                   ; 1A60E
    bra.b   loc_1A636                                   ; 1A610
loc_1A612:
    tst.w   d0                                          ; 1A612
    bpl.b   loc_1A636                                   ; 1A614
loc_1A616:
    move.b  $58(a6),d0                                  ; 1A616 colisao
    andi.w  #$c0,d0                                     ; 1A61A
    beq.w   loc_1ABF2                                   ; 1A61E
    cmpi.w  #$41,$66(a6)                                ; 1A622 altura_do_degrau
    bcs.w   loc_1A6B6                                   ; 1A628
    move.b  #$1e,$64(a6)                                ; 1A62C espera
    bra.w   loc_1A250                                   ; 1A632
loc_1A636:
    tst.b   $3c(a6)                                     ; 1A636
    bne.b   loc_1A640                                   ; 1A63A
    bra.w   loc_1A250                                   ; 1A63C
loc_1A640:
    move.b  #$3,$22(a6)                                 ; 1A640 estado
    move.w  #$fd00,$4c(a6)                              ; 1A646 vel_y
    clr.b   $23(a6)                                     ; 1A64C passo_do_script
    move.b  #$1,$24(a6)                                 ; 1A650 duracao_do_passo
    lea.l   script_1B1C6(pc),a0                         ; 1A656 script_1B1C6
    move.l  a0,$28(a6)                                  ; 1A65A script
    bclr.b  #$4,$58(a6)                                 ; 1A65E colisao
    clr.b   $25(a6)                                     ; 1A664

elmo_2_estado_03_salto_da_investida:
    btst.b  #$4,$58(a6)                                 ; 1A668 colisao
    bne.b   loc_1A698                                   ; 1A66E
    tst.b   $25(a6)                                     ; 1A670
    bne.b   loc_1A690                                   ; 1A674
    move.b  $58(a6),d0                                  ; 1A676 colisao
    andi.w  #$c0,d0                                     ; 1A67A
    bne.b   loc_1A690                                   ; 1A67E
    moveq   #$1,d5                                      ; 1A680
    move.l  a5,-(a7)                                    ; 1A682
    moveq   #$0,d0                                      ; 1A684
    movea.l (a7)+,a5                                    ; 1A686
    tst.b   d0                                          ; 1A688
    beq.w   loc_1ABF2                                   ; 1A68A
    bra.b   loc_1A698                                   ; 1A68E
loc_1A690:
    clr.w   $40(a6)                                     ; 1A690 vel_x
    clr.w   $44(a6)                                     ; 1A694 alvo_vel_x
loc_1A698:
    move.b  #$80,d6                                     ; 1A698
    moveq   #$0,d7                                      ; 1A69C
    tst.w   $44(a6)                                     ; 1A69E alvo_vel_x
    bmi.w   loc_1A250                                   ; 1A6A2
    move.b  #$40,d6                                     ; 1A6A6
    bra.w   loc_1A250                                   ; 1A6AA
    move.b  #$5,$22(a6)                                 ; 1A6AE estado
    bra.b   loc_1A6BC                                   ; 1A6B4
loc_1A6B6:
    move.b  #$4,$22(a6)                                 ; 1A6B6 estado
loc_1A6BC:
    lea.l   script_1B1DE(pc),a0                         ; 1A6BC script_1B1DE
    move.l  a0,$28(a6)                                  ; 1A6C0 script
    move.b  #$7,$24(a6)                                 ; 1A6C4 duracao_do_passo
    moveq   #$0,d0                                      ; 1A6CA
    move.b  d0,$23(a6)                                  ; 1A6CC passo_do_script
    move.w  d0,$40(a6)                                  ; 1A6D0 vel_x
    move.w  d0,$42(a6)                                  ; 1A6D4 acel_x
    move.w  d0,$44(a6)                                  ; 1A6D8 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 1A6DC vel_z
    move.w  d0,$4a(a6)                                  ; 1A6E0 alvo_vel_z
    move.w  #$10,$42(a6)                                ; 1A6E4 acel_x
    bclr.b  #$4,$58(a6)                                 ; 1A6EA colisao

elmo_2_estado_04_salto_de_degrau:
    cmpi.b  #$1,$23(a6)                                 ; 1A6F0 passo_do_script
    bcs.w   loc_1ABF2                                   ; 1A6F6
    bne.b   loc_1A720                                   ; 1A6FA
    cmpi.b  #$1,$24(a6)                                 ; 1A6FC duracao_do_passo
    bne.w   loc_1ABF2                                   ; 1A702
    move.w  #$fa00,d0                                   ; 1A706
    cmpi.b  #$4,$22(a6)                                 ; 1A70A estado
    beq.b   loc_1A716                                   ; 1A710
    move.w  #$f800,d0                                   ; 1A712
loc_1A716:
    move.w  d0,$4c(a6)                                  ; 1A716 vel_y
    bclr.b  #$4,$58(a6)                                 ; 1A71A colisao
loc_1A720:
    btst.b  #$4,$58(a6)                                 ; 1A720 colisao
    bne.b   loc_1A756                                   ; 1A726
    move.b  #$ff,$24(a6)                                ; 1A728 duracao_do_passo
    move.b  #$2,$23(a6)                                 ; 1A72E passo_do_script
    tst.b   $4c(a6)                                     ; 1A734 vel_y
    bmi.b   loc_1A740                                   ; 1A738
    move.b  #$3,$23(a6)                                 ; 1A73A passo_do_script
loc_1A740:
    move.w  #$ff00,d1                                   ; 1A740
    btst.b  #$7,$c(a6)                                  ; 1A744 direcao(b7)/costas(b4)
    bne.b   loc_1A74E                                   ; 1A74A
    neg.w   d1                                          ; 1A74C
loc_1A74E:
    move.w  d1,$44(a6)                                  ; 1A74E alvo_vel_x
    bra.w   loc_1ABF2                                   ; 1A752
loc_1A756:
    cmpi.b  #$4,$23(a6)                                 ; 1A756 passo_do_script
    beq.b   loc_1A786                                   ; 1A75C
    move.b  #$4,$22(a6)                                 ; 1A75E estado
    lea.l   script_1B1DE(pc),a0                         ; 1A764 script_1B1DE
    move.l  a0,$28(a6)                                  ; 1A768 script
    move.b  #$4,$23(a6)                                 ; 1A76C passo_do_script
    move.b  #$7,$24(a6)                                 ; 1A772 duracao_do_passo
    moveq   #$0,d0                                      ; 1A778
    move.w  d0,$40(a6)                                  ; 1A77A vel_x
    move.w  d0,$42(a6)                                  ; 1A77E acel_x
    move.w  d0,$44(a6)                                  ; 1A782 alvo_vel_x
loc_1A786:
    cmpi.b  #$1,$24(a6)                                 ; 1A786 duracao_do_passo
    beq.w   loc_1A1DC                                   ; 1A78C
    bra.w   loc_1ABF2                                   ; 1A790
loc_1A794:
    move.b  #$19,$22(a6)                                ; 1A794 estado
    lea.l   script_1B226(pc),a0                         ; 1A79A script_1B226
    move.l  a0,$28(a6)                                  ; 1A79E script
    move.b  #$1,$24(a6)                                 ; 1A7A2 duracao_do_passo
    moveq   #$0,d0                                      ; 1A7A8
    move.b  d0,$23(a6)                                  ; 1A7AA passo_do_script
    move.w  d0,$40(a6)                                  ; 1A7AE vel_x
    move.w  d0,$42(a6)                                  ; 1A7B2 acel_x
    move.w  d0,$44(a6)                                  ; 1A7B6 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 1A7BA vel_z
    move.w  d0,$48(a6)                                  ; 1A7BE acel_z
    move.w  d0,$4a(a6)                                  ; 1A7C2 alvo_vel_z

elmo_2_estado_25_pulo_contra_montado:
    cmpi.b  #$1,$23(a6)                                 ; 1A7C6 passo_do_script
    bcs.w   loc_1ABF2                                   ; 1A7CC
    bne.b   loc_1A7E8                                   ; 1A7D0
    cmpi.b  #$1,$24(a6)                                 ; 1A7D2 duracao_do_passo
    bne.w   loc_1ABF2                                   ; 1A7D8
    move.w  #$fc00,$4c(a6)                              ; 1A7DC vel_y
    bclr.b  #$4,$58(a6)                                 ; 1A7E2 colisao
loc_1A7E8:
    btst.b  #$4,$58(a6)                                 ; 1A7E8 colisao
    bne.w   loc_1A1DC                                   ; 1A7EE
    bra.w   loc_1ABF2                                   ; 1A7F2

elmo_2_estado_26_sem_uso:
    move.w  $ec2a.w,d0                                  ; 1A7F6 contador_de_quadros
    andi.w  #$7,d0                                      ; 1A7FA
    cmp.b   $f(a6),d0                                   ; 1A7FE fase_de_decisao
    beq.b   loc_1A808                                   ; 1A802
    moveq   #-$1,d3                                     ; 1A804
    rts                                                 ; 1A806
loc_1A808:
    lea.l   tabela_de_alcance_dos_golpes_elmo_2(pc),a1  ; 1A808 tabela_de_alcance_dos_golpes_elmo_2
    jmp     ia_escolhe_ataque.l                         ; 1A80C
loc_1A812:
    move.b  $3d(a6),d0                                  ; 1A812 temperamento
    andi.b  #$3,d0                                      ; 1A816
    bne.b   loc_1A824                                   ; 1A81A
    tst.b   $1(a5)                                      ; 1A81C
    bne.w   loc_1A794                                   ; 1A820
loc_1A824:
    lea.l   tabela_de_golpes_elmo_2(pc),a0              ; 1A824 tabela_de_golpes_elmo_2
    add.w   d3,d3                                       ; 1A828
    add.w   d3,d3                                       ; 1A82A
    movea.l (a0,d3.w),a0                                ; 1A82C
    jmp     (a0)                                        ; 1A830

elmo_2_golpe_0:
    cmpi.b  #$11,$22(a6)                                ; 1A832 estado
    beq.b   elmo_2_golpe_1                              ; 1A838
    move.b  #$10,$22(a6)                                ; 1A83A estado
    lea.l   script_1AF9E(pc),a0                         ; 1A840 script_1AF9E
    bra.b   loc_1A86E                                   ; 1A844

elmo_2_golpe_1:
    move.b  #$12,$22(a6)                                ; 1A846 estado
    lea.l   script_1B0C2(pc),a0                         ; 1A84C script_1B0C2
    bra.b   loc_1A86E                                   ; 1A850

elmo_2_golpe_2:
    move.b  #$15,$22(a6)                                ; 1A852 estado
    lea.l   script_1B13C(pc),a0                         ; 1A858 script_1B13C
    bra.b   loc_1A86E                                   ; 1A85C
    move.b  #$18,$22(a6)                                ; 1A85E estado
    bchg.b  #$7,$c(a6)                                  ; 1A864 direcao(b7)/costas(b4)
    lea.l   loc_1B1BE(pc),a0                            ; 1A86A
loc_1A86E:
    move.l  a0,$28(a6)                                  ; 1A86E script
    move.b  #$1,$24(a6)                                 ; 1A872 duracao_do_passo
    moveq   #$0,d0                                      ; 1A878
    move.b  d0,$23(a6)                                  ; 1A87A passo_do_script
    move.w  d0,$40(a6)                                  ; 1A87E vel_x
    move.w  d0,$42(a6)                                  ; 1A882 acel_x
    move.w  d0,$44(a6)                                  ; 1A886 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 1A88A vel_z
    move.w  d0,$48(a6)                                  ; 1A88E acel_z
    move.w  d0,$4a(a6)                                  ; 1A892 alvo_vel_z
    move.b  #$98,$3e(a6)                                ; 1A896 som_do_golpe

elmo_2_estado_16_ataque_1:
    tst.b   $23(a6)                                     ; 1A89C passo_do_script
    bne.w   loc_1ABF2                                   ; 1A8A0
    cmpi.b  #$2,$24(a6)                                 ; 1A8A4 duracao_do_passo
    bcs.w   loc_1ABF2                                   ; 1A8AA
    beq.w   loc_1A1DC                                   ; 1A8AE
    bsr.w   elmo_2_estado_26_sem_uso                    ; 1A8B2
    tst.w   d3                                          ; 1A8B6
    bpl.w   loc_1A812                                   ; 1A8B8
    bra.w   loc_1ABF2                                   ; 1A8BC

elmo_2_reacao_00:
    cmpi.b  #$2,$7b(a6)                                 ; 1A8C0 vulnerabilidade
    bcc.w   elmo_2_reacao_04                            ; 1A8C6
    tst.b   $70(a6)                                     ; 1A8CA energia
    beq.w   elmo_2_reacao_04                            ; 1A8CE
    moveq   #-$6d,d0                                    ; 1A8D2
    tst.b   $7b(a6)                                     ; 1A8D4 vulnerabilidade
    bne.b   elmo_2_reacao_01                            ; 1A8D8
    move.b  #$6,$22(a6)                                 ; 1A8DA estado
    lea.l   script_1B2A0(pc),a0                         ; 1A8E0 script_1B2A0
    bra.b   loc_1A914                                   ; 1A8E4

elmo_2_reacao_01:
    moveq   #-$6d,d0                                    ; 1A8E6
    move.b  #$2,$79(a6)                                 ; 1A8E8 golpe_recebido
    move.b  #$7,$22(a6)                                 ; 1A8EE estado
    lea.l   script_1B2D0(pc),a0                         ; 1A8F4 script_1B2D0
    bra.b   loc_1A914                                   ; 1A8F8

elmo_2_reacao_02:
    moveq   #-$6c,d0                                    ; 1A8FA
    move.b  #$8,$22(a6)                                 ; 1A8FC estado
    lea.l   script_1B300(pc),a0                         ; 1A902 script_1B300
    bra.b   loc_1A914                                   ; 1A906

elmo_2_reacao_03:
    moveq   #-$6c,d0                                    ; 1A908
    move.b  #$9,$22(a6)                                 ; 1A90A estado
    lea.l   script_1B300(pc),a0                         ; 1A910 script_1B300
loc_1A914:
    move.b  $79(a6),$7b(a6)                             ; 1A914 golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                     ; 1A91A golpe_recebido
    move.l  a0,$28(a6)                                  ; 1A91E script
    jsr     toca_som.l                                  ; 1A922 Poe o comando D0 na fila $EC40.
    clr.b   $23(a6)                                     ; 1A928 passo_do_script
    move.b  #$1,$24(a6)                                 ; 1A92C duracao_do_passo
    moveq   #$0,d0                                      ; 1A932
    move.w  d0,$40(a6)                                  ; 1A934 vel_x
    move.w  d0,$44(a6)                                  ; 1A938 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 1A93C vel_z
    move.w  d0,$4a(a6)                                  ; 1A940 alvo_vel_z
    move.b  $7a(a6),d0                                  ; 1A944
    jmp     desconta_energia.l                          ; 1A948

elmo_2_estado_06_atingido_1:
    tst.b   $23(a6)                                     ; 1A94E passo_do_script
    bne.w   loc_1ABF2                                   ; 1A952
    cmpi.b  #$2,$24(a6)                                 ; 1A956 duracao_do_passo
    bne.w   loc_1ABF2                                   ; 1A95C
    clr.b   $7b(a6)                                     ; 1A960 vulnerabilidade
    bra.w   loc_1A1DC                                   ; 1A964

elmo_2_reacao_04:
    move.b  #$ff,$79(a6)                                ; 1A968 golpe_recebido
    move.b  #$a,$22(a6)                                 ; 1A96E estado
    lea.l   script_1B324(pc),a0                         ; 1A974 script_1B324
    bra.b   loc_1A98A                                   ; 1A978
    move.b  #$ff,$79(a6)                                ; 1A97A golpe_recebido
    move.b  #$b,$22(a6)                                 ; 1A980 estado
    lea.l   script_1B324(pc),a0                         ; 1A986 script_1B324
loc_1A98A:
    move.b  $79(a6),$7b(a6)                             ; 1A98A golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                     ; 1A990 golpe_recebido
    move.l  a0,$28(a6)                                  ; 1A994 script
    clr.b   $23(a6)                                     ; 1A998 passo_do_script
    move.b  #$1,$24(a6)                                 ; 1A99C duracao_do_passo
    moveq   #$0,d0                                      ; 1A9A2
    move.w  d0,$46(a6)                                  ; 1A9A4 vel_z
    move.w  d0,$4a(a6)                                  ; 1A9A8 alvo_vel_z
    move.w  #$fd00,d1                                   ; 1A9AC
    btst.b  #$7,$c(a6)                                  ; 1A9B0 direcao(b7)/costas(b4)
    beq.b   loc_1A9BA                                   ; 1A9B6
    neg.w   d1                                          ; 1A9B8
loc_1A9BA:
    move.w  #$fc00,$4c(a6)                              ; 1A9BA vel_y
    move.w  d1,$40(a6)                                  ; 1A9C0 vel_x
    move.w  d1,$44(a6)                                  ; 1A9C4 alvo_vel_x
    bclr.b  #$4,$58(a6)                                 ; 1A9C8 colisao
    move.b  $7a(a6),d0                                  ; 1A9CE
    jsr     desconta_energia.l                          ; 1A9D2 Desconta D0 da energia +$70.
    moveq   #-$6b,d0                                    ; 1A9D8
    jsr     toca_som.l                                  ; 1A9DA Poe o comando D0 na fila $EC40.
    tst.b   $70(a6)                                     ; 1A9E0 energia
    bne.b   loc_1A9F0                                   ; 1A9E4
    moveq   #$1,d1                                      ; 1A9E6
    jsr     sub_195E2.l                                 ; 1A9E8
    moveq   #$54,d0                                     ; 1A9EE
loc_1A9F0:
    jmp     toca_som.l                                  ; 1A9F0

elmo_2_estado_10_derrubado_1:
    btst.b  #$4,$58(a6)                                 ; 1A9F6 colisao
    bne.w   loc_1AAAA                                   ; 1A9FC
    bra.w   loc_1ABF2                                   ; 1AA00

elmo_2_reacao_06:
    move.b  #$ff,$7b(a6)                                ; 1AA04 vulnerabilidade
    clr.b   $79(a6)                                     ; 1AA0A golpe_recebido
    move.b  #$c,$22(a6)                                 ; 1AA0E estado
    lea.l   script_1B36C(pc),a0                         ; 1AA14 script_1B36C
    move.l  a0,$28(a6)                                  ; 1AA18 script
    clr.b   $23(a6)                                     ; 1AA1C passo_do_script
    move.b  #$d,$24(a6)                                 ; 1AA20 duracao_do_passo
    moveq   #$0,d0                                      ; 1AA26
    move.w  d0,$40(a6)                                  ; 1AA28 vel_x
    move.w  d0,$44(a6)                                  ; 1AA2C alvo_vel_x
    move.w  d0,$46(a6)                                  ; 1AA30 vel_z
    move.w  d0,$4a(a6)                                  ; 1AA34 alvo_vel_z
    rts                                                 ; 1AA38

elmo_2_estado_12_arremessado:
    cmpi.b  #$4,$23(a6)                                 ; 1AA3A passo_do_script
    beq.b   loc_1AA7A                                   ; 1AA40
    bcs.w   loc_1ABF2                                   ; 1AA42
    btst.b  #$4,$58(a6)                                 ; 1AA46 colisao
    beq.w   loc_1ABF2                                   ; 1AA4C
    moveq   #$4,d0                                      ; 1AA50
    jsr     desconta_energia.l                          ; 1AA52 Desconta D0 da energia +$70.
    bchg.b  #$7,$c(a6)                                  ; 1AA58 direcao(b7)/costas(b4)
    tst.b   $70(a6)                                     ; 1AA5E energia
    bne.w   loc_1AAAA                                   ; 1AA62
    moveq   #$1,d1                                      ; 1AA66
    jsr     sub_195E2.l                                 ; 1AA68
    moveq   #$54,d0                                     ; 1AA6E
    jsr     toca_som.l                                  ; 1AA70 Poe o comando D0 na fila $EC40.
    bra.w   loc_1AAAA                                   ; 1AA76
loc_1AA7A:
    move.w  #$ffe0,d0                                   ; 1AA7A
    move.w  #$fd00,d1                                   ; 1AA7E
    btst.b  #$7,$c(a6)                                  ; 1AA82 direcao(b7)/costas(b4)
    beq.b   loc_1AA8E                                   ; 1AA88
    neg.w   d0                                          ; 1AA8A
    neg.w   d1                                          ; 1AA8C
loc_1AA8E:
    add.w   d0,$10(a6)                                  ; 1AA8E x
    subi.w  #$30,$18(a6)                                ; 1AA92 y
    move.w  #$fe00,$4c(a6)                              ; 1AA98 vel_y
    move.w  d1,$40(a6)                                  ; 1AA9E vel_x
    move.w  d1,$44(a6)                                  ; 1AAA2 alvo_vel_x
    bra.w   loc_1ABF2                                   ; 1AAA6
loc_1AAAA:
    move.b  #$1,$eca5.w                                 ; 1AAAA
    tst.b   $70(a6)                                     ; 1AAB0 energia
    beq.w   sub_1AB0E                                   ; 1AAB4
    move.b  #$ff,$7b(a6)                                ; 1AAB8 vulnerabilidade
    clr.b   $79(a6)                                     ; 1AABE golpe_recebido
    move.b  #$d,$22(a6)                                 ; 1AAC2 estado
    lea.l   script_1B3CC(pc),a0                         ; 1AAC8 script_1B3CC
    move.l  a0,$28(a6)                                  ; 1AACC script
    clr.b   $23(a6)                                     ; 1AAD0 passo_do_script
    move.b  #$1,$24(a6)                                 ; 1AAD4 duracao_do_passo
    moveq   #$0,d0                                      ; 1AADA
    move.w  d0,$40(a6)                                  ; 1AADC vel_x
    move.w  d0,$44(a6)                                  ; 1AAE0 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 1AAE4 vel_z
    move.w  d0,$4a(a6)                                  ; 1AAE8 alvo_vel_z
    moveq   #-$69,d0                                    ; 1AAEC
    jmp     toca_som.l                                  ; 1AAEE

elmo_2_estado_13_levantando:
    tst.b   $23(a6)                                     ; 1AAF4 passo_do_script
    bne.w   loc_1ABF2                                   ; 1AAF8
    cmpi.b  #$2,$24(a6)                                 ; 1AAFC duracao_do_passo
    bne.w   loc_1ABF2                                   ; 1AB02
    clr.b   $7b(a6)                                     ; 1AB06 vulnerabilidade
    bra.w   loc_1A1DC                                   ; 1AB0A

sub_1AB0E:
    move.b  #$ff,$7b(a6)                                ; 1AB0E vulnerabilidade
    clr.b   $79(a6)                                     ; 1AB14 golpe_recebido
    move.b  #$e,$22(a6)                                 ; 1AB18 estado
    lea.l   script_1B3FC(pc),a0                         ; 1AB1E script_1B3FC
    move.l  a0,$28(a6)                                  ; 1AB22 script
    clr.b   $23(a6)                                     ; 1AB26 passo_do_script
    move.b  #$1,$24(a6)                                 ; 1AB2A duracao_do_passo
    moveq   #$0,d0                                      ; 1AB30
    move.w  d0,$40(a6)                                  ; 1AB32 vel_x
    move.w  d0,$44(a6)                                  ; 1AB36 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 1AB3A vel_z
    move.w  d0,$4a(a6)                                  ; 1AB3E alvo_vel_z
    moveq   #-$69,d0                                    ; 1AB42
    jmp     toca_som.l                                  ; 1AB44

elmo_2_estado_14_morrendo:
    tst.b   $23(a6)                                     ; 1AB4A passo_do_script
    beq.w   loc_1ABF2                                   ; 1AB4E
    bsr.b   sub_1AB56                                   ; 1AB52
    bra.b   elmo_2_estado_15_sumindo                    ; 1AB54

sub_1AB56:
    move.b  #$ff,$7b(a6)                                ; 1AB56 vulnerabilidade
    clr.b   $79(a6)                                     ; 1AB5C golpe_recebido
    move.b  #$f,$22(a6)                                 ; 1AB60 estado
    lea.l   script_1B420(pc),a0                         ; 1AB66 script_1B420
    move.l  a0,$28(a6)                                  ; 1AB6A script
    clr.b   $23(a6)                                     ; 1AB6E passo_do_script
    move.b  #$1,$24(a6)                                 ; 1AB72 duracao_do_passo
    moveq   #$0,d0                                      ; 1AB78
    move.w  d0,$40(a6)                                  ; 1AB7A vel_x
    move.w  d0,$44(a6)                                  ; 1AB7E alvo_vel_x
    move.w  d0,$46(a6)                                  ; 1AB82 vel_z
    move.w  d0,$4a(a6)                                  ; 1AB86 alvo_vel_z
    subq.w  #$1,$ed5a.w                                 ; 1AB8A inimigos_vivos
    move.b  $b(a6),$3f(a6)                              ; 1AB8E paleta; variante
    move.b  #$1e,$26(a6)                                ; 1AB94 temporizador
    rts                                                 ; 1AB9A

elmo_2_estado_15_sumindo:
    btst.b  #$3,$0.w(a6)                                ; 1AB9C flags
    beq.b   loc_1ABDE                                   ; 1ABA2
    tst.b   $26(a6)                                     ; 1ABA4 temporizador
    beq.w   loc_1ABF2                                   ; 1ABA8
    subq.b  #$1,$26(a6)                                 ; 1ABAC temporizador
    bne.b   loc_1ABBA                                   ; 1ABB0
    move.b  #$97,$b(a6)                                 ; 1ABB2 paleta
    bra.b   loc_1ABCE                                   ; 1ABB8
loc_1ABBA:
    move.b  $3f(a6),$b(a6)                              ; 1ABBA variante; paleta
    btst.b  #$0,$26(a6)                                 ; 1ABC0 temporizador
    bne.b   loc_1ABCE                                   ; 1ABC6
    move.b  #$0,$b(a6)                                  ; 1ABC8 paleta
loc_1ABCE:
    jsr     libera_paleta.l                             ; 1ABCE Libera a linha de paleta do objeto.
    jsr     aloca_paleta.l                              ; 1ABD4 Procura ou carrega a paleta +$0B numa das linhas do hardware.
    bra.w   loc_1ABF2                                   ; 1ABDA
loc_1ABDE:
    clr.b   $7b(a6)                                     ; 1ABDE vulnerabilidade
    clr.w   $0.w(a6)                                    ; 1ABE2 flags
    jsr     libera_paleta.l                             ; 1ABE6 Libera a linha de paleta do objeto.
    jmp     oculta_sprite.l                             ; 1ABEC
loc_1ABF2:
    jsr     acelera_x.l                                 ; 1ABF2 Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z.l                                 ; 1ABF8 Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade.l                                 ; 1ABFE Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao.l                           ; 1AC04 Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     colisao_cenario.l                           ; 1AC0A Compara com o mapa de alturas.
    jsr     ia_distancias.l                             ; 1AC10 Distancia ao quadrado ate cada jogador e escolha do alvo.
    jsr     ia_montaria_livre.l                         ; 1AC16 Procura montaria sem dono mais proxima que o jogador.
    jsr     script_com_caixa_salvando.l                 ; 1AC1C Salva a posicao base e cai em $BD66.
    jsr     toca_som_do_golpe.l                         ; 1AC22 Toca +$3E no segundo passo do script.
    cmpi.b  #$17,$22(a6)                                ; 1AC28 estado
    beq.b   loc_1AC52                                   ; 1AC2E
    jsr     sub_0ADB2.l                                 ; 1AC30
    tst.b   d0                                          ; 1AC36
    beq.b   loc_1AC60                                   ; 1AC38
    cmpi.b  #$10,$22(a6)                                ; 1AC3A estado
    bne.b   loc_1AC52                                   ; 1AC40
    move.b  #$11,$22(a6)                                ; 1AC42 estado
    lea.l   script_1B048(pc),a0                         ; 1AC48 script_1B048
    move.l  a0,$28(a6)                                  ; 1AC4C script
    bra.b   loc_1AC60                                   ; 1AC50
loc_1AC52:
    cmpi.b  #$3,$22(a6)                                 ; 1AC52 estado
    bne.b   loc_1AC60                                   ; 1AC58
    move.b  #$1,$25(a6)                                 ; 1AC5A
loc_1AC60:
    jmp     desenha_base_centro.l                       ; 1AC60
    cmpi.b  #$e,$22(a6)                                 ; 1AC66 estado
    bne.b   loc_1AC7C                                   ; 1AC6C
    btst.b  #$0,$24(a6)                                 ; 1AC6E duracao_do_passo
    beq.b   loc_1AC7C                                   ; 1AC74
    jmp     oculta_sprite.l                             ; 1AC76
loc_1AC7C:
    jmp     desenha_base_centro.l                       ; 1AC7C
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 1AC82
    dc.w    $4E71,$4E71,$4E71,$4E71                     ; 1AC92
loc_1AC9A:
    dc.w    $5100,$3100,$4100,$2100,$0400,$3900,$2900,$4900; 1AC9A
tabela_de_estados_elmo_2:
    dc.l    elmo_2_estado_00_parado
    dc.l    elmo_2_estado_01_perseguindo
    dc.l    elmo_2_estado_02_investida
    dc.l    elmo_2_estado_03_salto_da_investida
    dc.l    elmo_2_estado_04_salto_de_degrau
    dc.l    elmo_2_estado_04_salto_de_degrau
    dc.l    elmo_2_estado_06_atingido_1
    dc.l    elmo_2_estado_06_atingido_1
    dc.l    elmo_2_estado_06_atingido_1
    dc.l    elmo_2_estado_06_atingido_1
    dc.l    elmo_2_estado_10_derrubado_1
    dc.l    elmo_2_estado_10_derrubado_1
    dc.l    elmo_2_estado_12_arremessado
    dc.l    elmo_2_estado_13_levantando
    dc.l    elmo_2_estado_14_morrendo
    dc.l    elmo_2_estado_15_sumindo
    dc.l    elmo_2_estado_16_ataque_1
    dc.l    elmo_2_estado_16_ataque_1
    dc.l    elmo_2_estado_16_ataque_1
    dc.l    elmo_2_estado_16_ataque_1
    dc.l    elmo_2_estado_16_ataque_1
    dc.l    elmo_2_estado_16_ataque_1
    dc.l    elmo_2_estado_16_ataque_1
    dc.l    elmo_2_estado_16_ataque_1
    dc.l    elmo_2_estado_16_ataque_1
    dc.l    elmo_2_estado_25_pulo_contra_montado
    dc.l    elmo_2_estado_26_sem_uso
tabela_de_reacoes_elmo_2:
    dc.l    elmo_2_reacao_00
    dc.l    elmo_2_reacao_01
    dc.l    elmo_2_reacao_02
    dc.l    elmo_2_reacao_03
    dc.l    elmo_2_reacao_04
    dc.l    elmo_2_reacao_04
    dc.l    elmo_2_reacao_06
    dc.l    elmo_2_reacao_06
    dc.l    elmo_2_reacao_06
    dc.l    elmo_2_reacao_06
    dc.l    elmo_2_reacao_06
tabela_de_alcance_dos_golpes_elmo_2:
    dc.w    $0001,$AF9E,$0001,$B0C2,$0001,$B13C,$0001,$B13C; 1AD42
    dc.w    $0001,$B13C,$0001,$B13C,$0001,$B13C         ; 1AD52
tabela_de_golpes_elmo_2:
    dc.l    elmo_2_golpe_0
    dc.l    elmo_2_golpe_1
    dc.l    elmo_2_golpe_2
    dc.l    elmo_2_golpe_2
    dc.l    elmo_2_golpe_2
    dc.l    elmo_2_golpe_2
    dc.l    elmo_2_golpe_2
    dc.w    $0000,$00FF,$0000,$0000                     ; 1AD7A
script_1AD82:
* script de 12 bytes por passo, 2 passos
    dc.w    2
    dc.b    $10,$01,$FF,$F8,$00,$02,$FE,$12,$CC,$FE,$00,$7B     ; dur 16 dx -8 dy 2 quadro 123
    dc.b    $20,$01,$FF,$FE,$00,$05,$F8,$0C,$C9,$FB,$00,$A3     ; dur 32 dx -2 dy 5 quadro 163
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1AD9C
script_1ADA6:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $06,$01,$00,$0A,$00,$00,$EC,$00,$CE,$00,$00,$6F     ; dur 6 dx 10 dy 0 quadro 111
    dc.b    $06,$01,$00,$0A,$00,$01,$EC,$00,$CD,$FF,$00,$70     ; dur 6 dx 10 dy 1 quadro 112
    dc.b    $06,$01,$00,$0B,$00,$04,$EB,$FF,$CA,$FC,$00,$71     ; dur 6 dx 11 dy 4 quadro 113
    dc.b    $06,$01,$00,$0B,$00,$07,$EB,$FF,$C7,$F9,$00,$72     ; dur 6 dx 11 dy 7 quadro 114
    dc.b    $06,$01,$00,$0A,$00,$04,$EC,$00,$CA,$FC,$00,$73     ; dur 6 dx 10 dy 4 quadro 115
    dc.b    $06,$01,$00,$0A,$00,$01,$EC,$00,$CD,$FF,$00,$74     ; dur 6 dx 10 dy 1 quadro 116
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1ADF0
script_1ADFA:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $06,$01,$00,$0A,$00,$01,$EC,$00,$CD,$FF,$00,$74     ; dur 6 dx 10 dy 1 quadro 116
    dc.b    $06,$01,$00,$0A,$00,$04,$EC,$00,$CA,$FC,$00,$73     ; dur 6 dx 10 dy 4 quadro 115
    dc.b    $06,$01,$00,$0B,$00,$07,$EB,$FF,$C7,$F9,$00,$72     ; dur 6 dx 11 dy 7 quadro 114
    dc.b    $06,$01,$00,$0B,$00,$04,$EB,$FF,$CA,$FC,$00,$71     ; dur 6 dx 11 dy 4 quadro 113
    dc.b    $06,$01,$00,$0A,$00,$01,$EC,$00,$CD,$FF,$00,$70     ; dur 6 dx 10 dy 1 quadro 112
    dc.b    $06,$01,$00,$0A,$00,$00,$EC,$00,$CE,$00,$00,$6F     ; dur 6 dx 10 dy 0 quadro 111
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1AE44
script_1AE4E:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $06,$01,$00,$01,$00,$04,$F5,$09,$CA,$FC,$00,$75     ; dur 6 dx 1 dy 4 quadro 117
    dc.b    $06,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$00,$76     ; dur 6 dx 0 dy 0 quadro 118
    dc.b    $06,$01,$00,$02,$00,$05,$F4,$08,$C9,$FB,$00,$77     ; dur 6 dx 2 dy 5 quadro 119
    dc.b    $06,$01,$00,$01,$00,$04,$F5,$09,$CA,$FC,$00,$78     ; dur 6 dx 1 dy 4 quadro 120
    dc.b    $06,$01,$00,$03,$00,$04,$F3,$07,$CA,$FC,$00,$79     ; dur 6 dx 3 dy 4 quadro 121
    dc.b    $06,$01,$00,$02,$00,$05,$F4,$08,$C9,$FB,$00,$7A     ; dur 6 dx 2 dy 5 quadro 122
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1AE98
script_1AEA2:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $06,$01,$00,$02,$00,$05,$F4,$08,$C9,$FB,$00,$7A     ; dur 6 dx 2 dy 5 quadro 122
    dc.b    $06,$01,$00,$03,$00,$04,$F3,$07,$CA,$FC,$00,$79     ; dur 6 dx 3 dy 4 quadro 121
    dc.b    $06,$01,$00,$01,$00,$04,$F5,$09,$CA,$FC,$00,$78     ; dur 6 dx 1 dy 4 quadro 120
    dc.b    $06,$01,$00,$02,$00,$05,$F4,$08,$C9,$FB,$00,$77     ; dur 6 dx 2 dy 5 quadro 119
    dc.b    $06,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$00,$76     ; dur 6 dx 0 dy 0 quadro 118
    dc.b    $06,$01,$00,$01,$00,$04,$F5,$09,$CA,$FC,$00,$75     ; dur 6 dx 1 dy 4 quadro 117
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1AEEC
script_1AEF6:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $06,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$00,$89     ; dur 6 dx 0 dy 0 quadro 137
    dc.b    $06,$01,$FF,$FA,$00,$00,$FC,$10,$CE,$00,$00,$8A     ; dur 6 dx -6 dy 0 quadro 138
    dc.b    $06,$01,$FF,$FD,$00,$00,$F9,$0D,$CE,$00,$00,$8B     ; dur 6 dx -3 dy 0 quadro 139
    dc.b    $06,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$00,$8C     ; dur 6 dx 0 dy 0 quadro 140
    dc.b    $06,$01,$FF,$F8,$00,$00,$FE,$12,$CE,$00,$00,$8D     ; dur 6 dx -8 dy 0 quadro 141
    dc.b    $06,$01,$FF,$FB,$00,$00,$FB,$0F,$CE,$00,$00,$8E     ; dur 6 dx -5 dy 0 quadro 142
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1AF40
script_1AF4A:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $04,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$00,$89     ; dur 4 dx 0 dy 0 quadro 137
    dc.b    $04,$01,$FF,$FA,$00,$00,$FC,$10,$CE,$00,$00,$8A     ; dur 4 dx -6 dy 0 quadro 138
    dc.b    $04,$01,$FF,$FD,$00,$00,$F9,$0D,$CE,$00,$00,$8B     ; dur 4 dx -3 dy 0 quadro 139
    dc.b    $04,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$00,$8C     ; dur 4 dx 0 dy 0 quadro 140
    dc.b    $04,$01,$FF,$F8,$00,$00,$FE,$12,$CE,$00,$00,$8D     ; dur 4 dx -8 dy 0 quadro 141
    dc.b    $04,$01,$FF,$FB,$00,$00,$FB,$0F,$CE,$00,$00,$8E     ; dur 4 dx -5 dy 0 quadro 142
    dc.w    $FFFF,$0102,$0003,$001E,$C4E0               ; 1AF94
script_1AF9E:
* script de 12 bytes por passo, 10 passos
    dc.w    10
    dc.b    $0A,$01,$FF,$F3,$00,$02,$03,$17,$CC,$FE,$00,$7C     ; dur 10 dx -13 dy 2 quadro 124
    dc.b    $0C,$01,$FF,$F3,$00,$02,$03,$17,$CC,$FE,$00,$7C     ; dur 12 dx -13 dy 2 quadro 124
    dc.b    $02,$01,$FF,$FB,$00,$02,$FB,$0F,$CC,$FE,$00,$7D     ; dur 2 dx -5 dy 2 quadro 125
    dc.b    $01,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$00,$7E     ; dur 1 dx 4 dy 2 quadro 126
    dc.b    $01,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$00,$7E     ; dur 1 dx 4 dy 2 quadro 126
    dc.b    $02,$01,$FF,$FB,$00,$02,$FB,$0F,$CC,$FE,$00,$7F     ; dur 2 dx -5 dy 2 quadro 127
    dc.b    $02,$01,$FF,$FB,$00,$02,$FB,$0F,$CC,$FE,$00,$7F     ; dur 2 dx -5 dy 2 quadro 127
    dc.b    $04,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$00,$7E     ; dur 4 dx 4 dy 2 quadro 126
    dc.b    $04,$01,$FF,$FB,$00,$02,$FB,$0F,$CC,$FE,$00,$7D     ; dur 4 dx -5 dy 2 quadro 125
    dc.b    $04,$01,$FF,$F3,$00,$02,$03,$17,$CC,$FE,$00,$7C     ; dur 4 dx -13 dy 2 quadro 124
    dc.w    $8000,$0000,$8000,$0000,$80A6,$EFDD,$80A7,$0CCF; 1B018
    dc.w    $80A7,$0CCF,$80A8,$1AE4,$8000,$0000,$8000,$0000; 1B028
    dc.w    $8000,$0000,$8000,$0000,$0102,$0003,$001E,$C4E0; 1B038
script_1B048:
* script de 12 bytes por passo, 7 passos
    dc.w    7
    dc.b    $1E,$01,$FF,$F7,$00,$02,$FF,$13,$CC,$FE,$00,$80     ; dur 30 dx -9 dy 2 quadro 128
    dc.b    $04,$01,$FF,$F3,$00,$02,$03,$17,$CC,$FE,$00,$7C     ; dur 4 dx -13 dy 2 quadro 124
    dc.b    $02,$01,$FF,$FB,$00,$02,$FB,$0F,$CC,$FE,$00,$7D     ; dur 2 dx -5 dy 2 quadro 125
    dc.b    $01,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$00,$7E     ; dur 1 dx 4 dy 2 quadro 126
    dc.b    $01,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$00,$7E     ; dur 1 dx 4 dy 2 quadro 126
    dc.b    $02,$01,$FF,$FB,$00,$02,$FB,$0F,$CC,$FE,$00,$7F     ; dur 2 dx -5 dy 2 quadro 127
    dc.b    $01,$01,$FF,$F7,$00,$02,$FF,$13,$CC,$FE,$00,$80     ; dur 1 dx -9 dy 2 quadro 128
    dc.w    $8000,$0000,$8000,$0000,$80A6,$EFDD,$80A7,$0CCF; 1B09E
    dc.w    $80A7,$0CCF,$80A8,$1AE4,$80A9,$01E5,$0202,$0003; 1B0AE
    dc.w    $0018,$C4E0                                 ; 1B0BE
script_1B0C2:
* script de 12 bytes por passo, 7 passos
    dc.w    7
    dc.b    $1E,$01,$FF,$F8,$00,$02,$FE,$12,$CC,$FE,$00,$7B     ; dur 30 dx -8 dy 2 quadro 123
    dc.b    $04,$01,$FF,$F8,$00,$02,$FE,$12,$CC,$FE,$00,$81     ; dur 4 dx -8 dy 2 quadro 129
    dc.b    $02,$01,$FF,$FE,$00,$02,$F8,$0C,$CC,$FE,$00,$82     ; dur 2 dx -2 dy 2 quadro 130
    dc.b    $01,$01,$00,$0A,$00,$02,$EC,$00,$CC,$FE,$00,$83     ; dur 1 dx 10 dy 2 quadro 131
    dc.b    $01,$01,$00,$0A,$00,$02,$EC,$00,$CC,$FE,$00,$83     ; dur 1 dx 10 dy 2 quadro 131
    dc.b    $02,$01,$FF,$FC,$00,$02,$FA,$0E,$CC,$FE,$00,$84     ; dur 2 dx -4 dy 2 quadro 132
    dc.b    $01,$01,$FF,$F8,$00,$02,$FE,$12,$CC,$FE,$00,$7B     ; dur 1 dx -8 dy 2 quadro 123
    dc.w    $8000,$0000,$8000,$0000,$80AA,$03E6,$80AB,$17E3; 1B118
    dc.w    $80AB,$17E3,$80AC,$19C0,$80AD,$F9D9,$0504,$0004; 1B128
    dc.w    $0021,$C4F0                                 ; 1B138
script_1B13C:
* script de 12 bytes por passo, 8 passos
    dc.w    8
    dc.b    $04,$01,$FF,$F8,$00,$02,$FE,$12,$CC,$FE,$00,$7B     ; dur 4 dx -8 dy 2 quadro 123
    dc.b    $04,$01,$FF,$F3,$00,$02,$03,$17,$CC,$FE,$00,$85     ; dur 4 dx -13 dy 2 quadro 133
    dc.b    $02,$01,$FF,$F5,$00,$02,$01,$15,$CC,$FE,$00,$86     ; dur 2 dx -11 dy 2 quadro 134
    dc.b    $02,$01,$FF,$FE,$00,$02,$F8,$0C,$CC,$FE,$00,$87     ; dur 2 dx -2 dy 2 quadro 135
    dc.b    $01,$01,$00,$01,$00,$02,$F5,$09,$CC,$FE,$00,$88     ; dur 1 dx 1 dy 2 quadro 136
    dc.b    $01,$01,$00,$01,$00,$02,$F5,$09,$CC,$FE,$00,$88     ; dur 1 dx 1 dy 2 quadro 136
    dc.b    $02,$01,$FF,$FC,$00,$02,$FA,$0E,$CC,$FE,$00,$84     ; dur 2 dx -4 dy 2 quadro 132
    dc.b    $02,$01,$FF,$F8,$00,$02,$FE,$12,$CC,$FE,$00,$7B     ; dur 2 dx -8 dy 2 quadro 123
    dc.w    $8000,$0000,$8000,$0000,$80AE,$EFE7,$80AF,$F7F2; 1B19E
    dc.w    $80B0,$16E8,$80B0,$16E8,$80B1,$10C9,$80B2,$F8D6; 1B1AE
loc_1B1BE:
    dc.w    $0504,$0000,$0010,$D0F0                     ; 1B1BE
script_1B1C6:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $08,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$00,$94     ; dur 8 dx 0 dy 0 quadro 148
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1B1D4
script_1B1DE:
* script de 12 bytes por passo, 5 passos
    dc.w    5
    dc.b    $08,$01,$FF,$FC,$00,$02,$FA,$0E,$CC,$FE,$00,$8F     ; dur 8 dx -4 dy 2 quadro 143
    dc.b    $04,$01,$FF,$F9,$00,$02,$FD,$11,$CC,$FE,$00,$90     ; dur 4 dx -7 dy 2 quadro 144
    dc.b    $3C,$01,$FF,$F5,$00,$02,$01,$15,$CC,$FE,$00,$91     ; dur 60 dx -11 dy 2 quadro 145
    dc.b    $3C,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$00,$92     ; dur 60 dx 0 dy 0 quadro 146
    dc.b    $08,$01,$FF,$FC,$00,$02,$FA,$0E,$CC,$FE,$00,$8F     ; dur 8 dx -4 dy 2 quadro 143
    dc.w    $FFFF,$0504,$0004,$0024,$BA00               ; 1B21C
script_1B226:
* script de 12 bytes por passo, 7 passos
    dc.w    7
    dc.b    $08,$01,$FF,$FC,$00,$02,$FA,$0E,$CC,$FE,$00,$8F     ; dur 8 dx -4 dy 2 quadro 143
    dc.b    $04,$01,$FF,$F9,$00,$02,$FD,$11,$CC,$FE,$00,$90     ; dur 4 dx -7 dy 2 quadro 144
    dc.b    $10,$01,$FF,$F5,$00,$02,$01,$15,$CC,$FE,$00,$91     ; dur 16 dx -11 dy 2 quadro 145
    dc.b    $04,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$00,$92     ; dur 4 dx 0 dy 0 quadro 146
    dc.b    $04,$01,$00,$09,$00,$00,$ED,$01,$CE,$00,$00,$93     ; dur 4 dx 9 dy 0 quadro 147
    dc.b    $FF,$01,$00,$09,$00,$00,$ED,$01,$CE,$00,$00,$93     ; dur 255 dx 9 dy 0 quadro 147
    dc.b    $FF,$01,$00,$09,$00,$00,$ED,$01,$CE,$00,$00,$93     ; dur 255 dx 9 dy 0 quadro 147
    dc.w    $8000,$0000,$8000,$0000,$8000,$0000,$805C,$EFCE; 1B27C
    dc.w    $805D,$11FE,$8000,$0000,$8000,$0000,$0000,$00FF; 1B28C
    dc.w    $0000,$0000                                 ; 1B29C
script_1B2A0:
* script de 12 bytes por passo, 3 passos
    dc.w    3
    dc.b    $3C,$01,$00,$05,$00,$00,$F1,$05,$CE,$00,$00,$97     ; dur 60 dx 5 dy 0 quadro 151
    dc.b    $06,$01,$FF,$FF,$00,$00,$F7,$0B,$CE,$00,$00,$95     ; dur 6 dx -1 dy 0 quadro 149
    dc.b    $10,$01,$FF,$FD,$00,$00,$F9,$0D,$CE,$00,$00,$96     ; dur 16 dx -3 dy 0 quadro 150
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1B2C6
script_1B2D0:
* script de 12 bytes por passo, 3 passos
    dc.w    3
    dc.b    $3C,$01,$00,$01,$FF,$FE,$F5,$09,$DA,$02,$00,$98     ; dur 60 dx 1 dy -2 quadro 152
    dc.b    $10,$01,$FF,$FC,$00,$00,$FA,$0E,$CE,$00,$00,$96     ; dur 16 dx -4 dy 0 quadro 150
    dc.b    $06,$01,$00,$05,$00,$00,$F1,$05,$CE,$00,$00,$97     ; dur 6 dx 5 dy 0 quadro 151
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1B2F6
script_1B300:
* script de 12 bytes por passo, 2 passos
    dc.w    2
    dc.b    $3C,$01,$00,$01,$FF,$FE,$F5,$09,$DA,$02,$00,$98     ; dur 60 dx 1 dy -2 quadro 152
    dc.b    $10,$01,$00,$07,$FF,$FE,$EF,$03,$DA,$02,$00,$99     ; dur 16 dx 7 dy -2 quadro 153
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1B31A
script_1B324:
* script de 12 bytes por passo, 5 passos
    dc.w    5
    dc.b    $0C,$01,$00,$08,$00,$00,$F8,$F8,$00,$00,$00,$9E     ; dur 12 dx 8 dy 0 quadro 158
    dc.b    $08,$01,$FF,$F8,$00,$00,$08,$08,$00,$00,$00,$96     ; dur 8 dx -8 dy 0 quadro 150
    dc.b    $10,$01,$00,$00,$00,$00,$00,$00,$00,$00,$00,$A1     ; dur 16 dx 0 dy 0 quadro 161
    dc.b    $FF,$01,$00,$00,$00,$00,$00,$00,$00,$00,$00,$A2     ; dur 255 dx 0 dy 0 quadro 162
    dc.b    $FF,$01,$00,$00,$00,$00,$00,$00,$00,$00,$00,$A2     ; dur 255 dx 0 dy 0 quadro 162
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1B362
script_1B36C:
* script de 12 bytes por passo, 7 passos
    dc.w    7
    dc.b    $0C,$01,$FF,$DC,$FF,$FE,$1A,$2E,$DA,$02,$00,$98     ; dur 12 dx -36 dy -2 quadro 152
    dc.b    $0C,$00,$00,$00,$FF,$F0,$00,$00,$10,$10,$00,$9A     ; dur 12 dx 0 dy -16 quadro 154
    dc.b    $18,$00,$00,$0A,$FF,$EE,$F6,$F6,$12,$12,$00,$9B     ; dur 24 dx 10 dy -18 quadro 155
    dc.b    $08,$00,$FF,$FE,$FF,$F6,$02,$02,$0A,$0A,$00,$9C     ; dur 8 dx -2 dy -10 quadro 156
    dc.b    $01,$00,$FF,$E0,$FF,$D0,$20,$20,$30,$30,$00,$9D     ; dur 1 dx -32 dy -48 quadro 157
    dc.b    $FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$9D     ; dur 255 dx 0 dy 0 quadro 157
    dc.b    $FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$9D     ; dur 255 dx 0 dy 0 quadro 157
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1B3C2
script_1B3CC:
* script de 12 bytes por passo, 3 passos
    dc.w    3
    dc.b    $08,$01,$00,$00,$00,$04,$00,$00,$FC,$FC,$00,$A0     ; dur 8 dx 0 dy 4 quadro 160
    dc.b    $3C,$01,$00,$00,$00,$04,$00,$00,$FC,$FC,$00,$9E     ; dur 60 dx 0 dy 4 quadro 158
    dc.b    $08,$01,$00,$00,$00,$04,$00,$00,$FC,$FC,$00,$9F     ; dur 8 dx 0 dy 4 quadro 159
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1B3F2
script_1B3FC:
* script de 12 bytes por passo, 2 passos
    dc.w    2
    dc.b    $01,$01,$00,$00,$00,$04,$00,$00,$FC,$FC,$00,$9E     ; dur 1 dx 0 dy 4 quadro 158
    dc.b    $01,$01,$00,$00,$00,$04,$00,$00,$FC,$FC,$00,$9E     ; dur 1 dx 0 dy 4 quadro 158
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1B416
script_1B420:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $3C,$01,$00,$00,$00,$04,$00,$00,$FC,$FC,$00,$9E     ; dur 60 dx 0 dy 4 quadro 158
    dc.w    $FFFF,$4E71,$4E71                           ; 1B42E

sub_1B434:
    move.b  #$1f,$b(a6)                                 ; 1B434 paleta
    bsr.b   sub_1B47C                                   ; 1B43A
    clr.b   $5c(a6)                                     ; 1B43C
    move.b  $a(a6),$5d(a6)                              ; 1B440
    move.b  #$5,$79(a6)                                 ; 1B446 golpe_recebido
    moveq   #$20,d0                                     ; 1B44C
    jmp     cria_arma.l                                 ; 1B44E

cria_objeto_1B454:
    move.b  #$18,$70(a6)                                ; 1B454 energia
    move.b  #$1f,$b(a6)                                 ; 1B45A paleta
    bsr.b   sub_1B47C                                   ; 1B460
    move.b  #$3c,$5c(a6)                                ; 1B462
    move.b  $a(a6),$5d(a6)                              ; 1B468
    jsr     sub_0C174.l                                 ; 1B46E
    moveq   #$20,d0                                     ; 1B474
    jmp     cria_arma.l                                 ; 1B476

sub_1B47C:
    move.b  #$4,$3f(a6)                                 ; 1B47C variante
    lea.l   soldado_de_elmo_3(pc),a0                    ; 1B482 soldado_de_elmo_3
    move.l  a0,$2(a6)                                   ; 1B486 manipulador
    lea.l   script_1C164(pc),a0                         ; 1B48A script_1C164
    move.l  a0,$28(a6)                                  ; 1B48E script
    move.w  #$f808,$52(a6)                              ; 1B492
    move.b  #$1,$24(a6)                                 ; 1B498 duracao_do_passo
    move.b  #$ff,$71(a6)                                ; 1B49E
    move.b  #$13,$73(a6)                                ; 1B4A4 golpes_que_da
    move.b  #$7f,$72(a6)                                ; 1B4AA golpes_que_recebe
    jmp     aloca_paleta.l                              ; 1B4B0

* Manipulador de objeto.
soldado_de_elmo_3:
    tst.b   $ec9f.w                                     ; 1B4B6 magia_em_curso
    beq.b   loc_1B4D8                                   ; 1B4BA
    cmpi.b  #$e,$22(a6)                                 ; 1B4BC estado
    beq.b   loc_1B4D2                                   ; 1B4C2
    cmpi.b  #$f,$22(a6)                                 ; 1B4C4 estado
    beq.b   loc_1B4D2                                   ; 1B4CA
    jmp     sub_0A8A0.l                                 ; 1B4CC
loc_1B4D2:
    jmp     desenha_base_centro.l                       ; 1B4D2
loc_1B4D8:
    tst.b   $64(a6)                                     ; 1B4D8 espera
    beq.b   loc_1B4FA                                   ; 1B4DC
    subq.b  #$1,$64(a6)                                 ; 1B4DE espera
    move.b  $58(a6),d0                                  ; 1B4E2 colisao
    andi.b  #$c0,d0                                     ; 1B4E6
    bne.b   loc_1B4FA                                   ; 1B4EA
    cmpi.b  #$8,$64(a6)                                 ; 1B4EC espera
    bcs.b   loc_1B4FA                                   ; 1B4F2
    move.b  #$7,$64(a6)                                 ; 1B4F4 espera
loc_1B4FA:
    jsr     restaura_posicao.l                          ; 1B4FA Volta a posicao base antes do deslocamento do script.
    move.b  $5d(a6),$a(a6)                              ; 1B500
    jsr     ia_sorteia_temperamento.l                   ; 1B506 A cada 128 quadros troca +$3D.
    bclr.b  #$7,$d(a6)                                  ; 1B50C
    tst.b   $79(a6)                                     ; 1B512 golpe_recebido
    beq.b   loc_1B52E                                   ; 1B516
    lea.l   tabela_de_reacoes_elmo_3(pc),a0             ; 1B518 tabela_de_reacoes_elmo_3
    moveq   #$0,d0                                      ; 1B51C
    move.b  $79(a6),d0                                  ; 1B51E golpe_recebido
    subq.w  #$1,d0                                      ; 1B522
    add.w   d0,d0                                       ; 1B524
    add.w   d0,d0                                       ; 1B526
    movea.l (a0,d0.w),a0                                ; 1B528
    jsr     (a0)                                        ; 1B52C
loc_1B52E:
    btst.b  #$3,$0.w(a6)                                ; 1B52E flags
    bne.b   loc_1B562                                   ; 1B534
    cmpi.b  #$e,$22(a6)                                 ; 1B536 estado
    beq.b   loc_1B562                                   ; 1B53C
    cmpi.b  #$f,$22(a6)                                 ; 1B53E estado
    beq.b   loc_1B562                                   ; 1B544
    cmpi.w  #$1500,$54(a6)                              ; 1B546 altura_do_chao
    bcs.b   loc_1B562                                   ; 1B54C
    cmpi.w  #$1400,$18(a6)                              ; 1B54E y
    bcs.b   loc_1B562                                   ; 1B554
    moveq   #$2,d1                                      ; 1B556
    jsr     ia_perde_registro.l                         ; 1B558 Libera o registro e conta a derrota.
    bsr.w   sub_1BED4                                   ; 1B55E
loc_1B562:
    moveq   #$0,d6                                      ; 1B562
    moveq   #$0,d7                                      ; 1B564
    movea.w $38(a6),a4                                  ; 1B566 registro_de_ia
    lea.l   tabela_de_estados_elmo_3(pc),a0             ; 1B56A tabela_de_estados_elmo_3
    moveq   #$0,d0                                      ; 1B56E
    move.b  $22(a6),d0                                  ; 1B570 estado
    add.w   d0,d0                                       ; 1B574
    add.w   d0,d0                                       ; 1B576
    movea.l (a0,d0.w),a0                                ; 1B578
    jmp     (a0)                                        ; 1B57C
loc_1B57E:
    move.b  #$0,$22(a6)                                 ; 1B57E estado
    lea.l   script_1C140(pc),a0                         ; 1B584 script_1C140
    move.l  a0,$28(a6)                                  ; 1B588 script
    andi.b  #$1,$23(a6)                                 ; 1B58C passo_do_script
    move.b  #$1,$24(a6)                                 ; 1B592 duracao_do_passo
    moveq   #$0,d0                                      ; 1B598
    move.w  d0,$40(a6)                                  ; 1B59A vel_x
    move.w  d0,$44(a6)                                  ; 1B59E alvo_vel_x
    move.w  d0,$46(a6)                                  ; 1B5A2 vel_z
    move.w  d0,$4a(a6)                                  ; 1B5A6 alvo_vel_z

elmo_3_estado_00_parado:
    tst.w   $74(a6)                                     ; 1B5AA parametro_de_aparicao
    beq.b   loc_1B5D6                                   ; 1B5AE
    cmpi.w  #$1000,$74(a6)                              ; 1B5B0 parametro_de_aparicao
    bcs.b   loc_1B5CA                                   ; 1B5B6
    move.w  $74(a6),d0                                  ; 1B5B8 parametro_de_aparicao
    andi.w  #$f,d0                                      ; 1B5BC
    cmp.w   $ed5a.w,d0                                  ; 1B5C0 inimigos_vivos
    bcc.b   loc_1B5D2                                   ; 1B5C4
    bra.w   loc_1BFC0                                   ; 1B5C6
loc_1B5CA:
    subq.w  #$1,$74(a6)                                 ; 1B5CA parametro_de_aparicao
    bra.w   loc_1BFC0                                   ; 1B5CE
loc_1B5D2:
    clr.w   $74(a6)                                     ; 1B5D2 parametro_de_aparicao
loc_1B5D6:
    tst.b   $5c(a6)                                     ; 1B5D6
    beq.b   loc_1B5F4                                   ; 1B5DA
    subq.b  #$1,$5c(a6)                                 ; 1B5DC
    btst.b  #$0,$5c(a6)                                 ; 1B5E0
    bne.w   loc_1BFC0                                   ; 1B5E6
    move.b  #$3f,$a(a6)                                 ; 1B5EA
    bra.w   loc_1BFC0                                   ; 1B5F0
loc_1B5F4:
    bsr.w   elmo_3_estado_26_sem_uso                    ; 1B5F4
    tst.w   d3                                          ; 1B5F8
    bpl.w   loc_1BBD8                                   ; 1B5FA
    tst.b   $1(a4)                                      ; 1B5FE
    bne.w   loc_1B610                                   ; 1B602
    jsr     ia_montaria_livre.l                         ; 1B606 Procura montaria sem dono mais proxima que o jogador.
    bcc.w   loc_1BFC0                                   ; 1B60C
loc_1B610:
    move.b  #$1,$22(a6)                                 ; 1B610 estado
    clr.b   $23(a6)                                     ; 1B616 passo_do_script
    move.b  #$1,$24(a6)                                 ; 1B61A duracao_do_passo
    moveq   #$20,d0                                     ; 1B620
    move.w  d0,$42(a6)                                  ; 1B622 acel_x
    move.w  d0,$48(a6)                                  ; 1B626 acel_z

elmo_3_estado_01_perseguindo:
    bsr.w   elmo_3_estado_26_sem_uso                    ; 1B62A
    tst.w   d3                                          ; 1B62E
    bpl.w   loc_1BBD8                                   ; 1B630
    tst.b   $1(a4)                                      ; 1B634
    bne.b   loc_1B6A0                                   ; 1B638
    jsr     ia_montaria_livre.l                         ; 1B63A Procura montaria sem dono mais proxima que o jogador.
    bcc.w   loc_1B57E                                   ; 1B640
    movea.l a3,a5                                       ; 1B644
    moveq   #$0,d7                                      ; 1B646
    move.w  $2c(a5),d0                                  ; 1B648
    addq.w  #$4,d0                                      ; 1B64C
    sub.w   $2c(a6),d0                                  ; 1B64E x_base
    bcs.w   loc_1B76E                                   ; 1B652
    cmpi.w  #$8,d0                                      ; 1B656
    bcc.w   loc_1B76E                                   ; 1B65A
    move.w  $30(a5),d0                                  ; 1B65E
    addq.w  #$2,d0                                      ; 1B662
    sub.w   $30(a6),d0                                  ; 1B664 z_base
    bcs.w   loc_1B76E                                   ; 1B668
    cmpi.w  #$4,d0                                      ; 1B66C
    bcc.w   loc_1B76E                                   ; 1B670
    bset.b  #$2,$0.w(a5)                                ; 1B674
    move.b  $70(a6),$f0(a5)                             ; 1B67A energia
    move.b  $3f(a6),$bf(a5)                             ; 1B680 variante
    move.b  $b(a6),$8b(a5)                              ; 1B686 paleta
    clr.b   $7b(a6)                                     ; 1B68C vulnerabilidade
    clr.w   $0.w(a6)                                    ; 1B690 flags
    jsr     libera_paleta.l                             ; 1B694 Libera a linha de paleta do objeto.
    jmp     oculta_sprite.l                             ; 1B69A
loc_1B6A0:
    cmpi.b  #$1,$24(a6)                                 ; 1B6A0 duracao_do_passo
    bne.w   loc_1BFC0                                   ; 1B6A6
    move.b  $8(a6),d0                                   ; 1B6AA numero_do_slot
    lea.l   $c000.w,a5                                  ; 1B6AE objetos
    move.w  #$ffd8,d7                                   ; 1B6B2
    cmp.b   $ed5c.w,d0                                  ; 1B6B6 vaga_p1_esquerda
    beq.w   loc_1B76E                                   ; 1B6BA
    move.w  #$28,d7                                     ; 1B6BE
    cmp.b   $ed5d.w,d0                                  ; 1B6C2 vaga_p1_direita
    beq.w   loc_1B76E                                   ; 1B6C6
    lea.l   $c200.w,a5                                  ; 1B6CA objeto_jogador2
    move.w  #$ffd8,d7                                   ; 1B6CE
    cmp.b   $ed5e.w,d0                                  ; 1B6D2 vaga_p2_esquerda
    beq.w   loc_1B76E                                   ; 1B6D6
    move.w  #$28,d7                                     ; 1B6DA
    cmp.b   $ed5f.w,d0                                  ; 1B6DE vaga_p2_direita
    beq.w   loc_1B76E                                   ; 1B6E2
    moveq   #$0,d7                                      ; 1B6E6
    move.w  #$2,d0                                      ; 1B6E8
    move.w  #$6,d3                                      ; 1B6EC
    lea.l   $ed5c.w,a0                                  ; 1B6F0 vaga_p1_esquerda
    lea.l   $c200.w,a3                                  ; 1B6F4 objeto_jogador2
    lea.l   $c000.w,a5                                  ; 1B6F8 objetos
    cmpi.b  #$2,$1(a4)                                  ; 1B6FC
    beq.b   loc_1B718                                   ; 1B702
    move.w  #$6,d0                                      ; 1B704
    move.w  #$2,d3                                      ; 1B708
    lea.l   $ed5e.w,a0                                  ; 1B70C vaga_p2_esquerda
    lea.l   $c000.w,a3                                  ; 1B710 objetos
    lea.l   $c200.w,a5                                  ; 1B714 objeto_jogador2
loc_1B718:
    tst.w   (a4,d0.w)                                   ; 1B718
    bmi.b   loc_1B726                                   ; 1B71C
    tst.b   (a0)+                                       ; 1B71E
    beq.b   loc_1B76E                                   ; 1B720
    tst.b   (a0)+                                       ; 1B722
    beq.b   loc_1B76E                                   ; 1B724
loc_1B726:
    movea.l a3,a5                                       ; 1B726
    move.w  $2c(a5),d1                                  ; 1B728
    sub.w   $2c(a6),d1                                  ; 1B72C x_base
    move.w  $30(a5),d2                                  ; 1B730
    sub.w   $30(a6),d2                                  ; 1B734 z_base
    move.l  (a4,d3.w),d0                                ; 1B738
    lea.l   loc_1C058(pc),a1                            ; 1B73C
    moveq   #$0,d3                                      ; 1B740
    move.b  $3d(a6),d3                                  ; 1B742 temperamento
    add.w   d3,d3                                       ; 1B746
    add.b   $8(a6),d3                                   ; 1B748 numero_do_slot
    andi.w  #$e,d3                                      ; 1B74C
    move.w  (a1,d3.w),d3                                ; 1B750
    sub.l   d0,d3                                       ; 1B754
    bcs.b   loc_1B7CC                                   ; 1B756
    neg.w   d1                                          ; 1B758
    neg.w   d2                                          ; 1B75A
    cmpi.w  #$200,d3                                    ; 1B75C
    bcc.b   loc_1B7CC                                   ; 1B760
    clr.w   $44(a6)                                     ; 1B762 alvo_vel_x
    clr.w   $4a(a6)                                     ; 1B766 alvo_vel_z
    bra.w   loc_1B88C                                   ; 1B76A
loc_1B76E:
    move.w  $2c(a5),d1                                  ; 1B76E
    add.w   d7,d1                                       ; 1B772
    sub.w   $2c(a6),d1                                  ; 1B774 x_base
    move.w  $30(a5),d2                                  ; 1B778
    tst.w   d7                                          ; 1B77C
    bne.b   loc_1B786                                   ; 1B77E
    bset.b  #$7,$d(a6)                                  ; 1B780
loc_1B786:
    sub.w   $30(a6),d2                                  ; 1B786 z_base
    move.w  d2,d3                                       ; 1B78A
    bpl.b   loc_1B790                                   ; 1B78C
    neg.w   d3                                          ; 1B78E
loc_1B790:
    cmpi.w  #$3,d3                                      ; 1B790
    bcc.b   loc_1B7CC                                   ; 1B794
    tst.w   d7                                          ; 1B796
    beq.b   loc_1B7CC                                   ; 1B798
    bpl.b   loc_1B7A2                                   ; 1B79A
    move.w  d1,d3                                       ; 1B79C
    bmi.b   loc_1B7CC                                   ; 1B79E
    bra.b   loc_1B7A8                                   ; 1B7A0
loc_1B7A2:
    move.w  d1,d3                                       ; 1B7A2
    bpl.b   loc_1B7CC                                   ; 1B7A4
    neg.w   d3                                          ; 1B7A6
loc_1B7A8:
    cmpi.w  #$60,d3                                     ; 1B7A8
    bcs.b   loc_1B7CC                                   ; 1B7AC
    tst.b   $64(a6)                                     ; 1B7AE espera
    bne.b   loc_1B7CC                                   ; 1B7B2
    move.w  $ed32.w,d4                                  ; 1B7B4 camera_x
    addi.w  #$a0,d4                                     ; 1B7B8
    sub.w   $2c(a6),d4                                  ; 1B7BC x_base
    bpl.b   loc_1B7C4                                   ; 1B7C0
    neg.w   d4                                          ; 1B7C2
loc_1B7C4:
    cmpi.w  #$80,d4                                     ; 1B7C4
    bcs.w   loc_1B968                                   ; 1B7C8
loc_1B7CC:
    moveq   #$0,d6                                      ; 1B7CC
    tst.w   d7                                          ; 1B7CE
    bmi.b   loc_1B7D8                                   ; 1B7D0
    bne.b   loc_1B7E4                                   ; 1B7D2
    tst.w   d1                                          ; 1B7D4
    bpl.b   loc_1B7E4                                   ; 1B7D6
loc_1B7D8:
    bsr.b   sub_1B7F6                                   ; 1B7D8
    tst.w   d0                                          ; 1B7DA
    bmi.w   loc_1B952                                   ; 1B7DC
    bra.w   loc_1B88C                                   ; 1B7E0
loc_1B7E4:
    neg.w   d1                                          ; 1B7E4
    bsr.b   sub_1B7F6                                   ; 1B7E6
    tst.w   d0                                          ; 1B7E8
    bmi.w   loc_1B952                                   ; 1B7EA
    neg.w   $44(a6)                                     ; 1B7EE alvo_vel_x
    bra.w   loc_1B88C                                   ; 1B7F2

sub_1B7F6:
    tst.w   d1                                          ; 1B7F6
    bpl.b   sub_1B840                                   ; 1B7F8
    tst.b   $64(a6)                                     ; 1B7FA espera
    beq.b   loc_1B80A                                   ; 1B7FE
    bsr.w   sub_1B840                                   ; 1B800
    neg.w   $44(a6)                                     ; 1B804 alvo_vel_x
    rts                                                 ; 1B808
loc_1B80A:
    neg.w   d1                                          ; 1B80A
    cmpi.w  #$10,d1                                     ; 1B80C
    bcc.b   loc_1B820                                   ; 1B810
    tst.w   d7                                          ; 1B812
    beq.b   loc_1B820                                   ; 1B814
    tst.w   d2                                          ; 1B816
    beq.b   sub_1B840                                   ; 1B818
    bset.b  #$1,d6                                      ; 1B81A
    bra.b   loc_1B844                                   ; 1B81E
loc_1B820:
    bset.b  #$1,d6                                      ; 1B820
    move.w  d2,d3                                       ; 1B824
    bpl.b   loc_1B82A                                   ; 1B826
    neg.w   d3                                          ; 1B828
loc_1B82A:
    tst.b   d7                                          ; 1B82A
    beq.b   loc_1B844                                   ; 1B82C
    cmpi.w  #$10,d3                                     ; 1B82E
    bcs.b   loc_1B83C                                   ; 1B832
    cmpi.w  #$80,d1                                     ; 1B834
    bcc.b   loc_1B888                                   ; 1B838
    bra.b   loc_1B854                                   ; 1B83A
loc_1B83C:
    neg.w   d2                                          ; 1B83C
    bra.b   loc_1B848                                   ; 1B83E

sub_1B840:
    bset.b  #$0,d6                                      ; 1B840
loc_1B844:
    tst.w   d2                                          ; 1B844
    beq.b   loc_1B854                                   ; 1B846
loc_1B848:
    bpl.b   loc_1B850                                   ; 1B848
    bset.b  #$2,d6                                      ; 1B84A
    bra.b   loc_1B854                                   ; 1B84E
loc_1B850:
    bset.b  #$3,d6                                      ; 1B850
loc_1B854:
    lea.l   loc_198A4.l,a0                              ; 1B854
    andi.w  #$f,d6                                      ; 1B85A
    add.w   d6,d6                                       ; 1B85E
    add.w   d6,d6                                       ; 1B860
    adda.w  d6,a0                                       ; 1B862
    move.w  (a0)+,d0                                    ; 1B864
    move.w  (a0)+,d6                                    ; 1B866
    btst.b  #$3,$0.w(a6)                                ; 1B868 flags
    bne.b   loc_1B878                                   ; 1B86E
    add.w   d0,d0                                       ; 1B870
    add.w   d0,d0                                       ; 1B872
    add.w   d6,d6                                       ; 1B874
    add.w   d6,d6                                       ; 1B876
loc_1B878:
    add.w   d0,d0                                       ; 1B878
    add.w   d6,d6                                       ; 1B87A
    move.w  d0,$44(a6)                                  ; 1B87C alvo_vel_x
    move.w  d6,$4a(a6)                                  ; 1B880 alvo_vel_z
    moveq   #$0,d0                                      ; 1B884
    rts                                                 ; 1B886
loc_1B888:
    moveq   #-$1,d0                                     ; 1B888
    rts                                                 ; 1B88A
loc_1B88C:
    move.b  $58(a6),d0                                  ; 1B88C colisao
    andi.w  #$c0,d0                                     ; 1B890
    beq.b   loc_1B8B0                                   ; 1B894
    move.w  $40(a6),d1                                  ; 1B896 vel_x
    btst.b  #$6,d0                                      ; 1B89A
    bne.b   loc_1B8A2                                   ; 1B89E
    neg.w   d1                                          ; 1B8A0
loc_1B8A2:
    tst.w   d1                                          ; 1B8A2
    bmi.b   loc_1B8B0                                   ; 1B8A4
    cmpi.w  #$41,$66(a6)                                ; 1B8A6 altura_do_degrau
    bcs.w   loc_1BA76                                   ; 1B8AC
loc_1B8B0:
    moveq   #$0,d1                                      ; 1B8B0
    move.w  $2c(a5),d0                                  ; 1B8B2
    sub.w   $2c(a6),d0                                  ; 1B8B6 x_base
    beq.b   loc_1B8DE                                   ; 1B8BA
    tst.w   d0                                          ; 1B8BC
    bpl.b   loc_1B8D0                                   ; 1B8BE
    bset.b  #$7,$c(a6)                                  ; 1B8C0 direcao(b7)/costas(b4)
    tst.w   $44(a6)                                     ; 1B8C6 alvo_vel_x
    bmi.b   loc_1B8DE                                   ; 1B8CA
    moveq   #$1,d1                                      ; 1B8CC
    bra.b   loc_1B8DE                                   ; 1B8CE
loc_1B8D0:
    bclr.b  #$7,$c(a6)                                  ; 1B8D0 direcao(b7)/costas(b4)
    tst.w   $44(a6)                                     ; 1B8D6 alvo_vel_x
    bpl.b   loc_1B8DE                                   ; 1B8DA
    moveq   #$1,d1                                      ; 1B8DC
loc_1B8DE:
    bset.b  #$4,$c(a6)                                  ; 1B8DE direcao(b7)/costas(b4)
    move.w  $30(a5),d0                                  ; 1B8E4
    addq.w  #$4,d0                                      ; 1B8E8
    sub.w   $30(a6),d0                                  ; 1B8EA z_base
    bpl.b   loc_1B8F6                                   ; 1B8EE
    bclr.b  #$4,$c(a6)                                  ; 1B8F0 direcao(b7)/costas(b4)
loc_1B8F6:
    btst.b  #$4,$c(a6)                                  ; 1B8F6 direcao(b7)/costas(b4)
    beq.b   loc_1B912                                   ; 1B8FC
    lea.l   script_1C17C(pc),a0                         ; 1B8FE script_1C17C
    tst.w   $4a(a6)                                     ; 1B902 alvo_vel_z
    bmi.b   loc_1B90C                                   ; 1B906
    tst.w   d1                                          ; 1B908
    beq.b   loc_1B924                                   ; 1B90A
loc_1B90C:
    lea.l   script_1C1D0(pc),a0                         ; 1B90C script_1C1D0
    bra.b   loc_1B924                                   ; 1B910
loc_1B912:
    lea.l   script_1C224(pc),a0                         ; 1B912 script_1C224
    tst.w   $4a(a6)                                     ; 1B916 alvo_vel_z
    bpl.b   loc_1B920                                   ; 1B91A
    tst.w   d1                                          ; 1B91C
    beq.b   loc_1B924                                   ; 1B91E
loc_1B920:
    lea.l   script_1C278(pc),a0                         ; 1B920 script_1C278
loc_1B924:
    cmp.b   $25(a6),d1                                  ; 1B924
    beq.b   loc_1B932                                   ; 1B928
    neg.b   $23(a6)                                     ; 1B92A passo_do_script
    addq.b  #$5,$23(a6)                                 ; 1B92E passo_do_script
loc_1B932:
    move.b  d1,$25(a6)                                  ; 1B932
    move.l  a0,$28(a6)                                  ; 1B936 script
    tst.w   $44(a6)                                     ; 1B93A alvo_vel_x
    bne.w   loc_1BFC0                                   ; 1B93E
    tst.w   $4a(a6)                                     ; 1B942 alvo_vel_z
    bne.w   loc_1BFC0                                   ; 1B946
    addq.b  #$1,$24(a6)                                 ; 1B94A duracao_do_passo
    bra.w   loc_1BFC0                                   ; 1B94E
loc_1B952:
    clr.b   $3c(a6)                                     ; 1B952
    move.w  #$20,d0                                     ; 1B956
    neg.w   d7                                          ; 1B95A
    move.w  #$300,$44(a6)                               ; 1B95C alvo_vel_x
    lea.l   script_1C2CC(pc),a0                         ; 1B962 script_1C2CC
    bra.b   loc_1B97C                                   ; 1B966
loc_1B968:
    move.b  #$1,$3c(a6)                                 ; 1B968
    move.w  #$ffa0,d0                                   ; 1B96E
    move.w  #$400,$44(a6)                               ; 1B972 alvo_vel_x
    lea.l   script_1C320(pc),a0                         ; 1B978 script_1C320
loc_1B97C:
    move.l  a0,$28(a6)                                  ; 1B97C script
    bclr.b  #$7,$c(a6)                                  ; 1B980 direcao(b7)/costas(b4)
    move.w  #$80,$42(a6)                                ; 1B986 acel_x
    tst.w   d7                                          ; 1B98C
    bmi.b   loc_1B99C                                   ; 1B98E
    bset.b  #$7,$c(a6)                                  ; 1B990 direcao(b7)/costas(b4)
    neg.w   $44(a6)                                     ; 1B996 alvo_vel_x
    neg.w   d0                                          ; 1B99A
loc_1B99C:
    add.w   $2c(a5),d0                                  ; 1B99C
    move.w  d0,$3a(a6)                                  ; 1B9A0
    move.b  #$2,$22(a6)                                 ; 1B9A4 estado
    moveq   #$0,d0                                      ; 1B9AA
    move.w  d0,$46(a6)                                  ; 1B9AC vel_z
    move.w  d0,$4a(a6)                                  ; 1B9B0 alvo_vel_z
    move.b  d0,$23(a6)                                  ; 1B9B4 passo_do_script
    move.b  #$1,$24(a6)                                 ; 1B9B8 duracao_do_passo

elmo_3_estado_02_investida:
    move.w  $3a(a6),d0                                  ; 1B9BE
    sub.w   $2c(a6),d0                                  ; 1B9C2 x_base
    tst.w   $44(a6)                                     ; 1B9C6 alvo_vel_x
    bmi.b   loc_1B9D2                                   ; 1B9CA
    tst.w   d0                                          ; 1B9CC
    bpl.b   loc_1B9D6                                   ; 1B9CE
    bra.b   loc_1B9F6                                   ; 1B9D0
loc_1B9D2:
    tst.w   d0                                          ; 1B9D2
    bpl.b   loc_1B9F6                                   ; 1B9D4
loc_1B9D6:
    move.b  $58(a6),d0                                  ; 1B9D6 colisao
    andi.w  #$c0,d0                                     ; 1B9DA
    beq.w   loc_1BFC0                                   ; 1B9DE
    cmpi.w  #$41,$66(a6)                                ; 1B9E2 altura_do_degrau
    bcs.w   loc_1BA76                                   ; 1B9E8
    move.b  #$1e,$64(a6)                                ; 1B9EC espera
    bra.w   loc_1B610                                   ; 1B9F2
loc_1B9F6:
    tst.b   $3c(a6)                                     ; 1B9F6
    bne.b   loc_1BA00                                   ; 1B9FA
    bra.w   loc_1B610                                   ; 1B9FC
loc_1BA00:
    move.b  #$3,$22(a6)                                 ; 1BA00 estado
    move.w  #$fd00,$4c(a6)                              ; 1BA06 vel_y
    clr.b   $23(a6)                                     ; 1BA0C passo_do_script
    move.b  #$1,$24(a6)                                 ; 1BA10 duracao_do_passo
    lea.l   script_1C59C(pc),a0                         ; 1BA16 script_1C59C
    move.l  a0,$28(a6)                                  ; 1BA1A script
    bclr.b  #$4,$58(a6)                                 ; 1BA1E colisao
    clr.b   $25(a6)                                     ; 1BA24

elmo_3_estado_03_salto_da_investida:
    btst.b  #$4,$58(a6)                                 ; 1BA28 colisao
    bne.b   loc_1BA58                                   ; 1BA2E
    tst.b   $25(a6)                                     ; 1BA30
    bne.b   loc_1BA50                                   ; 1BA34
    move.b  $58(a6),d0                                  ; 1BA36 colisao
    andi.w  #$c0,d0                                     ; 1BA3A
    bne.b   loc_1BA50                                   ; 1BA3E
    moveq   #$1,d5                                      ; 1BA40
    move.l  a5,-(a7)                                    ; 1BA42
    moveq   #$0,d0                                      ; 1BA44
    movea.l (a7)+,a5                                    ; 1BA46
    tst.b   d0                                          ; 1BA48
    beq.w   loc_1BFC0                                   ; 1BA4A
    bra.b   loc_1BA58                                   ; 1BA4E
loc_1BA50:
    clr.w   $40(a6)                                     ; 1BA50 vel_x
    clr.w   $44(a6)                                     ; 1BA54 alvo_vel_x
loc_1BA58:
    move.b  #$80,d6                                     ; 1BA58
    moveq   #$0,d7                                      ; 1BA5C
    tst.w   $44(a6)                                     ; 1BA5E alvo_vel_x
    bmi.w   loc_1B610                                   ; 1BA62
    move.b  #$40,d6                                     ; 1BA66
    bra.w   loc_1B610                                   ; 1BA6A
    move.b  #$5,$22(a6)                                 ; 1BA6E estado
    bra.b   loc_1BA7C                                   ; 1BA74
loc_1BA76:
    move.b  #$4,$22(a6)                                 ; 1BA76 estado
loc_1BA7C:
    lea.l   script_1C5B4(pc),a0                         ; 1BA7C script_1C5B4
    move.l  a0,$28(a6)                                  ; 1BA80 script
    move.b  #$7,$24(a6)                                 ; 1BA84 duracao_do_passo
    moveq   #$0,d0                                      ; 1BA8A
    move.b  d0,$23(a6)                                  ; 1BA8C passo_do_script
    move.w  d0,$40(a6)                                  ; 1BA90 vel_x
    move.w  d0,$42(a6)                                  ; 1BA94 acel_x
    move.w  d0,$44(a6)                                  ; 1BA98 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 1BA9C vel_z
    move.w  d0,$4a(a6)                                  ; 1BAA0 alvo_vel_z
    move.w  #$10,$42(a6)                                ; 1BAA4 acel_x
    bclr.b  #$4,$58(a6)                                 ; 1BAAA colisao

elmo_3_estado_04_salto_de_degrau:
    cmpi.b  #$1,$23(a6)                                 ; 1BAB0 passo_do_script
    bcs.w   loc_1BFC0                                   ; 1BAB6
    bne.b   loc_1BAE0                                   ; 1BABA
    cmpi.b  #$1,$24(a6)                                 ; 1BABC duracao_do_passo
    bne.w   loc_1BFC0                                   ; 1BAC2
    move.w  #$fa00,d0                                   ; 1BAC6
    cmpi.b  #$4,$22(a6)                                 ; 1BACA estado
    beq.b   loc_1BAD6                                   ; 1BAD0
    move.w  #$f800,d0                                   ; 1BAD2
loc_1BAD6:
    move.w  d0,$4c(a6)                                  ; 1BAD6 vel_y
    bclr.b  #$4,$58(a6)                                 ; 1BADA colisao
loc_1BAE0:
    btst.b  #$4,$58(a6)                                 ; 1BAE0 colisao
    bne.b   loc_1BB16                                   ; 1BAE6
    move.b  #$ff,$24(a6)                                ; 1BAE8 duracao_do_passo
    move.b  #$2,$23(a6)                                 ; 1BAEE passo_do_script
    tst.b   $4c(a6)                                     ; 1BAF4 vel_y
    bmi.b   loc_1BB00                                   ; 1BAF8
    move.b  #$3,$23(a6)                                 ; 1BAFA passo_do_script
loc_1BB00:
    move.w  #$ff00,d1                                   ; 1BB00
    btst.b  #$7,$c(a6)                                  ; 1BB04 direcao(b7)/costas(b4)
    bne.b   loc_1BB0E                                   ; 1BB0A
    neg.w   d1                                          ; 1BB0C
loc_1BB0E:
    move.w  d1,$44(a6)                                  ; 1BB0E alvo_vel_x
    bra.w   loc_1BFC0                                   ; 1BB12
loc_1BB16:
    cmpi.b  #$4,$23(a6)                                 ; 1BB16 passo_do_script
    beq.b   loc_1BB46                                   ; 1BB1C
    move.b  #$4,$22(a6)                                 ; 1BB1E estado
    lea.l   script_1C5B4(pc),a0                         ; 1BB24 script_1C5B4
    move.l  a0,$28(a6)                                  ; 1BB28 script
    move.b  #$4,$23(a6)                                 ; 1BB2C passo_do_script
    move.b  #$7,$24(a6)                                 ; 1BB32 duracao_do_passo
    moveq   #$0,d0                                      ; 1BB38
    move.w  d0,$40(a6)                                  ; 1BB3A vel_x
    move.w  d0,$42(a6)                                  ; 1BB3E acel_x
    move.w  d0,$44(a6)                                  ; 1BB42 alvo_vel_x
loc_1BB46:
    cmpi.b  #$1,$24(a6)                                 ; 1BB46 duracao_do_passo
    beq.w   loc_1B57E                                   ; 1BB4C
    bra.w   loc_1BFC0                                   ; 1BB50
loc_1BB54:
    move.b  #$19,$22(a6)                                ; 1BB54 estado
    lea.l   script_1C5FC(pc),a0                         ; 1BB5A script_1C5FC
    move.l  a0,$28(a6)                                  ; 1BB5E script
    move.b  #$1,$24(a6)                                 ; 1BB62 duracao_do_passo
    moveq   #$0,d0                                      ; 1BB68
    move.b  d0,$23(a6)                                  ; 1BB6A passo_do_script
    move.w  d0,$40(a6)                                  ; 1BB6E vel_x
    move.w  d0,$42(a6)                                  ; 1BB72 acel_x
    move.w  d0,$44(a6)                                  ; 1BB76 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 1BB7A vel_z
    move.w  d0,$48(a6)                                  ; 1BB7E acel_z
    move.w  d0,$4a(a6)                                  ; 1BB82 alvo_vel_z

elmo_3_estado_25_pulo_contra_montado:
    cmpi.b  #$1,$23(a6)                                 ; 1BB86 passo_do_script
    bcs.w   loc_1BFC0                                   ; 1BB8C
    bne.b   loc_1BBA8                                   ; 1BB90
    cmpi.b  #$1,$24(a6)                                 ; 1BB92 duracao_do_passo
    bne.w   loc_1BFC0                                   ; 1BB98
    move.w  #$fc00,$4c(a6)                              ; 1BB9C vel_y
    bclr.b  #$4,$58(a6)                                 ; 1BBA2 colisao
loc_1BBA8:
    btst.b  #$4,$58(a6)                                 ; 1BBA8 colisao
    bne.w   loc_1B57E                                   ; 1BBAE
    bra.w   loc_1BFC0                                   ; 1BBB2

elmo_3_estado_26_sem_uso:
    move.w  $ec2a.w,d0                                  ; 1BBB6 contador_de_quadros
    andi.w  #$3,d0                                      ; 1BBBA
    move.b  $f(a6),d1                                   ; 1BBBE fase_de_decisao
    andi.w  #$3,d1                                      ; 1BBC2
    cmp.b   d0,d1                                       ; 1BBC6
    beq.b   loc_1BBCE                                   ; 1BBC8
    moveq   #-$1,d3                                     ; 1BBCA
    rts                                                 ; 1BBCC
loc_1BBCE:
    lea.l   tabela_de_alcance_dos_golpes_elmo_3(pc),a1  ; 1BBCE tabela_de_alcance_dos_golpes_elmo_3
    jmp     ia_escolhe_ataque.l                         ; 1BBD2
loc_1BBD8:
    move.b  $3d(a6),d0                                  ; 1BBD8 temperamento
    andi.b  #$3,d0                                      ; 1BBDC
    bne.b   loc_1BBEA                                   ; 1BBE0
    tst.b   $1(a5)                                      ; 1BBE2
    bne.w   loc_1BB54                                   ; 1BBE6
loc_1BBEA:
    lea.l   tabela_de_golpes_elmo_3(pc),a0              ; 1BBEA tabela_de_golpes_elmo_3
    add.w   d3,d3                                       ; 1BBEE
    add.w   d3,d3                                       ; 1BBF0
    movea.l (a0,d3.w),a0                                ; 1BBF2
    jmp     (a0)                                        ; 1BBF6

elmo_3_golpe_0:
    cmpi.b  #$11,$22(a6)                                ; 1BBF8 estado
    beq.b   elmo_3_golpe_1                              ; 1BBFE
    move.b  #$10,$22(a6)                                ; 1BC00 estado
    lea.l   script_1C374(pc),a0                         ; 1BC06 script_1C374
    bra.b   loc_1BC34                                   ; 1BC0A

elmo_3_golpe_1:
    move.b  #$12,$22(a6)                                ; 1BC0C estado
    lea.l   script_1C498(pc),a0                         ; 1BC12 script_1C498
    bra.b   loc_1BC34                                   ; 1BC16

elmo_3_golpe_2:
    move.b  #$15,$22(a6)                                ; 1BC18 estado
    lea.l   script_1C512(pc),a0                         ; 1BC1E script_1C512
    bra.b   loc_1BC34                                   ; 1BC22
    move.b  #$18,$22(a6)                                ; 1BC24 estado
    bchg.b  #$7,$c(a6)                                  ; 1BC2A direcao(b7)/costas(b4)
    lea.l   loc_1C594(pc),a0                            ; 1BC30
loc_1BC34:
    move.l  a0,$28(a6)                                  ; 1BC34 script
    move.b  #$1,$24(a6)                                 ; 1BC38 duracao_do_passo
    moveq   #$0,d0                                      ; 1BC3E
    move.b  d0,$23(a6)                                  ; 1BC40 passo_do_script
    move.w  d0,$40(a6)                                  ; 1BC44 vel_x
    move.w  d0,$42(a6)                                  ; 1BC48 acel_x
    move.w  d0,$44(a6)                                  ; 1BC4C alvo_vel_x
    move.w  d0,$46(a6)                                  ; 1BC50 vel_z
    move.w  d0,$48(a6)                                  ; 1BC54 acel_z
    move.w  d0,$4a(a6)                                  ; 1BC58 alvo_vel_z
    move.b  #$98,$3e(a6)                                ; 1BC5C som_do_golpe

elmo_3_estado_16_ataque_1:
    tst.b   $23(a6)                                     ; 1BC62 passo_do_script
    bne.w   loc_1BFC0                                   ; 1BC66
    cmpi.b  #$2,$24(a6)                                 ; 1BC6A duracao_do_passo
    bcs.w   loc_1BFC0                                   ; 1BC70
    beq.w   loc_1B57E                                   ; 1BC74
    bsr.w   elmo_3_estado_26_sem_uso                    ; 1BC78
    tst.w   d3                                          ; 1BC7C
    bpl.w   loc_1BBD8                                   ; 1BC7E
    bra.w   loc_1BFC0                                   ; 1BC82

elmo_3_reacao_00:
    cmpi.b  #$2,$7b(a6)                                 ; 1BC86 vulnerabilidade
    bcc.w   elmo_3_reacao_04                            ; 1BC8C
    tst.b   $70(a6)                                     ; 1BC90 energia
    beq.w   elmo_3_reacao_04                            ; 1BC94
    moveq   #-$6d,d0                                    ; 1BC98
    tst.b   $7b(a6)                                     ; 1BC9A vulnerabilidade
    bne.b   elmo_3_reacao_01                            ; 1BC9E
    move.b  #$6,$22(a6)                                 ; 1BCA0 estado
    lea.l   script_1C676(pc),a0                         ; 1BCA6 script_1C676
    bra.b   loc_1BCDA                                   ; 1BCAA

elmo_3_reacao_01:
    moveq   #-$6d,d0                                    ; 1BCAC
    move.b  #$2,$79(a6)                                 ; 1BCAE golpe_recebido
    move.b  #$7,$22(a6)                                 ; 1BCB4 estado
    lea.l   script_1C6A6(pc),a0                         ; 1BCBA script_1C6A6
    bra.b   loc_1BCDA                                   ; 1BCBE

elmo_3_reacao_02:
    moveq   #-$6c,d0                                    ; 1BCC0
    move.b  #$8,$22(a6)                                 ; 1BCC2 estado
    lea.l   script_1C6D6(pc),a0                         ; 1BCC8 script_1C6D6
    bra.b   loc_1BCDA                                   ; 1BCCC

elmo_3_reacao_03:
    moveq   #-$6c,d0                                    ; 1BCCE
    move.b  #$9,$22(a6)                                 ; 1BCD0 estado
    lea.l   script_1C6D6(pc),a0                         ; 1BCD6 script_1C6D6
loc_1BCDA:
    move.b  $79(a6),$7b(a6)                             ; 1BCDA golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                     ; 1BCE0 golpe_recebido
    move.l  a0,$28(a6)                                  ; 1BCE4 script
    jsr     toca_som.l                                  ; 1BCE8 Poe o comando D0 na fila $EC40.
    clr.b   $23(a6)                                     ; 1BCEE passo_do_script
    move.b  #$1,$24(a6)                                 ; 1BCF2 duracao_do_passo
    moveq   #$0,d0                                      ; 1BCF8
    move.w  d0,$40(a6)                                  ; 1BCFA vel_x
    move.w  d0,$44(a6)                                  ; 1BCFE alvo_vel_x
    move.w  d0,$46(a6)                                  ; 1BD02 vel_z
    move.w  d0,$4a(a6)                                  ; 1BD06 alvo_vel_z
    move.b  $7a(a6),d0                                  ; 1BD0A
    jmp     desconta_energia.l                          ; 1BD0E

elmo_3_estado_06_atingido_1:
    tst.b   $23(a6)                                     ; 1BD14 passo_do_script
    bne.w   loc_1BFC0                                   ; 1BD18
    cmpi.b  #$2,$24(a6)                                 ; 1BD1C duracao_do_passo
    bne.w   loc_1BFC0                                   ; 1BD22
    clr.b   $7b(a6)                                     ; 1BD26 vulnerabilidade
    bra.w   loc_1B57E                                   ; 1BD2A

elmo_3_reacao_04:
    move.b  #$ff,$79(a6)                                ; 1BD2E golpe_recebido
    move.b  #$a,$22(a6)                                 ; 1BD34 estado
    lea.l   script_1C6FA(pc),a0                         ; 1BD3A script_1C6FA
    bra.b   loc_1BD50                                   ; 1BD3E
    move.b  #$ff,$79(a6)                                ; 1BD40 golpe_recebido
    move.b  #$b,$22(a6)                                 ; 1BD46 estado
    lea.l   script_1C6FA(pc),a0                         ; 1BD4C script_1C6FA
loc_1BD50:
    move.b  $79(a6),$7b(a6)                             ; 1BD50 golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                     ; 1BD56 golpe_recebido
    move.l  a0,$28(a6)                                  ; 1BD5A script
    clr.b   $23(a6)                                     ; 1BD5E passo_do_script
    move.b  #$1,$24(a6)                                 ; 1BD62 duracao_do_passo
    moveq   #$0,d0                                      ; 1BD68
    move.w  d0,$46(a6)                                  ; 1BD6A vel_z
    move.w  d0,$4a(a6)                                  ; 1BD6E alvo_vel_z
    move.w  #$fd00,d1                                   ; 1BD72
    btst.b  #$7,$c(a6)                                  ; 1BD76 direcao(b7)/costas(b4)
    beq.b   loc_1BD80                                   ; 1BD7C
    neg.w   d1                                          ; 1BD7E
loc_1BD80:
    move.w  #$fc00,$4c(a6)                              ; 1BD80 vel_y
    move.w  d1,$40(a6)                                  ; 1BD86 vel_x
    move.w  d1,$44(a6)                                  ; 1BD8A alvo_vel_x
    bclr.b  #$4,$58(a6)                                 ; 1BD8E colisao
    move.b  $7a(a6),d0                                  ; 1BD94
    jsr     desconta_energia.l                          ; 1BD98 Desconta D0 da energia +$70.
    moveq   #-$6b,d0                                    ; 1BD9E
    jsr     toca_som.l                                  ; 1BDA0 Poe o comando D0 na fila $EC40.
    tst.b   $70(a6)                                     ; 1BDA6 energia
    bne.b   loc_1BDB6                                   ; 1BDAA
    moveq   #$1,d1                                      ; 1BDAC
    jsr     sub_195E2.l                                 ; 1BDAE
    moveq   #$54,d0                                     ; 1BDB4
loc_1BDB6:
    jmp     toca_som.l                                  ; 1BDB6

elmo_3_estado_10_derrubado_1:
    btst.b  #$4,$58(a6)                                 ; 1BDBC colisao
    bne.w   loc_1BE70                                   ; 1BDC2
    bra.w   loc_1BFC0                                   ; 1BDC6

elmo_3_reacao_06:
    move.b  #$ff,$7b(a6)                                ; 1BDCA vulnerabilidade
    clr.b   $79(a6)                                     ; 1BDD0 golpe_recebido
    move.b  #$c,$22(a6)                                 ; 1BDD4 estado
    lea.l   script_1C742(pc),a0                         ; 1BDDA script_1C742
    move.l  a0,$28(a6)                                  ; 1BDDE script
    clr.b   $23(a6)                                     ; 1BDE2 passo_do_script
    move.b  #$d,$24(a6)                                 ; 1BDE6 duracao_do_passo
    moveq   #$0,d0                                      ; 1BDEC
    move.w  d0,$40(a6)                                  ; 1BDEE vel_x
    move.w  d0,$44(a6)                                  ; 1BDF2 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 1BDF6 vel_z
    move.w  d0,$4a(a6)                                  ; 1BDFA alvo_vel_z
    rts                                                 ; 1BDFE

elmo_3_estado_12_arremessado:
    cmpi.b  #$4,$23(a6)                                 ; 1BE00 passo_do_script
    beq.b   loc_1BE40                                   ; 1BE06
    bcs.w   loc_1BFC0                                   ; 1BE08
    btst.b  #$4,$58(a6)                                 ; 1BE0C colisao
    beq.w   loc_1BFC0                                   ; 1BE12
    moveq   #$4,d0                                      ; 1BE16
    jsr     desconta_energia.l                          ; 1BE18 Desconta D0 da energia +$70.
    bchg.b  #$7,$c(a6)                                  ; 1BE1E direcao(b7)/costas(b4)
    tst.b   $70(a6)                                     ; 1BE24 energia
    bne.w   loc_1BE70                                   ; 1BE28
    moveq   #$1,d1                                      ; 1BE2C
    jsr     sub_195E2.l                                 ; 1BE2E
    moveq   #$54,d0                                     ; 1BE34
    jsr     toca_som.l                                  ; 1BE36 Poe o comando D0 na fila $EC40.
    bra.w   loc_1BE70                                   ; 1BE3C
loc_1BE40:
    move.w  #$ffe0,d0                                   ; 1BE40
    move.w  #$fd00,d1                                   ; 1BE44
    btst.b  #$7,$c(a6)                                  ; 1BE48 direcao(b7)/costas(b4)
    beq.b   loc_1BE54                                   ; 1BE4E
    neg.w   d0                                          ; 1BE50
    neg.w   d1                                          ; 1BE52
loc_1BE54:
    add.w   d0,$10(a6)                                  ; 1BE54 x
    subi.w  #$30,$18(a6)                                ; 1BE58 y
    move.w  #$fe00,$4c(a6)                              ; 1BE5E vel_y
    move.w  d1,$40(a6)                                  ; 1BE64 vel_x
    move.w  d1,$44(a6)                                  ; 1BE68 alvo_vel_x
    bra.w   loc_1BFC0                                   ; 1BE6C
loc_1BE70:
    move.b  #$1,$eca5.w                                 ; 1BE70
    tst.b   $70(a6)                                     ; 1BE76 energia
    beq.w   sub_1BED4                                   ; 1BE7A
    move.b  #$ff,$7b(a6)                                ; 1BE7E vulnerabilidade
    clr.b   $79(a6)                                     ; 1BE84 golpe_recebido
    move.b  #$d,$22(a6)                                 ; 1BE88 estado
    lea.l   script_1C7A2(pc),a0                         ; 1BE8E script_1C7A2
    move.l  a0,$28(a6)                                  ; 1BE92 script
    clr.b   $23(a6)                                     ; 1BE96 passo_do_script
    move.b  #$1,$24(a6)                                 ; 1BE9A duracao_do_passo
    moveq   #$0,d0                                      ; 1BEA0
    move.w  d0,$40(a6)                                  ; 1BEA2 vel_x
    move.w  d0,$44(a6)                                  ; 1BEA6 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 1BEAA vel_z
    move.w  d0,$4a(a6)                                  ; 1BEAE alvo_vel_z
    moveq   #-$69,d0                                    ; 1BEB2
    jmp     toca_som.l                                  ; 1BEB4

elmo_3_estado_13_levantando:
    tst.b   $23(a6)                                     ; 1BEBA passo_do_script
    bne.w   loc_1BFC0                                   ; 1BEBE
    cmpi.b  #$2,$24(a6)                                 ; 1BEC2 duracao_do_passo
    bne.w   loc_1BFC0                                   ; 1BEC8
    clr.b   $7b(a6)                                     ; 1BECC vulnerabilidade
    bra.w   loc_1B57E                                   ; 1BED0

sub_1BED4:
    move.b  #$ff,$7b(a6)                                ; 1BED4 vulnerabilidade
    clr.b   $79(a6)                                     ; 1BEDA golpe_recebido
    move.b  #$e,$22(a6)                                 ; 1BEDE estado
    lea.l   script_1C7D2(pc),a0                         ; 1BEE4 script_1C7D2
    move.l  a0,$28(a6)                                  ; 1BEE8 script
    clr.b   $23(a6)                                     ; 1BEEC passo_do_script
    move.b  #$1,$24(a6)                                 ; 1BEF0 duracao_do_passo
    moveq   #$0,d0                                      ; 1BEF6
    move.w  d0,$40(a6)                                  ; 1BEF8 vel_x
    move.w  d0,$44(a6)                                  ; 1BEFC alvo_vel_x
    move.w  d0,$46(a6)                                  ; 1BF00 vel_z
    move.w  d0,$4a(a6)                                  ; 1BF04 alvo_vel_z
    moveq   #-$69,d0                                    ; 1BF08
    jmp     toca_som.l                                  ; 1BF0A

elmo_3_estado_14_morrendo:
    tst.b   $23(a6)                                     ; 1BF10 passo_do_script
    beq.w   loc_1BFC0                                   ; 1BF14
    bsr.b   sub_1BF1C                                   ; 1BF18
    bra.b   elmo_3_estado_15_sumindo                    ; 1BF1A

sub_1BF1C:
    move.b  #$ff,$7b(a6)                                ; 1BF1C vulnerabilidade
    clr.b   $79(a6)                                     ; 1BF22 golpe_recebido
    move.b  #$f,$22(a6)                                 ; 1BF26 estado
    lea.l   script_1C7F6(pc),a0                         ; 1BF2C script_1C7F6
    move.l  a0,$28(a6)                                  ; 1BF30 script
    clr.b   $23(a6)                                     ; 1BF34 passo_do_script
    move.b  #$1,$24(a6)                                 ; 1BF38 duracao_do_passo
    moveq   #$0,d0                                      ; 1BF3E
    move.w  d0,$40(a6)                                  ; 1BF40 vel_x
    move.w  d0,$44(a6)                                  ; 1BF44 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 1BF48 vel_z
    move.w  d0,$4a(a6)                                  ; 1BF4C alvo_vel_z
    subq.w  #$1,$ed5a.w                                 ; 1BF50 inimigos_vivos
    move.b  $b(a6),$3f(a6)                              ; 1BF54 paleta; variante
    move.b  #$1e,$26(a6)                                ; 1BF5A temporizador
    rts                                                 ; 1BF60

elmo_3_estado_15_sumindo:
    btst.b  #$3,$0.w(a6)                                ; 1BF62 flags
    beq.b   loc_1BFAC                                   ; 1BF68
    tst.b   $26(a6)                                     ; 1BF6A temporizador
    beq.w   loc_1BFC0                                   ; 1BF6E
    subq.b  #$1,$26(a6)                                 ; 1BF72 temporizador
    bne.b   loc_1BF88                                   ; 1BF76
    move.b  #$97,$b(a6)                                 ; 1BF78 paleta
    bsr.b   sub_1BF9C                                   ; 1BF7E
    move.b  $a(a6),$5d(a6)                              ; 1BF80
    rts                                                 ; 1BF86
loc_1BF88:
    move.b  $3f(a6),$b(a6)                              ; 1BF88 variante; paleta
    btst.b  #$0,$26(a6)                                 ; 1BF8E temporizador
    bne.b   sub_1BF9C                                   ; 1BF94
    move.b  #$0,$b(a6)                                  ; 1BF96 paleta

sub_1BF9C:
    jsr     libera_paleta.l                             ; 1BF9C Libera a linha de paleta do objeto.
    jsr     aloca_paleta.l                              ; 1BFA2 Procura ou carrega a paleta +$0B numa das linhas do hardware.
    bra.w   loc_1BFC0                                   ; 1BFA8
loc_1BFAC:
    clr.b   $7b(a6)                                     ; 1BFAC vulnerabilidade
    clr.w   $0.w(a6)                                    ; 1BFB0 flags
    jsr     libera_paleta.l                             ; 1BFB4 Libera a linha de paleta do objeto.
    jmp     oculta_sprite.l                             ; 1BFBA
loc_1BFC0:
    jsr     acelera_x.l                                 ; 1BFC0 Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z.l                                 ; 1BFC6 Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade.l                                 ; 1BFCC Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao.l                           ; 1BFD2 Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     colisao_cenario.l                           ; 1BFD8 Compara com o mapa de alturas.
    jsr     ia_distancias.l                             ; 1BFDE Distancia ao quadrado ate cada jogador e escolha do alvo.
    jsr     ia_montaria_livre.l                         ; 1BFE4 Procura montaria sem dono mais proxima que o jogador.
    jsr     script_com_caixa_salvando.l                 ; 1BFEA Salva a posicao base e cai em $BD66.
    jsr     toca_som_do_golpe.l                         ; 1BFF0 Toca +$3E no segundo passo do script.
    cmpi.b  #$17,$22(a6)                                ; 1BFF6 estado
    beq.b   loc_1C020                                   ; 1BFFC
    jsr     sub_0ADB2.l                                 ; 1BFFE
    tst.b   d0                                          ; 1C004
    beq.b   loc_1C02E                                   ; 1C006
    cmpi.b  #$10,$22(a6)                                ; 1C008 estado
    bne.b   loc_1C020                                   ; 1C00E
    move.b  #$11,$22(a6)                                ; 1C010 estado
    lea.l   script_1C41E(pc),a0                         ; 1C016 script_1C41E
    move.l  a0,$28(a6)                                  ; 1C01A script
    bra.b   loc_1C02E                                   ; 1C01E
loc_1C020:
    cmpi.b  #$3,$22(a6)                                 ; 1C020 estado
    bne.b   loc_1C02E                                   ; 1C026
    move.b  #$1,$25(a6)                                 ; 1C028
loc_1C02E:
    tst.w   $74(a6)                                     ; 1C02E parametro_de_aparicao
    beq.b   loc_1C03A                                   ; 1C032
    jmp     oculta_sprite.l                             ; 1C034
loc_1C03A:
    jmp     desenha_base_centro.l                       ; 1C03A
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 1C040
    dc.w    $4E71,$4E71,$4E71,$4E71                     ; 1C050
loc_1C058:
    dc.w    $5100,$3100,$4100,$2100,$0400,$3900,$2900,$4900; 1C058
tabela_de_estados_elmo_3:
    dc.l    elmo_3_estado_00_parado
    dc.l    elmo_3_estado_01_perseguindo
    dc.l    elmo_3_estado_02_investida
    dc.l    elmo_3_estado_03_salto_da_investida
    dc.l    elmo_3_estado_04_salto_de_degrau
    dc.l    elmo_3_estado_04_salto_de_degrau
    dc.l    elmo_3_estado_06_atingido_1
    dc.l    elmo_3_estado_06_atingido_1
    dc.l    elmo_3_estado_06_atingido_1
    dc.l    elmo_3_estado_06_atingido_1
    dc.l    elmo_3_estado_10_derrubado_1
    dc.l    elmo_3_estado_10_derrubado_1
    dc.l    elmo_3_estado_12_arremessado
    dc.l    elmo_3_estado_13_levantando
    dc.l    elmo_3_estado_14_morrendo
    dc.l    elmo_3_estado_15_sumindo
    dc.l    elmo_3_estado_16_ataque_1
    dc.l    elmo_3_estado_16_ataque_1
    dc.l    elmo_3_estado_16_ataque_1
    dc.l    elmo_3_estado_16_ataque_1
    dc.l    elmo_3_estado_16_ataque_1
    dc.l    elmo_3_estado_16_ataque_1
    dc.l    elmo_3_estado_16_ataque_1
    dc.l    elmo_3_estado_16_ataque_1
    dc.l    elmo_3_estado_16_ataque_1
    dc.l    elmo_3_estado_25_pulo_contra_montado
    dc.l    elmo_3_estado_26_sem_uso
tabela_de_reacoes_elmo_3:
    dc.l    elmo_3_reacao_00
    dc.l    elmo_3_reacao_01
    dc.l    elmo_3_reacao_02
    dc.l    elmo_3_reacao_03
    dc.l    elmo_3_reacao_04
    dc.l    elmo_3_reacao_04
    dc.l    elmo_3_reacao_06
    dc.l    elmo_3_reacao_06
    dc.l    elmo_3_reacao_06
    dc.l    elmo_3_reacao_06
    dc.l    elmo_3_reacao_06
tabela_de_alcance_dos_golpes_elmo_3:
    dc.w    $0001,$C374,$0001,$C498,$0001,$C512,$0001,$C512; 1C100
    dc.w    $0001,$C512,$0001,$C512,$0001,$C512         ; 1C110
tabela_de_golpes_elmo_3:
    dc.l    elmo_3_golpe_0
    dc.l    elmo_3_golpe_1
    dc.l    elmo_3_golpe_2
    dc.l    elmo_3_golpe_2
    dc.l    elmo_3_golpe_2
    dc.l    elmo_3_golpe_2
    dc.l    elmo_3_golpe_2
    dc.w    $0000,$00FF,$0000,$0000                     ; 1C138
script_1C140:
* script de 12 bytes por passo, 2 passos
    dc.w    2
    dc.b    $10,$01,$FF,$F8,$00,$02,$FE,$12,$CC,$FE,$00,$7B     ; dur 16 dx -8 dy 2 quadro 123
    dc.b    $20,$01,$FF,$FE,$00,$05,$F8,$0C,$C9,$FB,$00,$A3     ; dur 32 dx -2 dy 5 quadro 163
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1C15A
script_1C164:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $10,$01,$FF,$F8,$00,$02,$08,$08,$FC,$FC,$00,$7B     ; dur 16 dx -8 dy 2 quadro 123
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1C172
script_1C17C:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $06,$01,$00,$0A,$00,$00,$EC,$00,$CE,$00,$00,$6F     ; dur 6 dx 10 dy 0 quadro 111
    dc.b    $06,$01,$00,$0A,$00,$01,$EC,$00,$CD,$FF,$00,$70     ; dur 6 dx 10 dy 1 quadro 112
    dc.b    $06,$01,$00,$0B,$00,$04,$EB,$FF,$CA,$FC,$00,$71     ; dur 6 dx 11 dy 4 quadro 113
    dc.b    $06,$01,$00,$0B,$00,$07,$EB,$FF,$C7,$F9,$00,$72     ; dur 6 dx 11 dy 7 quadro 114
    dc.b    $06,$01,$00,$0A,$00,$04,$EC,$00,$CA,$FC,$00,$73     ; dur 6 dx 10 dy 4 quadro 115
    dc.b    $06,$01,$00,$0A,$00,$01,$EC,$00,$CD,$FF,$00,$74     ; dur 6 dx 10 dy 1 quadro 116
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1C1C6
script_1C1D0:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $06,$01,$00,$0A,$00,$01,$EC,$00,$CD,$FF,$00,$74     ; dur 6 dx 10 dy 1 quadro 116
    dc.b    $06,$01,$00,$0A,$00,$04,$EC,$00,$CA,$FC,$00,$73     ; dur 6 dx 10 dy 4 quadro 115
    dc.b    $06,$01,$00,$0B,$00,$07,$EB,$FF,$C7,$F9,$00,$72     ; dur 6 dx 11 dy 7 quadro 114
    dc.b    $06,$01,$00,$0B,$00,$04,$EB,$FF,$CA,$FC,$00,$71     ; dur 6 dx 11 dy 4 quadro 113
    dc.b    $06,$01,$00,$0A,$00,$01,$EC,$00,$CD,$FF,$00,$70     ; dur 6 dx 10 dy 1 quadro 112
    dc.b    $06,$01,$00,$0A,$00,$00,$EC,$00,$CE,$00,$00,$6F     ; dur 6 dx 10 dy 0 quadro 111
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1C21A
script_1C224:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $06,$01,$00,$01,$00,$04,$F5,$09,$CA,$FC,$00,$75     ; dur 6 dx 1 dy 4 quadro 117
    dc.b    $06,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$00,$76     ; dur 6 dx 0 dy 0 quadro 118
    dc.b    $06,$01,$00,$02,$00,$05,$F4,$08,$C9,$FB,$00,$77     ; dur 6 dx 2 dy 5 quadro 119
    dc.b    $06,$01,$00,$01,$00,$04,$F5,$09,$CA,$FC,$00,$78     ; dur 6 dx 1 dy 4 quadro 120
    dc.b    $06,$01,$00,$03,$00,$04,$F3,$07,$CA,$FC,$00,$79     ; dur 6 dx 3 dy 4 quadro 121
    dc.b    $06,$01,$00,$02,$00,$05,$F4,$08,$C9,$FB,$00,$7A     ; dur 6 dx 2 dy 5 quadro 122
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1C26E
script_1C278:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $06,$01,$00,$02,$00,$05,$F4,$08,$C9,$FB,$00,$7A     ; dur 6 dx 2 dy 5 quadro 122
    dc.b    $06,$01,$00,$03,$00,$04,$F3,$07,$CA,$FC,$00,$79     ; dur 6 dx 3 dy 4 quadro 121
    dc.b    $06,$01,$00,$01,$00,$04,$F5,$09,$CA,$FC,$00,$78     ; dur 6 dx 1 dy 4 quadro 120
    dc.b    $06,$01,$00,$02,$00,$05,$F4,$08,$C9,$FB,$00,$77     ; dur 6 dx 2 dy 5 quadro 119
    dc.b    $06,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$00,$76     ; dur 6 dx 0 dy 0 quadro 118
    dc.b    $06,$01,$00,$01,$00,$04,$F5,$09,$CA,$FC,$00,$75     ; dur 6 dx 1 dy 4 quadro 117
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1C2C2
script_1C2CC:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $06,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$00,$89     ; dur 6 dx 0 dy 0 quadro 137
    dc.b    $06,$01,$FF,$FA,$00,$00,$FC,$10,$CE,$00,$00,$8A     ; dur 6 dx -6 dy 0 quadro 138
    dc.b    $06,$01,$FF,$FD,$00,$00,$F9,$0D,$CE,$00,$00,$8B     ; dur 6 dx -3 dy 0 quadro 139
    dc.b    $06,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$00,$8C     ; dur 6 dx 0 dy 0 quadro 140
    dc.b    $06,$01,$FF,$F8,$00,$00,$FE,$12,$CE,$00,$00,$8D     ; dur 6 dx -8 dy 0 quadro 141
    dc.b    $06,$01,$FF,$FB,$00,$00,$FB,$0F,$CE,$00,$00,$8E     ; dur 6 dx -5 dy 0 quadro 142
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1C316
script_1C320:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $04,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$00,$89     ; dur 4 dx 0 dy 0 quadro 137
    dc.b    $04,$01,$FF,$FA,$00,$00,$FC,$10,$CE,$00,$00,$8A     ; dur 4 dx -6 dy 0 quadro 138
    dc.b    $04,$01,$FF,$FD,$00,$00,$F9,$0D,$CE,$00,$00,$8B     ; dur 4 dx -3 dy 0 quadro 139
    dc.b    $04,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$00,$8C     ; dur 4 dx 0 dy 0 quadro 140
    dc.b    $04,$01,$FF,$F8,$00,$00,$FE,$12,$CE,$00,$00,$8D     ; dur 4 dx -8 dy 0 quadro 141
    dc.b    $04,$01,$FF,$FB,$00,$00,$FB,$0F,$CE,$00,$00,$8E     ; dur 4 dx -5 dy 0 quadro 142
    dc.w    $FFFF,$0102,$0003,$001E,$C4E0               ; 1C36A
script_1C374:
* script de 12 bytes por passo, 10 passos
    dc.w    10
    dc.b    $0A,$01,$FF,$F3,$00,$02,$03,$17,$CC,$FE,$00,$7C     ; dur 10 dx -13 dy 2 quadro 124
    dc.b    $0C,$01,$FF,$F3,$00,$02,$03,$17,$CC,$FE,$00,$7C     ; dur 12 dx -13 dy 2 quadro 124
    dc.b    $02,$01,$FF,$FB,$00,$02,$FB,$0F,$CC,$FE,$00,$7D     ; dur 2 dx -5 dy 2 quadro 125
    dc.b    $01,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$00,$7E     ; dur 1 dx 4 dy 2 quadro 126
    dc.b    $01,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$00,$7E     ; dur 1 dx 4 dy 2 quadro 126
    dc.b    $02,$01,$FF,$FB,$00,$02,$FB,$0F,$CC,$FE,$00,$7F     ; dur 2 dx -5 dy 2 quadro 127
    dc.b    $02,$01,$FF,$FB,$00,$02,$FB,$0F,$CC,$FE,$00,$7F     ; dur 2 dx -5 dy 2 quadro 127
    dc.b    $04,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$00,$7E     ; dur 4 dx 4 dy 2 quadro 126
    dc.b    $04,$01,$FF,$FB,$00,$02,$FB,$0F,$CC,$FE,$00,$7D     ; dur 4 dx -5 dy 2 quadro 125
    dc.b    $04,$01,$FF,$F3,$00,$02,$03,$17,$CC,$FE,$00,$7C     ; dur 4 dx -13 dy 2 quadro 124
    dc.w    $8000,$0000,$8000,$0000,$80A6,$EFDD,$80A7,$0CCF; 1C3EE
    dc.w    $80A7,$0CCF,$80A8,$1AE4,$8000,$0000,$8000,$0000; 1C3FE
    dc.w    $8000,$0000,$8000,$0000,$0102,$0003,$001E,$C4E0; 1C40E
script_1C41E:
* script de 12 bytes por passo, 7 passos
    dc.w    7
    dc.b    $1E,$01,$FF,$F7,$00,$02,$FF,$13,$CC,$FE,$00,$80     ; dur 30 dx -9 dy 2 quadro 128
    dc.b    $04,$01,$FF,$F3,$00,$02,$03,$17,$CC,$FE,$00,$7C     ; dur 4 dx -13 dy 2 quadro 124
    dc.b    $02,$01,$FF,$FB,$00,$02,$FB,$0F,$CC,$FE,$00,$7D     ; dur 2 dx -5 dy 2 quadro 125
    dc.b    $01,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$00,$7E     ; dur 1 dx 4 dy 2 quadro 126
    dc.b    $01,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$00,$7E     ; dur 1 dx 4 dy 2 quadro 126
    dc.b    $02,$01,$FF,$FB,$00,$02,$FB,$0F,$CC,$FE,$00,$7F     ; dur 2 dx -5 dy 2 quadro 127
    dc.b    $01,$01,$FF,$F7,$00,$02,$FF,$13,$CC,$FE,$00,$80     ; dur 1 dx -9 dy 2 quadro 128
    dc.w    $8000,$0000,$8000,$0000,$80A6,$EFDD,$80A7,$0CCF; 1C474
    dc.w    $80A7,$0CCF,$80A8,$1AE4,$80A9,$01E5,$0202,$0003; 1C484
    dc.w    $0018,$C4E0                                 ; 1C494
script_1C498:
* script de 12 bytes por passo, 7 passos
    dc.w    7
    dc.b    $1E,$01,$FF,$F8,$00,$02,$FE,$12,$CC,$FE,$00,$7B     ; dur 30 dx -8 dy 2 quadro 123
    dc.b    $04,$01,$FF,$F8,$00,$02,$FE,$12,$CC,$FE,$00,$81     ; dur 4 dx -8 dy 2 quadro 129
    dc.b    $02,$01,$FF,$FE,$00,$02,$F8,$0C,$CC,$FE,$00,$82     ; dur 2 dx -2 dy 2 quadro 130
    dc.b    $01,$01,$00,$0A,$00,$02,$EC,$00,$CC,$FE,$00,$83     ; dur 1 dx 10 dy 2 quadro 131
    dc.b    $01,$01,$00,$0A,$00,$02,$EC,$00,$CC,$FE,$00,$83     ; dur 1 dx 10 dy 2 quadro 131
    dc.b    $02,$01,$FF,$FC,$00,$02,$FA,$0E,$CC,$FE,$00,$84     ; dur 2 dx -4 dy 2 quadro 132
    dc.b    $01,$01,$FF,$F8,$00,$02,$FE,$12,$CC,$FE,$00,$7B     ; dur 1 dx -8 dy 2 quadro 123
    dc.w    $8000,$0000,$8000,$0000,$80AA,$03E6,$80AB,$17E3; 1C4EE
    dc.w    $80AB,$17E3,$80AC,$19C0,$80AD,$F9D9,$0504,$0004; 1C4FE
    dc.w    $0021,$C4F0                                 ; 1C50E
script_1C512:
* script de 12 bytes por passo, 8 passos
    dc.w    8
    dc.b    $04,$01,$FF,$F8,$00,$02,$FE,$12,$CC,$FE,$00,$7B     ; dur 4 dx -8 dy 2 quadro 123
    dc.b    $04,$01,$FF,$F3,$00,$02,$03,$17,$CC,$FE,$00,$85     ; dur 4 dx -13 dy 2 quadro 133
    dc.b    $02,$01,$FF,$F5,$00,$02,$01,$15,$CC,$FE,$00,$86     ; dur 2 dx -11 dy 2 quadro 134
    dc.b    $02,$01,$FF,$FE,$00,$02,$F8,$0C,$CC,$FE,$00,$87     ; dur 2 dx -2 dy 2 quadro 135
    dc.b    $01,$01,$00,$01,$00,$02,$F5,$09,$CC,$FE,$00,$88     ; dur 1 dx 1 dy 2 quadro 136
    dc.b    $01,$01,$00,$01,$00,$02,$F5,$09,$CC,$FE,$00,$88     ; dur 1 dx 1 dy 2 quadro 136
    dc.b    $02,$01,$FF,$FC,$00,$02,$FA,$0E,$CC,$FE,$00,$84     ; dur 2 dx -4 dy 2 quadro 132
    dc.b    $02,$01,$FF,$F8,$00,$02,$FE,$12,$CC,$FE,$00,$7B     ; dur 2 dx -8 dy 2 quadro 123
    dc.w    $8000,$0000,$8000,$0000,$80AE,$EFE7,$80AF,$F7F2; 1C574
    dc.w    $80B0,$16E8,$80B0,$16E8,$80B1,$10C9,$80B2,$F8D6; 1C584
loc_1C594:
    dc.w    $0504,$0000,$0010,$D0F0                     ; 1C594
script_1C59C:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $08,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$00,$94     ; dur 8 dx 0 dy 0 quadro 148
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1C5AA
script_1C5B4:
* script de 12 bytes por passo, 5 passos
    dc.w    5
    dc.b    $08,$01,$FF,$FC,$00,$02,$FA,$0E,$CC,$FE,$00,$8F     ; dur 8 dx -4 dy 2 quadro 143
    dc.b    $04,$01,$FF,$F9,$00,$02,$FD,$11,$CC,$FE,$00,$90     ; dur 4 dx -7 dy 2 quadro 144
    dc.b    $3C,$01,$FF,$F5,$00,$02,$01,$15,$CC,$FE,$00,$91     ; dur 60 dx -11 dy 2 quadro 145
    dc.b    $3C,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$00,$92     ; dur 60 dx 0 dy 0 quadro 146
    dc.b    $08,$01,$FF,$FC,$00,$02,$FA,$0E,$CC,$FE,$00,$8F     ; dur 8 dx -4 dy 2 quadro 143
    dc.w    $FFFF,$0504,$0004,$0024,$BA00               ; 1C5F2
script_1C5FC:
* script de 12 bytes por passo, 7 passos
    dc.w    7
    dc.b    $08,$01,$FF,$FC,$00,$02,$FA,$0E,$CC,$FE,$00,$8F     ; dur 8 dx -4 dy 2 quadro 143
    dc.b    $04,$01,$FF,$F9,$00,$02,$FD,$11,$CC,$FE,$00,$90     ; dur 4 dx -7 dy 2 quadro 144
    dc.b    $10,$01,$FF,$F5,$00,$02,$01,$15,$CC,$FE,$00,$91     ; dur 16 dx -11 dy 2 quadro 145
    dc.b    $04,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$00,$92     ; dur 4 dx 0 dy 0 quadro 146
    dc.b    $04,$01,$00,$09,$00,$00,$ED,$01,$CE,$00,$00,$93     ; dur 4 dx 9 dy 0 quadro 147
    dc.b    $FF,$01,$00,$09,$00,$00,$ED,$01,$CE,$00,$00,$93     ; dur 255 dx 9 dy 0 quadro 147
    dc.b    $FF,$01,$00,$09,$00,$00,$ED,$01,$CE,$00,$00,$93     ; dur 255 dx 9 dy 0 quadro 147
    dc.w    $8000,$0000,$8000,$0000,$8000,$0000,$805C,$EFCE; 1C652
    dc.w    $805D,$11FE,$8000,$0000,$8000,$0000,$0000,$00FF; 1C662
    dc.w    $0000,$0000                                 ; 1C672
script_1C676:
* script de 12 bytes por passo, 3 passos
    dc.w    3
    dc.b    $3C,$01,$00,$05,$00,$00,$F1,$05,$CE,$00,$00,$97     ; dur 60 dx 5 dy 0 quadro 151
    dc.b    $06,$01,$FF,$FF,$00,$00,$F7,$0B,$CE,$00,$00,$95     ; dur 6 dx -1 dy 0 quadro 149
    dc.b    $10,$01,$FF,$FD,$00,$00,$F9,$0D,$CE,$00,$00,$96     ; dur 16 dx -3 dy 0 quadro 150
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1C69C
script_1C6A6:
* script de 12 bytes por passo, 3 passos
    dc.w    3
    dc.b    $3C,$01,$00,$01,$FF,$FE,$F5,$09,$DA,$02,$00,$98     ; dur 60 dx 1 dy -2 quadro 152
    dc.b    $10,$01,$FF,$FC,$00,$00,$FA,$0E,$CE,$00,$00,$96     ; dur 16 dx -4 dy 0 quadro 150
    dc.b    $06,$01,$00,$05,$00,$00,$F1,$05,$CE,$00,$00,$97     ; dur 6 dx 5 dy 0 quadro 151
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1C6CC
script_1C6D6:
* script de 12 bytes por passo, 2 passos
    dc.w    2
    dc.b    $3C,$01,$00,$01,$FF,$FE,$F5,$09,$DA,$02,$00,$98     ; dur 60 dx 1 dy -2 quadro 152
    dc.b    $10,$01,$00,$07,$FF,$FE,$EF,$03,$DA,$02,$00,$99     ; dur 16 dx 7 dy -2 quadro 153
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1C6F0
script_1C6FA:
* script de 12 bytes por passo, 5 passos
    dc.w    5
    dc.b    $0C,$01,$00,$08,$00,$00,$F8,$F8,$00,$00,$00,$9E     ; dur 12 dx 8 dy 0 quadro 158
    dc.b    $08,$01,$FF,$F8,$00,$00,$08,$08,$00,$00,$00,$96     ; dur 8 dx -8 dy 0 quadro 150
    dc.b    $10,$01,$00,$00,$00,$00,$00,$00,$00,$00,$00,$A1     ; dur 16 dx 0 dy 0 quadro 161
    dc.b    $FF,$01,$00,$00,$00,$00,$00,$00,$00,$00,$00,$A2     ; dur 255 dx 0 dy 0 quadro 162
    dc.b    $FF,$01,$00,$00,$00,$00,$00,$00,$00,$00,$00,$A2     ; dur 255 dx 0 dy 0 quadro 162
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1C738
script_1C742:
* script de 12 bytes por passo, 7 passos
    dc.w    7
    dc.b    $0C,$01,$FF,$DC,$FF,$FE,$1A,$2E,$DA,$02,$00,$98     ; dur 12 dx -36 dy -2 quadro 152
    dc.b    $0C,$00,$00,$00,$FF,$F0,$00,$00,$10,$10,$00,$9A     ; dur 12 dx 0 dy -16 quadro 154
    dc.b    $18,$00,$00,$0A,$FF,$EE,$F6,$F6,$12,$12,$00,$9B     ; dur 24 dx 10 dy -18 quadro 155
    dc.b    $08,$00,$FF,$FE,$FF,$F6,$02,$02,$0A,$0A,$00,$9C     ; dur 8 dx -2 dy -10 quadro 156
    dc.b    $01,$00,$FF,$E0,$FF,$D0,$20,$20,$30,$30,$00,$9D     ; dur 1 dx -32 dy -48 quadro 157
    dc.b    $FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$9D     ; dur 255 dx 0 dy 0 quadro 157
    dc.b    $FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$9D     ; dur 255 dx 0 dy 0 quadro 157
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1C798
script_1C7A2:
* script de 12 bytes por passo, 3 passos
    dc.w    3
    dc.b    $08,$01,$00,$00,$00,$04,$00,$00,$FC,$FC,$00,$A0     ; dur 8 dx 0 dy 4 quadro 160
    dc.b    $3C,$01,$00,$00,$00,$04,$00,$00,$FC,$FC,$00,$9E     ; dur 60 dx 0 dy 4 quadro 158
    dc.b    $08,$01,$00,$00,$00,$04,$00,$00,$FC,$FC,$00,$9F     ; dur 8 dx 0 dy 4 quadro 159
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1C7C8
script_1C7D2:
* script de 12 bytes por passo, 2 passos
    dc.w    2
    dc.b    $01,$01,$00,$00,$00,$04,$00,$00,$FC,$FC,$00,$9E     ; dur 1 dx 0 dy 4 quadro 158
    dc.b    $01,$01,$00,$00,$00,$04,$00,$00,$FC,$FC,$00,$9E     ; dur 1 dx 0 dy 4 quadro 158
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1C7EC
script_1C7F6:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $3C,$01,$00,$00,$00,$04,$00,$00,$FC,$FC,$00,$9E     ; dur 60 dx 0 dy 4 quadro 158
    dc.w    $FFFF,$4E71,$4E71                           ; 1C804

sub_1C80A:
    move.b  #$79,$b(a6)                                 ; 1C80A paleta
    bsr.w   sub_1C88A                                   ; 1C810
    move.b  #$20,$3f(a6)                                ; 1C814 variante
    move.b  #$5,$79(a6)                                 ; 1C81A golpe_recebido
    moveq   #$7e,d0                                     ; 1C820
    jmp     cria_arma.l                                 ; 1C822

sub_1C828:
    move.b  #$78,$b(a6)                                 ; 1C828 paleta
    bsr.w   sub_1C88A                                   ; 1C82E
    move.b  #$21,$3f(a6)                                ; 1C832 variante
    move.b  #$5,$79(a6)                                 ; 1C838 golpe_recebido
    moveq   #$7e,d0                                     ; 1C83E
    jmp     cria_arma.l                                 ; 1C840
