* Golden Axe (Sega System 16B): Death Adder: IA propria, machado e magia
* $34C90 a $36305

sub_34C90:
    moveq   #$0,d0                                      ; 34C90
    moveq   #$0,d1                                      ; 34C92
    cmpi.w  #$f0,$5c(a6)                                ; 34C94
    bcs.b   loc_34CF2                                   ; 34C9A
    cmpi.b  #$1,$ec28.w                                 ; 34C9C
    bne.w   loc_34CB2                                   ; 34CA2
    lea.l   $c000.w,a5                                  ; 34CA6 objetos
    tst.b   $7b(a5)                                     ; 34CAA
    bmi.b   loc_34CB2                                   ; 34CAE
    bsr.b   sub_34CF4                                   ; 34CB0
loc_34CB2:
    movem.w d0-d1,-(a7)                                 ; 34CB2
    moveq   #$0,d0                                      ; 34CB6
    moveq   #$0,d1                                      ; 34CB8
    cmpi.b  #$1,$ec29.w                                 ; 34CBA
    bne.w   loc_34CD0                                   ; 34CC0
    lea.l   $c200.w,a5                                  ; 34CC4 objeto_jogador2
    tst.b   $7b(a5)                                     ; 34CC8
    bmi.b   loc_34CD0                                   ; 34CCC
    bsr.b   sub_34CF4                                   ; 34CCE
loc_34CD0:
    movem.w (a7)+,d2-d3                                 ; 34CD0
    lea.l   $c200.w,a5                                  ; 34CD4 objeto_jogador2
    tst.b   d0                                          ; 34CD8
    beq.b   loc_34CE4                                   ; 34CDA
    tst.b   d2                                          ; 34CDC
    beq.b   loc_34CEA                                   ; 34CDE
    cmp.w   d3,d1                                       ; 34CE0
    bcc.b   loc_34CEA                                   ; 34CE2
loc_34CE4:
    lea.l   $c000.w,a5                                  ; 34CE4 objetos
    move.w  d2,d0                                       ; 34CE8
loc_34CEA:
    tst.b   d0                                          ; 34CEA
    beq.b   loc_34CF2                                   ; 34CEC
    move.b  d0,$c(a6)                                   ; 34CEE direcao(b7)/costas(b4)
loc_34CF2:
    rts                                                 ; 34CF2

sub_34CF4:
    move.w  $2c(a5),d0                                  ; 34CF4
    move.w  $30(a5),d1                                  ; 34CF8
    move.w  $2c(a6),d2                                  ; 34CFC x_base
    move.w  $30(a6),d3                                  ; 34D00 z_base
    jsr     sub_0375C.l                                 ; 34D04
    moveq   #$40,d0                                     ; 34D0A
    addi.w  #$10,d1                                     ; 34D0C
    andi.w  #$1ff,d1                                    ; 34D10
    cmpi.w  #$21,d1                                     ; 34D14
    bcs.b   loc_34D2A                                   ; 34D18
    moveq   #-$80,d0                                    ; 34D1A
    subi.w  #$100,d1                                    ; 34D1C
    cmpi.w  #$21,d1                                     ; 34D20
    bcs.b   loc_34D2A                                   ; 34D24
    moveq   #$0,d0                                      ; 34D26
    rts                                                 ; 34D28
loc_34D2A:
    move.w  $2c(a5),d1                                  ; 34D2A
    sub.w   $2c(a6),d1                                  ; 34D2E x_base
    bpl.b   loc_34D36                                   ; 34D32
    neg.w   d1                                          ; 34D34
loc_34D36:
    cmpi.w  #$50,d1                                     ; 34D36
    bcc.b   loc_34D3E                                   ; 34D3A
    moveq   #$0,d0                                      ; 34D3C
loc_34D3E:
    rts                                                 ; 34D3E

* Cria Death Adder no fim da fase 5.
cria_death_adder:
    move.w  a6,-(a7)                                    ; 34D40
    bsr.b   sub_34D48                                   ; 34D42
    movea.w (a7)+,a6                                    ; 34D44
    rts                                                 ; 34D46

sub_34D48:
    lea.l   $c400.w,a6                                  ; 34D48
    move.w  #$f,d0                                      ; 34D4C
loc_34D50:
    tst.b   $0.w(a6)                                    ; 34D50 flags
    bne.b   loc_34D5C                                   ; 34D54
    tst.b   $80(a6)                                     ; 34D56 objeto_acoplado
    beq.b   loc_34D7C                                   ; 34D5A
loc_34D5C:
    lea.l   $100(a6),a6                                 ; 34D5C acoplado.objeto_acoplado
    dbra    d0,loc_34D50                                ; 34D60
    lea.l   $c400.w,a6                                  ; 34D64
    move.w  #$f,d0                                      ; 34D68
loc_34D6C:
    tst.b   $70(a6)                                     ; 34D6C energia
    beq.b   loc_34D7C                                   ; 34D70
    lea.l   $100(a6),a6                                 ; 34D72 acoplado.objeto_acoplado
    dbra    d0,loc_34D6C                                ; 34D76
    rts                                                 ; 34D7A
loc_34D7C:
    bsr.b   sub_34D94                                   ; 34D7C
    move.w  #$8000,$0.w(a6)                             ; 34D7E flags
    move.w  #$1561,$10(a6)                              ; 34D84 x
    move.w  #$1008,$14(a6)                              ; 34D8A z
    bsr.b   sub_34DD2                                   ; 34D90
    bra.b   loc_34E02                                   ; 34D92

sub_34D94:
    movea.l a6,a0                                       ; 34D94
    move.w  #$3f,d0                                     ; 34D96
    moveq   #$0,d1                                      ; 34D9A
    move.b  $8(a6),d2                                   ; 34D9C numero_do_slot
    move.b  $88(a6),d3                                  ; 34DA0 acoplado.numero_do_slot
loc_34DA4:
    move.l  d1,(a0)+                                    ; 34DA4
    dbra    d0,loc_34DA4                                ; 34DA6
    move.b  d2,$8(a6)                                   ; 34DAA numero_do_slot
    move.b  #$2,$9(a6)                                  ; 34DAE ordem_de_desenho
    move.b  #$1,$d(a6)                                  ; 34DB4
    move.b  #$80,$c(a6)                                 ; 34DBA direcao(b7)/costas(b4)
    move.b  d3,$88(a6)                                  ; 34DC0 acoplado.numero_do_slot
    move.b  #$2,$89(a6)                                 ; 34DC4 acoplado.ordem_de_desenho
    move.b  #$1,$8d(a6)                                 ; 34DCA
    rts                                                 ; 34DD0

sub_34DD2:
    lea.l   $ed60.w,a4                                  ; 34DD2 registros_de_ia
    moveq   #$0,d0                                      ; 34DD6
    move.b  $8(a6),d0                                   ; 34DD8 numero_do_slot
    move.b  d0,d1                                       ; 34DDC
    subq.w  #$8,d0                                      ; 34DDE
    andi.w  #$1e,d0                                     ; 34DE0
    move.w  d0,d2                                       ; 34DE4
    add.w   d0,d0                                       ; 34DE6
    add.w   d0,d0                                       ; 34DE8
    add.w   d2,d0                                       ; 34DEA
    adda.w  d0,a4                                       ; 34DEC
    clr.l   (a4)                                        ; 34DEE
    move.b  d1,(a4)                                     ; 34DF0
    move.w  a4,$38(a6)                                  ; 34DF2 registro_de_ia
    lsr.w   #$1,d2                                      ; 34DF6
    andi.w  #$7,d2                                      ; 34DF8
    move.b  d2,$f(a6)                                   ; 34DFC fase_de_decisao
    rts                                                 ; 34E00
loc_34E02:
    move.b  #$50,$b(a6)                                 ; 34E02 paleta
    lea.l   death_adder(pc),a0                          ; 34E08 death_adder
    move.l  a0,$2(a6)                                   ; 34E0C manipulador
    lea.l   script_35C58(pc),a0                         ; 34E10 script_35C58
    move.l  a0,$28(a6)                                  ; 34E14 script
    move.w  #$f808,$52(a6)                              ; 34E18
    move.b  #$1,$24(a6)                                 ; 34E1E duracao_do_passo
    move.b  #$80,$70(a6)                                ; 34E24 energia
    move.b  #$ff,$71(a6)                                ; 34E2A
    move.b  #$10,$73(a6)                                ; 34E30 golpes_que_da
    move.b  #$3f,$72(a6)                                ; 34E36 golpes_que_recebe
    move.w  #$3c,$74(a6)                                ; 34E3C parametro_de_aparicao
    jsr     aloca_paleta.l                              ; 34E42 Procura ou carrega a paleta +$0B numa das linhas do hardware.
    jsr     sub_0C174.l                                 ; 34E48
    moveq   #$50,d0                                     ; 34E4E
    jmp     cria_arma.l                                 ; 34E50

* Manipulador de Death Adder.
death_adder:
    addq.w  #$1,$5c(a6)                                 ; 34E56
    tst.b   $ec9f.w                                     ; 34E5A magia_em_curso
    beq.b   loc_34E7C                                   ; 34E5E
    cmpi.b  #$e,$22(a6)                                 ; 34E60 estado
    beq.b   loc_34E76                                   ; 34E66
    cmpi.b  #$f,$22(a6)                                 ; 34E68 estado
    beq.b   loc_34E76                                   ; 34E6E
    jmp     sub_0A8A0.l                                 ; 34E70
loc_34E76:
    jmp     desenha_base_centro.l                       ; 34E76
loc_34E7C:
    jsr     restaura_posicao.l                          ; 34E7C Volta a posicao base antes do deslocamento do script.
    jsr     ia_sorteia_temperamento.l                   ; 34E82 A cada 128 quadros troca +$3D.
    bclr.b  #$7,$d(a6)                                  ; 34E88
    tst.b   $79(a6)                                     ; 34E8E golpe_recebido
    beq.b   loc_34EAE                                   ; 34E92
    clr.w   $74(a6)                                     ; 34E94 parametro_de_aparicao
    lea.l   tabela_de_reacoes_death_adder(pc),a0        ; 34E98 tabela_de_reacoes_death_adder
    moveq   #$0,d0                                      ; 34E9C
    move.b  $79(a6),d0                                  ; 34E9E golpe_recebido
    subq.w  #$1,d0                                      ; 34EA2
    add.w   d0,d0                                       ; 34EA4
    add.w   d0,d0                                       ; 34EA6
    movea.l (a0,d0.w),a0                                ; 34EA8
    jsr     (a0)                                        ; 34EAC
loc_34EAE:
    btst.b  #$3,$0.w(a6)                                ; 34EAE flags
    bne.b   loc_34EE2                                   ; 34EB4
    cmpi.b  #$e,$22(a6)                                 ; 34EB6 estado
    beq.b   loc_34EE2                                   ; 34EBC
    cmpi.b  #$f,$22(a6)                                 ; 34EBE estado
    beq.b   loc_34EE2                                   ; 34EC4
    cmpi.w  #$1500,$54(a6)                              ; 34EC6 altura_do_chao
    bcs.b   loc_34EE2                                   ; 34ECC
    cmpi.w  #$1400,$18(a6)                              ; 34ECE y
    bcs.b   loc_34EE2                                   ; 34ED4
    moveq   #$8,d1                                      ; 34ED6
    jsr     ia_perde_registro.l                         ; 34ED8 Libera o registro e conta a derrota.
    bsr.w   sub_35878                                   ; 34EDE
loc_34EE2:
    moveq   #$0,d6                                      ; 34EE2
    moveq   #$0,d7                                      ; 34EE4
    movea.w $38(a6),a4                                  ; 34EE6 registro_de_ia
    lea.l   tabela_de_estados_death_adder(pc),a0        ; 34EEA tabela_de_estados_death_adder
    moveq   #$0,d0                                      ; 34EEE
    move.b  $22(a6),d0                                  ; 34EF0 estado
    add.w   d0,d0                                       ; 34EF4
    add.w   d0,d0                                       ; 34EF6
    movea.l (a0,d0.w),a0                                ; 34EF8
    jmp     (a0)                                        ; 34EFC
loc_34EFE:
    move.b  #$0,$22(a6)                                 ; 34EFE estado
    lea.l   script_35C58(pc),a0                         ; 34F04 script_35C58
    move.l  a0,$28(a6)                                  ; 34F08 script
    clr.b   $23(a6)                                     ; 34F0C passo_do_script
    move.b  #$1,$24(a6)                                 ; 34F10 duracao_do_passo
    moveq   #$0,d0                                      ; 34F16
    move.w  d0,$40(a6)                                  ; 34F18 vel_x
    move.w  d0,$44(a6)                                  ; 34F1C alvo_vel_x
    move.w  d0,$46(a6)                                  ; 34F20 vel_z
    move.w  d0,$4a(a6)                                  ; 34F24 alvo_vel_z

death_adder_estado_00:
    tst.w   $74(a6)                                     ; 34F28 parametro_de_aparicao
    beq.b   loc_34F54                                   ; 34F2C
    cmpi.w  #$1000,$74(a6)                              ; 34F2E parametro_de_aparicao
    bcs.b   loc_34F48                                   ; 34F34
    move.w  $74(a6),d0                                  ; 34F36 parametro_de_aparicao
    andi.w  #$f,d0                                      ; 34F3A
    cmp.w   $ed5a.w,d0                                  ; 34F3E inimigos_vivos
    bcc.b   loc_34F50                                   ; 34F42
    bra.w   loc_35AF4                                   ; 34F44
loc_34F48:
    subq.w  #$1,$74(a6)                                 ; 34F48 parametro_de_aparicao
    bra.w   loc_35AF4                                   ; 34F4C
loc_34F50:
    clr.w   $74(a6)                                     ; 34F50 parametro_de_aparicao
loc_34F54:
    bsr.w   death_adder_estado_04                       ; 34F54
    tst.w   d3                                          ; 34F58
    bpl.w   loc_3531E                                   ; 34F5A
    bsr.w   sub_34C90                                   ; 34F5E
    tst.b   d0                                          ; 34F62
    bne.w   loc_3532C                                   ; 34F64
    tst.b   $1(a4)                                      ; 34F68
    beq.w   loc_35AF4                                   ; 34F6C
loc_34F70:
    move.b  #$1,$22(a6)                                 ; 34F70 estado
    clr.b   $23(a6)                                     ; 34F76 passo_do_script
    move.b  #$1,$24(a6)                                 ; 34F7A duracao_do_passo
    moveq   #$40,d0                                     ; 34F80
    move.w  d0,$42(a6)                                  ; 34F82 acel_x
    move.w  d0,$48(a6)                                  ; 34F86 acel_z

death_adder_estado_01:
    bsr.w   death_adder_estado_04                       ; 34F8A
    tst.w   d3                                          ; 34F8E
    bpl.w   loc_3531E                                   ; 34F90
    bsr.w   sub_34C90                                   ; 34F94
    tst.b   d0                                          ; 34F98
    bne.w   loc_3532C                                   ; 34F9A
    cmpi.b  #$1,$24(a6)                                 ; 34F9E duracao_do_passo
    bne.w   loc_35AF4                                   ; 34FA4
    tst.b   $1(a4)                                      ; 34FA8
    beq.w   loc_34EFE                                   ; 34FAC
    move.b  $8(a6),d0                                   ; 34FB0 numero_do_slot
    lea.l   $c000.w,a5                                  ; 34FB4 objetos
    move.w  #$ffd0,d7                                   ; 34FB8
    cmp.b   $ed5c.w,d0                                  ; 34FBC vaga_p1_esquerda
    beq.w   loc_35074                                   ; 34FC0
    move.w  #$30,d7                                     ; 34FC4
    cmp.b   $ed5d.w,d0                                  ; 34FC8 vaga_p1_direita
    beq.w   loc_35074                                   ; 34FCC
    lea.l   $c200.w,a5                                  ; 34FD0 objeto_jogador2
    move.w  #$ffd0,d7                                   ; 34FD4
    cmp.b   $ed5e.w,d0                                  ; 34FD8 vaga_p2_esquerda
    beq.w   loc_35074                                   ; 34FDC
    move.w  #$30,d7                                     ; 34FE0
    cmp.b   $ed5f.w,d0                                  ; 34FE4 vaga_p2_direita
    beq.w   loc_35074                                   ; 34FE8
    moveq   #$0,d7                                      ; 34FEC
    move.w  #$2,d0                                      ; 34FEE
    move.w  #$6,d3                                      ; 34FF2
    lea.l   $ed5c.w,a0                                  ; 34FF6 vaga_p1_esquerda
    lea.l   $c200.w,a3                                  ; 34FFA objeto_jogador2
    lea.l   $c000.w,a5                                  ; 34FFE objetos
    cmpi.b  #$2,$1(a4)                                  ; 35002
    beq.b   loc_3501E                                   ; 35008
    move.w  #$6,d0                                      ; 3500A
    move.w  #$2,d3                                      ; 3500E
    lea.l   $ed5e.w,a0                                  ; 35012 vaga_p2_esquerda
    lea.l   $c000.w,a3                                  ; 35016 objetos
    lea.l   $c200.w,a5                                  ; 3501A objeto_jogador2
loc_3501E:
    tst.w   (a4,d0.w)                                   ; 3501E
    bmi.b   loc_3502C                                   ; 35022
    tst.b   (a0)+                                       ; 35024
    beq.b   loc_35074                                   ; 35026
    tst.b   (a0)+                                       ; 35028
    beq.b   loc_35074                                   ; 3502A
loc_3502C:
    movea.l a3,a5                                       ; 3502C
    move.w  $2c(a5),d1                                  ; 3502E
    sub.w   $2c(a6),d1                                  ; 35032 x_base
    move.w  $30(a5),d2                                  ; 35036
    sub.w   $30(a6),d2                                  ; 3503A z_base
    move.l  (a4,d3.w),d0                                ; 3503E
    lea.l   loc_35B70(pc),a1                            ; 35042
    moveq   #$0,d3                                      ; 35046
    move.b  $3d(a6),d3                                  ; 35048 temperamento
    add.w   d3,d3                                       ; 3504C
    add.b   $8(a6),d3                                   ; 3504E numero_do_slot
    andi.w  #$e,d3                                      ; 35052
    move.w  (a1,d3.w),d3                                ; 35056
    sub.l   d0,d3                                       ; 3505A
    bcs.b   loc_350C2                                   ; 3505C
    neg.w   d1                                          ; 3505E
    neg.w   d2                                          ; 35060
    cmpi.w  #$200,d3                                    ; 35062
    bcc.b   loc_350C2                                   ; 35066
    clr.w   $44(a6)                                     ; 35068 alvo_vel_x
    clr.w   $4a(a6)                                     ; 3506C alvo_vel_z
    bra.w   loc_3515E                                   ; 35070
loc_35074:
    move.w  $2c(a5),d1                                  ; 35074
    add.w   d7,d1                                       ; 35078
    sub.w   $2c(a6),d1                                  ; 3507A x_base
    move.w  $30(a5),d2                                  ; 3507E
    sub.w   $30(a6),d2                                  ; 35082 z_base
    move.w  d2,d3                                       ; 35086
    bpl.b   loc_3508C                                   ; 35088
    neg.w   d3                                          ; 3508A
loc_3508C:
    cmpi.w  #$3,d3                                      ; 3508C
    bcc.b   loc_350C2                                   ; 35090
    tst.w   d7                                          ; 35092
    beq.b   loc_350C2                                   ; 35094
    bpl.b   loc_3509E                                   ; 35096
    move.w  d1,d3                                       ; 35098
    bmi.b   loc_350C2                                   ; 3509A
    bra.b   loc_350A4                                   ; 3509C
loc_3509E:
    move.w  d1,d3                                       ; 3509E
    bpl.b   loc_350C2                                   ; 350A0
    neg.w   d3                                          ; 350A2
loc_350A4:
    cmpi.w  #$50,d3                                     ; 350A4
    bcs.b   loc_350C2                                   ; 350A8
    move.w  $ed32.w,d4                                  ; 350AA camera_x
    addi.w  #$a0,d4                                     ; 350AE
    sub.w   $2c(a6),d4                                  ; 350B2 x_base
    bpl.b   loc_350BA                                   ; 350B6
    neg.w   d4                                          ; 350B8
loc_350BA:
    cmpi.w  #$a0,d4                                     ; 350BA
    bcs.w   loc_3532C                                   ; 350BE
loc_350C2:
    moveq   #$0,d6                                      ; 350C2
    tst.w   d7                                          ; 350C4
    bmi.b   loc_350CE                                   ; 350C6
    bne.b   loc_350DA                                   ; 350C8
    tst.w   d1                                          ; 350CA
    bpl.b   loc_350DA                                   ; 350CC
loc_350CE:
    bsr.b   sub_350EC                                   ; 350CE
    tst.w   d0                                          ; 350D0
    bmi.w   loc_35200                                   ; 350D2
    bra.w   loc_3515E                                   ; 350D6
loc_350DA:
    neg.w   d1                                          ; 350DA
    bsr.b   sub_350EC                                   ; 350DC
    tst.w   d0                                          ; 350DE
    bmi.w   loc_35200                                   ; 350E0
    neg.w   $44(a6)                                     ; 350E4 alvo_vel_x
    bra.w   loc_3515E                                   ; 350E8

sub_350EC:
    tst.w   d1                                          ; 350EC
    bpl.b   loc_35122                                   ; 350EE
    neg.w   d1                                          ; 350F0
    cmpi.w  #$10,d1                                     ; 350F2
    bcc.b   loc_35102                                   ; 350F6
    tst.w   d2                                          ; 350F8
    beq.b   loc_35122                                   ; 350FA
    bset.b  #$1,d6                                      ; 350FC
    bra.b   loc_35126                                   ; 35100
loc_35102:
    bset.b  #$1,d6                                      ; 35102
    move.w  d2,d3                                       ; 35106
    bpl.b   loc_3510C                                   ; 35108
    neg.w   d3                                          ; 3510A
loc_3510C:
    cmpi.w  #$10,d3                                     ; 3510C
    bcs.b   loc_3511E                                   ; 35110
    tst.b   d7                                          ; 35112
    beq.b   loc_35136                                   ; 35114
    cmpi.w  #$80,d1                                     ; 35116
    bcc.b   loc_3515A                                   ; 3511A
    bra.b   loc_35136                                   ; 3511C
loc_3511E:
    neg.w   d2                                          ; 3511E
    bra.b   loc_3512A                                   ; 35120
loc_35122:
    bset.b  #$0,d6                                      ; 35122
loc_35126:
    tst.w   d2                                          ; 35126
    beq.b   loc_35136                                   ; 35128
loc_3512A:
    bpl.b   loc_35132                                   ; 3512A
    bset.b  #$2,d6                                      ; 3512C
    bra.b   loc_35136                                   ; 35130
loc_35132:
    bset.b  #$3,d6                                      ; 35132
loc_35136:
    lea.l   loc_198A4.l,a0                              ; 35136
    andi.w  #$f,d6                                      ; 3513C
    add.w   d6,d6                                       ; 35140
    add.w   d6,d6                                       ; 35142
    adda.w  d6,a0                                       ; 35144
    move.w  (a0)+,d0                                    ; 35146
    move.w  (a0)+,d6                                    ; 35148
    add.w   d0,d0                                       ; 3514A
    add.w   d6,d6                                       ; 3514C
    move.w  d0,$44(a6)                                  ; 3514E alvo_vel_x
    move.w  d6,$4a(a6)                                  ; 35152 alvo_vel_z
    moveq   #$0,d0                                      ; 35156
    rts                                                 ; 35158
loc_3515A:
    moveq   #-$1,d0                                     ; 3515A
    rts                                                 ; 3515C
loc_3515E:
    moveq   #$0,d1                                      ; 3515E
    move.w  $2c(a5),d0                                  ; 35160
    sub.w   $2c(a6),d0                                  ; 35164 x_base
    beq.b   loc_3518C                                   ; 35168
    tst.w   d0                                          ; 3516A
    bpl.b   loc_3517E                                   ; 3516C
    bset.b  #$7,$c(a6)                                  ; 3516E direcao(b7)/costas(b4)
    tst.w   $44(a6)                                     ; 35174 alvo_vel_x
    bmi.b   loc_3518C                                   ; 35178
    moveq   #$1,d1                                      ; 3517A
    bra.b   loc_3518C                                   ; 3517C
loc_3517E:
    bclr.b  #$7,$c(a6)                                  ; 3517E direcao(b7)/costas(b4)
    tst.w   $44(a6)                                     ; 35184 alvo_vel_x
    bpl.b   loc_3518C                                   ; 35188
    moveq   #$1,d1                                      ; 3518A
loc_3518C:
    bset.b  #$4,$c(a6)                                  ; 3518C direcao(b7)/costas(b4)
    move.w  $30(a5),d0                                  ; 35192
    addq.w  #$4,d0                                      ; 35196
    sub.w   $30(a6),d0                                  ; 35198 z_base
    bpl.b   loc_351A4                                   ; 3519C
    bclr.b  #$4,$c(a6)                                  ; 3519E direcao(b7)/costas(b4)
loc_351A4:
    btst.b  #$4,$c(a6)                                  ; 351A4 direcao(b7)/costas(b4)
    beq.b   loc_351C0                                   ; 351AA
    lea.l   script_35C70(pc),a0                         ; 351AC script_35C70
    tst.w   $4a(a6)                                     ; 351B0 alvo_vel_z
    bmi.b   loc_351BA                                   ; 351B4
    tst.w   d1                                          ; 351B6
    beq.b   loc_351D2                                   ; 351B8
loc_351BA:
    lea.l   script_35CC4(pc),a0                         ; 351BA script_35CC4
    bra.b   loc_351D2                                   ; 351BE
loc_351C0:
    lea.l   script_35D18(pc),a0                         ; 351C0 script_35D18
    tst.w   $4a(a6)                                     ; 351C4 alvo_vel_z
    bpl.b   loc_351CE                                   ; 351C8
    tst.w   d1                                          ; 351CA
    beq.b   loc_351D2                                   ; 351CC
loc_351CE:
    lea.l   script_35D6C(pc),a0                         ; 351CE script_35D6C
loc_351D2:
    cmp.b   $25(a6),d1                                  ; 351D2
    beq.b   loc_351E0                                   ; 351D6
    neg.b   $23(a6)                                     ; 351D8 passo_do_script
    addq.b  #$5,$23(a6)                                 ; 351DC passo_do_script
loc_351E0:
    move.b  d1,$25(a6)                                  ; 351E0
    move.l  a0,$28(a6)                                  ; 351E4 script
    tst.w   $44(a6)                                     ; 351E8 alvo_vel_x
    bne.w   loc_35AF4                                   ; 351EC
    tst.w   $4a(a6)                                     ; 351F0 alvo_vel_z
    bne.w   loc_35AF4                                   ; 351F4
    addq.b  #$1,$24(a6)                                 ; 351F8 duracao_do_passo
    bra.w   loc_35AF4                                   ; 351FC
loc_35200:
    clr.b   $3c(a6)                                     ; 35200
    move.w  #$20,d0                                     ; 35204
    neg.w   d7                                          ; 35208
    move.w  #$300,$44(a6)                               ; 3520A alvo_vel_x
    lea.l   script_35DC0(pc),a0                         ; 35210 script_35DC0
    move.l  a0,$28(a6)                                  ; 35214 script
    bclr.b  #$7,$c(a6)                                  ; 35218 direcao(b7)/costas(b4)
    move.w  #$80,$42(a6)                                ; 3521E acel_x
    tst.w   d7                                          ; 35224
    bmi.b   loc_35234                                   ; 35226
    bset.b  #$7,$c(a6)                                  ; 35228 direcao(b7)/costas(b4)
    neg.w   $44(a6)                                     ; 3522E alvo_vel_x
    neg.w   d0                                          ; 35232
loc_35234:
    add.w   $2c(a5),d0                                  ; 35234
    move.w  d0,$3a(a6)                                  ; 35238
    move.b  #$2,$22(a6)                                 ; 3523C estado
    moveq   #$0,d0                                      ; 35242
    move.w  d0,$46(a6)                                  ; 35244 vel_z
    move.w  d0,$4a(a6)                                  ; 35248 alvo_vel_z
    move.b  d0,$23(a6)                                  ; 3524C passo_do_script
    move.b  #$1,$24(a6)                                 ; 35250 duracao_do_passo

death_adder_estado_02:
    move.w  $3a(a6),d0                                  ; 35256
    sub.w   $2c(a6),d0                                  ; 3525A x_base
    tst.w   $44(a6)                                     ; 3525E alvo_vel_x
    bmi.b   loc_3526A                                   ; 35262
    tst.w   d0                                          ; 35264
    bpl.b   loc_3526E                                   ; 35266
    bra.b   loc_35284                                   ; 35268
loc_3526A:
    tst.w   d0                                          ; 3526A
    bpl.b   loc_35284                                   ; 3526C
loc_3526E:
    move.b  $58(a6),d0                                  ; 3526E colisao
    andi.w  #$c0,d0                                     ; 35272
    beq.w   loc_35AF4                                   ; 35276
    move.b  #$1,$22(a6)                                 ; 3527A estado
    bra.w   loc_35AF4                                   ; 35280
loc_35284:
    tst.b   $3c(a6)                                     ; 35284
    bne.b   loc_3528E                                   ; 35288
    bra.w   loc_34F70                                   ; 3528A
loc_3528E:
    move.b  #$3,$22(a6)                                 ; 3528E estado
    move.w  #$fd00,$4c(a6)                              ; 35294 vel_y
    clr.b   $23(a6)                                     ; 3529A passo_do_script
    move.b  #$1,$24(a6)                                 ; 3529E duracao_do_passo
    lea.l   script_35F08(pc),a0                         ; 352A4 script_35F08
    move.l  a0,$28(a6)                                  ; 352A8 script
    bclr.b  #$4,$58(a6)                                 ; 352AC colisao
    clr.b   $25(a6)                                     ; 352B2

death_adder_estado_03:
    btst.b  #$4,$58(a6)                                 ; 352B6 colisao
    bne.b   loc_352E6                                   ; 352BC
    tst.b   $25(a6)                                     ; 352BE
    bne.b   loc_352DE                                   ; 352C2
    move.b  $58(a6),d0                                  ; 352C4 colisao
    andi.w  #$c0,d0                                     ; 352C8
    bne.b   loc_352DE                                   ; 352CC
    moveq   #$1,d5                                      ; 352CE
    move.l  a5,-(a7)                                    ; 352D0
    moveq   #$0,d0                                      ; 352D2
    movea.l (a7)+,a5                                    ; 352D4
    tst.b   d0                                          ; 352D6
    beq.w   loc_35AF4                                   ; 352D8
    bra.b   loc_352E6                                   ; 352DC
loc_352DE:
    clr.w   $40(a6)                                     ; 352DE vel_x
    clr.w   $44(a6)                                     ; 352E2 alvo_vel_x
loc_352E6:
    move.b  #$80,d6                                     ; 352E6
    moveq   #$0,d7                                      ; 352EA
    tst.w   $44(a6)                                     ; 352EC alvo_vel_x
    bmi.w   loc_34F70                                   ; 352F0
    move.b  #$40,d6                                     ; 352F4
    bra.w   loc_34F70                                   ; 352F8

death_adder_estado_04:
    move.w  $ec2a.w,d0                                  ; 352FC contador_de_quadros
    andi.w  #$3,d0                                      ; 35300
    move.b  $f(a6),d1                                   ; 35304 fase_de_decisao
    andi.w  #$3,d1                                      ; 35308
    cmp.b   d0,d1                                       ; 3530C
    beq.b   loc_35314                                   ; 3530E
    moveq   #-$1,d3                                     ; 35310
    rts                                                 ; 35312
loc_35314:
    lea.l   tabela_de_alcance_dos_golpes_death_adder(pc),a1; 35314 tabela_de_alcance_dos_golpes_death_adder
    jmp     ia_escolhe_ataque.l                         ; 35318
loc_3531E:
    lea.l   tabela_de_golpes_death_adder(pc),a0         ; 3531E tabela_de_golpes_death_adder
    add.w   d3,d3                                       ; 35322
    add.w   d3,d3                                       ; 35324
    movea.l (a0,d3.w),a0                                ; 35326
    jmp     (a0)                                        ; 3532A
loc_3532C:
    move.w  a5,$26(a6)                                  ; 3532C temporizador
    move.b  #$16,$22(a6)                                ; 35330 estado
    lea.l   script_35E9E(pc),a0                         ; 35336 script_35E9E
    bra.b   loc_3534C                                   ; 3533A

death_adder_golpe_0:
    move.b  #$15,$22(a6)                                ; 3533C estado
    move.b  #$98,$3e(a6)                                ; 35342 som_do_golpe
    lea.l   script_35E14(pc),a0                         ; 35348 script_35E14
loc_3534C:
    move.l  a0,$28(a6)                                  ; 3534C script
    move.b  #$1,$24(a6)                                 ; 35350 duracao_do_passo
    moveq   #$0,d0                                      ; 35356
    move.b  d0,$23(a6)                                  ; 35358 passo_do_script
    move.w  d0,$40(a6)                                  ; 3535C vel_x
    move.w  d0,$42(a6)                                  ; 35360 acel_x
    move.w  d0,$44(a6)                                  ; 35364 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 35368 vel_z
    move.w  d0,$48(a6)                                  ; 3536C acel_z
    move.w  d0,$4a(a6)                                  ; 35370 alvo_vel_z
    bra.b   death_adder_estado_16                       ; 35374

death_adder_estado_22:
    bset.b  #$7,$d(a6)                                  ; 35376
    cmpi.b  #$2,$23(a6)                                 ; 3537C passo_do_script
    bne.b   death_adder_estado_16                       ; 35382
    cmpi.b  #$1,$24(a6)                                 ; 35384 duracao_do_passo
    bne.b   death_adder_estado_16                       ; 3538A
    bsr.b   sub_353B2                                   ; 3538C

death_adder_estado_16:
    tst.b   $23(a6)                                     ; 3538E passo_do_script
    bne.w   loc_35AF4                                   ; 35392
    cmpi.b  #$2,$24(a6)                                 ; 35396 duracao_do_passo
    bcs.w   loc_35AF4                                   ; 3539C
    beq.w   loc_34EFE                                   ; 353A0
    bsr.w   death_adder_estado_04                       ; 353A4
    tst.w   d3                                          ; 353A8
    bpl.w   loc_3531E                                   ; 353AA
    bra.w   loc_35AF4                                   ; 353AE

sub_353B2:
    move.w  a6,-(a7)                                    ; 353B2
    movea.l a6,a5                                       ; 353B4
    lea.l   $d400.w,a6                                  ; 353B6
    moveq   #$f,d0                                      ; 353BA
loc_353BC:
    tst.w   $0.w(a6)                                    ; 353BC flags
    beq.b   loc_353CE                                   ; 353C0
    lea.l   $80(a6),a6                                  ; 353C2 objeto_acoplado
    dbra    d0,loc_353BC                                ; 353C6
    movea.w (a7)+,a6                                    ; 353CA
    rts                                                 ; 353CC
loc_353CE:
    move.w  #$8000,$0.w(a6)                             ; 353CE flags
    lea.l   death_adder_magia_a(pc),a0                  ; 353D4 death_adder_magia_a
    move.l  a0,$2(a6)                                   ; 353D8 manipulador
    lea.l   script_36108(pc),a0                         ; 353DC script_36108
    move.l  a0,$28(a6)                                  ; 353E0 script
    move.b  #$61,$b(a6)                                 ; 353E4 paleta
    move.w  $26(a5),$38(a6)                             ; 353EA registro_de_ia
    move.w  $2c(a5),$2c(a6)                             ; 353F0 x_base
    move.w  $30(a5),d0                                  ; 353F6
    addq.w  #$1,d0                                      ; 353FA
    move.w  d0,$30(a6)                                  ; 353FC z_base
    move.w  $34(a5),$34(a6)                             ; 35400 y_base
    move.w  $c(a5),$c(a6)                               ; 35406 direcao(b7)/costas(b4)
    move.b  #$1,$d(a6)                                  ; 3540C
    clr.b   $e(a6)                                      ; 35412
    clr.b   $23(a6)                                     ; 35416 passo_do_script
    move.b  #$1,$24(a6)                                 ; 3541A duracao_do_passo
    jsr     aloca_paleta.l                              ; 35420 Procura ou carrega a paleta +$0B numa das linhas do hardware.
    movea.w (a7)+,a6                                    ; 35426
    clr.w   $5c(a6)                                     ; 35428
    rts                                                 ; 3542C

* Manipulador de objeto.
death_adder_magia_a:
    jsr     restaura_posicao.l                          ; 3542E Volta a posicao base antes do deslocamento do script.
    tst.b   $23(a6)                                     ; 35434 passo_do_script
    bne.b   loc_3545E                                   ; 35438
    cmpi.b  #$4,$24(a6)                                 ; 3543A duracao_do_passo
    bne.b   loc_35446                                   ; 35440
    bsr.b   sub_3546A                                   ; 35442
    bra.b   loc_3545E                                   ; 35444
loc_35446:
    cmpi.b  #$2,$24(a6)                                 ; 35446 duracao_do_passo
    bne.b   loc_3545E                                   ; 3544C
loc_3544E:
    clr.w   $0.w(a6)                                    ; 3544E flags
    jsr     libera_paleta.l                             ; 35452 Libera a linha de paleta do objeto.
    jmp     oculta_sprite.l                             ; 35458
loc_3545E:
    jsr     script_com_caixa_salvando.l                 ; 3545E Salva a posicao base e cai em $BD66.
    jmp     desenha_base_centro.l                       ; 35464

sub_3546A:
    move.w  a6,-(a7)                                    ; 3546A
    movea.l a6,a5                                       ; 3546C
    lea.l   $d400.w,a6                                  ; 3546E
    moveq   #$f,d0                                      ; 35472
loc_35474:
    tst.w   $0.w(a6)                                    ; 35474 flags
    beq.b   loc_35486                                   ; 35478
    lea.l   $80(a6),a6                                  ; 3547A objeto_acoplado
    dbra    d0,loc_35474                                ; 3547E
    movea.w (a7)+,a6                                    ; 35482
    rts                                                 ; 35484
loc_35486:
    move.w  #$8000,$0.w(a6)                             ; 35486 flags
    lea.l   death_adder_magia_b(pc),a0                  ; 3548C death_adder_magia_b
    move.l  a0,$2(a6)                                   ; 35490 manipulador
    lea.l   script_3618E(pc),a0                         ; 35494 script_3618E
    move.l  a0,$28(a6)                                  ; 35498 script
    move.b  #$61,$b(a6)                                 ; 3549C paleta
    move.w  $c(a5),$c(a6)                               ; 354A2 direcao(b7)/costas(b4)
    move.w  #$38,d0                                     ; 354A8
    btst.b  #$7,$c(a6)                                  ; 354AC direcao(b7)/costas(b4)
    beq.b   loc_354B6                                   ; 354B2
    neg.w   d0                                          ; 354B4
loc_354B6:
    add.w   $2c(a5),d0                                  ; 354B6
    move.w  d0,$2c(a6)                                  ; 354BA x_base
    move.w  $38(a5),$38(a6)                             ; 354BE registro_de_ia
    move.w  $30(a5),$30(a6)                             ; 354C4 z_base
    move.w  $34(a5),$34(a6)                             ; 354CA y_base
    move.b  #$1,$d(a6)                                  ; 354D0
    clr.b   $5b(a6)                                     ; 354D6
    clr.b   $58(a6)                                     ; 354DA colisao
    clr.b   $e(a6)                                      ; 354DE
    clr.b   $23(a6)                                     ; 354E2 passo_do_script
    move.b  #$1,$24(a6)                                 ; 354E6 duracao_do_passo
    clr.b   $25(a6)                                     ; 354EC
    move.w  #$f808,$52(a6)                              ; 354F0
    move.w  #$1000,$42(a6)                              ; 354F6 acel_x
    clr.w   $48(a6)                                     ; 354FC acel_z
    clr.w   $40(a6)                                     ; 35500 vel_x
    clr.w   $46(a6)                                     ; 35504 vel_z
    jsr     aloca_paleta.l                              ; 35508 Procura ou carrega a paleta +$0B numa das linhas do hardware.
    movea.w (a7)+,a6                                    ; 3550E
    rts                                                 ; 35510

* Manipulador de objeto.
death_adder_magia_b:
    move.w  $ed32.w,d0                                  ; 35512 camera_x
    addq.w  #$8,d0                                      ; 35516
    cmp.w   $2c(a6),d0                                  ; 35518 x_base
    bcc.w   loc_355E8                                   ; 3551C
    move.b  $58(a6),d0                                  ; 35520 colisao
    andi.w  #$c0,d0                                     ; 35524
    bne.w   loc_355E8                                   ; 35528
    jsr     restaura_posicao.l                          ; 3552C Volta a posicao base antes do deslocamento do script.
    clr.w   $44(a6)                                     ; 35532 alvo_vel_x
    clr.w   $4a(a6)                                     ; 35536 alvo_vel_z
    addq.b  #$1,$25(a6)                                 ; 3553A
    cmpi.b  #$4,$25(a6)                                 ; 3553E
    bcs.b   loc_35596                                   ; 35544
    clr.b   $25(a6)                                     ; 35546
    move.w  $42(a6),$44(a6)                             ; 3554A acel_x; alvo_vel_x
    btst.b  #$7,$c(a6)                                  ; 35550 direcao(b7)/costas(b4)
    beq.b   loc_3555C                                   ; 35556
    neg.w   $44(a6)                                     ; 35558 alvo_vel_x
loc_3555C:
    movea.w $38(a6),a5                                  ; 3555C registro_de_ia
    move.w  #$2000,d0                                   ; 35560
    move.w  $30(a5),d1                                  ; 35564
    cmp.w   $30(a6),d1                                  ; 35568 z_base
    beq.b   loc_3558A                                   ; 3556C
    bpl.b   loc_35572                                   ; 3556E
    neg.w   d0                                          ; 35570
loc_35572:
    move.w  d0,$4a(a6)                                  ; 35572 alvo_vel_z
    addi.w  #$100,$48(a6)                               ; 35576 acel_z
    cmpi.w  #$2001,$48(a6)                              ; 3557C acel_z
    bcs.b   loc_3558A                                   ; 35582
    move.w  #$2000,$48(a6)                              ; 35584 acel_z
loc_3558A:
    bsr.w   sub_35628                                   ; 3558A
    moveq   #-$47,d0                                    ; 3558E
    jsr     toca_som.l                                  ; 35590 Poe o comando D0 na fila $EC40.
loc_35596:
    jsr     acelera_x.l                                 ; 35596 Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z.l                                 ; 3559C Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade.l                                 ; 355A2 Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao.l                           ; 355A8 Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     colisao_cenario.l                           ; 355AE Compara com o mapa de alturas.
    jsr     script_com_caixa_salvando.l                 ; 355B4 Salva a posicao base e cai em $BD66.
    lea.l   loc_36176(pc),a0                            ; 355BA
    move.b  $23(a6),d0                                  ; 355BE passo_do_script
    andi.w  #$3,d0                                      ; 355C2
    add.w   d0,d0                                       ; 355C6
    add.w   d0,d0                                       ; 355C8
    movea.l (a0,d0.w),a0                                ; 355CA
    move.l  a0,$28(a6)                                  ; 355CE script
    jsr     sub_0ADB2.l                                 ; 355D2
    tst.b   d0                                          ; 355D8
    beq.b   loc_355E2                                   ; 355DA
    move.b  #$c0,$58(a6)                                ; 355DC colisao
loc_355E2:
    jmp     desenha_base_centro.l                       ; 355E2
loc_355E8:
    moveq   #-$46,d0                                    ; 355E8
    jsr     toca_som.l                                  ; 355EA Poe o comando D0 na fila $EC40.
    lea.l   death_adder_magia_c(pc),a0                  ; 355F0 death_adder_magia_c
    move.l  a0,$2(a6)                                   ; 355F4 manipulador
    lea.l   script_3626E(pc),a0                         ; 355F8 script_3626E
    move.l  a0,$28(a6)                                  ; 355FC script
    move.b  #$3b,$b(a6)                                 ; 35600 paleta
    clr.w   $40(a6)                                     ; 35606 vel_x
    clr.w   $46(a6)                                     ; 3560A vel_z
    clr.b   $23(a6)                                     ; 3560E passo_do_script
    move.b  #$1,$24(a6)                                 ; 35612 duracao_do_passo
    jsr     libera_paleta.l                             ; 35618 Libera a linha de paleta do objeto.
    jsr     aloca_paleta.l                              ; 3561E Procura ou carrega a paleta +$0B numa das linhas do hardware.
    bra.w   death_adder_magia_c                         ; 35624

sub_35628:
    move.w  a6,-(a7)                                    ; 35628
    movea.l a6,a5                                       ; 3562A
    lea.l   $d400.w,a6                                  ; 3562C
    moveq   #$f,d0                                      ; 35630
loc_35632:
    tst.w   $0.w(a6)                                    ; 35632 flags
    beq.b   loc_35644                                   ; 35636
    lea.l   $80(a6),a6                                  ; 35638 objeto_acoplado
    dbra    d0,loc_35632                                ; 3563C
    movea.w (a7)+,a6                                    ; 35640
    rts                                                 ; 35642
loc_35644:
    move.w  #$8000,$0.w(a6)                             ; 35644 flags
    lea.l   death_adder_magia_c(pc),a0                  ; 3564A death_adder_magia_c
    move.l  a0,$2(a6)                                   ; 3564E manipulador
    lea.l   script_362AC(pc),a0                         ; 35652 script_362AC
    move.l  a0,$28(a6)                                  ; 35656 script
    move.b  #$60,$b(a6)                                 ; 3565A paleta
    move.w  $c(a5),$c(a6)                               ; 35660 direcao(b7)/costas(b4)
    move.w  $2c(a5),$2c(a6)                             ; 35666 x_base
    move.w  $30(a5),$30(a6)                             ; 3566C z_base
    move.w  $34(a5),$34(a6)                             ; 35672 y_base
    move.b  #$1,$d(a6)                                  ; 35678
    clr.b   $58(a6)                                     ; 3567E colisao
    clr.b   $e(a6)                                      ; 35682
    clr.b   $23(a6)                                     ; 35686 passo_do_script
    move.b  #$1,$24(a6)                                 ; 3568A duracao_do_passo
    jsr     aloca_paleta.l                              ; 35690 Procura ou carrega a paleta +$0B numa das linhas do hardware.
    movea.w (a7)+,a6                                    ; 35696
    rts                                                 ; 35698

* Manipulador de objeto.
death_adder_magia_c:
    jsr     restaura_posicao.l                          ; 3569A Volta a posicao base antes do deslocamento do script.
    tst.b   $23(a6)                                     ; 356A0 passo_do_script
    bne.b   loc_356B0                                   ; 356A4
    cmpi.b  #$2,$24(a6)                                 ; 356A6 duracao_do_passo
    beq.w   loc_3544E                                   ; 356AC
loc_356B0:
    jsr     script_com_caixa_salvando.l                 ; 356B0 Salva a posicao base e cai em $BD66.
    jmp     desenha_base_centro.l                       ; 356B6

death_adder_reacao_00:
    cmpi.b  #$2,$7b(a6)                                 ; 356BC vulnerabilidade
    bcc.w   death_adder_reacao_04                       ; 356C2
    tst.b   $70(a6)                                     ; 356C6 energia
    beq.w   death_adder_reacao_04                       ; 356CA
    moveq   #-$6d,d0                                    ; 356CE
    tst.b   $7b(a6)                                     ; 356D0 vulnerabilidade
    bne.b   death_adder_reacao_01                       ; 356D4
    move.b  #$6,$22(a6)                                 ; 356D6 estado
    lea.l   script_35F20(pc),a0                         ; 356DC script_35F20
    bra.b   loc_35710                                   ; 356E0

death_adder_reacao_01:
    moveq   #-$6d,d0                                    ; 356E2
    move.b  #$2,$79(a6)                                 ; 356E4 golpe_recebido
    move.b  #$7,$22(a6)                                 ; 356EA estado
    lea.l   script_35F44(pc),a0                         ; 356F0 script_35F44
    bra.b   loc_35710                                   ; 356F4

death_adder_reacao_02:
    moveq   #-$6c,d0                                    ; 356F6
    move.b  #$8,$22(a6)                                 ; 356F8 estado
    lea.l   script_35F74(pc),a0                         ; 356FE script_35F74
    bra.b   loc_35710                                   ; 35702

death_adder_reacao_03:
    moveq   #-$6c,d0                                    ; 35704
    move.b  #$9,$22(a6)                                 ; 35706 estado
    lea.l   script_35F74(pc),a0                         ; 3570C script_35F74
loc_35710:
    move.b  $79(a6),$7b(a6)                             ; 35710 golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                     ; 35716 golpe_recebido
    move.l  a0,$28(a6)                                  ; 3571A script
    jsr     toca_som.l                                  ; 3571E Poe o comando D0 na fila $EC40.
    clr.b   $23(a6)                                     ; 35724 passo_do_script
    move.b  #$1,$24(a6)                                 ; 35728 duracao_do_passo
    moveq   #$0,d0                                      ; 3572E
    move.w  d0,$40(a6)                                  ; 35730 vel_x
    move.w  d0,$44(a6)                                  ; 35734 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 35738 vel_z
    move.w  d0,$4a(a6)                                  ; 3573C alvo_vel_z
    move.b  $7a(a6),d0                                  ; 35740
    jmp     desconta_energia.l                          ; 35744

death_adder_estado_06:
    tst.b   $23(a6)                                     ; 3574A passo_do_script
    bne.w   loc_35AF4                                   ; 3574E
    cmpi.b  #$2,$24(a6)                                 ; 35752 duracao_do_passo
    bne.w   loc_35AF4                                   ; 35758
    clr.b   $7b(a6)                                     ; 3575C vulnerabilidade
    bra.w   loc_34EFE                                   ; 35760

death_adder_reacao_04:
    move.b  #$ff,$79(a6)                                ; 35764 golpe_recebido
    move.b  #$a,$22(a6)                                 ; 3576A estado
    move.b  $79(a6),$7b(a6)                             ; 35770 golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                     ; 35776 golpe_recebido
    clr.b   $23(a6)                                     ; 3577A passo_do_script
    move.b  #$1,$24(a6)                                 ; 3577E duracao_do_passo
    moveq   #$0,d0                                      ; 35784
    move.w  d0,$46(a6)                                  ; 35786 vel_z
    move.w  d0,$4a(a6)                                  ; 3578A alvo_vel_z
    move.w  #$fd00,d1                                   ; 3578E
    btst.b  #$7,$c(a6)                                  ; 35792 direcao(b7)/costas(b4)
    beq.b   loc_3579C                                   ; 35798
    neg.w   d1                                          ; 3579A
loc_3579C:
    move.w  #$fc00,$4c(a6)                              ; 3579C vel_y
    move.w  d1,$40(a6)                                  ; 357A2 vel_x
    move.w  d1,$44(a6)                                  ; 357A6 alvo_vel_x
    bclr.b  #$4,$58(a6)                                 ; 357AA colisao
    move.b  $7a(a6),d0                                  ; 357B0
    jsr     desconta_energia.l                          ; 357B4 Desconta D0 da energia +$70.
    lea.l   script_35F98(pc),a0                         ; 357BA script_35F98
    moveq   #-$6b,d0                                    ; 357BE
    tst.b   $70(a6)                                     ; 357C0 energia
    bne.b   loc_357FC                                   ; 357C4
    moveq   #$8,d1                                      ; 357C6
    jsr     ia_perde_registro.l                         ; 357C8 Libera o registro e conta a derrota.
    bsr.w   death_adder_estado_15                       ; 357CE
    move.b  #$1,$eccc.w                                 ; 357D2
    move.w  $40(a6),d1                                  ; 357D8 vel_x
    asr.w   #$1,d1                                      ; 357DC
    move.w  d1,$40(a6)                                  ; 357DE vel_x
    move.w  d1,$44(a6)                                  ; 357E2 alvo_vel_x
    move.w  $4c(a6),d1                                  ; 357E6 vel_y
    asr.w   #$1,d1                                      ; 357EA
    move.w  d1,$4c(a6)                                  ; 357EC vel_y
    move.b  #$b,$22(a6)                                 ; 357F0 estado
    lea.l   script_35FE0(pc),a0                         ; 357F6 script_35FE0
    moveq   #-$6b,d0                                    ; 357FA
loc_357FC:
    move.l  a0,$28(a6)                                  ; 357FC script
    jmp     toca_som.l                                  ; 35800

death_adder_estado_10:
    btst.b  #$4,$58(a6)                                 ; 35806 colisao
    bne.w   death_adder_estado_12                       ; 3580C
    bra.w   loc_35AF4                                   ; 35810

death_adder_estado_12:
    move.b  #$1,$eca5.w                                 ; 35814
    tst.b   $70(a6)                                     ; 3581A energia
    beq.w   sub_35878                                   ; 3581E
    move.b  #$ff,$7b(a6)                                ; 35822 vulnerabilidade
    clr.b   $79(a6)                                     ; 35828 golpe_recebido
    move.b  #$d,$22(a6)                                 ; 3582C estado
    lea.l   script_36028(pc),a0                         ; 35832 script_36028
    move.l  a0,$28(a6)                                  ; 35836 script
    clr.b   $23(a6)                                     ; 3583A passo_do_script
    move.b  #$1,$24(a6)                                 ; 3583E duracao_do_passo
    moveq   #$0,d0                                      ; 35844
    move.w  d0,$40(a6)                                  ; 35846 vel_x
    move.w  d0,$44(a6)                                  ; 3584A alvo_vel_x
    move.w  d0,$46(a6)                                  ; 3584E vel_z
    move.w  d0,$4a(a6)                                  ; 35852 alvo_vel_z
    moveq   #-$60,d0                                    ; 35856
    jmp     toca_som.l                                  ; 35858

death_adder_estado_13:
    tst.b   $23(a6)                                     ; 3585E passo_do_script
    bne.w   loc_35AF4                                   ; 35862
    cmpi.b  #$2,$24(a6)                                 ; 35866 duracao_do_passo
    bne.w   loc_35AF4                                   ; 3586C
    clr.b   $7b(a6)                                     ; 35870 vulnerabilidade
    bra.w   loc_34EFE                                   ; 35874

sub_35878:
    move.b  #$ff,$7b(a6)                                ; 35878 vulnerabilidade
    clr.b   $79(a6)                                     ; 3587E golpe_recebido
    move.b  #$e,$22(a6)                                 ; 35882 estado
    lea.l   script_36058(pc),a0                         ; 35888 script_36058
    move.l  a0,$28(a6)                                  ; 3588C script
    clr.b   $23(a6)                                     ; 35890 passo_do_script
    move.b  #$1,$24(a6)                                 ; 35894 duracao_do_passo
    moveq   #$0,d0                                      ; 3589A
    move.w  d0,$40(a6)                                  ; 3589C vel_x
    move.w  d0,$44(a6)                                  ; 358A0 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 358A4 vel_z
    move.w  d0,$4a(a6)                                  ; 358A8 alvo_vel_z
    moveq   #-$60,d0                                    ; 358AC
    jmp     toca_som.l                                  ; 358AE

death_adder_estado_14:
    bra.w   loc_35AF4                                   ; 358B4

death_adder_estado_15:
    move.l  a6,-(a7)                                    ; 358B8
    lea.l   $80(a6),a6                                  ; 358BA objeto_acoplado
    move.w  #$8000,$0.w(a6)                             ; 358BE flags
    lea.l   machado_lancado(pc),a0                      ; 358C4 machado_lancado
    move.l  a0,$2(a6)                                   ; 358C8 manipulador
    move.b  #$50,$b(a6)                                 ; 358CC paleta
    move.b  #$2,$9(a6)                                  ; 358D2 ordem_de_desenho
    move.b  #$81,$d(a6)                                 ; 358D8
    move.b  -$74(a6),$c(a6)                             ; 358DE direcao(b7)/costas(b4)
    move.w  -$54(a6),$2c(a6)                            ; 358E4 x_base
    move.w  -$50(a6),$30(a6)                            ; 358EA z_base
    move.w  -$4c(a6),d0                                 ; 358F0
    subi.w  #$40,d0                                     ; 358F4
    move.w  d0,$34(a6)                                  ; 358F8 y_base
    move.w  #$fc00,$4c(a6)                              ; 358FC vel_y
    lea.l   script_36080(pc),a0                         ; 35902 script_36080
    move.l  a0,$28(a6)                                  ; 35906 script
    clr.b   $23(a6)                                     ; 3590A passo_do_script
    move.b  #$1,$24(a6)                                 ; 3590E duracao_do_passo
    jsr     libera_paleta.l                             ; 35914 Libera a linha de paleta do objeto.
    jsr     aloca_paleta.l                              ; 3591A Procura ou carrega a paleta +$0B numa das linhas do hardware.
    movea.l (a7)+,a6                                    ; 35920
    rts                                                 ; 35922

* Manipulador de objeto.
machado_lancado:
    jsr     restaura_posicao.l                          ; 35924 Volta a posicao base antes do deslocamento do script.
    tst.b   $23(a6)                                     ; 3592A passo_do_script
    bne.b   loc_35940                                   ; 3592E
    cmpi.b  #$1,$24(a6)                                 ; 35930 duracao_do_passo
    bne.b   loc_35940                                   ; 35936
    moveq   #-$41,d0                                    ; 35938
    jsr     toca_som.l                                  ; 3593A Poe o comando D0 na fila $EC40.
loc_35940:
    move.w  -$54(a6),$10(a6)                            ; 35940 x
    move.w  -$4c(a6),d0                                 ; 35946
    cmp.w   $18(a6),d0                                  ; 3594A y
    bcs.b   loc_35968                                   ; 3594E
    jsr     gravidade_leve.l                            ; 35950 Soma $10 a velocidade Y, com teto em $200.
    jsr     integra_y.l                                 ; 35956
    jsr     script_com_caixa_salvando.l                 ; 3595C Salva a posicao base e cai em $BD66.
    jmp     desenha_base_centro.l                       ; 35962
loc_35968:
    lea.l   script_36070(pc),a0                         ; 35968 script_36070
    move.l  a0,-$58(a6)                                 ; 3596C
    moveq   #$4b,d0                                     ; 35970
    jsr     toca_som.l                                  ; 35972 Poe o comando D0 na fila $EC40.
    lea.l   sub_35990(pc),a0                            ; 35978
    move.l  a0,$2(a6)                                   ; 3597C manipulador
    move.w  #$20,$24(a6)                                ; 35980 duracao_do_passo
    bsr.w   sub_359BA                                   ; 35986
    jmp     oculta_sprite.l                             ; 3598A

sub_35990:
    move.w  $ec2a.w,d0                                  ; 35990 contador_de_quadros
    andi.w  #$7,d0                                      ; 35994
    bne.b   loc_359B8                                   ; 35998
    subq.w  #$1,$24(a6)                                 ; 3599A duracao_do_passo
    bcs.b   loc_359AE                                   ; 3599E
    move.w  $24(a6),d0                                  ; 359A0 duracao_do_passo
    addi.w  #$20,d0                                     ; 359A4
    jmp     toca_som.l                                  ; 359A8
loc_359AE:
    clr.w   $0.w(a6)                                    ; 359AE flags
    clr.w   $ed5a.w                                     ; 359B2 inimigos_vivos
    rts                                                 ; 359B6
loc_359B8:
    rts                                                 ; 359B8

sub_359BA:
    jsr     sub_0A802.l                                 ; 359BA
    move.b  #$2,$eccc.w                                 ; 359C0
    move.w  a6,-(a7)                                    ; 359C6
    movea.l a6,a5                                       ; 359C8
    lea.l   $c400.w,a6                                  ; 359CA
    moveq   #$f,d0                                      ; 359CE
loc_359D0:
    tst.w   $0.w(a6)                                    ; 359D0 flags
    beq.b   loc_359E2                                   ; 359D4
    lea.l   $100(a6),a6                                 ; 359D6 acoplado.objeto_acoplado
    dbra    d0,loc_359D0                                ; 359DA
    movea.w (a7)+,a6                                    ; 359DE
    rts                                                 ; 359E0
loc_359E2:
    move.w  #$8000,$0.w(a6)                             ; 359E2 flags
    lea.l   magia_no_chao(pc),a0                        ; 359E8 magia_no_chao
    move.l  a0,$2(a6)                                   ; 359EC manipulador
    move.b  #$5f,$b(a6)                                 ; 359F0 paleta
    move.b  #$2,$9(a6)                                  ; 359F6 ordem_de_desenho
    move.b  #$81,$d(a6)                                 ; 359FC
    move.b  $c(a5),$c(a6)                               ; 35A02 direcao(b7)/costas(b4)
    move.w  #$10,d0                                     ; 35A08
    btst.b  #$7,$c(a6)                                  ; 35A0C direcao(b7)/costas(b4)
    bne.b   loc_35A16                                   ; 35A12
    neg.w   d0                                          ; 35A14
loc_35A16:
    add.w   $2c(a5),d0                                  ; 35A16
    move.w  d0,$2c(a6)                                  ; 35A1A x_base
    move.w  $30(a5),$30(a6)                             ; 35A1E z_base
    move.w  $34(a5),d0                                  ; 35A24
    subq.w  #$6,d0                                      ; 35A28
    move.w  d0,$34(a6)                                  ; 35A2A y_base
    lea.l   script_360E2(pc),a0                         ; 35A2E script_360E2
    move.l  a0,$28(a6)                                  ; 35A32 script
    clr.b   $23(a6)                                     ; 35A36 passo_do_script
    move.b  #$1,$24(a6)                                 ; 35A3A duracao_do_passo
    move.w  #$78,$26(a6)                                ; 35A40 temporizador
    clr.b   $e(a6)                                      ; 35A46
    clr.b   $3c(a6)                                     ; 35A4A
    jsr     libera_paleta.l                             ; 35A4E Libera a linha de paleta do objeto.
    jsr     aloca_paleta.l                              ; 35A54 Procura ou carrega a paleta +$0B numa das linhas do hardware.
    movea.l a6,a5                                       ; 35A5A
    lea.l   $80(a6),a6                                  ; 35A5C objeto_acoplado
    move.w  #$8000,$0.w(a6)                             ; 35A60 flags
    lea.l   magia_no_chao(pc),a0                        ; 35A66 magia_no_chao
    move.l  a0,$2(a6)                                   ; 35A6A manipulador
    move.b  #$2,$9(a6)                                  ; 35A6E ordem_de_desenho
    move.b  #$81,$d(a6)                                 ; 35A74
    move.b  $c(a5),$c(a6)                               ; 35A7A direcao(b7)/costas(b4)
    bchg.b  #$7,$c(a6)                                  ; 35A80 direcao(b7)/costas(b4)
    move.w  $2c(a5),$2c(a6)                             ; 35A86 x_base
    move.w  $30(a5),$30(a6)                             ; 35A8C z_base
    move.w  $34(a5),$34(a6)                             ; 35A92 y_base
    lea.l   script_360E2(pc),a0                         ; 35A98 script_360E2
    move.l  a0,$28(a6)                                  ; 35A9C script
    clr.b   $23(a6)                                     ; 35AA0 passo_do_script
    move.b  #$1,$24(a6)                                 ; 35AA4 duracao_do_passo
    move.w  #$78,$26(a6)                                ; 35AAA temporizador
    move.b  #$ff,$3c(a6)                                ; 35AB0
    move.b  $a(a5),$a(a6)                               ; 35AB6
    movea.w (a7)+,a6                                    ; 35ABC
    rts                                                 ; 35ABE

* Manipulador de objeto.
magia_no_chao:
    jsr     restaura_posicao.l                          ; 35AC0 Volta a posicao base antes do deslocamento do script.
    subq.w  #$1,$26(a6)                                 ; 35AC6 temporizador
    bcs.b   loc_35AD8                                   ; 35ACA
    jsr     script_com_caixa_salvando.l                 ; 35ACC Salva a posicao base e cai em $BD66.
    jmp     desenha_base_centro.l                       ; 35AD2
loc_35AD8:
    tst.b   $3c(a6)                                     ; 35AD8
    beq.b   loc_35AE4                                   ; 35ADC
    move.b  #$ff,$eccb.w                                ; 35ADE
loc_35AE4:
    clr.w   $0.w(a6)                                    ; 35AE4 flags
    jsr     libera_paleta.l                             ; 35AE8 Libera a linha de paleta do objeto.
    jmp     oculta_sprite.l                             ; 35AEE
loc_35AF4:
    jsr     acelera_x.l                                 ; 35AF4 Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z.l                                 ; 35AFA Leva a velocidade Z ate o alvo +$4A com passo +$48.
    cmpi.b  #$b,$22(a6)                                 ; 35B00 estado
    bne.b   loc_35B10                                   ; 35B06
    jsr     gravidade_leve.l                            ; 35B08 Soma $10 a velocidade Y, com teto em $200.
    bra.b   loc_35B16                                   ; 35B0E
loc_35B10:
    jsr     gravidade.l                                 ; 35B10 Soma $40 a velocidade Y, com teto em $800.
loc_35B16:
    jsr     integra_posicao.l                           ; 35B16 Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     colisao_cenario.l                           ; 35B1C Compara com o mapa de alturas.
    move.w  $ed32.w,d0                                  ; 35B22 camera_x
    addi.w  #$30,d0                                     ; 35B26
    cmp.w   $10(a6),d0                                  ; 35B2A x
    bcs.b   loc_35B3A                                   ; 35B2E
    move.w  d0,$10(a6)                                  ; 35B30 x
    bset.b  #$7,$58(a6)                                 ; 35B34 colisao
loc_35B3A:
    jsr     ia_distancias.l                             ; 35B3A Distancia ao quadrado ate cada jogador e escolha do alvo.
    jsr     script_com_caixa_salvando.l                 ; 35B40 Salva a posicao base e cai em $BD66.
    jsr     toca_som_do_golpe.l                         ; 35B46 Toca +$3E no segundo passo do script.
    jsr     sub_0ADB2.l                                 ; 35B4C
    jmp     desenha_base_centro.l                       ; 35B52
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 35B58
    dc.w    $4E71,$4E71,$4E71,$4E71                     ; 35B68
loc_35B70:
    dc.w    $5C00,$3C00,$4C00,$2C00,$2400,$4400,$3400,$5400; 35B70
tabela_de_estados_death_adder:
    dc.l    death_adder_estado_00
    dc.l    death_adder_estado_01
    dc.l    death_adder_estado_02
    dc.l    death_adder_estado_03
    dc.l    death_adder_estado_04
    dc.l    death_adder_estado_04
    dc.l    death_adder_estado_06
    dc.l    death_adder_estado_06
    dc.l    death_adder_estado_06
    dc.l    death_adder_estado_06
    dc.l    death_adder_estado_10
    dc.l    death_adder_estado_10
    dc.l    death_adder_estado_12
    dc.l    death_adder_estado_13
    dc.l    death_adder_estado_14
    dc.l    death_adder_estado_15
    dc.l    death_adder_estado_16
    dc.l    death_adder_estado_16
    dc.l    death_adder_estado_16
    dc.l    death_adder_estado_16
    dc.l    death_adder_estado_16
    dc.l    death_adder_estado_16
    dc.l    death_adder_estado_22
    dc.l    death_adder_estado_22
    dc.l    death_adder_estado_04
    dc.l    death_adder_estado_04
    dc.l    death_adder_estado_04
tabela_de_reacoes_death_adder:
    dc.l    death_adder_reacao_00
    dc.l    death_adder_reacao_01
    dc.l    death_adder_reacao_02
    dc.l    death_adder_reacao_03
    dc.l    death_adder_reacao_04
    dc.l    death_adder_reacao_04
    dc.l    death_adder_estado_12
    dc.l    death_adder_estado_12
    dc.l    death_adder_estado_12
    dc.l    death_adder_estado_12
    dc.l    death_adder_estado_12
tabela_de_alcance_dos_golpes_death_adder:
    dc.w    $0003,$5E14,$0003,$5E14,$0003,$5E14,$0003,$5E14; 35C18
    dc.w    $0003,$5E14,$0003,$5E14,$0003,$5E14         ; 35C28
tabela_de_golpes_death_adder:
    dc.l    death_adder_golpe_0
    dc.l    death_adder_golpe_0
    dc.l    death_adder_golpe_0
    dc.l    death_adder_golpe_0
    dc.l    death_adder_golpe_0
    dc.l    death_adder_golpe_0
    dc.l    death_adder_golpe_0
    dc.w    $0000,$00FF,$0000,$0000                     ; 35C50
script_35C58:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $0A,$01,$FF,$FC,$00,$04,$F5,$13,$AC,$FC,$01,$94     ; dur 10 dx -4 dy 4 quadro 404
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 35C66
script_35C70:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $06,$01,$FF,$FD,$00,$01,$F4,$12,$AF,$FF,$01,$93     ; dur 6 dx -3 dy 1 quadro 403
    dc.b    $06,$01,$FF,$FC,$00,$04,$F5,$13,$AC,$FC,$01,$94     ; dur 6 dx -4 dy 4 quadro 404
    dc.b    $06,$01,$FF,$FB,$00,$04,$F6,$14,$AC,$FC,$01,$95     ; dur 6 dx -5 dy 4 quadro 405
    dc.b    $06,$01,$FF,$FB,$00,$09,$F6,$14,$A7,$F7,$01,$96     ; dur 6 dx -5 dy 9 quadro 406
    dc.b    $06,$01,$FF,$FC,$00,$06,$F5,$13,$AA,$FA,$01,$97     ; dur 6 dx -4 dy 6 quadro 407
    dc.b    $06,$01,$00,$00,$00,$02,$F1,$0F,$AE,$FE,$01,$98     ; dur 6 dx 0 dy 2 quadro 408
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 35CBA
script_35CC4:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $06,$01,$00,$00,$00,$02,$F1,$0F,$AE,$FE,$01,$98     ; dur 6 dx 0 dy 2 quadro 408
    dc.b    $06,$01,$FF,$FC,$00,$06,$F5,$13,$AA,$FA,$01,$97     ; dur 6 dx -4 dy 6 quadro 407
    dc.b    $06,$01,$FF,$FB,$00,$09,$F6,$14,$A7,$F7,$01,$96     ; dur 6 dx -5 dy 9 quadro 406
    dc.b    $06,$01,$FF,$FB,$00,$04,$F6,$14,$AC,$FC,$01,$95     ; dur 6 dx -5 dy 4 quadro 405
    dc.b    $06,$01,$FF,$FC,$00,$04,$F5,$13,$AC,$FC,$01,$94     ; dur 6 dx -4 dy 4 quadro 404
    dc.b    $06,$01,$FF,$FD,$00,$01,$F4,$12,$AF,$FF,$01,$93     ; dur 6 dx -3 dy 1 quadro 403
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 35D0E
script_35D18:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $06,$01,$FF,$FE,$00,$01,$F3,$11,$AF,$FF,$01,$99     ; dur 6 dx -2 dy 1 quadro 409
    dc.b    $06,$01,$FF,$FF,$00,$04,$F2,$10,$AC,$FC,$01,$9A     ; dur 6 dx -1 dy 4 quadro 410
    dc.b    $06,$01,$FF,$FF,$00,$06,$F2,$10,$AA,$FA,$01,$9B     ; dur 6 dx -1 dy 6 quadro 411
    dc.b    $06,$01,$FF,$FF,$00,$06,$F2,$10,$AA,$FA,$01,$9C     ; dur 6 dx -1 dy 6 quadro 412
    dc.b    $06,$01,$FF,$FF,$00,$01,$F2,$10,$AF,$FF,$01,$9D     ; dur 6 dx -1 dy 1 quadro 413
    dc.b    $06,$01,$FF,$FE,$00,$02,$F3,$11,$AE,$FE,$01,$9E     ; dur 6 dx -2 dy 2 quadro 414
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 35D62
script_35D6C:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $06,$01,$FF,$FE,$00,$02,$F3,$11,$AE,$FE,$01,$9E     ; dur 6 dx -2 dy 2 quadro 414
    dc.b    $06,$01,$FF,$FF,$00,$01,$F2,$10,$AF,$FF,$01,$9D     ; dur 6 dx -1 dy 1 quadro 413
    dc.b    $06,$01,$FF,$FF,$00,$06,$F2,$10,$AA,$FA,$01,$9C     ; dur 6 dx -1 dy 6 quadro 412
    dc.b    $06,$01,$FF,$FF,$00,$06,$F2,$10,$AA,$FA,$01,$9B     ; dur 6 dx -1 dy 6 quadro 411
    dc.b    $06,$01,$FF,$FF,$00,$04,$F2,$10,$AC,$FC,$01,$9A     ; dur 6 dx -1 dy 4 quadro 410
    dc.b    $06,$01,$FF,$FE,$00,$01,$F3,$11,$AF,$FF,$01,$99     ; dur 6 dx -2 dy 1 quadro 409
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 35DB6
script_35DC0:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $06,$01,$00,$04,$00,$00,$ED,$0B,$B0,$00,$01,$A4     ; dur 6 dx 4 dy 0 quadro 420
    dc.b    $06,$01,$00,$00,$00,$00,$F1,$0F,$B0,$00,$01,$A5     ; dur 6 dx 0 dy 0 quadro 421
    dc.b    $06,$01,$00,$00,$00,$00,$F1,$0F,$B0,$00,$01,$A6     ; dur 6 dx 0 dy 0 quadro 422
    dc.b    $06,$01,$00,$05,$00,$00,$EC,$0A,$B0,$00,$01,$A7     ; dur 6 dx 5 dy 0 quadro 423
    dc.b    $06,$01,$00,$03,$00,$00,$EE,$0C,$B0,$00,$01,$A8     ; dur 6 dx 3 dy 0 quadro 424
    dc.b    $06,$01,$00,$03,$00,$00,$EE,$0C,$B0,$00,$01,$A9     ; dur 6 dx 3 dy 0 quadro 425
    dc.w    $FFFF,$0510,$0004,$C850,$D8EC               ; 35E0A
script_35E14:
* script de 12 bytes por passo, 8 passos
    dc.w    8
    dc.b    $08,$01,$FF,$F6,$00,$02,$FB,$19,$AE,$FE,$01,$A3     ; dur 8 dx -10 dy 2 quadro 419
    dc.b    $04,$01,$FF,$F2,$00,$02,$FF,$1D,$AE,$FE,$01,$9F     ; dur 4 dx -14 dy 2 quadro 415
    dc.b    $04,$01,$00,$00,$00,$02,$F1,$0F,$AE,$FE,$01,$A0     ; dur 4 dx 0 dy 2 quadro 416
    dc.b    $04,$01,$00,$07,$00,$02,$EA,$08,$AE,$FE,$01,$A1     ; dur 4 dx 7 dy 2 quadro 417
    dc.b    $01,$01,$00,$0A,$00,$02,$E7,$05,$AE,$FE,$01,$A2     ; dur 1 dx 10 dy 2 quadro 418
    dc.b    $03,$01,$00,$0A,$00,$02,$E7,$05,$AE,$FE,$01,$A2     ; dur 3 dx 10 dy 2 quadro 418
    dc.b    $06,$01,$FF,$F6,$00,$02,$FB,$19,$AE,$FE,$01,$A3     ; dur 6 dx -10 dy 2 quadro 419
    dc.b    $0C,$01,$FF,$F6,$00,$02,$FB,$19,$AE,$FE,$01,$A3     ; dur 12 dx -10 dy 2 quadro 419
    dc.w    $8000,$0000,$8000,$0000,$81BB,$E3CF,$8000,$0000; 35E76
    dc.w    $81BC,$28EC,$81BC,$28EC,$81BD,$03EB,$8000,$0000; 35E86
    dc.w    $0010,$000A,$C858,$D8EC                     ; 35E96
script_35E9E:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $3C,$01,$00,$1F,$00,$02,$DE,$FC,$C6,$FE,$02,$BB     ; dur 60 dx 31 dy 2 quadro 699
    dc.b    $08,$01,$00,$00,$00,$00,$F1,$0F,$B0,$00,$02,$B7     ; dur 8 dx 0 dy 0 quadro 695
    dc.b    $08,$01,$00,$10,$00,$00,$E1,$FF,$B0,$00,$02,$B8     ; dur 8 dx 16 dy 0 quadro 696
    dc.b    $14,$01,$00,$18,$00,$02,$E1,$FF,$B6,$FE,$02,$B9     ; dur 20 dx 24 dy 2 quadro 697
    dc.b    $04,$01,$00,$19,$00,$02,$E0,$FE,$BE,$FE,$02,$BA     ; dur 4 dx 25 dy 2 quadro 698
    dc.b    $08,$01,$00,$1F,$00,$02,$DE,$FC,$C6,$FE,$02,$BB     ; dur 8 dx 31 dy 2 quadro 699
    dc.w    $8000,$0000,$8000,$0000,$8000,$0000,$8000,$0000; 35EE8
    dc.w    $82B9,$FF00,$82BA,$FA00,$0510,$0000,$0010,$BAE2; 35EF8
script_35F08:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $08,$01,$00,$00,$00,$00,$F1,$0F,$B8,$00,$01,$01     ; dur 8 dx 0 dy 0 quadro 257
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 35F16
script_35F20:
* script de 12 bytes por passo, 2 passos
    dc.w    2
    dc.b    $3C,$01,$00,$02,$00,$02,$EF,$0D,$AE,$FE,$01,$AD     ; dur 60 dx 2 dy 2 quadro 429
    dc.b    $06,$01,$00,$0C,$00,$02,$E5,$03,$AE,$FE,$01,$AE     ; dur 6 dx 12 dy 2 quadro 430
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 35F3A
script_35F44:
* script de 12 bytes por passo, 3 passos
    dc.w    3
    dc.b    $3C,$01,$00,$0B,$00,$02,$E6,$04,$CC,$FE,$01,$AF     ; dur 60 dx 11 dy 2 quadro 431
    dc.b    $10,$01,$00,$0C,$00,$02,$E5,$03,$AE,$FE,$01,$AE     ; dur 16 dx 12 dy 2 quadro 430
    dc.b    $06,$01,$00,$02,$00,$02,$EF,$0D,$AE,$FE,$01,$AD     ; dur 6 dx 2 dy 2 quadro 429
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 35F6A
script_35F74:
* script de 12 bytes por passo, 2 passos
    dc.w    2
    dc.b    $3C,$01,$00,$0B,$00,$02,$E6,$04,$CC,$FE,$01,$AF     ; dur 60 dx 11 dy 2 quadro 431
    dc.b    $06,$01,$00,$13,$00,$02,$DE,$FC,$CC,$FE,$01,$B0     ; dur 6 dx 19 dy 2 quadro 432
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 35F8E
script_35F98:
* script de 12 bytes por passo, 5 passos
    dc.w    5
    dc.b    $08,$01,$00,$00,$00,$16,$F1,$0F,$EA,$EA,$01,$AA     ; dur 8 dx 0 dy 22 quadro 426
    dc.b    $08,$01,$00,$0C,$00,$02,$E5,$03,$FE,$FE,$01,$AE     ; dur 8 dx 12 dy 2 quadro 430
    dc.b    $10,$01,$00,$00,$00,$00,$F1,$0F,$00,$00,$01,$B1     ; dur 16 dx 0 dy 0 quadro 433
    dc.b    $FF,$01,$00,$00,$00,$00,$F1,$0F,$00,$00,$01,$B2     ; dur 255 dx 0 dy 0 quadro 434
    dc.b    $FF,$01,$00,$00,$00,$00,$F1,$0F,$00,$00,$01,$B2     ; dur 255 dx 0 dy 0 quadro 434
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 35FD6
script_35FE0:
* script de 12 bytes por passo, 5 passos
    dc.w    5
    dc.b    $08,$01,$00,$00,$00,$16,$F1,$0F,$EA,$EA,$01,$B5     ; dur 8 dx 0 dy 22 quadro 437
    dc.b    $08,$01,$00,$0C,$00,$02,$E5,$03,$FE,$FE,$01,$AE     ; dur 8 dx 12 dy 2 quadro 430
    dc.b    $10,$01,$00,$00,$00,$00,$F1,$0F,$00,$00,$01,$B3     ; dur 16 dx 0 dy 0 quadro 435
    dc.b    $FF,$01,$00,$00,$00,$00,$F1,$0F,$00,$00,$01,$B4     ; dur 255 dx 0 dy 0 quadro 436
    dc.b    $FF,$01,$00,$00,$00,$00,$F1,$0F,$00,$00,$01,$B4     ; dur 255 dx 0 dy 0 quadro 436
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 3601E
script_36028:
* script de 12 bytes por passo, 3 passos
    dc.w    3
    dc.b    $08,$01,$00,$0C,$00,$13,$E5,$03,$ED,$ED,$01,$AC     ; dur 8 dx 12 dy 19 quadro 428
    dc.b    $3C,$01,$00,$00,$00,$16,$F1,$0F,$EA,$EA,$01,$AA     ; dur 60 dx 0 dy 22 quadro 426
    dc.b    $08,$01,$00,$04,$00,$13,$ED,$0B,$ED,$ED,$01,$AB     ; dur 8 dx 4 dy 19 quadro 427
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 3604E
script_36058:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $3C,$01,$00,$00,$00,$16,$F1,$0F,$EA,$EA,$01,$B5     ; dur 60 dx 0 dy 22 quadro 437
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 36066
script_36070:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $3C,$01,$00,$00,$00,$16,$F1,$0F,$EA,$EA,$01,$B6     ; dur 60 dx 0 dy 22 quadro 438
    dc.w    $FFFF                                       ; 3607E
script_36080:
* script de 12 bytes por passo, 8 passos
    dc.w    8
    dc.b    $03,$02,$FF,$FC,$FF,$F2,$04,$04,$0E,$0E,$01,$B8     ; dur 3 dx -4 dy -14 quadro 440
    dc.b    $03,$02,$FF,$FA,$FF,$FE,$06,$06,$02,$02,$01,$B9     ; dur 3 dx -6 dy -2 quadro 441
    dc.b    $03,$02,$FF,$F6,$FF,$F2,$0A,$0A,$0E,$0E,$01,$BA     ; dur 3 dx -10 dy -14 quadro 442
    dc.b    $03,$01,$FF,$FA,$FF,$E9,$06,$06,$17,$17,$01,$B7     ; dur 3 dx -6 dy -23 quadro 439
    dc.b    $03,$01,$FF,$FC,$FF,$FE,$04,$04,$02,$02,$01,$B8     ; dur 3 dx -4 dy -2 quadro 440
    dc.b    $03,$01,$FF,$FE,$FF,$FE,$02,$02,$02,$02,$01,$B9     ; dur 3 dx -2 dy -2 quadro 441
    dc.b    $03,$01,$00,$02,$FF,$F1,$FE,$FE,$0F,$0F,$01,$BA     ; dur 3 dx 2 dy -15 quadro 442
    dc.b    $03,$02,$FF,$FE,$FF,$E4,$02,$02,$1C,$1C,$01,$B7     ; dur 3 dx -2 dy -28 quadro 439
script_360E2:
* script de 12 bytes por passo, 3 passos
    dc.w    3
    dc.b    $04,$01,$FF,$F6,$00,$00,$0A,$0A,$00,$00,$02,$23     ; dur 4 dx -10 dy 0 quadro 547
    dc.b    $04,$01,$FF,$FC,$00,$00,$04,$04,$00,$00,$02,$21     ; dur 4 dx -4 dy 0 quadro 545
    dc.b    $04,$01,$FF,$F6,$00,$00,$0A,$0A,$00,$00,$02,$22     ; dur 4 dx -10 dy 0 quadro 546
script_36108:
* script de 12 bytes por passo, 9 passos
    dc.w    9
    dc.b    $04,$01,$00,$38,$00,$04,$C8,$C8,$FC,$FC,$02,$2B     ; dur 4 dx 56 dy 4 quadro 555
    dc.b    $04,$01,$00,$22,$FF,$BF,$DE,$DE,$41,$41,$02,$24     ; dur 4 dx 34 dy -65 quadro 548
    dc.b    $04,$01,$00,$22,$FF,$C0,$DE,$DE,$40,$40,$02,$25     ; dur 4 dx 34 dy -64 quadro 549
    dc.b    $04,$01,$00,$22,$FF,$C1,$DE,$DE,$3F,$3F,$02,$26     ; dur 4 dx 34 dy -63 quadro 550
    dc.b    $04,$01,$00,$22,$FF,$C2,$DE,$DE,$3E,$3E,$02,$27     ; dur 4 dx 34 dy -62 quadro 551
    dc.b    $04,$01,$00,$22,$FF,$C6,$DE,$DE,$3A,$3A,$02,$28     ; dur 4 dx 34 dy -58 quadro 552
    dc.b    $04,$01,$00,$34,$FF,$E4,$CC,$CC,$1C,$1C,$02,$29     ; dur 4 dx 52 dy -28 quadro 553
    dc.b    $04,$01,$00,$36,$00,$04,$CA,$CA,$FC,$FC,$02,$2A     ; dur 4 dx 54 dy 4 quadro 554
    dc.b    $02,$01,$00,$38,$00,$04,$C8,$C8,$FC,$FC,$02,$2B     ; dur 2 dx 56 dy 4 quadro 555
loc_36176:
    dc.w    $0003,$618E,$0003,$61C8,$0003,$6202,$0003,$623C; 36176
    dc.w    $0510,$0000,$F10F,$F6FE                     ; 36186
script_3618E:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $04,$01,$00,$00,$00,$00,$F1,$0F,$F8,$FE,$02,$2C     ; dur 4 dx 0 dy 0 quadro 556
    dc.b    $04,$01,$00,$00,$00,$00,$F1,$0F,$F8,$FE,$02,$2D     ; dur 4 dx 0 dy 0 quadro 557
    dc.b    $04,$01,$00,$00,$00,$00,$F1,$0F,$F8,$FE,$02,$2E     ; dur 4 dx 0 dy 0 quadro 558
    dc.b    $04,$01,$00,$00,$00,$00,$F1,$0F,$F8,$FE,$02,$2F     ; dur 4 dx 0 dy 0 quadro 559
    dc.w    $0510,$0001,$F10F,$F6FE                     ; 361C0
script_361C8:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $04,$01,$00,$00,$00,$00,$F1,$0F,$F8,$FE,$02,$2C     ; dur 4 dx 0 dy 0 quadro 556
    dc.b    $04,$01,$00,$00,$00,$00,$F1,$0F,$F8,$FE,$02,$2D     ; dur 4 dx 0 dy 0 quadro 557
    dc.b    $04,$01,$00,$00,$00,$00,$F1,$0F,$F8,$FE,$02,$2E     ; dur 4 dx 0 dy 0 quadro 558
    dc.b    $04,$01,$00,$00,$00,$00,$F1,$0F,$F8,$FE,$02,$2F     ; dur 4 dx 0 dy 0 quadro 559
    dc.w    $0510,$0002,$F10F,$F6FE                     ; 361FA
script_36202:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $04,$01,$00,$00,$00,$00,$F1,$0F,$F8,$FE,$02,$2C     ; dur 4 dx 0 dy 0 quadro 556
    dc.b    $04,$01,$00,$00,$00,$00,$F1,$0F,$F8,$FE,$02,$2D     ; dur 4 dx 0 dy 0 quadro 557
    dc.b    $04,$01,$00,$00,$00,$00,$F1,$0F,$F8,$FE,$02,$2E     ; dur 4 dx 0 dy 0 quadro 558
    dc.b    $04,$01,$00,$00,$00,$00,$F1,$0F,$F8,$FE,$02,$2F     ; dur 4 dx 0 dy 0 quadro 559
    dc.w    $0510,$0003,$F10F,$F6FE                     ; 36234
script_3623C:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $04,$01,$00,$00,$00,$00,$F1,$0F,$F8,$FE,$02,$2C     ; dur 4 dx 0 dy 0 quadro 556
    dc.b    $04,$01,$00,$00,$00,$00,$F1,$0F,$F8,$FE,$02,$2D     ; dur 4 dx 0 dy 0 quadro 557
    dc.b    $04,$01,$00,$00,$00,$00,$F1,$0F,$F8,$FE,$02,$2E     ; dur 4 dx 0 dy 0 quadro 558
    dc.b    $04,$01,$00,$00,$00,$00,$F1,$0F,$F8,$FE,$02,$2F     ; dur 4 dx 0 dy 0 quadro 559
script_3626E:
* script de 12 bytes por passo, 5 passos
    dc.w    5
    dc.b    $08,$01,$00,$00,$00,$00,$F1,$0F,$F8,$FE,$01,$83     ; dur 8 dx 0 dy 0 quadro 387
    dc.b    $06,$01,$00,$00,$00,$00,$F1,$0F,$F8,$FE,$01,$7F     ; dur 6 dx 0 dy 0 quadro 383
    dc.b    $06,$01,$00,$00,$00,$00,$F1,$0F,$F8,$FE,$01,$80     ; dur 6 dx 0 dy 0 quadro 384
    dc.b    $06,$01,$00,$00,$00,$00,$F1,$0F,$F8,$FE,$01,$81     ; dur 6 dx 0 dy 0 quadro 385
    dc.b    $06,$01,$00,$00,$00,$00,$F1,$0F,$F8,$FE,$01,$82     ; dur 6 dx 0 dy 0 quadro 386
script_362AC:
* script de 12 bytes por passo, 7 passos
    dc.w    7
    dc.b    $06,$01,$00,$00,$00,$00,$00,$00,$00,$00,$02,$45     ; dur 6 dx 0 dy 0 quadro 581
    dc.b    $04,$01,$00,$00,$00,$00,$00,$00,$00,$00,$02,$3F     ; dur 4 dx 0 dy 0 quadro 575
    dc.b    $04,$01,$00,$00,$00,$00,$00,$00,$00,$00,$02,$40     ; dur 4 dx 0 dy 0 quadro 576
    dc.b    $04,$01,$00,$00,$00,$00,$00,$00,$00,$00,$02,$41     ; dur 4 dx 0 dy 0 quadro 577
    dc.b    $04,$01,$00,$00,$00,$00,$00,$00,$00,$00,$02,$42     ; dur 4 dx 0 dy 0 quadro 578
    dc.b    $04,$01,$00,$00,$00,$00,$00,$00,$00,$00,$02,$43     ; dur 4 dx 0 dy 0 quadro 579
    dc.b    $04,$01,$00,$00,$00,$00,$00,$00,$00,$00,$02,$44     ; dur 4 dx 0 dy 0 quadro 580
    dc.w    $4E71,$4E71                                 ; 36302
