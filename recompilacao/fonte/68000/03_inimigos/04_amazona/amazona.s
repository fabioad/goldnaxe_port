* Golden Axe (Sega System 16B): Amazona, todas as cores
* $21854 a $23B01

cria_objeto_21854:
    move.b  #$10,$70(a6)                                ; 21854 energia
    move.b  #$63,$b(a6)                                 ; 2185A paleta
    bsr.b   sub_21898                                   ; 21860
    move.b  #$10,$3f(a6)                                ; 21862 variante
    jsr     sub_0C174.l                                 ; 21868
    moveq   #$67,d0                                     ; 2186E
    jmp     cria_arma.l                                 ; 21870

cria_objeto_21876:
    move.b  #$10,$70(a6)                                ; 21876 energia
    move.b  #$64,$b(a6)                                 ; 2187C paleta
    bsr.b   sub_21898                                   ; 21882
    move.b  #$11,$3f(a6)                                ; 21884 variante
    jsr     sub_0C174.l                                 ; 2188A
    moveq   #$67,d0                                     ; 21890
    jmp     cria_arma.l                                 ; 21892

sub_21898:
    lea.l   amazona_1(pc),a0                            ; 21898 amazona_1
    move.l  a0,$2(a6)                                   ; 2189C manipulador
    lea.l   script_224BA(pc),a0                         ; 218A0 script_224BA
    move.l  a0,$28(a6)                                  ; 218A4 script
    move.w  #$f808,$52(a6)                              ; 218A8
    move.b  #$1,$24(a6)                                 ; 218AE duracao_do_passo
    move.b  #$ff,$71(a6)                                ; 218B4
    move.b  #$13,$73(a6)                                ; 218BA golpes_que_da
    move.b  #$7f,$72(a6)                                ; 218C0 golpes_que_recebe
    jmp     aloca_paleta.l                              ; 218C6

* Manipulador de objeto.
amazona_1:
    tst.b   $ec9f.w                                     ; 218CC magia_em_curso
    beq.b   loc_218EE                                   ; 218D0
    cmpi.b  #$e,$22(a6)                                 ; 218D2 estado
    beq.b   loc_218E8                                   ; 218D8
    cmpi.b  #$f,$22(a6)                                 ; 218DA estado
    beq.b   loc_218E8                                   ; 218E0
    jmp     sub_0A8A0.l                                 ; 218E2
loc_218E8:
    jmp     desenha_base_centro.l                       ; 218E8
loc_218EE:
    tst.b   $64(a6)                                     ; 218EE espera
    beq.b   loc_21910                                   ; 218F2
    subq.b  #$1,$64(a6)                                 ; 218F4 espera
    move.b  $58(a6),d0                                  ; 218F8 colisao
    andi.b  #$c0,d0                                     ; 218FC
    bne.b   loc_21910                                   ; 21900
    cmpi.b  #$8,$64(a6)                                 ; 21902 espera
    bcs.b   loc_21910                                   ; 21908
    move.b  #$7,$64(a6)                                 ; 2190A espera
loc_21910:
    jsr     restaura_posicao.l                          ; 21910 Volta a posicao base antes do deslocamento do script.
    jsr     ia_sorteia_temperamento.l                   ; 21916 A cada 128 quadros troca +$3D.
    bclr.b  #$7,$d(a6)                                  ; 2191C
    tst.b   $79(a6)                                     ; 21922 golpe_recebido
    beq.b   loc_21942                                   ; 21926
    clr.w   $74(a6)                                     ; 21928 parametro_de_aparicao
    lea.l   tabela_de_reacoes_amazona_1(pc),a0          ; 2192C tabela_de_reacoes_amazona_1
    moveq   #$0,d0                                      ; 21930
    move.b  $79(a6),d0                                  ; 21932 golpe_recebido
    subq.w  #$1,d0                                      ; 21936
    add.w   d0,d0                                       ; 21938
    add.w   d0,d0                                       ; 2193A
    movea.l (a0,d0.w),a0                                ; 2193C
    jsr     (a0)                                        ; 21940
loc_21942:
    btst.b  #$3,$0.w(a6)                                ; 21942 flags
    bne.b   loc_21976                                   ; 21948
    cmpi.b  #$e,$22(a6)                                 ; 2194A estado
    beq.b   loc_21976                                   ; 21950
    cmpi.b  #$f,$22(a6)                                 ; 21952 estado
    beq.b   loc_21976                                   ; 21958
    cmpi.w  #$1500,$54(a6)                              ; 2195A altura_do_chao
    bcs.b   loc_21976                                   ; 21960
    cmpi.w  #$1400,$18(a6)                              ; 21962 y
    bcs.b   loc_21976                                   ; 21968
    moveq   #$2,d1                                      ; 2196A
    jsr     ia_perde_registro.l                         ; 2196C Libera o registro e conta a derrota.
    bsr.w   sub_22246                                   ; 21972
loc_21976:
    moveq   #$0,d6                                      ; 21976
    moveq   #$0,d7                                      ; 21978
    movea.w $38(a6),a4                                  ; 2197A registro_de_ia
    lea.l   tabela_de_estados_amazona_1(pc),a0          ; 2197E tabela_de_estados_amazona_1
    moveq   #$0,d0                                      ; 21982
    move.b  $22(a6),d0                                  ; 21984 estado
    add.w   d0,d0                                       ; 21988
    add.w   d0,d0                                       ; 2198A
    movea.l (a0,d0.w),a0                                ; 2198C
    jmp     (a0)                                        ; 21990
loc_21992:
    move.b  #$0,$22(a6)                                 ; 21992 estado
    lea.l   script_224BA(pc),a0                         ; 21998 script_224BA
    move.l  a0,$28(a6)                                  ; 2199C script
    andi.b  #$1,$23(a6)                                 ; 219A0 passo_do_script
    move.b  #$1,$24(a6)                                 ; 219A6 duracao_do_passo
    moveq   #$0,d0                                      ; 219AC
    move.w  d0,$40(a6)                                  ; 219AE vel_x
    move.w  d0,$44(a6)                                  ; 219B2 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 219B6 vel_z
    move.w  d0,$4a(a6)                                  ; 219BA alvo_vel_z

amazona_1_estado_00_parado:
    tst.w   $74(a6)                                     ; 219BE parametro_de_aparicao
    beq.b   loc_219EA                                   ; 219C2
    cmpi.w  #$1000,$74(a6)                              ; 219C4 parametro_de_aparicao
    bcs.b   loc_219DE                                   ; 219CA
    move.w  $74(a6),d0                                  ; 219CC parametro_de_aparicao
    andi.w  #$f,d0                                      ; 219D0
    cmp.w   $ed5a.w,d0                                  ; 219D4 inimigos_vivos
    bcc.b   loc_219E6                                   ; 219D8
    bra.w   loc_2232A                                   ; 219DA
loc_219DE:
    subq.w  #$1,$74(a6)                                 ; 219DE parametro_de_aparicao
    bra.w   loc_2232A                                   ; 219E2
loc_219E6:
    clr.w   $74(a6)                                     ; 219E6 parametro_de_aparicao
loc_219EA:
    bsr.w   amazona_1_estado_25_pulo_contra_montado     ; 219EA
    tst.w   d3                                          ; 219EE
    bpl.w   loc_21F68                                   ; 219F0
    tst.b   $1(a4)                                      ; 219F4
    bne.w   loc_21A06                                   ; 219F8
    jsr     ia_montaria_livre.l                         ; 219FC Procura montaria sem dono mais proxima que o jogador.
    bcc.w   loc_2232A                                   ; 21A02
loc_21A06:
    move.b  #$1,$22(a6)                                 ; 21A06 estado
    clr.b   $23(a6)                                     ; 21A0C passo_do_script
    move.b  #$1,$24(a6)                                 ; 21A10 duracao_do_passo
    moveq   #$20,d0                                     ; 21A16
    move.w  d0,$42(a6)                                  ; 21A18 acel_x
    move.w  d0,$48(a6)                                  ; 21A1C acel_z

amazona_1_estado_01_perseguindo:
    bsr.w   amazona_1_estado_25_pulo_contra_montado     ; 21A20
    tst.w   d3                                          ; 21A24
    bpl.w   loc_21F68                                   ; 21A26
    tst.b   $1(a4)                                      ; 21A2A
    bne.b   loc_21A96                                   ; 21A2E
    jsr     ia_montaria_livre.l                         ; 21A30 Procura montaria sem dono mais proxima que o jogador.
    bcc.w   loc_21992                                   ; 21A36
    movea.l a3,a5                                       ; 21A3A
    moveq   #$0,d7                                      ; 21A3C
    move.w  $2c(a5),d0                                  ; 21A3E
    addq.w  #$4,d0                                      ; 21A42
    sub.w   $2c(a6),d0                                  ; 21A44 x_base
    bcs.w   loc_21B64                                   ; 21A48
    cmpi.w  #$8,d0                                      ; 21A4C
    bcc.w   loc_21B64                                   ; 21A50
    move.w  $30(a5),d0                                  ; 21A54
    addq.w  #$2,d0                                      ; 21A58
    sub.w   $30(a6),d0                                  ; 21A5A z_base
    bcs.w   loc_21B64                                   ; 21A5E
    cmpi.w  #$4,d0                                      ; 21A62
    bcc.w   loc_21B64                                   ; 21A66
    bset.b  #$2,$0.w(a5)                                ; 21A6A
    move.b  $70(a6),$f0(a5)                             ; 21A70 energia
    move.b  $3f(a6),$bf(a5)                             ; 21A76 variante
    move.b  $b(a6),$8b(a5)                              ; 21A7C paleta
    clr.b   $7b(a6)                                     ; 21A82 vulnerabilidade
    clr.w   $0.w(a6)                                    ; 21A86 flags
    jsr     libera_paleta.l                             ; 21A8A Libera a linha de paleta do objeto.
    jmp     oculta_sprite.l                             ; 21A90
loc_21A96:
    cmpi.b  #$1,$24(a6)                                 ; 21A96 duracao_do_passo
    bne.w   loc_2232A                                   ; 21A9C
    move.b  $8(a6),d0                                   ; 21AA0 numero_do_slot
    lea.l   $c000.w,a5                                  ; 21AA4 objetos
    move.w  #$ffd0,d7                                   ; 21AA8
    cmp.b   $ed5c.w,d0                                  ; 21AAC vaga_p1_esquerda
    beq.w   loc_21B64                                   ; 21AB0
    move.w  #$30,d7                                     ; 21AB4
    cmp.b   $ed5d.w,d0                                  ; 21AB8 vaga_p1_direita
    beq.w   loc_21B64                                   ; 21ABC
    lea.l   $c200.w,a5                                  ; 21AC0 objeto_jogador2
    move.w  #$ffd0,d7                                   ; 21AC4
    cmp.b   $ed5e.w,d0                                  ; 21AC8 vaga_p2_esquerda
    beq.w   loc_21B64                                   ; 21ACC
    move.w  #$30,d7                                     ; 21AD0
    cmp.b   $ed5f.w,d0                                  ; 21AD4 vaga_p2_direita
    beq.w   loc_21B64                                   ; 21AD8
    moveq   #$0,d7                                      ; 21ADC
    move.w  #$2,d0                                      ; 21ADE
    move.w  #$6,d3                                      ; 21AE2
    lea.l   $ed5c.w,a0                                  ; 21AE6 vaga_p1_esquerda
    lea.l   $c200.w,a3                                  ; 21AEA objeto_jogador2
    lea.l   $c000.w,a5                                  ; 21AEE objetos
    cmpi.b  #$2,$1(a4)                                  ; 21AF2
    beq.b   loc_21B0E                                   ; 21AF8
    move.w  #$6,d0                                      ; 21AFA
    move.w  #$2,d3                                      ; 21AFE
    lea.l   $ed5e.w,a0                                  ; 21B02 vaga_p2_esquerda
    lea.l   $c000.w,a3                                  ; 21B06 objetos
    lea.l   $c200.w,a5                                  ; 21B0A objeto_jogador2
loc_21B0E:
    tst.w   (a4,d0.w)                                   ; 21B0E
    bmi.b   loc_21B1C                                   ; 21B12
    tst.b   (a0)+                                       ; 21B14
    beq.b   loc_21B64                                   ; 21B16
    tst.b   (a0)+                                       ; 21B18
    beq.b   loc_21B64                                   ; 21B1A
loc_21B1C:
    movea.l a3,a5                                       ; 21B1C
    move.w  $2c(a5),d1                                  ; 21B1E
    sub.w   $2c(a6),d1                                  ; 21B22 x_base
    move.w  $30(a5),d2                                  ; 21B26
    sub.w   $30(a6),d2                                  ; 21B2A z_base
    move.l  (a4,d3.w),d0                                ; 21B2E
    lea.l   loc_223D2(pc),a1                            ; 21B32
    moveq   #$0,d3                                      ; 21B36
    move.b  $3d(a6),d3                                  ; 21B38 temperamento
    add.w   d3,d3                                       ; 21B3C
    add.b   $8(a6),d3                                   ; 21B3E numero_do_slot
    andi.w  #$e,d3                                      ; 21B42
    move.w  (a1,d3.w),d3                                ; 21B46
    sub.l   d0,d3                                       ; 21B4A
    bcs.b   loc_21BC2                                   ; 21B4C
    neg.w   d1                                          ; 21B4E
    neg.w   d2                                          ; 21B50
    cmpi.w  #$200,d3                                    ; 21B52
    bcc.b   loc_21BC2                                   ; 21B56
    clr.w   $44(a6)                                     ; 21B58 alvo_vel_x
    clr.w   $4a(a6)                                     ; 21B5C alvo_vel_z
    bra.w   loc_21C7E                                   ; 21B60
loc_21B64:
    move.w  $2c(a5),d1                                  ; 21B64
    add.w   d7,d1                                       ; 21B68
    sub.w   $2c(a6),d1                                  ; 21B6A x_base
    move.w  $30(a5),d2                                  ; 21B6E
    tst.w   d7                                          ; 21B72
    bne.b   loc_21B7C                                   ; 21B74
    bset.b  #$7,$d(a6)                                  ; 21B76
loc_21B7C:
    sub.w   $30(a6),d2                                  ; 21B7C z_base
    move.w  d2,d3                                       ; 21B80
    bpl.b   loc_21B86                                   ; 21B82
    neg.w   d3                                          ; 21B84
loc_21B86:
    cmpi.w  #$3,d3                                      ; 21B86
    bcc.b   loc_21BC2                                   ; 21B8A
    tst.w   d7                                          ; 21B8C
    beq.b   loc_21BC2                                   ; 21B8E
    bpl.b   loc_21B98                                   ; 21B90
    move.w  d1,d3                                       ; 21B92
    bmi.b   loc_21BC2                                   ; 21B94
    bra.b   loc_21B9E                                   ; 21B96
loc_21B98:
    move.w  d1,d3                                       ; 21B98
    bpl.b   loc_21BC2                                   ; 21B9A
    neg.w   d3                                          ; 21B9C
loc_21B9E:
    cmpi.w  #$50,d3                                     ; 21B9E
    bcs.b   loc_21BC2                                   ; 21BA2
    tst.b   $64(a6)                                     ; 21BA4 espera
    bne.b   loc_21BC2                                   ; 21BA8
    move.w  $ed32.w,d4                                  ; 21BAA camera_x
    addi.w  #$a0,d4                                     ; 21BAE
    sub.w   $2c(a6),d4                                  ; 21BB2 x_base
    bpl.b   loc_21BBA                                   ; 21BB6
    neg.w   d4                                          ; 21BB8
loc_21BBA:
    cmpi.w  #$80,d4                                     ; 21BBA
    bcs.w   loc_21D5A                                   ; 21BBE
loc_21BC2:
    moveq   #$0,d6                                      ; 21BC2
    tst.w   d7                                          ; 21BC4
    bmi.b   loc_21BCE                                   ; 21BC6
    bne.b   loc_21BDA                                   ; 21BC8
    tst.w   d1                                          ; 21BCA
    bpl.b   loc_21BDA                                   ; 21BCC
loc_21BCE:
    bsr.b   sub_21BEC                                   ; 21BCE
    tst.w   d0                                          ; 21BD0
    bmi.w   loc_21D44                                   ; 21BD2
    bra.w   loc_21C7E                                   ; 21BD6
loc_21BDA:
    neg.w   d1                                          ; 21BDA
    bsr.b   sub_21BEC                                   ; 21BDC
    tst.w   d0                                          ; 21BDE
    bmi.w   loc_21D44                                   ; 21BE0
    neg.w   $44(a6)                                     ; 21BE4 alvo_vel_x
    bra.w   loc_21C7E                                   ; 21BE8

sub_21BEC:
    tst.w   d1                                          ; 21BEC
    bpl.b   sub_21C36                                   ; 21BEE
    tst.b   $64(a6)                                     ; 21BF0 espera
    beq.b   loc_21C00                                   ; 21BF4
    bsr.w   sub_21C36                                   ; 21BF6
    neg.w   $44(a6)                                     ; 21BFA alvo_vel_x
    rts                                                 ; 21BFE
loc_21C00:
    neg.w   d1                                          ; 21C00
    cmpi.w  #$10,d1                                     ; 21C02
    bcc.b   loc_21C16                                   ; 21C06
    tst.w   d7                                          ; 21C08
    beq.b   loc_21C16                                   ; 21C0A
    tst.w   d2                                          ; 21C0C
    beq.b   sub_21C36                                   ; 21C0E
    bset.b  #$1,d6                                      ; 21C10
    bra.b   loc_21C3A                                   ; 21C14
loc_21C16:
    bset.b  #$1,d6                                      ; 21C16
    move.w  d2,d3                                       ; 21C1A
    bpl.b   loc_21C20                                   ; 21C1C
    neg.w   d3                                          ; 21C1E
loc_21C20:
    tst.b   d7                                          ; 21C20
    beq.b   loc_21C3A                                   ; 21C22
    cmpi.w  #$10,d3                                     ; 21C24
    bcs.b   loc_21C32                                   ; 21C28
    cmpi.w  #$80,d1                                     ; 21C2A
    bcc.b   loc_21C7A                                   ; 21C2E
    bra.b   loc_21C4A                                   ; 21C30
loc_21C32:
    neg.w   d2                                          ; 21C32
    bra.b   loc_21C3E                                   ; 21C34

sub_21C36:
    bset.b  #$0,d6                                      ; 21C36
loc_21C3A:
    tst.w   d2                                          ; 21C3A
    beq.b   loc_21C4A                                   ; 21C3C
loc_21C3E:
    bpl.b   loc_21C46                                   ; 21C3E
    bset.b  #$2,d6                                      ; 21C40
    bra.b   loc_21C4A                                   ; 21C44
loc_21C46:
    bset.b  #$3,d6                                      ; 21C46
loc_21C4A:
    lea.l   loc_198A4.l,a0                              ; 21C4A
    andi.w  #$f,d6                                      ; 21C50
    add.w   d6,d6                                       ; 21C54
    add.w   d6,d6                                       ; 21C56
    adda.w  d6,a0                                       ; 21C58
    move.w  (a0)+,d0                                    ; 21C5A
    move.w  (a0)+,d6                                    ; 21C5C
    btst.b  #$3,$0.w(a6)                                ; 21C5E flags
    bne.b   loc_21C6A                                   ; 21C64
    add.w   d0,d0                                       ; 21C66
    add.w   d6,d6                                       ; 21C68
loc_21C6A:
    add.w   d0,d0                                       ; 21C6A
    add.w   d6,d6                                       ; 21C6C
    move.w  d0,$44(a6)                                  ; 21C6E alvo_vel_x
    move.w  d6,$4a(a6)                                  ; 21C72 alvo_vel_z
    moveq   #$0,d0                                      ; 21C76
    rts                                                 ; 21C78
loc_21C7A:
    moveq   #-$1,d0                                     ; 21C7A
    rts                                                 ; 21C7C
loc_21C7E:
    move.b  $58(a6),d0                                  ; 21C7E colisao
    andi.w  #$c0,d0                                     ; 21C82
    beq.b   loc_21CA2                                   ; 21C86
    move.w  $40(a6),d1                                  ; 21C88 vel_x
    btst.b  #$6,d0                                      ; 21C8C
    bne.b   loc_21C94                                   ; 21C90
    neg.w   d1                                          ; 21C92
loc_21C94:
    tst.w   d1                                          ; 21C94
    bmi.b   loc_21CA2                                   ; 21C96
    cmpi.w  #$41,$66(a6)                                ; 21C98 altura_do_degrau
    bcs.w   loc_21E68                                   ; 21C9E
loc_21CA2:
    moveq   #$0,d1                                      ; 21CA2
    move.w  $2c(a5),d0                                  ; 21CA4
    sub.w   $2c(a6),d0                                  ; 21CA8 x_base
    beq.b   loc_21CD0                                   ; 21CAC
    tst.w   d0                                          ; 21CAE
    bpl.b   loc_21CC2                                   ; 21CB0
    bset.b  #$7,$c(a6)                                  ; 21CB2 direcao(b7)/costas(b4)
    tst.w   $44(a6)                                     ; 21CB8 alvo_vel_x
    bmi.b   loc_21CD0                                   ; 21CBC
    moveq   #$1,d1                                      ; 21CBE
    bra.b   loc_21CD0                                   ; 21CC0
loc_21CC2:
    bclr.b  #$7,$c(a6)                                  ; 21CC2 direcao(b7)/costas(b4)
    tst.w   $44(a6)                                     ; 21CC8 alvo_vel_x
    bpl.b   loc_21CD0                                   ; 21CCC
    moveq   #$1,d1                                      ; 21CCE
loc_21CD0:
    bset.b  #$4,$c(a6)                                  ; 21CD0 direcao(b7)/costas(b4)
    move.w  $30(a5),d0                                  ; 21CD6
    addq.w  #$4,d0                                      ; 21CDA
    sub.w   $30(a6),d0                                  ; 21CDC z_base
    bpl.b   loc_21CE8                                   ; 21CE0
    bclr.b  #$4,$c(a6)                                  ; 21CE2 direcao(b7)/costas(b4)
loc_21CE8:
    btst.b  #$4,$c(a6)                                  ; 21CE8 direcao(b7)/costas(b4)
    beq.b   loc_21D04                                   ; 21CEE
    lea.l   script_224DE(pc),a0                         ; 21CF0 script_224DE
    tst.w   $4a(a6)                                     ; 21CF4 alvo_vel_z
    bmi.b   loc_21CFE                                   ; 21CF8
    tst.w   d1                                          ; 21CFA
    beq.b   loc_21D16                                   ; 21CFC
loc_21CFE:
    lea.l   script_22532(pc),a0                         ; 21CFE script_22532
    bra.b   loc_21D16                                   ; 21D02
loc_21D04:
    lea.l   script_22586(pc),a0                         ; 21D04 script_22586
    tst.w   $4a(a6)                                     ; 21D08 alvo_vel_z
    bpl.b   loc_21D12                                   ; 21D0C
    tst.w   d1                                          ; 21D0E
    beq.b   loc_21D16                                   ; 21D10
loc_21D12:
    lea.l   script_225DA(pc),a0                         ; 21D12 script_225DA
loc_21D16:
    cmp.b   $25(a6),d1                                  ; 21D16
    beq.b   loc_21D24                                   ; 21D1A
    neg.b   $23(a6)                                     ; 21D1C passo_do_script
    addq.b  #$5,$23(a6)                                 ; 21D20 passo_do_script
loc_21D24:
    move.b  d1,$25(a6)                                  ; 21D24
    move.l  a0,$28(a6)                                  ; 21D28 script
    tst.w   $44(a6)                                     ; 21D2C alvo_vel_x
    bne.w   loc_2232A                                   ; 21D30
    tst.w   $4a(a6)                                     ; 21D34 alvo_vel_z
    bne.w   loc_2232A                                   ; 21D38
    addq.b  #$1,$24(a6)                                 ; 21D3C duracao_do_passo
    bra.w   loc_2232A                                   ; 21D40
loc_21D44:
    clr.b   $3c(a6)                                     ; 21D44
    move.w  #$20,d0                                     ; 21D48
    neg.w   d7                                          ; 21D4C
    move.w  #$300,$44(a6)                               ; 21D4E alvo_vel_x
    lea.l   script_2262E(pc),a0                         ; 21D54 script_2262E
    bra.b   loc_21D6E                                   ; 21D58
loc_21D5A:
    move.b  #$1,$3c(a6)                                 ; 21D5A
    move.w  #$ffa0,d0                                   ; 21D60
    move.w  #$400,$44(a6)                               ; 21D64 alvo_vel_x
    lea.l   script_22682(pc),a0                         ; 21D6A script_22682
loc_21D6E:
    move.l  a0,$28(a6)                                  ; 21D6E script
    bclr.b  #$7,$c(a6)                                  ; 21D72 direcao(b7)/costas(b4)
    move.w  #$80,$42(a6)                                ; 21D78 acel_x
    tst.w   d7                                          ; 21D7E
    bmi.b   loc_21D8E                                   ; 21D80
    bset.b  #$7,$c(a6)                                  ; 21D82 direcao(b7)/costas(b4)
    neg.w   $44(a6)                                     ; 21D88 alvo_vel_x
    neg.w   d0                                          ; 21D8C
loc_21D8E:
    add.w   $2c(a5),d0                                  ; 21D8E
    move.w  d0,$3a(a6)                                  ; 21D92
    move.b  #$2,$22(a6)                                 ; 21D96 estado
    moveq   #$0,d0                                      ; 21D9C
    move.w  d0,$46(a6)                                  ; 21D9E vel_z
    move.w  d0,$4a(a6)                                  ; 21DA2 alvo_vel_z
    move.b  d0,$23(a6)                                  ; 21DA6 passo_do_script
    move.b  #$1,$24(a6)                                 ; 21DAA duracao_do_passo

amazona_1_estado_02_investida:
    move.w  $3a(a6),d0                                  ; 21DB0
    sub.w   $2c(a6),d0                                  ; 21DB4 x_base
    tst.w   $44(a6)                                     ; 21DB8 alvo_vel_x
    bmi.b   loc_21DC4                                   ; 21DBC
    tst.w   d0                                          ; 21DBE
    bpl.b   loc_21DC8                                   ; 21DC0
    bra.b   loc_21DE8                                   ; 21DC2
loc_21DC4:
    tst.w   d0                                          ; 21DC4
    bpl.b   loc_21DE8                                   ; 21DC6
loc_21DC8:
    move.b  $58(a6),d0                                  ; 21DC8 colisao
    andi.w  #$c0,d0                                     ; 21DCC
    beq.w   loc_2232A                                   ; 21DD0
    cmpi.w  #$41,$66(a6)                                ; 21DD4 altura_do_degrau
    bcs.w   loc_21E68                                   ; 21DDA
    move.b  #$1e,$64(a6)                                ; 21DDE espera
    bra.w   loc_21A06                                   ; 21DE4
loc_21DE8:
    tst.b   $3c(a6)                                     ; 21DE8
    bne.b   loc_21DF2                                   ; 21DEC
    bra.w   loc_21A06                                   ; 21DEE
loc_21DF2:
    move.b  #$3,$22(a6)                                 ; 21DF2 estado
    move.w  #$fd00,$4c(a6)                              ; 21DF8 vel_y
    clr.b   $23(a6)                                     ; 21DFE passo_do_script
    move.b  #$1,$24(a6)                                 ; 21E02 duracao_do_passo
    lea.l   script_227CA(pc),a0                         ; 21E08 script_227CA
    move.l  a0,$28(a6)                                  ; 21E0C script
    bclr.b  #$4,$58(a6)                                 ; 21E10 colisao
    clr.b   $25(a6)                                     ; 21E16

amazona_1_estado_03_salto_da_investida:
    btst.b  #$4,$58(a6)                                 ; 21E1A colisao
    bne.b   loc_21E4A                                   ; 21E20
    tst.b   $25(a6)                                     ; 21E22
    bne.b   loc_21E42                                   ; 21E26
    move.b  $58(a6),d0                                  ; 21E28 colisao
    andi.w  #$c0,d0                                     ; 21E2C
    bne.b   loc_21E42                                   ; 21E30
    moveq   #$1,d5                                      ; 21E32
    move.l  a5,-(a7)                                    ; 21E34
    moveq   #$0,d0                                      ; 21E36
    movea.l (a7)+,a5                                    ; 21E38
    tst.b   d0                                          ; 21E3A
    beq.w   loc_2232A                                   ; 21E3C
    bra.b   loc_21E4A                                   ; 21E40
loc_21E42:
    clr.w   $40(a6)                                     ; 21E42 vel_x
    clr.w   $44(a6)                                     ; 21E46 alvo_vel_x
loc_21E4A:
    move.b  #$80,d6                                     ; 21E4A
    moveq   #$0,d7                                      ; 21E4E
    tst.w   $44(a6)                                     ; 21E50 alvo_vel_x
    bmi.w   loc_21A06                                   ; 21E54
    move.b  #$40,d6                                     ; 21E58
    bra.w   loc_21A06                                   ; 21E5C
    move.b  #$5,$22(a6)                                 ; 21E60 estado
    bra.b   loc_21E6E                                   ; 21E66
loc_21E68:
    move.b  #$4,$22(a6)                                 ; 21E68 estado
loc_21E6E:
    lea.l   script_227E2(pc),a0                         ; 21E6E script_227E2
    move.l  a0,$28(a6)                                  ; 21E72 script
    move.b  #$7,$24(a6)                                 ; 21E76 duracao_do_passo
    moveq   #$0,d0                                      ; 21E7C
    move.b  d0,$23(a6)                                  ; 21E7E passo_do_script
    move.w  d0,$40(a6)                                  ; 21E82 vel_x
    move.w  d0,$42(a6)                                  ; 21E86 acel_x
    move.w  d0,$44(a6)                                  ; 21E8A alvo_vel_x
    move.w  d0,$46(a6)                                  ; 21E8E vel_z
    move.w  d0,$4a(a6)                                  ; 21E92 alvo_vel_z
    move.w  #$10,$42(a6)                                ; 21E96 acel_x
    bclr.b  #$4,$58(a6)                                 ; 21E9C colisao

amazona_1_estado_04_salto_de_degrau:
    cmpi.b  #$1,$23(a6)                                 ; 21EA2 passo_do_script
    bcs.w   loc_2232A                                   ; 21EA8
    bne.b   loc_21ED2                                   ; 21EAC
    cmpi.b  #$1,$24(a6)                                 ; 21EAE duracao_do_passo
    bne.w   loc_2232A                                   ; 21EB4
    move.w  #$fa00,d0                                   ; 21EB8
    cmpi.b  #$4,$22(a6)                                 ; 21EBC estado
    beq.b   loc_21EC8                                   ; 21EC2
    move.w  #$f800,d0                                   ; 21EC4
loc_21EC8:
    move.w  d0,$4c(a6)                                  ; 21EC8 vel_y
    bclr.b  #$4,$58(a6)                                 ; 21ECC colisao
loc_21ED2:
    btst.b  #$4,$58(a6)                                 ; 21ED2 colisao
    bne.b   loc_21F08                                   ; 21ED8
    move.b  #$ff,$24(a6)                                ; 21EDA duracao_do_passo
    move.b  #$2,$23(a6)                                 ; 21EE0 passo_do_script
    tst.b   $4c(a6)                                     ; 21EE6 vel_y
    bmi.b   loc_21EF2                                   ; 21EEA
    move.b  #$3,$23(a6)                                 ; 21EEC passo_do_script
loc_21EF2:
    move.w  #$ff00,d1                                   ; 21EF2
    btst.b  #$7,$c(a6)                                  ; 21EF6 direcao(b7)/costas(b4)
    bne.b   loc_21F00                                   ; 21EFC
    neg.w   d1                                          ; 21EFE
loc_21F00:
    move.w  d1,$44(a6)                                  ; 21F00 alvo_vel_x
    bra.w   loc_2232A                                   ; 21F04
loc_21F08:
    cmpi.b  #$4,$23(a6)                                 ; 21F08 passo_do_script
    beq.b   loc_21F38                                   ; 21F0E
    move.b  #$4,$22(a6)                                 ; 21F10 estado
    lea.l   script_227E2(pc),a0                         ; 21F16 script_227E2
    move.l  a0,$28(a6)                                  ; 21F1A script
    move.b  #$4,$23(a6)                                 ; 21F1E passo_do_script
    move.b  #$7,$24(a6)                                 ; 21F24 duracao_do_passo
    moveq   #$0,d0                                      ; 21F2A
    move.w  d0,$40(a6)                                  ; 21F2C vel_x
    move.w  d0,$42(a6)                                  ; 21F30 acel_x
    move.w  d0,$44(a6)                                  ; 21F34 alvo_vel_x
loc_21F38:
    cmpi.b  #$1,$24(a6)                                 ; 21F38 duracao_do_passo
    beq.w   loc_21992                                   ; 21F3E
    bra.w   loc_2232A                                   ; 21F42

amazona_1_estado_25_pulo_contra_montado:
    move.w  $ec2a.w,d0                                  ; 21F46 contador_de_quadros
    andi.w  #$3,d0                                      ; 21F4A
    move.b  $f(a6),d1                                   ; 21F4E fase_de_decisao
    andi.w  #$3,d1                                      ; 21F52
    cmp.b   d0,d1                                       ; 21F56
    beq.b   loc_21F5E                                   ; 21F58
    moveq   #-$1,d3                                     ; 21F5A
    rts                                                 ; 21F5C
loc_21F5E:
    lea.l   tabela_de_alcance_dos_golpes_amazona_1(pc),a1; 21F5E tabela_de_alcance_dos_golpes_amazona_1
    jmp     ia_escolhe_ataque.l                         ; 21F62
loc_21F68:
    lea.l   tabela_de_golpes_amazona_1(pc),a0           ; 21F68 tabela_de_golpes_amazona_1
    add.w   d3,d3                                       ; 21F6C
    add.w   d3,d3                                       ; 21F6E
    movea.l (a0,d3.w),a0                                ; 21F70
    jmp     (a0)                                        ; 21F74

amazona_1_golpe_0:
    cmpi.b  #$11,$22(a6)                                ; 21F76 estado
    beq.b   amazona_1_golpe_1                           ; 21F7C
    move.b  #$10,$22(a6)                                ; 21F7E estado
    lea.l   script_226D6(pc),a0                         ; 21F84 script_226D6
    bra.b   loc_21FA6                                   ; 21F88

amazona_1_golpe_1:
    move.b  #$15,$22(a6)                                ; 21F8A estado
    lea.l   script_22760(pc),a0                         ; 21F90 script_22760
    bra.b   loc_21FA6                                   ; 21F94
    move.b  #$18,$22(a6)                                ; 21F96 estado
    bchg.b  #$7,$c(a6)                                  ; 21F9C direcao(b7)/costas(b4)
    lea.l   loc_227C2(pc),a0                            ; 21FA2
loc_21FA6:
    move.l  a0,$28(a6)                                  ; 21FA6 script
    move.b  #$1,$24(a6)                                 ; 21FAA duracao_do_passo
    moveq   #$0,d0                                      ; 21FB0
    move.b  d0,$23(a6)                                  ; 21FB2 passo_do_script
    move.w  d0,$40(a6)                                  ; 21FB6 vel_x
    move.w  d0,$42(a6)                                  ; 21FBA acel_x
    move.w  d0,$44(a6)                                  ; 21FBE alvo_vel_x
    move.w  d0,$46(a6)                                  ; 21FC2 vel_z
    move.w  d0,$48(a6)                                  ; 21FC6 acel_z
    move.w  d0,$4a(a6)                                  ; 21FCA alvo_vel_z
    move.b  #$98,$3e(a6)                                ; 21FCE som_do_golpe

amazona_1_estado_16_ataque_1:
    tst.b   $23(a6)                                     ; 21FD4 passo_do_script
    bne.w   loc_2232A                                   ; 21FD8
    cmpi.b  #$2,$24(a6)                                 ; 21FDC duracao_do_passo
    bcs.w   loc_2232A                                   ; 21FE2
    beq.w   loc_21992                                   ; 21FE6
    bsr.w   amazona_1_estado_25_pulo_contra_montado     ; 21FEA
    tst.w   d3                                          ; 21FEE
    bpl.w   loc_21F68                                   ; 21FF0
    bra.w   loc_2232A                                   ; 21FF4

amazona_1_reacao_00:
    cmpi.b  #$2,$7b(a6)                                 ; 21FF8 vulnerabilidade
    bcc.w   amazona_1_reacao_04                         ; 21FFE
    tst.b   $70(a6)                                     ; 22002 energia
    beq.w   amazona_1_reacao_04                         ; 22006
    moveq   #-$6d,d0                                    ; 2200A
    tst.b   $7b(a6)                                     ; 2200C vulnerabilidade
    bne.b   amazona_1_reacao_01                         ; 22010
    move.b  #$6,$22(a6)                                 ; 22012 estado
    lea.l   script_2282A(pc),a0                         ; 22018 script_2282A
    bra.b   loc_2204C                                   ; 2201C

amazona_1_reacao_01:
    moveq   #-$6d,d0                                    ; 2201E
    move.b  #$2,$79(a6)                                 ; 22020 golpe_recebido
    move.b  #$7,$22(a6)                                 ; 22026 estado
    lea.l   script_2284E(pc),a0                         ; 2202C script_2284E
    bra.b   loc_2204C                                   ; 22030

amazona_1_reacao_02:
    moveq   #-$6c,d0                                    ; 22032
    move.b  #$8,$22(a6)                                 ; 22034 estado
    lea.l   script_2287E(pc),a0                         ; 2203A script_2287E
    bra.b   loc_2204C                                   ; 2203E

amazona_1_reacao_03:
    moveq   #-$6c,d0                                    ; 22040
    move.b  #$9,$22(a6)                                 ; 22042 estado
    lea.l   script_2287E(pc),a0                         ; 22048 script_2287E
loc_2204C:
    move.b  $79(a6),$7b(a6)                             ; 2204C golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                     ; 22052 golpe_recebido
    move.l  a0,$28(a6)                                  ; 22056 script
    jsr     toca_som.l                                  ; 2205A Poe o comando D0 na fila $EC40.
    clr.b   $23(a6)                                     ; 22060 passo_do_script
    move.b  #$1,$24(a6)                                 ; 22064 duracao_do_passo
    moveq   #$0,d0                                      ; 2206A
    move.w  d0,$40(a6)                                  ; 2206C vel_x
    move.w  d0,$44(a6)                                  ; 22070 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 22074 vel_z
    move.w  d0,$4a(a6)                                  ; 22078 alvo_vel_z
    move.b  $7a(a6),d0                                  ; 2207C
    jmp     desconta_energia.l                          ; 22080

amazona_1_estado_06_atingido_1:
    tst.b   $23(a6)                                     ; 22086 passo_do_script
    bne.w   loc_2232A                                   ; 2208A
    cmpi.b  #$2,$24(a6)                                 ; 2208E duracao_do_passo
    bne.w   loc_2232A                                   ; 22094
    clr.b   $7b(a6)                                     ; 22098 vulnerabilidade
    bra.w   loc_21992                                   ; 2209C

amazona_1_reacao_04:
    move.b  #$ff,$79(a6)                                ; 220A0 golpe_recebido
    move.b  #$a,$22(a6)                                 ; 220A6 estado
    lea.l   script_228A2(pc),a0                         ; 220AC script_228A2
    bra.b   loc_220C2                                   ; 220B0
    move.b  #$ff,$79(a6)                                ; 220B2 golpe_recebido
    move.b  #$b,$22(a6)                                 ; 220B8 estado
    lea.l   script_228A2(pc),a0                         ; 220BE script_228A2
loc_220C2:
    move.b  $79(a6),$7b(a6)                             ; 220C2 golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                     ; 220C8 golpe_recebido
    move.l  a0,$28(a6)                                  ; 220CC script
    clr.b   $23(a6)                                     ; 220D0 passo_do_script
    move.b  #$1,$24(a6)                                 ; 220D4 duracao_do_passo
    moveq   #$0,d0                                      ; 220DA
    move.w  d0,$46(a6)                                  ; 220DC vel_z
    move.w  d0,$4a(a6)                                  ; 220E0 alvo_vel_z
    move.w  #$fd00,d1                                   ; 220E4
    btst.b  #$7,$c(a6)                                  ; 220E8 direcao(b7)/costas(b4)
    beq.b   loc_220F2                                   ; 220EE
    neg.w   d1                                          ; 220F0
loc_220F2:
    move.w  #$fc00,$4c(a6)                              ; 220F2 vel_y
    move.w  d1,$40(a6)                                  ; 220F8 vel_x
    move.w  d1,$44(a6)                                  ; 220FC alvo_vel_x
    bclr.b  #$4,$58(a6)                                 ; 22100 colisao
    move.b  $7a(a6),d0                                  ; 22106
    jsr     desconta_energia.l                          ; 2210A Desconta D0 da energia +$70.
    moveq   #-$6b,d0                                    ; 22110
    jsr     toca_som.l                                  ; 22112 Poe o comando D0 na fila $EC40.
    tst.b   $70(a6)                                     ; 22118 energia
    bne.b   loc_22128                                   ; 2211C
    moveq   #$1,d1                                      ; 2211E
    jsr     sub_195E2.l                                 ; 22120
    moveq   #$49,d0                                     ; 22126
loc_22128:
    jmp     toca_som.l                                  ; 22128

amazona_1_estado_10_derrubado_1:
    btst.b  #$4,$58(a6)                                 ; 2212E colisao
    bne.w   loc_221E2                                   ; 22134
    bra.w   loc_2232A                                   ; 22138

amazona_1_reacao_06:
    move.b  #$ff,$7b(a6)                                ; 2213C vulnerabilidade
    clr.b   $79(a6)                                     ; 22142 golpe_recebido
    move.b  #$c,$22(a6)                                 ; 22146 estado
    lea.l   script_228EA(pc),a0                         ; 2214C script_228EA
    move.l  a0,$28(a6)                                  ; 22150 script
    clr.b   $23(a6)                                     ; 22154 passo_do_script
    move.b  #$d,$24(a6)                                 ; 22158 duracao_do_passo
    moveq   #$0,d0                                      ; 2215E
    move.w  d0,$40(a6)                                  ; 22160 vel_x
    move.w  d0,$44(a6)                                  ; 22164 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 22168 vel_z
    move.w  d0,$4a(a6)                                  ; 2216C alvo_vel_z
    rts                                                 ; 22170

amazona_1_estado_12_arremessado:
    cmpi.b  #$4,$23(a6)                                 ; 22172 passo_do_script
    beq.b   loc_221B2                                   ; 22178
    bcs.w   loc_2232A                                   ; 2217A
    btst.b  #$4,$58(a6)                                 ; 2217E colisao
    beq.w   loc_2232A                                   ; 22184
    moveq   #$4,d0                                      ; 22188
    jsr     desconta_energia.l                          ; 2218A Desconta D0 da energia +$70.
    bchg.b  #$7,$c(a6)                                  ; 22190 direcao(b7)/costas(b4)
    tst.b   $70(a6)                                     ; 22196 energia
    bne.w   loc_221E2                                   ; 2219A
    moveq   #$1,d1                                      ; 2219E
    jsr     sub_195E2.l                                 ; 221A0
    moveq   #$49,d0                                     ; 221A6
    jsr     toca_som.l                                  ; 221A8 Poe o comando D0 na fila $EC40.
    bra.w   loc_221E2                                   ; 221AE
loc_221B2:
    move.w  #$ffd0,d0                                   ; 221B2
    move.w  #$fd00,d1                                   ; 221B6
    btst.b  #$7,$c(a6)                                  ; 221BA direcao(b7)/costas(b4)
    beq.b   loc_221C6                                   ; 221C0
    neg.w   d0                                          ; 221C2
    neg.w   d1                                          ; 221C4
loc_221C6:
    add.w   d0,$10(a6)                                  ; 221C6 x
    subi.w  #$30,$18(a6)                                ; 221CA y
    move.w  #$fe00,$4c(a6)                              ; 221D0 vel_y
    move.w  d1,$40(a6)                                  ; 221D6 vel_x
    move.w  d1,$44(a6)                                  ; 221DA alvo_vel_x
    bra.w   loc_2232A                                   ; 221DE
loc_221E2:
    move.b  #$1,$eca5.w                                 ; 221E2
    tst.b   $70(a6)                                     ; 221E8 energia
    beq.w   sub_22246                                   ; 221EC
    move.b  #$ff,$7b(a6)                                ; 221F0 vulnerabilidade
    clr.b   $79(a6)                                     ; 221F6 golpe_recebido
    move.b  #$d,$22(a6)                                 ; 221FA estado
    lea.l   script_2294A(pc),a0                         ; 22200 script_2294A
    move.l  a0,$28(a6)                                  ; 22204 script
    clr.b   $23(a6)                                     ; 22208 passo_do_script
    move.b  #$1,$24(a6)                                 ; 2220C duracao_do_passo
    moveq   #$0,d0                                      ; 22212
    move.w  d0,$40(a6)                                  ; 22214 vel_x
    move.w  d0,$44(a6)                                  ; 22218 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 2221C vel_z
    move.w  d0,$4a(a6)                                  ; 22220 alvo_vel_z
    moveq   #-$69,d0                                    ; 22224
    jmp     toca_som.l                                  ; 22226

amazona_1_estado_13_levantando:
    tst.b   $23(a6)                                     ; 2222C passo_do_script
    bne.w   loc_2232A                                   ; 22230
    cmpi.b  #$2,$24(a6)                                 ; 22234 duracao_do_passo
    bne.w   loc_2232A                                   ; 2223A
    clr.b   $7b(a6)                                     ; 2223E vulnerabilidade
    bra.w   loc_21992                                   ; 22242

sub_22246:
    move.b  #$ff,$7b(a6)                                ; 22246 vulnerabilidade
    clr.b   $79(a6)                                     ; 2224C golpe_recebido
    move.b  #$e,$22(a6)                                 ; 22250 estado
    lea.l   script_2297A(pc),a0                         ; 22256 script_2297A
    move.l  a0,$28(a6)                                  ; 2225A script
    clr.b   $23(a6)                                     ; 2225E passo_do_script
    move.b  #$1,$24(a6)                                 ; 22262 duracao_do_passo
    moveq   #$0,d0                                      ; 22268
    move.w  d0,$40(a6)                                  ; 2226A vel_x
    move.w  d0,$44(a6)                                  ; 2226E alvo_vel_x
    move.w  d0,$46(a6)                                  ; 22272 vel_z
    move.w  d0,$4a(a6)                                  ; 22276 alvo_vel_z
    moveq   #-$69,d0                                    ; 2227A
    jmp     toca_som.l                                  ; 2227C

amazona_1_estado_14_morrendo:
    tst.b   $23(a6)                                     ; 22282 passo_do_script
    beq.w   loc_2232A                                   ; 22286
    bsr.b   sub_2228E                                   ; 2228A
    bra.b   amazona_1_estado_15_sumindo                 ; 2228C

sub_2228E:
    move.b  #$ff,$7b(a6)                                ; 2228E vulnerabilidade
    clr.b   $79(a6)                                     ; 22294 golpe_recebido
    move.b  #$f,$22(a6)                                 ; 22298 estado
    lea.l   script_2299E(pc),a0                         ; 2229E script_2299E
    move.l  a0,$28(a6)                                  ; 222A2 script
    clr.b   $23(a6)                                     ; 222A6 passo_do_script
    move.b  #$1,$24(a6)                                 ; 222AA duracao_do_passo
    moveq   #$0,d0                                      ; 222B0
    move.w  d0,$40(a6)                                  ; 222B2 vel_x
    move.w  d0,$44(a6)                                  ; 222B6 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 222BA vel_z
    move.w  d0,$4a(a6)                                  ; 222BE alvo_vel_z
    subq.w  #$1,$ed5a.w                                 ; 222C2 inimigos_vivos
    move.b  $b(a6),$3f(a6)                              ; 222C6 paleta; variante
    move.b  #$1e,$26(a6)                                ; 222CC temporizador
    rts                                                 ; 222D2

amazona_1_estado_15_sumindo:
    btst.b  #$3,$0.w(a6)                                ; 222D4 flags
    beq.b   loc_22316                                   ; 222DA
    tst.b   $26(a6)                                     ; 222DC temporizador
    beq.w   loc_2232A                                   ; 222E0
    subq.b  #$1,$26(a6)                                 ; 222E4 temporizador
    bne.b   loc_222F2                                   ; 222E8
    move.b  #$66,$b(a6)                                 ; 222EA paleta
    bra.b   loc_22306                                   ; 222F0
loc_222F2:
    move.b  $3f(a6),$b(a6)                              ; 222F2 variante; paleta
    btst.b  #$0,$26(a6)                                 ; 222F8 temporizador
    bne.b   loc_22306                                   ; 222FE
    move.b  #$0,$b(a6)                                  ; 22300 paleta
loc_22306:
    jsr     libera_paleta.l                             ; 22306 Libera a linha de paleta do objeto.
    jsr     aloca_paleta.l                              ; 2230C Procura ou carrega a paleta +$0B numa das linhas do hardware.
    bra.w   loc_2232A                                   ; 22312
loc_22316:
    clr.b   $7b(a6)                                     ; 22316 vulnerabilidade
    clr.w   $0.w(a6)                                    ; 2231A flags
    jsr     libera_paleta.l                             ; 2231E Libera a linha de paleta do objeto.
    jmp     oculta_sprite.l                             ; 22324
loc_2232A:
    jsr     acelera_x.l                                 ; 2232A Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z.l                                 ; 22330 Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade.l                                 ; 22336 Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao.l                           ; 2233C Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     colisao_cenario.l                           ; 22342 Compara com o mapa de alturas.
    jsr     ia_distancias.l                             ; 22348 Distancia ao quadrado ate cada jogador e escolha do alvo.
    jsr     ia_montaria_livre.l                         ; 2234E Procura montaria sem dono mais proxima que o jogador.
    jsr     script_com_caixa_salvando.l                 ; 22354 Salva a posicao base e cai em $BD66.
    jsr     toca_som_do_golpe.l                         ; 2235A Toca +$3E no segundo passo do script.
    cmpi.b  #$17,$22(a6)                                ; 22360 estado
    beq.b   loc_2238A                                   ; 22366
    jsr     sub_0ADB2.l                                 ; 22368
    tst.b   d0                                          ; 2236E
    beq.b   loc_22398                                   ; 22370
    cmpi.b  #$10,$22(a6)                                ; 22372 estado
    bne.b   loc_2238A                                   ; 22378
    move.b  #$11,$22(a6)                                ; 2237A estado
    lea.l   script_226D6(pc),a0                         ; 22380 script_226D6
    move.l  a0,$28(a6)                                  ; 22384 script
    bra.b   loc_22398                                   ; 22388
loc_2238A:
    cmpi.b  #$3,$22(a6)                                 ; 2238A estado
    bne.b   loc_22398                                   ; 22390
    move.b  #$1,$25(a6)                                 ; 22392
loc_22398:
    jmp     desenha_base_centro.l                       ; 22398
    cmpi.b  #$e,$22(a6)                                 ; 2239E estado
    bne.b   loc_223B4                                   ; 223A4
    btst.b  #$0,$24(a6)                                 ; 223A6 duracao_do_passo
    beq.b   loc_223B4                                   ; 223AC
    jmp     oculta_sprite.l                             ; 223AE
loc_223B4:
    jmp     desenha_base_centro.l                       ; 223B4
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 223BA
    dc.w    $4E71,$4E71,$4E71,$4E71                     ; 223CA
loc_223D2:
    dc.w    $5100,$3100,$4100,$2100,$0400,$3900,$2900,$4900; 223D2
tabela_de_estados_amazona_1:
    dc.l    amazona_1_estado_00_parado
    dc.l    amazona_1_estado_01_perseguindo
    dc.l    amazona_1_estado_02_investida
    dc.l    amazona_1_estado_03_salto_da_investida
    dc.l    amazona_1_estado_04_salto_de_degrau
    dc.l    amazona_1_estado_04_salto_de_degrau
    dc.l    amazona_1_estado_06_atingido_1
    dc.l    amazona_1_estado_06_atingido_1
    dc.l    amazona_1_estado_06_atingido_1
    dc.l    amazona_1_estado_06_atingido_1
    dc.l    amazona_1_estado_10_derrubado_1
    dc.l    amazona_1_estado_10_derrubado_1
    dc.l    amazona_1_estado_12_arremessado
    dc.l    amazona_1_estado_13_levantando
    dc.l    amazona_1_estado_14_morrendo
    dc.l    amazona_1_estado_15_sumindo
    dc.l    amazona_1_estado_16_ataque_1
    dc.l    amazona_1_estado_16_ataque_1
    dc.l    amazona_1_estado_16_ataque_1
    dc.l    amazona_1_estado_16_ataque_1
    dc.l    amazona_1_estado_16_ataque_1
    dc.l    amazona_1_estado_16_ataque_1
    dc.l    amazona_1_estado_16_ataque_1
    dc.l    amazona_1_estado_16_ataque_1
    dc.l    amazona_1_estado_16_ataque_1
    dc.l    amazona_1_estado_25_pulo_contra_montado
    dc.l    amazona_1_estado_25_pulo_contra_montado
tabela_de_reacoes_amazona_1:
    dc.l    amazona_1_reacao_00
    dc.l    amazona_1_reacao_01
    dc.l    amazona_1_reacao_02
    dc.l    amazona_1_reacao_03
    dc.l    amazona_1_reacao_04
    dc.l    amazona_1_reacao_04
    dc.l    amazona_1_reacao_06
    dc.l    amazona_1_reacao_06
    dc.l    amazona_1_reacao_06
    dc.l    amazona_1_reacao_06
    dc.l    amazona_1_reacao_06
tabela_de_alcance_dos_golpes_amazona_1:
    dc.w    $0002,$26D6,$0002,$2760,$0002,$2760,$0002,$2760; 2247A
    dc.w    $0002,$2760,$0002,$2760,$0002,$2760         ; 2248A
tabela_de_golpes_amazona_1:
    dc.l    amazona_1_golpe_0
    dc.l    amazona_1_golpe_1
    dc.l    amazona_1_golpe_1
    dc.l    amazona_1_golpe_1
    dc.l    amazona_1_golpe_1
    dc.l    amazona_1_golpe_1
    dc.l    amazona_1_golpe_1
    dc.w    $0000,$00FF,$0000,$0000                     ; 224B2
script_224BA:
* script de 12 bytes por passo, 2 passos
    dc.w    2
    dc.b    $06,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$02,$FC     ; dur 6 dx 0 dy 0 quadro 764
    dc.b    $0C,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$02,$FB     ; dur 12 dx 0 dy 0 quadro 763
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 224D4
script_224DE:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $04,$01,$00,$08,$00,$04,$EE,$02,$CA,$FC,$02,$BC     ; dur 4 dx 8 dy 4 quadro 700
    dc.b    $04,$01,$00,$07,$00,$03,$EF,$03,$CB,$FD,$02,$BD     ; dur 4 dx 7 dy 3 quadro 701
    dc.b    $04,$01,$00,$08,$00,$06,$EE,$02,$C8,$FA,$02,$BE     ; dur 4 dx 8 dy 6 quadro 702
    dc.b    $04,$01,$00,$07,$00,$05,$EF,$03,$C9,$FB,$02,$BF     ; dur 4 dx 7 dy 5 quadro 703
    dc.b    $04,$01,$00,$08,$00,$04,$EE,$02,$CA,$FC,$02,$C0     ; dur 4 dx 8 dy 4 quadro 704
    dc.b    $04,$01,$00,$08,$00,$05,$EE,$02,$C9,$FB,$02,$C1     ; dur 4 dx 8 dy 5 quadro 705
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 22528
script_22532:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $04,$01,$00,$08,$00,$05,$EE,$02,$C9,$FB,$02,$C1     ; dur 4 dx 8 dy 5 quadro 705
    dc.b    $04,$01,$00,$08,$00,$04,$EE,$02,$CA,$FC,$02,$C0     ; dur 4 dx 8 dy 4 quadro 704
    dc.b    $04,$01,$00,$07,$00,$05,$EF,$03,$C9,$FB,$02,$BF     ; dur 4 dx 7 dy 5 quadro 703
    dc.b    $04,$01,$00,$08,$00,$06,$EE,$02,$C8,$FA,$02,$BE     ; dur 4 dx 8 dy 6 quadro 702
    dc.b    $04,$01,$00,$07,$00,$03,$EF,$03,$CB,$FD,$02,$BD     ; dur 4 dx 7 dy 3 quadro 701
    dc.b    $04,$01,$00,$08,$00,$04,$EE,$02,$CA,$FC,$02,$BC     ; dur 4 dx 8 dy 4 quadro 700
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2257C
script_22586:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $04,$01,$FF,$FB,$00,$00,$FB,$0F,$CE,$00,$02,$C2     ; dur 4 dx -5 dy 0 quadro 706
    dc.b    $04,$01,$FF,$FB,$00,$04,$FB,$0F,$CA,$FC,$02,$C3     ; dur 4 dx -5 dy 4 quadro 707
    dc.b    $04,$01,$FF,$FD,$00,$03,$F9,$0D,$CB,$FD,$02,$C4     ; dur 4 dx -3 dy 3 quadro 708
    dc.b    $04,$01,$FF,$FC,$00,$02,$FA,$0E,$CC,$FE,$02,$C5     ; dur 4 dx -4 dy 2 quadro 709
    dc.b    $04,$01,$FF,$FB,$00,$03,$FB,$0F,$CB,$FD,$02,$C6     ; dur 4 dx -5 dy 3 quadro 710
    dc.b    $04,$01,$FF,$FB,$00,$05,$FB,$0F,$C9,$FB,$02,$C7     ; dur 4 dx -5 dy 5 quadro 711
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 225D0
script_225DA:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $04,$01,$FF,$FB,$00,$05,$FB,$0F,$C9,$FB,$02,$C7     ; dur 4 dx -5 dy 5 quadro 711
    dc.b    $04,$01,$FF,$FB,$00,$03,$FB,$0F,$CB,$FD,$02,$C6     ; dur 4 dx -5 dy 3 quadro 710
    dc.b    $04,$01,$FF,$FC,$00,$02,$FA,$0E,$CC,$FE,$02,$C5     ; dur 4 dx -4 dy 2 quadro 709
    dc.b    $04,$01,$FF,$FD,$00,$03,$F9,$0D,$CB,$FD,$02,$C4     ; dur 4 dx -3 dy 3 quadro 708
    dc.b    $04,$01,$FF,$FB,$00,$04,$FB,$0F,$CA,$FC,$02,$C3     ; dur 4 dx -5 dy 4 quadro 707
    dc.b    $04,$01,$FF,$FB,$00,$00,$FB,$0F,$CE,$00,$02,$C2     ; dur 4 dx -5 dy 0 quadro 706
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 22624
script_2262E:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $06,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$02,$C8     ; dur 6 dx 0 dy 0 quadro 712
    dc.b    $06,$01,$00,$01,$00,$00,$F5,$09,$CE,$00,$02,$C9     ; dur 6 dx 1 dy 0 quadro 713
    dc.b    $06,$01,$00,$06,$00,$00,$F0,$04,$CE,$00,$02,$CA     ; dur 6 dx 6 dy 0 quadro 714
    dc.b    $06,$01,$00,$01,$00,$00,$F5,$09,$CE,$00,$02,$CB     ; dur 6 dx 1 dy 0 quadro 715
    dc.b    $06,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$02,$CC     ; dur 6 dx 0 dy 0 quadro 716
    dc.b    $06,$01,$00,$05,$00,$00,$F1,$05,$CE,$00,$02,$CD     ; dur 6 dx 5 dy 0 quadro 717
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 22678
script_22682:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $04,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$02,$C8     ; dur 4 dx 0 dy 0 quadro 712
    dc.b    $04,$01,$00,$01,$00,$00,$F5,$09,$CE,$00,$02,$C9     ; dur 4 dx 1 dy 0 quadro 713
    dc.b    $04,$01,$00,$06,$00,$00,$F0,$04,$CE,$00,$02,$CA     ; dur 4 dx 6 dy 0 quadro 714
    dc.b    $04,$01,$00,$01,$00,$00,$F5,$09,$CE,$00,$02,$CB     ; dur 4 dx 1 dy 0 quadro 715
    dc.b    $04,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$02,$CC     ; dur 4 dx 0 dy 0 quadro 716
    dc.b    $04,$01,$00,$05,$00,$00,$F1,$05,$CE,$00,$02,$CD     ; dur 4 dx 5 dy 0 quadro 717
    dc.w    $FFFF,$0104,$0005,$0032,$C4E0               ; 226CC
script_226D6:
* script de 12 bytes por passo, 8 passos
    dc.w    8
    dc.b    $0A,$01,$FF,$FC,$00,$01,$FA,$0E,$CD,$FF,$02,$D3     ; dur 10 dx -4 dy 1 quadro 723
    dc.b    $0C,$01,$FF,$F8,$00,$00,$FE,$12,$CE,$00,$02,$CE     ; dur 12 dx -8 dy 0 quadro 718
    dc.b    $06,$01,$FF,$F6,$00,$00,$00,$14,$CE,$00,$02,$CF     ; dur 6 dx -10 dy 0 quadro 719
    dc.b    $04,$01,$FF,$F6,$00,$00,$00,$14,$CE,$00,$02,$D0     ; dur 4 dx -10 dy 0 quadro 720
    dc.b    $04,$01,$00,$10,$00,$00,$E6,$FA,$CE,$00,$02,$D1     ; dur 4 dx 16 dy 0 quadro 721
    dc.b    $01,$01,$FF,$FE,$00,$01,$F8,$0C,$CD,$FF,$02,$D2     ; dur 1 dx -2 dy 1 quadro 722
    dc.b    $03,$01,$FF,$FE,$00,$01,$F8,$0C,$CD,$FF,$02,$D2     ; dur 3 dx -2 dy 1 quadro 722
    dc.b    $04,$01,$FF,$FC,$00,$01,$FA,$0E,$CD,$FF,$02,$D3     ; dur 4 dx -4 dy 1 quadro 723
    dc.w    $8000,$0000,$8000,$0000,$8000,$0000,$8000,$0000; 22738
    dc.w    $82FD,$FDCF,$82FE,$1600,$82FE,$1600,$8000,$0000; 22748
    dc.w    $0504,$0002,$0032,$C4D8                     ; 22758
script_22760:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $0A,$01,$FF,$F6,$00,$00,$00,$14,$CE,$00,$02,$D7     ; dur 10 dx -10 dy 0 quadro 727
    dc.b    $0C,$01,$FF,$F8,$00,$00,$FE,$12,$CE,$00,$02,$D4     ; dur 12 dx -8 dy 0 quadro 724
    dc.b    $01,$01,$00,$07,$00,$00,$EF,$03,$CE,$00,$02,$D5     ; dur 1 dx 7 dy 0 quadro 725
    dc.b    $03,$01,$00,$07,$00,$00,$EF,$03,$CE,$00,$02,$D5     ; dur 3 dx 7 dy 0 quadro 725
    dc.b    $04,$01,$FF,$FE,$00,$00,$F8,$0C,$CE,$00,$02,$D6     ; dur 4 dx -2 dy 0 quadro 726
    dc.b    $04,$01,$FF,$F6,$00,$00,$00,$14,$CE,$00,$02,$D7     ; dur 4 dx -10 dy 0 quadro 727
    dc.w    $8000,$0000,$8000,$0000,$82FF,$0BE4,$82FF,$0BE4; 227AA
    dc.w    $8300,$1DC7,$8301,$00D1                     ; 227BA
loc_227C2:
    dc.w    $0504,$0000,$0020,$D0F0                     ; 227C2
script_227CA:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $08,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$02,$F3     ; dur 8 dx 0 dy 0 quadro 755
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 227D8
script_227E2:
* script de 12 bytes por passo, 5 passos
    dc.w    5
    dc.b    $08,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$02,$E3     ; dur 8 dx 0 dy 0 quadro 739
    dc.b    $04,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$02,$E3     ; dur 4 dx 0 dy 0 quadro 739
    dc.b    $3C,$01,$00,$04,$00,$00,$F2,$06,$CE,$00,$02,$E4     ; dur 60 dx 4 dy 0 quadro 740
    dc.b    $3C,$01,$00,$04,$00,$00,$F2,$06,$CE,$00,$02,$E5     ; dur 60 dx 4 dy 0 quadro 741
    dc.b    $08,$01,$00,$06,$00,$00,$F0,$04,$CE,$00,$02,$E6     ; dur 8 dx 6 dy 0 quadro 742
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 22820
script_2282A:
* script de 12 bytes por passo, 2 passos
    dc.w    2
    dc.b    $3C,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$02,$F1     ; dur 60 dx 0 dy 0 quadro 753
    dc.b    $10,$01,$FF,$FE,$00,$00,$F8,$0C,$CE,$00,$02,$F2     ; dur 16 dx -2 dy 0 quadro 754
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 22844
script_2284E:
* script de 12 bytes por passo, 3 passos
    dc.w    3
    dc.b    $3C,$01,$00,$04,$00,$00,$F2,$06,$D8,$00,$02,$FA     ; dur 60 dx 4 dy 0 quadro 762
    dc.b    $10,$01,$FF,$FE,$00,$00,$F8,$0C,$CE,$00,$02,$F2     ; dur 16 dx -2 dy 0 quadro 754
    dc.b    $06,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$02,$F1     ; dur 6 dx 0 dy 0 quadro 753
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 22874
script_2287E:
* script de 12 bytes por passo, 2 passos
    dc.w    2
    dc.b    $3C,$01,$00,$04,$00,$00,$F2,$06,$D8,$00,$02,$FA     ; dur 60 dx 4 dy 0 quadro 762
    dc.b    $10,$01,$00,$06,$00,$00,$F0,$04,$CE,$00,$02,$F9     ; dur 16 dx 6 dy 0 quadro 761
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 22898
script_228A2:
* script de 12 bytes por passo, 5 passos
    dc.w    5
    dc.b    $0C,$01,$00,$08,$00,$08,$EE,$02,$D0,$F8,$02,$F6     ; dur 12 dx 8 dy 8 quadro 758
    dc.b    $08,$01,$FF,$FE,$00,$00,$F8,$0C,$CE,$00,$02,$F2     ; dur 8 dx -2 dy 0 quadro 754
    dc.b    $10,$01,$00,$00,$00,$00,$F6,$0A,$D8,$00,$02,$F4     ; dur 16 dx 0 dy 0 quadro 756
    dc.b    $FF,$01,$00,$08,$00,$00,$EE,$02,$D8,$00,$02,$F5     ; dur 255 dx 8 dy 0 quadro 757
    dc.b    $FF,$01,$00,$08,$00,$00,$EE,$02,$D8,$00,$02,$F5     ; dur 255 dx 8 dy 0 quadro 757
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 228E0
script_228EA:
* script de 12 bytes por passo, 7 passos
    dc.w    7
    dc.b    $0C,$01,$FF,$E8,$00,$00,$18,$18,$00,$00,$02,$F9     ; dur 12 dx -24 dy 0 quadro 761
    dc.b    $0C,$00,$FF,$FC,$FF,$FE,$04,$04,$02,$02,$02,$ED     ; dur 12 dx -4 dy -2 quadro 749
    dc.b    $18,$00,$00,$04,$FF,$F0,$FC,$FC,$10,$10,$02,$EE     ; dur 24 dx 4 dy -16 quadro 750
    dc.b    $08,$00,$FF,$F0,$FF,$E8,$10,$10,$18,$18,$02,$EF     ; dur 8 dx -16 dy -24 quadro 751
    dc.b    $01,$00,$FF,$D0,$FF,$D0,$30,$30,$30,$30,$02,$F0     ; dur 1 dx -48 dy -48 quadro 752
    dc.b    $FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$02,$F0     ; dur 255 dx 0 dy 0 quadro 752
    dc.b    $FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$02,$F0     ; dur 255 dx 0 dy 0 quadro 752
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 22940
script_2294A:
* script de 12 bytes por passo, 3 passos
    dc.w    3
    dc.b    $08,$01,$00,$00,$00,$00,$F6,$0A,$D8,$00,$02,$F8     ; dur 8 dx 0 dy 0 quadro 760
    dc.b    $3C,$01,$00,$08,$00,$08,$EE,$02,$D0,$F8,$02,$F6     ; dur 60 dx 8 dy 8 quadro 758
    dc.b    $08,$01,$00,$00,$00,$04,$F6,$0A,$D4,$FC,$02,$F7     ; dur 8 dx 0 dy 4 quadro 759
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 22970
script_2297A:
* script de 12 bytes por passo, 2 passos
    dc.w    2
    dc.b    $01,$01,$00,$08,$00,$08,$EE,$02,$D0,$F8,$02,$F6     ; dur 1 dx 8 dy 8 quadro 758
    dc.b    $01,$01,$00,$08,$00,$08,$EE,$02,$D0,$F8,$02,$F6     ; dur 1 dx 8 dy 8 quadro 758
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 22994
script_2299E:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $3C,$01,$00,$08,$00,$08,$EE,$02,$D0,$F8,$02,$F6     ; dur 60 dx 8 dy 8 quadro 758
    dc.w    $FFFF,$4E71,$4E71                           ; 229AC

sub_229B2:
    move.b  #$65,$b(a6)                                 ; 229B2 paleta
    bsr.b   sub_229E4                                   ; 229B8
    move.b  #$5,$79(a6)                                 ; 229BA golpe_recebido
    moveq   #$67,d0                                     ; 229C0
    jmp     cria_arma.l                                 ; 229C2

cria_objeto_229C8:
    move.b  #$10,$70(a6)                                ; 229C8 energia
    move.b  #$65,$b(a6)                                 ; 229CE paleta
    bsr.b   sub_229E4                                   ; 229D4
    jsr     sub_0C174.l                                 ; 229D6
    moveq   #$67,d0                                     ; 229DC
    jmp     cria_arma.l                                 ; 229DE

sub_229E4:
    move.b  #$12,$3f(a6)                                ; 229E4 variante
    lea.l   amazona_2(pc),a0                            ; 229EA amazona_2
    move.l  a0,$2(a6)                                   ; 229EE manipulador
    lea.l   script_2360A(pc),a0                         ; 229F2 script_2360A
    move.l  a0,$28(a6)                                  ; 229F6 script
    move.w  #$f808,$52(a6)                              ; 229FA
    move.b  #$1,$24(a6)                                 ; 22A00 duracao_do_passo
    move.b  #$ff,$71(a6)                                ; 22A06
    move.b  #$13,$73(a6)                                ; 22A0C golpes_que_da
    move.b  #$7f,$72(a6)                                ; 22A12 golpes_que_recebe
    jmp     aloca_paleta.l                              ; 22A18

* Manipulador de objeto.
amazona_2:
    tst.b   $ec9f.w                                     ; 22A1E magia_em_curso
    beq.b   loc_22A40                                   ; 22A22
    cmpi.b  #$e,$22(a6)                                 ; 22A24 estado
    beq.b   loc_22A3A                                   ; 22A2A
    cmpi.b  #$f,$22(a6)                                 ; 22A2C estado
    beq.b   loc_22A3A                                   ; 22A32
    jmp     sub_0A8A0.l                                 ; 22A34
loc_22A3A:
    jmp     desenha_base_centro.l                       ; 22A3A
loc_22A40:
    tst.b   $64(a6)                                     ; 22A40 espera
    beq.b   loc_22A62                                   ; 22A44
    subq.b  #$1,$64(a6)                                 ; 22A46 espera
    move.b  $58(a6),d0                                  ; 22A4A colisao
    andi.b  #$c0,d0                                     ; 22A4E
    bne.b   loc_22A62                                   ; 22A52
    cmpi.b  #$8,$64(a6)                                 ; 22A54 espera
    bcs.b   loc_22A62                                   ; 22A5A
    move.b  #$7,$64(a6)                                 ; 22A5C espera
loc_22A62:
    jsr     restaura_posicao.l                          ; 22A62 Volta a posicao base antes do deslocamento do script.
    jsr     ia_sorteia_temperamento.l                   ; 22A68 A cada 128 quadros troca +$3D.
    bclr.b  #$7,$d(a6)                                  ; 22A6E
    tst.b   $79(a6)                                     ; 22A74 golpe_recebido
    beq.b   loc_22A94                                   ; 22A78
    clr.w   $74(a6)                                     ; 22A7A parametro_de_aparicao
    lea.l   tabela_de_reacoes_amazona_2(pc),a0          ; 22A7E tabela_de_reacoes_amazona_2
    moveq   #$0,d0                                      ; 22A82
    move.b  $79(a6),d0                                  ; 22A84 golpe_recebido
    subq.w  #$1,d0                                      ; 22A88
    add.w   d0,d0                                       ; 22A8A
    add.w   d0,d0                                       ; 22A8C
    movea.l (a0,d0.w),a0                                ; 22A8E
    jsr     (a0)                                        ; 22A92
loc_22A94:
    btst.b  #$3,$0.w(a6)                                ; 22A94 flags
    bne.b   loc_22AC8                                   ; 22A9A
    cmpi.b  #$e,$22(a6)                                 ; 22A9C estado
    beq.b   loc_22AC8                                   ; 22AA2
    cmpi.b  #$f,$22(a6)                                 ; 22AA4 estado
    beq.b   loc_22AC8                                   ; 22AAA
    cmpi.w  #$1500,$54(a6)                              ; 22AAC altura_do_chao
    bcs.b   loc_22AC8                                   ; 22AB2
    cmpi.w  #$1400,$18(a6)                              ; 22AB4 y
    bcs.b   loc_22AC8                                   ; 22ABA
    moveq   #$2,d1                                      ; 22ABC
    jsr     ia_perde_registro.l                         ; 22ABE Libera o registro e conta a derrota.
    bsr.w   sub_23396                                   ; 22AC4
loc_22AC8:
    moveq   #$0,d6                                      ; 22AC8
    moveq   #$0,d7                                      ; 22ACA
    movea.w $38(a6),a4                                  ; 22ACC registro_de_ia
    lea.l   tabela_de_estados_amazona_2(pc),a0          ; 22AD0 tabela_de_estados_amazona_2
    moveq   #$0,d0                                      ; 22AD4
    move.b  $22(a6),d0                                  ; 22AD6 estado
    add.w   d0,d0                                       ; 22ADA
    add.w   d0,d0                                       ; 22ADC
    movea.l (a0,d0.w),a0                                ; 22ADE
    jmp     (a0)                                        ; 22AE2
loc_22AE4:
    move.b  #$0,$22(a6)                                 ; 22AE4 estado
    lea.l   script_2360A(pc),a0                         ; 22AEA script_2360A
    move.l  a0,$28(a6)                                  ; 22AEE script
    andi.b  #$1,$23(a6)                                 ; 22AF2 passo_do_script
    move.b  #$1,$24(a6)                                 ; 22AF8 duracao_do_passo
    moveq   #$0,d0                                      ; 22AFE
    move.w  d0,$40(a6)                                  ; 22B00 vel_x
    move.w  d0,$44(a6)                                  ; 22B04 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 22B08 vel_z
    move.w  d0,$4a(a6)                                  ; 22B0C alvo_vel_z

amazona_2_estado_00_parado:
    tst.w   $74(a6)                                     ; 22B10 parametro_de_aparicao
    beq.b   loc_22B3C                                   ; 22B14
    cmpi.w  #$1000,$74(a6)                              ; 22B16 parametro_de_aparicao
    bcs.b   loc_22B30                                   ; 22B1C
    move.w  $74(a6),d0                                  ; 22B1E parametro_de_aparicao
    andi.w  #$f,d0                                      ; 22B22
    cmp.w   $ed5a.w,d0                                  ; 22B26 inimigos_vivos
    bcc.b   loc_22B38                                   ; 22B2A
    bra.w   loc_2347A                                   ; 22B2C
loc_22B30:
    subq.w  #$1,$74(a6)                                 ; 22B30 parametro_de_aparicao
    bra.w   loc_2347A                                   ; 22B34
loc_22B38:
    clr.w   $74(a6)                                     ; 22B38 parametro_de_aparicao
loc_22B3C:
    bsr.w   amazona_2_estado_25_pulo_contra_montado     ; 22B3C
    tst.w   d3                                          ; 22B40
    bpl.w   loc_230B8                                   ; 22B42
    tst.b   $1(a4)                                      ; 22B46
    bne.w   loc_22B58                                   ; 22B4A
    jsr     ia_montaria_livre.l                         ; 22B4E Procura montaria sem dono mais proxima que o jogador.
    bcc.w   loc_2347A                                   ; 22B54
loc_22B58:
    move.b  #$1,$22(a6)                                 ; 22B58 estado
    clr.b   $23(a6)                                     ; 22B5E passo_do_script
    move.b  #$1,$24(a6)                                 ; 22B62 duracao_do_passo
    moveq   #$20,d0                                     ; 22B68
    move.w  d0,$42(a6)                                  ; 22B6A acel_x
    move.w  d0,$48(a6)                                  ; 22B6E acel_z

amazona_2_estado_01_perseguindo:
    bsr.w   amazona_2_estado_25_pulo_contra_montado     ; 22B72
    tst.w   d3                                          ; 22B76
    bpl.w   loc_230B8                                   ; 22B78
    tst.b   $1(a4)                                      ; 22B7C
    bne.b   loc_22BE8                                   ; 22B80
    jsr     ia_montaria_livre.l                         ; 22B82 Procura montaria sem dono mais proxima que o jogador.
    bcc.w   loc_22AE4                                   ; 22B88
    movea.l a3,a5                                       ; 22B8C
    moveq   #$0,d7                                      ; 22B8E
    move.w  $2c(a5),d0                                  ; 22B90
    addq.w  #$4,d0                                      ; 22B94
    sub.w   $2c(a6),d0                                  ; 22B96 x_base
    bcs.w   loc_22CB6                                   ; 22B9A
    cmpi.w  #$8,d0                                      ; 22B9E
    bcc.w   loc_22CB6                                   ; 22BA2
    move.w  $30(a5),d0                                  ; 22BA6
    addq.w  #$2,d0                                      ; 22BAA
    sub.w   $30(a6),d0                                  ; 22BAC z_base
    bcs.w   loc_22CB6                                   ; 22BB0
    cmpi.w  #$4,d0                                      ; 22BB4
    bcc.w   loc_22CB6                                   ; 22BB8
    bset.b  #$2,$0.w(a5)                                ; 22BBC
    move.b  $70(a6),$f0(a5)                             ; 22BC2 energia
    move.b  $3f(a6),$bf(a5)                             ; 22BC8 variante
    move.b  $b(a6),$8b(a5)                              ; 22BCE paleta
    clr.b   $7b(a6)                                     ; 22BD4 vulnerabilidade
    clr.w   $0.w(a6)                                    ; 22BD8 flags
    jsr     libera_paleta.l                             ; 22BDC Libera a linha de paleta do objeto.
    jmp     oculta_sprite.l                             ; 22BE2
loc_22BE8:
    cmpi.b  #$1,$24(a6)                                 ; 22BE8 duracao_do_passo
    bne.w   loc_2347A                                   ; 22BEE
    move.b  $8(a6),d0                                   ; 22BF2 numero_do_slot
    lea.l   $c000.w,a5                                  ; 22BF6 objetos
    move.w  #$ffd0,d7                                   ; 22BFA
    cmp.b   $ed5c.w,d0                                  ; 22BFE vaga_p1_esquerda
    beq.w   loc_22CB6                                   ; 22C02
    move.w  #$30,d7                                     ; 22C06
    cmp.b   $ed5d.w,d0                                  ; 22C0A vaga_p1_direita
    beq.w   loc_22CB6                                   ; 22C0E
    lea.l   $c200.w,a5                                  ; 22C12 objeto_jogador2
    move.w  #$ffd0,d7                                   ; 22C16
    cmp.b   $ed5e.w,d0                                  ; 22C1A vaga_p2_esquerda
    beq.w   loc_22CB6                                   ; 22C1E
    move.w  #$30,d7                                     ; 22C22
    cmp.b   $ed5f.w,d0                                  ; 22C26 vaga_p2_direita
    beq.w   loc_22CB6                                   ; 22C2A
    moveq   #$0,d7                                      ; 22C2E
    move.w  #$2,d0                                      ; 22C30
    move.w  #$6,d3                                      ; 22C34
    lea.l   $ed5c.w,a0                                  ; 22C38 vaga_p1_esquerda
    lea.l   $c200.w,a3                                  ; 22C3C objeto_jogador2
    lea.l   $c000.w,a5                                  ; 22C40 objetos
    cmpi.b  #$2,$1(a4)                                  ; 22C44
    beq.b   loc_22C60                                   ; 22C4A
    move.w  #$6,d0                                      ; 22C4C
    move.w  #$2,d3                                      ; 22C50
    lea.l   $ed5e.w,a0                                  ; 22C54 vaga_p2_esquerda
    lea.l   $c000.w,a3                                  ; 22C58 objetos
    lea.l   $c200.w,a5                                  ; 22C5C objeto_jogador2
loc_22C60:
    tst.w   (a4,d0.w)                                   ; 22C60
    bmi.b   loc_22C6E                                   ; 22C64
    tst.b   (a0)+                                       ; 22C66
    beq.b   loc_22CB6                                   ; 22C68
    tst.b   (a0)+                                       ; 22C6A
    beq.b   loc_22CB6                                   ; 22C6C
loc_22C6E:
    movea.l a3,a5                                       ; 22C6E
    move.w  $2c(a5),d1                                  ; 22C70
    sub.w   $2c(a6),d1                                  ; 22C74 x_base
    move.w  $30(a5),d2                                  ; 22C78
    sub.w   $30(a6),d2                                  ; 22C7C z_base
    move.l  (a4,d3.w),d0                                ; 22C80
    lea.l   loc_23522(pc),a1                            ; 22C84
    moveq   #$0,d3                                      ; 22C88
    move.b  $3d(a6),d3                                  ; 22C8A temperamento
    add.w   d3,d3                                       ; 22C8E
    add.b   $8(a6),d3                                   ; 22C90 numero_do_slot
    andi.w  #$e,d3                                      ; 22C94
    move.w  (a1,d3.w),d3                                ; 22C98
    sub.l   d0,d3                                       ; 22C9C
    bcs.b   loc_22D14                                   ; 22C9E
    neg.w   d1                                          ; 22CA0
    neg.w   d2                                          ; 22CA2
    cmpi.w  #$200,d3                                    ; 22CA4
    bcc.b   loc_22D14                                   ; 22CA8
    clr.w   $44(a6)                                     ; 22CAA alvo_vel_x
    clr.w   $4a(a6)                                     ; 22CAE alvo_vel_z
    bra.w   loc_22DCE                                   ; 22CB2
loc_22CB6:
    move.w  $2c(a5),d1                                  ; 22CB6
    add.w   d7,d1                                       ; 22CBA
    sub.w   $2c(a6),d1                                  ; 22CBC x_base
    move.w  $30(a5),d2                                  ; 22CC0
    tst.w   d7                                          ; 22CC4
    bne.b   loc_22CCE                                   ; 22CC6
    bset.b  #$7,$d(a6)                                  ; 22CC8
loc_22CCE:
    sub.w   $30(a6),d2                                  ; 22CCE z_base
    move.w  d2,d3                                       ; 22CD2
    bpl.b   loc_22CD8                                   ; 22CD4
    neg.w   d3                                          ; 22CD6
loc_22CD8:
    cmpi.w  #$3,d3                                      ; 22CD8
    bcc.b   loc_22D14                                   ; 22CDC
    tst.w   d7                                          ; 22CDE
    beq.b   loc_22D14                                   ; 22CE0
    bpl.b   loc_22CEA                                   ; 22CE2
    move.w  d1,d3                                       ; 22CE4
    bmi.b   loc_22D14                                   ; 22CE6
    bra.b   loc_22CF0                                   ; 22CE8
loc_22CEA:
    move.w  d1,d3                                       ; 22CEA
    bpl.b   loc_22D14                                   ; 22CEC
    neg.w   d3                                          ; 22CEE
loc_22CF0:
    cmpi.w  #$50,d3                                     ; 22CF0
    bcs.b   loc_22D14                                   ; 22CF4
    tst.b   $64(a6)                                     ; 22CF6 espera
    bne.b   loc_22D14                                   ; 22CFA
    move.w  $ed32.w,d4                                  ; 22CFC camera_x
    addi.w  #$a0,d4                                     ; 22D00
    sub.w   $2c(a6),d4                                  ; 22D04 x_base
    bpl.b   loc_22D0C                                   ; 22D08
    neg.w   d4                                          ; 22D0A
loc_22D0C:
    cmpi.w  #$80,d4                                     ; 22D0C
    bcs.w   loc_22EAA                                   ; 22D10
loc_22D14:
    moveq   #$0,d6                                      ; 22D14
    tst.w   d7                                          ; 22D16
    bmi.b   loc_22D20                                   ; 22D18
    bne.b   loc_22D2C                                   ; 22D1A
    tst.w   d1                                          ; 22D1C
    bpl.b   loc_22D2C                                   ; 22D1E
loc_22D20:
    bsr.b   sub_22D3E                                   ; 22D20
    tst.w   d0                                          ; 22D22
    bmi.w   loc_22E94                                   ; 22D24
    bra.w   loc_22DCE                                   ; 22D28
loc_22D2C:
    neg.w   d1                                          ; 22D2C
    bsr.b   sub_22D3E                                   ; 22D2E
    tst.w   d0                                          ; 22D30
    bmi.w   loc_22E94                                   ; 22D32
    neg.w   $44(a6)                                     ; 22D36 alvo_vel_x
    bra.w   loc_22DCE                                   ; 22D3A

sub_22D3E:
    tst.w   d1                                          ; 22D3E
    bpl.b   sub_22D88                                   ; 22D40
    tst.b   $64(a6)                                     ; 22D42 espera
    beq.b   loc_22D52                                   ; 22D46
    bsr.w   sub_22D88                                   ; 22D48
    neg.w   $44(a6)                                     ; 22D4C alvo_vel_x
    rts                                                 ; 22D50
loc_22D52:
    neg.w   d1                                          ; 22D52
    cmpi.w  #$10,d1                                     ; 22D54
    bcc.b   loc_22D68                                   ; 22D58
    tst.w   d7                                          ; 22D5A
    beq.b   loc_22D68                                   ; 22D5C
    tst.w   d2                                          ; 22D5E
    beq.b   sub_22D88                                   ; 22D60
    bset.b  #$1,d6                                      ; 22D62
    bra.b   loc_22D8C                                   ; 22D66
loc_22D68:
    bset.b  #$1,d6                                      ; 22D68
    move.w  d2,d3                                       ; 22D6C
    bpl.b   loc_22D72                                   ; 22D6E
    neg.w   d3                                          ; 22D70
loc_22D72:
    tst.b   d7                                          ; 22D72
    beq.b   loc_22D8C                                   ; 22D74
    cmpi.w  #$10,d3                                     ; 22D76
    bcs.b   loc_22D84                                   ; 22D7A
    cmpi.w  #$80,d1                                     ; 22D7C
    bcc.b   loc_22DCA                                   ; 22D80
    bra.b   loc_22D9C                                   ; 22D82
loc_22D84:
    neg.w   d2                                          ; 22D84
    bra.b   loc_22D90                                   ; 22D86

sub_22D88:
    bset.b  #$0,d6                                      ; 22D88
loc_22D8C:
    tst.w   d2                                          ; 22D8C
    beq.b   loc_22D9C                                   ; 22D8E
loc_22D90:
    bpl.b   loc_22D98                                   ; 22D90
    bset.b  #$2,d6                                      ; 22D92
    bra.b   loc_22D9C                                   ; 22D96
loc_22D98:
    bset.b  #$3,d6                                      ; 22D98
loc_22D9C:
    lea.l   loc_198A4.l,a0                              ; 22D9C
    andi.w  #$f,d6                                      ; 22DA2
    add.w   d6,d6                                       ; 22DA6
    add.w   d6,d6                                       ; 22DA8
    adda.w  d6,a0                                       ; 22DAA
    move.w  (a0)+,d0                                    ; 22DAC
    move.w  (a0)+,d6                                    ; 22DAE
    btst.b  #$3,$0.w(a6)                                ; 22DB0 flags
    add.w   d0,d0                                       ; 22DB6
    add.w   d0,d0                                       ; 22DB8
    add.w   d6,d6                                       ; 22DBA
    add.w   d6,d6                                       ; 22DBC
    move.w  d0,$44(a6)                                  ; 22DBE alvo_vel_x
    move.w  d6,$4a(a6)                                  ; 22DC2 alvo_vel_z
    moveq   #$0,d0                                      ; 22DC6
    rts                                                 ; 22DC8
loc_22DCA:
    moveq   #-$1,d0                                     ; 22DCA
    rts                                                 ; 22DCC
loc_22DCE:
    move.b  $58(a6),d0                                  ; 22DCE colisao
    andi.w  #$c0,d0                                     ; 22DD2
    beq.b   loc_22DF2                                   ; 22DD6
    move.w  $40(a6),d1                                  ; 22DD8 vel_x
    btst.b  #$6,d0                                      ; 22DDC
    bne.b   loc_22DE4                                   ; 22DE0
    neg.w   d1                                          ; 22DE2
loc_22DE4:
    tst.w   d1                                          ; 22DE4
    bmi.b   loc_22DF2                                   ; 22DE6
    cmpi.w  #$41,$66(a6)                                ; 22DE8 altura_do_degrau
    bcs.w   loc_22FB8                                   ; 22DEE
loc_22DF2:
    moveq   #$0,d1                                      ; 22DF2
    move.w  $2c(a5),d0                                  ; 22DF4
    sub.w   $2c(a6),d0                                  ; 22DF8 x_base
    beq.b   loc_22E20                                   ; 22DFC
    tst.w   d0                                          ; 22DFE
    bpl.b   loc_22E12                                   ; 22E00
    bset.b  #$7,$c(a6)                                  ; 22E02 direcao(b7)/costas(b4)
    tst.w   $44(a6)                                     ; 22E08 alvo_vel_x
    bmi.b   loc_22E20                                   ; 22E0C
    moveq   #$1,d1                                      ; 22E0E
    bra.b   loc_22E20                                   ; 22E10
loc_22E12:
    bclr.b  #$7,$c(a6)                                  ; 22E12 direcao(b7)/costas(b4)
    tst.w   $44(a6)                                     ; 22E18 alvo_vel_x
    bpl.b   loc_22E20                                   ; 22E1C
    moveq   #$1,d1                                      ; 22E1E
loc_22E20:
    bset.b  #$4,$c(a6)                                  ; 22E20 direcao(b7)/costas(b4)
    move.w  $30(a5),d0                                  ; 22E26
    addq.w  #$4,d0                                      ; 22E2A
    sub.w   $30(a6),d0                                  ; 22E2C z_base
    bpl.b   loc_22E38                                   ; 22E30
    bclr.b  #$4,$c(a6)                                  ; 22E32 direcao(b7)/costas(b4)
loc_22E38:
    btst.b  #$4,$c(a6)                                  ; 22E38 direcao(b7)/costas(b4)
    beq.b   loc_22E54                                   ; 22E3E
    lea.l   script_2362E(pc),a0                         ; 22E40 script_2362E
    tst.w   $4a(a6)                                     ; 22E44 alvo_vel_z
    bmi.b   loc_22E4E                                   ; 22E48
    tst.w   d1                                          ; 22E4A
    beq.b   loc_22E66                                   ; 22E4C
loc_22E4E:
    lea.l   script_23682(pc),a0                         ; 22E4E script_23682
    bra.b   loc_22E66                                   ; 22E52
loc_22E54:
    lea.l   script_236D6(pc),a0                         ; 22E54 script_236D6
    tst.w   $4a(a6)                                     ; 22E58 alvo_vel_z
    bpl.b   loc_22E62                                   ; 22E5C
    tst.w   d1                                          ; 22E5E
    beq.b   loc_22E66                                   ; 22E60
loc_22E62:
    lea.l   script_2372A(pc),a0                         ; 22E62 script_2372A
loc_22E66:
    cmp.b   $25(a6),d1                                  ; 22E66
    beq.b   loc_22E74                                   ; 22E6A
    neg.b   $23(a6)                                     ; 22E6C passo_do_script
    addq.b  #$5,$23(a6)                                 ; 22E70 passo_do_script
loc_22E74:
    move.b  d1,$25(a6)                                  ; 22E74
    move.l  a0,$28(a6)                                  ; 22E78 script
    tst.w   $44(a6)                                     ; 22E7C alvo_vel_x
    bne.w   loc_2347A                                   ; 22E80
    tst.w   $4a(a6)                                     ; 22E84 alvo_vel_z
    bne.w   loc_2347A                                   ; 22E88
    addq.b  #$1,$24(a6)                                 ; 22E8C duracao_do_passo
    bra.w   loc_2347A                                   ; 22E90
loc_22E94:
    clr.b   $3c(a6)                                     ; 22E94
    move.w  #$20,d0                                     ; 22E98
    neg.w   d7                                          ; 22E9C
    move.w  #$300,$44(a6)                               ; 22E9E alvo_vel_x
    lea.l   script_2377E(pc),a0                         ; 22EA4 script_2377E
    bra.b   loc_22EBE                                   ; 22EA8
loc_22EAA:
    move.b  #$1,$3c(a6)                                 ; 22EAA
    move.w  #$ffa0,d0                                   ; 22EB0
    move.w  #$400,$44(a6)                               ; 22EB4 alvo_vel_x
    lea.l   script_237D2(pc),a0                         ; 22EBA script_237D2
loc_22EBE:
    move.l  a0,$28(a6)                                  ; 22EBE script
    bclr.b  #$7,$c(a6)                                  ; 22EC2 direcao(b7)/costas(b4)
    move.w  #$80,$42(a6)                                ; 22EC8 acel_x
    tst.w   d7                                          ; 22ECE
    bmi.b   loc_22EDE                                   ; 22ED0
    bset.b  #$7,$c(a6)                                  ; 22ED2 direcao(b7)/costas(b4)
    neg.w   $44(a6)                                     ; 22ED8 alvo_vel_x
    neg.w   d0                                          ; 22EDC
loc_22EDE:
    add.w   $2c(a5),d0                                  ; 22EDE
    move.w  d0,$3a(a6)                                  ; 22EE2
    move.b  #$2,$22(a6)                                 ; 22EE6 estado
    moveq   #$0,d0                                      ; 22EEC
    move.w  d0,$46(a6)                                  ; 22EEE vel_z
    move.w  d0,$4a(a6)                                  ; 22EF2 alvo_vel_z
    move.b  d0,$23(a6)                                  ; 22EF6 passo_do_script
    move.b  #$1,$24(a6)                                 ; 22EFA duracao_do_passo

amazona_2_estado_02_investida:
    move.w  $3a(a6),d0                                  ; 22F00
    sub.w   $2c(a6),d0                                  ; 22F04 x_base
    tst.w   $44(a6)                                     ; 22F08 alvo_vel_x
    bmi.b   loc_22F14                                   ; 22F0C
    tst.w   d0                                          ; 22F0E
    bpl.b   loc_22F18                                   ; 22F10
    bra.b   loc_22F38                                   ; 22F12
loc_22F14:
    tst.w   d0                                          ; 22F14
    bpl.b   loc_22F38                                   ; 22F16
loc_22F18:
    move.b  $58(a6),d0                                  ; 22F18 colisao
    andi.w  #$c0,d0                                     ; 22F1C
    beq.w   loc_2347A                                   ; 22F20
    cmpi.w  #$41,$66(a6)                                ; 22F24 altura_do_degrau
    bcs.w   loc_22FB8                                   ; 22F2A
    move.b  #$1e,$64(a6)                                ; 22F2E espera
    bra.w   loc_22B58                                   ; 22F34
loc_22F38:
    tst.b   $3c(a6)                                     ; 22F38
    bne.b   loc_22F42                                   ; 22F3C
    bra.w   loc_22B58                                   ; 22F3E
loc_22F42:
    move.b  #$3,$22(a6)                                 ; 22F42 estado
    move.w  #$fd00,$4c(a6)                              ; 22F48 vel_y
    clr.b   $23(a6)                                     ; 22F4E passo_do_script
    move.b  #$1,$24(a6)                                 ; 22F52 duracao_do_passo
    lea.l   script_2391A(pc),a0                         ; 22F58 script_2391A
    move.l  a0,$28(a6)                                  ; 22F5C script
    bclr.b  #$4,$58(a6)                                 ; 22F60 colisao
    clr.b   $25(a6)                                     ; 22F66

amazona_2_estado_03_salto_da_investida:
    btst.b  #$4,$58(a6)                                 ; 22F6A colisao
    bne.b   loc_22F9A                                   ; 22F70
    tst.b   $25(a6)                                     ; 22F72
    bne.b   loc_22F92                                   ; 22F76
    move.b  $58(a6),d0                                  ; 22F78 colisao
    andi.w  #$c0,d0                                     ; 22F7C
    bne.b   loc_22F92                                   ; 22F80
    moveq   #$1,d5                                      ; 22F82
    move.l  a5,-(a7)                                    ; 22F84
    moveq   #$0,d0                                      ; 22F86
    movea.l (a7)+,a5                                    ; 22F88
    tst.b   d0                                          ; 22F8A
    beq.w   loc_2347A                                   ; 22F8C
    bra.b   loc_22F9A                                   ; 22F90
loc_22F92:
    clr.w   $40(a6)                                     ; 22F92 vel_x
    clr.w   $44(a6)                                     ; 22F96 alvo_vel_x
loc_22F9A:
    move.b  #$80,d6                                     ; 22F9A
    moveq   #$0,d7                                      ; 22F9E
    tst.w   $44(a6)                                     ; 22FA0 alvo_vel_x
    bmi.w   loc_22B58                                   ; 22FA4
    move.b  #$40,d6                                     ; 22FA8
    bra.w   loc_22B58                                   ; 22FAC
    move.b  #$5,$22(a6)                                 ; 22FB0 estado
    bra.b   loc_22FBE                                   ; 22FB6
loc_22FB8:
    move.b  #$4,$22(a6)                                 ; 22FB8 estado
loc_22FBE:
    lea.l   script_23932(pc),a0                         ; 22FBE script_23932
    move.l  a0,$28(a6)                                  ; 22FC2 script
    move.b  #$7,$24(a6)                                 ; 22FC6 duracao_do_passo
    moveq   #$0,d0                                      ; 22FCC
    move.b  d0,$23(a6)                                  ; 22FCE passo_do_script
    move.w  d0,$40(a6)                                  ; 22FD2 vel_x
    move.w  d0,$42(a6)                                  ; 22FD6 acel_x
    move.w  d0,$44(a6)                                  ; 22FDA alvo_vel_x
    move.w  d0,$46(a6)                                  ; 22FDE vel_z
    move.w  d0,$4a(a6)                                  ; 22FE2 alvo_vel_z
    move.w  #$10,$42(a6)                                ; 22FE6 acel_x
    bclr.b  #$4,$58(a6)                                 ; 22FEC colisao

amazona_2_estado_04_salto_de_degrau:
    cmpi.b  #$1,$23(a6)                                 ; 22FF2 passo_do_script
    bcs.w   loc_2347A                                   ; 22FF8
    bne.b   loc_23022                                   ; 22FFC
    cmpi.b  #$1,$24(a6)                                 ; 22FFE duracao_do_passo
    bne.w   loc_2347A                                   ; 23004
    move.w  #$fa00,d0                                   ; 23008
    cmpi.b  #$4,$22(a6)                                 ; 2300C estado
    beq.b   loc_23018                                   ; 23012
    move.w  #$f800,d0                                   ; 23014
loc_23018:
    move.w  d0,$4c(a6)                                  ; 23018 vel_y
    bclr.b  #$4,$58(a6)                                 ; 2301C colisao
loc_23022:
    btst.b  #$4,$58(a6)                                 ; 23022 colisao
    bne.b   loc_23058                                   ; 23028
    move.b  #$ff,$24(a6)                                ; 2302A duracao_do_passo
    move.b  #$2,$23(a6)                                 ; 23030 passo_do_script
    tst.b   $4c(a6)                                     ; 23036 vel_y
    bmi.b   loc_23042                                   ; 2303A
    move.b  #$3,$23(a6)                                 ; 2303C passo_do_script
loc_23042:
    move.w  #$ff00,d1                                   ; 23042
    btst.b  #$7,$c(a6)                                  ; 23046 direcao(b7)/costas(b4)
    bne.b   loc_23050                                   ; 2304C
    neg.w   d1                                          ; 2304E
loc_23050:
    move.w  d1,$44(a6)                                  ; 23050 alvo_vel_x
    bra.w   loc_2347A                                   ; 23054
loc_23058:
    cmpi.b  #$4,$23(a6)                                 ; 23058 passo_do_script
    beq.b   loc_23088                                   ; 2305E
    move.b  #$4,$22(a6)                                 ; 23060 estado
    lea.l   script_23932(pc),a0                         ; 23066 script_23932
    move.l  a0,$28(a6)                                  ; 2306A script
    move.b  #$4,$23(a6)                                 ; 2306E passo_do_script
    move.b  #$7,$24(a6)                                 ; 23074 duracao_do_passo
    moveq   #$0,d0                                      ; 2307A
    move.w  d0,$40(a6)                                  ; 2307C vel_x
    move.w  d0,$42(a6)                                  ; 23080 acel_x
    move.w  d0,$44(a6)                                  ; 23084 alvo_vel_x
loc_23088:
    cmpi.b  #$1,$24(a6)                                 ; 23088 duracao_do_passo
    beq.w   loc_22AE4                                   ; 2308E
    bra.w   loc_2347A                                   ; 23092

amazona_2_estado_25_pulo_contra_montado:
    move.w  $ec2a.w,d0                                  ; 23096 contador_de_quadros
    andi.w  #$3,d0                                      ; 2309A
    move.b  $f(a6),d1                                   ; 2309E fase_de_decisao
    andi.w  #$3,d1                                      ; 230A2
    cmp.b   d0,d1                                       ; 230A6
    beq.b   loc_230AE                                   ; 230A8
    moveq   #-$1,d3                                     ; 230AA
    rts                                                 ; 230AC
loc_230AE:
    lea.l   tabela_de_alcance_dos_golpes_amazona_2(pc),a1; 230AE tabela_de_alcance_dos_golpes_amazona_2
    jmp     ia_escolhe_ataque.l                         ; 230B2
loc_230B8:
    lea.l   tabela_de_golpes_amazona_2(pc),a0           ; 230B8 tabela_de_golpes_amazona_2
    add.w   d3,d3                                       ; 230BC
    add.w   d3,d3                                       ; 230BE
    movea.l (a0,d3.w),a0                                ; 230C0
    jmp     (a0)                                        ; 230C4

amazona_2_golpe_0:
    cmpi.b  #$11,$22(a6)                                ; 230C6 estado
    beq.b   amazona_2_golpe_1                           ; 230CC
    move.b  #$10,$22(a6)                                ; 230CE estado
    lea.l   script_23826(pc),a0                         ; 230D4 script_23826
    bra.b   loc_230F6                                   ; 230D8

amazona_2_golpe_1:
    move.b  #$15,$22(a6)                                ; 230DA estado
    lea.l   script_238B0(pc),a0                         ; 230E0 script_238B0
    bra.b   loc_230F6                                   ; 230E4
    move.b  #$18,$22(a6)                                ; 230E6 estado
    bchg.b  #$7,$c(a6)                                  ; 230EC direcao(b7)/costas(b4)
    lea.l   loc_23912(pc),a0                            ; 230F2
loc_230F6:
    move.l  a0,$28(a6)                                  ; 230F6 script
    move.b  #$1,$24(a6)                                 ; 230FA duracao_do_passo
    moveq   #$0,d0                                      ; 23100
    move.b  d0,$23(a6)                                  ; 23102 passo_do_script
    move.w  d0,$40(a6)                                  ; 23106 vel_x
    move.w  d0,$42(a6)                                  ; 2310A acel_x
    move.w  d0,$44(a6)                                  ; 2310E alvo_vel_x
    move.w  d0,$46(a6)                                  ; 23112 vel_z
    move.w  d0,$48(a6)                                  ; 23116 acel_z
    move.w  d0,$4a(a6)                                  ; 2311A alvo_vel_z
    move.b  #$98,$3e(a6)                                ; 2311E som_do_golpe

amazona_2_estado_16_ataque_1:
    tst.b   $23(a6)                                     ; 23124 passo_do_script
    bne.w   loc_2347A                                   ; 23128
    cmpi.b  #$2,$24(a6)                                 ; 2312C duracao_do_passo
    bcs.w   loc_2347A                                   ; 23132
    beq.w   loc_22AE4                                   ; 23136
    bsr.w   amazona_2_estado_25_pulo_contra_montado     ; 2313A
    tst.w   d3                                          ; 2313E
    bpl.w   loc_230B8                                   ; 23140
    bra.w   loc_2347A                                   ; 23144

amazona_2_reacao_00:
    cmpi.b  #$2,$7b(a6)                                 ; 23148 vulnerabilidade
    bcc.w   amazona_2_reacao_04                         ; 2314E
    tst.b   $70(a6)                                     ; 23152 energia
    beq.w   amazona_2_reacao_04                         ; 23156
    moveq   #-$6d,d0                                    ; 2315A
    tst.b   $7b(a6)                                     ; 2315C vulnerabilidade
    bne.b   amazona_2_reacao_01                         ; 23160
    move.b  #$6,$22(a6)                                 ; 23162 estado
    lea.l   script_2397A(pc),a0                         ; 23168 script_2397A
    bra.b   loc_2319C                                   ; 2316C

amazona_2_reacao_01:
    moveq   #-$6d,d0                                    ; 2316E
    move.b  #$2,$79(a6)                                 ; 23170 golpe_recebido
    move.b  #$7,$22(a6)                                 ; 23176 estado
    lea.l   script_2399E(pc),a0                         ; 2317C script_2399E
    bra.b   loc_2319C                                   ; 23180

amazona_2_reacao_02:
    moveq   #-$6c,d0                                    ; 23182
    move.b  #$8,$22(a6)                                 ; 23184 estado
    lea.l   script_239CE(pc),a0                         ; 2318A script_239CE
    bra.b   loc_2319C                                   ; 2318E

amazona_2_reacao_03:
    moveq   #-$6c,d0                                    ; 23190
    move.b  #$9,$22(a6)                                 ; 23192 estado
    lea.l   script_239CE(pc),a0                         ; 23198 script_239CE
loc_2319C:
    move.b  $79(a6),$7b(a6)                             ; 2319C golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                     ; 231A2 golpe_recebido
    move.l  a0,$28(a6)                                  ; 231A6 script
    jsr     toca_som.l                                  ; 231AA Poe o comando D0 na fila $EC40.
    clr.b   $23(a6)                                     ; 231B0 passo_do_script
    move.b  #$1,$24(a6)                                 ; 231B4 duracao_do_passo
    moveq   #$0,d0                                      ; 231BA
    move.w  d0,$40(a6)                                  ; 231BC vel_x
    move.w  d0,$44(a6)                                  ; 231C0 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 231C4 vel_z
    move.w  d0,$4a(a6)                                  ; 231C8 alvo_vel_z
    move.b  $7a(a6),d0                                  ; 231CC
    jmp     desconta_energia.l                          ; 231D0

amazona_2_estado_06_atingido_1:
    tst.b   $23(a6)                                     ; 231D6 passo_do_script
    bne.w   loc_2347A                                   ; 231DA
    cmpi.b  #$2,$24(a6)                                 ; 231DE duracao_do_passo
    bne.w   loc_2347A                                   ; 231E4
    clr.b   $7b(a6)                                     ; 231E8 vulnerabilidade
    bra.w   loc_22AE4                                   ; 231EC

amazona_2_reacao_04:
    move.b  #$ff,$79(a6)                                ; 231F0 golpe_recebido
    move.b  #$a,$22(a6)                                 ; 231F6 estado
    lea.l   script_239F2(pc),a0                         ; 231FC script_239F2
    bra.b   loc_23212                                   ; 23200
    move.b  #$ff,$79(a6)                                ; 23202 golpe_recebido
    move.b  #$b,$22(a6)                                 ; 23208 estado
    lea.l   script_239F2(pc),a0                         ; 2320E script_239F2
loc_23212:
    move.b  $79(a6),$7b(a6)                             ; 23212 golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                     ; 23218 golpe_recebido
    move.l  a0,$28(a6)                                  ; 2321C script
    clr.b   $23(a6)                                     ; 23220 passo_do_script
    move.b  #$1,$24(a6)                                 ; 23224 duracao_do_passo
    moveq   #$0,d0                                      ; 2322A
    move.w  d0,$46(a6)                                  ; 2322C vel_z
    move.w  d0,$4a(a6)                                  ; 23230 alvo_vel_z
    move.w  #$fd00,d1                                   ; 23234
    btst.b  #$7,$c(a6)                                  ; 23238 direcao(b7)/costas(b4)
    beq.b   loc_23242                                   ; 2323E
    neg.w   d1                                          ; 23240
loc_23242:
    move.w  #$fc00,$4c(a6)                              ; 23242 vel_y
    move.w  d1,$40(a6)                                  ; 23248 vel_x
    move.w  d1,$44(a6)                                  ; 2324C alvo_vel_x
    bclr.b  #$4,$58(a6)                                 ; 23250 colisao
    move.b  $7a(a6),d0                                  ; 23256
    jsr     desconta_energia.l                          ; 2325A Desconta D0 da energia +$70.
    moveq   #-$6b,d0                                    ; 23260
    jsr     toca_som.l                                  ; 23262 Poe o comando D0 na fila $EC40.
    tst.b   $70(a6)                                     ; 23268 energia
    bne.b   loc_23278                                   ; 2326C
    moveq   #$1,d1                                      ; 2326E
    jsr     sub_195E2.l                                 ; 23270
    moveq   #$49,d0                                     ; 23276
loc_23278:
    jmp     toca_som.l                                  ; 23278

amazona_2_estado_10_derrubado_1:
    btst.b  #$4,$58(a6)                                 ; 2327E colisao
    bne.w   loc_23332                                   ; 23284
    bra.w   loc_2347A                                   ; 23288

amazona_2_reacao_06:
    move.b  #$ff,$7b(a6)                                ; 2328C vulnerabilidade
    clr.b   $79(a6)                                     ; 23292 golpe_recebido
    move.b  #$c,$22(a6)                                 ; 23296 estado
    lea.l   script_23A3A(pc),a0                         ; 2329C script_23A3A
    move.l  a0,$28(a6)                                  ; 232A0 script
    clr.b   $23(a6)                                     ; 232A4 passo_do_script
    move.b  #$d,$24(a6)                                 ; 232A8 duracao_do_passo
    moveq   #$0,d0                                      ; 232AE
    move.w  d0,$40(a6)                                  ; 232B0 vel_x
    move.w  d0,$44(a6)                                  ; 232B4 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 232B8 vel_z
    move.w  d0,$4a(a6)                                  ; 232BC alvo_vel_z
    rts                                                 ; 232C0

amazona_2_estado_12_arremessado:
    cmpi.b  #$4,$23(a6)                                 ; 232C2 passo_do_script
    beq.b   loc_23302                                   ; 232C8
    bcs.w   loc_2347A                                   ; 232CA
    btst.b  #$4,$58(a6)                                 ; 232CE colisao
    beq.w   loc_2347A                                   ; 232D4
    moveq   #$4,d0                                      ; 232D8
    jsr     desconta_energia.l                          ; 232DA Desconta D0 da energia +$70.
    bchg.b  #$7,$c(a6)                                  ; 232E0 direcao(b7)/costas(b4)
    tst.b   $70(a6)                                     ; 232E6 energia
    bne.w   loc_23332                                   ; 232EA
    moveq   #$1,d1                                      ; 232EE
    jsr     sub_195E2.l                                 ; 232F0
    moveq   #$49,d0                                     ; 232F6
    jsr     toca_som.l                                  ; 232F8 Poe o comando D0 na fila $EC40.
    bra.w   loc_23332                                   ; 232FE
loc_23302:
    move.w  #$ffd0,d0                                   ; 23302
    move.w  #$fd00,d1                                   ; 23306
    btst.b  #$7,$c(a6)                                  ; 2330A direcao(b7)/costas(b4)
    beq.b   loc_23316                                   ; 23310
    neg.w   d0                                          ; 23312
    neg.w   d1                                          ; 23314
loc_23316:
    add.w   d0,$10(a6)                                  ; 23316 x
    subi.w  #$30,$18(a6)                                ; 2331A y
    move.w  #$fe00,$4c(a6)                              ; 23320 vel_y
    move.w  d1,$40(a6)                                  ; 23326 vel_x
    move.w  d1,$44(a6)                                  ; 2332A alvo_vel_x
    bra.w   loc_2347A                                   ; 2332E
loc_23332:
    move.b  #$1,$eca5.w                                 ; 23332
    tst.b   $70(a6)                                     ; 23338 energia
    beq.w   sub_23396                                   ; 2333C
    move.b  #$ff,$7b(a6)                                ; 23340 vulnerabilidade
    clr.b   $79(a6)                                     ; 23346 golpe_recebido
    move.b  #$d,$22(a6)                                 ; 2334A estado
    lea.l   script_23A9A(pc),a0                         ; 23350 script_23A9A
    move.l  a0,$28(a6)                                  ; 23354 script
    clr.b   $23(a6)                                     ; 23358 passo_do_script
    move.b  #$1,$24(a6)                                 ; 2335C duracao_do_passo
    moveq   #$0,d0                                      ; 23362
    move.w  d0,$40(a6)                                  ; 23364 vel_x
    move.w  d0,$44(a6)                                  ; 23368 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 2336C vel_z
    move.w  d0,$4a(a6)                                  ; 23370 alvo_vel_z
    moveq   #-$69,d0                                    ; 23374
    jmp     toca_som.l                                  ; 23376

amazona_2_estado_13_levantando:
    tst.b   $23(a6)                                     ; 2337C passo_do_script
    bne.w   loc_2347A                                   ; 23380
    cmpi.b  #$2,$24(a6)                                 ; 23384 duracao_do_passo
    bne.w   loc_2347A                                   ; 2338A
    clr.b   $7b(a6)                                     ; 2338E vulnerabilidade
    bra.w   loc_22AE4                                   ; 23392

sub_23396:
    move.b  #$ff,$7b(a6)                                ; 23396 vulnerabilidade
    clr.b   $79(a6)                                     ; 2339C golpe_recebido
    move.b  #$e,$22(a6)                                 ; 233A0 estado
    lea.l   script_23ACA(pc),a0                         ; 233A6 script_23ACA
    move.l  a0,$28(a6)                                  ; 233AA script
    clr.b   $23(a6)                                     ; 233AE passo_do_script
    move.b  #$1,$24(a6)                                 ; 233B2 duracao_do_passo
    moveq   #$0,d0                                      ; 233B8
    move.w  d0,$40(a6)                                  ; 233BA vel_x
    move.w  d0,$44(a6)                                  ; 233BE alvo_vel_x
    move.w  d0,$46(a6)                                  ; 233C2 vel_z
    move.w  d0,$4a(a6)                                  ; 233C6 alvo_vel_z
    moveq   #-$69,d0                                    ; 233CA
    jmp     toca_som.l                                  ; 233CC

amazona_2_estado_14_morrendo:
    tst.b   $23(a6)                                     ; 233D2 passo_do_script
    beq.w   loc_2347A                                   ; 233D6
    bsr.b   sub_233DE                                   ; 233DA
    bra.b   amazona_2_estado_15_sumindo                 ; 233DC

sub_233DE:
    move.b  #$ff,$7b(a6)                                ; 233DE vulnerabilidade
    clr.b   $79(a6)                                     ; 233E4 golpe_recebido
    move.b  #$f,$22(a6)                                 ; 233E8 estado
    lea.l   script_23AEE(pc),a0                         ; 233EE script_23AEE
    move.l  a0,$28(a6)                                  ; 233F2 script
    clr.b   $23(a6)                                     ; 233F6 passo_do_script
    move.b  #$1,$24(a6)                                 ; 233FA duracao_do_passo
    moveq   #$0,d0                                      ; 23400
    move.w  d0,$40(a6)                                  ; 23402 vel_x
    move.w  d0,$44(a6)                                  ; 23406 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 2340A vel_z
    move.w  d0,$4a(a6)                                  ; 2340E alvo_vel_z
    subq.w  #$1,$ed5a.w                                 ; 23412 inimigos_vivos
    move.b  $b(a6),$3f(a6)                              ; 23416 paleta; variante
    move.b  #$1e,$26(a6)                                ; 2341C temporizador
    rts                                                 ; 23422

amazona_2_estado_15_sumindo:
    btst.b  #$3,$0.w(a6)                                ; 23424 flags
    beq.b   loc_23466                                   ; 2342A
    tst.b   $26(a6)                                     ; 2342C temporizador
    beq.w   loc_2347A                                   ; 23430
    subq.b  #$1,$26(a6)                                 ; 23434 temporizador
    bne.b   loc_23442                                   ; 23438
    move.b  #$66,$b(a6)                                 ; 2343A paleta
    bra.b   loc_23456                                   ; 23440
loc_23442:
    move.b  $3f(a6),$b(a6)                              ; 23442 variante; paleta
    btst.b  #$0,$26(a6)                                 ; 23448 temporizador
    bne.b   loc_23456                                   ; 2344E
    move.b  #$0,$b(a6)                                  ; 23450 paleta
loc_23456:
    jsr     libera_paleta.l                             ; 23456 Libera a linha de paleta do objeto.
    jsr     aloca_paleta.l                              ; 2345C Procura ou carrega a paleta +$0B numa das linhas do hardware.
    bra.w   loc_2347A                                   ; 23462
loc_23466:
    clr.b   $7b(a6)                                     ; 23466 vulnerabilidade
    clr.w   $0.w(a6)                                    ; 2346A flags
    jsr     libera_paleta.l                             ; 2346E Libera a linha de paleta do objeto.
    jmp     oculta_sprite.l                             ; 23474
loc_2347A:
    jsr     acelera_x.l                                 ; 2347A Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z.l                                 ; 23480 Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade.l                                 ; 23486 Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao.l                           ; 2348C Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     colisao_cenario.l                           ; 23492 Compara com o mapa de alturas.
    jsr     ia_distancias.l                             ; 23498 Distancia ao quadrado ate cada jogador e escolha do alvo.
    jsr     ia_montaria_livre.l                         ; 2349E Procura montaria sem dono mais proxima que o jogador.
    jsr     script_com_caixa_salvando.l                 ; 234A4 Salva a posicao base e cai em $BD66.
    jsr     toca_som_do_golpe.l                         ; 234AA Toca +$3E no segundo passo do script.
    cmpi.b  #$17,$22(a6)                                ; 234B0 estado
    beq.b   loc_234DA                                   ; 234B6
    jsr     sub_0ADB2.l                                 ; 234B8
    tst.b   d0                                          ; 234BE
    beq.b   loc_234E8                                   ; 234C0
    cmpi.b  #$10,$22(a6)                                ; 234C2 estado
    bne.b   loc_234DA                                   ; 234C8
    move.b  #$11,$22(a6)                                ; 234CA estado
    lea.l   script_23826(pc),a0                         ; 234D0 script_23826
    move.l  a0,$28(a6)                                  ; 234D4 script
    bra.b   loc_234E8                                   ; 234D8
loc_234DA:
    cmpi.b  #$3,$22(a6)                                 ; 234DA estado
    bne.b   loc_234E8                                   ; 234E0
    move.b  #$1,$25(a6)                                 ; 234E2
loc_234E8:
    jmp     desenha_base_centro.l                       ; 234E8
    cmpi.b  #$e,$22(a6)                                 ; 234EE estado
    bne.b   loc_23504                                   ; 234F4
    btst.b  #$0,$24(a6)                                 ; 234F6 duracao_do_passo
    beq.b   loc_23504                                   ; 234FC
    jmp     oculta_sprite.l                             ; 234FE
loc_23504:
    jmp     desenha_base_centro.l                       ; 23504
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 2350A
    dc.w    $4E71,$4E71,$4E71,$4E71                     ; 2351A
loc_23522:
    dc.w    $5100,$3100,$4100,$2100,$0400,$3900,$2900,$4900; 23522
tabela_de_estados_amazona_2:
    dc.l    amazona_2_estado_00_parado
    dc.l    amazona_2_estado_01_perseguindo
    dc.l    amazona_2_estado_02_investida
    dc.l    amazona_2_estado_03_salto_da_investida
    dc.l    amazona_2_estado_04_salto_de_degrau
    dc.l    amazona_2_estado_04_salto_de_degrau
    dc.l    amazona_2_estado_06_atingido_1
    dc.l    amazona_2_estado_06_atingido_1
    dc.l    amazona_2_estado_06_atingido_1
    dc.l    amazona_2_estado_06_atingido_1
    dc.l    amazona_2_estado_10_derrubado_1
    dc.l    amazona_2_estado_10_derrubado_1
    dc.l    amazona_2_estado_12_arremessado
    dc.l    amazona_2_estado_13_levantando
    dc.l    amazona_2_estado_14_morrendo
    dc.l    amazona_2_estado_15_sumindo
    dc.l    amazona_2_estado_16_ataque_1
    dc.l    amazona_2_estado_16_ataque_1
    dc.l    amazona_2_estado_16_ataque_1
    dc.l    amazona_2_estado_16_ataque_1
    dc.l    amazona_2_estado_16_ataque_1
    dc.l    amazona_2_estado_16_ataque_1
    dc.l    amazona_2_estado_16_ataque_1
    dc.l    amazona_2_estado_16_ataque_1
    dc.l    amazona_2_estado_16_ataque_1
    dc.l    amazona_2_estado_25_pulo_contra_montado
    dc.l    amazona_2_estado_25_pulo_contra_montado
tabela_de_reacoes_amazona_2:
    dc.l    amazona_2_reacao_00
    dc.l    amazona_2_reacao_01
    dc.l    amazona_2_reacao_02
    dc.l    amazona_2_reacao_03
    dc.l    amazona_2_reacao_04
    dc.l    amazona_2_reacao_04
    dc.l    amazona_2_reacao_06
    dc.l    amazona_2_reacao_06
    dc.l    amazona_2_reacao_06
    dc.l    amazona_2_reacao_06
    dc.l    amazona_2_reacao_06
tabela_de_alcance_dos_golpes_amazona_2:
    dc.w    $0002,$3826,$0002,$38B0,$0002,$38B0,$0002,$38B0; 235CA
    dc.w    $0002,$38B0,$0002,$38B0,$0002,$38B0         ; 235DA
tabela_de_golpes_amazona_2:
    dc.l    amazona_2_golpe_0
    dc.l    amazona_2_golpe_1
    dc.l    amazona_2_golpe_1
    dc.l    amazona_2_golpe_1
    dc.l    amazona_2_golpe_1
    dc.l    amazona_2_golpe_1
    dc.l    amazona_2_golpe_1
    dc.w    $0000,$00FF,$0000,$0000                     ; 23602
script_2360A:
* script de 12 bytes por passo, 2 passos
    dc.w    2
    dc.b    $06,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$02,$FC     ; dur 6 dx 0 dy 0 quadro 764
    dc.b    $0C,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$02,$FB     ; dur 12 dx 0 dy 0 quadro 763
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 23624
script_2362E:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $04,$01,$00,$08,$00,$04,$EE,$02,$CA,$FC,$02,$BC     ; dur 4 dx 8 dy 4 quadro 700
    dc.b    $04,$01,$00,$07,$00,$03,$EF,$03,$CB,$FD,$02,$BD     ; dur 4 dx 7 dy 3 quadro 701
    dc.b    $04,$01,$00,$08,$00,$06,$EE,$02,$C8,$FA,$02,$BE     ; dur 4 dx 8 dy 6 quadro 702
    dc.b    $04,$01,$00,$07,$00,$05,$EF,$03,$C9,$FB,$02,$BF     ; dur 4 dx 7 dy 5 quadro 703
    dc.b    $04,$01,$00,$08,$00,$04,$EE,$02,$CA,$FC,$02,$C0     ; dur 4 dx 8 dy 4 quadro 704
    dc.b    $04,$01,$00,$08,$00,$05,$EE,$02,$C9,$FB,$02,$C1     ; dur 4 dx 8 dy 5 quadro 705
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 23678
script_23682:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $04,$01,$00,$08,$00,$05,$EE,$02,$C9,$FB,$02,$C1     ; dur 4 dx 8 dy 5 quadro 705
    dc.b    $04,$01,$00,$08,$00,$04,$EE,$02,$CA,$FC,$02,$C0     ; dur 4 dx 8 dy 4 quadro 704
    dc.b    $04,$01,$00,$07,$00,$05,$EF,$03,$C9,$FB,$02,$BF     ; dur 4 dx 7 dy 5 quadro 703
    dc.b    $04,$01,$00,$08,$00,$06,$EE,$02,$C8,$FA,$02,$BE     ; dur 4 dx 8 dy 6 quadro 702
    dc.b    $04,$01,$00,$07,$00,$03,$EF,$03,$CB,$FD,$02,$BD     ; dur 4 dx 7 dy 3 quadro 701
    dc.b    $04,$01,$00,$08,$00,$04,$EE,$02,$CA,$FC,$02,$BC     ; dur 4 dx 8 dy 4 quadro 700
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 236CC
script_236D6:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $04,$01,$FF,$FB,$00,$00,$FB,$0F,$CE,$00,$02,$C2     ; dur 4 dx -5 dy 0 quadro 706
    dc.b    $04,$01,$FF,$FB,$00,$04,$FB,$0F,$CA,$FC,$02,$C3     ; dur 4 dx -5 dy 4 quadro 707
    dc.b    $04,$01,$FF,$FD,$00,$03,$F9,$0D,$CB,$FD,$02,$C4     ; dur 4 dx -3 dy 3 quadro 708
    dc.b    $04,$01,$FF,$FC,$00,$02,$FA,$0E,$CC,$FE,$02,$C5     ; dur 4 dx -4 dy 2 quadro 709
    dc.b    $04,$01,$FF,$FB,$00,$03,$FB,$0F,$CB,$FD,$02,$C6     ; dur 4 dx -5 dy 3 quadro 710
    dc.b    $04,$01,$FF,$FB,$00,$05,$FB,$0F,$C9,$FB,$02,$C7     ; dur 4 dx -5 dy 5 quadro 711
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 23720
script_2372A:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $04,$01,$FF,$FB,$00,$05,$FB,$0F,$C9,$FB,$02,$C7     ; dur 4 dx -5 dy 5 quadro 711
    dc.b    $04,$01,$FF,$FB,$00,$03,$FB,$0F,$CB,$FD,$02,$C6     ; dur 4 dx -5 dy 3 quadro 710
    dc.b    $04,$01,$FF,$FC,$00,$02,$FA,$0E,$CC,$FE,$02,$C5     ; dur 4 dx -4 dy 2 quadro 709
    dc.b    $04,$01,$FF,$FD,$00,$03,$F9,$0D,$CB,$FD,$02,$C4     ; dur 4 dx -3 dy 3 quadro 708
    dc.b    $04,$01,$FF,$FB,$00,$04,$FB,$0F,$CA,$FC,$02,$C3     ; dur 4 dx -5 dy 4 quadro 707
    dc.b    $04,$01,$FF,$FB,$00,$00,$FB,$0F,$CE,$00,$02,$C2     ; dur 4 dx -5 dy 0 quadro 706
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 23774
script_2377E:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $06,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$02,$C8     ; dur 6 dx 0 dy 0 quadro 712
    dc.b    $06,$01,$00,$01,$00,$00,$F5,$09,$CE,$00,$02,$C9     ; dur 6 dx 1 dy 0 quadro 713
    dc.b    $06,$01,$00,$06,$00,$00,$F0,$04,$CE,$00,$02,$CA     ; dur 6 dx 6 dy 0 quadro 714
    dc.b    $06,$01,$00,$01,$00,$00,$F5,$09,$CE,$00,$02,$CB     ; dur 6 dx 1 dy 0 quadro 715
    dc.b    $06,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$02,$CC     ; dur 6 dx 0 dy 0 quadro 716
    dc.b    $06,$01,$00,$05,$00,$00,$F1,$05,$CE,$00,$02,$CD     ; dur 6 dx 5 dy 0 quadro 717
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 237C8
script_237D2:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $04,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$02,$C8     ; dur 4 dx 0 dy 0 quadro 712
    dc.b    $04,$01,$00,$01,$00,$00,$F5,$09,$CE,$00,$02,$C9     ; dur 4 dx 1 dy 0 quadro 713
    dc.b    $04,$01,$00,$06,$00,$00,$F0,$04,$CE,$00,$02,$CA     ; dur 4 dx 6 dy 0 quadro 714
    dc.b    $04,$01,$00,$01,$00,$00,$F5,$09,$CE,$00,$02,$CB     ; dur 4 dx 1 dy 0 quadro 715
    dc.b    $04,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$02,$CC     ; dur 4 dx 0 dy 0 quadro 716
    dc.b    $04,$01,$00,$05,$00,$00,$F1,$05,$CE,$00,$02,$CD     ; dur 4 dx 5 dy 0 quadro 717
    dc.w    $FFFF,$0104,$0005,$0032,$C4E0               ; 2381C
script_23826:
* script de 12 bytes por passo, 8 passos
    dc.w    8
    dc.b    $0A,$01,$FF,$FC,$00,$01,$FA,$0E,$CD,$FF,$02,$D3     ; dur 10 dx -4 dy 1 quadro 723
    dc.b    $04,$01,$FF,$F8,$00,$00,$FE,$12,$CE,$00,$02,$CE     ; dur 4 dx -8 dy 0 quadro 718
    dc.b    $06,$01,$FF,$F6,$00,$00,$00,$14,$CE,$00,$02,$CF     ; dur 6 dx -10 dy 0 quadro 719
    dc.b    $04,$01,$FF,$F6,$00,$00,$00,$14,$CE,$00,$02,$D0     ; dur 4 dx -10 dy 0 quadro 720
    dc.b    $04,$01,$00,$10,$00,$00,$E6,$FA,$CE,$00,$02,$D1     ; dur 4 dx 16 dy 0 quadro 721
    dc.b    $01,$01,$FF,$FE,$00,$01,$F8,$0C,$CD,$FF,$02,$D2     ; dur 1 dx -2 dy 1 quadro 722
    dc.b    $03,$01,$FF,$FE,$00,$01,$F8,$0C,$CD,$FF,$02,$D2     ; dur 3 dx -2 dy 1 quadro 722
    dc.b    $04,$01,$FF,$FC,$00,$01,$FA,$0E,$CD,$FF,$02,$D3     ; dur 4 dx -4 dy 1 quadro 723
    dc.w    $8000,$0000,$8000,$0000,$8000,$0000,$8000,$0000; 23888
    dc.w    $82FD,$FDCF,$82FE,$1600,$82FE,$1600,$8000,$0000; 23898
    dc.w    $0504,$0002,$0032,$C4D8                     ; 238A8
script_238B0:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $0A,$01,$FF,$F6,$00,$00,$00,$14,$CE,$00,$02,$D7     ; dur 10 dx -10 dy 0 quadro 727
    dc.b    $08,$01,$FF,$F8,$00,$00,$FE,$12,$CE,$00,$02,$D4     ; dur 8 dx -8 dy 0 quadro 724
    dc.b    $01,$01,$00,$07,$00,$00,$EF,$03,$CE,$00,$02,$D5     ; dur 1 dx 7 dy 0 quadro 725
    dc.b    $03,$01,$00,$07,$00,$00,$EF,$03,$CE,$00,$02,$D5     ; dur 3 dx 7 dy 0 quadro 725
    dc.b    $04,$01,$FF,$FE,$00,$00,$F8,$0C,$CE,$00,$02,$D6     ; dur 4 dx -2 dy 0 quadro 726
    dc.b    $04,$01,$FF,$F6,$00,$00,$00,$14,$CE,$00,$02,$D7     ; dur 4 dx -10 dy 0 quadro 727
    dc.w    $8000,$0000,$8000,$0000,$82FF,$0BE4,$82FF,$0BE4; 238FA
    dc.w    $8300,$1DC7,$8301,$00D1                     ; 2390A
loc_23912:
    dc.w    $0504,$0000,$0020,$D0F0                     ; 23912
script_2391A:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $08,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$02,$F3     ; dur 8 dx 0 dy 0 quadro 755
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 23928
script_23932:
* script de 12 bytes por passo, 5 passos
    dc.w    5
    dc.b    $08,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$02,$E3     ; dur 8 dx 0 dy 0 quadro 739
    dc.b    $04,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$02,$E3     ; dur 4 dx 0 dy 0 quadro 739
    dc.b    $3C,$01,$00,$04,$00,$00,$F2,$06,$CE,$00,$02,$E4     ; dur 60 dx 4 dy 0 quadro 740
    dc.b    $3C,$01,$00,$04,$00,$00,$F2,$06,$CE,$00,$02,$E5     ; dur 60 dx 4 dy 0 quadro 741
    dc.b    $08,$01,$00,$06,$00,$00,$F0,$04,$CE,$00,$02,$E6     ; dur 8 dx 6 dy 0 quadro 742
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 23970
script_2397A:
* script de 12 bytes por passo, 2 passos
    dc.w    2
    dc.b    $3C,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$02,$F1     ; dur 60 dx 0 dy 0 quadro 753
    dc.b    $10,$01,$FF,$FE,$00,$00,$F8,$0C,$CE,$00,$02,$F2     ; dur 16 dx -2 dy 0 quadro 754
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 23994
script_2399E:
* script de 12 bytes por passo, 3 passos
    dc.w    3
    dc.b    $3C,$01,$00,$04,$00,$00,$F2,$06,$D8,$00,$02,$FA     ; dur 60 dx 4 dy 0 quadro 762
    dc.b    $10,$01,$FF,$FE,$00,$00,$F8,$0C,$CE,$00,$02,$F2     ; dur 16 dx -2 dy 0 quadro 754
    dc.b    $06,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$02,$F1     ; dur 6 dx 0 dy 0 quadro 753
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 239C4
script_239CE:
* script de 12 bytes por passo, 2 passos
    dc.w    2
    dc.b    $3C,$01,$00,$04,$00,$00,$F2,$06,$D8,$00,$02,$FA     ; dur 60 dx 4 dy 0 quadro 762
    dc.b    $10,$01,$00,$06,$00,$00,$F0,$04,$CE,$00,$02,$F9     ; dur 16 dx 6 dy 0 quadro 761
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 239E8
script_239F2:
* script de 12 bytes por passo, 5 passos
    dc.w    5
    dc.b    $0C,$01,$00,$08,$00,$08,$EE,$02,$D0,$F8,$02,$F6     ; dur 12 dx 8 dy 8 quadro 758
    dc.b    $08,$01,$FF,$FE,$00,$00,$F8,$0C,$CE,$00,$02,$F2     ; dur 8 dx -2 dy 0 quadro 754
    dc.b    $10,$01,$00,$00,$00,$00,$F6,$0A,$D8,$00,$02,$F4     ; dur 16 dx 0 dy 0 quadro 756
    dc.b    $FF,$01,$00,$08,$00,$00,$EE,$02,$D8,$00,$02,$F5     ; dur 255 dx 8 dy 0 quadro 757
    dc.b    $FF,$01,$00,$08,$00,$00,$EE,$02,$D8,$00,$02,$F5     ; dur 255 dx 8 dy 0 quadro 757
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 23A30
script_23A3A:
* script de 12 bytes por passo, 7 passos
    dc.w    7
    dc.b    $0C,$01,$FF,$E8,$00,$00,$18,$18,$00,$00,$02,$F9     ; dur 12 dx -24 dy 0 quadro 761
    dc.b    $0C,$00,$FF,$FC,$FF,$FE,$04,$04,$02,$02,$02,$ED     ; dur 12 dx -4 dy -2 quadro 749
    dc.b    $18,$00,$00,$04,$FF,$F0,$FC,$FC,$10,$10,$02,$EE     ; dur 24 dx 4 dy -16 quadro 750
    dc.b    $08,$00,$FF,$F0,$FF,$E8,$10,$10,$18,$18,$02,$EF     ; dur 8 dx -16 dy -24 quadro 751
    dc.b    $01,$00,$FF,$D0,$FF,$D0,$30,$30,$30,$30,$02,$F0     ; dur 1 dx -48 dy -48 quadro 752
    dc.b    $FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$02,$F0     ; dur 255 dx 0 dy 0 quadro 752
    dc.b    $FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$02,$F0     ; dur 255 dx 0 dy 0 quadro 752
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 23A90
script_23A9A:
* script de 12 bytes por passo, 3 passos
    dc.w    3
    dc.b    $08,$01,$00,$00,$00,$00,$F6,$0A,$D8,$00,$02,$F8     ; dur 8 dx 0 dy 0 quadro 760
    dc.b    $3C,$01,$00,$08,$00,$08,$EE,$02,$D0,$F8,$02,$F6     ; dur 60 dx 8 dy 8 quadro 758
    dc.b    $08,$01,$00,$00,$00,$04,$F6,$0A,$D4,$FC,$02,$F7     ; dur 8 dx 0 dy 4 quadro 759
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 23AC0
script_23ACA:
* script de 12 bytes por passo, 2 passos
    dc.w    2
    dc.b    $01,$01,$00,$08,$00,$08,$EE,$02,$D0,$F8,$02,$F6     ; dur 1 dx 8 dy 8 quadro 758
    dc.b    $01,$01,$00,$08,$00,$08,$EE,$02,$D0,$F8,$02,$F6     ; dur 1 dx 8 dy 8 quadro 758
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 23AE4
script_23AEE:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $3C,$01,$00,$08,$00,$08,$EE,$02,$D0,$F8,$02,$F6     ; dur 60 dx 8 dy 8 quadro 758
    dc.w    $FFFF,$4E71,$4E71                           ; 23AFC
