* Golden Axe (Sega System 16B): Esqueletos, inclusive o que sai do chao e o reforco continuo
* $23B02 a $2821B

sub_23B02:
    lea.l   $e100.w,a5                                  ; 23B02 objetos_pequenos
    moveq   #$f,d7                                      ; 23B06
loc_23B08:
    tst.w   $0.w(a5)                                    ; 23B08
    beq.b   loc_23B18                                   ; 23B0C
    lea.l   $40(a5),a5                                  ; 23B0E
    dbra    d7,loc_23B08                                ; 23B12
    rts                                                 ; 23B16
loc_23B18:
    move.l  a6,-(a7)                                    ; 23B18
    exg     a5,a6                                       ; 23B1A
    move.w  #$8000,$0.w(a6)                             ; 23B1C flags
    lea.l   buraco_do_esqueleto(pc),a0                  ; 23B22 buraco_do_esqueleto
    move.l  a0,$2(a6)                                   ; 23B26 manipulador
    move.b  #$2,$9(a6)                                  ; 23B2A ordem_de_desenho
    move.b  #$0,$d(a6)                                  ; 23B30
    move.b  #$74,$b(a6)                                 ; 23B36 paleta
    lea.l   script_249CE(pc),a0                         ; 23B3C script_249CE
    move.l  a0,$28(a6)                                  ; 23B40 script
    moveq   #$0,d0                                      ; 23B44
    move.b  d0,$23(a6)                                  ; 23B46 passo_do_script
    move.b  #$1,$24(a6)                                 ; 23B4A duracao_do_passo
    move.b  d0,$e(a6)                                   ; 23B50
    move.w  $2c(a5),$2c(a6)                             ; 23B54 x_base
    move.w  $30(a5),$30(a6)                             ; 23B5A z_base
    move.w  $34(a5),$34(a6)                             ; 23B60 y_base
    jsr     aloca_paleta.l                              ; 23B66 Procura ou carrega a paleta +$0B numa das linhas do hardware.
    moveq   #-$59,d0                                    ; 23B6C
    jsr     toca_som.l                                  ; 23B6E Poe o comando D0 na fila $EC40.
    movea.l (a7)+,a6                                    ; 23B74
    rts                                                 ; 23B76

* Manipulador de objeto.
buraco_do_esqueleto:
    jsr     restaura_posicao.l                          ; 23B78 Volta a posicao base antes do deslocamento do script.
    tst.b   $23(a6)                                     ; 23B7E passo_do_script
    bne.b   loc_23B90                                   ; 23B82
    cmpi.b  #$1,$24(a6)                                 ; 23B84 duracao_do_passo
    beq.b   loc_23B90                                   ; 23B8A
    addq.b  #$1,$24(a6)                                 ; 23B8C duracao_do_passo
loc_23B90:
    btst.b  #$3,$0.w(a6)                                ; 23B90 flags
    bne.b   loc_23BB2                                   ; 23B96
    move.w  $ed32.w,d0                                  ; 23B98 camera_x
    cmp.w   $10(a6),d0                                  ; 23B9C x
    bcs.b   loc_23BB2                                   ; 23BA0
    clr.w   $0.w(a6)                                    ; 23BA2 flags
    jsr     libera_paleta.l                             ; 23BA6 Libera a linha de paleta do objeto.
    jmp     oculta_sprite.l                             ; 23BAC
loc_23BB2:
    jsr     script_simples_salvando.l                   ; 23BB2 Salva a posicao base e cai em $BE34.
    jmp     desenha_no_fundo.l                          ; 23BB8
    move.b  #$10,$70(a6)                                ; 23BBE energia
    move.b  #$71,$b(a6)                                 ; 23BC4 paleta
    bsr.b   sub_23C06                                   ; 23BCA
    jsr     sub_0C174.l                                 ; 23BCC
    moveq   #$75,d0                                     ; 23BD2
    jmp     cria_arma.l                                 ; 23BD4

cria_objeto_23BDA:
    move.b  #$10,$70(a6)                                ; 23BDA energia
    move.b  #$71,$b(a6)                                 ; 23BE0 paleta
    bsr.b   sub_23C06                                   ; 23BE6
    lea.l   esqueleto_saindo_do_chao(pc),a0             ; 23BE8 esqueleto_saindo_do_chao
    move.l  a0,$2(a6)                                   ; 23BEC manipulador
    lea.l   script_24A00(pc),a0                         ; 23BF0 script_24A00
    move.l  a0,$28(a6)                                  ; 23BF4 script
    jsr     sub_0C174.l                                 ; 23BF8
    moveq   #$75,d0                                     ; 23BFE
    jmp     cria_arma.l                                 ; 23C00

sub_23C06:
    tst.w   $74(a6)                                     ; 23C06 parametro_de_aparicao
    bne.b   loc_23C12                                   ; 23C0A
    move.w  #$1,$74(a6)                                 ; 23C0C parametro_de_aparicao
loc_23C12:
    lea.l   esqueleto_1(pc),a0                          ; 23C12 esqueleto_1
    move.l  a0,$2(a6)                                   ; 23C16 manipulador
    lea.l   script_24A54(pc),a0                         ; 23C1A script_24A54
    move.l  a0,$28(a6)                                  ; 23C1E script
    move.w  #$f808,$52(a6)                              ; 23C22
    move.b  #$1,$24(a6)                                 ; 23C28 duracao_do_passo
    move.b  #$ff,$71(a6)                                ; 23C2E
    move.b  #$3f,$73(a6)                                ; 23C34 golpes_que_da
    move.b  #$7f,$72(a6)                                ; 23C3A golpes_que_recebe
    jmp     aloca_paleta.l                              ; 23C40

* Manipulador de objeto.
esqueleto_saindo_do_chao:
    jsr     restaura_posicao.l                          ; 23C46 Volta a posicao base antes do deslocamento do script.
    move.b  #$ff,$79(a6)                                ; 23C4C golpe_recebido
    tst.w   $74(a6)                                     ; 23C52 parametro_de_aparicao
    beq.b   loc_23C80                                   ; 23C56
    cmpi.w  #$1000,$74(a6)                              ; 23C58 parametro_de_aparicao
    bcs.b   loc_23C70                                   ; 23C5E
    move.w  $74(a6),d0                                  ; 23C60 parametro_de_aparicao
    andi.w  #$f,d0                                      ; 23C64
    cmp.w   $ed5a.w,d0                                  ; 23C68 inimigos_vivos
    bcc.b   loc_23C78                                   ; 23C6C
    rts                                                 ; 23C6E
loc_23C70:
    subq.w  #$1,$74(a6)                                 ; 23C70 parametro_de_aparicao
    beq.b   loc_23C78                                   ; 23C74
    rts                                                 ; 23C76
loc_23C78:
    clr.w   $74(a6)                                     ; 23C78 parametro_de_aparicao
    bsr.w   sub_23B02                                   ; 23C7C
loc_23C80:
    tst.b   $23(a6)                                     ; 23C80 passo_do_script
    bne.w   loc_2484C                                   ; 23C84
    cmpi.b  #$2,$24(a6)                                 ; 23C88 duracao_do_passo
    bne.w   loc_2484C                                   ; 23C8E
    clr.b   $79(a6)                                     ; 23C92 golpe_recebido
    lea.l   esqueleto_1(pc),a0                          ; 23C96 esqueleto_1
    move.l  a0,$2(a6)                                   ; 23C9A manipulador
    move.b  #$0,$22(a6)                                 ; 23C9E estado
    lea.l   script_24A54(pc),a0                         ; 23CA4 script_24A54
    move.l  a0,$28(a6)                                  ; 23CA8 script
    clr.b   $23(a6)                                     ; 23CAC passo_do_script
    move.b  #$1,$24(a6)                                 ; 23CB0 duracao_do_passo
    move.b  #$80,$c(a6)                                 ; 23CB6 direcao(b7)/costas(b4)

* Manipulador de objeto.
esqueleto_1:
    tst.b   $ec9f.w                                     ; 23CBC magia_em_curso
    beq.b   loc_23CDE                                   ; 23CC0
    cmpi.b  #$e,$22(a6)                                 ; 23CC2 estado
    beq.b   loc_23CD8                                   ; 23CC8
    cmpi.b  #$f,$22(a6)                                 ; 23CCA estado
    beq.b   loc_23CD8                                   ; 23CD0
    jmp     sub_0A8A0.l                                 ; 23CD2
loc_23CD8:
    jmp     desenha_base_centro.l                       ; 23CD8
loc_23CDE:
    tst.b   $64(a6)                                     ; 23CDE espera
    beq.b   loc_23D00                                   ; 23CE2
    subq.b  #$1,$64(a6)                                 ; 23CE4 espera
    move.b  $58(a6),d0                                  ; 23CE8 colisao
    andi.b  #$c0,d0                                     ; 23CEC
    bne.b   loc_23D00                                   ; 23CF0
    cmpi.b  #$8,$64(a6)                                 ; 23CF2 espera
    bcs.b   loc_23D00                                   ; 23CF8
    move.b  #$7,$64(a6)                                 ; 23CFA espera
loc_23D00:
    jsr     restaura_posicao.l                          ; 23D00 Volta a posicao base antes do deslocamento do script.
    jsr     ia_sorteia_temperamento.l                   ; 23D06 A cada 128 quadros troca +$3D.
    bclr.b  #$7,$d(a6)                                  ; 23D0C
    tst.b   $79(a6)                                     ; 23D12 golpe_recebido
    beq.b   loc_23D2E                                   ; 23D16
    lea.l   tabela_de_reacoes_esqueleto_1(pc),a0        ; 23D18 tabela_de_reacoes_esqueleto_1
    moveq   #$0,d0                                      ; 23D1C
    move.b  $79(a6),d0                                  ; 23D1E golpe_recebido
    subq.w  #$1,d0                                      ; 23D22
    add.w   d0,d0                                       ; 23D24
    add.w   d0,d0                                       ; 23D26
    movea.l (a0,d0.w),a0                                ; 23D28
    jsr     (a0)                                        ; 23D2C
loc_23D2E:
    btst.b  #$3,$0.w(a6)                                ; 23D2E flags
    bne.b   loc_23D62                                   ; 23D34
    cmpi.b  #$e,$22(a6)                                 ; 23D36 estado
    beq.b   loc_23D62                                   ; 23D3C
    cmpi.b  #$f,$22(a6)                                 ; 23D3E estado
    beq.b   loc_23D62                                   ; 23D44
    cmpi.w  #$1500,$54(a6)                              ; 23D46 altura_do_chao
    bcs.b   loc_23D62                                   ; 23D4C
    cmpi.w  #$1400,$18(a6)                              ; 23D4E y
    bcs.b   loc_23D62                                   ; 23D54
    moveq   #$4,d1                                      ; 23D56
    jsr     ia_perde_registro.l                         ; 23D58 Libera o registro e conta a derrota.
    bsr.w   sub_24768                                   ; 23D5E
loc_23D62:
    moveq   #$0,d6                                      ; 23D62
    moveq   #$0,d7                                      ; 23D64
    movea.w $38(a6),a4                                  ; 23D66 registro_de_ia
    lea.l   tabela_de_estados_esqueleto_1(pc),a0        ; 23D6A tabela_de_estados_esqueleto_1
    moveq   #$0,d0                                      ; 23D6E
    move.b  $22(a6),d0                                  ; 23D70 estado
    add.w   d0,d0                                       ; 23D74
    add.w   d0,d0                                       ; 23D76
    movea.l (a0,d0.w),a0                                ; 23D78
    jmp     (a0)                                        ; 23D7C
loc_23D7E:
    move.b  #$0,$22(a6)                                 ; 23D7E estado
    lea.l   script_24A54(pc),a0                         ; 23D84 script_24A54
    move.l  a0,$28(a6)                                  ; 23D88 script
    andi.b  #$1,$23(a6)                                 ; 23D8C passo_do_script
    move.b  #$1,$24(a6)                                 ; 23D92 duracao_do_passo
    moveq   #$0,d0                                      ; 23D98
    move.w  d0,$40(a6)                                  ; 23D9A vel_x
    move.w  d0,$44(a6)                                  ; 23D9E alvo_vel_x
    move.w  d0,$46(a6)                                  ; 23DA2 vel_z
    move.w  d0,$4a(a6)                                  ; 23DA6 alvo_vel_z

esqueleto_1_estado_00_parado:
    tst.w   $74(a6)                                     ; 23DAA parametro_de_aparicao
    beq.b   loc_23DD6                                   ; 23DAE
    cmpi.w  #$1000,$74(a6)                              ; 23DB0 parametro_de_aparicao
    bcs.b   loc_23DCA                                   ; 23DB6
    move.w  $74(a6),d0                                  ; 23DB8 parametro_de_aparicao
    andi.w  #$f,d0                                      ; 23DBC
    cmp.w   $ed5a.w,d0                                  ; 23DC0 inimigos_vivos
    bcc.b   loc_23DD2                                   ; 23DC4
    bra.w   loc_2484C                                   ; 23DC6
loc_23DCA:
    subq.w  #$1,$74(a6)                                 ; 23DCA parametro_de_aparicao
    bra.w   loc_2484C                                   ; 23DCE
loc_23DD2:
    clr.w   $74(a6)                                     ; 23DD2 parametro_de_aparicao
loc_23DD6:
    bsr.w   esqueleto_1_estado_26_sem_uso               ; 23DD6
    tst.w   d3                                          ; 23DDA
    bpl.w   loc_243CA                                   ; 23DDC
    tst.b   $1(a4)                                      ; 23DE0
    beq.w   loc_2484C                                   ; 23DE4
loc_23DE8:
    move.b  #$1,$22(a6)                                 ; 23DE8 estado
    clr.b   $23(a6)                                     ; 23DEE passo_do_script
    move.b  #$1,$24(a6)                                 ; 23DF2 duracao_do_passo
    move.w  #$1000,d0                                   ; 23DF8
    move.w  d0,$42(a6)                                  ; 23DFC acel_x
    move.w  d0,$48(a6)                                  ; 23E00 acel_z

esqueleto_1_estado_01_perseguindo:
    bsr.w   esqueleto_1_estado_26_sem_uso               ; 23E04
    tst.w   d3                                          ; 23E08
    bpl.w   loc_243CA                                   ; 23E0A
    tst.b   $1(a4)                                      ; 23E0E
    beq.w   loc_23D7E                                   ; 23E12
    cmpi.b  #$1,$24(a6)                                 ; 23E16 duracao_do_passo
    beq.b   loc_23E36                                   ; 23E1C
    cmpi.b  #$5,$24(a6)                                 ; 23E1E duracao_do_passo
    bcs.w   loc_2484C                                   ; 23E24
    moveq   #$0,d0                                      ; 23E28
    move.w  d0,$44(a6)                                  ; 23E2A alvo_vel_x
    move.w  d0,$4a(a6)                                  ; 23E2E alvo_vel_z
    bra.w   loc_2484C                                   ; 23E32
loc_23E36:
    move.b  $8(a6),d0                                   ; 23E36 numero_do_slot
    lea.l   $c000.w,a5                                  ; 23E3A objetos
    move.w  #$ffd8,d7                                   ; 23E3E
    cmp.b   $ed5c.w,d0                                  ; 23E42 vaga_p1_esquerda
    beq.w   loc_23EFA                                   ; 23E46
    move.w  #$28,d7                                     ; 23E4A
    cmp.b   $ed5d.w,d0                                  ; 23E4E vaga_p1_direita
    beq.w   loc_23EFA                                   ; 23E52
    lea.l   $c200.w,a5                                  ; 23E56 objeto_jogador2
    move.w  #$ffd8,d7                                   ; 23E5A
    cmp.b   $ed5e.w,d0                                  ; 23E5E vaga_p2_esquerda
    beq.w   loc_23EFA                                   ; 23E62
    move.w  #$28,d7                                     ; 23E66
    cmp.b   $ed5f.w,d0                                  ; 23E6A vaga_p2_direita
    beq.w   loc_23EFA                                   ; 23E6E
    moveq   #$0,d7                                      ; 23E72
    move.w  #$2,d0                                      ; 23E74
    move.w  #$6,d3                                      ; 23E78
    lea.l   $ed5c.w,a0                                  ; 23E7C vaga_p1_esquerda
    lea.l   $c200.w,a3                                  ; 23E80 objeto_jogador2
    lea.l   $c000.w,a5                                  ; 23E84 objetos
    cmpi.b  #$2,$1(a4)                                  ; 23E88
    beq.b   loc_23EA4                                   ; 23E8E
    move.w  #$6,d0                                      ; 23E90
    move.w  #$2,d3                                      ; 23E94
    lea.l   $ed5e.w,a0                                  ; 23E98 vaga_p2_esquerda
    lea.l   $c000.w,a3                                  ; 23E9C objetos
    lea.l   $c200.w,a5                                  ; 23EA0 objeto_jogador2
loc_23EA4:
    tst.w   (a4,d0.w)                                   ; 23EA4
    bmi.b   loc_23EB2                                   ; 23EA8
    tst.b   (a0)+                                       ; 23EAA
    beq.b   loc_23EFA                                   ; 23EAC
    tst.b   (a0)+                                       ; 23EAE
    beq.b   loc_23EFA                                   ; 23EB0
loc_23EB2:
    movea.l a3,a5                                       ; 23EB2
    move.w  $2c(a5),d1                                  ; 23EB4
    sub.w   $2c(a6),d1                                  ; 23EB8 x_base
    move.w  $30(a5),d2                                  ; 23EBC
    sub.w   $30(a6),d2                                  ; 23EC0 z_base
    move.l  (a4,d3.w),d0                                ; 23EC4
    lea.l   loc_248EE(pc),a1                            ; 23EC8
    moveq   #$0,d3                                      ; 23ECC
    move.b  $3d(a6),d3                                  ; 23ECE temperamento
    add.w   d3,d3                                       ; 23ED2
    add.b   $8(a6),d3                                   ; 23ED4 numero_do_slot
    andi.w  #$e,d3                                      ; 23ED8
    move.w  (a1,d3.w),d3                                ; 23EDC
    sub.l   d0,d3                                       ; 23EE0
    bcs.b   loc_23F54                                   ; 23EE2
    neg.w   d1                                          ; 23EE4
    neg.w   d2                                          ; 23EE6
    cmpi.w  #$200,d3                                    ; 23EE8
    bcc.b   loc_23F54                                   ; 23EEC
    clr.w   $44(a6)                                     ; 23EEE alvo_vel_x
    clr.w   $4a(a6)                                     ; 23EF2 alvo_vel_z
    bra.w   loc_24010                                   ; 23EF6
loc_23EFA:
    move.w  $2c(a5),d1                                  ; 23EFA
    add.w   d7,d1                                       ; 23EFE
    sub.w   $2c(a6),d1                                  ; 23F00 x_base
    move.w  $30(a5),d2                                  ; 23F04
    tst.w   d7                                          ; 23F08
    bne.b   loc_23F0E                                   ; 23F0A
    addq.w  #$1,d2                                      ; 23F0C
loc_23F0E:
    sub.w   $30(a6),d2                                  ; 23F0E z_base
    move.w  d2,d3                                       ; 23F12
    bpl.b   loc_23F18                                   ; 23F14
    neg.w   d3                                          ; 23F16
loc_23F18:
    cmpi.w  #$3,d3                                      ; 23F18
    bcc.b   loc_23F54                                   ; 23F1C
    tst.w   d7                                          ; 23F1E
    beq.b   loc_23F54                                   ; 23F20
    bpl.b   loc_23F2A                                   ; 23F22
    move.w  d1,d3                                       ; 23F24
    bmi.b   loc_23F54                                   ; 23F26
    bra.b   loc_23F30                                   ; 23F28
loc_23F2A:
    move.w  d1,d3                                       ; 23F2A
    bpl.b   loc_23F54                                   ; 23F2C
    neg.w   d3                                          ; 23F2E
loc_23F30:
    cmpi.w  #$50,d3                                     ; 23F30
    bcs.b   loc_23F54                                   ; 23F34
    tst.b   $64(a6)                                     ; 23F36 espera
    bne.b   loc_23F54                                   ; 23F3A
    move.w  $ed32.w,d4                                  ; 23F3C camera_x
    addi.w  #$a0,d4                                     ; 23F40
    sub.w   $2c(a6),d4                                  ; 23F44 x_base
    bpl.b   loc_23F4C                                   ; 23F48
    neg.w   d4                                          ; 23F4A
loc_23F4C:
    cmpi.w  #$80,d4                                     ; 23F4C
    bcs.w   loc_240EC                                   ; 23F50
loc_23F54:
    moveq   #$0,d6                                      ; 23F54
    tst.w   d7                                          ; 23F56
    bmi.b   loc_23F60                                   ; 23F58
    bne.b   loc_23F6C                                   ; 23F5A
    tst.w   d1                                          ; 23F5C
    bpl.b   loc_23F6C                                   ; 23F5E
loc_23F60:
    bsr.b   sub_23F7E                                   ; 23F60
    tst.w   d0                                          ; 23F62
    bmi.w   loc_240D6                                   ; 23F64
    bra.w   loc_24010                                   ; 23F68
loc_23F6C:
    neg.w   d1                                          ; 23F6C
    bsr.b   sub_23F7E                                   ; 23F6E
    tst.w   d0                                          ; 23F70
    bmi.w   loc_240D6                                   ; 23F72
    neg.w   $44(a6)                                     ; 23F76 alvo_vel_x
    bra.w   loc_24010                                   ; 23F7A

sub_23F7E:
    tst.w   d1                                          ; 23F7E
    bpl.b   sub_23FC8                                   ; 23F80
    tst.b   $64(a6)                                     ; 23F82 espera
    beq.b   loc_23F92                                   ; 23F86
    bsr.w   sub_23FC8                                   ; 23F88
    neg.w   $44(a6)                                     ; 23F8C alvo_vel_x
    rts                                                 ; 23F90
loc_23F92:
    neg.w   d1                                          ; 23F92
    cmpi.w  #$10,d1                                     ; 23F94
    bcc.b   loc_23FA8                                   ; 23F98
    tst.w   d7                                          ; 23F9A
    beq.b   loc_23FA8                                   ; 23F9C
    tst.w   d2                                          ; 23F9E
    beq.b   sub_23FC8                                   ; 23FA0
    bset.b  #$1,d6                                      ; 23FA2
    bra.b   loc_23FCC                                   ; 23FA6
loc_23FA8:
    bset.b  #$1,d6                                      ; 23FA8
    move.w  d2,d3                                       ; 23FAC
    bpl.b   loc_23FB2                                   ; 23FAE
    neg.w   d3                                          ; 23FB0
loc_23FB2:
    tst.b   d7                                          ; 23FB2
    beq.b   loc_23FCC                                   ; 23FB4
    cmpi.w  #$10,d3                                     ; 23FB6
    bcs.b   loc_23FC4                                   ; 23FBA
    cmpi.w  #$80,d1                                     ; 23FBC
    bcc.b   loc_2400C                                   ; 23FC0
    bra.b   loc_23FDC                                   ; 23FC2
loc_23FC4:
    neg.w   d2                                          ; 23FC4
    bra.b   loc_23FD0                                   ; 23FC6

sub_23FC8:
    bset.b  #$0,d6                                      ; 23FC8
loc_23FCC:
    tst.w   d2                                          ; 23FCC
    beq.b   loc_23FDC                                   ; 23FCE
loc_23FD0:
    bpl.b   loc_23FD8                                   ; 23FD0
    bset.b  #$2,d6                                      ; 23FD2
    bra.b   loc_23FDC                                   ; 23FD6
loc_23FD8:
    bset.b  #$3,d6                                      ; 23FD8
loc_23FDC:
    lea.l   loc_198A4.l,a0                              ; 23FDC
    andi.w  #$f,d6                                      ; 23FE2
    add.w   d6,d6                                       ; 23FE6
    add.w   d6,d6                                       ; 23FE8
    adda.w  d6,a0                                       ; 23FEA
    move.w  (a0)+,d0                                    ; 23FEC
    move.w  (a0)+,d6                                    ; 23FEE
    btst.b  #$3,$0.w(a6)                                ; 23FF0 flags
    bne.b   loc_23FFC                                   ; 23FF6
    add.w   d0,d0                                       ; 23FF8
    add.w   d6,d6                                       ; 23FFA
loc_23FFC:
    lsl.w   #$2,d0                                      ; 23FFC
    lsl.w   #$2,d6                                      ; 23FFE
    move.w  d0,$44(a6)                                  ; 24000 alvo_vel_x
    move.w  d6,$4a(a6)                                  ; 24004 alvo_vel_z
    moveq   #$0,d0                                      ; 24008
    rts                                                 ; 2400A
loc_2400C:
    moveq   #-$1,d0                                     ; 2400C
    rts                                                 ; 2400E
loc_24010:
    move.b  $58(a6),d0                                  ; 24010 colisao
    andi.w  #$c0,d0                                     ; 24014
    beq.b   loc_24034                                   ; 24018
    move.w  $40(a6),d1                                  ; 2401A vel_x
    btst.b  #$6,d0                                      ; 2401E
    bne.b   loc_24026                                   ; 24022
    neg.w   d1                                          ; 24024
loc_24026:
    tst.w   d1                                          ; 24026
    bmi.b   loc_24034                                   ; 24028
    cmpi.w  #$41,$66(a6)                                ; 2402A altura_do_degrau
    bcs.w   loc_24232                                   ; 24030
loc_24034:
    moveq   #$0,d1                                      ; 24034
    move.w  $2c(a5),d0                                  ; 24036
    sub.w   $2c(a6),d0                                  ; 2403A x_base
    beq.b   loc_24062                                   ; 2403E
    tst.w   d0                                          ; 24040
    bpl.b   loc_24054                                   ; 24042
    bset.b  #$7,$c(a6)                                  ; 24044 direcao(b7)/costas(b4)
    tst.w   $44(a6)                                     ; 2404A alvo_vel_x
    bmi.b   loc_24062                                   ; 2404E
    moveq   #$1,d1                                      ; 24050
    bra.b   loc_24062                                   ; 24052
loc_24054:
    bclr.b  #$7,$c(a6)                                  ; 24054 direcao(b7)/costas(b4)
    tst.w   $44(a6)                                     ; 2405A alvo_vel_x
    bpl.b   loc_24062                                   ; 2405E
    moveq   #$1,d1                                      ; 24060
loc_24062:
    bset.b  #$4,$c(a6)                                  ; 24062 direcao(b7)/costas(b4)
    move.w  $30(a5),d0                                  ; 24068
    addq.w  #$4,d0                                      ; 2406C
    sub.w   $30(a6),d0                                  ; 2406E z_base
    bpl.b   loc_2407A                                   ; 24072
    bclr.b  #$4,$c(a6)                                  ; 24074 direcao(b7)/costas(b4)
loc_2407A:
    btst.b  #$4,$c(a6)                                  ; 2407A direcao(b7)/costas(b4)
    beq.b   loc_24096                                   ; 24080
    lea.l   script_24A6C(pc),a0                         ; 24082 script_24A6C
    tst.w   $4a(a6)                                     ; 24086 alvo_vel_z
    bmi.b   loc_24090                                   ; 2408A
    tst.w   d1                                          ; 2408C
    beq.b   loc_240A8                                   ; 2408E
loc_24090:
    lea.l   script_24AC0(pc),a0                         ; 24090 script_24AC0
    bra.b   loc_240A8                                   ; 24094
loc_24096:
    lea.l   script_24B14(pc),a0                         ; 24096 script_24B14
    tst.w   $4a(a6)                                     ; 2409A alvo_vel_z
    bpl.b   loc_240A4                                   ; 2409E
    tst.w   d1                                          ; 240A0
    beq.b   loc_240A8                                   ; 240A2
loc_240A4:
    lea.l   script_24B68(pc),a0                         ; 240A4 script_24B68
loc_240A8:
    cmp.b   $25(a6),d1                                  ; 240A8
    beq.b   loc_240B6                                   ; 240AC
    neg.b   $23(a6)                                     ; 240AE passo_do_script
    addq.b  #$5,$23(a6)                                 ; 240B2 passo_do_script
loc_240B6:
    move.b  d1,$25(a6)                                  ; 240B6
    move.l  a0,$28(a6)                                  ; 240BA script
    tst.w   $44(a6)                                     ; 240BE alvo_vel_x
    bne.w   loc_2484C                                   ; 240C2
    tst.w   $4a(a6)                                     ; 240C6 alvo_vel_z
    bne.w   loc_2484C                                   ; 240CA
    addq.b  #$1,$24(a6)                                 ; 240CE duracao_do_passo
    bra.w   loc_2484C                                   ; 240D2
loc_240D6:
    clr.b   $3c(a6)                                     ; 240D6
    move.w  #$40,d0                                     ; 240DA
    neg.w   d7                                          ; 240DE
    move.w  #$c00,$44(a6)                               ; 240E0 alvo_vel_x
    lea.l   script_24BBC(pc),a0                         ; 240E6 script_24BBC
    bra.b   loc_24100                                   ; 240EA
loc_240EC:
    move.b  #$1,$3c(a6)                                 ; 240EC
    move.w  #$ffa0,d0                                   ; 240F2
    move.w  #$c00,$44(a6)                               ; 240F6 alvo_vel_x
    lea.l   script_24C10(pc),a0                         ; 240FC script_24C10
loc_24100:
    move.l  a0,$28(a6)                                  ; 24100 script
    bclr.b  #$7,$c(a6)                                  ; 24104 direcao(b7)/costas(b4)
    move.w  #$1000,$42(a6)                              ; 2410A acel_x
    tst.w   d7                                          ; 24110
    bmi.b   loc_24120                                   ; 24112
    bset.b  #$7,$c(a6)                                  ; 24114 direcao(b7)/costas(b4)
    neg.w   $44(a6)                                     ; 2411A alvo_vel_x
    neg.w   d0                                          ; 2411E
loc_24120:
    add.w   $2c(a5),d0                                  ; 24120
    move.w  d0,$3a(a6)                                  ; 24124
    move.w  $44(a6),$26(a6)                             ; 24128 alvo_vel_x; temporizador
    move.b  #$2,$22(a6)                                 ; 2412E estado
    moveq   #$0,d0                                      ; 24134
    move.w  d0,$46(a6)                                  ; 24136 vel_z
    move.w  d0,$4a(a6)                                  ; 2413A alvo_vel_z
    move.b  d0,$23(a6)                                  ; 2413E passo_do_script
    move.b  #$1,$24(a6)                                 ; 24142 duracao_do_passo

esqueleto_1_estado_02_investida:
    move.w  $3a(a6),d0                                  ; 24148
    sub.w   $2c(a6),d0                                  ; 2414C x_base
    tst.w   $26(a6)                                     ; 24150 temporizador
    bmi.b   loc_2415C                                   ; 24154
    tst.w   d0                                          ; 24156
    bpl.b   loc_24160                                   ; 24158
    bra.b   loc_24192                                   ; 2415A
loc_2415C:
    tst.w   d0                                          ; 2415C
    bpl.b   loc_24192                                   ; 2415E
loc_24160:
    clr.w   $44(a6)                                     ; 24160 alvo_vel_x
    cmpi.b  #$1,$24(a6)                                 ; 24164 duracao_do_passo
    bne.b   loc_24172                                   ; 2416A
    move.w  $26(a6),$44(a6)                             ; 2416C temporizador; alvo_vel_x
loc_24172:
    move.b  $58(a6),d0                                  ; 24172 colisao
    andi.w  #$c0,d0                                     ; 24176
    beq.w   loc_2484C                                   ; 2417A
    cmpi.w  #$41,$66(a6)                                ; 2417E altura_do_degrau
    bcs.w   loc_24232                                   ; 24184
    move.b  #$1e,$64(a6)                                ; 24188 espera
    bra.w   loc_23DE8                                   ; 2418E
loc_24192:
    tst.b   $3c(a6)                                     ; 24192
    bne.b   loc_2419C                                   ; 24196
    bra.w   loc_23DE8                                   ; 24198
loc_2419C:
    btst.b  #$2,$ec2b.w                                 ; 2419C contador_de_quadros_baixo
    bne.w   loc_24226                                   ; 241A2
    move.b  #$3,$22(a6)                                 ; 241A6 estado
    move.w  #$fd00,$4c(a6)                              ; 241AC vel_y
    clr.b   $23(a6)                                     ; 241B2 passo_do_script
    move.b  #$1,$24(a6)                                 ; 241B6 duracao_do_passo
    lea.l   script_25076(pc),a0                         ; 241BC script_25076
    move.l  a0,$28(a6)                                  ; 241C0 script
    bclr.b  #$4,$58(a6)                                 ; 241C4 colisao
    clr.b   $25(a6)                                     ; 241CA
    move.w  #$400,$44(a6)                               ; 241CE alvo_vel_x
    btst.b  #$7,$c(a6)                                  ; 241D4 direcao(b7)/costas(b4)
    beq.b   esqueleto_1_estado_03_salto_da_investida    ; 241DA
    neg.w   $44(a6)                                     ; 241DC alvo_vel_x

esqueleto_1_estado_03_salto_da_investida:
    btst.b  #$4,$58(a6)                                 ; 241E0 colisao
    bne.b   loc_24210                                   ; 241E6
    tst.b   $25(a6)                                     ; 241E8
    bne.b   loc_24208                                   ; 241EC
    move.b  $58(a6),d0                                  ; 241EE colisao
    andi.w  #$c0,d0                                     ; 241F2
    bne.b   loc_24208                                   ; 241F6
    moveq   #$1,d5                                      ; 241F8
    move.l  a5,-(a7)                                    ; 241FA
    moveq   #$0,d0                                      ; 241FC
    movea.l (a7)+,a5                                    ; 241FE
    tst.b   d0                                          ; 24200
    beq.w   loc_2484C                                   ; 24202
    bra.b   loc_24210                                   ; 24206
loc_24208:
    clr.w   $40(a6)                                     ; 24208 vel_x
    clr.w   $44(a6)                                     ; 2420C alvo_vel_x
loc_24210:
    move.b  #$80,d6                                     ; 24210
    moveq   #$0,d7                                      ; 24214
    tst.w   $44(a6)                                     ; 24216 alvo_vel_x
    bmi.w   loc_23DE8                                   ; 2421A
    move.b  #$40,d6                                     ; 2421E
    bra.w   loc_23DE8                                   ; 24222
loc_24226:
    move.b  #$5,$22(a6)                                 ; 24226 estado
    lea.l   script_25150(pc),a0                         ; 2422C script_25150
    bra.b   loc_2423C                                   ; 24230
loc_24232:
    move.b  #$4,$22(a6)                                 ; 24232 estado
    lea.l   script_2508E(pc),a0                         ; 24238 script_2508E
loc_2423C:
    move.l  a0,$28(a6)                                  ; 2423C script
    move.b  #$7,$24(a6)                                 ; 24240 duracao_do_passo
    moveq   #$0,d0                                      ; 24246
    move.b  d0,$23(a6)                                  ; 24248 passo_do_script
    move.w  d0,$40(a6)                                  ; 2424C vel_x
    move.w  d0,$42(a6)                                  ; 24250 acel_x
    move.w  d0,$44(a6)                                  ; 24254 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 24258 vel_z
    move.w  d0,$4a(a6)                                  ; 2425C alvo_vel_z
    move.w  #$10,$42(a6)                                ; 24260 acel_x
    bclr.b  #$4,$58(a6)                                 ; 24266 colisao

esqueleto_1_estado_04_salto_de_degrau:
    cmpi.b  #$1,$23(a6)                                 ; 2426C passo_do_script
    bcs.w   loc_2484C                                   ; 24272
    bne.b   loc_242C2                                   ; 24276
    cmpi.b  #$1,$24(a6)                                 ; 24278 duracao_do_passo
    bne.w   loc_2484C                                   ; 2427E
    move.w  #$fa00,d0                                   ; 24282
    cmpi.b  #$4,$22(a6)                                 ; 24286 estado
    beq.b   loc_242B8                                   ; 2428C
    move.w  #$f800,$4c(a6)                              ; 2428E vel_y
    bclr.b  #$4,$58(a6)                                 ; 24294 colisao
    move.b  #$19,$22(a6)                                ; 2429A estado
    move.w  #$fe00,$44(a6)                              ; 242A0 alvo_vel_x
    btst.b  #$7,$c(a6)                                  ; 242A6 direcao(b7)/costas(b4)
    bne.w   loc_2484C                                   ; 242AC
    neg.w   $44(a6)                                     ; 242B0 alvo_vel_x
    bra.w   loc_2484C                                   ; 242B4
loc_242B8:
    move.w  d0,$4c(a6)                                  ; 242B8 vel_y
    bclr.b  #$4,$58(a6)                                 ; 242BC colisao
loc_242C2:
    btst.b  #$4,$58(a6)                                 ; 242C2 colisao
    bne.b   loc_242F8                                   ; 242C8
    move.b  #$ff,$24(a6)                                ; 242CA duracao_do_passo
    move.b  #$2,$23(a6)                                 ; 242D0 passo_do_script
    tst.b   $4c(a6)                                     ; 242D6 vel_y
    bmi.b   loc_242E2                                   ; 242DA
    move.b  #$3,$23(a6)                                 ; 242DC passo_do_script
loc_242E2:
    move.w  #$ff00,d1                                   ; 242E2
    btst.b  #$7,$c(a6)                                  ; 242E6 direcao(b7)/costas(b4)
    bne.b   loc_242F0                                   ; 242EC
    neg.w   d1                                          ; 242EE
loc_242F0:
    move.w  d1,$44(a6)                                  ; 242F0 alvo_vel_x
    bra.w   loc_2484C                                   ; 242F4
loc_242F8:
    cmpi.b  #$4,$23(a6)                                 ; 242F8 passo_do_script
    beq.b   loc_24328                                   ; 242FE
    move.b  #$4,$22(a6)                                 ; 24300 estado
    lea.l   script_2508E(pc),a0                         ; 24306 script_2508E
    move.l  a0,$28(a6)                                  ; 2430A script
    move.b  #$4,$23(a6)                                 ; 2430E passo_do_script
    move.b  #$7,$24(a6)                                 ; 24314 duracao_do_passo
    moveq   #$0,d0                                      ; 2431A
    move.w  d0,$40(a6)                                  ; 2431C vel_x
    move.w  d0,$42(a6)                                  ; 24320 acel_x
    move.w  d0,$44(a6)                                  ; 24324 alvo_vel_x
loc_24328:
    cmpi.b  #$1,$24(a6)                                 ; 24328 duracao_do_passo
    beq.w   loc_23D7E                                   ; 2432E
    bra.w   loc_2484C                                   ; 24332
loc_24336:
    move.b  #$19,$22(a6)                                ; 24336 estado
    lea.l   script_250D6(pc),a0                         ; 2433C script_250D6
    move.l  a0,$28(a6)                                  ; 24340 script
    move.b  #$1,$24(a6)                                 ; 24344 duracao_do_passo
    moveq   #$0,d0                                      ; 2434A
    move.b  d0,$23(a6)                                  ; 2434C passo_do_script
    move.w  d0,$40(a6)                                  ; 24350 vel_x
    move.w  d0,$42(a6)                                  ; 24354 acel_x
    move.w  d0,$44(a6)                                  ; 24358 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 2435C vel_z
    move.w  d0,$48(a6)                                  ; 24360 acel_z
    move.w  d0,$4a(a6)                                  ; 24364 alvo_vel_z

esqueleto_1_estado_25_pulo_contra_montado:
    cmpi.b  #$1,$23(a6)                                 ; 24368 passo_do_script
    bcs.w   loc_2484C                                   ; 2436E
    bne.b   loc_2438A                                   ; 24372
    cmpi.b  #$1,$24(a6)                                 ; 24374 duracao_do_passo
    bne.w   loc_2484C                                   ; 2437A
    move.w  #$fc00,$4c(a6)                              ; 2437E vel_y
    bclr.b  #$4,$58(a6)                                 ; 24384 colisao
loc_2438A:
    btst.b  #$4,$58(a6)                                 ; 2438A colisao
    bne.w   loc_23D7E                                   ; 24390
    bra.w   loc_2484C                                   ; 24394

esqueleto_1_estado_26_sem_uso:
    move.w  $ec2a.w,d0                                  ; 24398 contador_de_quadros
    andi.w  #$3,d0                                      ; 2439C
    move.b  $f(a6),d1                                   ; 243A0 fase_de_decisao
    andi.w  #$3,d1                                      ; 243A4
    cmp.b   d0,d1                                       ; 243A8
    beq.b   loc_243B0                                   ; 243AA
    moveq   #-$1,d3                                     ; 243AC
    rts                                                 ; 243AE
loc_243B0:
    jsr     sub_0AC94.l                                 ; 243B0
    tst.w   d3                                          ; 243B6
    bmi.b   loc_243C0                                   ; 243B8
    move.w  #$10,d3                                     ; 243BA
    rts                                                 ; 243BE
loc_243C0:
    lea.l   tabela_de_alcance_dos_golpes_esqueleto_1(pc),a1; 243C0 tabela_de_alcance_dos_golpes_esqueleto_1
    jmp     ia_escolhe_ataque.l                         ; 243C4
loc_243CA:
    cmpi.w  #$10,d3                                     ; 243CA
    beq.w   loc_24444                                   ; 243CE
    lea.l   tabela_de_golpes_esqueleto_1(pc),a0         ; 243D2 tabela_de_golpes_esqueleto_1
    add.w   d3,d3                                       ; 243D6
    add.w   d3,d3                                       ; 243D8
    movea.l (a0,d3.w),a0                                ; 243DA
    jmp     (a0)                                        ; 243DE

esqueleto_1_golpe_0:
    cmpi.b  #$11,$22(a6)                                ; 243E0 estado
    beq.b   esqueleto_1_golpe_1                         ; 243E6
    btst.b  #$2,$ec2b.w                                 ; 243E8 contador_de_quadros_baixo
    beq.b   loc_243FC                                   ; 243EE
    btst.b  #$3,$ec2b.w                                 ; 243F0 contador_de_quadros_baixo
    bne.w   loc_24336                                   ; 243F6
    bra.b   esqueleto_1_golpe_4                         ; 243FA
loc_243FC:
    move.b  #$10,$22(a6)                                ; 243FC estado
    lea.l   script_24C64(pc),a0                         ; 24402 script_24C64
    bra.b   loc_2446E                                   ; 24406

esqueleto_1_golpe_1:
    move.b  #$12,$22(a6)                                ; 24408 estado
    lea.l   script_24D68(pc),a0                         ; 2440E script_24D68
    bra.b   loc_2446E                                   ; 24412

esqueleto_1_golpe_2:
    move.b  #$13,$22(a6)                                ; 24414 estado
    lea.l   script_24E02(pc),a0                         ; 2441A script_24E02
    bra.b   loc_2446E                                   ; 2441E

esqueleto_1_golpe_3:
    move.b  #$14,$22(a6)                                ; 24420 estado
    lea.l   script_24E62(pc),a0                         ; 24426 script_24E62
    bra.b   loc_2446E                                   ; 2442A

esqueleto_1_golpe_4:
    move.b  #$15,$22(a6)                                ; 2442C estado
    lea.l   script_24EB6(pc),a0                         ; 24432 script_24EB6
    bra.b   loc_2446E                                   ; 24436

esqueleto_1_golpe_5:
    move.b  #$16,$22(a6)                                ; 24438 estado
    lea.l   script_24F50(pc),a0                         ; 2443E script_24F50
    bra.b   loc_2446E                                   ; 24442
loc_24444:
    move.w  a6,-(a7)                                    ; 24444
    lea.l   $80(a6),a6                                  ; 24446 objeto_acoplado
    move.b  #$71,$b(a6)                                 ; 2444A paleta
    jsr     libera_paleta.l                             ; 24450 Libera a linha de paleta do objeto.
    jsr     aloca_paleta.l                              ; 24456 Procura ou carrega a paleta +$0B numa das linhas do hardware.
    movea.w (a7)+,a6                                    ; 2445C
    move.b  #$18,$22(a6)                                ; 2445E estado
    bchg.b  #$7,$c(a6)                                  ; 24464 direcao(b7)/costas(b4)
    lea.l   script_24FBC(pc),a0                         ; 2446A script_24FBC
loc_2446E:
    move.l  a0,$28(a6)                                  ; 2446E script
    move.b  #$1,$24(a6)                                 ; 24472 duracao_do_passo
    moveq   #$0,d0                                      ; 24478
    move.b  d0,$23(a6)                                  ; 2447A passo_do_script
    move.w  d0,$40(a6)                                  ; 2447E vel_x
    move.w  d0,$42(a6)                                  ; 24482 acel_x
    move.w  d0,$44(a6)                                  ; 24486 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 2448A vel_z
    move.w  d0,$48(a6)                                  ; 2448E acel_z
    move.w  d0,$4a(a6)                                  ; 24492 alvo_vel_z
    move.b  #$98,$3e(a6)                                ; 24496 som_do_golpe

esqueleto_1_estado_16_ataque_1:
    tst.b   $23(a6)                                     ; 2449C passo_do_script
    bne.w   loc_2484C                                   ; 244A0
    cmpi.b  #$2,$24(a6)                                 ; 244A4 duracao_do_passo
    bcs.w   loc_2484C                                   ; 244AA
    beq.w   loc_23D7E                                   ; 244AE
    bsr.w   esqueleto_1_estado_26_sem_uso               ; 244B2
    tst.w   d3                                          ; 244B6
    bpl.w   loc_243CA                                   ; 244B8
    bra.w   loc_2484C                                   ; 244BC

esqueleto_1_estado_24_ataque_giratorio:
    bset.b  #$7,$d(a6)                                  ; 244C0
    tst.b   $23(a6)                                     ; 244C6 passo_do_script
    bne.b   loc_244E8                                   ; 244CA
    cmpi.b  #$2,$24(a6)                                 ; 244CC duracao_do_passo
    bcs.w   loc_2484C                                   ; 244D2
    beq.w   loc_23D7E                                   ; 244D6
    bsr.w   esqueleto_1_estado_26_sem_uso               ; 244DA
    tst.w   d3                                          ; 244DE
    bpl.w   loc_243CA                                   ; 244E0
    bra.w   loc_2484C                                   ; 244E4
loc_244E8:
    cmpi.b  #$a,$23(a6)                                 ; 244E8 passo_do_script
    bne.w   loc_2484C                                   ; 244EE
    cmpi.b  #$2,$24(a6)                                 ; 244F2 duracao_do_passo
    bcc.w   loc_2484C                                   ; 244F8
    move.w  a6,-(a7)                                    ; 244FC
    lea.l   $80(a6),a6                                  ; 244FE objeto_acoplado
    move.b  #$75,$b(a6)                                 ; 24502 paleta
    jsr     libera_paleta.l                             ; 24508 Libera a linha de paleta do objeto.
    jsr     aloca_paleta.l                              ; 2450E Procura ou carrega a paleta +$0B numa das linhas do hardware.
    movea.w (a7)+,a6                                    ; 24514
    bra.w   loc_2484C                                   ; 24516

esqueleto_1_reacao_00:
    cmpi.b  #$2,$7b(a6)                                 ; 2451A vulnerabilidade
    bcc.w   esqueleto_1_reacao_04                       ; 24520
    tst.b   $70(a6)                                     ; 24524 energia
    beq.w   esqueleto_1_reacao_04                       ; 24528
    moveq   #-$5a,d0                                    ; 2452C
    tst.b   $7b(a6)                                     ; 2452E vulnerabilidade
    bne.b   esqueleto_1_reacao_01                       ; 24532
    move.b  #$6,$22(a6)                                 ; 24534 estado
    lea.l   script_251CA(pc),a0                         ; 2453A script_251CA
    bra.b   loc_2456E                                   ; 2453E

esqueleto_1_reacao_01:
    moveq   #-$5a,d0                                    ; 24540
    move.b  #$2,$79(a6)                                 ; 24542 golpe_recebido
    move.b  #$7,$22(a6)                                 ; 24548 estado
    lea.l   script_251EE(pc),a0                         ; 2454E script_251EE
    bra.b   loc_2456E                                   ; 24552

esqueleto_1_reacao_02:
    moveq   #-$6c,d0                                    ; 24554
    move.b  #$8,$22(a6)                                 ; 24556 estado
    lea.l   script_2521E(pc),a0                         ; 2455C script_2521E
    bra.b   loc_2456E                                   ; 24560

esqueleto_1_reacao_03:
    moveq   #-$6c,d0                                    ; 24562
    move.b  #$9,$22(a6)                                 ; 24564 estado
    lea.l   script_2521E(pc),a0                         ; 2456A script_2521E
loc_2456E:
    move.b  $79(a6),$7b(a6)                             ; 2456E golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                     ; 24574 golpe_recebido
    move.l  a0,$28(a6)                                  ; 24578 script
    jsr     toca_som.l                                  ; 2457C Poe o comando D0 na fila $EC40.
    clr.b   $23(a6)                                     ; 24582 passo_do_script
    move.b  #$1,$24(a6)                                 ; 24586 duracao_do_passo
    moveq   #$0,d0                                      ; 2458C
    move.w  d0,$40(a6)                                  ; 2458E vel_x
    move.w  d0,$44(a6)                                  ; 24592 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 24596 vel_z
    move.w  d0,$4a(a6)                                  ; 2459A alvo_vel_z
    move.b  $7a(a6),d0                                  ; 2459E
    jmp     desconta_energia.l                          ; 245A2

esqueleto_1_estado_06_atingido_1:
    tst.b   $23(a6)                                     ; 245A8 passo_do_script
    bne.w   loc_2484C                                   ; 245AC
    cmpi.b  #$2,$24(a6)                                 ; 245B0 duracao_do_passo
    bne.w   loc_2484C                                   ; 245B6
    clr.b   $7b(a6)                                     ; 245BA vulnerabilidade
    bra.w   loc_23D7E                                   ; 245BE

esqueleto_1_reacao_04:
    move.b  #$ff,$79(a6)                                ; 245C2 golpe_recebido
    move.b  #$a,$22(a6)                                 ; 245C8 estado
    lea.l   script_25242(pc),a0                         ; 245CE script_25242
    bra.b   loc_245E4                                   ; 245D2
    move.b  #$ff,$79(a6)                                ; 245D4 golpe_recebido
    move.b  #$b,$22(a6)                                 ; 245DA estado
    lea.l   script_25242(pc),a0                         ; 245E0 script_25242
loc_245E4:
    move.b  $79(a6),$7b(a6)                             ; 245E4 golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                     ; 245EA golpe_recebido
    move.l  a0,$28(a6)                                  ; 245EE script
    clr.b   $23(a6)                                     ; 245F2 passo_do_script
    move.b  #$1,$24(a6)                                 ; 245F6 duracao_do_passo
    moveq   #$0,d0                                      ; 245FC
    move.w  d0,$46(a6)                                  ; 245FE vel_z
    move.w  d0,$4a(a6)                                  ; 24602 alvo_vel_z
    move.w  #$fd00,d1                                   ; 24606
    btst.b  #$7,$c(a6)                                  ; 2460A direcao(b7)/costas(b4)
    beq.b   loc_24614                                   ; 24610
    neg.w   d1                                          ; 24612
loc_24614:
    move.w  #$fc00,$4c(a6)                              ; 24614 vel_y
    move.w  d1,$40(a6)                                  ; 2461A vel_x
    move.w  d1,$44(a6)                                  ; 2461E alvo_vel_x
    bclr.b  #$4,$58(a6)                                 ; 24622 colisao
    move.b  $7a(a6),d0                                  ; 24628
    jsr     desconta_energia.l                          ; 2462C Desconta D0 da energia +$70.
    moveq   #-$5a,d0                                    ; 24632
    jsr     toca_som.l                                  ; 24634 Poe o comando D0 na fila $EC40.
    tst.b   $70(a6)                                     ; 2463A energia
    bne.b   loc_2464A                                   ; 2463E
    moveq   #$2,d1                                      ; 24640
    jsr     sub_195E2.l                                 ; 24642
    moveq   #$4a,d0                                     ; 24648
loc_2464A:
    jmp     toca_som.l                                  ; 2464A

esqueleto_1_estado_10_derrubado_1:
    btst.b  #$4,$58(a6)                                 ; 24650 colisao
    bne.w   loc_24704                                   ; 24656
    bra.w   loc_2484C                                   ; 2465A

esqueleto_1_reacao_06:
    move.b  #$ff,$7b(a6)                                ; 2465E vulnerabilidade
    clr.b   $79(a6)                                     ; 24664 golpe_recebido
    move.b  #$c,$22(a6)                                 ; 24668 estado
    lea.l   script_2528A(pc),a0                         ; 2466E script_2528A
    move.l  a0,$28(a6)                                  ; 24672 script
    clr.b   $23(a6)                                     ; 24676 passo_do_script
    move.b  #$d,$24(a6)                                 ; 2467A duracao_do_passo
    moveq   #$0,d0                                      ; 24680
    move.w  d0,$40(a6)                                  ; 24682 vel_x
    move.w  d0,$44(a6)                                  ; 24686 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 2468A vel_z
    move.w  d0,$4a(a6)                                  ; 2468E alvo_vel_z
    rts                                                 ; 24692

esqueleto_1_estado_12_arremessado:
    cmpi.b  #$4,$23(a6)                                 ; 24694 passo_do_script
    beq.b   loc_246D4                                   ; 2469A
    bcs.w   loc_2484C                                   ; 2469C
    btst.b  #$4,$58(a6)                                 ; 246A0 colisao
    beq.w   loc_2484C                                   ; 246A6
    moveq   #$4,d0                                      ; 246AA
    jsr     desconta_energia.l                          ; 246AC Desconta D0 da energia +$70.
    bchg.b  #$7,$c(a6)                                  ; 246B2 direcao(b7)/costas(b4)
    tst.b   $70(a6)                                     ; 246B8 energia
    bne.w   loc_24704                                   ; 246BC
    moveq   #$2,d1                                      ; 246C0
    jsr     sub_195E2.l                                 ; 246C2
    moveq   #$4a,d0                                     ; 246C8
    jsr     toca_som.l                                  ; 246CA Poe o comando D0 na fila $EC40.
    bra.w   loc_24704                                   ; 246D0
loc_246D4:
    move.w  #$ffe0,d0                                   ; 246D4
    move.w  #$fd00,d1                                   ; 246D8
    btst.b  #$7,$c(a6)                                  ; 246DC direcao(b7)/costas(b4)
    beq.b   loc_246E8                                   ; 246E2
    neg.w   d0                                          ; 246E4
    neg.w   d1                                          ; 246E6
loc_246E8:
    add.w   d0,$10(a6)                                  ; 246E8 x
    subi.w  #$30,$18(a6)                                ; 246EC y
    move.w  #$fe00,$4c(a6)                              ; 246F2 vel_y
    move.w  d1,$40(a6)                                  ; 246F8 vel_x
    move.w  d1,$44(a6)                                  ; 246FC alvo_vel_x
    bra.w   loc_2484C                                   ; 24700
loc_24704:
    move.b  #$1,$eca5.w                                 ; 24704
    tst.b   $70(a6)                                     ; 2470A energia
    beq.w   sub_24768                                   ; 2470E
    move.b  #$ff,$7b(a6)                                ; 24712 vulnerabilidade
    clr.b   $79(a6)                                     ; 24718 golpe_recebido
    move.b  #$d,$22(a6)                                 ; 2471C estado
    lea.l   script_252EA(pc),a0                         ; 24722 script_252EA
    move.l  a0,$28(a6)                                  ; 24726 script
    clr.b   $23(a6)                                     ; 2472A passo_do_script
    move.b  #$1,$24(a6)                                 ; 2472E duracao_do_passo
    moveq   #$0,d0                                      ; 24734
    move.w  d0,$40(a6)                                  ; 24736 vel_x
    move.w  d0,$44(a6)                                  ; 2473A alvo_vel_x
    move.w  d0,$46(a6)                                  ; 2473E vel_z
    move.w  d0,$4a(a6)                                  ; 24742 alvo_vel_z
    moveq   #-$69,d0                                    ; 24746
    jmp     toca_som.l                                  ; 24748

esqueleto_1_estado_13_levantando:
    tst.b   $23(a6)                                     ; 2474E passo_do_script
    bne.w   loc_2484C                                   ; 24752
    cmpi.b  #$2,$24(a6)                                 ; 24756 duracao_do_passo
    bne.w   loc_2484C                                   ; 2475C
    clr.b   $7b(a6)                                     ; 24760 vulnerabilidade
    bra.w   loc_23D7E                                   ; 24764

sub_24768:
    move.b  #$ff,$7b(a6)                                ; 24768 vulnerabilidade
    clr.b   $79(a6)                                     ; 2476E golpe_recebido
    move.b  #$e,$22(a6)                                 ; 24772 estado
    lea.l   script_2531A(pc),a0                         ; 24778 script_2531A
    move.l  a0,$28(a6)                                  ; 2477C script
    clr.b   $23(a6)                                     ; 24780 passo_do_script
    move.b  #$1,$24(a6)                                 ; 24784 duracao_do_passo
    moveq   #$0,d0                                      ; 2478A
    move.w  d0,$40(a6)                                  ; 2478C vel_x
    move.w  d0,$44(a6)                                  ; 24790 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 24794 vel_z
    move.w  d0,$4a(a6)                                  ; 24798 alvo_vel_z
    moveq   #-$69,d0                                    ; 2479C
    jmp     toca_som.l                                  ; 2479E

esqueleto_1_estado_14_morrendo:
    tst.b   $23(a6)                                     ; 247A4 passo_do_script
    beq.w   loc_2484C                                   ; 247A8
    bsr.b   sub_247B0                                   ; 247AC
    bra.b   esqueleto_1_estado_15_sumindo               ; 247AE

sub_247B0:
    move.b  #$ff,$7b(a6)                                ; 247B0 vulnerabilidade
    clr.b   $79(a6)                                     ; 247B6 golpe_recebido
    move.b  #$f,$22(a6)                                 ; 247BA estado
    lea.l   script_2533E(pc),a0                         ; 247C0 script_2533E
    move.l  a0,$28(a6)                                  ; 247C4 script
    clr.b   $23(a6)                                     ; 247C8 passo_do_script
    move.b  #$1,$24(a6)                                 ; 247CC duracao_do_passo
    moveq   #$0,d0                                      ; 247D2
    move.w  d0,$40(a6)                                  ; 247D4 vel_x
    move.w  d0,$44(a6)                                  ; 247D8 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 247DC vel_z
    move.w  d0,$4a(a6)                                  ; 247E0 alvo_vel_z
    subq.w  #$1,$ed5a.w                                 ; 247E4 inimigos_vivos
    move.b  $b(a6),$3f(a6)                              ; 247E8 paleta; variante
    move.b  #$1e,$26(a6)                                ; 247EE temporizador
    rts                                                 ; 247F4

esqueleto_1_estado_15_sumindo:
    btst.b  #$3,$0.w(a6)                                ; 247F6 flags
    beq.b   loc_24838                                   ; 247FC
    tst.b   $26(a6)                                     ; 247FE temporizador
    beq.w   loc_2484C                                   ; 24802
    subq.b  #$1,$26(a6)                                 ; 24806 temporizador
    bne.b   loc_24814                                   ; 2480A
    move.b  #$72,$b(a6)                                 ; 2480C paleta
    bra.b   loc_24828                                   ; 24812
loc_24814:
    move.b  $3f(a6),$b(a6)                              ; 24814 variante; paleta
    btst.b  #$0,$26(a6)                                 ; 2481A temporizador
    bne.b   loc_24828                                   ; 24820
    move.b  #$0,$b(a6)                                  ; 24822 paleta
loc_24828:
    jsr     libera_paleta.l                             ; 24828 Libera a linha de paleta do objeto.
    jsr     aloca_paleta.l                              ; 2482E Procura ou carrega a paleta +$0B numa das linhas do hardware.
    bra.w   loc_2484C                                   ; 24834
loc_24838:
    clr.b   $7b(a6)                                     ; 24838 vulnerabilidade
    clr.w   $0.w(a6)                                    ; 2483C flags
    jsr     libera_paleta.l                             ; 24840 Libera a linha de paleta do objeto.
    jmp     oculta_sprite.l                             ; 24846
loc_2484C:
    jsr     acelera_x.l                                 ; 2484C Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z.l                                 ; 24852 Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade.l                                 ; 24858 Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao.l                           ; 2485E Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     colisao_cenario.l                           ; 24864 Compara com o mapa de alturas.
    jsr     ia_distancias.l                             ; 2486A Distancia ao quadrado ate cada jogador e escolha do alvo.
    jsr     script_com_caixa_salvando.l                 ; 24870 Salva a posicao base e cai em $BD66.
    jsr     toca_som_do_golpe.l                         ; 24876 Toca +$3E no segundo passo do script.
    cmpi.b  #$17,$22(a6)                                ; 2487C estado
    beq.b   loc_248A6                                   ; 24882
    jsr     sub_0ADB2.l                                 ; 24884
    tst.b   d0                                          ; 2488A
    beq.b   loc_248B4                                   ; 2488C
    cmpi.b  #$10,$22(a6)                                ; 2488E estado
    bne.b   loc_248A6                                   ; 24894
    move.b  #$11,$22(a6)                                ; 24896 estado
    lea.l   script_24CEE(pc),a0                         ; 2489C script_24CEE
    move.l  a0,$28(a6)                                  ; 248A0 script
    bra.b   loc_248B4                                   ; 248A4
loc_248A6:
    cmpi.b  #$3,$22(a6)                                 ; 248A6 estado
    bne.b   loc_248B4                                   ; 248AC
    move.b  #$1,$25(a6)                                 ; 248AE
loc_248B4:
    jmp     desenha_base_centro.l                       ; 248B4
    cmpi.b  #$e,$22(a6)                                 ; 248BA estado
    bne.b   loc_248D0                                   ; 248C0
    btst.b  #$0,$24(a6)                                 ; 248C2 duracao_do_passo
    beq.b   loc_248D0                                   ; 248C8
    jmp     oculta_sprite.l                             ; 248CA
loc_248D0:
    jmp     desenha_base_centro.l                       ; 248D0
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 248D6
    dc.w    $4E71,$4E71,$4E71,$4E71                     ; 248E6
loc_248EE:
    dc.w    $5100,$3100,$4100,$2100,$0400,$3900,$2900,$4900; 248EE
tabela_de_estados_esqueleto_1:
    dc.l    esqueleto_1_estado_00_parado
    dc.l    esqueleto_1_estado_01_perseguindo
    dc.l    esqueleto_1_estado_02_investida
    dc.l    esqueleto_1_estado_03_salto_da_investida
    dc.l    esqueleto_1_estado_04_salto_de_degrau
    dc.l    esqueleto_1_estado_04_salto_de_degrau
    dc.l    esqueleto_1_estado_06_atingido_1
    dc.l    esqueleto_1_estado_06_atingido_1
    dc.l    esqueleto_1_estado_06_atingido_1
    dc.l    esqueleto_1_estado_06_atingido_1
    dc.l    esqueleto_1_estado_10_derrubado_1
    dc.l    esqueleto_1_estado_10_derrubado_1
    dc.l    esqueleto_1_estado_12_arremessado
    dc.l    esqueleto_1_estado_13_levantando
    dc.l    esqueleto_1_estado_14_morrendo
    dc.l    esqueleto_1_estado_15_sumindo
    dc.l    esqueleto_1_estado_16_ataque_1
    dc.l    esqueleto_1_estado_16_ataque_1
    dc.l    esqueleto_1_estado_16_ataque_1
    dc.l    esqueleto_1_estado_16_ataque_1
    dc.l    esqueleto_1_estado_16_ataque_1
    dc.l    esqueleto_1_estado_16_ataque_1
    dc.l    esqueleto_1_estado_16_ataque_1
    dc.l    esqueleto_1_estado_16_ataque_1
    dc.l    esqueleto_1_estado_24_ataque_giratorio
    dc.l    esqueleto_1_estado_25_pulo_contra_montado
    dc.l    esqueleto_1_estado_26_sem_uso
tabela_de_reacoes_esqueleto_1:
    dc.l    esqueleto_1_reacao_00
    dc.l    esqueleto_1_reacao_01
    dc.l    esqueleto_1_reacao_02
    dc.l    esqueleto_1_reacao_03
    dc.l    esqueleto_1_reacao_04
    dc.l    esqueleto_1_reacao_04
    dc.l    esqueleto_1_reacao_06
    dc.l    esqueleto_1_reacao_06
    dc.l    esqueleto_1_reacao_06
    dc.l    esqueleto_1_reacao_06
    dc.l    esqueleto_1_reacao_06
tabela_de_alcance_dos_golpes_esqueleto_1:
    dc.w    $0002,$4C64,$0002,$4D68,$0002,$4E02,$0002,$4E62; 24996
    dc.w    $0002,$4EB6,$0002,$4F50,$0002,$4EB6         ; 249A6
tabela_de_golpes_esqueleto_1:
    dc.l    esqueleto_1_golpe_0
    dc.l    esqueleto_1_golpe_1
    dc.l    esqueleto_1_golpe_2
    dc.l    esqueleto_1_golpe_3
    dc.l    esqueleto_1_golpe_4
    dc.l    esqueleto_1_golpe_5
    dc.l    esqueleto_1_golpe_4
script_249CE:
* script de 8 bytes por passo, 5 passos
    dc.w    5
    dc.b    $08,$00,$00,$00,$00,$10,$03,$59                     ; dur 8 dx 0 dy 16 quadro 857
    dc.b    $08,$00,$00,$00,$00,$10,$03,$55                     ; dur 8 dx 0 dy 16 quadro 853
    dc.b    $08,$00,$00,$00,$00,$10,$03,$56                     ; dur 8 dx 0 dy 16 quadro 854
    dc.b    $08,$00,$00,$00,$00,$10,$03,$57                     ; dur 8 dx 0 dy 16 quadro 855
    dc.b    $08,$00,$00,$00,$00,$10,$03,$58                     ; dur 8 dx 0 dy 16 quadro 856
    dc.w    $0000,$00FF,$0000,$0000                     ; 249F8
script_24A00:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $08,$00,$FF,$FC,$00,$02,$04,$04,$FE,$FE,$03,$0C     ; dur 8 dx -4 dy 2 quadro 780
    dc.b    $08,$00,$00,$00,$FF,$FD,$00,$00,$03,$03,$03,$4E     ; dur 8 dx 0 dy -3 quadro 846
    dc.b    $08,$00,$00,$04,$00,$00,$FC,$FC,$00,$00,$03,$4F     ; dur 8 dx 4 dy 0 quadro 847
    dc.b    $08,$00,$00,$00,$00,$00,$00,$00,$00,$00,$03,$50     ; dur 8 dx 0 dy 0 quadro 848
    dc.b    $08,$00,$FF,$FA,$00,$00,$06,$06,$00,$00,$03,$51     ; dur 8 dx -6 dy 0 quadro 849
    dc.b    $08,$00,$FF,$F9,$FF,$FF,$07,$07,$01,$01,$03,$52     ; dur 8 dx -7 dy -1 quadro 850
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 24A4A
script_24A54:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $10,$01,$00,$08,$00,$00,$EE,$02,$CE,$00,$03,$17     ; dur 16 dx 8 dy 0 quadro 791
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 24A62
script_24A6C:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $05,$01,$00,$08,$00,$00,$EE,$02,$CE,$00,$03,$17     ; dur 5 dx 8 dy 0 quadro 791
    dc.b    $04,$01,$00,$09,$00,$00,$ED,$01,$CE,$00,$03,$18     ; dur 4 dx 9 dy 0 quadro 792
    dc.b    $04,$01,$00,$08,$00,$03,$EE,$02,$CB,$FD,$03,$19     ; dur 4 dx 8 dy 3 quadro 793
    dc.b    $05,$01,$00,$08,$00,$07,$EE,$02,$C7,$F9,$03,$1A     ; dur 5 dx 8 dy 7 quadro 794
    dc.b    $04,$01,$00,$09,$00,$05,$ED,$01,$C9,$FB,$03,$1B     ; dur 4 dx 9 dy 5 quadro 795
    dc.b    $04,$01,$00,$08,$00,$02,$EE,$02,$CC,$FE,$03,$1C     ; dur 4 dx 8 dy 2 quadro 796
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 24AB6
script_24AC0:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $04,$01,$00,$08,$00,$02,$EE,$02,$CC,$FE,$03,$1C     ; dur 4 dx 8 dy 2 quadro 796
    dc.b    $04,$01,$00,$09,$00,$05,$ED,$01,$C9,$FB,$03,$1B     ; dur 4 dx 9 dy 5 quadro 795
    dc.b    $05,$01,$00,$08,$00,$07,$EE,$02,$C7,$F9,$03,$1A     ; dur 5 dx 8 dy 7 quadro 794
    dc.b    $04,$01,$00,$08,$00,$03,$EE,$02,$CB,$FD,$03,$19     ; dur 4 dx 8 dy 3 quadro 793
    dc.b    $04,$01,$00,$09,$00,$00,$ED,$01,$CE,$00,$03,$18     ; dur 4 dx 9 dy 0 quadro 792
    dc.b    $05,$01,$00,$08,$00,$00,$EE,$02,$CE,$00,$03,$17     ; dur 5 dx 8 dy 0 quadro 791
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 24B0A
script_24B14:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $05,$01,$00,$00,$00,$07,$F6,$0A,$C7,$F9,$03,$0B     ; dur 5 dx 0 dy 7 quadro 779
    dc.b    $04,$01,$00,$00,$00,$02,$F6,$0A,$CC,$FE,$03,$06     ; dur 4 dx 0 dy 2 quadro 774
    dc.b    $04,$01,$00,$01,$00,$03,$F5,$09,$CB,$FD,$03,$07     ; dur 4 dx 1 dy 3 quadro 775
    dc.b    $05,$01,$FF,$FE,$00,$06,$F8,$0C,$C8,$FA,$03,$08     ; dur 5 dx -2 dy 6 quadro 776
    dc.b    $04,$01,$00,$00,$00,$04,$F6,$0A,$CA,$FC,$03,$09     ; dur 4 dx 0 dy 4 quadro 777
    dc.b    $04,$01,$00,$01,$00,$05,$F5,$09,$C9,$FB,$03,$0A     ; dur 4 dx 1 dy 5 quadro 778
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 24B5E
script_24B68:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $04,$01,$00,$01,$00,$05,$F5,$09,$C9,$FB,$03,$0A     ; dur 4 dx 1 dy 5 quadro 778
    dc.b    $04,$01,$00,$00,$00,$04,$F6,$0A,$CA,$FC,$03,$09     ; dur 4 dx 0 dy 4 quadro 777
    dc.b    $05,$01,$FF,$FE,$00,$06,$F8,$0C,$C8,$FA,$03,$08     ; dur 5 dx -2 dy 6 quadro 776
    dc.b    $04,$01,$00,$01,$00,$03,$F5,$09,$CB,$FD,$03,$07     ; dur 4 dx 1 dy 3 quadro 775
    dc.b    $04,$01,$00,$00,$00,$02,$F6,$0A,$CC,$FE,$03,$06     ; dur 4 dx 0 dy 2 quadro 774
    dc.b    $05,$01,$00,$00,$00,$07,$F6,$0A,$C7,$F9,$03,$0B     ; dur 5 dx 0 dy 7 quadro 779
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 24BB2
script_24BBC:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $03,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$1D     ; dur 3 dx 0 dy 0 quadro 797
    dc.b    $03,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$1E     ; dur 3 dx 0 dy 0 quadro 798
    dc.b    $06,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$1F     ; dur 6 dx 0 dy 0 quadro 799
    dc.b    $03,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$20     ; dur 3 dx 0 dy 0 quadro 800
    dc.b    $03,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$21     ; dur 3 dx 0 dy 0 quadro 801
    dc.b    $06,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$22     ; dur 6 dx 0 dy 0 quadro 802
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 24C06
script_24C10:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $02,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$1D     ; dur 2 dx 0 dy 0 quadro 797
    dc.b    $02,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$1E     ; dur 2 dx 0 dy 0 quadro 798
    dc.b    $05,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$1F     ; dur 5 dx 0 dy 0 quadro 799
    dc.b    $02,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$20     ; dur 2 dx 0 dy 0 quadro 800
    dc.b    $02,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$21     ; dur 2 dx 0 dy 0 quadro 801
    dc.b    $05,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$22     ; dur 5 dx 0 dy 0 quadro 802
    dc.w    $FFFF,$0104,$0003,$0030,$C4E0               ; 24C5A
script_24C64:
* script de 12 bytes por passo, 8 passos
    dc.w    8
    dc.b    $0A,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$0C     ; dur 10 dx 4 dy 2 quadro 780
    dc.b    $04,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$0C     ; dur 4 dx 4 dy 2 quadro 780
    dc.b    $04,$01,$00,$11,$00,$02,$E5,$F9,$CC,$FE,$03,$0D     ; dur 4 dx 17 dy 2 quadro 781
    dc.b    $01,$01,$00,$01,$00,$02,$F5,$09,$CC,$FE,$03,$0E     ; dur 1 dx 1 dy 2 quadro 782
    dc.b    $03,$01,$00,$01,$00,$02,$F5,$09,$CC,$FE,$03,$0E     ; dur 3 dx 1 dy 2 quadro 782
    dc.b    $04,$01,$00,$01,$00,$02,$F5,$09,$CC,$FE,$03,$0E     ; dur 4 dx 1 dy 2 quadro 782
    dc.b    $04,$01,$00,$11,$00,$02,$E5,$F9,$CC,$FE,$03,$0D     ; dur 4 dx 17 dy 2 quadro 781
    dc.b    $02,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$0C     ; dur 2 dx 4 dy 2 quadro 780
    dc.w    $8000,$0000,$8000,$0000,$835A,$07D8,$835B,$1BEA; 24CC6
    dc.w    $835B,$1BEA,$8000,$0000,$8000,$0000,$8000,$0000; 24CD6
    dc.w    $0104,$0003,$002D,$C4E0                     ; 24CE6
script_24CEE:
* script de 12 bytes por passo, 7 passos
    dc.w    7
    dc.b    $1E,$01,$FF,$F7,$00,$02,$FF,$13,$CC,$FE,$03,$0F     ; dur 30 dx -9 dy 2 quadro 783
    dc.b    $04,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$0C     ; dur 4 dx 4 dy 2 quadro 780
    dc.b    $04,$01,$00,$11,$00,$02,$E5,$F9,$CC,$FE,$03,$0D     ; dur 4 dx 17 dy 2 quadro 781
    dc.b    $01,$01,$00,$01,$00,$02,$F5,$09,$CC,$FE,$03,$0E     ; dur 1 dx 1 dy 2 quadro 782
    dc.b    $03,$01,$00,$01,$00,$02,$F5,$09,$CC,$FE,$03,$0E     ; dur 3 dx 1 dy 2 quadro 782
    dc.b    $04,$01,$FF,$F7,$00,$02,$FF,$13,$CC,$FE,$03,$0F     ; dur 4 dx -9 dy 2 quadro 783
    dc.b    $02,$01,$FF,$F7,$00,$02,$FF,$13,$CC,$FE,$03,$0F     ; dur 2 dx -9 dy 2 quadro 783
    dc.w    $8000,$0000,$8000,$0000,$835A,$07D8,$835B,$1BEA; 24D44
    dc.w    $835B,$1BEA,$835C,$02E8,$8000,$0000,$0204,$0002; 24D54
    dc.w    $0033,$C4E0                                 ; 24D64
script_24D68:
* script de 12 bytes por passo, 9 passos
    dc.w    9
    dc.b    $1E,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$0C     ; dur 30 dx 4 dy 2 quadro 780
    dc.b    $04,$01,$00,$00,$00,$02,$F6,$0A,$CC,$FE,$03,$10     ; dur 4 dx 0 dy 2 quadro 784
    dc.b    $01,$01,$00,$15,$00,$02,$E1,$F5,$CC,$FE,$03,$11     ; dur 1 dx 21 dy 2 quadro 785
    dc.b    $03,$01,$00,$15,$00,$02,$E1,$F5,$CC,$FE,$03,$11     ; dur 3 dx 21 dy 2 quadro 785
    dc.b    $04,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$12     ; dur 4 dx 4 dy 2 quadro 786
    dc.b    $04,$01,$FF,$F4,$00,$02,$02,$16,$CC,$FE,$03,$13     ; dur 4 dx -12 dy 2 quadro 787
    dc.b    $04,$01,$FF,$F4,$00,$02,$02,$16,$CC,$FE,$03,$14     ; dur 4 dx -12 dy 2 quadro 788
    dc.b    $04,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$0C     ; dur 4 dx 4 dy 2 quadro 780
    dc.b    $02,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$0C     ; dur 2 dx 4 dy 2 quadro 780
    dc.w    $8000,$0000,$835D,$F2E1,$835E,$00EF,$835E,$00EF; 24DD6
    dc.w    $835F,$22E1,$8360,$FED8,$8361,$EBD6,$8362,$E8CB; 24DE6
    dc.w    $8000,$0000,$0304,$0003,$0026,$C4E0         ; 24DF6
script_24E02:
* script de 12 bytes por passo, 7 passos
    dc.w    7
    dc.b    $3C,$01,$FF,$FB,$00,$02,$FB,$0F,$CC,$FE,$03,$37     ; dur 60 dx -5 dy 2 quadro 823
    dc.b    $04,$01,$FF,$FB,$00,$02,$FB,$0F,$CC,$FE,$03,$37     ; dur 4 dx -5 dy 2 quadro 823
    dc.b    $02,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$38     ; dur 2 dx 4 dy 2 quadro 824
    dc.b    $01,$01,$00,$06,$00,$02,$F0,$04,$CC,$FE,$03,$39     ; dur 1 dx 6 dy 2 quadro 825
    dc.b    $07,$01,$00,$06,$00,$02,$F0,$04,$CC,$FE,$03,$39     ; dur 7 dx 6 dy 2 quadro 825
    dc.b    $04,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$38     ; dur 4 dx 4 dy 2 quadro 824
    dc.b    $04,$01,$FF,$FB,$00,$02,$FB,$0F,$CC,$FE,$03,$37     ; dur 4 dx -5 dy 2 quadro 823
    dc.w    $FFFF,$0404,$0002,$0026,$C4E0               ; 24E58
script_24E62:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $3C,$01,$FF,$FB,$00,$02,$FB,$0F,$CC,$FE,$03,$37     ; dur 60 dx -5 dy 2 quadro 823
    dc.b    $02,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$38     ; dur 2 dx 4 dy 2 quadro 824
    dc.b    $01,$01,$00,$06,$00,$02,$F0,$04,$CC,$FE,$03,$39     ; dur 1 dx 6 dy 2 quadro 825
    dc.b    $07,$01,$00,$06,$00,$02,$F0,$04,$CC,$FE,$03,$39     ; dur 7 dx 6 dy 2 quadro 825
    dc.b    $04,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$38     ; dur 4 dx 4 dy 2 quadro 824
    dc.b    $04,$01,$FF,$FB,$00,$02,$FB,$0F,$CC,$FE,$03,$37     ; dur 4 dx -5 dy 2 quadro 823
    dc.w    $FFFF,$0508,$0004,$0034,$C4F0               ; 24EAC
script_24EB6:
* script de 12 bytes por passo, 9 passos
    dc.w    9
    dc.b    $0A,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$0C     ; dur 10 dx 4 dy 2 quadro 780
    dc.b    $04,$01,$FF,$FC,$00,$02,$FA,$0E,$CC,$FE,$03,$24     ; dur 4 dx -4 dy 2 quadro 804
    dc.b    $04,$01,$00,$00,$00,$02,$F6,$0A,$CC,$FE,$03,$25     ; dur 4 dx 0 dy 2 quadro 805
    dc.b    $04,$01,$00,$0D,$00,$02,$E9,$FD,$CC,$FE,$03,$26     ; dur 4 dx 13 dy 2 quadro 806
    dc.b    $01,$01,$00,$11,$00,$02,$E5,$F9,$CC,$FE,$03,$27     ; dur 1 dx 17 dy 2 quadro 807
    dc.b    $03,$01,$00,$11,$00,$02,$E5,$F9,$CC,$FE,$03,$27     ; dur 3 dx 17 dy 2 quadro 807
    dc.b    $04,$01,$FF,$FF,$00,$02,$F7,$0B,$CC,$FE,$03,$28     ; dur 4 dx -1 dy 2 quadro 808
    dc.b    $04,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$0C     ; dur 4 dx 4 dy 2 quadro 780
    dc.b    $04,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$0C     ; dur 4 dx 4 dy 2 quadro 780
    dc.w    $8000,$0000,$8000,$0000,$8363,$F3EB,$8364,$FEF4; 24F24
    dc.w    $8365,$13EC,$8365,$13EC,$8366,$13C2,$8367,$EFC8; 24F34
    dc.w    $8000,$0000,$0508,$0004,$0028,$C4F0         ; 24F44
script_24F50:
* script de 12 bytes por passo, 8 passos
    dc.w    8
    dc.b    $0A,$01,$00,$08,$00,$00,$EE,$02,$CE,$00,$03,$17     ; dur 10 dx 8 dy 0 quadro 791
    dc.b    $04,$01,$00,$01,$FF,$FF,$F5,$09,$CF,$01,$03,$3A     ; dur 4 dx 1 dy -1 quadro 826
    dc.b    $04,$01,$00,$03,$FF,$FF,$F3,$07,$CF,$01,$03,$3B     ; dur 4 dx 3 dy -1 quadro 827
    dc.b    $04,$01,$00,$06,$FF,$FF,$F0,$04,$CF,$01,$03,$3C     ; dur 4 dx 6 dy -1 quadro 828
    dc.b    $01,$01,$00,$07,$FF,$FF,$EF,$03,$CF,$01,$03,$3D     ; dur 1 dx 7 dy -1 quadro 829
    dc.b    $0F,$01,$00,$07,$FF,$FF,$EF,$03,$CF,$01,$03,$3D     ; dur 15 dx 7 dy -1 quadro 829
    dc.b    $08,$01,$00,$06,$FF,$FF,$F0,$04,$CF,$01,$03,$3C     ; dur 8 dx 6 dy -1 quadro 828
    dc.b    $08,$01,$00,$03,$FF,$FF,$F3,$07,$CF,$01,$03,$3B     ; dur 8 dx 3 dy -1 quadro 827
    dc.w    $FFFF,$0510,$0006,$F820,$CEEC               ; 24FB2
script_24FBC:
* script de 12 bytes por passo, 11 passos
    dc.w    11
    dc.b    $0A,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$0C     ; dur 10 dx 4 dy 2 quadro 780
    dc.b    $04,$00,$FF,$FC,$00,$02,$FA,$0E,$CC,$FE,$03,$0C     ; dur 4 dx -4 dy 2 quadro 780
    dc.b    $04,$00,$00,$02,$00,$02,$F4,$08,$CC,$FE,$03,$43     ; dur 4 dx 2 dy 2 quadro 835
    dc.b    $04,$00,$00,$02,$00,$01,$F4,$08,$CD,$FF,$03,$44     ; dur 4 dx 2 dy 1 quadro 836
    dc.b    $04,$00,$00,$0E,$00,$01,$E8,$FC,$CD,$FF,$03,$45     ; dur 4 dx 14 dy 1 quadro 837
    dc.b    $04,$00,$00,$16,$00,$00,$E0,$F4,$CE,$00,$03,$46     ; dur 4 dx 22 dy 0 quadro 838
    dc.b    $01,$00,$00,$26,$00,$00,$D0,$E4,$CE,$00,$03,$47     ; dur 1 dx 38 dy 0 quadro 839
    dc.b    $05,$00,$00,$26,$00,$00,$D0,$E4,$CE,$00,$03,$47     ; dur 5 dx 38 dy 0 quadro 839
    dc.b    $08,$00,$00,$26,$00,$00,$D0,$E4,$CE,$00,$03,$47     ; dur 8 dx 38 dy 0 quadro 839
    dc.b    $08,$00,$00,$18,$FF,$FF,$DE,$F2,$CF,$01,$03,$48     ; dur 8 dx 24 dy -1 quadro 840
    dc.b    $08,$00,$00,$0E,$FF,$FF,$E8,$FC,$CF,$01,$03,$49     ; dur 8 dx 14 dy -1 quadro 841
    dc.w    $8000,$0000,$0000,$0000,$030C,$FA00,$0343,$FE00; 25042
    dc.w    $0344,$F500,$0345,$F4FF,$0346,$F000,$0346,$F000; 25052
    dc.w    $0000,$0000,$0000,$0000,$0000,$0000,$0508,$0000; 25062
    dc.w    $0010,$D0F0                                 ; 25072
script_25076:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $08,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$23     ; dur 8 dx 0 dy 0 quadro 803
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 25084
script_2508E:
* script de 12 bytes por passo, 5 passos
    dc.w    5
    dc.b    $08,$01,$00,$04,$00,$00,$F2,$06,$CE,$00,$03,$29     ; dur 8 dx 4 dy 0 quadro 809
    dc.b    $04,$01,$00,$04,$00,$00,$F2,$06,$CE,$00,$03,$2A     ; dur 4 dx 4 dy 0 quadro 810
    dc.b    $3C,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$2B     ; dur 60 dx 0 dy 0 quadro 811
    dc.b    $3C,$01,$00,$08,$00,$00,$EE,$02,$CE,$00,$03,$2C     ; dur 60 dx 8 dy 0 quadro 812
    dc.b    $08,$01,$00,$04,$00,$00,$F2,$06,$CE,$00,$03,$29     ; dur 8 dx 4 dy 0 quadro 809
    dc.w    $FFFF,$0508,$0004,$002C,$C8F8               ; 250CC
script_250D6:
* script de 12 bytes por passo, 7 passos
    dc.w    7
    dc.b    $08,$01,$00,$04,$00,$00,$F2,$06,$CE,$00,$03,$29     ; dur 8 dx 4 dy 0 quadro 809
    dc.b    $04,$01,$00,$04,$00,$00,$F2,$06,$CE,$00,$03,$2A     ; dur 4 dx 4 dy 0 quadro 810
    dc.b    $10,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$2B     ; dur 16 dx 0 dy 0 quadro 811
    dc.b    $04,$01,$00,$08,$00,$00,$EE,$02,$CE,$00,$03,$2C     ; dur 4 dx 8 dy 0 quadro 812
    dc.b    $04,$01,$00,$10,$00,$00,$E6,$FA,$CE,$00,$03,$2D     ; dur 4 dx 16 dy 0 quadro 813
    dc.b    $FF,$01,$00,$10,$00,$00,$E6,$FA,$CE,$00,$03,$2D     ; dur 255 dx 16 dy 0 quadro 813
    dc.b    $FF,$01,$00,$10,$00,$00,$E6,$FA,$CE,$00,$03,$2D     ; dur 255 dx 16 dy 0 quadro 813
    dc.w    $8000,$0000,$8000,$0000,$8000,$0000,$8315,$EFC3; 2512C
    dc.w    $8316,$08F2,$8000,$0000,$8000,$0000,$0510,$0005; 2513C
    dc.w    $0014,$F000                                 ; 2514C
script_25150:
* script de 12 bytes por passo, 7 passos
    dc.w    7
    dc.b    $08,$01,$00,$04,$00,$00,$F2,$06,$CE,$00,$03,$29     ; dur 8 dx 4 dy 0 quadro 809
    dc.b    $04,$01,$00,$04,$00,$00,$F2,$06,$CE,$00,$03,$2A     ; dur 4 dx 4 dy 0 quadro 810
    dc.b    $10,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$2B     ; dur 16 dx 0 dy 0 quadro 811
    dc.b    $04,$01,$00,$08,$00,$00,$EE,$02,$CE,$00,$03,$2C     ; dur 4 dx 8 dy 0 quadro 812
    dc.b    $04,$01,$00,$10,$00,$00,$E6,$FA,$CE,$00,$03,$2D     ; dur 4 dx 16 dy 0 quadro 813
    dc.b    $FF,$01,$00,$04,$00,$00,$F2,$06,$CE,$00,$03,$2E     ; dur 255 dx 4 dy 0 quadro 814
    dc.b    $FF,$01,$00,$04,$00,$00,$F2,$06,$CE,$00,$03,$2E     ; dur 255 dx 4 dy 0 quadro 814
    dc.w    $8000,$0000,$8000,$0000,$8000,$0000,$8315,$EFC3; 251A6
    dc.w    $8316,$08F2,$8000,$0000,$8000,$0000,$0000,$00FF; 251B6
    dc.w    $0000,$0000                                 ; 251C6
script_251CA:
* script de 12 bytes por passo, 2 passos
    dc.w    2
    dc.b    $3C,$01,$00,$04,$00,$00,$F2,$06,$CE,$00,$03,$31     ; dur 60 dx 4 dy 0 quadro 817
    dc.b    $10,$01,$FF,$F8,$00,$00,$FE,$12,$CE,$00,$03,$30     ; dur 16 dx -8 dy 0 quadro 816
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 251E4
script_251EE:
* script de 12 bytes por passo, 3 passos
    dc.w    3
    dc.b    $3C,$01,$00,$04,$00,$00,$F2,$06,$D8,$00,$03,$32     ; dur 60 dx 4 dy 0 quadro 818
    dc.b    $10,$01,$FF,$F8,$00,$00,$FE,$12,$CE,$00,$03,$30     ; dur 16 dx -8 dy 0 quadro 816
    dc.b    $06,$01,$00,$04,$00,$00,$F2,$06,$CE,$00,$03,$31     ; dur 6 dx 4 dy 0 quadro 817
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 25214
script_2521E:
* script de 12 bytes por passo, 2 passos
    dc.w    2
    dc.b    $3C,$01,$00,$04,$00,$00,$F2,$06,$D8,$00,$03,$32     ; dur 60 dx 4 dy 0 quadro 818
    dc.b    $10,$01,$00,$04,$00,$00,$F2,$06,$D8,$00,$03,$33     ; dur 16 dx 4 dy 0 quadro 819
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 25238
script_25242:
* script de 12 bytes por passo, 5 passos
    dc.w    5
    dc.b    $08,$01,$00,$00,$00,$0C,$F6,$0A,$C2,$F4,$03,$34     ; dur 8 dx 0 dy 12 quadro 820
    dc.b    $08,$01,$FF,$F8,$00,$00,$FE,$12,$CE,$00,$03,$30     ; dur 8 dx -8 dy 0 quadro 816
    dc.b    $10,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$53     ; dur 16 dx 0 dy 0 quadro 851
    dc.b    $FF,$01,$FF,$F6,$00,$00,$00,$14,$CE,$00,$03,$54     ; dur 255 dx -10 dy 0 quadro 852
    dc.b    $FF,$01,$FF,$F6,$00,$00,$00,$14,$CE,$00,$03,$54     ; dur 255 dx -10 dy 0 quadro 852
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 25280
script_2528A:
* script de 12 bytes por passo, 7 passos
    dc.w    7
    dc.b    $0C,$01,$FF,$DC,$00,$00,$1A,$2E,$D8,$00,$03,$32     ; dur 12 dx -36 dy 0 quadro 818
    dc.b    $0C,$00,$00,$00,$FF,$F0,$00,$00,$10,$10,$03,$4A     ; dur 12 dx 0 dy -16 quadro 842
    dc.b    $18,$00,$00,$0A,$FF,$EE,$F6,$F6,$12,$12,$03,$4B     ; dur 24 dx 10 dy -18 quadro 843
    dc.b    $08,$00,$FF,$FE,$FF,$F6,$02,$02,$0A,$0A,$03,$4C     ; dur 8 dx -2 dy -10 quadro 844
    dc.b    $01,$00,$FF,$E0,$FF,$D0,$20,$20,$30,$30,$03,$4D     ; dur 1 dx -32 dy -48 quadro 845
    dc.b    $FF,$00,$00,$0A,$00,$00,$F6,$F6,$00,$00,$03,$4D     ; dur 255 dx 10 dy 0 quadro 845
    dc.b    $FF,$00,$00,$0A,$00,$00,$F6,$F6,$00,$00,$03,$4D     ; dur 255 dx 10 dy 0 quadro 845
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 252E0
script_252EA:
* script de 12 bytes por passo, 3 passos
    dc.w    3
    dc.b    $10,$01,$00,$00,$00,$02,$00,$00,$FE,$FE,$03,$36     ; dur 16 dx 0 dy 2 quadro 822
    dc.b    $3C,$01,$FF,$E8,$00,$0C,$0E,$22,$C2,$F4,$03,$34     ; dur 60 dx -24 dy 12 quadro 820
    dc.b    $10,$01,$FF,$EF,$00,$06,$11,$11,$FA,$FA,$03,$35     ; dur 16 dx -17 dy 6 quadro 821
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 25310
script_2531A:
* script de 12 bytes por passo, 2 passos
    dc.w    2
    dc.b    $01,$01,$00,$00,$00,$0C,$F6,$0A,$C2,$F4,$03,$34     ; dur 1 dx 0 dy 12 quadro 820
    dc.b    $01,$01,$00,$00,$00,$0C,$F6,$0A,$C2,$F4,$03,$34     ; dur 1 dx 0 dy 12 quadro 820
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 25334
script_2533E:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $3C,$01,$00,$00,$00,$0C,$F6,$0A,$C2,$F4,$03,$34     ; dur 60 dx 0 dy 12 quadro 820
    dc.w    $FFFF,$4E71,$4E71                           ; 2534C

cria_objeto_25352:
    move.b  #$28,$70(a6)                                ; 25352 energia
    move.b  #$70,$b(a6)                                 ; 25358 paleta
    bsr.b   sub_253B6                                   ; 2535E
    jsr     sub_0C174.l                                 ; 25360
    moveq   #$75,d0                                     ; 25366
    jmp     cria_arma.l                                 ; 25368

cria_objeto_2536E:
    move.b  #$18,$70(a6)                                ; 2536E energia
    move.b  #$6f,$b(a6)                                 ; 25374 paleta
    bsr.b   sub_253B6                                   ; 2537A
    jsr     sub_0C174.l                                 ; 2537C
    moveq   #$75,d0                                     ; 25382
    jmp     cria_arma.l                                 ; 25384

cria_objeto_2538A:
    move.b  #$18,$70(a6)                                ; 2538A energia
    move.b  #$6f,$b(a6)                                 ; 25390 paleta
    bsr.b   sub_253B6                                   ; 25396
    lea.l   esqueleto_saindo_2(pc),a0                   ; 25398 esqueleto_saindo_2
    move.l  a0,$2(a6)                                   ; 2539C manipulador
    lea.l   script_261CC(pc),a0                         ; 253A0 script_261CC
    move.l  a0,$28(a6)                                  ; 253A4 script
    jsr     sub_0C174.l                                 ; 253A8
    moveq   #$75,d0                                     ; 253AE
    jmp     cria_arma.l                                 ; 253B0

sub_253B6:
    tst.w   $74(a6)                                     ; 253B6 parametro_de_aparicao
    bne.b   loc_253C2                                   ; 253BA
    move.w  #$1,$74(a6)                                 ; 253BC parametro_de_aparicao
loc_253C2:
    lea.l   esqueleto_2(pc),a0                          ; 253C2 esqueleto_2
    move.l  a0,$2(a6)                                   ; 253C6 manipulador
    lea.l   script_26220(pc),a0                         ; 253CA script_26220
    move.l  a0,$28(a6)                                  ; 253CE script
    move.w  #$f808,$52(a6)                              ; 253D2
    move.b  #$1,$24(a6)                                 ; 253D8 duracao_do_passo
    move.b  #$ff,$71(a6)                                ; 253DE
    move.b  #$3f,$73(a6)                                ; 253E4 golpes_que_da
    move.b  #$7f,$72(a6)                                ; 253EA golpes_que_recebe
    jmp     aloca_paleta.l                              ; 253F0

* Manipulador de objeto.
esqueleto_saindo_2:
    jsr     restaura_posicao.l                          ; 253F6 Volta a posicao base antes do deslocamento do script.
    move.b  #$ff,$79(a6)                                ; 253FC golpe_recebido
    tst.w   $74(a6)                                     ; 25402 parametro_de_aparicao
    beq.b   loc_25430                                   ; 25406
    cmpi.w  #$1000,$74(a6)                              ; 25408 parametro_de_aparicao
    bcs.b   loc_25420                                   ; 2540E
    move.w  $74(a6),d0                                  ; 25410 parametro_de_aparicao
    andi.w  #$f,d0                                      ; 25414
    cmp.w   $ed5a.w,d0                                  ; 25418 inimigos_vivos
    bcc.b   loc_25428                                   ; 2541C
    rts                                                 ; 2541E
loc_25420:
    subq.w  #$1,$74(a6)                                 ; 25420 parametro_de_aparicao
    beq.b   loc_25428                                   ; 25424
    rts                                                 ; 25426
loc_25428:
    clr.w   $74(a6)                                     ; 25428 parametro_de_aparicao
    bsr.w   sub_23B02                                   ; 2542C
loc_25430:
    tst.b   $23(a6)                                     ; 25430 passo_do_script
    bne.w   loc_26018                                   ; 25434
    cmpi.b  #$2,$24(a6)                                 ; 25438 duracao_do_passo
    bne.w   loc_26018                                   ; 2543E
    clr.b   $79(a6)                                     ; 25442 golpe_recebido
    lea.l   esqueleto_2(pc),a0                          ; 25446 esqueleto_2
    move.l  a0,$2(a6)                                   ; 2544A manipulador
    move.b  #$0,$22(a6)                                 ; 2544E estado
    lea.l   script_26220(pc),a0                         ; 25454 script_26220
    move.l  a0,$28(a6)                                  ; 25458 script
    clr.b   $23(a6)                                     ; 2545C passo_do_script
    move.b  #$1,$24(a6)                                 ; 25460 duracao_do_passo
    move.b  #$80,$c(a6)                                 ; 25466 direcao(b7)/costas(b4)

* Manipulador de objeto.
esqueleto_2:
    tst.b   $eccc.w                                     ; 2546C
    beq.b   loc_25488                                   ; 25470
    cmpi.b  #$e,$22(a6)                                 ; 25472 estado
    beq.b   loc_25488                                   ; 25478
    cmpi.b  #$f,$22(a6)                                 ; 2547A estado
    beq.b   loc_25488                                   ; 25480
    jmp     sub_0A83A.l                                 ; 25482
loc_25488:
    tst.b   $ec9f.w                                     ; 25488 magia_em_curso
    beq.b   loc_254AA                                   ; 2548C
    cmpi.b  #$e,$22(a6)                                 ; 2548E estado
    beq.b   loc_254A4                                   ; 25494
    cmpi.b  #$f,$22(a6)                                 ; 25496 estado
    beq.b   loc_254A4                                   ; 2549C
    jmp     sub_0A8A0.l                                 ; 2549E
loc_254A4:
    jmp     desenha_base_centro.l                       ; 254A4
loc_254AA:
    tst.b   $64(a6)                                     ; 254AA espera
    beq.b   loc_254CC                                   ; 254AE
    subq.b  #$1,$64(a6)                                 ; 254B0 espera
    move.b  $58(a6),d0                                  ; 254B4 colisao
    andi.b  #$c0,d0                                     ; 254B8
    bne.b   loc_254CC                                   ; 254BC
    cmpi.b  #$8,$64(a6)                                 ; 254BE espera
    bcs.b   loc_254CC                                   ; 254C4
    move.b  #$7,$64(a6)                                 ; 254C6 espera
loc_254CC:
    jsr     restaura_posicao.l                          ; 254CC Volta a posicao base antes do deslocamento do script.
    jsr     ia_sorteia_temperamento.l                   ; 254D2 A cada 128 quadros troca +$3D.
    bclr.b  #$7,$d(a6)                                  ; 254D8
    tst.b   $79(a6)                                     ; 254DE golpe_recebido
    beq.b   loc_254FA                                   ; 254E2
    lea.l   tabela_de_reacoes_esqueleto_2(pc),a0        ; 254E4 tabela_de_reacoes_esqueleto_2
    moveq   #$0,d0                                      ; 254E8
    move.b  $79(a6),d0                                  ; 254EA golpe_recebido
    subq.w  #$1,d0                                      ; 254EE
    add.w   d0,d0                                       ; 254F0
    add.w   d0,d0                                       ; 254F2
    movea.l (a0,d0.w),a0                                ; 254F4
    jsr     (a0)                                        ; 254F8
loc_254FA:
    btst.b  #$3,$0.w(a6)                                ; 254FA flags
    bne.b   loc_2552E                                   ; 25500
    cmpi.b  #$e,$22(a6)                                 ; 25502 estado
    beq.b   loc_2552E                                   ; 25508
    cmpi.b  #$f,$22(a6)                                 ; 2550A estado
    beq.b   loc_2552E                                   ; 25510
    cmpi.w  #$1500,$54(a6)                              ; 25512 altura_do_chao
    bcs.b   loc_2552E                                   ; 25518
    cmpi.w  #$1400,$18(a6)                              ; 2551A y
    bcs.b   loc_2552E                                   ; 25520
    moveq   #$2,d1                                      ; 25522
    jsr     ia_perde_registro.l                         ; 25524 Libera o registro e conta a derrota.
    bsr.w   sub_25F34                                   ; 2552A
loc_2552E:
    moveq   #$0,d6                                      ; 2552E
    moveq   #$0,d7                                      ; 25530
    movea.w $38(a6),a4                                  ; 25532 registro_de_ia
    lea.l   tabela_de_estados_esqueleto_2(pc),a0        ; 25536 tabela_de_estados_esqueleto_2
    moveq   #$0,d0                                      ; 2553A
    move.b  $22(a6),d0                                  ; 2553C estado
    add.w   d0,d0                                       ; 25540
    add.w   d0,d0                                       ; 25542
    movea.l (a0,d0.w),a0                                ; 25544
    jmp     (a0)                                        ; 25548
loc_2554A:
    move.b  #$0,$22(a6)                                 ; 2554A estado
    lea.l   script_26220(pc),a0                         ; 25550 script_26220
    move.l  a0,$28(a6)                                  ; 25554 script
    andi.b  #$1,$23(a6)                                 ; 25558 passo_do_script
    move.b  #$1,$24(a6)                                 ; 2555E duracao_do_passo
    moveq   #$0,d0                                      ; 25564
    move.w  d0,$40(a6)                                  ; 25566 vel_x
    move.w  d0,$44(a6)                                  ; 2556A alvo_vel_x
    move.w  d0,$46(a6)                                  ; 2556E vel_z
    move.w  d0,$4a(a6)                                  ; 25572 alvo_vel_z

esqueleto_2_estado_00_parado:
    tst.w   $74(a6)                                     ; 25576 parametro_de_aparicao
    beq.b   loc_255A2                                   ; 2557A
    cmpi.w  #$1000,$74(a6)                              ; 2557C parametro_de_aparicao
    bcs.b   loc_25596                                   ; 25582
    move.w  $74(a6),d0                                  ; 25584 parametro_de_aparicao
    andi.w  #$f,d0                                      ; 25588
    cmp.w   $ed5a.w,d0                                  ; 2558C inimigos_vivos
    bcc.b   loc_2559E                                   ; 25590
    bra.w   loc_26018                                   ; 25592
loc_25596:
    subq.w  #$1,$74(a6)                                 ; 25596 parametro_de_aparicao
    bra.w   loc_26018                                   ; 2559A
loc_2559E:
    clr.w   $74(a6)                                     ; 2559E parametro_de_aparicao
loc_255A2:
    bsr.w   esqueleto_2_estado_26_sem_uso               ; 255A2
    tst.w   d3                                          ; 255A6
    bpl.w   loc_25B96                                   ; 255A8
    tst.b   $1(a4)                                      ; 255AC
    beq.w   loc_26018                                   ; 255B0
loc_255B4:
    move.b  #$1,$22(a6)                                 ; 255B4 estado
    clr.b   $23(a6)                                     ; 255BA passo_do_script
    move.b  #$1,$24(a6)                                 ; 255BE duracao_do_passo
    move.w  #$1000,d0                                   ; 255C4
    move.w  d0,$42(a6)                                  ; 255C8 acel_x
    move.w  d0,$48(a6)                                  ; 255CC acel_z

esqueleto_2_estado_01_perseguindo:
    bsr.w   esqueleto_2_estado_26_sem_uso               ; 255D0
    tst.w   d3                                          ; 255D4
    bpl.w   loc_25B96                                   ; 255D6
    tst.b   $1(a4)                                      ; 255DA
    beq.w   loc_2554A                                   ; 255DE
    cmpi.b  #$1,$24(a6)                                 ; 255E2 duracao_do_passo
    beq.b   loc_25602                                   ; 255E8
    cmpi.b  #$5,$24(a6)                                 ; 255EA duracao_do_passo
    bcs.w   loc_26018                                   ; 255F0
    moveq   #$0,d0                                      ; 255F4
    move.w  d0,$44(a6)                                  ; 255F6 alvo_vel_x
    move.w  d0,$4a(a6)                                  ; 255FA alvo_vel_z
    bra.w   loc_26018                                   ; 255FE
loc_25602:
    move.b  $8(a6),d0                                   ; 25602 numero_do_slot
    lea.l   $c000.w,a5                                  ; 25606 objetos
    move.w  #$ffd8,d7                                   ; 2560A
    cmp.b   $ed5c.w,d0                                  ; 2560E vaga_p1_esquerda
    beq.w   loc_256C6                                   ; 25612
    move.w  #$28,d7                                     ; 25616
    cmp.b   $ed5d.w,d0                                  ; 2561A vaga_p1_direita
    beq.w   loc_256C6                                   ; 2561E
    lea.l   $c200.w,a5                                  ; 25622 objeto_jogador2
    move.w  #$ffd8,d7                                   ; 25626
    cmp.b   $ed5e.w,d0                                  ; 2562A vaga_p2_esquerda
    beq.w   loc_256C6                                   ; 2562E
    move.w  #$28,d7                                     ; 25632
    cmp.b   $ed5f.w,d0                                  ; 25636 vaga_p2_direita
    beq.w   loc_256C6                                   ; 2563A
    moveq   #$0,d7                                      ; 2563E
    move.w  #$2,d0                                      ; 25640
    move.w  #$6,d3                                      ; 25644
    lea.l   $ed5c.w,a0                                  ; 25648 vaga_p1_esquerda
    lea.l   $c200.w,a3                                  ; 2564C objeto_jogador2
    lea.l   $c000.w,a5                                  ; 25650 objetos
    cmpi.b  #$2,$1(a4)                                  ; 25654
    beq.b   loc_25670                                   ; 2565A
    move.w  #$6,d0                                      ; 2565C
    move.w  #$2,d3                                      ; 25660
    lea.l   $ed5e.w,a0                                  ; 25664 vaga_p2_esquerda
    lea.l   $c000.w,a3                                  ; 25668 objetos
    lea.l   $c200.w,a5                                  ; 2566C objeto_jogador2
loc_25670:
    tst.w   (a4,d0.w)                                   ; 25670
    bmi.b   loc_2567E                                   ; 25674
    tst.b   (a0)+                                       ; 25676
    beq.b   loc_256C6                                   ; 25678
    tst.b   (a0)+                                       ; 2567A
    beq.b   loc_256C6                                   ; 2567C
loc_2567E:
    movea.l a3,a5                                       ; 2567E
    move.w  $2c(a5),d1                                  ; 25680
    sub.w   $2c(a6),d1                                  ; 25684 x_base
    move.w  $30(a5),d2                                  ; 25688
    sub.w   $30(a6),d2                                  ; 2568C z_base
    move.l  (a4,d3.w),d0                                ; 25690
    lea.l   loc_260BA(pc),a1                            ; 25694
    moveq   #$0,d3                                      ; 25698
    move.b  $3d(a6),d3                                  ; 2569A temperamento
    add.w   d3,d3                                       ; 2569E
    add.b   $8(a6),d3                                   ; 256A0 numero_do_slot
    andi.w  #$e,d3                                      ; 256A4
    move.w  (a1,d3.w),d3                                ; 256A8
    sub.l   d0,d3                                       ; 256AC
    bcs.b   loc_25720                                   ; 256AE
    neg.w   d1                                          ; 256B0
    neg.w   d2                                          ; 256B2
    cmpi.w  #$200,d3                                    ; 256B4
    bcc.b   loc_25720                                   ; 256B8
    clr.w   $44(a6)                                     ; 256BA alvo_vel_x
    clr.w   $4a(a6)                                     ; 256BE alvo_vel_z
    bra.w   loc_257DC                                   ; 256C2
loc_256C6:
    move.w  $2c(a5),d1                                  ; 256C6
    add.w   d7,d1                                       ; 256CA
    sub.w   $2c(a6),d1                                  ; 256CC x_base
    move.w  $30(a5),d2                                  ; 256D0
    tst.w   d7                                          ; 256D4
    bne.b   loc_256DA                                   ; 256D6
    addq.w  #$1,d2                                      ; 256D8
loc_256DA:
    sub.w   $30(a6),d2                                  ; 256DA z_base
    move.w  d2,d3                                       ; 256DE
    bpl.b   loc_256E4                                   ; 256E0
    neg.w   d3                                          ; 256E2
loc_256E4:
    cmpi.w  #$3,d3                                      ; 256E4
    bcc.b   loc_25720                                   ; 256E8
    tst.w   d7                                          ; 256EA
    beq.b   loc_25720                                   ; 256EC
    bpl.b   loc_256F6                                   ; 256EE
    move.w  d1,d3                                       ; 256F0
    bmi.b   loc_25720                                   ; 256F2
    bra.b   loc_256FC                                   ; 256F4
loc_256F6:
    move.w  d1,d3                                       ; 256F6
    bpl.b   loc_25720                                   ; 256F8
    neg.w   d3                                          ; 256FA
loc_256FC:
    cmpi.w  #$50,d3                                     ; 256FC
    bcs.b   loc_25720                                   ; 25700
    tst.b   $64(a6)                                     ; 25702 espera
    bne.b   loc_25720                                   ; 25706
    move.w  $ed32.w,d4                                  ; 25708 camera_x
    addi.w  #$a0,d4                                     ; 2570C
    sub.w   $2c(a6),d4                                  ; 25710 x_base
    bpl.b   loc_25718                                   ; 25714
    neg.w   d4                                          ; 25716
loc_25718:
    cmpi.w  #$80,d4                                     ; 25718
    bcs.w   loc_258B8                                   ; 2571C
loc_25720:
    moveq   #$0,d6                                      ; 25720
    tst.w   d7                                          ; 25722
    bmi.b   loc_2572C                                   ; 25724
    bne.b   loc_25738                                   ; 25726
    tst.w   d1                                          ; 25728
    bpl.b   loc_25738                                   ; 2572A
loc_2572C:
    bsr.b   sub_2574A                                   ; 2572C
    tst.w   d0                                          ; 2572E
    bmi.w   loc_258A2                                   ; 25730
    bra.w   loc_257DC                                   ; 25734
loc_25738:
    neg.w   d1                                          ; 25738
    bsr.b   sub_2574A                                   ; 2573A
    tst.w   d0                                          ; 2573C
    bmi.w   loc_258A2                                   ; 2573E
    neg.w   $44(a6)                                     ; 25742 alvo_vel_x
    bra.w   loc_257DC                                   ; 25746

sub_2574A:
    tst.w   d1                                          ; 2574A
    bpl.b   sub_25794                                   ; 2574C
    tst.b   $64(a6)                                     ; 2574E espera
    beq.b   loc_2575E                                   ; 25752
    bsr.w   sub_25794                                   ; 25754
    neg.w   $44(a6)                                     ; 25758 alvo_vel_x
    rts                                                 ; 2575C
loc_2575E:
    neg.w   d1                                          ; 2575E
    cmpi.w  #$10,d1                                     ; 25760
    bcc.b   loc_25774                                   ; 25764
    tst.w   d7                                          ; 25766
    beq.b   loc_25774                                   ; 25768
    tst.w   d2                                          ; 2576A
    beq.b   sub_25794                                   ; 2576C
    bset.b  #$1,d6                                      ; 2576E
    bra.b   loc_25798                                   ; 25772
loc_25774:
    bset.b  #$1,d6                                      ; 25774
    move.w  d2,d3                                       ; 25778
    bpl.b   loc_2577E                                   ; 2577A
    neg.w   d3                                          ; 2577C
loc_2577E:
    tst.b   d7                                          ; 2577E
    beq.b   loc_25798                                   ; 25780
    cmpi.w  #$10,d3                                     ; 25782
    bcs.b   loc_25790                                   ; 25786
    cmpi.w  #$80,d1                                     ; 25788
    bcc.b   loc_257D8                                   ; 2578C
    bra.b   loc_257A8                                   ; 2578E
loc_25790:
    neg.w   d2                                          ; 25790
    bra.b   loc_2579C                                   ; 25792

sub_25794:
    bset.b  #$0,d6                                      ; 25794
loc_25798:
    tst.w   d2                                          ; 25798
    beq.b   loc_257A8                                   ; 2579A
loc_2579C:
    bpl.b   loc_257A4                                   ; 2579C
    bset.b  #$2,d6                                      ; 2579E
    bra.b   loc_257A8                                   ; 257A2
loc_257A4:
    bset.b  #$3,d6                                      ; 257A4
loc_257A8:
    lea.l   loc_198A4.l,a0                              ; 257A8
    andi.w  #$f,d6                                      ; 257AE
    add.w   d6,d6                                       ; 257B2
    add.w   d6,d6                                       ; 257B4
    adda.w  d6,a0                                       ; 257B6
    move.w  (a0)+,d0                                    ; 257B8
    move.w  (a0)+,d6                                    ; 257BA
    btst.b  #$3,$0.w(a6)                                ; 257BC flags
    bne.b   loc_257C8                                   ; 257C2
    add.w   d0,d0                                       ; 257C4
    add.w   d6,d6                                       ; 257C6
loc_257C8:
    lsl.w   #$2,d0                                      ; 257C8
    lsl.w   #$2,d6                                      ; 257CA
    move.w  d0,$44(a6)                                  ; 257CC alvo_vel_x
    move.w  d6,$4a(a6)                                  ; 257D0 alvo_vel_z
    moveq   #$0,d0                                      ; 257D4
    rts                                                 ; 257D6
loc_257D8:
    moveq   #-$1,d0                                     ; 257D8
    rts                                                 ; 257DA
loc_257DC:
    move.b  $58(a6),d0                                  ; 257DC colisao
    andi.w  #$c0,d0                                     ; 257E0
    beq.b   loc_25800                                   ; 257E4
    move.w  $40(a6),d1                                  ; 257E6 vel_x
    btst.b  #$6,d0                                      ; 257EA
    bne.b   loc_257F2                                   ; 257EE
    neg.w   d1                                          ; 257F0
loc_257F2:
    tst.w   d1                                          ; 257F2
    bmi.b   loc_25800                                   ; 257F4
    cmpi.w  #$41,$66(a6)                                ; 257F6 altura_do_degrau
    bcs.w   loc_259FE                                   ; 257FC
loc_25800:
    moveq   #$0,d1                                      ; 25800
    move.w  $2c(a5),d0                                  ; 25802
    sub.w   $2c(a6),d0                                  ; 25806 x_base
    beq.b   loc_2582E                                   ; 2580A
    tst.w   d0                                          ; 2580C
    bpl.b   loc_25820                                   ; 2580E
    bset.b  #$7,$c(a6)                                  ; 25810 direcao(b7)/costas(b4)
    tst.w   $44(a6)                                     ; 25816 alvo_vel_x
    bmi.b   loc_2582E                                   ; 2581A
    moveq   #$1,d1                                      ; 2581C
    bra.b   loc_2582E                                   ; 2581E
loc_25820:
    bclr.b  #$7,$c(a6)                                  ; 25820 direcao(b7)/costas(b4)
    tst.w   $44(a6)                                     ; 25826 alvo_vel_x
    bpl.b   loc_2582E                                   ; 2582A
    moveq   #$1,d1                                      ; 2582C
loc_2582E:
    bset.b  #$4,$c(a6)                                  ; 2582E direcao(b7)/costas(b4)
    move.w  $30(a5),d0                                  ; 25834
    addq.w  #$4,d0                                      ; 25838
    sub.w   $30(a6),d0                                  ; 2583A z_base
    bpl.b   loc_25846                                   ; 2583E
    bclr.b  #$4,$c(a6)                                  ; 25840 direcao(b7)/costas(b4)
loc_25846:
    btst.b  #$4,$c(a6)                                  ; 25846 direcao(b7)/costas(b4)
    beq.b   loc_25862                                   ; 2584C
    lea.l   script_26238(pc),a0                         ; 2584E script_26238
    tst.w   $4a(a6)                                     ; 25852 alvo_vel_z
    bmi.b   loc_2585C                                   ; 25856
    tst.w   d1                                          ; 25858
    beq.b   loc_25874                                   ; 2585A
loc_2585C:
    lea.l   script_2628C(pc),a0                         ; 2585C script_2628C
    bra.b   loc_25874                                   ; 25860
loc_25862:
    lea.l   script_262E0(pc),a0                         ; 25862 script_262E0
    tst.w   $4a(a6)                                     ; 25866 alvo_vel_z
    bpl.b   loc_25870                                   ; 2586A
    tst.w   d1                                          ; 2586C
    beq.b   loc_25874                                   ; 2586E
loc_25870:
    lea.l   script_26334(pc),a0                         ; 25870 script_26334
loc_25874:
    cmp.b   $25(a6),d1                                  ; 25874
    beq.b   loc_25882                                   ; 25878
    neg.b   $23(a6)                                     ; 2587A passo_do_script
    addq.b  #$5,$23(a6)                                 ; 2587E passo_do_script
loc_25882:
    move.b  d1,$25(a6)                                  ; 25882
    move.l  a0,$28(a6)                                  ; 25886 script
    tst.w   $44(a6)                                     ; 2588A alvo_vel_x
    bne.w   loc_26018                                   ; 2588E
    tst.w   $4a(a6)                                     ; 25892 alvo_vel_z
    bne.w   loc_26018                                   ; 25896
    addq.b  #$1,$24(a6)                                 ; 2589A duracao_do_passo
    bra.w   loc_26018                                   ; 2589E
loc_258A2:
    clr.b   $3c(a6)                                     ; 258A2
    move.w  #$40,d0                                     ; 258A6
    neg.w   d7                                          ; 258AA
    move.w  #$c00,$44(a6)                               ; 258AC alvo_vel_x
    lea.l   script_26388(pc),a0                         ; 258B2 script_26388
    bra.b   loc_258CC                                   ; 258B6
loc_258B8:
    move.b  #$1,$3c(a6)                                 ; 258B8
    move.w  #$ffa0,d0                                   ; 258BE
    move.w  #$c00,$44(a6)                               ; 258C2 alvo_vel_x
    lea.l   script_263DC(pc),a0                         ; 258C8 script_263DC
loc_258CC:
    move.l  a0,$28(a6)                                  ; 258CC script
    bclr.b  #$7,$c(a6)                                  ; 258D0 direcao(b7)/costas(b4)
    move.w  #$1000,$42(a6)                              ; 258D6 acel_x
    tst.w   d7                                          ; 258DC
    bmi.b   loc_258EC                                   ; 258DE
    bset.b  #$7,$c(a6)                                  ; 258E0 direcao(b7)/costas(b4)
    neg.w   $44(a6)                                     ; 258E6 alvo_vel_x
    neg.w   d0                                          ; 258EA
loc_258EC:
    add.w   $2c(a5),d0                                  ; 258EC
    move.w  d0,$3a(a6)                                  ; 258F0
    move.w  $44(a6),$26(a6)                             ; 258F4 alvo_vel_x; temporizador
    move.b  #$2,$22(a6)                                 ; 258FA estado
    moveq   #$0,d0                                      ; 25900
    move.w  d0,$46(a6)                                  ; 25902 vel_z
    move.w  d0,$4a(a6)                                  ; 25906 alvo_vel_z
    move.b  d0,$23(a6)                                  ; 2590A passo_do_script
    move.b  #$1,$24(a6)                                 ; 2590E duracao_do_passo

esqueleto_2_estado_02_investida:
    move.w  $3a(a6),d0                                  ; 25914
    sub.w   $2c(a6),d0                                  ; 25918 x_base
    tst.w   $26(a6)                                     ; 2591C temporizador
    bmi.b   loc_25928                                   ; 25920
    tst.w   d0                                          ; 25922
    bpl.b   loc_2592C                                   ; 25924
    bra.b   loc_2595E                                   ; 25926
loc_25928:
    tst.w   d0                                          ; 25928
    bpl.b   loc_2595E                                   ; 2592A
loc_2592C:
    clr.w   $44(a6)                                     ; 2592C alvo_vel_x
    cmpi.b  #$1,$24(a6)                                 ; 25930 duracao_do_passo
    bne.b   loc_2593E                                   ; 25936
    move.w  $26(a6),$44(a6)                             ; 25938 temporizador; alvo_vel_x
loc_2593E:
    move.b  $58(a6),d0                                  ; 2593E colisao
    andi.w  #$c0,d0                                     ; 25942
    beq.w   loc_26018                                   ; 25946
    cmpi.w  #$41,$66(a6)                                ; 2594A altura_do_degrau
    bcs.w   loc_259FE                                   ; 25950
    move.b  #$1e,$64(a6)                                ; 25954 espera
    bra.w   loc_255B4                                   ; 2595A
loc_2595E:
    tst.b   $3c(a6)                                     ; 2595E
    bne.b   loc_25968                                   ; 25962
    bra.w   loc_255B4                                   ; 25964
loc_25968:
    btst.b  #$2,$ec2b.w                                 ; 25968 contador_de_quadros_baixo
    bne.w   loc_259F2                                   ; 2596E
    move.b  #$3,$22(a6)                                 ; 25972 estado
    move.w  #$fd00,$4c(a6)                              ; 25978 vel_y
    clr.b   $23(a6)                                     ; 2597E passo_do_script
    move.b  #$1,$24(a6)                                 ; 25982 duracao_do_passo
    lea.l   script_26842(pc),a0                         ; 25988 script_26842
    move.l  a0,$28(a6)                                  ; 2598C script
    bclr.b  #$4,$58(a6)                                 ; 25990 colisao
    clr.b   $25(a6)                                     ; 25996
    move.w  #$400,$44(a6)                               ; 2599A alvo_vel_x
    btst.b  #$7,$c(a6)                                  ; 259A0 direcao(b7)/costas(b4)
    beq.b   esqueleto_2_estado_03_salto_da_investida    ; 259A6
    neg.w   $44(a6)                                     ; 259A8 alvo_vel_x

esqueleto_2_estado_03_salto_da_investida:
    btst.b  #$4,$58(a6)                                 ; 259AC colisao
    bne.b   loc_259DC                                   ; 259B2
    tst.b   $25(a6)                                     ; 259B4
    bne.b   loc_259D4                                   ; 259B8
    move.b  $58(a6),d0                                  ; 259BA colisao
    andi.w  #$c0,d0                                     ; 259BE
    bne.b   loc_259D4                                   ; 259C2
    moveq   #$1,d5                                      ; 259C4
    move.l  a5,-(a7)                                    ; 259C6
    moveq   #$0,d0                                      ; 259C8
    movea.l (a7)+,a5                                    ; 259CA
    tst.b   d0                                          ; 259CC
    beq.w   loc_26018                                   ; 259CE
    bra.b   loc_259DC                                   ; 259D2
loc_259D4:
    clr.w   $40(a6)                                     ; 259D4 vel_x
    clr.w   $44(a6)                                     ; 259D8 alvo_vel_x
loc_259DC:
    move.b  #$80,d6                                     ; 259DC
    moveq   #$0,d7                                      ; 259E0
    tst.w   $44(a6)                                     ; 259E2 alvo_vel_x
    bmi.w   loc_255B4                                   ; 259E6
    move.b  #$40,d6                                     ; 259EA
    bra.w   loc_255B4                                   ; 259EE
loc_259F2:
    move.b  #$5,$22(a6)                                 ; 259F2 estado
    lea.l   script_2691C(pc),a0                         ; 259F8 script_2691C
    bra.b   loc_25A08                                   ; 259FC
loc_259FE:
    move.b  #$4,$22(a6)                                 ; 259FE estado
    lea.l   script_2685A(pc),a0                         ; 25A04 script_2685A
loc_25A08:
    move.l  a0,$28(a6)                                  ; 25A08 script
    move.b  #$7,$24(a6)                                 ; 25A0C duracao_do_passo
    moveq   #$0,d0                                      ; 25A12
    move.b  d0,$23(a6)                                  ; 25A14 passo_do_script
    move.w  d0,$40(a6)                                  ; 25A18 vel_x
    move.w  d0,$42(a6)                                  ; 25A1C acel_x
    move.w  d0,$44(a6)                                  ; 25A20 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 25A24 vel_z
    move.w  d0,$4a(a6)                                  ; 25A28 alvo_vel_z
    move.w  #$10,$42(a6)                                ; 25A2C acel_x
    bclr.b  #$4,$58(a6)                                 ; 25A32 colisao

esqueleto_2_estado_04_salto_de_degrau:
    cmpi.b  #$1,$23(a6)                                 ; 25A38 passo_do_script
    bcs.w   loc_26018                                   ; 25A3E
    bne.b   loc_25A8E                                   ; 25A42
    cmpi.b  #$1,$24(a6)                                 ; 25A44 duracao_do_passo
    bne.w   loc_26018                                   ; 25A4A
    move.w  #$fa00,d0                                   ; 25A4E
    cmpi.b  #$4,$22(a6)                                 ; 25A52 estado
    beq.b   loc_25A84                                   ; 25A58
    move.w  #$f800,$4c(a6)                              ; 25A5A vel_y
    bclr.b  #$4,$58(a6)                                 ; 25A60 colisao
    move.b  #$19,$22(a6)                                ; 25A66 estado
    move.w  #$fe00,$44(a6)                              ; 25A6C alvo_vel_x
    btst.b  #$7,$c(a6)                                  ; 25A72 direcao(b7)/costas(b4)
    bne.w   loc_26018                                   ; 25A78
    neg.w   $44(a6)                                     ; 25A7C alvo_vel_x
    bra.w   loc_26018                                   ; 25A80
loc_25A84:
    move.w  d0,$4c(a6)                                  ; 25A84 vel_y
    bclr.b  #$4,$58(a6)                                 ; 25A88 colisao
loc_25A8E:
    btst.b  #$4,$58(a6)                                 ; 25A8E colisao
    bne.b   loc_25AC4                                   ; 25A94
    move.b  #$ff,$24(a6)                                ; 25A96 duracao_do_passo
    move.b  #$2,$23(a6)                                 ; 25A9C passo_do_script
    tst.b   $4c(a6)                                     ; 25AA2 vel_y
    bmi.b   loc_25AAE                                   ; 25AA6
    move.b  #$3,$23(a6)                                 ; 25AA8 passo_do_script
loc_25AAE:
    move.w  #$ff00,d1                                   ; 25AAE
    btst.b  #$7,$c(a6)                                  ; 25AB2 direcao(b7)/costas(b4)
    bne.b   loc_25ABC                                   ; 25AB8
    neg.w   d1                                          ; 25ABA
loc_25ABC:
    move.w  d1,$44(a6)                                  ; 25ABC alvo_vel_x
    bra.w   loc_26018                                   ; 25AC0
loc_25AC4:
    cmpi.b  #$4,$23(a6)                                 ; 25AC4 passo_do_script
    beq.b   loc_25AF4                                   ; 25ACA
    move.b  #$4,$22(a6)                                 ; 25ACC estado
    lea.l   script_2685A(pc),a0                         ; 25AD2 script_2685A
    move.l  a0,$28(a6)                                  ; 25AD6 script
    move.b  #$4,$23(a6)                                 ; 25ADA passo_do_script
    move.b  #$7,$24(a6)                                 ; 25AE0 duracao_do_passo
    moveq   #$0,d0                                      ; 25AE6
    move.w  d0,$40(a6)                                  ; 25AE8 vel_x
    move.w  d0,$42(a6)                                  ; 25AEC acel_x
    move.w  d0,$44(a6)                                  ; 25AF0 alvo_vel_x
loc_25AF4:
    cmpi.b  #$1,$24(a6)                                 ; 25AF4 duracao_do_passo
    beq.w   loc_2554A                                   ; 25AFA
    bra.w   loc_26018                                   ; 25AFE
loc_25B02:
    move.b  #$19,$22(a6)                                ; 25B02 estado
    lea.l   script_268A2(pc),a0                         ; 25B08 script_268A2
    move.l  a0,$28(a6)                                  ; 25B0C script
    move.b  #$1,$24(a6)                                 ; 25B10 duracao_do_passo
    moveq   #$0,d0                                      ; 25B16
    move.b  d0,$23(a6)                                  ; 25B18 passo_do_script
    move.w  d0,$40(a6)                                  ; 25B1C vel_x
    move.w  d0,$42(a6)                                  ; 25B20 acel_x
    move.w  d0,$44(a6)                                  ; 25B24 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 25B28 vel_z
    move.w  d0,$48(a6)                                  ; 25B2C acel_z
    move.w  d0,$4a(a6)                                  ; 25B30 alvo_vel_z

esqueleto_2_estado_25_pulo_contra_montado:
    cmpi.b  #$1,$23(a6)                                 ; 25B34 passo_do_script
    bcs.w   loc_26018                                   ; 25B3A
    bne.b   loc_25B56                                   ; 25B3E
    cmpi.b  #$1,$24(a6)                                 ; 25B40 duracao_do_passo
    bne.w   loc_26018                                   ; 25B46
    move.w  #$fc00,$4c(a6)                              ; 25B4A vel_y
    bclr.b  #$4,$58(a6)                                 ; 25B50 colisao
loc_25B56:
    btst.b  #$4,$58(a6)                                 ; 25B56 colisao
    bne.w   loc_2554A                                   ; 25B5C
    bra.w   loc_26018                                   ; 25B60

esqueleto_2_estado_26_sem_uso:
    move.w  $ec2a.w,d0                                  ; 25B64 contador_de_quadros
    andi.w  #$3,d0                                      ; 25B68
    move.b  $f(a6),d1                                   ; 25B6C fase_de_decisao
    andi.w  #$3,d1                                      ; 25B70
    cmp.b   d0,d1                                       ; 25B74
    beq.b   loc_25B7C                                   ; 25B76
    moveq   #-$1,d3                                     ; 25B78
    rts                                                 ; 25B7A
loc_25B7C:
    jsr     sub_0AC94.l                                 ; 25B7C
    tst.w   d3                                          ; 25B82
    bmi.b   loc_25B8C                                   ; 25B84
    move.w  #$10,d3                                     ; 25B86
    rts                                                 ; 25B8A
loc_25B8C:
    lea.l   tabela_de_alcance_dos_golpes_esqueleto_2(pc),a1; 25B8C tabela_de_alcance_dos_golpes_esqueleto_2
    jmp     ia_escolhe_ataque.l                         ; 25B90
loc_25B96:
    cmpi.w  #$10,d3                                     ; 25B96
    beq.w   loc_25C10                                   ; 25B9A
    lea.l   tabela_de_golpes_esqueleto_2(pc),a0         ; 25B9E tabela_de_golpes_esqueleto_2
    add.w   d3,d3                                       ; 25BA2
    add.w   d3,d3                                       ; 25BA4
    movea.l (a0,d3.w),a0                                ; 25BA6
    jmp     (a0)                                        ; 25BAA

esqueleto_2_golpe_0:
    cmpi.b  #$11,$22(a6)                                ; 25BAC estado
    beq.b   esqueleto_2_golpe_1                         ; 25BB2
    btst.b  #$2,$ec2b.w                                 ; 25BB4 contador_de_quadros_baixo
    beq.b   loc_25BC8                                   ; 25BBA
    btst.b  #$3,$ec2b.w                                 ; 25BBC contador_de_quadros_baixo
    bne.w   loc_25B02                                   ; 25BC2
    bra.b   esqueleto_2_golpe_4                         ; 25BC6
loc_25BC8:
    move.b  #$10,$22(a6)                                ; 25BC8 estado
    lea.l   script_26430(pc),a0                         ; 25BCE script_26430
    bra.b   loc_25C3A                                   ; 25BD2

esqueleto_2_golpe_1:
    move.b  #$12,$22(a6)                                ; 25BD4 estado
    lea.l   script_26534(pc),a0                         ; 25BDA script_26534
    bra.b   loc_25C3A                                   ; 25BDE

esqueleto_2_golpe_2:
    move.b  #$13,$22(a6)                                ; 25BE0 estado
    lea.l   script_265CE(pc),a0                         ; 25BE6 script_265CE
    bra.b   loc_25C3A                                   ; 25BEA

esqueleto_2_golpe_3:
    move.b  #$14,$22(a6)                                ; 25BEC estado
    lea.l   script_2662E(pc),a0                         ; 25BF2 script_2662E
    bra.b   loc_25C3A                                   ; 25BF6

esqueleto_2_golpe_4:
    move.b  #$15,$22(a6)                                ; 25BF8 estado
    lea.l   script_26682(pc),a0                         ; 25BFE script_26682
    bra.b   loc_25C3A                                   ; 25C02

esqueleto_2_golpe_5:
    move.b  #$16,$22(a6)                                ; 25C04 estado
    lea.l   script_2671C(pc),a0                         ; 25C0A script_2671C
    bra.b   loc_25C3A                                   ; 25C0E
loc_25C10:
    move.w  a6,-(a7)                                    ; 25C10
    lea.l   $80(a6),a6                                  ; 25C12 objeto_acoplado
    move.b  #$71,$b(a6)                                 ; 25C16 paleta
    jsr     libera_paleta.l                             ; 25C1C Libera a linha de paleta do objeto.
    jsr     aloca_paleta.l                              ; 25C22 Procura ou carrega a paleta +$0B numa das linhas do hardware.
    movea.w (a7)+,a6                                    ; 25C28
    move.b  #$18,$22(a6)                                ; 25C2A estado
    bchg.b  #$7,$c(a6)                                  ; 25C30 direcao(b7)/costas(b4)
    lea.l   script_26788(pc),a0                         ; 25C36 script_26788
loc_25C3A:
    move.l  a0,$28(a6)                                  ; 25C3A script
    move.b  #$1,$24(a6)                                 ; 25C3E duracao_do_passo
    moveq   #$0,d0                                      ; 25C44
    move.b  d0,$23(a6)                                  ; 25C46 passo_do_script
    move.w  d0,$40(a6)                                  ; 25C4A vel_x
    move.w  d0,$42(a6)                                  ; 25C4E acel_x
    move.w  d0,$44(a6)                                  ; 25C52 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 25C56 vel_z
    move.w  d0,$48(a6)                                  ; 25C5A acel_z
    move.w  d0,$4a(a6)                                  ; 25C5E alvo_vel_z
    move.b  #$98,$3e(a6)                                ; 25C62 som_do_golpe

esqueleto_2_estado_16_ataque_1:
    tst.b   $23(a6)                                     ; 25C68 passo_do_script
    bne.w   loc_26018                                   ; 25C6C
    cmpi.b  #$2,$24(a6)                                 ; 25C70 duracao_do_passo
    bcs.w   loc_26018                                   ; 25C76
    beq.w   loc_2554A                                   ; 25C7A
    bsr.w   esqueleto_2_estado_26_sem_uso               ; 25C7E
    tst.w   d3                                          ; 25C82
    bpl.w   loc_25B96                                   ; 25C84
    bra.w   loc_26018                                   ; 25C88

esqueleto_2_estado_24_ataque_giratorio:
    bset.b  #$7,$d(a6)                                  ; 25C8C
    tst.b   $23(a6)                                     ; 25C92 passo_do_script
    bne.b   loc_25CB4                                   ; 25C96
    cmpi.b  #$2,$24(a6)                                 ; 25C98 duracao_do_passo
    bcs.w   loc_26018                                   ; 25C9E
    beq.w   loc_2554A                                   ; 25CA2
    bsr.w   esqueleto_2_estado_26_sem_uso               ; 25CA6
    tst.w   d3                                          ; 25CAA
    bpl.w   loc_25B96                                   ; 25CAC
    bra.w   loc_26018                                   ; 25CB0
loc_25CB4:
    cmpi.b  #$a,$23(a6)                                 ; 25CB4 passo_do_script
    bne.w   loc_26018                                   ; 25CBA
    cmpi.b  #$2,$24(a6)                                 ; 25CBE duracao_do_passo
    bcc.w   loc_26018                                   ; 25CC4
    move.w  a6,-(a7)                                    ; 25CC8
    lea.l   $80(a6),a6                                  ; 25CCA objeto_acoplado
    move.b  #$75,$b(a6)                                 ; 25CCE paleta
    jsr     libera_paleta.l                             ; 25CD4 Libera a linha de paleta do objeto.
    jsr     aloca_paleta.l                              ; 25CDA Procura ou carrega a paleta +$0B numa das linhas do hardware.
    movea.w (a7)+,a6                                    ; 25CE0
    bra.w   loc_26018                                   ; 25CE2

esqueleto_2_reacao_00:
    cmpi.b  #$2,$7b(a6)                                 ; 25CE6 vulnerabilidade
    bcc.w   esqueleto_2_reacao_04                       ; 25CEC
    tst.b   $70(a6)                                     ; 25CF0 energia
    beq.w   esqueleto_2_reacao_04                       ; 25CF4
    moveq   #-$5a,d0                                    ; 25CF8
    tst.b   $7b(a6)                                     ; 25CFA vulnerabilidade
    bne.b   esqueleto_2_reacao_01                       ; 25CFE
    move.b  #$6,$22(a6)                                 ; 25D00 estado
    lea.l   script_26996(pc),a0                         ; 25D06 script_26996
    bra.b   loc_25D3A                                   ; 25D0A

esqueleto_2_reacao_01:
    moveq   #-$5a,d0                                    ; 25D0C
    move.b  #$2,$79(a6)                                 ; 25D0E golpe_recebido
    move.b  #$7,$22(a6)                                 ; 25D14 estado
    lea.l   script_269BA(pc),a0                         ; 25D1A script_269BA
    bra.b   loc_25D3A                                   ; 25D1E

esqueleto_2_reacao_02:
    moveq   #-$6c,d0                                    ; 25D20
    move.b  #$8,$22(a6)                                 ; 25D22 estado
    lea.l   script_269EA(pc),a0                         ; 25D28 script_269EA
    bra.b   loc_25D3A                                   ; 25D2C

esqueleto_2_reacao_03:
    moveq   #-$6c,d0                                    ; 25D2E
    move.b  #$9,$22(a6)                                 ; 25D30 estado
    lea.l   script_269EA(pc),a0                         ; 25D36 script_269EA
loc_25D3A:
    move.b  $79(a6),$7b(a6)                             ; 25D3A golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                     ; 25D40 golpe_recebido
    move.l  a0,$28(a6)                                  ; 25D44 script
    jsr     toca_som.l                                  ; 25D48 Poe o comando D0 na fila $EC40.
    clr.b   $23(a6)                                     ; 25D4E passo_do_script
    move.b  #$1,$24(a6)                                 ; 25D52 duracao_do_passo
    moveq   #$0,d0                                      ; 25D58
    move.w  d0,$40(a6)                                  ; 25D5A vel_x
    move.w  d0,$44(a6)                                  ; 25D5E alvo_vel_x
    move.w  d0,$46(a6)                                  ; 25D62 vel_z
    move.w  d0,$4a(a6)                                  ; 25D66 alvo_vel_z
    move.b  $7a(a6),d0                                  ; 25D6A
    jmp     desconta_energia.l                          ; 25D6E

esqueleto_2_estado_06_atingido_1:
    tst.b   $23(a6)                                     ; 25D74 passo_do_script
    bne.w   loc_26018                                   ; 25D78
    cmpi.b  #$2,$24(a6)                                 ; 25D7C duracao_do_passo
    bne.w   loc_26018                                   ; 25D82
    clr.b   $7b(a6)                                     ; 25D86 vulnerabilidade
    bra.w   loc_2554A                                   ; 25D8A

esqueleto_2_reacao_04:
    move.b  #$ff,$79(a6)                                ; 25D8E golpe_recebido
    move.b  #$a,$22(a6)                                 ; 25D94 estado
    lea.l   script_26A0E(pc),a0                         ; 25D9A script_26A0E
    bra.b   loc_25DB0                                   ; 25D9E
    move.b  #$ff,$79(a6)                                ; 25DA0 golpe_recebido
    move.b  #$b,$22(a6)                                 ; 25DA6 estado
    lea.l   script_26A0E(pc),a0                         ; 25DAC script_26A0E
loc_25DB0:
    move.b  $79(a6),$7b(a6)                             ; 25DB0 golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                     ; 25DB6 golpe_recebido
    move.l  a0,$28(a6)                                  ; 25DBA script
    clr.b   $23(a6)                                     ; 25DBE passo_do_script
    move.b  #$1,$24(a6)                                 ; 25DC2 duracao_do_passo
    moveq   #$0,d0                                      ; 25DC8
    move.w  d0,$46(a6)                                  ; 25DCA vel_z
    move.w  d0,$4a(a6)                                  ; 25DCE alvo_vel_z
    move.w  #$fd00,d1                                   ; 25DD2
    btst.b  #$7,$c(a6)                                  ; 25DD6 direcao(b7)/costas(b4)
    beq.b   loc_25DE0                                   ; 25DDC
    neg.w   d1                                          ; 25DDE
loc_25DE0:
    move.w  #$fc00,$4c(a6)                              ; 25DE0 vel_y
    move.w  d1,$40(a6)                                  ; 25DE6 vel_x
    move.w  d1,$44(a6)                                  ; 25DEA alvo_vel_x
    bclr.b  #$4,$58(a6)                                 ; 25DEE colisao
    move.b  $7a(a6),d0                                  ; 25DF4
    jsr     desconta_energia.l                          ; 25DF8 Desconta D0 da energia +$70.
    moveq   #-$5a,d0                                    ; 25DFE
    jsr     toca_som.l                                  ; 25E00 Poe o comando D0 na fila $EC40.
    tst.b   $70(a6)                                     ; 25E06 energia
    bne.b   loc_25E16                                   ; 25E0A
    moveq   #$1,d1                                      ; 25E0C
    jsr     sub_195E2.l                                 ; 25E0E
    moveq   #$4a,d0                                     ; 25E14
loc_25E16:
    jmp     toca_som.l                                  ; 25E16

esqueleto_2_estado_10_derrubado_1:
    btst.b  #$4,$58(a6)                                 ; 25E1C colisao
    bne.w   loc_25ED0                                   ; 25E22
    bra.w   loc_26018                                   ; 25E26

esqueleto_2_reacao_06:
    move.b  #$ff,$7b(a6)                                ; 25E2A vulnerabilidade
    clr.b   $79(a6)                                     ; 25E30 golpe_recebido
    move.b  #$c,$22(a6)                                 ; 25E34 estado
    lea.l   script_26A56(pc),a0                         ; 25E3A script_26A56
    move.l  a0,$28(a6)                                  ; 25E3E script
    clr.b   $23(a6)                                     ; 25E42 passo_do_script
    move.b  #$d,$24(a6)                                 ; 25E46 duracao_do_passo
    moveq   #$0,d0                                      ; 25E4C
    move.w  d0,$40(a6)                                  ; 25E4E vel_x
    move.w  d0,$44(a6)                                  ; 25E52 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 25E56 vel_z
    move.w  d0,$4a(a6)                                  ; 25E5A alvo_vel_z
    rts                                                 ; 25E5E

esqueleto_2_estado_12_arremessado:
    cmpi.b  #$4,$23(a6)                                 ; 25E60 passo_do_script
    beq.b   loc_25EA0                                   ; 25E66
    bcs.w   loc_26018                                   ; 25E68
    btst.b  #$4,$58(a6)                                 ; 25E6C colisao
    beq.w   loc_26018                                   ; 25E72
    moveq   #$4,d0                                      ; 25E76
    jsr     desconta_energia.l                          ; 25E78 Desconta D0 da energia +$70.
    bchg.b  #$7,$c(a6)                                  ; 25E7E direcao(b7)/costas(b4)
    tst.b   $70(a6)                                     ; 25E84 energia
    bne.w   loc_25ED0                                   ; 25E88
    moveq   #$1,d1                                      ; 25E8C
    jsr     sub_195E2.l                                 ; 25E8E
    moveq   #$4a,d0                                     ; 25E94
    jsr     toca_som.l                                  ; 25E96 Poe o comando D0 na fila $EC40.
    bra.w   loc_25ED0                                   ; 25E9C
loc_25EA0:
    move.w  #$ffe0,d0                                   ; 25EA0
    move.w  #$fd00,d1                                   ; 25EA4
    btst.b  #$7,$c(a6)                                  ; 25EA8 direcao(b7)/costas(b4)
    beq.b   loc_25EB4                                   ; 25EAE
    neg.w   d0                                          ; 25EB0
    neg.w   d1                                          ; 25EB2
loc_25EB4:
    add.w   d0,$10(a6)                                  ; 25EB4 x
    subi.w  #$30,$18(a6)                                ; 25EB8 y
    move.w  #$fe00,$4c(a6)                              ; 25EBE vel_y
    move.w  d1,$40(a6)                                  ; 25EC4 vel_x
    move.w  d1,$44(a6)                                  ; 25EC8 alvo_vel_x
    bra.w   loc_26018                                   ; 25ECC
loc_25ED0:
    move.b  #$1,$eca5.w                                 ; 25ED0
    tst.b   $70(a6)                                     ; 25ED6 energia
    beq.w   sub_25F34                                   ; 25EDA
    move.b  #$ff,$7b(a6)                                ; 25EDE vulnerabilidade
    clr.b   $79(a6)                                     ; 25EE4 golpe_recebido
    move.b  #$d,$22(a6)                                 ; 25EE8 estado
    lea.l   script_26AB6(pc),a0                         ; 25EEE script_26AB6
    move.l  a0,$28(a6)                                  ; 25EF2 script
    clr.b   $23(a6)                                     ; 25EF6 passo_do_script
    move.b  #$1,$24(a6)                                 ; 25EFA duracao_do_passo
    moveq   #$0,d0                                      ; 25F00
    move.w  d0,$40(a6)                                  ; 25F02 vel_x
    move.w  d0,$44(a6)                                  ; 25F06 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 25F0A vel_z
    move.w  d0,$4a(a6)                                  ; 25F0E alvo_vel_z
    moveq   #-$69,d0                                    ; 25F12
    jmp     toca_som.l                                  ; 25F14

esqueleto_2_estado_13_levantando:
    tst.b   $23(a6)                                     ; 25F1A passo_do_script
    bne.w   loc_26018                                   ; 25F1E
    cmpi.b  #$2,$24(a6)                                 ; 25F22 duracao_do_passo
    bne.w   loc_26018                                   ; 25F28
    clr.b   $7b(a6)                                     ; 25F2C vulnerabilidade
    bra.w   loc_2554A                                   ; 25F30

sub_25F34:
    move.b  #$ff,$7b(a6)                                ; 25F34 vulnerabilidade
    clr.b   $79(a6)                                     ; 25F3A golpe_recebido
    move.b  #$e,$22(a6)                                 ; 25F3E estado
    lea.l   script_26AE6(pc),a0                         ; 25F44 script_26AE6
    move.l  a0,$28(a6)                                  ; 25F48 script
    clr.b   $23(a6)                                     ; 25F4C passo_do_script
    move.b  #$1,$24(a6)                                 ; 25F50 duracao_do_passo
    moveq   #$0,d0                                      ; 25F56
    move.w  d0,$40(a6)                                  ; 25F58 vel_x
    move.w  d0,$44(a6)                                  ; 25F5C alvo_vel_x
    move.w  d0,$46(a6)                                  ; 25F60 vel_z
    move.w  d0,$4a(a6)                                  ; 25F64 alvo_vel_z
    moveq   #-$69,d0                                    ; 25F68
    jmp     toca_som.l                                  ; 25F6A

esqueleto_2_estado_14_morrendo:
    tst.b   $23(a6)                                     ; 25F70 passo_do_script
    beq.w   loc_26018                                   ; 25F74
    bsr.b   sub_25F7C                                   ; 25F78
    bra.b   esqueleto_2_estado_15_sumindo               ; 25F7A

sub_25F7C:
    move.b  #$ff,$7b(a6)                                ; 25F7C vulnerabilidade
    clr.b   $79(a6)                                     ; 25F82 golpe_recebido
    move.b  #$f,$22(a6)                                 ; 25F86 estado
    lea.l   script_26B0A(pc),a0                         ; 25F8C script_26B0A
    move.l  a0,$28(a6)                                  ; 25F90 script
    clr.b   $23(a6)                                     ; 25F94 passo_do_script
    move.b  #$1,$24(a6)                                 ; 25F98 duracao_do_passo
    moveq   #$0,d0                                      ; 25F9E
    move.w  d0,$40(a6)                                  ; 25FA0 vel_x
    move.w  d0,$44(a6)                                  ; 25FA4 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 25FA8 vel_z
    move.w  d0,$4a(a6)                                  ; 25FAC alvo_vel_z
    subq.w  #$1,$ed5a.w                                 ; 25FB0 inimigos_vivos
    move.b  $b(a6),$3f(a6)                              ; 25FB4 paleta; variante
    move.b  #$1e,$26(a6)                                ; 25FBA temporizador
    rts                                                 ; 25FC0

esqueleto_2_estado_15_sumindo:
    btst.b  #$3,$0.w(a6)                                ; 25FC2 flags
    beq.b   loc_26004                                   ; 25FC8
    tst.b   $26(a6)                                     ; 25FCA temporizador
    beq.w   loc_26018                                   ; 25FCE
    subq.b  #$1,$26(a6)                                 ; 25FD2 temporizador
    bne.b   loc_25FE0                                   ; 25FD6
    move.b  #$72,$b(a6)                                 ; 25FD8 paleta
    bra.b   loc_25FF4                                   ; 25FDE
loc_25FE0:
    move.b  $3f(a6),$b(a6)                              ; 25FE0 variante; paleta
    btst.b  #$0,$26(a6)                                 ; 25FE6 temporizador
    bne.b   loc_25FF4                                   ; 25FEC
    move.b  #$0,$b(a6)                                  ; 25FEE paleta
loc_25FF4:
    jsr     libera_paleta.l                             ; 25FF4 Libera a linha de paleta do objeto.
    jsr     aloca_paleta.l                              ; 25FFA Procura ou carrega a paleta +$0B numa das linhas do hardware.
    bra.w   loc_26018                                   ; 26000
loc_26004:
    clr.b   $7b(a6)                                     ; 26004 vulnerabilidade
    clr.w   $0.w(a6)                                    ; 26008 flags
    jsr     libera_paleta.l                             ; 2600C Libera a linha de paleta do objeto.
    jmp     oculta_sprite.l                             ; 26012
loc_26018:
    jsr     acelera_x.l                                 ; 26018 Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z.l                                 ; 2601E Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade.l                                 ; 26024 Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao.l                           ; 2602A Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     colisao_cenario.l                           ; 26030 Compara com o mapa de alturas.
    jsr     ia_distancias.l                             ; 26036 Distancia ao quadrado ate cada jogador e escolha do alvo.
    jsr     script_com_caixa_salvando.l                 ; 2603C Salva a posicao base e cai em $BD66.
    jsr     toca_som_do_golpe.l                         ; 26042 Toca +$3E no segundo passo do script.
    cmpi.b  #$17,$22(a6)                                ; 26048 estado
    beq.b   loc_26072                                   ; 2604E
    jsr     sub_0ADB2.l                                 ; 26050
    tst.b   d0                                          ; 26056
    beq.b   loc_26080                                   ; 26058
    cmpi.b  #$10,$22(a6)                                ; 2605A estado
    bne.b   loc_26072                                   ; 26060
    move.b  #$11,$22(a6)                                ; 26062 estado
    lea.l   script_264BA(pc),a0                         ; 26068 script_264BA
    move.l  a0,$28(a6)                                  ; 2606C script
    bra.b   loc_26080                                   ; 26070
loc_26072:
    cmpi.b  #$3,$22(a6)                                 ; 26072 estado
    bne.b   loc_26080                                   ; 26078
    move.b  #$1,$25(a6)                                 ; 2607A
loc_26080:
    jmp     desenha_base_centro.l                       ; 26080
    cmpi.b  #$e,$22(a6)                                 ; 26086 estado
    bne.b   loc_2609C                                   ; 2608C
    btst.b  #$0,$24(a6)                                 ; 2608E duracao_do_passo
    beq.b   loc_2609C                                   ; 26094
    jmp     oculta_sprite.l                             ; 26096
loc_2609C:
    jmp     desenha_base_centro.l                       ; 2609C
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 260A2
    dc.w    $4E71,$4E71,$4E71,$4E71                     ; 260B2
loc_260BA:
    dc.w    $5100,$3100,$4100,$2100,$0400,$3900,$2900,$4900; 260BA
tabela_de_estados_esqueleto_2:
    dc.l    esqueleto_2_estado_00_parado
    dc.l    esqueleto_2_estado_01_perseguindo
    dc.l    esqueleto_2_estado_02_investida
    dc.l    esqueleto_2_estado_03_salto_da_investida
    dc.l    esqueleto_2_estado_04_salto_de_degrau
    dc.l    esqueleto_2_estado_04_salto_de_degrau
    dc.l    esqueleto_2_estado_06_atingido_1
    dc.l    esqueleto_2_estado_06_atingido_1
    dc.l    esqueleto_2_estado_06_atingido_1
    dc.l    esqueleto_2_estado_06_atingido_1
    dc.l    esqueleto_2_estado_10_derrubado_1
    dc.l    esqueleto_2_estado_10_derrubado_1
    dc.l    esqueleto_2_estado_12_arremessado
    dc.l    esqueleto_2_estado_13_levantando
    dc.l    esqueleto_2_estado_14_morrendo
    dc.l    esqueleto_2_estado_15_sumindo
    dc.l    esqueleto_2_estado_16_ataque_1
    dc.l    esqueleto_2_estado_16_ataque_1
    dc.l    esqueleto_2_estado_16_ataque_1
    dc.l    esqueleto_2_estado_16_ataque_1
    dc.l    esqueleto_2_estado_16_ataque_1
    dc.l    esqueleto_2_estado_16_ataque_1
    dc.l    esqueleto_2_estado_16_ataque_1
    dc.l    esqueleto_2_estado_16_ataque_1
    dc.l    esqueleto_2_estado_24_ataque_giratorio
    dc.l    esqueleto_2_estado_25_pulo_contra_montado
    dc.l    esqueleto_2_estado_26_sem_uso
tabela_de_reacoes_esqueleto_2:
    dc.l    esqueleto_2_reacao_00
    dc.l    esqueleto_2_reacao_01
    dc.l    esqueleto_2_reacao_02
    dc.l    esqueleto_2_reacao_03
    dc.l    esqueleto_2_reacao_04
    dc.l    esqueleto_2_reacao_04
    dc.l    esqueleto_2_reacao_06
    dc.l    esqueleto_2_reacao_06
    dc.l    esqueleto_2_reacao_06
    dc.l    esqueleto_2_reacao_06
    dc.l    esqueleto_2_reacao_06
tabela_de_alcance_dos_golpes_esqueleto_2:
    dc.w    $0002,$6430,$0002,$6534,$0002,$65CE,$0002,$662E; 26162
    dc.w    $0002,$6682,$0002,$671C,$0002,$6682         ; 26172
tabela_de_golpes_esqueleto_2:
    dc.l    esqueleto_2_golpe_0
    dc.l    esqueleto_2_golpe_1
    dc.l    esqueleto_2_golpe_2
    dc.l    esqueleto_2_golpe_3
    dc.l    esqueleto_2_golpe_4
    dc.l    esqueleto_2_golpe_5
    dc.l    esqueleto_2_golpe_4
    dc.w    $0005,$0800,$0000,$0010,$0359,$0800,$0000,$0010; 2619A
    dc.w    $0355,$0800,$0000,$0010,$0356,$0800,$0000,$0010; 261AA
    dc.w    $0357,$0800,$0000,$0010,$0358,$0000,$00FF,$0000; 261BA
    dc.w    $0000                                       ; 261CA
script_261CC:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $08,$00,$FF,$FC,$00,$02,$04,$04,$FE,$FE,$03,$0C     ; dur 8 dx -4 dy 2 quadro 780
    dc.b    $08,$00,$00,$00,$FF,$FD,$00,$00,$03,$03,$03,$4E     ; dur 8 dx 0 dy -3 quadro 846
    dc.b    $08,$00,$00,$04,$00,$00,$FC,$FC,$00,$00,$03,$4F     ; dur 8 dx 4 dy 0 quadro 847
    dc.b    $08,$00,$00,$00,$00,$00,$00,$00,$00,$00,$03,$50     ; dur 8 dx 0 dy 0 quadro 848
    dc.b    $08,$00,$FF,$FA,$00,$00,$06,$06,$00,$00,$03,$51     ; dur 8 dx -6 dy 0 quadro 849
    dc.b    $08,$00,$FF,$F9,$FF,$FF,$07,$07,$01,$01,$03,$52     ; dur 8 dx -7 dy -1 quadro 850
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 26216
script_26220:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $10,$01,$00,$08,$00,$00,$EE,$02,$CE,$00,$03,$17     ; dur 16 dx 8 dy 0 quadro 791
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2622E
script_26238:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $05,$01,$00,$08,$00,$00,$EE,$02,$CE,$00,$03,$17     ; dur 5 dx 8 dy 0 quadro 791
    dc.b    $04,$01,$00,$09,$00,$00,$ED,$01,$CE,$00,$03,$18     ; dur 4 dx 9 dy 0 quadro 792
    dc.b    $04,$01,$00,$08,$00,$03,$EE,$02,$CB,$FD,$03,$19     ; dur 4 dx 8 dy 3 quadro 793
    dc.b    $05,$01,$00,$08,$00,$07,$EE,$02,$C7,$F9,$03,$1A     ; dur 5 dx 8 dy 7 quadro 794
    dc.b    $04,$01,$00,$09,$00,$05,$ED,$01,$C9,$FB,$03,$1B     ; dur 4 dx 9 dy 5 quadro 795
    dc.b    $04,$01,$00,$08,$00,$02,$EE,$02,$CC,$FE,$03,$1C     ; dur 4 dx 8 dy 2 quadro 796
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 26282
script_2628C:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $04,$01,$00,$08,$00,$02,$EE,$02,$CC,$FE,$03,$1C     ; dur 4 dx 8 dy 2 quadro 796
    dc.b    $04,$01,$00,$09,$00,$05,$ED,$01,$C9,$FB,$03,$1B     ; dur 4 dx 9 dy 5 quadro 795
    dc.b    $05,$01,$00,$08,$00,$07,$EE,$02,$C7,$F9,$03,$1A     ; dur 5 dx 8 dy 7 quadro 794
    dc.b    $04,$01,$00,$08,$00,$03,$EE,$02,$CB,$FD,$03,$19     ; dur 4 dx 8 dy 3 quadro 793
    dc.b    $04,$01,$00,$09,$00,$00,$ED,$01,$CE,$00,$03,$18     ; dur 4 dx 9 dy 0 quadro 792
    dc.b    $05,$01,$00,$08,$00,$00,$EE,$02,$CE,$00,$03,$17     ; dur 5 dx 8 dy 0 quadro 791
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 262D6
script_262E0:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $05,$01,$00,$00,$00,$07,$F6,$0A,$C7,$F9,$03,$0B     ; dur 5 dx 0 dy 7 quadro 779
    dc.b    $04,$01,$00,$00,$00,$02,$F6,$0A,$CC,$FE,$03,$06     ; dur 4 dx 0 dy 2 quadro 774
    dc.b    $04,$01,$00,$01,$00,$03,$F5,$09,$CB,$FD,$03,$07     ; dur 4 dx 1 dy 3 quadro 775
    dc.b    $05,$01,$FF,$FE,$00,$06,$F8,$0C,$C8,$FA,$03,$08     ; dur 5 dx -2 dy 6 quadro 776
    dc.b    $04,$01,$00,$00,$00,$04,$F6,$0A,$CA,$FC,$03,$09     ; dur 4 dx 0 dy 4 quadro 777
    dc.b    $04,$01,$00,$01,$00,$05,$F5,$09,$C9,$FB,$03,$0A     ; dur 4 dx 1 dy 5 quadro 778
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2632A
script_26334:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $04,$01,$00,$01,$00,$05,$F5,$09,$C9,$FB,$03,$0A     ; dur 4 dx 1 dy 5 quadro 778
    dc.b    $04,$01,$00,$00,$00,$04,$F6,$0A,$CA,$FC,$03,$09     ; dur 4 dx 0 dy 4 quadro 777
    dc.b    $05,$01,$FF,$FE,$00,$06,$F8,$0C,$C8,$FA,$03,$08     ; dur 5 dx -2 dy 6 quadro 776
    dc.b    $04,$01,$00,$01,$00,$03,$F5,$09,$CB,$FD,$03,$07     ; dur 4 dx 1 dy 3 quadro 775
    dc.b    $04,$01,$00,$00,$00,$02,$F6,$0A,$CC,$FE,$03,$06     ; dur 4 dx 0 dy 2 quadro 774
    dc.b    $05,$01,$00,$00,$00,$07,$F6,$0A,$C7,$F9,$03,$0B     ; dur 5 dx 0 dy 7 quadro 779
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2637E
script_26388:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $03,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$1D     ; dur 3 dx 0 dy 0 quadro 797
    dc.b    $03,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$1E     ; dur 3 dx 0 dy 0 quadro 798
    dc.b    $06,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$1F     ; dur 6 dx 0 dy 0 quadro 799
    dc.b    $03,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$20     ; dur 3 dx 0 dy 0 quadro 800
    dc.b    $03,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$21     ; dur 3 dx 0 dy 0 quadro 801
    dc.b    $06,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$22     ; dur 6 dx 0 dy 0 quadro 802
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 263D2
script_263DC:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $02,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$1D     ; dur 2 dx 0 dy 0 quadro 797
    dc.b    $02,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$1E     ; dur 2 dx 0 dy 0 quadro 798
    dc.b    $05,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$1F     ; dur 5 dx 0 dy 0 quadro 799
    dc.b    $02,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$20     ; dur 2 dx 0 dy 0 quadro 800
    dc.b    $02,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$21     ; dur 2 dx 0 dy 0 quadro 801
    dc.b    $05,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$22     ; dur 5 dx 0 dy 0 quadro 802
    dc.w    $FFFF,$0104,$0003,$0030,$C4E0               ; 26426
script_26430:
* script de 12 bytes por passo, 8 passos
    dc.w    8
    dc.b    $0A,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$0C     ; dur 10 dx 4 dy 2 quadro 780
    dc.b    $0C,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$0C     ; dur 12 dx 4 dy 2 quadro 780
    dc.b    $04,$01,$00,$11,$00,$02,$E5,$F9,$CC,$FE,$03,$0D     ; dur 4 dx 17 dy 2 quadro 781
    dc.b    $01,$01,$00,$01,$00,$02,$F5,$09,$CC,$FE,$03,$0E     ; dur 1 dx 1 dy 2 quadro 782
    dc.b    $03,$01,$00,$01,$00,$02,$F5,$09,$CC,$FE,$03,$0E     ; dur 3 dx 1 dy 2 quadro 782
    dc.b    $04,$01,$00,$01,$00,$02,$F5,$09,$CC,$FE,$03,$0E     ; dur 4 dx 1 dy 2 quadro 782
    dc.b    $04,$01,$00,$11,$00,$02,$E5,$F9,$CC,$FE,$03,$0D     ; dur 4 dx 17 dy 2 quadro 781
    dc.b    $02,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$0C     ; dur 2 dx 4 dy 2 quadro 780
    dc.w    $8000,$0000,$8000,$0000,$835A,$07D8,$835B,$1BEA; 26492
    dc.w    $835B,$1BEA,$8000,$0000,$8000,$0000,$8000,$0000; 264A2
    dc.w    $0104,$0003,$002D,$C4E0                     ; 264B2
script_264BA:
* script de 12 bytes por passo, 7 passos
    dc.w    7
    dc.b    $1E,$01,$FF,$F7,$00,$02,$FF,$13,$CC,$FE,$03,$0F     ; dur 30 dx -9 dy 2 quadro 783
    dc.b    $0C,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$0C     ; dur 12 dx 4 dy 2 quadro 780
    dc.b    $04,$01,$00,$11,$00,$02,$E5,$F9,$CC,$FE,$03,$0D     ; dur 4 dx 17 dy 2 quadro 781
    dc.b    $01,$01,$00,$01,$00,$02,$F5,$09,$CC,$FE,$03,$0E     ; dur 1 dx 1 dy 2 quadro 782
    dc.b    $03,$01,$00,$01,$00,$02,$F5,$09,$CC,$FE,$03,$0E     ; dur 3 dx 1 dy 2 quadro 782
    dc.b    $04,$01,$FF,$F7,$00,$02,$FF,$13,$CC,$FE,$03,$0F     ; dur 4 dx -9 dy 2 quadro 783
    dc.b    $06,$01,$FF,$F7,$00,$02,$FF,$13,$CC,$FE,$03,$0F     ; dur 6 dx -9 dy 2 quadro 783
    dc.w    $8000,$0000,$8000,$0000,$835A,$07D8,$835B,$1BEA; 26510
    dc.w    $835B,$1BEA,$835C,$02E8,$8000,$0000,$0204,$0002; 26520
    dc.w    $0033,$C4E0                                 ; 26530
script_26534:
* script de 12 bytes por passo, 9 passos
    dc.w    9
    dc.b    $1E,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$0C     ; dur 30 dx 4 dy 2 quadro 780
    dc.b    $04,$01,$00,$00,$00,$02,$F6,$0A,$CC,$FE,$03,$10     ; dur 4 dx 0 dy 2 quadro 784
    dc.b    $01,$01,$00,$15,$00,$02,$E1,$F5,$CC,$FE,$03,$11     ; dur 1 dx 21 dy 2 quadro 785
    dc.b    $03,$01,$00,$15,$00,$02,$E1,$F5,$CC,$FE,$03,$11     ; dur 3 dx 21 dy 2 quadro 785
    dc.b    $04,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$12     ; dur 4 dx 4 dy 2 quadro 786
    dc.b    $04,$01,$FF,$F4,$00,$02,$02,$16,$CC,$FE,$03,$13     ; dur 4 dx -12 dy 2 quadro 787
    dc.b    $04,$01,$FF,$F4,$00,$02,$02,$16,$CC,$FE,$03,$14     ; dur 4 dx -12 dy 2 quadro 788
    dc.b    $04,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$0C     ; dur 4 dx 4 dy 2 quadro 780
    dc.b    $04,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$0C     ; dur 4 dx 4 dy 2 quadro 780
    dc.w    $8000,$0000,$835D,$F2E1,$835E,$00EF,$835E,$00EF; 265A2
    dc.w    $835F,$22E1,$8360,$FED8,$8361,$EBD6,$8362,$E8CB; 265B2
    dc.w    $8000,$0000,$0304,$0003,$0026,$C4E0         ; 265C2
script_265CE:
* script de 12 bytes por passo, 7 passos
    dc.w    7
    dc.b    $3C,$01,$FF,$FB,$00,$02,$FB,$0F,$CC,$FE,$03,$37     ; dur 60 dx -5 dy 2 quadro 823
    dc.b    $04,$01,$FF,$FB,$00,$02,$FB,$0F,$CC,$FE,$03,$37     ; dur 4 dx -5 dy 2 quadro 823
    dc.b    $02,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$38     ; dur 2 dx 4 dy 2 quadro 824
    dc.b    $01,$01,$00,$06,$00,$02,$F0,$04,$CC,$FE,$03,$39     ; dur 1 dx 6 dy 2 quadro 825
    dc.b    $07,$01,$00,$06,$00,$02,$F0,$04,$CC,$FE,$03,$39     ; dur 7 dx 6 dy 2 quadro 825
    dc.b    $04,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$38     ; dur 4 dx 4 dy 2 quadro 824
    dc.b    $04,$01,$FF,$FB,$00,$02,$FB,$0F,$CC,$FE,$03,$37     ; dur 4 dx -5 dy 2 quadro 823
    dc.w    $FFFF,$0404,$0002,$0026,$C4E0               ; 26624
script_2662E:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $3C,$01,$FF,$FB,$00,$02,$FB,$0F,$CC,$FE,$03,$37     ; dur 60 dx -5 dy 2 quadro 823
    dc.b    $02,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$38     ; dur 2 dx 4 dy 2 quadro 824
    dc.b    $01,$01,$00,$06,$00,$02,$F0,$04,$CC,$FE,$03,$39     ; dur 1 dx 6 dy 2 quadro 825
    dc.b    $07,$01,$00,$06,$00,$02,$F0,$04,$CC,$FE,$03,$39     ; dur 7 dx 6 dy 2 quadro 825
    dc.b    $04,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$38     ; dur 4 dx 4 dy 2 quadro 824
    dc.b    $04,$01,$FF,$FB,$00,$02,$FB,$0F,$CC,$FE,$03,$37     ; dur 4 dx -5 dy 2 quadro 823
    dc.w    $FFFF,$0508,$0004,$0034,$C4F0               ; 26678
script_26682:
* script de 12 bytes por passo, 9 passos
    dc.w    9
    dc.b    $0A,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$0C     ; dur 10 dx 4 dy 2 quadro 780
    dc.b    $0C,$01,$FF,$FC,$00,$02,$FA,$0E,$CC,$FE,$03,$24     ; dur 12 dx -4 dy 2 quadro 804
    dc.b    $04,$01,$00,$00,$00,$02,$F6,$0A,$CC,$FE,$03,$25     ; dur 4 dx 0 dy 2 quadro 805
    dc.b    $04,$01,$00,$0D,$00,$02,$E9,$FD,$CC,$FE,$03,$26     ; dur 4 dx 13 dy 2 quadro 806
    dc.b    $01,$01,$00,$11,$00,$02,$E5,$F9,$CC,$FE,$03,$27     ; dur 1 dx 17 dy 2 quadro 807
    dc.b    $03,$01,$00,$11,$00,$02,$E5,$F9,$CC,$FE,$03,$27     ; dur 3 dx 17 dy 2 quadro 807
    dc.b    $04,$01,$FF,$FF,$00,$02,$F7,$0B,$CC,$FE,$03,$28     ; dur 4 dx -1 dy 2 quadro 808
    dc.b    $04,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$0C     ; dur 4 dx 4 dy 2 quadro 780
    dc.b    $04,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$0C     ; dur 4 dx 4 dy 2 quadro 780
    dc.w    $8000,$0000,$8000,$0000,$8363,$F3EB,$8364,$FEF4; 266F0
    dc.w    $8365,$13EC,$8365,$13EC,$8366,$13C2,$8367,$EFC8; 26700
    dc.w    $8000,$0000,$0508,$0004,$0028,$C4F0         ; 26710
script_2671C:
* script de 12 bytes por passo, 8 passos
    dc.w    8
    dc.b    $0A,$01,$00,$08,$00,$00,$EE,$02,$CE,$00,$03,$17     ; dur 10 dx 8 dy 0 quadro 791
    dc.b    $04,$01,$00,$01,$FF,$FF,$F5,$09,$CF,$01,$03,$3A     ; dur 4 dx 1 dy -1 quadro 826
    dc.b    $04,$01,$00,$03,$FF,$FF,$F3,$07,$CF,$01,$03,$3B     ; dur 4 dx 3 dy -1 quadro 827
    dc.b    $04,$01,$00,$06,$FF,$FF,$F0,$04,$CF,$01,$03,$3C     ; dur 4 dx 6 dy -1 quadro 828
    dc.b    $01,$01,$00,$07,$FF,$FF,$EF,$03,$CF,$01,$03,$3D     ; dur 1 dx 7 dy -1 quadro 829
    dc.b    $0F,$01,$00,$07,$FF,$FF,$EF,$03,$CF,$01,$03,$3D     ; dur 15 dx 7 dy -1 quadro 829
    dc.b    $08,$01,$00,$06,$FF,$FF,$F0,$04,$CF,$01,$03,$3C     ; dur 8 dx 6 dy -1 quadro 828
    dc.b    $08,$01,$00,$03,$FF,$FF,$F3,$07,$CF,$01,$03,$3B     ; dur 8 dx 3 dy -1 quadro 827
    dc.w    $FFFF,$0510,$0006,$F820,$CEEC               ; 2677E
script_26788:
* script de 12 bytes por passo, 11 passos
    dc.w    11
    dc.b    $0A,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$0C     ; dur 10 dx 4 dy 2 quadro 780
    dc.b    $04,$00,$FF,$FC,$00,$02,$FA,$0E,$CC,$FE,$03,$0C     ; dur 4 dx -4 dy 2 quadro 780
    dc.b    $04,$00,$00,$02,$00,$02,$F4,$08,$CC,$FE,$03,$43     ; dur 4 dx 2 dy 2 quadro 835
    dc.b    $04,$00,$00,$02,$00,$01,$F4,$08,$CD,$FF,$03,$44     ; dur 4 dx 2 dy 1 quadro 836
    dc.b    $04,$00,$00,$0E,$00,$01,$E8,$FC,$CD,$FF,$03,$45     ; dur 4 dx 14 dy 1 quadro 837
    dc.b    $04,$00,$00,$16,$00,$00,$E0,$F4,$CE,$00,$03,$46     ; dur 4 dx 22 dy 0 quadro 838
    dc.b    $01,$00,$00,$26,$00,$00,$D0,$E4,$CE,$00,$03,$47     ; dur 1 dx 38 dy 0 quadro 839
    dc.b    $05,$00,$00,$26,$00,$00,$D0,$E4,$CE,$00,$03,$47     ; dur 5 dx 38 dy 0 quadro 839
    dc.b    $08,$00,$00,$26,$00,$00,$D0,$E4,$CE,$00,$03,$47     ; dur 8 dx 38 dy 0 quadro 839
    dc.b    $08,$00,$00,$18,$FF,$FF,$DE,$F2,$CF,$01,$03,$48     ; dur 8 dx 24 dy -1 quadro 840
    dc.b    $08,$00,$00,$0E,$FF,$FF,$E8,$FC,$CF,$01,$03,$49     ; dur 8 dx 14 dy -1 quadro 841
    dc.w    $8000,$0000,$0000,$0000,$030C,$FA00,$0343,$FE00; 2680E
    dc.w    $0344,$F500,$0345,$F4FF,$0346,$F000,$0346,$F000; 2681E
    dc.w    $0000,$0000,$0000,$0000,$0000,$0000,$0508,$0000; 2682E
    dc.w    $0010,$D0F0                                 ; 2683E
script_26842:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $08,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$23     ; dur 8 dx 0 dy 0 quadro 803
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 26850
script_2685A:
* script de 12 bytes por passo, 5 passos
    dc.w    5
    dc.b    $08,$01,$00,$04,$00,$00,$F2,$06,$CE,$00,$03,$29     ; dur 8 dx 4 dy 0 quadro 809
    dc.b    $04,$01,$00,$04,$00,$00,$F2,$06,$CE,$00,$03,$2A     ; dur 4 dx 4 dy 0 quadro 810
    dc.b    $3C,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$2B     ; dur 60 dx 0 dy 0 quadro 811
    dc.b    $3C,$01,$00,$08,$00,$00,$EE,$02,$CE,$00,$03,$2C     ; dur 60 dx 8 dy 0 quadro 812
    dc.b    $08,$01,$00,$04,$00,$00,$F2,$06,$CE,$00,$03,$29     ; dur 8 dx 4 dy 0 quadro 809
    dc.w    $FFFF,$0508,$0004,$002C,$C8F8               ; 26898
script_268A2:
* script de 12 bytes por passo, 7 passos
    dc.w    7
    dc.b    $08,$01,$00,$04,$00,$00,$F2,$06,$CE,$00,$03,$29     ; dur 8 dx 4 dy 0 quadro 809
    dc.b    $04,$01,$00,$04,$00,$00,$F2,$06,$CE,$00,$03,$2A     ; dur 4 dx 4 dy 0 quadro 810
    dc.b    $10,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$2B     ; dur 16 dx 0 dy 0 quadro 811
    dc.b    $04,$01,$00,$08,$00,$00,$EE,$02,$CE,$00,$03,$2C     ; dur 4 dx 8 dy 0 quadro 812
    dc.b    $04,$01,$00,$10,$00,$00,$E6,$FA,$CE,$00,$03,$2D     ; dur 4 dx 16 dy 0 quadro 813
    dc.b    $FF,$01,$00,$10,$00,$00,$E6,$FA,$CE,$00,$03,$2D     ; dur 255 dx 16 dy 0 quadro 813
    dc.b    $FF,$01,$00,$10,$00,$00,$E6,$FA,$CE,$00,$03,$2D     ; dur 255 dx 16 dy 0 quadro 813
    dc.w    $8000,$0000,$8000,$0000,$8000,$0000,$8315,$EFC3; 268F8
    dc.w    $8316,$08F2,$8000,$0000,$8000,$0000,$0510,$0005; 26908
    dc.w    $0014,$F000                                 ; 26918
script_2691C:
* script de 12 bytes por passo, 7 passos
    dc.w    7
    dc.b    $08,$01,$00,$04,$00,$00,$F2,$06,$CE,$00,$03,$29     ; dur 8 dx 4 dy 0 quadro 809
    dc.b    $04,$01,$00,$04,$00,$00,$F2,$06,$CE,$00,$03,$2A     ; dur 4 dx 4 dy 0 quadro 810
    dc.b    $10,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$2B     ; dur 16 dx 0 dy 0 quadro 811
    dc.b    $04,$01,$00,$08,$00,$00,$EE,$02,$CE,$00,$03,$2C     ; dur 4 dx 8 dy 0 quadro 812
    dc.b    $04,$01,$00,$10,$00,$00,$E6,$FA,$CE,$00,$03,$2D     ; dur 4 dx 16 dy 0 quadro 813
    dc.b    $FF,$01,$00,$04,$00,$00,$F2,$06,$CE,$00,$03,$2E     ; dur 255 dx 4 dy 0 quadro 814
    dc.b    $FF,$01,$00,$04,$00,$00,$F2,$06,$CE,$00,$03,$2E     ; dur 255 dx 4 dy 0 quadro 814
    dc.w    $8000,$0000,$8000,$0000,$8000,$0000,$8315,$EFC3; 26972
    dc.w    $8316,$08F2,$8000,$0000,$8000,$0000,$0000,$00FF; 26982
    dc.w    $0000,$0000                                 ; 26992
script_26996:
* script de 12 bytes por passo, 2 passos
    dc.w    2
    dc.b    $3C,$01,$00,$04,$00,$00,$F2,$06,$CE,$00,$03,$31     ; dur 60 dx 4 dy 0 quadro 817
    dc.b    $10,$01,$FF,$F8,$00,$00,$FE,$12,$CE,$00,$03,$30     ; dur 16 dx -8 dy 0 quadro 816
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 269B0
script_269BA:
* script de 12 bytes por passo, 3 passos
    dc.w    3
    dc.b    $3C,$01,$00,$04,$00,$00,$F2,$06,$D8,$00,$03,$32     ; dur 60 dx 4 dy 0 quadro 818
    dc.b    $10,$01,$FF,$F8,$00,$00,$FE,$12,$CE,$00,$03,$30     ; dur 16 dx -8 dy 0 quadro 816
    dc.b    $06,$01,$00,$04,$00,$00,$F2,$06,$CE,$00,$03,$31     ; dur 6 dx 4 dy 0 quadro 817
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 269E0
script_269EA:
* script de 12 bytes por passo, 2 passos
    dc.w    2
    dc.b    $3C,$01,$00,$04,$00,$00,$F2,$06,$D8,$00,$03,$32     ; dur 60 dx 4 dy 0 quadro 818
    dc.b    $10,$01,$00,$04,$00,$00,$F2,$06,$D8,$00,$03,$33     ; dur 16 dx 4 dy 0 quadro 819
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 26A04
script_26A0E:
* script de 12 bytes por passo, 5 passos
    dc.w    5
    dc.b    $08,$01,$00,$00,$00,$0C,$F6,$0A,$C2,$F4,$03,$34     ; dur 8 dx 0 dy 12 quadro 820
    dc.b    $08,$01,$FF,$F8,$00,$00,$FE,$12,$CE,$00,$03,$30     ; dur 8 dx -8 dy 0 quadro 816
    dc.b    $10,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$53     ; dur 16 dx 0 dy 0 quadro 851
    dc.b    $FF,$01,$FF,$F6,$00,$00,$00,$14,$CE,$00,$03,$54     ; dur 255 dx -10 dy 0 quadro 852
    dc.b    $FF,$01,$FF,$F6,$00,$00,$00,$14,$CE,$00,$03,$54     ; dur 255 dx -10 dy 0 quadro 852
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 26A4C
script_26A56:
* script de 12 bytes por passo, 7 passos
    dc.w    7
    dc.b    $0C,$01,$FF,$DC,$00,$00,$1A,$2E,$D8,$00,$03,$32     ; dur 12 dx -36 dy 0 quadro 818
    dc.b    $0C,$00,$00,$00,$FF,$F0,$00,$00,$10,$10,$03,$4A     ; dur 12 dx 0 dy -16 quadro 842
    dc.b    $18,$00,$00,$0A,$FF,$EE,$F6,$F6,$12,$12,$03,$4B     ; dur 24 dx 10 dy -18 quadro 843
    dc.b    $08,$00,$FF,$FE,$FF,$F6,$02,$02,$0A,$0A,$03,$4C     ; dur 8 dx -2 dy -10 quadro 844
    dc.b    $01,$00,$FF,$E0,$FF,$D0,$20,$20,$30,$30,$03,$4D     ; dur 1 dx -32 dy -48 quadro 845
    dc.b    $FF,$00,$00,$0A,$00,$00,$F6,$F6,$00,$00,$03,$4D     ; dur 255 dx 10 dy 0 quadro 845
    dc.b    $FF,$00,$00,$0A,$00,$00,$F6,$F6,$00,$00,$03,$4D     ; dur 255 dx 10 dy 0 quadro 845
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 26AAC
script_26AB6:
* script de 12 bytes por passo, 3 passos
    dc.w    3
    dc.b    $10,$01,$00,$00,$00,$02,$00,$00,$FE,$FE,$03,$36     ; dur 16 dx 0 dy 2 quadro 822
    dc.b    $3C,$01,$FF,$E8,$00,$0C,$0E,$22,$C2,$F4,$03,$34     ; dur 60 dx -24 dy 12 quadro 820
    dc.b    $10,$01,$FF,$EF,$00,$06,$11,$11,$FA,$FA,$03,$35     ; dur 16 dx -17 dy 6 quadro 821
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 26ADC
script_26AE6:
* script de 12 bytes por passo, 2 passos
    dc.w    2
    dc.b    $01,$01,$00,$00,$00,$0C,$F6,$0A,$C2,$F4,$03,$34     ; dur 1 dx 0 dy 12 quadro 820
    dc.b    $01,$01,$00,$00,$00,$0C,$F6,$0A,$C2,$F4,$03,$34     ; dur 1 dx 0 dy 12 quadro 820
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 26B00
script_26B0A:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $3C,$01,$00,$00,$00,$0C,$F6,$0A,$C2,$F4,$03,$34     ; dur 60 dx 0 dy 12 quadro 820
    dc.w    $FFFF,$4E71,$4E71                           ; 26B18

sub_26B1E:
    move.b  #$10,$70(a6)                                ; 26B1E energia
    move.b  #$73,$b(a6)                                 ; 26B24 paleta
    bsr.b   sub_26B46                                   ; 26B2A
    move.b  #$3c,$5c(a6)                                ; 26B2C
    move.b  $a(a6),$5d(a6)                              ; 26B32
    jsr     sub_0C174.l                                 ; 26B38
    moveq   #$0,d0                                      ; 26B3E
    jmp     cria_arma.l                                 ; 26B40

sub_26B46:
    tst.w   $74(a6)                                     ; 26B46 parametro_de_aparicao
    bne.b   loc_26B52                                   ; 26B4A
    move.w  #$1,$74(a6)                                 ; 26B4C parametro_de_aparicao
loc_26B52:
    lea.l   esqueleto_de_reforco(pc),a0                 ; 26B52 esqueleto_de_reforco
    move.l  a0,$2(a6)                                   ; 26B56 manipulador
    lea.l   script_2792A(pc),a0                         ; 26B5A script_2792A
    move.l  a0,$28(a6)                                  ; 26B5E script
    move.w  #$f808,$52(a6)                              ; 26B62
    move.b  #$1,$24(a6)                                 ; 26B68 duracao_do_passo
    move.b  #$ff,$71(a6)                                ; 26B6E
    move.b  #$3f,$73(a6)                                ; 26B74 golpes_que_da
    move.b  #$7f,$72(a6)                                ; 26B7A golpes_que_recebe
    jmp     aloca_paleta.l                              ; 26B80

* Manipulador de objeto.
esqueleto_de_reforco:
    tst.b   $ec9f.w                                     ; 26B86 magia_em_curso
    beq.b   loc_26BA8                                   ; 26B8A
    cmpi.b  #$e,$22(a6)                                 ; 26B8C estado
    beq.b   loc_26BA2                                   ; 26B92
    cmpi.b  #$f,$22(a6)                                 ; 26B94 estado
    beq.b   loc_26BA2                                   ; 26B9A
    jmp     sub_0A8A0.l                                 ; 26B9C
loc_26BA2:
    jmp     desenha_base_centro.l                       ; 26BA2
loc_26BA8:
    tst.b   $64(a6)                                     ; 26BA8 espera
    beq.b   loc_26BCA                                   ; 26BAC
    subq.b  #$1,$64(a6)                                 ; 26BAE espera
    move.b  $58(a6),d0                                  ; 26BB2 colisao
    andi.b  #$c0,d0                                     ; 26BB6
    bne.b   loc_26BCA                                   ; 26BBA
    cmpi.b  #$8,$64(a6)                                 ; 26BBC espera
    bcs.b   loc_26BCA                                   ; 26BC2
    move.b  #$7,$64(a6)                                 ; 26BC4 espera
loc_26BCA:
    jsr     restaura_posicao.l                          ; 26BCA Volta a posicao base antes do deslocamento do script.
    move.b  $5d(a6),$a(a6)                              ; 26BD0
    jsr     ia_sorteia_temperamento.l                   ; 26BD6 A cada 128 quadros troca +$3D.
    bclr.b  #$7,$d(a6)                                  ; 26BDC
    tst.b   $79(a6)                                     ; 26BE2 golpe_recebido
    beq.b   loc_26BFE                                   ; 26BE6
    lea.l   tabela_de_reacoes_esqueleto_3(pc),a0        ; 26BE8 tabela_de_reacoes_esqueleto_3
    moveq   #$0,d0                                      ; 26BEC
    move.b  $79(a6),d0                                  ; 26BEE golpe_recebido
    subq.w  #$1,d0                                      ; 26BF2
    add.w   d0,d0                                       ; 26BF4
    add.w   d0,d0                                       ; 26BF6
    movea.l (a0,d0.w),a0                                ; 26BF8
    jsr     (a0)                                        ; 26BFC
loc_26BFE:
    btst.b  #$3,$0.w(a6)                                ; 26BFE flags
    bne.b   loc_26C2A                                   ; 26C04
    cmpi.b  #$e,$22(a6)                                 ; 26C06 estado
    beq.b   loc_26C2A                                   ; 26C0C
    cmpi.b  #$f,$22(a6)                                 ; 26C0E estado
    beq.b   loc_26C2A                                   ; 26C14
    cmpi.w  #$1500,$54(a6)                              ; 26C16 altura_do_chao
    bcs.b   loc_26C2A                                   ; 26C1C
    cmpi.w  #$1400,$18(a6)                              ; 26C1E y
    bcs.b   loc_26C2A                                   ; 26C24
    bsr.w   sub_2763E                                   ; 26C26
loc_26C2A:
    moveq   #$0,d6                                      ; 26C2A
    moveq   #$0,d7                                      ; 26C2C
    movea.w $38(a6),a4                                  ; 26C2E registro_de_ia
    lea.l   tabela_de_estados_esqueleto_3(pc),a0        ; 26C32 tabela_de_estados_esqueleto_3
    moveq   #$0,d0                                      ; 26C36
    move.b  $22(a6),d0                                  ; 26C38 estado
    add.w   d0,d0                                       ; 26C3C
    add.w   d0,d0                                       ; 26C3E
    movea.l (a0,d0.w),a0                                ; 26C40
    jmp     (a0)                                        ; 26C44
loc_26C46:
    move.b  #$0,$22(a6)                                 ; 26C46 estado
    lea.l   script_2792A(pc),a0                         ; 26C4C script_2792A
    move.l  a0,$28(a6)                                  ; 26C50 script
    andi.b  #$1,$23(a6)                                 ; 26C54 passo_do_script
    move.b  #$1,$24(a6)                                 ; 26C5A duracao_do_passo
    moveq   #$0,d0                                      ; 26C60
    move.w  d0,$40(a6)                                  ; 26C62 vel_x
    move.w  d0,$44(a6)                                  ; 26C66 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 26C6A vel_z
    move.w  d0,$4a(a6)                                  ; 26C6E alvo_vel_z

esqueleto_3_estado_00_parado:
    tst.w   $74(a6)                                     ; 26C72 parametro_de_aparicao
    beq.b   loc_26C9E                                   ; 26C76
    cmpi.w  #$1000,$74(a6)                              ; 26C78 parametro_de_aparicao
    bcs.b   loc_26C92                                   ; 26C7E
    move.w  $74(a6),d0                                  ; 26C80 parametro_de_aparicao
    andi.w  #$f,d0                                      ; 26C84
    cmp.w   $ed5a.w,d0                                  ; 26C88 inimigos_vivos
    bcc.b   loc_26C9A                                   ; 26C8C
    bra.w   loc_27728                                   ; 26C8E
loc_26C92:
    subq.w  #$1,$74(a6)                                 ; 26C92 parametro_de_aparicao
    bra.w   loc_27728                                   ; 26C96
loc_26C9A:
    clr.w   $74(a6)                                     ; 26C9A parametro_de_aparicao
loc_26C9E:
    tst.b   $5c(a6)                                     ; 26C9E
    beq.b   loc_26CBC                                   ; 26CA2
    subq.b  #$1,$5c(a6)                                 ; 26CA4
    btst.b  #$0,$5c(a6)                                 ; 26CA8
    bne.w   loc_27728                                   ; 26CAE
    move.b  #$3f,$a(a6)                                 ; 26CB2
    bra.w   loc_27728                                   ; 26CB8
loc_26CBC:
    bsr.w   esqueleto_3_estado_26_sem_uso               ; 26CBC
    tst.w   d3                                          ; 26CC0
    bpl.w   loc_272B0                                   ; 26CC2
    tst.b   $1(a4)                                      ; 26CC6
    beq.w   loc_27728                                   ; 26CCA
loc_26CCE:
    move.b  #$1,$22(a6)                                 ; 26CCE estado
    clr.b   $23(a6)                                     ; 26CD4 passo_do_script
    move.b  #$1,$24(a6)                                 ; 26CD8 duracao_do_passo
    move.w  #$1000,d0                                   ; 26CDE
    move.w  d0,$42(a6)                                  ; 26CE2 acel_x
    move.w  d0,$48(a6)                                  ; 26CE6 acel_z

esqueleto_3_estado_01_perseguindo:
    bsr.w   esqueleto_3_estado_26_sem_uso               ; 26CEA
    tst.w   d3                                          ; 26CEE
    bpl.w   loc_272B0                                   ; 26CF0
    tst.b   $1(a4)                                      ; 26CF4
    beq.w   loc_26C46                                   ; 26CF8
    cmpi.b  #$1,$24(a6)                                 ; 26CFC duracao_do_passo
    beq.b   loc_26D1C                                   ; 26D02
    cmpi.b  #$5,$24(a6)                                 ; 26D04 duracao_do_passo
    bcs.w   loc_27728                                   ; 26D0A
    moveq   #$0,d0                                      ; 26D0E
    move.w  d0,$44(a6)                                  ; 26D10 alvo_vel_x
    move.w  d0,$4a(a6)                                  ; 26D14 alvo_vel_z
    bra.w   loc_27728                                   ; 26D18
loc_26D1C:
    move.b  $8(a6),d0                                   ; 26D1C numero_do_slot
    lea.l   $c000.w,a5                                  ; 26D20 objetos
    move.w  #$ffd8,d7                                   ; 26D24
    cmp.b   $ed5c.w,d0                                  ; 26D28 vaga_p1_esquerda
    beq.w   loc_26DE0                                   ; 26D2C
    move.w  #$28,d7                                     ; 26D30
    cmp.b   $ed5d.w,d0                                  ; 26D34 vaga_p1_direita
    beq.w   loc_26DE0                                   ; 26D38
    lea.l   $c200.w,a5                                  ; 26D3C objeto_jogador2
    move.w  #$ffd8,d7                                   ; 26D40
    cmp.b   $ed5e.w,d0                                  ; 26D44 vaga_p2_esquerda
    beq.w   loc_26DE0                                   ; 26D48
    move.w  #$28,d7                                     ; 26D4C
    cmp.b   $ed5f.w,d0                                  ; 26D50 vaga_p2_direita
    beq.w   loc_26DE0                                   ; 26D54
    moveq   #$0,d7                                      ; 26D58
    move.w  #$2,d0                                      ; 26D5A
    move.w  #$6,d3                                      ; 26D5E
    lea.l   $ed5c.w,a0                                  ; 26D62 vaga_p1_esquerda
    lea.l   $c200.w,a3                                  ; 26D66 objeto_jogador2
    lea.l   $c000.w,a5                                  ; 26D6A objetos
    cmpi.b  #$2,$1(a4)                                  ; 26D6E
    beq.b   loc_26D8A                                   ; 26D74
    move.w  #$6,d0                                      ; 26D76
    move.w  #$2,d3                                      ; 26D7A
    lea.l   $ed5e.w,a0                                  ; 26D7E vaga_p2_esquerda
    lea.l   $c000.w,a3                                  ; 26D82 objetos
    lea.l   $c200.w,a5                                  ; 26D86 objeto_jogador2
loc_26D8A:
    tst.w   (a4,d0.w)                                   ; 26D8A
    bmi.b   loc_26D98                                   ; 26D8E
    tst.b   (a0)+                                       ; 26D90
    beq.b   loc_26DE0                                   ; 26D92
    tst.b   (a0)+                                       ; 26D94
    beq.b   loc_26DE0                                   ; 26D96
loc_26D98:
    movea.l a3,a5                                       ; 26D98
    move.w  $2c(a5),d1                                  ; 26D9A
    sub.w   $2c(a6),d1                                  ; 26D9E x_base
    move.w  $30(a5),d2                                  ; 26DA2
    sub.w   $30(a6),d2                                  ; 26DA6 z_base
    move.l  (a4,d3.w),d0                                ; 26DAA
    lea.l   loc_277C4(pc),a1                            ; 26DAE
    moveq   #$0,d3                                      ; 26DB2
    move.b  $3d(a6),d3                                  ; 26DB4 temperamento
    add.w   d3,d3                                       ; 26DB8
    add.b   $8(a6),d3                                   ; 26DBA numero_do_slot
    andi.w  #$e,d3                                      ; 26DBE
    move.w  (a1,d3.w),d3                                ; 26DC2
    sub.l   d0,d3                                       ; 26DC6
    bcs.b   loc_26E3A                                   ; 26DC8
    neg.w   d1                                          ; 26DCA
    neg.w   d2                                          ; 26DCC
    cmpi.w  #$200,d3                                    ; 26DCE
    bcc.b   loc_26E3A                                   ; 26DD2
    clr.w   $44(a6)                                     ; 26DD4 alvo_vel_x
    clr.w   $4a(a6)                                     ; 26DD8 alvo_vel_z
    bra.w   loc_26EF6                                   ; 26DDC
loc_26DE0:
    move.w  $2c(a5),d1                                  ; 26DE0
    add.w   d7,d1                                       ; 26DE4
    sub.w   $2c(a6),d1                                  ; 26DE6 x_base
    move.w  $30(a5),d2                                  ; 26DEA
    tst.w   d7                                          ; 26DEE
    bne.b   loc_26DF4                                   ; 26DF0
    addq.w  #$1,d2                                      ; 26DF2
loc_26DF4:
    sub.w   $30(a6),d2                                  ; 26DF4 z_base
    move.w  d2,d3                                       ; 26DF8
    bpl.b   loc_26DFE                                   ; 26DFA
    neg.w   d3                                          ; 26DFC
loc_26DFE:
    cmpi.w  #$3,d3                                      ; 26DFE
    bcc.b   loc_26E3A                                   ; 26E02
    tst.w   d7                                          ; 26E04
    beq.b   loc_26E3A                                   ; 26E06
    bpl.b   loc_26E10                                   ; 26E08
    move.w  d1,d3                                       ; 26E0A
    bmi.b   loc_26E3A                                   ; 26E0C
    bra.b   loc_26E16                                   ; 26E0E
loc_26E10:
    move.w  d1,d3                                       ; 26E10
    bpl.b   loc_26E3A                                   ; 26E12
    neg.w   d3                                          ; 26E14
loc_26E16:
    cmpi.w  #$50,d3                                     ; 26E16
    bcs.b   loc_26E3A                                   ; 26E1A
    tst.b   $64(a6)                                     ; 26E1C espera
    bne.b   loc_26E3A                                   ; 26E20
    move.w  $ed32.w,d4                                  ; 26E22 camera_x
    addi.w  #$a0,d4                                     ; 26E26
    sub.w   $2c(a6),d4                                  ; 26E2A x_base
    bpl.b   loc_26E32                                   ; 26E2E
    neg.w   d4                                          ; 26E30
loc_26E32:
    cmpi.w  #$80,d4                                     ; 26E32
    bcs.w   loc_26FD2                                   ; 26E36
loc_26E3A:
    moveq   #$0,d6                                      ; 26E3A
    tst.w   d7                                          ; 26E3C
    bmi.b   loc_26E46                                   ; 26E3E
    bne.b   loc_26E52                                   ; 26E40
    tst.w   d1                                          ; 26E42
    bpl.b   loc_26E52                                   ; 26E44
loc_26E46:
    bsr.b   sub_26E64                                   ; 26E46
    tst.w   d0                                          ; 26E48
    bmi.w   loc_26FBC                                   ; 26E4A
    bra.w   loc_26EF6                                   ; 26E4E
loc_26E52:
    neg.w   d1                                          ; 26E52
    bsr.b   sub_26E64                                   ; 26E54
    tst.w   d0                                          ; 26E56
    bmi.w   loc_26FBC                                   ; 26E58
    neg.w   $44(a6)                                     ; 26E5C alvo_vel_x
    bra.w   loc_26EF6                                   ; 26E60

sub_26E64:
    tst.w   d1                                          ; 26E64
    bpl.b   sub_26EAE                                   ; 26E66
    tst.b   $64(a6)                                     ; 26E68 espera
    beq.b   loc_26E78                                   ; 26E6C
    bsr.w   sub_26EAE                                   ; 26E6E
    neg.w   $44(a6)                                     ; 26E72 alvo_vel_x
    rts                                                 ; 26E76
loc_26E78:
    neg.w   d1                                          ; 26E78
    cmpi.w  #$10,d1                                     ; 26E7A
    bcc.b   loc_26E8E                                   ; 26E7E
    tst.w   d7                                          ; 26E80
    beq.b   loc_26E8E                                   ; 26E82
    tst.w   d2                                          ; 26E84
    beq.b   sub_26EAE                                   ; 26E86
    bset.b  #$1,d6                                      ; 26E88
    bra.b   loc_26EB2                                   ; 26E8C
loc_26E8E:
    bset.b  #$1,d6                                      ; 26E8E
    move.w  d2,d3                                       ; 26E92
    bpl.b   loc_26E98                                   ; 26E94
    neg.w   d3                                          ; 26E96
loc_26E98:
    tst.b   d7                                          ; 26E98
    beq.b   loc_26EB2                                   ; 26E9A
    cmpi.w  #$10,d3                                     ; 26E9C
    bcs.b   loc_26EAA                                   ; 26EA0
    cmpi.w  #$80,d1                                     ; 26EA2
    bcc.b   loc_26EF2                                   ; 26EA6
    bra.b   loc_26EC2                                   ; 26EA8
loc_26EAA:
    neg.w   d2                                          ; 26EAA
    bra.b   loc_26EB6                                   ; 26EAC

sub_26EAE:
    bset.b  #$0,d6                                      ; 26EAE
loc_26EB2:
    tst.w   d2                                          ; 26EB2
    beq.b   loc_26EC2                                   ; 26EB4
loc_26EB6:
    bpl.b   loc_26EBE                                   ; 26EB6
    bset.b  #$2,d6                                      ; 26EB8
    bra.b   loc_26EC2                                   ; 26EBC
loc_26EBE:
    bset.b  #$3,d6                                      ; 26EBE
loc_26EC2:
    lea.l   loc_198A4.l,a0                              ; 26EC2
    andi.w  #$f,d6                                      ; 26EC8
    add.w   d6,d6                                       ; 26ECC
    add.w   d6,d6                                       ; 26ECE
    adda.w  d6,a0                                       ; 26ED0
    move.w  (a0)+,d0                                    ; 26ED2
    move.w  (a0)+,d6                                    ; 26ED4
    btst.b  #$3,$0.w(a6)                                ; 26ED6 flags
    bne.b   loc_26EE2                                   ; 26EDC
    add.w   d0,d0                                       ; 26EDE
    add.w   d6,d6                                       ; 26EE0
loc_26EE2:
    lsl.w   #$2,d0                                      ; 26EE2
    lsl.w   #$2,d6                                      ; 26EE4
    move.w  d0,$44(a6)                                  ; 26EE6 alvo_vel_x
    move.w  d6,$4a(a6)                                  ; 26EEA alvo_vel_z
    moveq   #$0,d0                                      ; 26EEE
    rts                                                 ; 26EF0
loc_26EF2:
    moveq   #-$1,d0                                     ; 26EF2
    rts                                                 ; 26EF4
loc_26EF6:
    move.b  $58(a6),d0                                  ; 26EF6 colisao
    andi.w  #$c0,d0                                     ; 26EFA
    beq.b   loc_26F1A                                   ; 26EFE
    move.w  $40(a6),d1                                  ; 26F00 vel_x
    btst.b  #$6,d0                                      ; 26F04
    bne.b   loc_26F0C                                   ; 26F08
    neg.w   d1                                          ; 26F0A
loc_26F0C:
    tst.w   d1                                          ; 26F0C
    bmi.b   loc_26F1A                                   ; 26F0E
    cmpi.w  #$41,$66(a6)                                ; 26F10 altura_do_degrau
    bcs.w   loc_27118                                   ; 26F16
loc_26F1A:
    moveq   #$0,d1                                      ; 26F1A
    move.w  $2c(a5),d0                                  ; 26F1C
    sub.w   $2c(a6),d0                                  ; 26F20 x_base
    beq.b   loc_26F48                                   ; 26F24
    tst.w   d0                                          ; 26F26
    bpl.b   loc_26F3A                                   ; 26F28
    bset.b  #$7,$c(a6)                                  ; 26F2A direcao(b7)/costas(b4)
    tst.w   $44(a6)                                     ; 26F30 alvo_vel_x
    bmi.b   loc_26F48                                   ; 26F34
    moveq   #$1,d1                                      ; 26F36
    bra.b   loc_26F48                                   ; 26F38
loc_26F3A:
    bclr.b  #$7,$c(a6)                                  ; 26F3A direcao(b7)/costas(b4)
    tst.w   $44(a6)                                     ; 26F40 alvo_vel_x
    bpl.b   loc_26F48                                   ; 26F44
    moveq   #$1,d1                                      ; 26F46
loc_26F48:
    bset.b  #$4,$c(a6)                                  ; 26F48 direcao(b7)/costas(b4)
    move.w  $30(a5),d0                                  ; 26F4E
    addq.w  #$4,d0                                      ; 26F52
    sub.w   $30(a6),d0                                  ; 26F54 z_base
    bpl.b   loc_26F60                                   ; 26F58
    bclr.b  #$4,$c(a6)                                  ; 26F5A direcao(b7)/costas(b4)
loc_26F60:
    btst.b  #$4,$c(a6)                                  ; 26F60 direcao(b7)/costas(b4)
    beq.b   loc_26F7C                                   ; 26F66
    lea.l   script_27942(pc),a0                         ; 26F68 script_27942
    tst.w   $4a(a6)                                     ; 26F6C alvo_vel_z
    bmi.b   loc_26F76                                   ; 26F70
    tst.w   d1                                          ; 26F72
    beq.b   loc_26F8E                                   ; 26F74
loc_26F76:
    lea.l   script_27996(pc),a0                         ; 26F76 script_27996
    bra.b   loc_26F8E                                   ; 26F7A
loc_26F7C:
    lea.l   script_279EA(pc),a0                         ; 26F7C script_279EA
    tst.w   $4a(a6)                                     ; 26F80 alvo_vel_z
    bpl.b   loc_26F8A                                   ; 26F84
    tst.w   d1                                          ; 26F86
    beq.b   loc_26F8E                                   ; 26F88
loc_26F8A:
    lea.l   script_27A3E(pc),a0                         ; 26F8A script_27A3E
loc_26F8E:
    cmp.b   $25(a6),d1                                  ; 26F8E
    beq.b   loc_26F9C                                   ; 26F92
    neg.b   $23(a6)                                     ; 26F94 passo_do_script
    addq.b  #$5,$23(a6)                                 ; 26F98 passo_do_script
loc_26F9C:
    move.b  d1,$25(a6)                                  ; 26F9C
    move.l  a0,$28(a6)                                  ; 26FA0 script
    tst.w   $44(a6)                                     ; 26FA4 alvo_vel_x
    bne.w   loc_27728                                   ; 26FA8
    tst.w   $4a(a6)                                     ; 26FAC alvo_vel_z
    bne.w   loc_27728                                   ; 26FB0
    addq.b  #$1,$24(a6)                                 ; 26FB4 duracao_do_passo
    bra.w   loc_27728                                   ; 26FB8
loc_26FBC:
    clr.b   $3c(a6)                                     ; 26FBC
    move.w  #$40,d0                                     ; 26FC0
    neg.w   d7                                          ; 26FC4
    move.w  #$c00,$44(a6)                               ; 26FC6 alvo_vel_x
    lea.l   script_27A92(pc),a0                         ; 26FCC script_27A92
    bra.b   loc_26FE6                                   ; 26FD0
loc_26FD2:
    move.b  #$1,$3c(a6)                                 ; 26FD2
    move.w  #$ffa0,d0                                   ; 26FD8
    move.w  #$c00,$44(a6)                               ; 26FDC alvo_vel_x
    lea.l   script_27AE6(pc),a0                         ; 26FE2 script_27AE6
loc_26FE6:
    move.l  a0,$28(a6)                                  ; 26FE6 script
    bclr.b  #$7,$c(a6)                                  ; 26FEA direcao(b7)/costas(b4)
    move.w  #$1000,$42(a6)                              ; 26FF0 acel_x
    tst.w   d7                                          ; 26FF6
    bmi.b   loc_27006                                   ; 26FF8
    bset.b  #$7,$c(a6)                                  ; 26FFA direcao(b7)/costas(b4)
    neg.w   $44(a6)                                     ; 27000 alvo_vel_x
    neg.w   d0                                          ; 27004
loc_27006:
    add.w   $2c(a5),d0                                  ; 27006
    move.w  d0,$3a(a6)                                  ; 2700A
    move.w  $44(a6),$26(a6)                             ; 2700E alvo_vel_x; temporizador
    move.b  #$2,$22(a6)                                 ; 27014 estado
    moveq   #$0,d0                                      ; 2701A
    move.w  d0,$46(a6)                                  ; 2701C vel_z
    move.w  d0,$4a(a6)                                  ; 27020 alvo_vel_z
    move.b  d0,$23(a6)                                  ; 27024 passo_do_script
    move.b  #$1,$24(a6)                                 ; 27028 duracao_do_passo

esqueleto_3_estado_02_investida:
    move.w  $3a(a6),d0                                  ; 2702E
    sub.w   $2c(a6),d0                                  ; 27032 x_base
    tst.w   $26(a6)                                     ; 27036 temporizador
    bmi.b   loc_27042                                   ; 2703A
    tst.w   d0                                          ; 2703C
    bpl.b   loc_27046                                   ; 2703E
    bra.b   loc_27078                                   ; 27040
loc_27042:
    tst.w   d0                                          ; 27042
    bpl.b   loc_27078                                   ; 27044
loc_27046:
    clr.w   $44(a6)                                     ; 27046 alvo_vel_x
    cmpi.b  #$1,$24(a6)                                 ; 2704A duracao_do_passo
    bne.b   loc_27058                                   ; 27050
    move.w  $26(a6),$44(a6)                             ; 27052 temporizador; alvo_vel_x
loc_27058:
    move.b  $58(a6),d0                                  ; 27058 colisao
    andi.w  #$c0,d0                                     ; 2705C
    beq.w   loc_27728                                   ; 27060
    cmpi.w  #$41,$66(a6)                                ; 27064 altura_do_degrau
    bcs.w   loc_27118                                   ; 2706A
    move.b  #$1e,$64(a6)                                ; 2706E espera
    bra.w   loc_26CCE                                   ; 27074
loc_27078:
    tst.b   $3c(a6)                                     ; 27078
    bne.b   loc_27082                                   ; 2707C
    bra.w   loc_26CCE                                   ; 2707E
loc_27082:
    btst.b  #$2,$ec2b.w                                 ; 27082 contador_de_quadros_baixo
    bne.w   loc_2710C                                   ; 27088
    move.b  #$3,$22(a6)                                 ; 2708C estado
    move.w  #$fd00,$4c(a6)                              ; 27092 vel_y
    clr.b   $23(a6)                                     ; 27098 passo_do_script
    move.b  #$1,$24(a6)                                 ; 2709C duracao_do_passo
    lea.l   script_27F4C(pc),a0                         ; 270A2 script_27F4C
    move.l  a0,$28(a6)                                  ; 270A6 script
    bclr.b  #$4,$58(a6)                                 ; 270AA colisao
    clr.b   $25(a6)                                     ; 270B0
    move.w  #$400,$44(a6)                               ; 270B4 alvo_vel_x
    btst.b  #$7,$c(a6)                                  ; 270BA direcao(b7)/costas(b4)
    beq.b   esqueleto_3_estado_03_salto_da_investida    ; 270C0
    neg.w   $44(a6)                                     ; 270C2 alvo_vel_x

esqueleto_3_estado_03_salto_da_investida:
    btst.b  #$4,$58(a6)                                 ; 270C6 colisao
    bne.b   loc_270F6                                   ; 270CC
    tst.b   $25(a6)                                     ; 270CE
    bne.b   loc_270EE                                   ; 270D2
    move.b  $58(a6),d0                                  ; 270D4 colisao
    andi.w  #$c0,d0                                     ; 270D8
    bne.b   loc_270EE                                   ; 270DC
    moveq   #$1,d5                                      ; 270DE
    move.l  a5,-(a7)                                    ; 270E0
    moveq   #$0,d0                                      ; 270E2
    movea.l (a7)+,a5                                    ; 270E4
    tst.b   d0                                          ; 270E6
    beq.w   loc_27728                                   ; 270E8
    bra.b   loc_270F6                                   ; 270EC
loc_270EE:
    clr.w   $40(a6)                                     ; 270EE vel_x
    clr.w   $44(a6)                                     ; 270F2 alvo_vel_x
loc_270F6:
    move.b  #$80,d6                                     ; 270F6
    moveq   #$0,d7                                      ; 270FA
    tst.w   $44(a6)                                     ; 270FC alvo_vel_x
    bmi.w   loc_26CCE                                   ; 27100
    move.b  #$40,d6                                     ; 27104
    bra.w   loc_26CCE                                   ; 27108
loc_2710C:
    move.b  #$5,$22(a6)                                 ; 2710C estado
    lea.l   script_28026(pc),a0                         ; 27112 script_28026
    bra.b   loc_27122                                   ; 27116
loc_27118:
    move.b  #$4,$22(a6)                                 ; 27118 estado
    lea.l   script_27F64(pc),a0                         ; 2711E script_27F64
loc_27122:
    move.l  a0,$28(a6)                                  ; 27122 script
    move.b  #$7,$24(a6)                                 ; 27126 duracao_do_passo
    moveq   #$0,d0                                      ; 2712C
    move.b  d0,$23(a6)                                  ; 2712E passo_do_script
    move.w  d0,$40(a6)                                  ; 27132 vel_x
    move.w  d0,$42(a6)                                  ; 27136 acel_x
    move.w  d0,$44(a6)                                  ; 2713A alvo_vel_x
    move.w  d0,$46(a6)                                  ; 2713E vel_z
    move.w  d0,$4a(a6)                                  ; 27142 alvo_vel_z
    move.w  #$10,$42(a6)                                ; 27146 acel_x
    bclr.b  #$4,$58(a6)                                 ; 2714C colisao

esqueleto_3_estado_04_salto_de_degrau:
    cmpi.b  #$1,$23(a6)                                 ; 27152 passo_do_script
    bcs.w   loc_27728                                   ; 27158
    bne.b   loc_271A8                                   ; 2715C
    cmpi.b  #$1,$24(a6)                                 ; 2715E duracao_do_passo
    bne.w   loc_27728                                   ; 27164
    move.w  #$fa00,d0                                   ; 27168
    cmpi.b  #$4,$22(a6)                                 ; 2716C estado
    beq.b   loc_2719E                                   ; 27172
    move.w  #$f800,$4c(a6)                              ; 27174 vel_y
    bclr.b  #$4,$58(a6)                                 ; 2717A colisao
    move.b  #$19,$22(a6)                                ; 27180 estado
    move.w  #$fe00,$44(a6)                              ; 27186 alvo_vel_x
    btst.b  #$7,$c(a6)                                  ; 2718C direcao(b7)/costas(b4)
    bne.w   loc_27728                                   ; 27192
    neg.w   $44(a6)                                     ; 27196 alvo_vel_x
    bra.w   loc_27728                                   ; 2719A
loc_2719E:
    move.w  d0,$4c(a6)                                  ; 2719E vel_y
    bclr.b  #$4,$58(a6)                                 ; 271A2 colisao
loc_271A8:
    btst.b  #$4,$58(a6)                                 ; 271A8 colisao
    bne.b   loc_271DE                                   ; 271AE
    move.b  #$ff,$24(a6)                                ; 271B0 duracao_do_passo
    move.b  #$2,$23(a6)                                 ; 271B6 passo_do_script
    tst.b   $4c(a6)                                     ; 271BC vel_y
    bmi.b   loc_271C8                                   ; 271C0
    move.b  #$3,$23(a6)                                 ; 271C2 passo_do_script
loc_271C8:
    move.w  #$ff00,d1                                   ; 271C8
    btst.b  #$7,$c(a6)                                  ; 271CC direcao(b7)/costas(b4)
    bne.b   loc_271D6                                   ; 271D2
    neg.w   d1                                          ; 271D4
loc_271D6:
    move.w  d1,$44(a6)                                  ; 271D6 alvo_vel_x
    bra.w   loc_27728                                   ; 271DA
loc_271DE:
    cmpi.b  #$4,$23(a6)                                 ; 271DE passo_do_script
    beq.b   loc_2720E                                   ; 271E4
    move.b  #$4,$22(a6)                                 ; 271E6 estado
    lea.l   script_27F64(pc),a0                         ; 271EC script_27F64
    move.l  a0,$28(a6)                                  ; 271F0 script
    move.b  #$4,$23(a6)                                 ; 271F4 passo_do_script
    move.b  #$7,$24(a6)                                 ; 271FA duracao_do_passo
    moveq   #$0,d0                                      ; 27200
    move.w  d0,$40(a6)                                  ; 27202 vel_x
    move.w  d0,$42(a6)                                  ; 27206 acel_x
    move.w  d0,$44(a6)                                  ; 2720A alvo_vel_x
loc_2720E:
    cmpi.b  #$1,$24(a6)                                 ; 2720E duracao_do_passo
    beq.w   loc_26C46                                   ; 27214
    bra.w   loc_27728                                   ; 27218
loc_2721C:
    move.b  #$19,$22(a6)                                ; 2721C estado
    lea.l   script_27FAC(pc),a0                         ; 27222 script_27FAC
    move.l  a0,$28(a6)                                  ; 27226 script
    move.b  #$1,$24(a6)                                 ; 2722A duracao_do_passo
    moveq   #$0,d0                                      ; 27230
    move.b  d0,$23(a6)                                  ; 27232 passo_do_script
    move.w  d0,$40(a6)                                  ; 27236 vel_x
    move.w  d0,$42(a6)                                  ; 2723A acel_x
    move.w  d0,$44(a6)                                  ; 2723E alvo_vel_x
    move.w  d0,$46(a6)                                  ; 27242 vel_z
    move.w  d0,$48(a6)                                  ; 27246 acel_z
    move.w  d0,$4a(a6)                                  ; 2724A alvo_vel_z

esqueleto_3_estado_25_pulo_contra_montado:
    cmpi.b  #$1,$23(a6)                                 ; 2724E passo_do_script
    bcs.w   loc_27728                                   ; 27254
    bne.b   loc_27270                                   ; 27258
    cmpi.b  #$1,$24(a6)                                 ; 2725A duracao_do_passo
    bne.w   loc_27728                                   ; 27260
    move.w  #$fc00,$4c(a6)                              ; 27264 vel_y
    bclr.b  #$4,$58(a6)                                 ; 2726A colisao
loc_27270:
    btst.b  #$4,$58(a6)                                 ; 27270 colisao
    bne.w   loc_26C46                                   ; 27276
    bra.w   loc_27728                                   ; 2727A

esqueleto_3_estado_26_sem_uso:
    move.w  $ec2a.w,d0                                  ; 2727E contador_de_quadros
    andi.w  #$3,d0                                      ; 27282
    move.b  $f(a6),d1                                   ; 27286 fase_de_decisao
    andi.w  #$3,d1                                      ; 2728A
    cmp.b   d0,d1                                       ; 2728E
    beq.b   loc_27296                                   ; 27290
    moveq   #-$1,d3                                     ; 27292
    rts                                                 ; 27294
loc_27296:
    jsr     sub_0AC94.l                                 ; 27296
    tst.w   d3                                          ; 2729C
    bmi.b   loc_272A6                                   ; 2729E
    move.w  #$10,d3                                     ; 272A0
    rts                                                 ; 272A4
loc_272A6:
    lea.l   tabela_de_alcance_dos_golpes_esqueleto_3(pc),a1; 272A6 tabela_de_alcance_dos_golpes_esqueleto_3
    jmp     ia_escolhe_ataque.l                         ; 272AA
loc_272B0:
    cmpi.w  #$10,d3                                     ; 272B0
    beq.w   loc_2732A                                   ; 272B4
    lea.l   tabela_de_golpes_esqueleto_3(pc),a0         ; 272B8 tabela_de_golpes_esqueleto_3
    add.w   d3,d3                                       ; 272BC
    add.w   d3,d3                                       ; 272BE
    movea.l (a0,d3.w),a0                                ; 272C0
    jmp     (a0)                                        ; 272C4

esqueleto_3_golpe_0:
    cmpi.b  #$11,$22(a6)                                ; 272C6 estado
    beq.b   esqueleto_3_golpe_1                         ; 272CC
    btst.b  #$2,$ec2b.w                                 ; 272CE contador_de_quadros_baixo
    beq.b   loc_272E2                                   ; 272D4
    btst.b  #$3,$ec2b.w                                 ; 272D6 contador_de_quadros_baixo
    bne.w   loc_2721C                                   ; 272DC
    bra.b   esqueleto_3_golpe_4                         ; 272E0
loc_272E2:
    move.b  #$10,$22(a6)                                ; 272E2 estado
    lea.l   script_27B3A(pc),a0                         ; 272E8 script_27B3A
    bra.b   loc_27354                                   ; 272EC

esqueleto_3_golpe_1:
    move.b  #$12,$22(a6)                                ; 272EE estado
    lea.l   script_27C3E(pc),a0                         ; 272F4 script_27C3E
    bra.b   loc_27354                                   ; 272F8

esqueleto_3_golpe_2:
    move.b  #$13,$22(a6)                                ; 272FA estado
    lea.l   script_27CD8(pc),a0                         ; 27300 script_27CD8
    bra.b   loc_27354                                   ; 27304

esqueleto_3_golpe_3:
    move.b  #$14,$22(a6)                                ; 27306 estado
    lea.l   script_27D38(pc),a0                         ; 2730C script_27D38
    bra.b   loc_27354                                   ; 27310

esqueleto_3_golpe_4:
    move.b  #$15,$22(a6)                                ; 27312 estado
    lea.l   script_27D8C(pc),a0                         ; 27318 script_27D8C
    bra.b   loc_27354                                   ; 2731C

esqueleto_3_golpe_5:
    move.b  #$16,$22(a6)                                ; 2731E estado
    lea.l   script_27E26(pc),a0                         ; 27324 script_27E26
    bra.b   loc_27354                                   ; 27328
loc_2732A:
    move.w  a6,-(a7)                                    ; 2732A
    lea.l   $80(a6),a6                                  ; 2732C objeto_acoplado
    move.b  #$73,$b(a6)                                 ; 27330 paleta
    jsr     libera_paleta.l                             ; 27336 Libera a linha de paleta do objeto.
    jsr     aloca_paleta.l                              ; 2733C Procura ou carrega a paleta +$0B numa das linhas do hardware.
    movea.w (a7)+,a6                                    ; 27342
    move.b  #$18,$22(a6)                                ; 27344 estado
    bchg.b  #$7,$c(a6)                                  ; 2734A direcao(b7)/costas(b4)
    lea.l   script_27E92(pc),a0                         ; 27350 script_27E92
loc_27354:
    move.l  a0,$28(a6)                                  ; 27354 script
    move.b  #$1,$24(a6)                                 ; 27358 duracao_do_passo
    moveq   #$0,d0                                      ; 2735E
    move.b  d0,$23(a6)                                  ; 27360 passo_do_script
    move.w  d0,$40(a6)                                  ; 27364 vel_x
    move.w  d0,$42(a6)                                  ; 27368 acel_x
    move.w  d0,$44(a6)                                  ; 2736C alvo_vel_x
    move.w  d0,$46(a6)                                  ; 27370 vel_z
    move.w  d0,$48(a6)                                  ; 27374 acel_z
    move.w  d0,$4a(a6)                                  ; 27378 alvo_vel_z
    move.b  #$98,$3e(a6)                                ; 2737C som_do_golpe

esqueleto_3_estado_16_ataque_1:
    tst.b   $23(a6)                                     ; 27382 passo_do_script
    bne.w   loc_27728                                   ; 27386
    cmpi.b  #$2,$24(a6)                                 ; 2738A duracao_do_passo
    bcs.w   loc_27728                                   ; 27390
    beq.w   loc_26C46                                   ; 27394
    bsr.w   esqueleto_3_estado_26_sem_uso               ; 27398
    tst.w   d3                                          ; 2739C
    bpl.w   loc_272B0                                   ; 2739E
    bra.w   loc_27728                                   ; 273A2

esqueleto_3_estado_24_ataque_giratorio:
    bset.b  #$7,$d(a6)                                  ; 273A6
    tst.b   $23(a6)                                     ; 273AC passo_do_script
    bne.b   loc_273CE                                   ; 273B0
    cmpi.b  #$2,$24(a6)                                 ; 273B2 duracao_do_passo
    bcs.w   loc_27728                                   ; 273B8
    beq.w   loc_26C46                                   ; 273BC
    bsr.w   esqueleto_3_estado_26_sem_uso               ; 273C0
    tst.w   d3                                          ; 273C4
    bpl.w   loc_272B0                                   ; 273C6
    bra.w   loc_27728                                   ; 273CA
loc_273CE:
    cmpi.b  #$a,$23(a6)                                 ; 273CE passo_do_script
    bne.w   loc_27728                                   ; 273D4
    cmpi.b  #$2,$24(a6)                                 ; 273D8 duracao_do_passo
    bcc.w   loc_27728                                   ; 273DE
    move.w  a6,-(a7)                                    ; 273E2
    lea.l   $80(a6),a6                                  ; 273E4 objeto_acoplado
    move.b  #$0,$b(a6)                                  ; 273E8 paleta
    jsr     libera_paleta.l                             ; 273EE Libera a linha de paleta do objeto.
    jsr     aloca_paleta.l                              ; 273F4 Procura ou carrega a paleta +$0B numa das linhas do hardware.
    movea.w (a7)+,a6                                    ; 273FA
    bra.w   loc_27728                                   ; 273FC

esqueleto_3_reacao_00:
    cmpi.b  #$2,$7b(a6)                                 ; 27400 vulnerabilidade
    bcc.w   esqueleto_3_reacao_04                       ; 27406
    tst.b   $70(a6)                                     ; 2740A energia
    beq.w   esqueleto_3_reacao_04                       ; 2740E
    moveq   #-$5a,d0                                    ; 27412
    tst.b   $7b(a6)                                     ; 27414 vulnerabilidade
    bne.b   esqueleto_3_reacao_01                       ; 27418
    move.b  #$6,$22(a6)                                 ; 2741A estado
    lea.l   script_280A0(pc),a0                         ; 27420 script_280A0
    bra.b   loc_27454                                   ; 27424

esqueleto_3_reacao_01:
    moveq   #-$5a,d0                                    ; 27426
    move.b  #$2,$79(a6)                                 ; 27428 golpe_recebido
    move.b  #$7,$22(a6)                                 ; 2742E estado
    lea.l   script_280C4(pc),a0                         ; 27434 script_280C4
    bra.b   loc_27454                                   ; 27438

esqueleto_3_reacao_02:
    moveq   #-$6c,d0                                    ; 2743A
    move.b  #$8,$22(a6)                                 ; 2743C estado
    lea.l   script_280F4(pc),a0                         ; 27442 script_280F4
    bra.b   loc_27454                                   ; 27446

esqueleto_3_reacao_03:
    moveq   #-$6c,d0                                    ; 27448
    move.b  #$9,$22(a6)                                 ; 2744A estado
    lea.l   script_280F4(pc),a0                         ; 27450 script_280F4
loc_27454:
    move.b  $79(a6),$7b(a6)                             ; 27454 golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                     ; 2745A golpe_recebido
    move.l  a0,$28(a6)                                  ; 2745E script
    jsr     toca_som.l                                  ; 27462 Poe o comando D0 na fila $EC40.
    clr.b   $23(a6)                                     ; 27468 passo_do_script
    move.b  #$1,$24(a6)                                 ; 2746C duracao_do_passo
    moveq   #$0,d0                                      ; 27472
    move.w  d0,$40(a6)                                  ; 27474 vel_x
    move.w  d0,$44(a6)                                  ; 27478 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 2747C vel_z
    move.w  d0,$4a(a6)                                  ; 27480 alvo_vel_z
    move.b  $7a(a6),d0                                  ; 27484
    jmp     desconta_energia.l                          ; 27488

esqueleto_3_estado_06_atingido_1:
    tst.b   $23(a6)                                     ; 2748E passo_do_script
    bne.w   loc_27728                                   ; 27492
    cmpi.b  #$2,$24(a6)                                 ; 27496 duracao_do_passo
    bne.w   loc_27728                                   ; 2749C
    clr.b   $7b(a6)                                     ; 274A0 vulnerabilidade
    bra.w   loc_26C46                                   ; 274A4

esqueleto_3_reacao_04:
    move.b  #$ff,$79(a6)                                ; 274A8 golpe_recebido
    move.b  #$a,$22(a6)                                 ; 274AE estado
    lea.l   script_28118(pc),a0                         ; 274B4 script_28118
    bra.b   loc_274CA                                   ; 274B8
    move.b  #$ff,$79(a6)                                ; 274BA golpe_recebido
    move.b  #$b,$22(a6)                                 ; 274C0 estado
    lea.l   script_28118(pc),a0                         ; 274C6 script_28118
loc_274CA:
    move.b  $79(a6),$7b(a6)                             ; 274CA golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                     ; 274D0 golpe_recebido
    move.l  a0,$28(a6)                                  ; 274D4 script
    clr.b   $23(a6)                                     ; 274D8 passo_do_script
    move.b  #$1,$24(a6)                                 ; 274DC duracao_do_passo
    moveq   #$0,d0                                      ; 274E2
    move.w  d0,$46(a6)                                  ; 274E4 vel_z
    move.w  d0,$4a(a6)                                  ; 274E8 alvo_vel_z
    move.w  #$fd00,d1                                   ; 274EC
    btst.b  #$7,$c(a6)                                  ; 274F0 direcao(b7)/costas(b4)
    beq.b   loc_274FA                                   ; 274F6
    neg.w   d1                                          ; 274F8
loc_274FA:
    move.w  #$fc00,$4c(a6)                              ; 274FA vel_y
    move.w  d1,$40(a6)                                  ; 27500 vel_x
    move.w  d1,$44(a6)                                  ; 27504 alvo_vel_x
    bclr.b  #$4,$58(a6)                                 ; 27508 colisao
    move.b  $7a(a6),d0                                  ; 2750E
    jsr     desconta_energia.l                          ; 27512 Desconta D0 da energia +$70.
    moveq   #-$5a,d0                                    ; 27518
    jsr     toca_som.l                                  ; 2751A Poe o comando D0 na fila $EC40.
    tst.b   $70(a6)                                     ; 27520 energia
    bne.b   loc_27528                                   ; 27524
    moveq   #$4a,d0                                     ; 27526
loc_27528:
    jmp     toca_som.l                                  ; 27528

esqueleto_3_estado_10_derrubado_1:
    btst.b  #$4,$58(a6)                                 ; 2752E colisao
    bne.w   loc_275DA                                   ; 27534
    bra.w   loc_27728                                   ; 27538

esqueleto_3_reacao_06:
    move.b  #$ff,$7b(a6)                                ; 2753C vulnerabilidade
    clr.b   $79(a6)                                     ; 27542 golpe_recebido
    move.b  #$c,$22(a6)                                 ; 27546 estado
    lea.l   script_28160(pc),a0                         ; 2754C script_28160
    move.l  a0,$28(a6)                                  ; 27550 script
    clr.b   $23(a6)                                     ; 27554 passo_do_script
    move.b  #$d,$24(a6)                                 ; 27558 duracao_do_passo
    moveq   #$0,d0                                      ; 2755E
    move.w  d0,$40(a6)                                  ; 27560 vel_x
    move.w  d0,$44(a6)                                  ; 27564 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 27568 vel_z
    move.w  d0,$4a(a6)                                  ; 2756C alvo_vel_z
    rts                                                 ; 27570

esqueleto_3_estado_12_arremessado:
    cmpi.b  #$4,$23(a6)                                 ; 27572 passo_do_script
    beq.b   loc_275AA                                   ; 27578
    bcs.w   loc_27728                                   ; 2757A
    btst.b  #$4,$58(a6)                                 ; 2757E colisao
    beq.w   loc_27728                                   ; 27584
    moveq   #$4,d0                                      ; 27588
    jsr     desconta_energia.l                          ; 2758A Desconta D0 da energia +$70.
    bchg.b  #$7,$c(a6)                                  ; 27590 direcao(b7)/costas(b4)
    tst.b   $70(a6)                                     ; 27596 energia
    bne.w   loc_275DA                                   ; 2759A
    moveq   #$4a,d0                                     ; 2759E
    jsr     toca_som.l                                  ; 275A0 Poe o comando D0 na fila $EC40.
    bra.w   loc_275DA                                   ; 275A6
loc_275AA:
    move.w  #$ffe0,d0                                   ; 275AA
    move.w  #$fd00,d1                                   ; 275AE
    btst.b  #$7,$c(a6)                                  ; 275B2 direcao(b7)/costas(b4)
    beq.b   loc_275BE                                   ; 275B8
    neg.w   d0                                          ; 275BA
    neg.w   d1                                          ; 275BC
loc_275BE:
    add.w   d0,$10(a6)                                  ; 275BE x
    subi.w  #$30,$18(a6)                                ; 275C2 y
    move.w  #$fe00,$4c(a6)                              ; 275C8 vel_y
    move.w  d1,$40(a6)                                  ; 275CE vel_x
    move.w  d1,$44(a6)                                  ; 275D2 alvo_vel_x
    bra.w   loc_27728                                   ; 275D6
loc_275DA:
    move.b  #$1,$eca5.w                                 ; 275DA
    tst.b   $70(a6)                                     ; 275E0 energia
    beq.w   sub_2763E                                   ; 275E4
    move.b  #$ff,$7b(a6)                                ; 275E8 vulnerabilidade
    clr.b   $79(a6)                                     ; 275EE golpe_recebido
    move.b  #$d,$22(a6)                                 ; 275F2 estado
    lea.l   script_281C0(pc),a0                         ; 275F8 script_281C0
    move.l  a0,$28(a6)                                  ; 275FC script
    clr.b   $23(a6)                                     ; 27600 passo_do_script
    move.b  #$1,$24(a6)                                 ; 27604 duracao_do_passo
    moveq   #$0,d0                                      ; 2760A
    move.w  d0,$40(a6)                                  ; 2760C vel_x
    move.w  d0,$44(a6)                                  ; 27610 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 27614 vel_z
    move.w  d0,$4a(a6)                                  ; 27618 alvo_vel_z
    moveq   #-$69,d0                                    ; 2761C
    jmp     toca_som.l                                  ; 2761E

esqueleto_3_estado_13_levantando:
    tst.b   $23(a6)                                     ; 27624 passo_do_script
    bne.w   loc_27728                                   ; 27628
    cmpi.b  #$2,$24(a6)                                 ; 2762C duracao_do_passo
    bne.w   loc_27728                                   ; 27632
    clr.b   $7b(a6)                                     ; 27636 vulnerabilidade
    bra.w   loc_26C46                                   ; 2763A

sub_2763E:
    move.b  #$ff,$7b(a6)                                ; 2763E vulnerabilidade
    clr.b   $79(a6)                                     ; 27644 golpe_recebido
    move.b  #$e,$22(a6)                                 ; 27648 estado
    lea.l   script_281F0(pc),a0                         ; 2764E script_281F0
    move.l  a0,$28(a6)                                  ; 27652 script
    clr.b   $23(a6)                                     ; 27656 passo_do_script
    move.b  #$1,$24(a6)                                 ; 2765A duracao_do_passo
    moveq   #$0,d0                                      ; 27660
    move.w  d0,$40(a6)                                  ; 27662 vel_x
    move.w  d0,$44(a6)                                  ; 27666 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 2766A vel_z
    move.w  d0,$4a(a6)                                  ; 2766E alvo_vel_z
    subq.w  #$1,$ed5a.w                                 ; 27672 inimigos_vivos
    moveq   #-$69,d0                                    ; 27676
    jmp     toca_som.l                                  ; 27678

esqueleto_3_estado_14_morrendo:
    cmpi.b  #$2,$24(a6)                                 ; 2767E duracao_do_passo
    bne.w   loc_27728                                   ; 27684
    bra.w   loc_27714                                   ; 27688
    move.b  #$ff,$7b(a6)                                ; 2768C vulnerabilidade
    clr.b   $79(a6)                                     ; 27692 golpe_recebido
    move.b  #$f,$22(a6)                                 ; 27696 estado
    lea.l   script_28208(pc),a0                         ; 2769C script_28208
    move.l  a0,$28(a6)                                  ; 276A0 script
    clr.b   $23(a6)                                     ; 276A4 passo_do_script
    move.b  #$1,$24(a6)                                 ; 276A8 duracao_do_passo
    moveq   #$0,d0                                      ; 276AE
    move.w  d0,$40(a6)                                  ; 276B0 vel_x
    move.w  d0,$44(a6)                                  ; 276B4 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 276B8 vel_z
    move.w  d0,$4a(a6)                                  ; 276BC alvo_vel_z
    subq.w  #$1,$ed5a.w                                 ; 276C0 inimigos_vivos
    move.b  $b(a6),$3f(a6)                              ; 276C4 paleta; variante
    move.b  #$1e,$26(a6)                                ; 276CA temporizador
    rts                                                 ; 276D0

esqueleto_3_estado_15_sumindo:
    btst.b  #$3,$0.w(a6)                                ; 276D2 flags
    beq.b   loc_27714                                   ; 276D8
    tst.b   $26(a6)                                     ; 276DA temporizador
    beq.w   loc_27728                                   ; 276DE
    subq.b  #$1,$26(a6)                                 ; 276E2 temporizador
    bne.b   loc_276F0                                   ; 276E6
    move.b  #$72,$b(a6)                                 ; 276E8 paleta
    bra.b   loc_27704                                   ; 276EE
loc_276F0:
    move.b  $3f(a6),$b(a6)                              ; 276F0 variante; paleta
    btst.b  #$0,$26(a6)                                 ; 276F6 temporizador
    bne.b   loc_27704                                   ; 276FC
    move.b  #$0,$b(a6)                                  ; 276FE paleta
loc_27704:
    jsr     libera_paleta.l                             ; 27704 Libera a linha de paleta do objeto.
    jsr     aloca_paleta.l                              ; 2770A Procura ou carrega a paleta +$0B numa das linhas do hardware.
    bra.w   loc_27728                                   ; 27710
loc_27714:
    clr.b   $7b(a6)                                     ; 27714 vulnerabilidade
    clr.w   $0.w(a6)                                    ; 27718 flags
    jsr     libera_paleta.l                             ; 2771C Libera a linha de paleta do objeto.
    jmp     oculta_sprite.l                             ; 27722
loc_27728:
    jsr     acelera_x.l                                 ; 27728 Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z.l                                 ; 2772E Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade.l                                 ; 27734 Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao.l                           ; 2773A Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     colisao_cenario.l                           ; 27740 Compara com o mapa de alturas.
    jsr     ia_distancias.l                             ; 27746 Distancia ao quadrado ate cada jogador e escolha do alvo.
    jsr     script_com_caixa_salvando.l                 ; 2774C Salva a posicao base e cai em $BD66.
    jsr     toca_som_do_golpe.l                         ; 27752 Toca +$3E no segundo passo do script.
    cmpi.b  #$17,$22(a6)                                ; 27758 estado
    beq.b   loc_27782                                   ; 2775E
    jsr     sub_0ADB2.l                                 ; 27760
    tst.b   d0                                          ; 27766
    beq.b   loc_27790                                   ; 27768
    cmpi.b  #$10,$22(a6)                                ; 2776A estado
    bne.b   loc_27782                                   ; 27770
    move.b  #$11,$22(a6)                                ; 27772 estado
    lea.l   script_27BC4(pc),a0                         ; 27778 script_27BC4
    move.l  a0,$28(a6)                                  ; 2777C script
    bra.b   loc_27790                                   ; 27780
loc_27782:
    cmpi.b  #$3,$22(a6)                                 ; 27782 estado
    bne.b   loc_27790                                   ; 27788
    move.b  #$1,$25(a6)                                 ; 2778A
loc_27790:
    cmpi.b  #$e,$22(a6)                                 ; 27790 estado
    bne.b   loc_277A6                                   ; 27796
    btst.b  #$0,$24(a6)                                 ; 27798 duracao_do_passo
    beq.b   loc_277A6                                   ; 2779E
    jmp     oculta_sprite.l                             ; 277A0
loc_277A6:
    jmp     desenha_base_centro.l                       ; 277A6
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 277AC
    dc.w    $4E71,$4E71,$4E71,$4E71                     ; 277BC
loc_277C4:
    dc.w    $5100,$3100,$4100,$2100,$0400,$3900,$2900,$4900; 277C4
tabela_de_estados_esqueleto_3:
    dc.l    esqueleto_3_estado_00_parado
    dc.l    esqueleto_3_estado_01_perseguindo
    dc.l    esqueleto_3_estado_02_investida
    dc.l    esqueleto_3_estado_03_salto_da_investida
    dc.l    esqueleto_3_estado_04_salto_de_degrau
    dc.l    esqueleto_3_estado_04_salto_de_degrau
    dc.l    esqueleto_3_estado_06_atingido_1
    dc.l    esqueleto_3_estado_06_atingido_1
    dc.l    esqueleto_3_estado_06_atingido_1
    dc.l    esqueleto_3_estado_06_atingido_1
    dc.l    esqueleto_3_estado_10_derrubado_1
    dc.l    esqueleto_3_estado_10_derrubado_1
    dc.l    esqueleto_3_estado_12_arremessado
    dc.l    esqueleto_3_estado_13_levantando
    dc.l    esqueleto_3_estado_14_morrendo
    dc.l    esqueleto_3_estado_15_sumindo
    dc.l    esqueleto_3_estado_16_ataque_1
    dc.l    esqueleto_3_estado_16_ataque_1
    dc.l    esqueleto_3_estado_16_ataque_1
    dc.l    esqueleto_3_estado_16_ataque_1
    dc.l    esqueleto_3_estado_16_ataque_1
    dc.l    esqueleto_3_estado_16_ataque_1
    dc.l    esqueleto_3_estado_16_ataque_1
    dc.l    esqueleto_3_estado_16_ataque_1
    dc.l    esqueleto_3_estado_24_ataque_giratorio
    dc.l    esqueleto_3_estado_25_pulo_contra_montado
    dc.l    esqueleto_3_estado_26_sem_uso
tabela_de_reacoes_esqueleto_3:
    dc.l    esqueleto_3_reacao_00
    dc.l    esqueleto_3_reacao_01
    dc.l    esqueleto_3_reacao_02
    dc.l    esqueleto_3_reacao_03
    dc.l    esqueleto_3_reacao_04
    dc.l    esqueleto_3_reacao_04
    dc.l    esqueleto_3_reacao_06
    dc.l    esqueleto_3_reacao_06
    dc.l    esqueleto_3_reacao_06
    dc.l    esqueleto_3_reacao_06
    dc.l    esqueleto_3_reacao_06
tabela_de_alcance_dos_golpes_esqueleto_3:
    dc.w    $0002,$7B3A,$0002,$7C3E,$0002,$7CD8,$0002,$7D38; 2786C
    dc.w    $0002,$7D8C,$0002,$7E26,$0002,$7D8C         ; 2787C
tabela_de_golpes_esqueleto_3:
    dc.l    esqueleto_3_golpe_0
    dc.l    esqueleto_3_golpe_1
    dc.l    esqueleto_3_golpe_2
    dc.l    esqueleto_3_golpe_3
    dc.l    esqueleto_3_golpe_4
    dc.l    esqueleto_3_golpe_5
    dc.l    esqueleto_3_golpe_4
    dc.w    $0005,$0800,$0000,$0010,$0359,$0800,$0000,$0010; 278A4
    dc.w    $0355,$0800,$0000,$0010,$0356,$0800,$0000,$0010; 278B4
    dc.w    $0357,$0800,$0000,$0010,$0358,$0000,$00FF,$0000; 278C4
    dc.w    $0000                                       ; 278D4
script_278D6:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $08,$00,$FF,$FC,$00,$02,$04,$04,$FE,$FE,$03,$0C     ; dur 8 dx -4 dy 2 quadro 780
    dc.b    $08,$00,$00,$00,$FF,$FD,$00,$00,$03,$03,$03,$4E     ; dur 8 dx 0 dy -3 quadro 846
    dc.b    $08,$00,$00,$04,$00,$00,$FC,$FC,$00,$00,$03,$4F     ; dur 8 dx 4 dy 0 quadro 847
    dc.b    $08,$00,$00,$00,$00,$00,$00,$00,$00,$00,$03,$50     ; dur 8 dx 0 dy 0 quadro 848
    dc.b    $08,$00,$FF,$FA,$00,$00,$06,$06,$00,$00,$03,$51     ; dur 8 dx -6 dy 0 quadro 849
    dc.b    $08,$00,$FF,$F9,$FF,$FF,$07,$07,$01,$01,$03,$52     ; dur 8 dx -7 dy -1 quadro 850
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 27920
script_2792A:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $10,$01,$00,$08,$00,$00,$EE,$02,$CE,$00,$03,$17     ; dur 16 dx 8 dy 0 quadro 791
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 27938
script_27942:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $05,$01,$00,$08,$00,$00,$EE,$02,$CE,$00,$03,$17     ; dur 5 dx 8 dy 0 quadro 791
    dc.b    $04,$01,$00,$09,$00,$00,$ED,$01,$CE,$00,$03,$18     ; dur 4 dx 9 dy 0 quadro 792
    dc.b    $04,$01,$00,$08,$00,$03,$EE,$02,$CB,$FD,$03,$19     ; dur 4 dx 8 dy 3 quadro 793
    dc.b    $05,$01,$00,$08,$00,$07,$EE,$02,$C7,$F9,$03,$1A     ; dur 5 dx 8 dy 7 quadro 794
    dc.b    $04,$01,$00,$09,$00,$05,$ED,$01,$C9,$FB,$03,$1B     ; dur 4 dx 9 dy 5 quadro 795
    dc.b    $04,$01,$00,$08,$00,$02,$EE,$02,$CC,$FE,$03,$1C     ; dur 4 dx 8 dy 2 quadro 796
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2798C
script_27996:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $04,$01,$00,$08,$00,$02,$EE,$02,$CC,$FE,$03,$1C     ; dur 4 dx 8 dy 2 quadro 796
    dc.b    $04,$01,$00,$09,$00,$05,$ED,$01,$C9,$FB,$03,$1B     ; dur 4 dx 9 dy 5 quadro 795
    dc.b    $05,$01,$00,$08,$00,$07,$EE,$02,$C7,$F9,$03,$1A     ; dur 5 dx 8 dy 7 quadro 794
    dc.b    $04,$01,$00,$08,$00,$03,$EE,$02,$CB,$FD,$03,$19     ; dur 4 dx 8 dy 3 quadro 793
    dc.b    $04,$01,$00,$09,$00,$00,$ED,$01,$CE,$00,$03,$18     ; dur 4 dx 9 dy 0 quadro 792
    dc.b    $05,$01,$00,$08,$00,$00,$EE,$02,$CE,$00,$03,$17     ; dur 5 dx 8 dy 0 quadro 791
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 279E0
script_279EA:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $05,$01,$00,$00,$00,$07,$F6,$0A,$C7,$F9,$03,$0B     ; dur 5 dx 0 dy 7 quadro 779
    dc.b    $04,$01,$00,$00,$00,$02,$F6,$0A,$CC,$FE,$03,$06     ; dur 4 dx 0 dy 2 quadro 774
    dc.b    $04,$01,$00,$01,$00,$03,$F5,$09,$CB,$FD,$03,$07     ; dur 4 dx 1 dy 3 quadro 775
    dc.b    $05,$01,$FF,$FE,$00,$06,$F8,$0C,$C8,$FA,$03,$08     ; dur 5 dx -2 dy 6 quadro 776
    dc.b    $04,$01,$00,$00,$00,$04,$F6,$0A,$CA,$FC,$03,$09     ; dur 4 dx 0 dy 4 quadro 777
    dc.b    $04,$01,$00,$01,$00,$05,$F5,$09,$C9,$FB,$03,$0A     ; dur 4 dx 1 dy 5 quadro 778
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 27A34
script_27A3E:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $04,$01,$00,$01,$00,$05,$F5,$09,$C9,$FB,$03,$0A     ; dur 4 dx 1 dy 5 quadro 778
    dc.b    $04,$01,$00,$00,$00,$04,$F6,$0A,$CA,$FC,$03,$09     ; dur 4 dx 0 dy 4 quadro 777
    dc.b    $05,$01,$FF,$FE,$00,$06,$F8,$0C,$C8,$FA,$03,$08     ; dur 5 dx -2 dy 6 quadro 776
    dc.b    $04,$01,$00,$01,$00,$03,$F5,$09,$CB,$FD,$03,$07     ; dur 4 dx 1 dy 3 quadro 775
    dc.b    $04,$01,$00,$00,$00,$02,$F6,$0A,$CC,$FE,$03,$06     ; dur 4 dx 0 dy 2 quadro 774
    dc.b    $05,$01,$00,$00,$00,$07,$F6,$0A,$C7,$F9,$03,$0B     ; dur 5 dx 0 dy 7 quadro 779
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 27A88
script_27A92:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $03,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$1D     ; dur 3 dx 0 dy 0 quadro 797
    dc.b    $03,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$1E     ; dur 3 dx 0 dy 0 quadro 798
    dc.b    $06,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$1F     ; dur 6 dx 0 dy 0 quadro 799
    dc.b    $03,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$20     ; dur 3 dx 0 dy 0 quadro 800
    dc.b    $03,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$21     ; dur 3 dx 0 dy 0 quadro 801
    dc.b    $06,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$22     ; dur 6 dx 0 dy 0 quadro 802
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 27ADC
script_27AE6:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $02,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$1D     ; dur 2 dx 0 dy 0 quadro 797
    dc.b    $02,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$1E     ; dur 2 dx 0 dy 0 quadro 798
    dc.b    $05,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$1F     ; dur 5 dx 0 dy 0 quadro 799
    dc.b    $02,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$20     ; dur 2 dx 0 dy 0 quadro 800
    dc.b    $02,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$21     ; dur 2 dx 0 dy 0 quadro 801
    dc.b    $05,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$22     ; dur 5 dx 0 dy 0 quadro 802
    dc.w    $FFFF,$0104,$0003,$0030,$C4E0               ; 27B30
script_27B3A:
* script de 12 bytes por passo, 8 passos
    dc.w    8
    dc.b    $0A,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$0C     ; dur 10 dx 4 dy 2 quadro 780
    dc.b    $04,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$0C     ; dur 4 dx 4 dy 2 quadro 780
    dc.b    $04,$01,$00,$11,$00,$02,$E5,$F9,$CC,$FE,$03,$0D     ; dur 4 dx 17 dy 2 quadro 781
    dc.b    $01,$01,$00,$01,$00,$02,$F5,$09,$CC,$FE,$03,$0E     ; dur 1 dx 1 dy 2 quadro 782
    dc.b    $03,$01,$00,$01,$00,$02,$F5,$09,$CC,$FE,$03,$0E     ; dur 3 dx 1 dy 2 quadro 782
    dc.b    $04,$01,$00,$01,$00,$02,$F5,$09,$CC,$FE,$03,$0E     ; dur 4 dx 1 dy 2 quadro 782
    dc.b    $04,$01,$00,$11,$00,$02,$E5,$F9,$CC,$FE,$03,$0D     ; dur 4 dx 17 dy 2 quadro 781
    dc.b    $02,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$0C     ; dur 2 dx 4 dy 2 quadro 780
    dc.w    $8000,$0000,$8000,$0000,$835A,$07D8,$835B,$1BEA; 27B9C
    dc.w    $835B,$1BEA,$8000,$0000,$8000,$0000,$8000,$0000; 27BAC
    dc.w    $0104,$0003,$002D,$C4E0                     ; 27BBC
script_27BC4:
* script de 12 bytes por passo, 7 passos
    dc.w    7
    dc.b    $1E,$01,$FF,$F7,$00,$02,$FF,$13,$CC,$FE,$03,$0F     ; dur 30 dx -9 dy 2 quadro 783
    dc.b    $04,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$0C     ; dur 4 dx 4 dy 2 quadro 780
    dc.b    $04,$01,$00,$11,$00,$02,$E5,$F9,$CC,$FE,$03,$0D     ; dur 4 dx 17 dy 2 quadro 781
    dc.b    $01,$01,$00,$01,$00,$02,$F5,$09,$CC,$FE,$03,$0E     ; dur 1 dx 1 dy 2 quadro 782
    dc.b    $03,$01,$00,$01,$00,$02,$F5,$09,$CC,$FE,$03,$0E     ; dur 3 dx 1 dy 2 quadro 782
    dc.b    $04,$01,$FF,$F7,$00,$02,$FF,$13,$CC,$FE,$03,$0F     ; dur 4 dx -9 dy 2 quadro 783
    dc.b    $02,$01,$FF,$F7,$00,$02,$FF,$13,$CC,$FE,$03,$0F     ; dur 2 dx -9 dy 2 quadro 783
    dc.w    $8000,$0000,$8000,$0000,$835A,$07D8,$835B,$1BEA; 27C1A
    dc.w    $835B,$1BEA,$835C,$02E8,$8000,$0000,$0204,$0002; 27C2A
    dc.w    $0033,$C4E0                                 ; 27C3A
script_27C3E:
* script de 12 bytes por passo, 9 passos
    dc.w    9
    dc.b    $1E,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$0C     ; dur 30 dx 4 dy 2 quadro 780
    dc.b    $04,$01,$00,$00,$00,$02,$F6,$0A,$CC,$FE,$03,$10     ; dur 4 dx 0 dy 2 quadro 784
    dc.b    $01,$01,$00,$15,$00,$02,$E1,$F5,$CC,$FE,$03,$11     ; dur 1 dx 21 dy 2 quadro 785
    dc.b    $03,$01,$00,$15,$00,$02,$E1,$F5,$CC,$FE,$03,$11     ; dur 3 dx 21 dy 2 quadro 785
    dc.b    $04,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$12     ; dur 4 dx 4 dy 2 quadro 786
    dc.b    $04,$01,$FF,$F4,$00,$02,$02,$16,$CC,$FE,$03,$13     ; dur 4 dx -12 dy 2 quadro 787
    dc.b    $04,$01,$FF,$F4,$00,$02,$02,$16,$CC,$FE,$03,$14     ; dur 4 dx -12 dy 2 quadro 788
    dc.b    $04,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$0C     ; dur 4 dx 4 dy 2 quadro 780
    dc.b    $02,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$0C     ; dur 2 dx 4 dy 2 quadro 780
    dc.w    $8000,$0000,$835D,$F2E1,$835E,$00EF,$835E,$00EF; 27CAC
    dc.w    $835F,$22E1,$8360,$FED8,$8361,$EBD6,$8362,$E8CB; 27CBC
    dc.w    $8000,$0000,$0304,$0003,$0026,$C4E0         ; 27CCC
script_27CD8:
* script de 12 bytes por passo, 7 passos
    dc.w    7
    dc.b    $3C,$01,$FF,$FB,$00,$02,$FB,$0F,$CC,$FE,$03,$37     ; dur 60 dx -5 dy 2 quadro 823
    dc.b    $04,$01,$FF,$FB,$00,$02,$FB,$0F,$CC,$FE,$03,$37     ; dur 4 dx -5 dy 2 quadro 823
    dc.b    $02,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$38     ; dur 2 dx 4 dy 2 quadro 824
    dc.b    $01,$01,$00,$06,$00,$02,$F0,$04,$CC,$FE,$03,$39     ; dur 1 dx 6 dy 2 quadro 825
    dc.b    $07,$01,$00,$06,$00,$02,$F0,$04,$CC,$FE,$03,$39     ; dur 7 dx 6 dy 2 quadro 825
    dc.b    $04,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$38     ; dur 4 dx 4 dy 2 quadro 824
    dc.b    $04,$01,$FF,$FB,$00,$02,$FB,$0F,$CC,$FE,$03,$37     ; dur 4 dx -5 dy 2 quadro 823
    dc.w    $FFFF,$0404,$0002,$0026,$C4E0               ; 27D2E
script_27D38:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $3C,$01,$FF,$FB,$00,$02,$FB,$0F,$CC,$FE,$03,$37     ; dur 60 dx -5 dy 2 quadro 823
    dc.b    $02,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$38     ; dur 2 dx 4 dy 2 quadro 824
    dc.b    $01,$01,$00,$06,$00,$02,$F0,$04,$CC,$FE,$03,$39     ; dur 1 dx 6 dy 2 quadro 825
    dc.b    $07,$01,$00,$06,$00,$02,$F0,$04,$CC,$FE,$03,$39     ; dur 7 dx 6 dy 2 quadro 825
    dc.b    $04,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$38     ; dur 4 dx 4 dy 2 quadro 824
    dc.b    $04,$01,$FF,$FB,$00,$02,$FB,$0F,$CC,$FE,$03,$37     ; dur 4 dx -5 dy 2 quadro 823
    dc.w    $FFFF,$0508,$0004,$0034,$C4F0               ; 27D82
script_27D8C:
* script de 12 bytes por passo, 9 passos
    dc.w    9
    dc.b    $0A,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$0C     ; dur 10 dx 4 dy 2 quadro 780
    dc.b    $04,$01,$FF,$FC,$00,$02,$FA,$0E,$CC,$FE,$03,$24     ; dur 4 dx -4 dy 2 quadro 804
    dc.b    $04,$01,$00,$00,$00,$02,$F6,$0A,$CC,$FE,$03,$25     ; dur 4 dx 0 dy 2 quadro 805
    dc.b    $04,$01,$00,$0D,$00,$02,$E9,$FD,$CC,$FE,$03,$26     ; dur 4 dx 13 dy 2 quadro 806
    dc.b    $01,$01,$00,$11,$00,$02,$E5,$F9,$CC,$FE,$03,$27     ; dur 1 dx 17 dy 2 quadro 807
    dc.b    $03,$01,$00,$11,$00,$02,$E5,$F9,$CC,$FE,$03,$27     ; dur 3 dx 17 dy 2 quadro 807
    dc.b    $04,$01,$FF,$FF,$00,$02,$F7,$0B,$CC,$FE,$03,$28     ; dur 4 dx -1 dy 2 quadro 808
    dc.b    $04,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$0C     ; dur 4 dx 4 dy 2 quadro 780
    dc.b    $04,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$0C     ; dur 4 dx 4 dy 2 quadro 780
    dc.w    $8000,$0000,$8000,$0000,$8363,$F3EB,$8364,$FEF4; 27DFA
    dc.w    $8365,$13EC,$8365,$13EC,$8366,$13C2,$8367,$EFC8; 27E0A
    dc.w    $8000,$0000,$0508,$0004,$0028,$C4F0         ; 27E1A
script_27E26:
* script de 12 bytes por passo, 8 passos
    dc.w    8
    dc.b    $0A,$01,$00,$08,$00,$00,$EE,$02,$CE,$00,$03,$17     ; dur 10 dx 8 dy 0 quadro 791
    dc.b    $04,$01,$00,$01,$FF,$FF,$F5,$09,$CF,$01,$03,$3A     ; dur 4 dx 1 dy -1 quadro 826
    dc.b    $04,$01,$00,$03,$FF,$FF,$F3,$07,$CF,$01,$03,$3B     ; dur 4 dx 3 dy -1 quadro 827
    dc.b    $04,$01,$00,$06,$FF,$FF,$F0,$04,$CF,$01,$03,$3C     ; dur 4 dx 6 dy -1 quadro 828
    dc.b    $01,$01,$00,$07,$FF,$FF,$EF,$03,$CF,$01,$03,$3D     ; dur 1 dx 7 dy -1 quadro 829
    dc.b    $0F,$01,$00,$07,$FF,$FF,$EF,$03,$CF,$01,$03,$3D     ; dur 15 dx 7 dy -1 quadro 829
    dc.b    $08,$01,$00,$06,$FF,$FF,$F0,$04,$CF,$01,$03,$3C     ; dur 8 dx 6 dy -1 quadro 828
    dc.b    $08,$01,$00,$03,$FF,$FF,$F3,$07,$CF,$01,$03,$3B     ; dur 8 dx 3 dy -1 quadro 827
    dc.w    $FFFF,$0510,$0006,$F820,$CEEC               ; 27E88
script_27E92:
* script de 12 bytes por passo, 11 passos
    dc.w    11
    dc.b    $0A,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$0C     ; dur 10 dx 4 dy 2 quadro 780
    dc.b    $04,$00,$FF,$FC,$00,$02,$FA,$0E,$CC,$FE,$03,$0C     ; dur 4 dx -4 dy 2 quadro 780
    dc.b    $04,$00,$00,$02,$00,$02,$F4,$08,$CC,$FE,$03,$43     ; dur 4 dx 2 dy 2 quadro 835
    dc.b    $04,$00,$00,$02,$00,$01,$F4,$08,$CD,$FF,$03,$44     ; dur 4 dx 2 dy 1 quadro 836
    dc.b    $04,$00,$00,$0E,$00,$01,$E8,$FC,$CD,$FF,$03,$45     ; dur 4 dx 14 dy 1 quadro 837
    dc.b    $04,$00,$00,$16,$00,$00,$E0,$F4,$CE,$00,$03,$46     ; dur 4 dx 22 dy 0 quadro 838
    dc.b    $01,$00,$00,$26,$00,$00,$D0,$E4,$CE,$00,$03,$47     ; dur 1 dx 38 dy 0 quadro 839
    dc.b    $05,$00,$00,$26,$00,$00,$D0,$E4,$CE,$00,$03,$47     ; dur 5 dx 38 dy 0 quadro 839
    dc.b    $08,$00,$00,$26,$00,$00,$D0,$E4,$CE,$00,$03,$47     ; dur 8 dx 38 dy 0 quadro 839
    dc.b    $08,$00,$00,$18,$FF,$FF,$DE,$F2,$CF,$01,$03,$48     ; dur 8 dx 24 dy -1 quadro 840
    dc.b    $08,$00,$00,$0E,$FF,$FF,$E8,$FC,$CF,$01,$03,$49     ; dur 8 dx 14 dy -1 quadro 841
    dc.w    $8000,$0000,$0000,$0000,$030C,$FA00,$0343,$FE00; 27F18
    dc.w    $0344,$F500,$0345,$F4FF,$0346,$F000,$0346,$F000; 27F28
    dc.w    $0000,$0000,$0000,$0000,$0000,$0000,$0508,$0000; 27F38
    dc.w    $0010,$D0F0                                 ; 27F48
script_27F4C:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $08,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$23     ; dur 8 dx 0 dy 0 quadro 803
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 27F5A
script_27F64:
* script de 12 bytes por passo, 5 passos
    dc.w    5
    dc.b    $08,$01,$00,$04,$00,$00,$F2,$06,$CE,$00,$03,$29     ; dur 8 dx 4 dy 0 quadro 809
    dc.b    $04,$01,$00,$04,$00,$00,$F2,$06,$CE,$00,$03,$2A     ; dur 4 dx 4 dy 0 quadro 810
    dc.b    $3C,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$2B     ; dur 60 dx 0 dy 0 quadro 811
    dc.b    $3C,$01,$00,$08,$00,$00,$EE,$02,$CE,$00,$03,$2C     ; dur 60 dx 8 dy 0 quadro 812
    dc.b    $08,$01,$00,$04,$00,$00,$F2,$06,$CE,$00,$03,$29     ; dur 8 dx 4 dy 0 quadro 809
    dc.w    $FFFF,$0508,$0004,$002C,$C8F8               ; 27FA2
script_27FAC:
* script de 12 bytes por passo, 7 passos
    dc.w    7
    dc.b    $08,$01,$00,$04,$00,$00,$F2,$06,$CE,$00,$03,$29     ; dur 8 dx 4 dy 0 quadro 809
    dc.b    $04,$01,$00,$04,$00,$00,$F2,$06,$CE,$00,$03,$2A     ; dur 4 dx 4 dy 0 quadro 810
    dc.b    $10,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$2B     ; dur 16 dx 0 dy 0 quadro 811
    dc.b    $04,$01,$00,$08,$00,$00,$EE,$02,$CE,$00,$03,$2C     ; dur 4 dx 8 dy 0 quadro 812
    dc.b    $04,$01,$00,$10,$00,$00,$E6,$FA,$CE,$00,$03,$2D     ; dur 4 dx 16 dy 0 quadro 813
    dc.b    $FF,$01,$00,$10,$00,$00,$E6,$FA,$CE,$00,$03,$2D     ; dur 255 dx 16 dy 0 quadro 813
    dc.b    $FF,$01,$00,$10,$00,$00,$E6,$FA,$CE,$00,$03,$2D     ; dur 255 dx 16 dy 0 quadro 813
    dc.w    $8000,$0000,$8000,$0000,$8000,$0000,$8315,$EFC3; 28002
    dc.w    $8316,$08F2,$8000,$0000,$8000,$0000,$0510,$0005; 28012
    dc.w    $0014,$F000                                 ; 28022
script_28026:
* script de 12 bytes por passo, 7 passos
    dc.w    7
    dc.b    $08,$01,$00,$04,$00,$00,$F2,$06,$CE,$00,$03,$29     ; dur 8 dx 4 dy 0 quadro 809
    dc.b    $04,$01,$00,$04,$00,$00,$F2,$06,$CE,$00,$03,$2A     ; dur 4 dx 4 dy 0 quadro 810
    dc.b    $10,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$2B     ; dur 16 dx 0 dy 0 quadro 811
    dc.b    $04,$01,$00,$08,$00,$00,$EE,$02,$CE,$00,$03,$2C     ; dur 4 dx 8 dy 0 quadro 812
    dc.b    $04,$01,$00,$10,$00,$00,$E6,$FA,$CE,$00,$03,$2D     ; dur 4 dx 16 dy 0 quadro 813
    dc.b    $FF,$01,$00,$04,$00,$00,$F2,$06,$CE,$00,$03,$2E     ; dur 255 dx 4 dy 0 quadro 814
    dc.b    $FF,$01,$00,$04,$00,$00,$F2,$06,$CE,$00,$03,$2E     ; dur 255 dx 4 dy 0 quadro 814
    dc.w    $8000,$0000,$8000,$0000,$8000,$0000,$8315,$EFC3; 2807C
    dc.w    $8316,$08F2,$8000,$0000,$8000,$0000,$0000,$00FF; 2808C
    dc.w    $0000,$0000                                 ; 2809C
script_280A0:
* script de 12 bytes por passo, 2 passos
    dc.w    2
    dc.b    $3C,$01,$00,$04,$00,$00,$F2,$06,$CE,$00,$03,$31     ; dur 60 dx 4 dy 0 quadro 817
    dc.b    $10,$01,$FF,$F8,$00,$00,$FE,$12,$CE,$00,$03,$30     ; dur 16 dx -8 dy 0 quadro 816
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 280BA
script_280C4:
* script de 12 bytes por passo, 3 passos
    dc.w    3
    dc.b    $3C,$01,$00,$04,$00,$00,$F2,$06,$D8,$00,$03,$32     ; dur 60 dx 4 dy 0 quadro 818
    dc.b    $10,$01,$FF,$F8,$00,$00,$FE,$12,$CE,$00,$03,$30     ; dur 16 dx -8 dy 0 quadro 816
    dc.b    $06,$01,$00,$04,$00,$00,$F2,$06,$CE,$00,$03,$31     ; dur 6 dx 4 dy 0 quadro 817
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 280EA
script_280F4:
* script de 12 bytes por passo, 2 passos
    dc.w    2
    dc.b    $3C,$01,$00,$04,$00,$00,$F2,$06,$D8,$00,$03,$32     ; dur 60 dx 4 dy 0 quadro 818
    dc.b    $10,$01,$00,$04,$00,$00,$F2,$06,$D8,$00,$03,$33     ; dur 16 dx 4 dy 0 quadro 819
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2810E
script_28118:
* script de 12 bytes por passo, 5 passos
    dc.w    5
    dc.b    $08,$01,$00,$00,$00,$0C,$F6,$0A,$C2,$F4,$03,$34     ; dur 8 dx 0 dy 12 quadro 820
    dc.b    $08,$01,$FF,$F8,$00,$00,$FE,$12,$CE,$00,$03,$30     ; dur 8 dx -8 dy 0 quadro 816
    dc.b    $10,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$53     ; dur 16 dx 0 dy 0 quadro 851
    dc.b    $FF,$01,$FF,$F6,$00,$00,$00,$14,$CE,$00,$03,$54     ; dur 255 dx -10 dy 0 quadro 852
    dc.b    $FF,$01,$FF,$F6,$00,$00,$00,$14,$CE,$00,$03,$54     ; dur 255 dx -10 dy 0 quadro 852
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 28156
script_28160:
* script de 12 bytes por passo, 7 passos
    dc.w    7
    dc.b    $0C,$01,$FF,$DC,$00,$00,$1A,$2E,$D8,$00,$03,$32     ; dur 12 dx -36 dy 0 quadro 818
    dc.b    $0C,$00,$00,$00,$FF,$F0,$00,$00,$10,$10,$03,$4A     ; dur 12 dx 0 dy -16 quadro 842
    dc.b    $18,$00,$00,$0A,$FF,$EE,$F6,$F6,$12,$12,$03,$4B     ; dur 24 dx 10 dy -18 quadro 843
    dc.b    $08,$00,$FF,$FE,$FF,$F6,$02,$02,$0A,$0A,$03,$4C     ; dur 8 dx -2 dy -10 quadro 844
    dc.b    $01,$00,$FF,$E0,$FF,$D0,$20,$20,$30,$30,$03,$4D     ; dur 1 dx -32 dy -48 quadro 845
    dc.b    $FF,$00,$00,$0A,$00,$00,$F6,$F6,$00,$00,$03,$4D     ; dur 255 dx 10 dy 0 quadro 845
    dc.b    $FF,$00,$00,$0A,$00,$00,$F6,$F6,$00,$00,$03,$4D     ; dur 255 dx 10 dy 0 quadro 845
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 281B6
script_281C0:
* script de 12 bytes por passo, 3 passos
    dc.w    3
    dc.b    $10,$01,$00,$00,$00,$02,$00,$00,$FE,$FE,$03,$36     ; dur 16 dx 0 dy 2 quadro 822
    dc.b    $3C,$01,$FF,$E8,$00,$0C,$0E,$22,$C2,$F4,$03,$34     ; dur 60 dx -24 dy 12 quadro 820
    dc.b    $10,$01,$FF,$EF,$00,$06,$11,$11,$FA,$FA,$03,$35     ; dur 16 dx -17 dy 6 quadro 821
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 281E6
script_281F0:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $3C,$01,$00,$00,$00,$0C,$F6,$0A,$C2,$F4,$03,$34     ; dur 60 dx 0 dy 12 quadro 820
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 281FE
script_28208:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $3C,$01,$00,$00,$00,$0C,$F6,$0A,$C2,$F4,$03,$34     ; dur 60 dx 0 dy 12 quadro 820
    dc.w    $FFFF,$4E71,$4E71                           ; 28216
