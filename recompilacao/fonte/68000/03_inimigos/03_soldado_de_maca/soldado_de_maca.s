* Golden Axe (Sega System 16B): Soldado de maca, todas as cores
* $1C846 a $21853

cria_objeto_1C846:
    move.b  #$8,$70(a6)                                 ; 1C846 energia
    move.b  #$79,$b(a6)                                 ; 1C84C paleta
    bsr.b   sub_1C88A                                   ; 1C852
    move.b  #$20,$3f(a6)                                ; 1C854 variante
    jsr     sub_0C174.l                                 ; 1C85A
    moveq   #$7e,d0                                     ; 1C860
    jmp     cria_arma.l                                 ; 1C862

cria_objeto_1C868:
    move.b  #$10,$70(a6)                                ; 1C868 energia
    move.b  #$78,$b(a6)                                 ; 1C86E paleta
    bsr.b   sub_1C88A                                   ; 1C874
    move.b  #$21,$3f(a6)                                ; 1C876 variante
    jsr     sub_0C174.l                                 ; 1C87C
    moveq   #$7e,d0                                     ; 1C882
    jmp     cria_arma.l                                 ; 1C884

sub_1C88A:
    lea.l   soldado_de_maca_1(pc),a0                    ; 1C88A soldado_de_maca_1
    move.l  a0,$2(a6)                                   ; 1C88E manipulador
    lea.l   script_1D522(pc),a0                         ; 1C892 script_1D522
    move.l  a0,$28(a6)                                  ; 1C896 script
    move.w  #$f808,$52(a6)                              ; 1C89A
    move.b  #$1,$24(a6)                                 ; 1C8A0 duracao_do_passo
    move.b  #$ff,$71(a6)                                ; 1C8A6
    move.b  #$13,$73(a6)                                ; 1C8AC golpes_que_da
    move.b  #$7f,$72(a6)                                ; 1C8B2 golpes_que_recebe
    jmp     aloca_paleta.l                              ; 1C8B8

* Manipulador de objeto.
soldado_de_maca_1:
    tst.b   $ec9f.w                                     ; 1C8BE magia_em_curso
    beq.b   loc_1C8E0                                   ; 1C8C2
    cmpi.b  #$e,$22(a6)                                 ; 1C8C4 estado
    beq.b   loc_1C8DA                                   ; 1C8CA
    cmpi.b  #$f,$22(a6)                                 ; 1C8CC estado
    beq.b   loc_1C8DA                                   ; 1C8D2
    jmp     sub_0A8A0.l                                 ; 1C8D4
loc_1C8DA:
    jmp     desenha_base_centro.l                       ; 1C8DA
loc_1C8E0:
    tst.b   $64(a6)                                     ; 1C8E0 espera
    beq.b   loc_1C902                                   ; 1C8E4
    subq.b  #$1,$64(a6)                                 ; 1C8E6 espera
    move.b  $58(a6),d0                                  ; 1C8EA colisao
    andi.b  #$c0,d0                                     ; 1C8EE
    bne.b   loc_1C902                                   ; 1C8F2
    cmpi.b  #$8,$64(a6)                                 ; 1C8F4 espera
    bcs.b   loc_1C902                                   ; 1C8FA
    move.b  #$7,$64(a6)                                 ; 1C8FC espera
loc_1C902:
    jsr     restaura_posicao.l                          ; 1C902 Volta a posicao base antes do deslocamento do script.
    jsr     ia_sorteia_temperamento.l                   ; 1C908 A cada 128 quadros troca +$3D.
    bclr.b  #$7,$d(a6)                                  ; 1C90E
    tst.b   $79(a6)                                     ; 1C914 golpe_recebido
    beq.b   loc_1C930                                   ; 1C918
    lea.l   tabela_de_reacoes_maca_1(pc),a0             ; 1C91A tabela_de_reacoes_maca_1
    moveq   #$0,d0                                      ; 1C91E
    move.b  $79(a6),d0                                  ; 1C920 golpe_recebido
    subq.w  #$1,d0                                      ; 1C924
    add.w   d0,d0                                       ; 1C926
    add.w   d0,d0                                       ; 1C928
    movea.l (a0,d0.w),a0                                ; 1C92A
    jsr     (a0)                                        ; 1C92E
loc_1C930:
    btst.b  #$3,$0.w(a6)                                ; 1C930 flags
    bne.b   loc_1C964                                   ; 1C936
    cmpi.b  #$e,$22(a6)                                 ; 1C938 estado
    beq.b   loc_1C964                                   ; 1C93E
    cmpi.b  #$f,$22(a6)                                 ; 1C940 estado
    beq.b   loc_1C964                                   ; 1C946
    cmpi.w  #$1500,$54(a6)                              ; 1C948 altura_do_chao
    bcs.b   loc_1C964                                   ; 1C94E
    cmpi.w  #$1400,$18(a6)                              ; 1C950 y
    bcs.b   loc_1C964                                   ; 1C956
    moveq   #$2,d1                                      ; 1C958
    jsr     ia_perde_registro.l                         ; 1C95A Libera o registro e conta a derrota.
    bsr.w   sub_1D2AE                                   ; 1C960
loc_1C964:
    moveq   #$0,d6                                      ; 1C964
    moveq   #$0,d7                                      ; 1C966
    movea.w $38(a6),a4                                  ; 1C968 registro_de_ia
    lea.l   tabela_de_estados_maca_1(pc),a0             ; 1C96C tabela_de_estados_maca_1
    moveq   #$0,d0                                      ; 1C970
    move.b  $22(a6),d0                                  ; 1C972 estado
    add.w   d0,d0                                       ; 1C976
    add.w   d0,d0                                       ; 1C978
    movea.l (a0,d0.w),a0                                ; 1C97A
    jmp     (a0)                                        ; 1C97E
loc_1C980:
    move.b  #$0,$22(a6)                                 ; 1C980 estado
    lea.l   script_1D522(pc),a0                         ; 1C986 script_1D522
    move.l  a0,$28(a6)                                  ; 1C98A script
    andi.b  #$1,$23(a6)                                 ; 1C98E passo_do_script
    move.b  #$1,$24(a6)                                 ; 1C994 duracao_do_passo
    moveq   #$0,d0                                      ; 1C99A
    move.w  d0,$40(a6)                                  ; 1C99C vel_x
    move.w  d0,$44(a6)                                  ; 1C9A0 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 1C9A4 vel_z
    move.w  d0,$4a(a6)                                  ; 1C9A8 alvo_vel_z

maca_1_estado_00_parado:
    tst.w   $74(a6)                                     ; 1C9AC parametro_de_aparicao
    beq.b   loc_1C9D8                                   ; 1C9B0
    cmpi.w  #$1000,$74(a6)                              ; 1C9B2 parametro_de_aparicao
    bcs.b   loc_1C9CC                                   ; 1C9B8
    move.w  $74(a6),d0                                  ; 1C9BA parametro_de_aparicao
    andi.w  #$f,d0                                      ; 1C9BE
    cmp.w   $ed5a.w,d0                                  ; 1C9C2 inimigos_vivos
    bcc.b   loc_1C9D4                                   ; 1C9C6
    bra.w   loc_1D392                                   ; 1C9C8
loc_1C9CC:
    subq.w  #$1,$74(a6)                                 ; 1C9CC parametro_de_aparicao
    bra.w   loc_1D392                                   ; 1C9D0
loc_1C9D4:
    clr.w   $74(a6)                                     ; 1C9D4 parametro_de_aparicao
loc_1C9D8:
    bsr.w   maca_1_estado_26_sem_uso                    ; 1C9D8
    tst.w   d3                                          ; 1C9DC
    bpl.w   loc_1CFB2                                   ; 1C9DE
    tst.b   $1(a4)                                      ; 1C9E2
    bne.w   loc_1C9F4                                   ; 1C9E6
    jsr     ia_montaria_livre.l                         ; 1C9EA Procura montaria sem dono mais proxima que o jogador.
    bcc.w   loc_1D392                                   ; 1C9F0
loc_1C9F4:
    move.b  #$1,$22(a6)                                 ; 1C9F4 estado
    clr.b   $23(a6)                                     ; 1C9FA passo_do_script
    move.b  #$1,$24(a6)                                 ; 1C9FE duracao_do_passo
    moveq   #$20,d0                                     ; 1CA04
    move.w  d0,$42(a6)                                  ; 1CA06 acel_x
    move.w  d0,$48(a6)                                  ; 1CA0A acel_z

maca_1_estado_01_perseguindo:
    bsr.w   maca_1_estado_26_sem_uso                    ; 1CA0E
    tst.w   d3                                          ; 1CA12
    bpl.w   loc_1CFB2                                   ; 1CA14
    tst.b   $1(a4)                                      ; 1CA18
    bne.b   loc_1CA84                                   ; 1CA1C
    jsr     ia_montaria_livre.l                         ; 1CA1E Procura montaria sem dono mais proxima que o jogador.
    bcc.w   loc_1C980                                   ; 1CA24
    movea.l a3,a5                                       ; 1CA28
    moveq   #$0,d7                                      ; 1CA2A
    move.w  $2c(a5),d0                                  ; 1CA2C
    addq.w  #$4,d0                                      ; 1CA30
    sub.w   $2c(a6),d0                                  ; 1CA32 x_base
    bcs.w   loc_1CB52                                   ; 1CA36
    cmpi.w  #$8,d0                                      ; 1CA3A
    bcc.w   loc_1CB52                                   ; 1CA3E
    move.w  $30(a5),d0                                  ; 1CA42
    addq.w  #$2,d0                                      ; 1CA46
    sub.w   $30(a6),d0                                  ; 1CA48 z_base
    bcs.w   loc_1CB52                                   ; 1CA4C
    cmpi.w  #$4,d0                                      ; 1CA50
    bcc.w   loc_1CB52                                   ; 1CA54
    bset.b  #$2,$0.w(a5)                                ; 1CA58
    move.b  $70(a6),$f0(a5)                             ; 1CA5E energia
    move.b  $3f(a6),$bf(a5)                             ; 1CA64 variante
    move.b  $b(a6),$8b(a5)                              ; 1CA6A paleta
    clr.b   $7b(a6)                                     ; 1CA70 vulnerabilidade
    clr.w   $0.w(a6)                                    ; 1CA74 flags
    jsr     libera_paleta.l                             ; 1CA78 Libera a linha de paleta do objeto.
    jmp     oculta_sprite.l                             ; 1CA7E
loc_1CA84:
    cmpi.b  #$1,$24(a6)                                 ; 1CA84 duracao_do_passo
    bne.w   loc_1D392                                   ; 1CA8A
    move.b  $8(a6),d0                                   ; 1CA8E numero_do_slot
    lea.l   $c000.w,a5                                  ; 1CA92 objetos
    move.w  #$ffd8,d7                                   ; 1CA96
    cmp.b   $ed5c.w,d0                                  ; 1CA9A vaga_p1_esquerda
    beq.w   loc_1CB52                                   ; 1CA9E
    move.w  #$28,d7                                     ; 1CAA2
    cmp.b   $ed5d.w,d0                                  ; 1CAA6 vaga_p1_direita
    beq.w   loc_1CB52                                   ; 1CAAA
    lea.l   $c200.w,a5                                  ; 1CAAE objeto_jogador2
    move.w  #$ffd8,d7                                   ; 1CAB2
    cmp.b   $ed5e.w,d0                                  ; 1CAB6 vaga_p2_esquerda
    beq.w   loc_1CB52                                   ; 1CABA
    move.w  #$28,d7                                     ; 1CABE
    cmp.b   $ed5f.w,d0                                  ; 1CAC2 vaga_p2_direita
    beq.w   loc_1CB52                                   ; 1CAC6
    moveq   #$0,d7                                      ; 1CACA
    move.w  #$2,d0                                      ; 1CACC
    move.w  #$6,d3                                      ; 1CAD0
    lea.l   $ed5c.w,a0                                  ; 1CAD4 vaga_p1_esquerda
    lea.l   $c200.w,a3                                  ; 1CAD8 objeto_jogador2
    lea.l   $c000.w,a5                                  ; 1CADC objetos
    cmpi.b  #$2,$1(a4)                                  ; 1CAE0
    beq.b   loc_1CAFC                                   ; 1CAE6
    move.w  #$6,d0                                      ; 1CAE8
    move.w  #$2,d3                                      ; 1CAEC
    lea.l   $ed5e.w,a0                                  ; 1CAF0 vaga_p2_esquerda
    lea.l   $c000.w,a3                                  ; 1CAF4 objetos
    lea.l   $c200.w,a5                                  ; 1CAF8 objeto_jogador2
loc_1CAFC:
    tst.w   (a4,d0.w)                                   ; 1CAFC
    bmi.b   loc_1CB0A                                   ; 1CB00
    tst.b   (a0)+                                       ; 1CB02
    beq.b   loc_1CB52                                   ; 1CB04
    tst.b   (a0)+                                       ; 1CB06
    beq.b   loc_1CB52                                   ; 1CB08
loc_1CB0A:
    movea.l a3,a5                                       ; 1CB0A
    move.w  $2c(a5),d1                                  ; 1CB0C
    sub.w   $2c(a6),d1                                  ; 1CB10 x_base
    move.w  $30(a5),d2                                  ; 1CB14
    sub.w   $30(a6),d2                                  ; 1CB18 z_base
    move.l  (a4,d3.w),d0                                ; 1CB1C
    lea.l   loc_1D43A(pc),a1                            ; 1CB20
    moveq   #$0,d3                                      ; 1CB24
    move.b  $3d(a6),d3                                  ; 1CB26 temperamento
    add.w   d3,d3                                       ; 1CB2A
    add.b   $8(a6),d3                                   ; 1CB2C numero_do_slot
    andi.w  #$e,d3                                      ; 1CB30
    move.w  (a1,d3.w),d3                                ; 1CB34
    sub.l   d0,d3                                       ; 1CB38
    bcs.b   loc_1CBB0                                   ; 1CB3A
    neg.w   d1                                          ; 1CB3C
    neg.w   d2                                          ; 1CB3E
    cmpi.w  #$200,d3                                    ; 1CB40
    bcc.b   loc_1CBB0                                   ; 1CB44
    clr.w   $44(a6)                                     ; 1CB46 alvo_vel_x
    clr.w   $4a(a6)                                     ; 1CB4A alvo_vel_z
    bra.w   loc_1CC6C                                   ; 1CB4E
loc_1CB52:
    move.w  $2c(a5),d1                                  ; 1CB52
    add.w   d7,d1                                       ; 1CB56
    sub.w   $2c(a6),d1                                  ; 1CB58 x_base
    move.w  $30(a5),d2                                  ; 1CB5C
    tst.w   d7                                          ; 1CB60
    bne.b   loc_1CB6A                                   ; 1CB62
    bset.b  #$7,$d(a6)                                  ; 1CB64
loc_1CB6A:
    sub.w   $30(a6),d2                                  ; 1CB6A z_base
    move.w  d2,d3                                       ; 1CB6E
    bpl.b   loc_1CB74                                   ; 1CB70
    neg.w   d3                                          ; 1CB72
loc_1CB74:
    cmpi.w  #$3,d3                                      ; 1CB74
    bcc.b   loc_1CBB0                                   ; 1CB78
    tst.w   d7                                          ; 1CB7A
    beq.b   loc_1CBB0                                   ; 1CB7C
    bpl.b   loc_1CB86                                   ; 1CB7E
    move.w  d1,d3                                       ; 1CB80
    bmi.b   loc_1CBB0                                   ; 1CB82
    bra.b   loc_1CB8C                                   ; 1CB84
loc_1CB86:
    move.w  d1,d3                                       ; 1CB86
    bpl.b   loc_1CBB0                                   ; 1CB88
    neg.w   d3                                          ; 1CB8A
loc_1CB8C:
    cmpi.w  #$60,d3                                     ; 1CB8C
    bcs.b   loc_1CBB0                                   ; 1CB90
    tst.b   $64(a6)                                     ; 1CB92 espera
    bne.b   loc_1CBB0                                   ; 1CB96
    move.w  $ed32.w,d4                                  ; 1CB98 camera_x
    addi.w  #$a0,d4                                     ; 1CB9C
    sub.w   $2c(a6),d4                                  ; 1CBA0 x_base
    bpl.b   loc_1CBA8                                   ; 1CBA4
    neg.w   d4                                          ; 1CBA6
loc_1CBA8:
    cmpi.w  #$80,d4                                     ; 1CBA8
    bcs.w   loc_1CD48                                   ; 1CBAC
loc_1CBB0:
    moveq   #$0,d6                                      ; 1CBB0
    tst.w   d7                                          ; 1CBB2
    bmi.b   loc_1CBBC                                   ; 1CBB4
    bne.b   loc_1CBC8                                   ; 1CBB6
    tst.w   d1                                          ; 1CBB8
    bpl.b   loc_1CBC8                                   ; 1CBBA
loc_1CBBC:
    bsr.b   sub_1CBDA                                   ; 1CBBC
    tst.w   d0                                          ; 1CBBE
    bmi.w   loc_1CD32                                   ; 1CBC0
    bra.w   loc_1CC6C                                   ; 1CBC4
loc_1CBC8:
    neg.w   d1                                          ; 1CBC8
    bsr.b   sub_1CBDA                                   ; 1CBCA
    tst.w   d0                                          ; 1CBCC
    bmi.w   loc_1CD32                                   ; 1CBCE
    neg.w   $44(a6)                                     ; 1CBD2 alvo_vel_x
    bra.w   loc_1CC6C                                   ; 1CBD6

sub_1CBDA:
    tst.w   d1                                          ; 1CBDA
    bpl.b   sub_1CC24                                   ; 1CBDC
    tst.b   $64(a6)                                     ; 1CBDE espera
    beq.b   loc_1CBEE                                   ; 1CBE2
    bsr.w   sub_1CC24                                   ; 1CBE4
    neg.w   $44(a6)                                     ; 1CBE8 alvo_vel_x
    rts                                                 ; 1CBEC
loc_1CBEE:
    neg.w   d1                                          ; 1CBEE
    cmpi.w  #$10,d1                                     ; 1CBF0
    bcc.b   loc_1CC04                                   ; 1CBF4
    tst.w   d7                                          ; 1CBF6
    beq.b   loc_1CC04                                   ; 1CBF8
    tst.w   d2                                          ; 1CBFA
    beq.b   sub_1CC24                                   ; 1CBFC
    bset.b  #$1,d6                                      ; 1CBFE
    bra.b   loc_1CC28                                   ; 1CC02
loc_1CC04:
    bset.b  #$1,d6                                      ; 1CC04
    move.w  d2,d3                                       ; 1CC08
    bpl.b   loc_1CC0E                                   ; 1CC0A
    neg.w   d3                                          ; 1CC0C
loc_1CC0E:
    tst.b   d7                                          ; 1CC0E
    beq.b   loc_1CC28                                   ; 1CC10
    cmpi.w  #$10,d3                                     ; 1CC12
    bcs.b   loc_1CC20                                   ; 1CC16
    cmpi.w  #$80,d1                                     ; 1CC18
    bcc.b   loc_1CC68                                   ; 1CC1C
    bra.b   loc_1CC38                                   ; 1CC1E
loc_1CC20:
    neg.w   d2                                          ; 1CC20
    bra.b   loc_1CC2C                                   ; 1CC22

sub_1CC24:
    bset.b  #$0,d6                                      ; 1CC24
loc_1CC28:
    tst.w   d2                                          ; 1CC28
    beq.b   loc_1CC38                                   ; 1CC2A
loc_1CC2C:
    bpl.b   loc_1CC34                                   ; 1CC2C
    bset.b  #$2,d6                                      ; 1CC2E
    bra.b   loc_1CC38                                   ; 1CC32
loc_1CC34:
    bset.b  #$3,d6                                      ; 1CC34
loc_1CC38:
    lea.l   loc_198A4.l,a0                              ; 1CC38
    andi.w  #$f,d6                                      ; 1CC3E
    add.w   d6,d6                                       ; 1CC42
    add.w   d6,d6                                       ; 1CC44
    adda.w  d6,a0                                       ; 1CC46
    move.w  (a0)+,d0                                    ; 1CC48
    move.w  (a0)+,d6                                    ; 1CC4A
    btst.b  #$3,$0.w(a6)                                ; 1CC4C flags
    bne.b   loc_1CC5C                                   ; 1CC52
    add.w   d0,d0                                       ; 1CC54
    add.w   d0,d0                                       ; 1CC56
    add.w   d6,d6                                       ; 1CC58
    add.w   d6,d6                                       ; 1CC5A
loc_1CC5C:
    move.w  d0,$44(a6)                                  ; 1CC5C alvo_vel_x
    move.w  d6,$4a(a6)                                  ; 1CC60 alvo_vel_z
    moveq   #$0,d0                                      ; 1CC64
    rts                                                 ; 1CC66
loc_1CC68:
    moveq   #-$1,d0                                     ; 1CC68
    rts                                                 ; 1CC6A
loc_1CC6C:
    move.b  $58(a6),d0                                  ; 1CC6C colisao
    andi.w  #$c0,d0                                     ; 1CC70
    beq.b   loc_1CC90                                   ; 1CC74
    move.w  $40(a6),d1                                  ; 1CC76 vel_x
    btst.b  #$6,d0                                      ; 1CC7A
    bne.b   loc_1CC82                                   ; 1CC7E
    neg.w   d1                                          ; 1CC80
loc_1CC82:
    tst.w   d1                                          ; 1CC82
    bmi.b   loc_1CC90                                   ; 1CC84
    cmpi.w  #$41,$66(a6)                                ; 1CC86 altura_do_degrau
    bcs.w   loc_1CE56                                   ; 1CC8C
loc_1CC90:
    moveq   #$0,d1                                      ; 1CC90
    move.w  $2c(a5),d0                                  ; 1CC92
    sub.w   $2c(a6),d0                                  ; 1CC96 x_base
    beq.b   loc_1CCBE                                   ; 1CC9A
    tst.w   d0                                          ; 1CC9C
    bpl.b   loc_1CCB0                                   ; 1CC9E
    bset.b  #$7,$c(a6)                                  ; 1CCA0 direcao(b7)/costas(b4)
    tst.w   $44(a6)                                     ; 1CCA6 alvo_vel_x
    bmi.b   loc_1CCBE                                   ; 1CCAA
    moveq   #$1,d1                                      ; 1CCAC
    bra.b   loc_1CCBE                                   ; 1CCAE
loc_1CCB0:
    bclr.b  #$7,$c(a6)                                  ; 1CCB0 direcao(b7)/costas(b4)
    tst.w   $44(a6)                                     ; 1CCB6 alvo_vel_x
    bpl.b   loc_1CCBE                                   ; 1CCBA
    moveq   #$1,d1                                      ; 1CCBC
loc_1CCBE:
    bset.b  #$4,$c(a6)                                  ; 1CCBE direcao(b7)/costas(b4)
    move.w  $30(a5),d0                                  ; 1CCC4
    addq.w  #$4,d0                                      ; 1CCC8
    sub.w   $30(a6),d0                                  ; 1CCCA z_base
    bpl.b   loc_1CCD6                                   ; 1CCCE
    bclr.b  #$4,$c(a6)                                  ; 1CCD0 direcao(b7)/costas(b4)
loc_1CCD6:
    btst.b  #$4,$c(a6)                                  ; 1CCD6 direcao(b7)/costas(b4)
    beq.b   loc_1CCF2                                   ; 1CCDC
    lea.l   script_1D546(pc),a0                         ; 1CCDE script_1D546
    tst.w   $4a(a6)                                     ; 1CCE2 alvo_vel_z
    bmi.b   loc_1CCEC                                   ; 1CCE6
    tst.w   d1                                          ; 1CCE8
    beq.b   loc_1CD04                                   ; 1CCEA
loc_1CCEC:
    lea.l   script_1D59A(pc),a0                         ; 1CCEC script_1D59A
    bra.b   loc_1CD04                                   ; 1CCF0
loc_1CCF2:
    lea.l   script_1D5EE(pc),a0                         ; 1CCF2 script_1D5EE
    tst.w   $4a(a6)                                     ; 1CCF6 alvo_vel_z
    bpl.b   loc_1CD00                                   ; 1CCFA
    tst.w   d1                                          ; 1CCFC
    beq.b   loc_1CD04                                   ; 1CCFE
loc_1CD00:
    lea.l   script_1D642(pc),a0                         ; 1CD00 script_1D642
loc_1CD04:
    cmp.b   $25(a6),d1                                  ; 1CD04
    beq.b   loc_1CD12                                   ; 1CD08
    neg.b   $23(a6)                                     ; 1CD0A passo_do_script
    addq.b  #$5,$23(a6)                                 ; 1CD0E passo_do_script
loc_1CD12:
    move.b  d1,$25(a6)                                  ; 1CD12
    move.l  a0,$28(a6)                                  ; 1CD16 script
    tst.w   $44(a6)                                     ; 1CD1A alvo_vel_x
    bne.w   loc_1D392                                   ; 1CD1E
    tst.w   $4a(a6)                                     ; 1CD22 alvo_vel_z
    bne.w   loc_1D392                                   ; 1CD26
    addq.b  #$1,$24(a6)                                 ; 1CD2A duracao_do_passo
    bra.w   loc_1D392                                   ; 1CD2E
loc_1CD32:
    clr.b   $3c(a6)                                     ; 1CD32
    move.w  #$40,d0                                     ; 1CD36
    neg.w   d7                                          ; 1CD3A
    move.w  #$300,$44(a6)                               ; 1CD3C alvo_vel_x
    lea.l   script_1D696(pc),a0                         ; 1CD42 script_1D696
    bra.b   loc_1CD5C                                   ; 1CD46
loc_1CD48:
    move.b  #$1,$3c(a6)                                 ; 1CD48
    move.w  #$ffa0,d0                                   ; 1CD4E
    move.w  #$400,$44(a6)                               ; 1CD52 alvo_vel_x
    lea.l   script_1D6EA(pc),a0                         ; 1CD58 script_1D6EA
loc_1CD5C:
    move.l  a0,$28(a6)                                  ; 1CD5C script
    bclr.b  #$7,$c(a6)                                  ; 1CD60 direcao(b7)/costas(b4)
    move.w  #$80,$42(a6)                                ; 1CD66 acel_x
    tst.w   d7                                          ; 1CD6C
    bmi.b   loc_1CD7C                                   ; 1CD6E
    bset.b  #$7,$c(a6)                                  ; 1CD70 direcao(b7)/costas(b4)
    neg.w   $44(a6)                                     ; 1CD76 alvo_vel_x
    neg.w   d0                                          ; 1CD7A
loc_1CD7C:
    add.w   $2c(a5),d0                                  ; 1CD7C
    move.w  d0,$3a(a6)                                  ; 1CD80
    move.b  #$2,$22(a6)                                 ; 1CD84 estado
    moveq   #$0,d0                                      ; 1CD8A
    move.w  d0,$46(a6)                                  ; 1CD8C vel_z
    move.w  d0,$4a(a6)                                  ; 1CD90 alvo_vel_z
    move.b  d0,$23(a6)                                  ; 1CD94 passo_do_script
    move.b  #$1,$24(a6)                                 ; 1CD98 duracao_do_passo

maca_1_estado_02_investida:
    move.w  $3a(a6),d0                                  ; 1CD9E
    sub.w   $2c(a6),d0                                  ; 1CDA2 x_base
    tst.w   $44(a6)                                     ; 1CDA6 alvo_vel_x
    bmi.b   loc_1CDB2                                   ; 1CDAA
    tst.w   d0                                          ; 1CDAC
    bpl.b   loc_1CDB6                                   ; 1CDAE
    bra.b   loc_1CDD6                                   ; 1CDB0
loc_1CDB2:
    tst.w   d0                                          ; 1CDB2
    bpl.b   loc_1CDD6                                   ; 1CDB4
loc_1CDB6:
    move.b  $58(a6),d0                                  ; 1CDB6 colisao
    andi.w  #$c0,d0                                     ; 1CDBA
    beq.w   loc_1D392                                   ; 1CDBE
    cmpi.w  #$41,$66(a6)                                ; 1CDC2 altura_do_degrau
    bcs.w   loc_1CE56                                   ; 1CDC8
    move.b  #$1e,$64(a6)                                ; 1CDCC espera
    bra.w   loc_1C9F4                                   ; 1CDD2
loc_1CDD6:
    tst.b   $3c(a6)                                     ; 1CDD6
    bne.b   loc_1CDE0                                   ; 1CDDA
    bra.w   loc_1C9F4                                   ; 1CDDC
loc_1CDE0:
    move.b  #$3,$22(a6)                                 ; 1CDE0 estado
    move.w  #$fd00,$4c(a6)                              ; 1CDE6 vel_y
    clr.b   $23(a6)                                     ; 1CDEC passo_do_script
    move.b  #$1,$24(a6)                                 ; 1CDF0 duracao_do_passo
    lea.l   script_1D9A6(pc),a0                         ; 1CDF6 script_1D9A6
    move.l  a0,$28(a6)                                  ; 1CDFA script
    bclr.b  #$4,$58(a6)                                 ; 1CDFE colisao
    clr.b   $25(a6)                                     ; 1CE04

maca_1_estado_03_salto_da_investida:
    btst.b  #$4,$58(a6)                                 ; 1CE08 colisao
    bne.b   loc_1CE38                                   ; 1CE0E
    tst.b   $25(a6)                                     ; 1CE10
    bne.b   loc_1CE30                                   ; 1CE14
    move.b  $58(a6),d0                                  ; 1CE16 colisao
    andi.w  #$c0,d0                                     ; 1CE1A
    bne.b   loc_1CE30                                   ; 1CE1E
    moveq   #$1,d5                                      ; 1CE20
    move.l  a5,-(a7)                                    ; 1CE22
    moveq   #$0,d0                                      ; 1CE24
    movea.l (a7)+,a5                                    ; 1CE26
    tst.b   d0                                          ; 1CE28
    beq.w   loc_1D392                                   ; 1CE2A
    bra.b   loc_1CE38                                   ; 1CE2E
loc_1CE30:
    clr.w   $40(a6)                                     ; 1CE30 vel_x
    clr.w   $44(a6)                                     ; 1CE34 alvo_vel_x
loc_1CE38:
    move.b  #$80,d6                                     ; 1CE38
    moveq   #$0,d7                                      ; 1CE3C
    tst.w   $44(a6)                                     ; 1CE3E alvo_vel_x
    bmi.w   loc_1C9F4                                   ; 1CE42
    move.b  #$40,d6                                     ; 1CE46
    bra.w   loc_1C9F4                                   ; 1CE4A
    move.b  #$5,$22(a6)                                 ; 1CE4E estado
    bra.b   loc_1CE5C                                   ; 1CE54
loc_1CE56:
    move.b  #$4,$22(a6)                                 ; 1CE56 estado
loc_1CE5C:
    lea.l   script_1D9BE(pc),a0                         ; 1CE5C script_1D9BE
    move.l  a0,$28(a6)                                  ; 1CE60 script
    move.b  #$7,$24(a6)                                 ; 1CE64 duracao_do_passo
    moveq   #$0,d0                                      ; 1CE6A
    move.b  d0,$23(a6)                                  ; 1CE6C passo_do_script
    move.w  d0,$40(a6)                                  ; 1CE70 vel_x
    move.w  d0,$42(a6)                                  ; 1CE74 acel_x
    move.w  d0,$44(a6)                                  ; 1CE78 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 1CE7C vel_z
    move.w  d0,$4a(a6)                                  ; 1CE80 alvo_vel_z
    move.w  #$10,$42(a6)                                ; 1CE84 acel_x
    bclr.b  #$4,$58(a6)                                 ; 1CE8A colisao

maca_1_estado_04_salto_de_degrau:
    cmpi.b  #$1,$23(a6)                                 ; 1CE90 passo_do_script
    bcs.w   loc_1D392                                   ; 1CE96
    bne.b   loc_1CEC0                                   ; 1CE9A
    cmpi.b  #$1,$24(a6)                                 ; 1CE9C duracao_do_passo
    bne.w   loc_1D392                                   ; 1CEA2
    move.w  #$fa00,d0                                   ; 1CEA6
    cmpi.b  #$4,$22(a6)                                 ; 1CEAA estado
    beq.b   loc_1CEB6                                   ; 1CEB0
    move.w  #$f800,d0                                   ; 1CEB2
loc_1CEB6:
    move.w  d0,$4c(a6)                                  ; 1CEB6 vel_y
    bclr.b  #$4,$58(a6)                                 ; 1CEBA colisao
loc_1CEC0:
    btst.b  #$4,$58(a6)                                 ; 1CEC0 colisao
    bne.b   loc_1CEF6                                   ; 1CEC6
    move.b  #$ff,$24(a6)                                ; 1CEC8 duracao_do_passo
    move.b  #$2,$23(a6)                                 ; 1CECE passo_do_script
    tst.b   $4c(a6)                                     ; 1CED4 vel_y
    bmi.b   loc_1CEE0                                   ; 1CED8
    move.b  #$3,$23(a6)                                 ; 1CEDA passo_do_script
loc_1CEE0:
    move.w  #$ff00,d1                                   ; 1CEE0
    btst.b  #$7,$c(a6)                                  ; 1CEE4 direcao(b7)/costas(b4)
    bne.b   loc_1CEEE                                   ; 1CEEA
    neg.w   d1                                          ; 1CEEC
loc_1CEEE:
    move.w  d1,$44(a6)                                  ; 1CEEE alvo_vel_x
    bra.w   loc_1D392                                   ; 1CEF2
loc_1CEF6:
    cmpi.b  #$4,$23(a6)                                 ; 1CEF6 passo_do_script
    beq.b   loc_1CF26                                   ; 1CEFC
    move.b  #$4,$22(a6)                                 ; 1CEFE estado
    lea.l   script_1D9BE(pc),a0                         ; 1CF04 script_1D9BE
    move.l  a0,$28(a6)                                  ; 1CF08 script
    move.b  #$4,$23(a6)                                 ; 1CF0C passo_do_script
    move.b  #$7,$24(a6)                                 ; 1CF12 duracao_do_passo
    moveq   #$0,d0                                      ; 1CF18
    move.w  d0,$40(a6)                                  ; 1CF1A vel_x
    move.w  d0,$42(a6)                                  ; 1CF1E acel_x
    move.w  d0,$44(a6)                                  ; 1CF22 alvo_vel_x
loc_1CF26:
    cmpi.b  #$1,$24(a6)                                 ; 1CF26 duracao_do_passo
    beq.w   loc_1C980                                   ; 1CF2C
    bra.w   loc_1D392                                   ; 1CF30
loc_1CF34:
    move.b  #$19,$22(a6)                                ; 1CF34 estado
    lea.l   script_1DA06(pc),a0                         ; 1CF3A script_1DA06
    move.l  a0,$28(a6)                                  ; 1CF3E script
    move.b  #$1,$24(a6)                                 ; 1CF42 duracao_do_passo
    moveq   #$0,d0                                      ; 1CF48
    move.b  d0,$23(a6)                                  ; 1CF4A passo_do_script
    move.w  d0,$40(a6)                                  ; 1CF4E vel_x
    move.w  d0,$42(a6)                                  ; 1CF52 acel_x
    move.w  d0,$44(a6)                                  ; 1CF56 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 1CF5A vel_z
    move.w  d0,$48(a6)                                  ; 1CF5E acel_z
    move.w  d0,$4a(a6)                                  ; 1CF62 alvo_vel_z

maca_1_estado_25_pulo_contra_montado:
    cmpi.b  #$1,$23(a6)                                 ; 1CF66 passo_do_script
    bcs.w   loc_1D392                                   ; 1CF6C
    bne.b   loc_1CF88                                   ; 1CF70
    cmpi.b  #$1,$24(a6)                                 ; 1CF72 duracao_do_passo
    bne.w   loc_1D392                                   ; 1CF78
    move.w  #$fc00,$4c(a6)                              ; 1CF7C vel_y
    bclr.b  #$4,$58(a6)                                 ; 1CF82 colisao
loc_1CF88:
    btst.b  #$4,$58(a6)                                 ; 1CF88 colisao
    bne.w   loc_1C980                                   ; 1CF8E
    bra.w   loc_1D392                                   ; 1CF92

maca_1_estado_26_sem_uso:
    move.w  $ec2a.w,d0                                  ; 1CF96 contador_de_quadros
    andi.w  #$7,d0                                      ; 1CF9A
    cmp.b   $f(a6),d0                                   ; 1CF9E fase_de_decisao
    beq.b   loc_1CFA8                                   ; 1CFA2
    moveq   #-$1,d3                                     ; 1CFA4
    rts                                                 ; 1CFA6
loc_1CFA8:
    lea.l   tabela_de_alcance_dos_golpes_maca_1(pc),a1  ; 1CFA8 tabela_de_alcance_dos_golpes_maca_1
    jmp     ia_escolhe_ataque.l                         ; 1CFAC
loc_1CFB2:
    move.b  $3d(a6),d0                                  ; 1CFB2 temperamento
    andi.b  #$3,d0                                      ; 1CFB6
    bne.b   loc_1CFC4                                   ; 1CFBA
    tst.b   $1(a5)                                      ; 1CFBC
    bne.w   loc_1CF34                                   ; 1CFC0
loc_1CFC4:
    lea.l   tabela_de_golpes_maca_1(pc),a0              ; 1CFC4 tabela_de_golpes_maca_1
    add.w   d3,d3                                       ; 1CFC8
    add.w   d3,d3                                       ; 1CFCA
    movea.l (a0,d3.w),a0                                ; 1CFCC
    jmp     (a0)                                        ; 1CFD0

maca_1_golpe_0:
    cmpi.b  #$11,$22(a6)                                ; 1CFD2 estado
    beq.b   maca_1_golpe_1                              ; 1CFD8
    move.b  #$10,$22(a6)                                ; 1CFDA estado
    lea.l   script_1D73E(pc),a0                         ; 1CFE0 script_1D73E
    bra.b   loc_1D00E                                   ; 1CFE4

maca_1_golpe_1:
    move.b  #$12,$22(a6)                                ; 1CFE6 estado
    lea.l   script_1D8A2(pc),a0                         ; 1CFEC script_1D8A2
    bra.b   loc_1D00E                                   ; 1CFF0

maca_1_golpe_2:
    move.b  #$15,$22(a6)                                ; 1CFF2 estado
    lea.l   script_1D90C(pc),a0                         ; 1CFF8 script_1D90C
    bra.b   loc_1D00E                                   ; 1CFFC
    move.b  #$18,$22(a6)                                ; 1CFFE estado
    bchg.b  #$7,$c(a6)                                  ; 1D004 direcao(b7)/costas(b4)
    lea.l   loc_1D99E(pc),a0                            ; 1D00A
loc_1D00E:
    move.l  a0,$28(a6)                                  ; 1D00E script
    move.b  #$1,$24(a6)                                 ; 1D012 duracao_do_passo
    moveq   #$0,d0                                      ; 1D018
    move.b  d0,$23(a6)                                  ; 1D01A passo_do_script
    move.w  d0,$40(a6)                                  ; 1D01E vel_x
    move.w  d0,$42(a6)                                  ; 1D022 acel_x
    move.w  d0,$44(a6)                                  ; 1D026 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 1D02A vel_z
    move.w  d0,$48(a6)                                  ; 1D02E acel_z
    move.w  d0,$4a(a6)                                  ; 1D032 alvo_vel_z
    move.b  #$98,$3e(a6)                                ; 1D036 som_do_golpe

maca_1_estado_16_ataque_1:
    tst.b   $23(a6)                                     ; 1D03C passo_do_script
    bne.w   loc_1D392                                   ; 1D040
    cmpi.b  #$2,$24(a6)                                 ; 1D044 duracao_do_passo
    bcs.w   loc_1D392                                   ; 1D04A
    beq.w   loc_1C980                                   ; 1D04E
    bsr.w   maca_1_estado_26_sem_uso                    ; 1D052
    tst.w   d3                                          ; 1D056
    bpl.w   loc_1CFB2                                   ; 1D058
    bra.w   loc_1D392                                   ; 1D05C

maca_1_reacao_00:
    cmpi.b  #$2,$7b(a6)                                 ; 1D060 vulnerabilidade
    bcc.w   maca_1_reacao_04                            ; 1D066
    tst.b   $70(a6)                                     ; 1D06A energia
    beq.w   maca_1_reacao_04                            ; 1D06E
    moveq   #-$6d,d0                                    ; 1D072
    tst.b   $7b(a6)                                     ; 1D074 vulnerabilidade
    bne.b   maca_1_reacao_01                            ; 1D078
    move.b  #$6,$22(a6)                                 ; 1D07A estado
    lea.l   script_1DA80(pc),a0                         ; 1D080 script_1DA80
    bra.b   loc_1D0B4                                   ; 1D084

maca_1_reacao_01:
    moveq   #-$6d,d0                                    ; 1D086
    move.b  #$2,$79(a6)                                 ; 1D088 golpe_recebido
    move.b  #$7,$22(a6)                                 ; 1D08E estado
    lea.l   script_1DAB0(pc),a0                         ; 1D094 script_1DAB0
    bra.b   loc_1D0B4                                   ; 1D098

maca_1_reacao_02:
    moveq   #-$6c,d0                                    ; 1D09A
    move.b  #$8,$22(a6)                                 ; 1D09C estado
    lea.l   script_1DAE0(pc),a0                         ; 1D0A2 script_1DAE0
    bra.b   loc_1D0B4                                   ; 1D0A6

maca_1_reacao_03:
    moveq   #-$6c,d0                                    ; 1D0A8
    move.b  #$9,$22(a6)                                 ; 1D0AA estado
    lea.l   script_1DAE0(pc),a0                         ; 1D0B0 script_1DAE0
loc_1D0B4:
    move.b  $79(a6),$7b(a6)                             ; 1D0B4 golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                     ; 1D0BA golpe_recebido
    move.l  a0,$28(a6)                                  ; 1D0BE script
    jsr     toca_som.l                                  ; 1D0C2 Poe o comando D0 na fila $EC40.
    clr.b   $23(a6)                                     ; 1D0C8 passo_do_script
    move.b  #$1,$24(a6)                                 ; 1D0CC duracao_do_passo
    moveq   #$0,d0                                      ; 1D0D2
    move.w  d0,$40(a6)                                  ; 1D0D4 vel_x
    move.w  d0,$44(a6)                                  ; 1D0D8 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 1D0DC vel_z
    move.w  d0,$4a(a6)                                  ; 1D0E0 alvo_vel_z
    move.b  $7a(a6),d0                                  ; 1D0E4
    jmp     desconta_energia.l                          ; 1D0E8

maca_1_estado_06_atingido_1:
    tst.b   $23(a6)                                     ; 1D0EE passo_do_script
    bne.w   loc_1D392                                   ; 1D0F2
    cmpi.b  #$2,$24(a6)                                 ; 1D0F6 duracao_do_passo
    bne.w   loc_1D392                                   ; 1D0FC
    clr.b   $7b(a6)                                     ; 1D100 vulnerabilidade
    bra.w   loc_1C980                                   ; 1D104

maca_1_reacao_04:
    move.b  #$ff,$79(a6)                                ; 1D108 golpe_recebido
    move.b  #$a,$22(a6)                                 ; 1D10E estado
    lea.l   script_1DB04(pc),a0                         ; 1D114 script_1DB04
    bra.b   loc_1D12A                                   ; 1D118
    move.b  #$ff,$79(a6)                                ; 1D11A golpe_recebido
    move.b  #$b,$22(a6)                                 ; 1D120 estado
    lea.l   script_1DB04(pc),a0                         ; 1D126 script_1DB04
loc_1D12A:
    move.b  $79(a6),$7b(a6)                             ; 1D12A golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                     ; 1D130 golpe_recebido
    move.l  a0,$28(a6)                                  ; 1D134 script
    clr.b   $23(a6)                                     ; 1D138 passo_do_script
    move.b  #$1,$24(a6)                                 ; 1D13C duracao_do_passo
    moveq   #$0,d0                                      ; 1D142
    move.w  d0,$46(a6)                                  ; 1D144 vel_z
    move.w  d0,$4a(a6)                                  ; 1D148 alvo_vel_z
    move.w  #$fd00,d1                                   ; 1D14C
    btst.b  #$7,$c(a6)                                  ; 1D150 direcao(b7)/costas(b4)
    beq.b   loc_1D15A                                   ; 1D156
    neg.w   d1                                          ; 1D158
loc_1D15A:
    move.w  #$fc00,$4c(a6)                              ; 1D15A vel_y
    move.w  d1,$40(a6)                                  ; 1D160 vel_x
    move.w  d1,$44(a6)                                  ; 1D164 alvo_vel_x
    bclr.b  #$4,$58(a6)                                 ; 1D168 colisao
    move.b  $7a(a6),d0                                  ; 1D16E
    jsr     desconta_energia.l                          ; 1D172 Desconta D0 da energia +$70.
    moveq   #-$6b,d0                                    ; 1D178
    jsr     toca_som.l                                  ; 1D17A Poe o comando D0 na fila $EC40.
    tst.b   $70(a6)                                     ; 1D180 energia
    bne.b   loc_1D190                                   ; 1D184
    moveq   #$1,d1                                      ; 1D186
    jsr     sub_195E2.l                                 ; 1D188
    moveq   #$53,d0                                     ; 1D18E
loc_1D190:
    jmp     toca_som.l                                  ; 1D190

maca_1_estado_10_derrubado_1:
    btst.b  #$4,$58(a6)                                 ; 1D196 colisao
    bne.w   loc_1D24A                                   ; 1D19C
    bra.w   loc_1D392                                   ; 1D1A0

maca_1_reacao_06:
    move.b  #$ff,$7b(a6)                                ; 1D1A4 vulnerabilidade
    clr.b   $79(a6)                                     ; 1D1AA golpe_recebido
    move.b  #$c,$22(a6)                                 ; 1D1AE estado
    lea.l   script_1DB4C(pc),a0                         ; 1D1B4 script_1DB4C
    move.l  a0,$28(a6)                                  ; 1D1B8 script
    clr.b   $23(a6)                                     ; 1D1BC passo_do_script
    move.b  #$d,$24(a6)                                 ; 1D1C0 duracao_do_passo
    moveq   #$0,d0                                      ; 1D1C6
    move.w  d0,$40(a6)                                  ; 1D1C8 vel_x
    move.w  d0,$44(a6)                                  ; 1D1CC alvo_vel_x
    move.w  d0,$46(a6)                                  ; 1D1D0 vel_z
    move.w  d0,$4a(a6)                                  ; 1D1D4 alvo_vel_z
    rts                                                 ; 1D1D8

maca_1_estado_12_arremessado:
    cmpi.b  #$4,$23(a6)                                 ; 1D1DA passo_do_script
    beq.b   loc_1D21A                                   ; 1D1E0
    bcs.w   loc_1D392                                   ; 1D1E2
    btst.b  #$4,$58(a6)                                 ; 1D1E6 colisao
    beq.w   loc_1D392                                   ; 1D1EC
    moveq   #$4,d0                                      ; 1D1F0
    jsr     desconta_energia.l                          ; 1D1F2 Desconta D0 da energia +$70.
    bchg.b  #$7,$c(a6)                                  ; 1D1F8 direcao(b7)/costas(b4)
    tst.b   $70(a6)                                     ; 1D1FE energia
    bne.w   loc_1D24A                                   ; 1D202
    moveq   #$1,d1                                      ; 1D206
    jsr     sub_195E2.l                                 ; 1D208
    moveq   #$53,d0                                     ; 1D20E
    jsr     toca_som.l                                  ; 1D210 Poe o comando D0 na fila $EC40.
    bra.w   loc_1D24A                                   ; 1D216
loc_1D21A:
    move.w  #$ffe0,d0                                   ; 1D21A
    move.w  #$fd00,d1                                   ; 1D21E
    btst.b  #$7,$c(a6)                                  ; 1D222 direcao(b7)/costas(b4)
    beq.b   loc_1D22E                                   ; 1D228
    neg.w   d0                                          ; 1D22A
    neg.w   d1                                          ; 1D22C
loc_1D22E:
    add.w   d0,$10(a6)                                  ; 1D22E x
    subi.w  #$30,$18(a6)                                ; 1D232 y
    move.w  #$fe00,$4c(a6)                              ; 1D238 vel_y
    move.w  d1,$40(a6)                                  ; 1D23E vel_x
    move.w  d1,$44(a6)                                  ; 1D242 alvo_vel_x
    bra.w   loc_1D392                                   ; 1D246
loc_1D24A:
    move.b  #$1,$eca5.w                                 ; 1D24A
    tst.b   $70(a6)                                     ; 1D250 energia
    beq.w   sub_1D2AE                                   ; 1D254
    move.b  #$ff,$7b(a6)                                ; 1D258 vulnerabilidade
    clr.b   $79(a6)                                     ; 1D25E golpe_recebido
    move.b  #$d,$22(a6)                                 ; 1D262 estado
    lea.l   script_1DBAC(pc),a0                         ; 1D268 script_1DBAC
    move.l  a0,$28(a6)                                  ; 1D26C script
    clr.b   $23(a6)                                     ; 1D270 passo_do_script
    move.b  #$1,$24(a6)                                 ; 1D274 duracao_do_passo
    moveq   #$0,d0                                      ; 1D27A
    move.w  d0,$40(a6)                                  ; 1D27C vel_x
    move.w  d0,$44(a6)                                  ; 1D280 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 1D284 vel_z
    move.w  d0,$4a(a6)                                  ; 1D288 alvo_vel_z
    moveq   #-$69,d0                                    ; 1D28C
    jmp     toca_som.l                                  ; 1D28E

maca_1_estado_13_levantando:
    tst.b   $23(a6)                                     ; 1D294 passo_do_script
    bne.w   loc_1D392                                   ; 1D298
    cmpi.b  #$2,$24(a6)                                 ; 1D29C duracao_do_passo
    bne.w   loc_1D392                                   ; 1D2A2
    clr.b   $7b(a6)                                     ; 1D2A6 vulnerabilidade
    bra.w   loc_1C980                                   ; 1D2AA

sub_1D2AE:
    move.b  #$ff,$7b(a6)                                ; 1D2AE vulnerabilidade
    clr.b   $79(a6)                                     ; 1D2B4 golpe_recebido
    move.b  #$e,$22(a6)                                 ; 1D2B8 estado
    lea.l   script_1DBF4(pc),a0                         ; 1D2BE script_1DBF4
    move.l  a0,$28(a6)                                  ; 1D2C2 script
    clr.b   $23(a6)                                     ; 1D2C6 passo_do_script
    move.b  #$1,$24(a6)                                 ; 1D2CA duracao_do_passo
    moveq   #$0,d0                                      ; 1D2D0
    move.w  d0,$40(a6)                                  ; 1D2D2 vel_x
    move.w  d0,$44(a6)                                  ; 1D2D6 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 1D2DA vel_z
    move.w  d0,$4a(a6)                                  ; 1D2DE alvo_vel_z
    moveq   #-$69,d0                                    ; 1D2E2
    jmp     toca_som.l                                  ; 1D2E4

maca_1_estado_14_morrendo:
    tst.b   $23(a6)                                     ; 1D2EA passo_do_script
    beq.w   loc_1D392                                   ; 1D2EE
    bsr.b   sub_1D2F6                                   ; 1D2F2
    bra.b   maca_1_estado_15_sumindo                    ; 1D2F4

sub_1D2F6:
    move.b  #$ff,$7b(a6)                                ; 1D2F6 vulnerabilidade
    clr.b   $79(a6)                                     ; 1D2FC golpe_recebido
    move.b  #$f,$22(a6)                                 ; 1D300 estado
    lea.l   script_1DC18(pc),a0                         ; 1D306 script_1DC18
    move.l  a0,$28(a6)                                  ; 1D30A script
    clr.b   $23(a6)                                     ; 1D30E passo_do_script
    move.b  #$1,$24(a6)                                 ; 1D312 duracao_do_passo
    moveq   #$0,d0                                      ; 1D318
    move.w  d0,$40(a6)                                  ; 1D31A vel_x
    move.w  d0,$44(a6)                                  ; 1D31E alvo_vel_x
    move.w  d0,$46(a6)                                  ; 1D322 vel_z
    move.w  d0,$4a(a6)                                  ; 1D326 alvo_vel_z
    subq.w  #$1,$ed5a.w                                 ; 1D32A inimigos_vivos
    move.b  $b(a6),$3f(a6)                              ; 1D32E paleta; variante
    move.b  #$1e,$26(a6)                                ; 1D334 temporizador
    rts                                                 ; 1D33A

maca_1_estado_15_sumindo:
    btst.b  #$3,$0.w(a6)                                ; 1D33C flags
    beq.b   loc_1D37E                                   ; 1D342
    tst.b   $26(a6)                                     ; 1D344 temporizador
    beq.w   loc_1D392                                   ; 1D348
    subq.b  #$1,$26(a6)                                 ; 1D34C temporizador
    bne.b   loc_1D35A                                   ; 1D350
    move.b  #$97,$b(a6)                                 ; 1D352 paleta
    bra.b   loc_1D36E                                   ; 1D358
loc_1D35A:
    move.b  $3f(a6),$b(a6)                              ; 1D35A variante; paleta
    btst.b  #$0,$26(a6)                                 ; 1D360 temporizador
    bne.b   loc_1D36E                                   ; 1D366
    move.b  #$0,$b(a6)                                  ; 1D368 paleta
loc_1D36E:
    jsr     libera_paleta.l                             ; 1D36E Libera a linha de paleta do objeto.
    jsr     aloca_paleta.l                              ; 1D374 Procura ou carrega a paleta +$0B numa das linhas do hardware.
    bra.w   loc_1D392                                   ; 1D37A
loc_1D37E:
    clr.b   $7b(a6)                                     ; 1D37E vulnerabilidade
    clr.w   $0.w(a6)                                    ; 1D382 flags
    jsr     libera_paleta.l                             ; 1D386 Libera a linha de paleta do objeto.
    jmp     oculta_sprite.l                             ; 1D38C
loc_1D392:
    jsr     acelera_x.l                                 ; 1D392 Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z.l                                 ; 1D398 Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade.l                                 ; 1D39E Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao.l                           ; 1D3A4 Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     colisao_cenario.l                           ; 1D3AA Compara com o mapa de alturas.
    jsr     ia_distancias.l                             ; 1D3B0 Distancia ao quadrado ate cada jogador e escolha do alvo.
    jsr     ia_montaria_livre.l                         ; 1D3B6 Procura montaria sem dono mais proxima que o jogador.
    jsr     script_com_caixa_salvando.l                 ; 1D3BC Salva a posicao base e cai em $BD66.
    jsr     toca_som_do_golpe.l                         ; 1D3C2 Toca +$3E no segundo passo do script.
    cmpi.b  #$17,$22(a6)                                ; 1D3C8 estado
    beq.b   loc_1D3F2                                   ; 1D3CE
    jsr     sub_0ADB2.l                                 ; 1D3D0
    tst.b   d0                                          ; 1D3D6
    beq.b   loc_1D400                                   ; 1D3D8
    cmpi.b  #$10,$22(a6)                                ; 1D3DA estado
    bne.b   loc_1D3F2                                   ; 1D3E0
    move.b  #$11,$22(a6)                                ; 1D3E2 estado
    lea.l   script_1D808(pc),a0                         ; 1D3E8 script_1D808
    move.l  a0,$28(a6)                                  ; 1D3EC script
    bra.b   loc_1D400                                   ; 1D3F0
loc_1D3F2:
    cmpi.b  #$3,$22(a6)                                 ; 1D3F2 estado
    bne.b   loc_1D400                                   ; 1D3F8
    move.b  #$1,$25(a6)                                 ; 1D3FA
loc_1D400:
    jmp     desenha_base_centro.l                       ; 1D400
    cmpi.b  #$e,$22(a6)                                 ; 1D406 estado
    bne.b   loc_1D41C                                   ; 1D40C
    btst.b  #$0,$24(a6)                                 ; 1D40E duracao_do_passo
    beq.b   loc_1D41C                                   ; 1D414
    jmp     oculta_sprite.l                             ; 1D416
loc_1D41C:
    jmp     desenha_base_centro.l                       ; 1D41C
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 1D422
    dc.w    $4E71,$4E71,$4E71,$4E71                     ; 1D432
loc_1D43A:
    dc.w    $5100,$3100,$4100,$2100,$0400,$3900,$2900,$4900; 1D43A
tabela_de_estados_maca_1:
    dc.l    maca_1_estado_00_parado
    dc.l    maca_1_estado_01_perseguindo
    dc.l    maca_1_estado_02_investida
    dc.l    maca_1_estado_03_salto_da_investida
    dc.l    maca_1_estado_04_salto_de_degrau
    dc.l    maca_1_estado_04_salto_de_degrau
    dc.l    maca_1_estado_06_atingido_1
    dc.l    maca_1_estado_06_atingido_1
    dc.l    maca_1_estado_06_atingido_1
    dc.l    maca_1_estado_06_atingido_1
    dc.l    maca_1_estado_10_derrubado_1
    dc.l    maca_1_estado_10_derrubado_1
    dc.l    maca_1_estado_12_arremessado
    dc.l    maca_1_estado_13_levantando
    dc.l    maca_1_estado_14_morrendo
    dc.l    maca_1_estado_15_sumindo
    dc.l    maca_1_estado_16_ataque_1
    dc.l    maca_1_estado_16_ataque_1
    dc.l    maca_1_estado_16_ataque_1
    dc.l    maca_1_estado_16_ataque_1
    dc.l    maca_1_estado_16_ataque_1
    dc.l    maca_1_estado_16_ataque_1
    dc.l    maca_1_estado_16_ataque_1
    dc.l    maca_1_estado_16_ataque_1
    dc.l    maca_1_estado_16_ataque_1
    dc.l    maca_1_estado_25_pulo_contra_montado
    dc.l    maca_1_estado_26_sem_uso
tabela_de_reacoes_maca_1:
    dc.l    maca_1_reacao_00
    dc.l    maca_1_reacao_01
    dc.l    maca_1_reacao_02
    dc.l    maca_1_reacao_03
    dc.l    maca_1_reacao_04
    dc.l    maca_1_reacao_04
    dc.l    maca_1_reacao_06
    dc.l    maca_1_reacao_06
    dc.l    maca_1_reacao_06
    dc.l    maca_1_reacao_06
    dc.l    maca_1_reacao_06
tabela_de_alcance_dos_golpes_maca_1:
    dc.w    $0001,$D73E,$0001,$D8A2,$0001,$D90C,$0001,$D90C; 1D4E2
    dc.w    $0001,$D90C,$0001,$D90C,$0001,$D90C         ; 1D4F2
tabela_de_golpes_maca_1:
    dc.l    maca_1_golpe_0
    dc.l    maca_1_golpe_1
    dc.l    maca_1_golpe_2
    dc.l    maca_1_golpe_2
    dc.l    maca_1_golpe_2
    dc.l    maca_1_golpe_2
    dc.l    maca_1_golpe_2
    dc.w    $0000,$00FF,$0000,$0000                     ; 1D51A
script_1D522:
* script de 12 bytes por passo, 2 passos
    dc.w    2
    dc.b    $10,$01,$00,$02,$00,$02,$F1,$03,$C6,$FC,$03,$D9     ; dur 16 dx 2 dy 2 quadro 985
    dc.b    $20,$01,$00,$04,$00,$02,$ED,$FF,$C6,$FC,$03,$DA     ; dur 32 dx 4 dy 2 quadro 986
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1D53C
script_1D546:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $08,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C0     ; dur 8 dx 7 dy 11 quadro 960
    dc.b    $08,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C1     ; dur 8 dx 7 dy 11 quadro 961
    dc.b    $08,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C2     ; dur 8 dx 7 dy 11 quadro 962
    dc.b    $08,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C3     ; dur 8 dx 7 dy 11 quadro 963
    dc.b    $08,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C4     ; dur 8 dx 7 dy 11 quadro 964
    dc.b    $08,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C5     ; dur 8 dx 7 dy 11 quadro 965
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1D590
script_1D59A:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $08,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C5     ; dur 8 dx 7 dy 11 quadro 965
    dc.b    $08,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C4     ; dur 8 dx 7 dy 11 quadro 964
    dc.b    $08,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C3     ; dur 8 dx 7 dy 11 quadro 963
    dc.b    $08,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C2     ; dur 8 dx 7 dy 11 quadro 962
    dc.b    $08,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C1     ; dur 8 dx 7 dy 11 quadro 961
    dc.b    $08,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C0     ; dur 8 dx 7 dy 11 quadro 960
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1D5E4
script_1D5EE:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $08,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$C6     ; dur 8 dx 2 dy 9 quadro 966
    dc.b    $08,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$C7     ; dur 8 dx 2 dy 9 quadro 967
    dc.b    $08,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$C8     ; dur 8 dx 2 dy 9 quadro 968
    dc.b    $08,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$C9     ; dur 8 dx 2 dy 9 quadro 969
    dc.b    $08,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$CA     ; dur 8 dx 2 dy 9 quadro 970
    dc.b    $08,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$CB     ; dur 8 dx 2 dy 9 quadro 971
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1D638
script_1D642:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $08,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$CB     ; dur 8 dx 2 dy 9 quadro 971
    dc.b    $08,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$CA     ; dur 8 dx 2 dy 9 quadro 970
    dc.b    $08,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$C9     ; dur 8 dx 2 dy 9 quadro 969
    dc.b    $08,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$C8     ; dur 8 dx 2 dy 9 quadro 968
    dc.b    $08,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$C7     ; dur 8 dx 2 dy 9 quadro 967
    dc.b    $08,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$C6     ; dur 8 dx 2 dy 9 quadro 966
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1D68C
script_1D696:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $06,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D2     ; dur 6 dx 2 dy 0 quadro 978
    dc.b    $06,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D3     ; dur 6 dx 2 dy 0 quadro 979
    dc.b    $06,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D4     ; dur 6 dx 2 dy 0 quadro 980
    dc.b    $06,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D5     ; dur 6 dx 2 dy 0 quadro 981
    dc.b    $06,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D6     ; dur 6 dx 2 dy 0 quadro 982
    dc.b    $06,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D7     ; dur 6 dx 2 dy 0 quadro 983
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1D6E0
script_1D6EA:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $04,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D2     ; dur 4 dx 2 dy 0 quadro 978
    dc.b    $04,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D3     ; dur 4 dx 2 dy 0 quadro 979
    dc.b    $04,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D4     ; dur 4 dx 2 dy 0 quadro 980
    dc.b    $04,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D5     ; dur 4 dx 2 dy 0 quadro 981
    dc.b    $04,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D6     ; dur 4 dx 2 dy 0 quadro 982
    dc.b    $04,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D7     ; dur 4 dx 2 dy 0 quadro 983
    dc.w    $FFFF,$0102,$0005,$FA1C,$CCF0               ; 1D734
script_1D73E:
* script de 12 bytes por passo, 12 passos
    dc.w    12
    dc.b    $0A,$01,$FF,$F7,$00,$02,$07,$19,$C6,$FC,$03,$F1     ; dur 10 dx -9 dy 2 quadro 1009
    dc.b    $02,$01,$00,$02,$00,$02,$F1,$03,$C6,$FC,$03,$D9     ; dur 2 dx 2 dy 2 quadro 985
    dc.b    $02,$01,$FF,$F8,$00,$02,$05,$17,$C6,$FC,$03,$F1     ; dur 2 dx -8 dy 2 quadro 1009
    dc.b    $14,$01,$FF,$F8,$00,$02,$05,$17,$C6,$FC,$03,$F1     ; dur 20 dx -8 dy 2 quadro 1009
    dc.b    $06,$01,$00,$03,$00,$02,$EF,$01,$C6,$FC,$03,$F2     ; dur 6 dx 3 dy 2 quadro 1010
    dc.b    $01,$01,$00,$08,$00,$02,$E5,$F7,$C6,$FC,$03,$F3     ; dur 1 dx 8 dy 2 quadro 1011
    dc.b    $03,$01,$00,$08,$00,$02,$E5,$F7,$C6,$FC,$03,$F3     ; dur 3 dx 8 dy 2 quadro 1011
    dc.b    $04,$01,$FF,$FA,$00,$02,$01,$13,$C6,$FC,$03,$F4     ; dur 4 dx -6 dy 2 quadro 1012
    dc.b    $04,$01,$FF,$FA,$00,$02,$01,$13,$C6,$FC,$03,$F4     ; dur 4 dx -6 dy 2 quadro 1012
    dc.b    $04,$01,$00,$08,$00,$02,$E5,$F7,$C6,$FC,$03,$F3     ; dur 4 dx 8 dy 2 quadro 1011
    dc.b    $04,$01,$00,$03,$00,$02,$EF,$01,$C6,$FC,$03,$F2     ; dur 4 dx 3 dy 2 quadro 1010
    dc.b    $03,$01,$FF,$F7,$00,$02,$07,$19,$C6,$FC,$03,$F1     ; dur 3 dx -9 dy 2 quadro 1009
    dc.w    $8000,$0000,$83FF,$14EF,$8400,$F2D3,$8000,$0000; 1D7D0
    dc.w    $8401,$04C7,$8402,$13E6,$8402,$13E6,$8404,$01F0; 1D7E0
    dc.w    $8404,$01F0,$8000,$0000,$8000,$0000,$8000,$0000; 1D7F0
    dc.w    $0102,$0005,$FA1C,$CCF0                     ; 1D800
script_1D808:
* script de 12 bytes por passo, 9 passos
    dc.w    9
    dc.b    $1E,$01,$FF,$F8,$00,$02,$05,$17,$C6,$FC,$03,$F5     ; dur 30 dx -8 dy 2 quadro 1013
    dc.b    $02,$01,$00,$02,$00,$02,$F1,$03,$C6,$FC,$03,$D9     ; dur 2 dx 2 dy 2 quadro 985
    dc.b    $02,$01,$FF,$F8,$00,$02,$05,$17,$C6,$FC,$03,$F1     ; dur 2 dx -8 dy 2 quadro 1009
    dc.b    $1A,$01,$FF,$F8,$00,$02,$05,$17,$C6,$FC,$03,$F1     ; dur 26 dx -8 dy 2 quadro 1009
    dc.b    $06,$01,$00,$03,$00,$02,$EF,$01,$C6,$FC,$03,$F2     ; dur 6 dx 3 dy 2 quadro 1010
    dc.b    $01,$01,$00,$08,$00,$02,$E5,$F7,$C6,$FC,$03,$F3     ; dur 1 dx 8 dy 2 quadro 1011
    dc.b    $03,$01,$00,$08,$00,$02,$E5,$F7,$C6,$FC,$03,$F3     ; dur 3 dx 8 dy 2 quadro 1011
    dc.b    $06,$01,$FF,$FA,$00,$02,$01,$13,$C6,$FC,$03,$F4     ; dur 6 dx -6 dy 2 quadro 1012
    dc.b    $06,$01,$FF,$F8,$00,$02,$05,$17,$C6,$FC,$03,$F5     ; dur 6 dx -8 dy 2 quadro 1013
    dc.w    $8000,$0000,$83FF,$14EF,$8400,$F2D3,$8000,$0000; 1D876
    dc.w    $8401,$04C7,$8402,$13E6,$8402,$13E6,$8404,$01F0; 1D886
    dc.w    $8405,$F4ED,$0202,$0003,$FA1C,$CFEF         ; 1D896
script_1D8A2:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $1E,$01,$00,$02,$00,$02,$F1,$03,$C6,$FC,$03,$D9     ; dur 30 dx 2 dy 2 quadro 985
    dc.b    $0A,$01,$FF,$FA,$00,$02,$01,$13,$C6,$FC,$03,$F6     ; dur 10 dx -6 dy 2 quadro 1014
    dc.b    $06,$01,$FF,$FF,$00,$02,$F7,$09,$C6,$FC,$03,$F7     ; dur 6 dx -1 dy 2 quadro 1015
    dc.b    $01,$01,$00,$0A,$00,$02,$E1,$F3,$C6,$FC,$03,$F8     ; dur 1 dx 10 dy 2 quadro 1016
    dc.b    $03,$01,$00,$0A,$00,$02,$E1,$F3,$C6,$FC,$03,$F8     ; dur 3 dx 10 dy 2 quadro 1016
    dc.b    $06,$01,$00,$02,$00,$02,$F1,$03,$C6,$FC,$03,$D9     ; dur 6 dx 2 dy 2 quadro 985
    dc.w    $8000,$0000,$8406,$F0D4,$8407,$05D4,$8408,$0EE7; 1D8EC
    dc.w    $8408,$0EE7,$8000,$0000,$0504,$0004,$FA1C,$D1E2; 1D8FC
script_1D90C:
* script de 12 bytes por passo, 9 passos
    dc.w    9
    dc.b    $04,$01,$00,$02,$00,$02,$F1,$03,$C6,$FC,$03,$D9     ; dur 4 dx 2 dy 2 quadro 985
    dc.b    $02,$01,$00,$02,$00,$02,$F1,$03,$C6,$FC,$03,$D9     ; dur 2 dx 2 dy 2 quadro 985
    dc.b    $06,$01,$00,$00,$00,$02,$F5,$07,$C6,$FC,$03,$F9     ; dur 6 dx 0 dy 2 quadro 1017
    dc.b    $04,$01,$FF,$F6,$00,$02,$09,$1B,$C6,$FC,$03,$FA     ; dur 4 dx -10 dy 2 quadro 1018
    dc.b    $01,$01,$00,$0A,$00,$02,$E1,$F3,$C6,$FC,$03,$FB     ; dur 1 dx 10 dy 2 quadro 1019
    dc.b    $03,$01,$00,$0A,$00,$02,$E1,$F3,$C6,$FC,$03,$FB     ; dur 3 dx 10 dy 2 quadro 1019
    dc.b    $05,$01,$FF,$FC,$00,$02,$FD,$0F,$C6,$FC,$03,$FC     ; dur 5 dx -4 dy 2 quadro 1020
    dc.b    $05,$01,$FF,$FA,$00,$02,$01,$13,$C6,$FC,$03,$FD     ; dur 5 dx -6 dy 2 quadro 1021
    dc.b    $06,$01,$FF,$FC,$00,$02,$FD,$0F,$C6,$FC,$03,$FE     ; dur 6 dx -4 dy 2 quadro 1022
    dc.w    $8000,$0000,$8000,$0000,$8000,$0000,$8409,$F2E0; 1D97A
    dc.w    $840A,$0DDA,$840A,$0DDA,$840B,$16E5,$840C,$FEDF; 1D98A
    dc.w    $840D,$EFD7                                 ; 1D99A
loc_1D99E:
    dc.w    $0504,$0000,$0015,$E4F2                     ; 1D99E
script_1D9A6:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $08,$01,$00,$00,$00,$00,$F5,$07,$CA,$00,$03,$D8     ; dur 8 dx 0 dy 0 quadro 984
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1D9B4
script_1D9BE:
* script de 12 bytes por passo, 5 passos
    dc.w    5
    dc.b    $08,$01,$00,$06,$00,$02,$EF,$01,$C8,$FE,$03,$DD     ; dur 8 dx 6 dy 2 quadro 989
    dc.b    $04,$01,$00,$06,$00,$02,$EF,$01,$C8,$FE,$03,$DE     ; dur 4 dx 6 dy 2 quadro 990
    dc.b    $3C,$01,$FF,$FD,$00,$02,$F8,$0A,$C8,$FE,$03,$DF     ; dur 60 dx -3 dy 2 quadro 991
    dc.b    $3C,$01,$00,$09,$00,$00,$EC,$FE,$CA,$00,$03,$E0     ; dur 60 dx 9 dy 0 quadro 992
    dc.b    $08,$01,$00,$06,$00,$02,$EF,$01,$C8,$FE,$03,$DD     ; dur 8 dx 6 dy 2 quadro 989
    dc.w    $FFFF,$0504,$0004,$001C,$BD00               ; 1D9FC
script_1DA06:
* script de 12 bytes por passo, 7 passos
    dc.w    7
    dc.b    $08,$01,$00,$06,$00,$02,$EF,$01,$C8,$FE,$03,$DD     ; dur 8 dx 6 dy 2 quadro 989
    dc.b    $04,$01,$00,$06,$00,$02,$EF,$01,$C8,$FE,$03,$DE     ; dur 4 dx 6 dy 2 quadro 990
    dc.b    $10,$01,$FF,$FD,$00,$02,$F8,$0A,$C8,$FE,$03,$DF     ; dur 16 dx -3 dy 2 quadro 991
    dc.b    $04,$01,$00,$09,$00,$00,$EC,$FE,$CA,$00,$03,$E0     ; dur 4 dx 9 dy 0 quadro 992
    dc.b    $04,$01,$00,$08,$00,$00,$ED,$FF,$CA,$00,$03,$E1     ; dur 4 dx 8 dy 0 quadro 993
    dc.b    $FF,$01,$00,$08,$00,$00,$ED,$FF,$CA,$00,$03,$E1     ; dur 255 dx 8 dy 0 quadro 993
    dc.b    $FF,$01,$00,$08,$00,$00,$ED,$FF,$CA,$00,$03,$E1     ; dur 255 dx 8 dy 0 quadro 993
    dc.w    $8000,$0000,$8000,$0000,$8000,$0000,$841E,$FFC4; 1DA5C
    dc.w    $841F,$16F8,$8000,$0000,$8000,$0000,$0000,$00FF; 1DA6C
    dc.w    $0000,$0000                                 ; 1DA7C
script_1DA80:
* script de 12 bytes por passo, 3 passos
    dc.w    3
    dc.b    $3C,$01,$00,$06,$00,$02,$EF,$01,$C8,$FE,$03,$E4     ; dur 60 dx 6 dy 2 quadro 996
    dc.b    $06,$01,$FF,$F8,$00,$02,$FD,$0F,$C8,$FE,$03,$E5     ; dur 6 dx -8 dy 2 quadro 997
    dc.b    $10,$01,$FF,$F8,$00,$02,$FD,$0F,$C8,$FE,$03,$E5     ; dur 16 dx -8 dy 2 quadro 997
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1DAA6
script_1DAB0:
* script de 12 bytes por passo, 3 passos
    dc.w    3
    dc.b    $3C,$01,$00,$00,$00,$00,$F6,$0A,$D8,$00,$03,$E2     ; dur 60 dx 0 dy 0 quadro 994
    dc.b    $10,$01,$FF,$F8,$00,$02,$FD,$0F,$C8,$FE,$03,$E5     ; dur 16 dx -8 dy 2 quadro 997
    dc.b    $06,$01,$FF,$F8,$00,$02,$FD,$0F,$C8,$FE,$03,$E4     ; dur 6 dx -8 dy 2 quadro 996
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1DAD6
script_1DAE0:
* script de 12 bytes por passo, 2 passos
    dc.w    2
    dc.b    $3C,$01,$00,$00,$00,$00,$F6,$0A,$D8,$00,$03,$E2     ; dur 60 dx 0 dy 0 quadro 994
    dc.b    $10,$01,$00,$00,$00,$00,$F6,$0A,$D8,$00,$03,$E3     ; dur 16 dx 0 dy 0 quadro 995
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1DAFA
script_1DB04:
* script de 12 bytes por passo, 5 passos
    dc.w    5
    dc.b    $0C,$01,$FF,$FF,$00,$08,$01,$01,$F8,$F8,$03,$E8     ; dur 12 dx -1 dy 8 quadro 1000
    dc.b    $08,$01,$FF,$F8,$00,$02,$08,$08,$FE,$FE,$03,$E5     ; dur 8 dx -8 dy 2 quadro 997
    dc.b    $10,$01,$FF,$FD,$00,$00,$03,$03,$00,$00,$03,$E6     ; dur 16 dx -3 dy 0 quadro 998
    dc.b    $FF,$01,$00,$02,$00,$13,$FE,$FE,$ED,$ED,$03,$E7     ; dur 255 dx 2 dy 19 quadro 999
    dc.b    $FF,$01,$00,$02,$00,$13,$FE,$FE,$ED,$ED,$03,$E7     ; dur 255 dx 2 dy 19 quadro 999
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1DB42
script_1DB4C:
* script de 12 bytes por passo, 7 passos
    dc.w    7
    dc.b    $0C,$01,$FF,$E4,$00,$00,$12,$26,$D8,$00,$03,$E2     ; dur 12 dx -28 dy 0 quadro 994
    dc.b    $0C,$00,$00,$01,$FF,$EE,$FF,$FF,$12,$12,$03,$E9     ; dur 12 dx 1 dy -18 quadro 1001
    dc.b    $18,$00,$00,$07,$FF,$EE,$F9,$F9,$12,$12,$03,$EA     ; dur 24 dx 7 dy -18 quadro 1002
    dc.b    $08,$00,$FF,$F3,$FF,$DB,$0D,$0D,$25,$25,$03,$EB     ; dur 8 dx -13 dy -37 quadro 1003
    dc.b    $01,$00,$FF,$E8,$FF,$CC,$18,$18,$34,$34,$03,$EC     ; dur 1 dx -24 dy -52 quadro 1004
    dc.b    $FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$03,$EC     ; dur 255 dx 0 dy 0 quadro 1004
    dc.b    $FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$03,$EC     ; dur 255 dx 0 dy 0 quadro 1004
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1DBA2
script_1DBAC:
* script de 12 bytes por passo, 5 passos
    dc.w    5
    dc.b    $08,$01,$00,$00,$00,$00,$F6,$0A,$D8,$00,$03,$E2     ; dur 8 dx 0 dy 0 quadro 994
    dc.b    $3C,$01,$FF,$FF,$00,$08,$01,$01,$F8,$F8,$03,$E8     ; dur 60 dx -1 dy 8 quadro 1000
    dc.b    $08,$01,$FF,$FC,$00,$04,$04,$04,$FC,$FC,$03,$ED     ; dur 8 dx -4 dy 4 quadro 1005
    dc.b    $08,$01,$FF,$FD,$00,$04,$03,$03,$FC,$FC,$03,$EE     ; dur 8 dx -3 dy 4 quadro 1006
    dc.b    $08,$01,$FF,$F6,$00,$04,$0A,$0A,$FC,$FC,$03,$EF     ; dur 8 dx -10 dy 4 quadro 1007
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1DBEA
script_1DBF4:
* script de 12 bytes por passo, 2 passos
    dc.w    2
    dc.b    $01,$01,$FF,$FF,$00,$08,$01,$01,$F8,$F8,$03,$E8     ; dur 1 dx -1 dy 8 quadro 1000
    dc.b    $01,$01,$FF,$FF,$00,$08,$01,$01,$F8,$F8,$03,$E8     ; dur 1 dx -1 dy 8 quadro 1000
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1DC0E
script_1DC18:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $3C,$01,$FF,$FF,$00,$08,$01,$01,$F8,$F8,$03,$E8     ; dur 60 dx -1 dy 8 quadro 1000
    dc.w    $FFFF,$4E71,$4E71                           ; 1DC26

sub_1DC2C:
    bsr.w   sub_1DC54                                   ; 1DC2C
    move.b  #$5,$79(a6)                                 ; 1DC30 golpe_recebido
    moveq   #$7e,d0                                     ; 1DC36
    jmp     cria_arma.l                                 ; 1DC38

cria_objeto_1DC3E:
    move.b  #$10,$70(a6)                                ; 1DC3E energia
    bsr.b   sub_1DC54                                   ; 1DC44
    jsr     sub_0C174.l                                 ; 1DC46
    moveq   #$7e,d0                                     ; 1DC4C
    jmp     cria_arma.l                                 ; 1DC4E

sub_1DC54:
    move.b  #$77,$b(a6)                                 ; 1DC54 paleta
    move.b  #$22,$3f(a6)                                ; 1DC5A variante
    lea.l   soldado_de_maca_2(pc),a0                    ; 1DC60 soldado_de_maca_2
    move.l  a0,$2(a6)                                   ; 1DC64 manipulador
    lea.l   script_1E8FC(pc),a0                         ; 1DC68 script_1E8FC
    move.l  a0,$28(a6)                                  ; 1DC6C script
    move.w  #$f808,$52(a6)                              ; 1DC70
    move.b  #$1,$24(a6)                                 ; 1DC76 duracao_do_passo
    move.b  #$ff,$71(a6)                                ; 1DC7C
    move.b  #$13,$73(a6)                                ; 1DC82 golpes_que_da
    move.b  #$7f,$72(a6)                                ; 1DC88 golpes_que_recebe
    jmp     aloca_paleta.l                              ; 1DC8E

* Manipulador de objeto.
soldado_de_maca_2:
    tst.b   $ec9f.w                                     ; 1DC94 magia_em_curso
    beq.b   loc_1DCB6                                   ; 1DC98
    cmpi.b  #$e,$22(a6)                                 ; 1DC9A estado
    beq.b   loc_1DCB0                                   ; 1DCA0
    cmpi.b  #$f,$22(a6)                                 ; 1DCA2 estado
    beq.b   loc_1DCB0                                   ; 1DCA8
    jmp     sub_0A8A0.l                                 ; 1DCAA
loc_1DCB0:
    jmp     desenha_base_centro.l                       ; 1DCB0
loc_1DCB6:
    tst.b   $64(a6)                                     ; 1DCB6 espera
    beq.b   loc_1DCD8                                   ; 1DCBA
    subq.b  #$1,$64(a6)                                 ; 1DCBC espera
    move.b  $58(a6),d0                                  ; 1DCC0 colisao
    andi.b  #$c0,d0                                     ; 1DCC4
    bne.b   loc_1DCD8                                   ; 1DCC8
    cmpi.b  #$8,$64(a6)                                 ; 1DCCA espera
    bcs.b   loc_1DCD8                                   ; 1DCD0
    move.b  #$7,$64(a6)                                 ; 1DCD2 espera
loc_1DCD8:
    jsr     restaura_posicao.l                          ; 1DCD8 Volta a posicao base antes do deslocamento do script.
    jsr     ia_sorteia_temperamento.l                   ; 1DCDE A cada 128 quadros troca +$3D.
    bclr.b  #$7,$d(a6)                                  ; 1DCE4
    tst.b   $79(a6)                                     ; 1DCEA golpe_recebido
    beq.b   loc_1DD06                                   ; 1DCEE
    lea.l   tabela_de_reacoes_maca_2(pc),a0             ; 1DCF0 tabela_de_reacoes_maca_2
    moveq   #$0,d0                                      ; 1DCF4
    move.b  $79(a6),d0                                  ; 1DCF6 golpe_recebido
    subq.w  #$1,d0                                      ; 1DCFA
    add.w   d0,d0                                       ; 1DCFC
    add.w   d0,d0                                       ; 1DCFE
    movea.l (a0,d0.w),a0                                ; 1DD00
    jsr     (a0)                                        ; 1DD04
loc_1DD06:
    btst.b  #$3,$0.w(a6)                                ; 1DD06 flags
    bne.b   loc_1DD3A                                   ; 1DD0C
    cmpi.b  #$e,$22(a6)                                 ; 1DD0E estado
    beq.b   loc_1DD3A                                   ; 1DD14
    cmpi.b  #$f,$22(a6)                                 ; 1DD16 estado
    beq.b   loc_1DD3A                                   ; 1DD1C
    cmpi.w  #$1500,$54(a6)                              ; 1DD1E altura_do_chao
    bcs.b   loc_1DD3A                                   ; 1DD24
    cmpi.w  #$1400,$18(a6)                              ; 1DD26 y
    bcs.b   loc_1DD3A                                   ; 1DD2C
    moveq   #$2,d1                                      ; 1DD2E
    jsr     ia_perde_registro.l                         ; 1DD30 Libera o registro e conta a derrota.
    bsr.w   sub_1E688                                   ; 1DD36
loc_1DD3A:
    moveq   #$0,d6                                      ; 1DD3A
    moveq   #$0,d7                                      ; 1DD3C
    movea.w $38(a6),a4                                  ; 1DD3E registro_de_ia
    lea.l   tabela_de_estados_maca_2(pc),a0             ; 1DD42 tabela_de_estados_maca_2
    moveq   #$0,d0                                      ; 1DD46
    move.b  $22(a6),d0                                  ; 1DD48 estado
    add.w   d0,d0                                       ; 1DD4C
    add.w   d0,d0                                       ; 1DD4E
    movea.l (a0,d0.w),a0                                ; 1DD50
    jmp     (a0)                                        ; 1DD54
loc_1DD56:
    move.b  #$0,$22(a6)                                 ; 1DD56 estado
    lea.l   script_1E8FC(pc),a0                         ; 1DD5C script_1E8FC
    move.l  a0,$28(a6)                                  ; 1DD60 script
    andi.b  #$1,$23(a6)                                 ; 1DD64 passo_do_script
    move.b  #$1,$24(a6)                                 ; 1DD6A duracao_do_passo
    moveq   #$0,d0                                      ; 1DD70
    move.w  d0,$40(a6)                                  ; 1DD72 vel_x
    move.w  d0,$44(a6)                                  ; 1DD76 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 1DD7A vel_z
    move.w  d0,$4a(a6)                                  ; 1DD7E alvo_vel_z

maca_2_estado_00_parado:
    tst.w   $74(a6)                                     ; 1DD82 parametro_de_aparicao
    beq.b   loc_1DDAE                                   ; 1DD86
    cmpi.w  #$1000,$74(a6)                              ; 1DD88 parametro_de_aparicao
    bcs.b   loc_1DDA2                                   ; 1DD8E
    move.w  $74(a6),d0                                  ; 1DD90 parametro_de_aparicao
    andi.w  #$f,d0                                      ; 1DD94
    cmp.w   $ed5a.w,d0                                  ; 1DD98 inimigos_vivos
    bcc.b   loc_1DDAA                                   ; 1DD9C
    bra.w   loc_1E76C                                   ; 1DD9E
loc_1DDA2:
    subq.w  #$1,$74(a6)                                 ; 1DDA2 parametro_de_aparicao
    bra.w   loc_1E76C                                   ; 1DDA6
loc_1DDAA:
    clr.w   $74(a6)                                     ; 1DDAA parametro_de_aparicao
loc_1DDAE:
    bsr.w   maca_2_estado_26_sem_uso                    ; 1DDAE
    tst.w   d3                                          ; 1DDB2
    bpl.w   loc_1E38C                                   ; 1DDB4
    tst.b   $1(a4)                                      ; 1DDB8
    bne.w   loc_1DDCA                                   ; 1DDBC
    jsr     ia_montaria_livre.l                         ; 1DDC0 Procura montaria sem dono mais proxima que o jogador.
    bcc.w   loc_1E76C                                   ; 1DDC6
loc_1DDCA:
    move.b  #$1,$22(a6)                                 ; 1DDCA estado
    clr.b   $23(a6)                                     ; 1DDD0 passo_do_script
    move.b  #$1,$24(a6)                                 ; 1DDD4 duracao_do_passo
    moveq   #$20,d0                                     ; 1DDDA
    move.w  d0,$42(a6)                                  ; 1DDDC acel_x
    move.w  d0,$48(a6)                                  ; 1DDE0 acel_z

maca_2_estado_01_perseguindo:
    bsr.w   maca_2_estado_26_sem_uso                    ; 1DDE4
    tst.w   d3                                          ; 1DDE8
    bpl.w   loc_1E38C                                   ; 1DDEA
    tst.b   $1(a4)                                      ; 1DDEE
    bne.b   loc_1DE5A                                   ; 1DDF2
    jsr     ia_montaria_livre.l                         ; 1DDF4 Procura montaria sem dono mais proxima que o jogador.
    bcc.w   loc_1DD56                                   ; 1DDFA
    movea.l a3,a5                                       ; 1DDFE
    moveq   #$0,d7                                      ; 1DE00
    move.w  $2c(a5),d0                                  ; 1DE02
    addq.w  #$4,d0                                      ; 1DE06
    sub.w   $2c(a6),d0                                  ; 1DE08 x_base
    bcs.w   loc_1DF28                                   ; 1DE0C
    cmpi.w  #$8,d0                                      ; 1DE10
    bcc.w   loc_1DF28                                   ; 1DE14
    move.w  $30(a5),d0                                  ; 1DE18
    addq.w  #$2,d0                                      ; 1DE1C
    sub.w   $30(a6),d0                                  ; 1DE1E z_base
    bcs.w   loc_1DF28                                   ; 1DE22
    cmpi.w  #$4,d0                                      ; 1DE26
    bcc.w   loc_1DF28                                   ; 1DE2A
    bset.b  #$2,$0.w(a5)                                ; 1DE2E
    move.b  $70(a6),$f0(a5)                             ; 1DE34 energia
    move.b  $3f(a6),$bf(a5)                             ; 1DE3A variante
    move.b  $b(a6),$8b(a5)                              ; 1DE40 paleta
    clr.b   $7b(a6)                                     ; 1DE46 vulnerabilidade
    clr.w   $0.w(a6)                                    ; 1DE4A flags
    jsr     libera_paleta.l                             ; 1DE4E Libera a linha de paleta do objeto.
    jmp     oculta_sprite.l                             ; 1DE54
loc_1DE5A:
    cmpi.b  #$1,$24(a6)                                 ; 1DE5A duracao_do_passo
    bne.w   loc_1E76C                                   ; 1DE60
    move.b  $8(a6),d0                                   ; 1DE64 numero_do_slot
    lea.l   $c000.w,a5                                  ; 1DE68 objetos
    move.w  #$ffd8,d7                                   ; 1DE6C
    cmp.b   $ed5c.w,d0                                  ; 1DE70 vaga_p1_esquerda
    beq.w   loc_1DF28                                   ; 1DE74
    move.w  #$28,d7                                     ; 1DE78
    cmp.b   $ed5d.w,d0                                  ; 1DE7C vaga_p1_direita
    beq.w   loc_1DF28                                   ; 1DE80
    lea.l   $c200.w,a5                                  ; 1DE84 objeto_jogador2
    move.w  #$ffd8,d7                                   ; 1DE88
    cmp.b   $ed5e.w,d0                                  ; 1DE8C vaga_p2_esquerda
    beq.w   loc_1DF28                                   ; 1DE90
    move.w  #$28,d7                                     ; 1DE94
    cmp.b   $ed5f.w,d0                                  ; 1DE98 vaga_p2_direita
    beq.w   loc_1DF28                                   ; 1DE9C
    moveq   #$0,d7                                      ; 1DEA0
    move.w  #$2,d0                                      ; 1DEA2
    move.w  #$6,d3                                      ; 1DEA6
    lea.l   $ed5c.w,a0                                  ; 1DEAA vaga_p1_esquerda
    lea.l   $c200.w,a3                                  ; 1DEAE objeto_jogador2
    lea.l   $c000.w,a5                                  ; 1DEB2 objetos
    cmpi.b  #$2,$1(a4)                                  ; 1DEB6
    beq.b   loc_1DED2                                   ; 1DEBC
    move.w  #$6,d0                                      ; 1DEBE
    move.w  #$2,d3                                      ; 1DEC2
    lea.l   $ed5e.w,a0                                  ; 1DEC6 vaga_p2_esquerda
    lea.l   $c000.w,a3                                  ; 1DECA objetos
    lea.l   $c200.w,a5                                  ; 1DECE objeto_jogador2
loc_1DED2:
    tst.w   (a4,d0.w)                                   ; 1DED2
    bmi.b   loc_1DEE0                                   ; 1DED6
    tst.b   (a0)+                                       ; 1DED8
    beq.b   loc_1DF28                                   ; 1DEDA
    tst.b   (a0)+                                       ; 1DEDC
    beq.b   loc_1DF28                                   ; 1DEDE
loc_1DEE0:
    movea.l a3,a5                                       ; 1DEE0
    move.w  $2c(a5),d1                                  ; 1DEE2
    sub.w   $2c(a6),d1                                  ; 1DEE6 x_base
    move.w  $30(a5),d2                                  ; 1DEEA
    sub.w   $30(a6),d2                                  ; 1DEEE z_base
    move.l  (a4,d3.w),d0                                ; 1DEF2
    lea.l   loc_1E814(pc),a1                            ; 1DEF6
    moveq   #$0,d3                                      ; 1DEFA
    move.b  $3d(a6),d3                                  ; 1DEFC temperamento
    add.w   d3,d3                                       ; 1DF00
    add.b   $8(a6),d3                                   ; 1DF02 numero_do_slot
    andi.w  #$e,d3                                      ; 1DF06
    move.w  (a1,d3.w),d3                                ; 1DF0A
    sub.l   d0,d3                                       ; 1DF0E
    bcs.b   loc_1DF86                                   ; 1DF10
    neg.w   d1                                          ; 1DF12
    neg.w   d2                                          ; 1DF14
    cmpi.w  #$200,d3                                    ; 1DF16
    bcc.b   loc_1DF86                                   ; 1DF1A
    clr.w   $44(a6)                                     ; 1DF1C alvo_vel_x
    clr.w   $4a(a6)                                     ; 1DF20 alvo_vel_z
    bra.w   loc_1E046                                   ; 1DF24
loc_1DF28:
    move.w  $2c(a5),d1                                  ; 1DF28
    add.w   d7,d1                                       ; 1DF2C
    sub.w   $2c(a6),d1                                  ; 1DF2E x_base
    move.w  $30(a5),d2                                  ; 1DF32
    tst.w   d7                                          ; 1DF36
    bne.b   loc_1DF40                                   ; 1DF38
    bset.b  #$7,$d(a6)                                  ; 1DF3A
loc_1DF40:
    sub.w   $30(a6),d2                                  ; 1DF40 z_base
    move.w  d2,d3                                       ; 1DF44
    bpl.b   loc_1DF4A                                   ; 1DF46
    neg.w   d3                                          ; 1DF48
loc_1DF4A:
    cmpi.w  #$3,d3                                      ; 1DF4A
    bcc.b   loc_1DF86                                   ; 1DF4E
    tst.w   d7                                          ; 1DF50
    beq.b   loc_1DF86                                   ; 1DF52
    bpl.b   loc_1DF5C                                   ; 1DF54
    move.w  d1,d3                                       ; 1DF56
    bmi.b   loc_1DF86                                   ; 1DF58
    bra.b   loc_1DF62                                   ; 1DF5A
loc_1DF5C:
    move.w  d1,d3                                       ; 1DF5C
    bpl.b   loc_1DF86                                   ; 1DF5E
    neg.w   d3                                          ; 1DF60
loc_1DF62:
    cmpi.w  #$60,d3                                     ; 1DF62
    bcs.b   loc_1DF86                                   ; 1DF66
    tst.b   $64(a6)                                     ; 1DF68 espera
    bne.b   loc_1DF86                                   ; 1DF6C
    move.w  $ed32.w,d4                                  ; 1DF6E camera_x
    addi.w  #$a0,d4                                     ; 1DF72
    sub.w   $2c(a6),d4                                  ; 1DF76 x_base
    bpl.b   loc_1DF7E                                   ; 1DF7A
    neg.w   d4                                          ; 1DF7C
loc_1DF7E:
    cmpi.w  #$80,d4                                     ; 1DF7E
    bcs.w   loc_1E122                                   ; 1DF82
loc_1DF86:
    moveq   #$0,d6                                      ; 1DF86
    tst.w   d7                                          ; 1DF88
    bmi.b   loc_1DF92                                   ; 1DF8A
    bne.b   loc_1DF9E                                   ; 1DF8C
    tst.w   d1                                          ; 1DF8E
    bpl.b   loc_1DF9E                                   ; 1DF90
loc_1DF92:
    bsr.b   sub_1DFB0                                   ; 1DF92
    tst.w   d0                                          ; 1DF94
    bmi.w   loc_1E10C                                   ; 1DF96
    bra.w   loc_1E046                                   ; 1DF9A
loc_1DF9E:
    neg.w   d1                                          ; 1DF9E
    bsr.b   sub_1DFB0                                   ; 1DFA0
    tst.w   d0                                          ; 1DFA2
    bmi.w   loc_1E10C                                   ; 1DFA4
    neg.w   $44(a6)                                     ; 1DFA8 alvo_vel_x
    bra.w   loc_1E046                                   ; 1DFAC

sub_1DFB0:
    tst.w   d1                                          ; 1DFB0
    bpl.b   sub_1DFFA                                   ; 1DFB2
    tst.b   $64(a6)                                     ; 1DFB4 espera
    beq.b   loc_1DFC4                                   ; 1DFB8
    bsr.w   sub_1DFFA                                   ; 1DFBA
    neg.w   $44(a6)                                     ; 1DFBE alvo_vel_x
    rts                                                 ; 1DFC2
loc_1DFC4:
    neg.w   d1                                          ; 1DFC4
    cmpi.w  #$10,d1                                     ; 1DFC6
    bcc.b   loc_1DFDA                                   ; 1DFCA
    tst.w   d7                                          ; 1DFCC
    beq.b   loc_1DFDA                                   ; 1DFCE
    tst.w   d2                                          ; 1DFD0
    beq.b   sub_1DFFA                                   ; 1DFD2
    bset.b  #$1,d6                                      ; 1DFD4
    bra.b   loc_1DFFE                                   ; 1DFD8
loc_1DFDA:
    bset.b  #$1,d6                                      ; 1DFDA
    move.w  d2,d3                                       ; 1DFDE
    bpl.b   loc_1DFE4                                   ; 1DFE0
    neg.w   d3                                          ; 1DFE2
loc_1DFE4:
    tst.b   d7                                          ; 1DFE4
    beq.b   loc_1DFFE                                   ; 1DFE6
    cmpi.w  #$10,d3                                     ; 1DFE8
    bcs.b   loc_1DFF6                                   ; 1DFEC
    cmpi.w  #$80,d1                                     ; 1DFEE
    bcc.b   loc_1E042                                   ; 1DFF2
    bra.b   loc_1E00E                                   ; 1DFF4
loc_1DFF6:
    neg.w   d2                                          ; 1DFF6
    bra.b   loc_1E002                                   ; 1DFF8

sub_1DFFA:
    bset.b  #$0,d6                                      ; 1DFFA
loc_1DFFE:
    tst.w   d2                                          ; 1DFFE
    beq.b   loc_1E00E                                   ; 1E000
loc_1E002:
    bpl.b   loc_1E00A                                   ; 1E002
    bset.b  #$2,d6                                      ; 1E004
    bra.b   loc_1E00E                                   ; 1E008
loc_1E00A:
    bset.b  #$3,d6                                      ; 1E00A
loc_1E00E:
    lea.l   loc_198A4.l,a0                              ; 1E00E
    andi.w  #$f,d6                                      ; 1E014
    add.w   d6,d6                                       ; 1E018
    add.w   d6,d6                                       ; 1E01A
    adda.w  d6,a0                                       ; 1E01C
    move.w  (a0)+,d0                                    ; 1E01E
    move.w  (a0)+,d6                                    ; 1E020
    btst.b  #$3,$0.w(a6)                                ; 1E022 flags
    bne.b   loc_1E032                                   ; 1E028
    add.w   d0,d0                                       ; 1E02A
    add.w   d0,d0                                       ; 1E02C
    add.w   d6,d6                                       ; 1E02E
    add.w   d6,d6                                       ; 1E030
loc_1E032:
    add.w   d0,d0                                       ; 1E032
    add.w   d6,d6                                       ; 1E034
    move.w  d0,$44(a6)                                  ; 1E036 alvo_vel_x
    move.w  d6,$4a(a6)                                  ; 1E03A alvo_vel_z
    moveq   #$0,d0                                      ; 1E03E
    rts                                                 ; 1E040
loc_1E042:
    moveq   #-$1,d0                                     ; 1E042
    rts                                                 ; 1E044
loc_1E046:
    move.b  $58(a6),d0                                  ; 1E046 colisao
    andi.w  #$c0,d0                                     ; 1E04A
    beq.b   loc_1E06A                                   ; 1E04E
    move.w  $40(a6),d1                                  ; 1E050 vel_x
    btst.b  #$6,d0                                      ; 1E054
    bne.b   loc_1E05C                                   ; 1E058
    neg.w   d1                                          ; 1E05A
loc_1E05C:
    tst.w   d1                                          ; 1E05C
    bmi.b   loc_1E06A                                   ; 1E05E
    cmpi.w  #$41,$66(a6)                                ; 1E060 altura_do_degrau
    bcs.w   loc_1E230                                   ; 1E066
loc_1E06A:
    moveq   #$0,d1                                      ; 1E06A
    move.w  $2c(a5),d0                                  ; 1E06C
    sub.w   $2c(a6),d0                                  ; 1E070 x_base
    beq.b   loc_1E098                                   ; 1E074
    tst.w   d0                                          ; 1E076
    bpl.b   loc_1E08A                                   ; 1E078
    bset.b  #$7,$c(a6)                                  ; 1E07A direcao(b7)/costas(b4)
    tst.w   $44(a6)                                     ; 1E080 alvo_vel_x
    bmi.b   loc_1E098                                   ; 1E084
    moveq   #$1,d1                                      ; 1E086
    bra.b   loc_1E098                                   ; 1E088
loc_1E08A:
    bclr.b  #$7,$c(a6)                                  ; 1E08A direcao(b7)/costas(b4)
    tst.w   $44(a6)                                     ; 1E090 alvo_vel_x
    bpl.b   loc_1E098                                   ; 1E094
    moveq   #$1,d1                                      ; 1E096
loc_1E098:
    bset.b  #$4,$c(a6)                                  ; 1E098 direcao(b7)/costas(b4)
    move.w  $30(a5),d0                                  ; 1E09E
    addq.w  #$4,d0                                      ; 1E0A2
    sub.w   $30(a6),d0                                  ; 1E0A4 z_base
    bpl.b   loc_1E0B0                                   ; 1E0A8
    bclr.b  #$4,$c(a6)                                  ; 1E0AA direcao(b7)/costas(b4)
loc_1E0B0:
    btst.b  #$4,$c(a6)                                  ; 1E0B0 direcao(b7)/costas(b4)
    beq.b   loc_1E0CC                                   ; 1E0B6
    lea.l   script_1E920(pc),a0                         ; 1E0B8 script_1E920
    tst.w   $4a(a6)                                     ; 1E0BC alvo_vel_z
    bmi.b   loc_1E0C6                                   ; 1E0C0
    tst.w   d1                                          ; 1E0C2
    beq.b   loc_1E0DE                                   ; 1E0C4
loc_1E0C6:
    lea.l   script_1E974(pc),a0                         ; 1E0C6 script_1E974
    bra.b   loc_1E0DE                                   ; 1E0CA
loc_1E0CC:
    lea.l   script_1E9C8(pc),a0                         ; 1E0CC script_1E9C8
    tst.w   $4a(a6)                                     ; 1E0D0 alvo_vel_z
    bpl.b   loc_1E0DA                                   ; 1E0D4
    tst.w   d1                                          ; 1E0D6
    beq.b   loc_1E0DE                                   ; 1E0D8
loc_1E0DA:
    lea.l   script_1EA1C(pc),a0                         ; 1E0DA script_1EA1C
loc_1E0DE:
    cmp.b   $25(a6),d1                                  ; 1E0DE
    beq.b   loc_1E0EC                                   ; 1E0E2
    neg.b   $23(a6)                                     ; 1E0E4 passo_do_script
    addq.b  #$5,$23(a6)                                 ; 1E0E8 passo_do_script
loc_1E0EC:
    move.b  d1,$25(a6)                                  ; 1E0EC
    move.l  a0,$28(a6)                                  ; 1E0F0 script
    tst.w   $44(a6)                                     ; 1E0F4 alvo_vel_x
    bne.w   loc_1E76C                                   ; 1E0F8
    tst.w   $4a(a6)                                     ; 1E0FC alvo_vel_z
    bne.w   loc_1E76C                                   ; 1E100
    addq.b  #$1,$24(a6)                                 ; 1E104 duracao_do_passo
    bra.w   loc_1E76C                                   ; 1E108
loc_1E10C:
    clr.b   $3c(a6)                                     ; 1E10C
    move.w  #$40,d0                                     ; 1E110
    neg.w   d7                                          ; 1E114
    move.w  #$300,$44(a6)                               ; 1E116 alvo_vel_x
    lea.l   script_1EA70(pc),a0                         ; 1E11C script_1EA70
    bra.b   loc_1E136                                   ; 1E120
loc_1E122:
    move.b  #$1,$3c(a6)                                 ; 1E122
    move.w  #$ffa0,d0                                   ; 1E128
    move.w  #$400,$44(a6)                               ; 1E12C alvo_vel_x
    lea.l   script_1EAC4(pc),a0                         ; 1E132 script_1EAC4
loc_1E136:
    move.l  a0,$28(a6)                                  ; 1E136 script
    bclr.b  #$7,$c(a6)                                  ; 1E13A direcao(b7)/costas(b4)
    move.w  #$80,$42(a6)                                ; 1E140 acel_x
    tst.w   d7                                          ; 1E146
    bmi.b   loc_1E156                                   ; 1E148
    bset.b  #$7,$c(a6)                                  ; 1E14A direcao(b7)/costas(b4)
    neg.w   $44(a6)                                     ; 1E150 alvo_vel_x
    neg.w   d0                                          ; 1E154
loc_1E156:
    add.w   $2c(a5),d0                                  ; 1E156
    move.w  d0,$3a(a6)                                  ; 1E15A
    move.b  #$2,$22(a6)                                 ; 1E15E estado
    moveq   #$0,d0                                      ; 1E164
    move.w  d0,$46(a6)                                  ; 1E166 vel_z
    move.w  d0,$4a(a6)                                  ; 1E16A alvo_vel_z
    move.b  d0,$23(a6)                                  ; 1E16E passo_do_script
    move.b  #$1,$24(a6)                                 ; 1E172 duracao_do_passo

maca_2_estado_02_investida:
    move.w  $3a(a6),d0                                  ; 1E178
    sub.w   $2c(a6),d0                                  ; 1E17C x_base
    tst.w   $44(a6)                                     ; 1E180 alvo_vel_x
    bmi.b   loc_1E18C                                   ; 1E184
    tst.w   d0                                          ; 1E186
    bpl.b   loc_1E190                                   ; 1E188
    bra.b   loc_1E1B0                                   ; 1E18A
loc_1E18C:
    tst.w   d0                                          ; 1E18C
    bpl.b   loc_1E1B0                                   ; 1E18E
loc_1E190:
    move.b  $58(a6),d0                                  ; 1E190 colisao
    andi.w  #$c0,d0                                     ; 1E194
    beq.w   loc_1E76C                                   ; 1E198
    cmpi.w  #$41,$66(a6)                                ; 1E19C altura_do_degrau
    bcs.w   loc_1E230                                   ; 1E1A2
    move.b  #$1e,$64(a6)                                ; 1E1A6 espera
    bra.w   loc_1DDCA                                   ; 1E1AC
loc_1E1B0:
    tst.b   $3c(a6)                                     ; 1E1B0
    bne.b   loc_1E1BA                                   ; 1E1B4
    bra.w   loc_1DDCA                                   ; 1E1B6
loc_1E1BA:
    move.b  #$3,$22(a6)                                 ; 1E1BA estado
    move.w  #$fd00,$4c(a6)                              ; 1E1C0 vel_y
    clr.b   $23(a6)                                     ; 1E1C6 passo_do_script
    move.b  #$1,$24(a6)                                 ; 1E1CA duracao_do_passo
    lea.l   script_1ED80(pc),a0                         ; 1E1D0 script_1ED80
    move.l  a0,$28(a6)                                  ; 1E1D4 script
    bclr.b  #$4,$58(a6)                                 ; 1E1D8 colisao
    clr.b   $25(a6)                                     ; 1E1DE

maca_2_estado_03_salto_da_investida:
    btst.b  #$4,$58(a6)                                 ; 1E1E2 colisao
    bne.b   loc_1E212                                   ; 1E1E8
    tst.b   $25(a6)                                     ; 1E1EA
    bne.b   loc_1E20A                                   ; 1E1EE
    move.b  $58(a6),d0                                  ; 1E1F0 colisao
    andi.w  #$c0,d0                                     ; 1E1F4
    bne.b   loc_1E20A                                   ; 1E1F8
    moveq   #$1,d5                                      ; 1E1FA
    move.l  a5,-(a7)                                    ; 1E1FC
    moveq   #$0,d0                                      ; 1E1FE
    movea.l (a7)+,a5                                    ; 1E200
    tst.b   d0                                          ; 1E202
    beq.w   loc_1E76C                                   ; 1E204
    bra.b   loc_1E212                                   ; 1E208
loc_1E20A:
    clr.w   $40(a6)                                     ; 1E20A vel_x
    clr.w   $44(a6)                                     ; 1E20E alvo_vel_x
loc_1E212:
    move.b  #$80,d6                                     ; 1E212
    moveq   #$0,d7                                      ; 1E216
    tst.w   $44(a6)                                     ; 1E218 alvo_vel_x
    bmi.w   loc_1DDCA                                   ; 1E21C
    move.b  #$40,d6                                     ; 1E220
    bra.w   loc_1DDCA                                   ; 1E224
    move.b  #$5,$22(a6)                                 ; 1E228 estado
    bra.b   loc_1E236                                   ; 1E22E
loc_1E230:
    move.b  #$4,$22(a6)                                 ; 1E230 estado
loc_1E236:
    lea.l   script_1ED98(pc),a0                         ; 1E236 script_1ED98
    move.l  a0,$28(a6)                                  ; 1E23A script
    move.b  #$7,$24(a6)                                 ; 1E23E duracao_do_passo
    moveq   #$0,d0                                      ; 1E244
    move.b  d0,$23(a6)                                  ; 1E246 passo_do_script
    move.w  d0,$40(a6)                                  ; 1E24A vel_x
    move.w  d0,$42(a6)                                  ; 1E24E acel_x
    move.w  d0,$44(a6)                                  ; 1E252 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 1E256 vel_z
    move.w  d0,$4a(a6)                                  ; 1E25A alvo_vel_z
    move.w  #$10,$42(a6)                                ; 1E25E acel_x
    bclr.b  #$4,$58(a6)                                 ; 1E264 colisao

maca_2_estado_04_salto_de_degrau:
    cmpi.b  #$1,$23(a6)                                 ; 1E26A passo_do_script
    bcs.w   loc_1E76C                                   ; 1E270
    bne.b   loc_1E29A                                   ; 1E274
    cmpi.b  #$1,$24(a6)                                 ; 1E276 duracao_do_passo
    bne.w   loc_1E76C                                   ; 1E27C
    move.w  #$fa00,d0                                   ; 1E280
    cmpi.b  #$4,$22(a6)                                 ; 1E284 estado
    beq.b   loc_1E290                                   ; 1E28A
    move.w  #$f800,d0                                   ; 1E28C
loc_1E290:
    move.w  d0,$4c(a6)                                  ; 1E290 vel_y
    bclr.b  #$4,$58(a6)                                 ; 1E294 colisao
loc_1E29A:
    btst.b  #$4,$58(a6)                                 ; 1E29A colisao
    bne.b   loc_1E2D0                                   ; 1E2A0
    move.b  #$ff,$24(a6)                                ; 1E2A2 duracao_do_passo
    move.b  #$2,$23(a6)                                 ; 1E2A8 passo_do_script
    tst.b   $4c(a6)                                     ; 1E2AE vel_y
    bmi.b   loc_1E2BA                                   ; 1E2B2
    move.b  #$3,$23(a6)                                 ; 1E2B4 passo_do_script
loc_1E2BA:
    move.w  #$ff00,d1                                   ; 1E2BA
    btst.b  #$7,$c(a6)                                  ; 1E2BE direcao(b7)/costas(b4)
    bne.b   loc_1E2C8                                   ; 1E2C4
    neg.w   d1                                          ; 1E2C6
loc_1E2C8:
    move.w  d1,$44(a6)                                  ; 1E2C8 alvo_vel_x
    bra.w   loc_1E76C                                   ; 1E2CC
loc_1E2D0:
    cmpi.b  #$4,$23(a6)                                 ; 1E2D0 passo_do_script
    beq.b   loc_1E300                                   ; 1E2D6
    move.b  #$4,$22(a6)                                 ; 1E2D8 estado
    lea.l   script_1ED98(pc),a0                         ; 1E2DE script_1ED98
    move.l  a0,$28(a6)                                  ; 1E2E2 script
    move.b  #$4,$23(a6)                                 ; 1E2E6 passo_do_script
    move.b  #$7,$24(a6)                                 ; 1E2EC duracao_do_passo
    moveq   #$0,d0                                      ; 1E2F2
    move.w  d0,$40(a6)                                  ; 1E2F4 vel_x
    move.w  d0,$42(a6)                                  ; 1E2F8 acel_x
    move.w  d0,$44(a6)                                  ; 1E2FC alvo_vel_x
loc_1E300:
    cmpi.b  #$1,$24(a6)                                 ; 1E300 duracao_do_passo
    beq.w   loc_1DD56                                   ; 1E306
    bra.w   loc_1E76C                                   ; 1E30A
loc_1E30E:
    move.b  #$19,$22(a6)                                ; 1E30E estado
    lea.l   script_1EDE0(pc),a0                         ; 1E314 script_1EDE0
    move.l  a0,$28(a6)                                  ; 1E318 script
    move.b  #$1,$24(a6)                                 ; 1E31C duracao_do_passo
    moveq   #$0,d0                                      ; 1E322
    move.b  d0,$23(a6)                                  ; 1E324 passo_do_script
    move.w  d0,$40(a6)                                  ; 1E328 vel_x
    move.w  d0,$42(a6)                                  ; 1E32C acel_x
    move.w  d0,$44(a6)                                  ; 1E330 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 1E334 vel_z
    move.w  d0,$48(a6)                                  ; 1E338 acel_z
    move.w  d0,$4a(a6)                                  ; 1E33C alvo_vel_z

maca_2_estado_25_pulo_contra_montado:
    cmpi.b  #$1,$23(a6)                                 ; 1E340 passo_do_script
    bcs.w   loc_1E76C                                   ; 1E346
    bne.b   loc_1E362                                   ; 1E34A
    cmpi.b  #$1,$24(a6)                                 ; 1E34C duracao_do_passo
    bne.w   loc_1E76C                                   ; 1E352
    move.w  #$fc00,$4c(a6)                              ; 1E356 vel_y
    bclr.b  #$4,$58(a6)                                 ; 1E35C colisao
loc_1E362:
    btst.b  #$4,$58(a6)                                 ; 1E362 colisao
    bne.w   loc_1DD56                                   ; 1E368
    bra.w   loc_1E76C                                   ; 1E36C

maca_2_estado_26_sem_uso:
    move.w  $ec2a.w,d0                                  ; 1E370 contador_de_quadros
    andi.w  #$7,d0                                      ; 1E374
    cmp.b   $f(a6),d0                                   ; 1E378 fase_de_decisao
    beq.b   loc_1E382                                   ; 1E37C
    moveq   #-$1,d3                                     ; 1E37E
    rts                                                 ; 1E380
loc_1E382:
    lea.l   tabela_de_alcance_dos_golpes_maca_2(pc),a1  ; 1E382 tabela_de_alcance_dos_golpes_maca_2
    jmp     ia_escolhe_ataque.l                         ; 1E386
loc_1E38C:
    move.b  $3d(a6),d0                                  ; 1E38C temperamento
    andi.b  #$3,d0                                      ; 1E390
    bne.b   loc_1E39E                                   ; 1E394
    tst.b   $1(a5)                                      ; 1E396
    bne.w   loc_1E30E                                   ; 1E39A
loc_1E39E:
    lea.l   tabela_de_golpes_maca_2(pc),a0              ; 1E39E tabela_de_golpes_maca_2
    add.w   d3,d3                                       ; 1E3A2
    add.w   d3,d3                                       ; 1E3A4
    movea.l (a0,d3.w),a0                                ; 1E3A6
    jmp     (a0)                                        ; 1E3AA

maca_2_golpe_0:
    cmpi.b  #$11,$22(a6)                                ; 1E3AC estado
    beq.b   maca_2_golpe_1                              ; 1E3B2
    move.b  #$10,$22(a6)                                ; 1E3B4 estado
    lea.l   script_1EB18(pc),a0                         ; 1E3BA script_1EB18
    bra.b   loc_1E3E8                                   ; 1E3BE

maca_2_golpe_1:
    move.b  #$12,$22(a6)                                ; 1E3C0 estado
    lea.l   script_1EC7C(pc),a0                         ; 1E3C6 script_1EC7C
    bra.b   loc_1E3E8                                   ; 1E3CA

maca_2_golpe_2:
    move.b  #$15,$22(a6)                                ; 1E3CC estado
    lea.l   script_1ECE6(pc),a0                         ; 1E3D2 script_1ECE6
    bra.b   loc_1E3E8                                   ; 1E3D6
    move.b  #$18,$22(a6)                                ; 1E3D8 estado
    bchg.b  #$7,$c(a6)                                  ; 1E3DE direcao(b7)/costas(b4)
    lea.l   loc_1ED78(pc),a0                            ; 1E3E4
loc_1E3E8:
    move.l  a0,$28(a6)                                  ; 1E3E8 script
    move.b  #$1,$24(a6)                                 ; 1E3EC duracao_do_passo
    moveq   #$0,d0                                      ; 1E3F2
    move.b  d0,$23(a6)                                  ; 1E3F4 passo_do_script
    move.w  d0,$40(a6)                                  ; 1E3F8 vel_x
    move.w  d0,$42(a6)                                  ; 1E3FC acel_x
    move.w  d0,$44(a6)                                  ; 1E400 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 1E404 vel_z
    move.w  d0,$48(a6)                                  ; 1E408 acel_z
    move.w  d0,$4a(a6)                                  ; 1E40C alvo_vel_z
    move.b  #$98,$3e(a6)                                ; 1E410 som_do_golpe

maca_2_estado_16_ataque_1:
    tst.b   $23(a6)                                     ; 1E416 passo_do_script
    bne.w   loc_1E76C                                   ; 1E41A
    cmpi.b  #$2,$24(a6)                                 ; 1E41E duracao_do_passo
    bcs.w   loc_1E76C                                   ; 1E424
    beq.w   loc_1DD56                                   ; 1E428
    bsr.w   maca_2_estado_26_sem_uso                    ; 1E42C
    tst.w   d3                                          ; 1E430
    bpl.w   loc_1E38C                                   ; 1E432
    bra.w   loc_1E76C                                   ; 1E436

maca_2_reacao_00:
    cmpi.b  #$2,$7b(a6)                                 ; 1E43A vulnerabilidade
    bcc.w   maca_2_reacao_04                            ; 1E440
    tst.b   $70(a6)                                     ; 1E444 energia
    beq.w   maca_2_reacao_04                            ; 1E448
    moveq   #-$6d,d0                                    ; 1E44C
    tst.b   $7b(a6)                                     ; 1E44E vulnerabilidade
    bne.b   maca_2_reacao_01                            ; 1E452
    move.b  #$6,$22(a6)                                 ; 1E454 estado
    lea.l   script_1EE5A(pc),a0                         ; 1E45A script_1EE5A
    bra.b   loc_1E48E                                   ; 1E45E

maca_2_reacao_01:
    moveq   #-$6d,d0                                    ; 1E460
    move.b  #$2,$79(a6)                                 ; 1E462 golpe_recebido
    move.b  #$7,$22(a6)                                 ; 1E468 estado
    lea.l   script_1EE8A(pc),a0                         ; 1E46E script_1EE8A
    bra.b   loc_1E48E                                   ; 1E472

maca_2_reacao_02:
    moveq   #-$6c,d0                                    ; 1E474
    move.b  #$8,$22(a6)                                 ; 1E476 estado
    lea.l   script_1EEBA(pc),a0                         ; 1E47C script_1EEBA
    bra.b   loc_1E48E                                   ; 1E480

maca_2_reacao_03:
    moveq   #-$6c,d0                                    ; 1E482
    move.b  #$9,$22(a6)                                 ; 1E484 estado
    lea.l   script_1EEBA(pc),a0                         ; 1E48A script_1EEBA
loc_1E48E:
    move.b  $79(a6),$7b(a6)                             ; 1E48E golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                     ; 1E494 golpe_recebido
    move.l  a0,$28(a6)                                  ; 1E498 script
    jsr     toca_som.l                                  ; 1E49C Poe o comando D0 na fila $EC40.
    clr.b   $23(a6)                                     ; 1E4A2 passo_do_script
    move.b  #$1,$24(a6)                                 ; 1E4A6 duracao_do_passo
    moveq   #$0,d0                                      ; 1E4AC
    move.w  d0,$40(a6)                                  ; 1E4AE vel_x
    move.w  d0,$44(a6)                                  ; 1E4B2 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 1E4B6 vel_z
    move.w  d0,$4a(a6)                                  ; 1E4BA alvo_vel_z
    move.b  $7a(a6),d0                                  ; 1E4BE
    jmp     desconta_energia.l                          ; 1E4C2

maca_2_estado_06_atingido_1:
    tst.b   $23(a6)                                     ; 1E4C8 passo_do_script
    bne.w   loc_1E76C                                   ; 1E4CC
    cmpi.b  #$2,$24(a6)                                 ; 1E4D0 duracao_do_passo
    bne.w   loc_1E76C                                   ; 1E4D6
    clr.b   $7b(a6)                                     ; 1E4DA vulnerabilidade
    bra.w   loc_1DD56                                   ; 1E4DE

maca_2_reacao_04:
    move.b  #$ff,$79(a6)                                ; 1E4E2 golpe_recebido
    move.b  #$a,$22(a6)                                 ; 1E4E8 estado
    lea.l   script_1EEDE(pc),a0                         ; 1E4EE script_1EEDE
    bra.b   loc_1E504                                   ; 1E4F2
    move.b  #$ff,$79(a6)                                ; 1E4F4 golpe_recebido
    move.b  #$b,$22(a6)                                 ; 1E4FA estado
    lea.l   script_1EEDE(pc),a0                         ; 1E500 script_1EEDE
loc_1E504:
    move.b  $79(a6),$7b(a6)                             ; 1E504 golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                     ; 1E50A golpe_recebido
    move.l  a0,$28(a6)                                  ; 1E50E script
    clr.b   $23(a6)                                     ; 1E512 passo_do_script
    move.b  #$1,$24(a6)                                 ; 1E516 duracao_do_passo
    moveq   #$0,d0                                      ; 1E51C
    move.w  d0,$46(a6)                                  ; 1E51E vel_z
    move.w  d0,$4a(a6)                                  ; 1E522 alvo_vel_z
    move.w  #$fd00,d1                                   ; 1E526
    btst.b  #$7,$c(a6)                                  ; 1E52A direcao(b7)/costas(b4)
    beq.b   loc_1E534                                   ; 1E530
    neg.w   d1                                          ; 1E532
loc_1E534:
    move.w  #$fc00,$4c(a6)                              ; 1E534 vel_y
    move.w  d1,$40(a6)                                  ; 1E53A vel_x
    move.w  d1,$44(a6)                                  ; 1E53E alvo_vel_x
    bclr.b  #$4,$58(a6)                                 ; 1E542 colisao
    move.b  $7a(a6),d0                                  ; 1E548
    jsr     desconta_energia.l                          ; 1E54C Desconta D0 da energia +$70.
    moveq   #-$6b,d0                                    ; 1E552
    jsr     toca_som.l                                  ; 1E554 Poe o comando D0 na fila $EC40.
    tst.b   $70(a6)                                     ; 1E55A energia
    bne.b   loc_1E56A                                   ; 1E55E
    moveq   #$1,d1                                      ; 1E560
    jsr     sub_195E2.l                                 ; 1E562
    moveq   #$53,d0                                     ; 1E568
loc_1E56A:
    jmp     toca_som.l                                  ; 1E56A

maca_2_estado_10_derrubado_1:
    btst.b  #$4,$58(a6)                                 ; 1E570 colisao
    bne.w   loc_1E624                                   ; 1E576
    bra.w   loc_1E76C                                   ; 1E57A

maca_2_reacao_06:
    move.b  #$ff,$7b(a6)                                ; 1E57E vulnerabilidade
    clr.b   $79(a6)                                     ; 1E584 golpe_recebido
    move.b  #$c,$22(a6)                                 ; 1E588 estado
    lea.l   script_1EF26(pc),a0                         ; 1E58E script_1EF26
    move.l  a0,$28(a6)                                  ; 1E592 script
    clr.b   $23(a6)                                     ; 1E596 passo_do_script
    move.b  #$d,$24(a6)                                 ; 1E59A duracao_do_passo
    moveq   #$0,d0                                      ; 1E5A0
    move.w  d0,$40(a6)                                  ; 1E5A2 vel_x
    move.w  d0,$44(a6)                                  ; 1E5A6 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 1E5AA vel_z
    move.w  d0,$4a(a6)                                  ; 1E5AE alvo_vel_z
    rts                                                 ; 1E5B2

maca_2_estado_12_arremessado:
    cmpi.b  #$4,$23(a6)                                 ; 1E5B4 passo_do_script
    beq.b   loc_1E5F4                                   ; 1E5BA
    bcs.w   loc_1E76C                                   ; 1E5BC
    btst.b  #$4,$58(a6)                                 ; 1E5C0 colisao
    beq.w   loc_1E76C                                   ; 1E5C6
    moveq   #$4,d0                                      ; 1E5CA
    jsr     desconta_energia.l                          ; 1E5CC Desconta D0 da energia +$70.
    bchg.b  #$7,$c(a6)                                  ; 1E5D2 direcao(b7)/costas(b4)
    tst.b   $70(a6)                                     ; 1E5D8 energia
    bne.w   loc_1E624                                   ; 1E5DC
    moveq   #$1,d1                                      ; 1E5E0
    jsr     sub_195E2.l                                 ; 1E5E2
    moveq   #$53,d0                                     ; 1E5E8
    jsr     toca_som.l                                  ; 1E5EA Poe o comando D0 na fila $EC40.
    bra.w   loc_1E624                                   ; 1E5F0
loc_1E5F4:
    move.w  #$ffe0,d0                                   ; 1E5F4
    move.w  #$fd00,d1                                   ; 1E5F8
    btst.b  #$7,$c(a6)                                  ; 1E5FC direcao(b7)/costas(b4)
    beq.b   loc_1E608                                   ; 1E602
    neg.w   d0                                          ; 1E604
    neg.w   d1                                          ; 1E606
loc_1E608:
    add.w   d0,$10(a6)                                  ; 1E608 x
    subi.w  #$30,$18(a6)                                ; 1E60C y
    move.w  #$fe00,$4c(a6)                              ; 1E612 vel_y
    move.w  d1,$40(a6)                                  ; 1E618 vel_x
    move.w  d1,$44(a6)                                  ; 1E61C alvo_vel_x
    bra.w   loc_1E76C                                   ; 1E620
loc_1E624:
    move.b  #$1,$eca5.w                                 ; 1E624
    tst.b   $70(a6)                                     ; 1E62A energia
    beq.w   sub_1E688                                   ; 1E62E
    move.b  #$ff,$7b(a6)                                ; 1E632 vulnerabilidade
    clr.b   $79(a6)                                     ; 1E638 golpe_recebido
    move.b  #$d,$22(a6)                                 ; 1E63C estado
    lea.l   script_1EF86(pc),a0                         ; 1E642 script_1EF86
    move.l  a0,$28(a6)                                  ; 1E646 script
    clr.b   $23(a6)                                     ; 1E64A passo_do_script
    move.b  #$1,$24(a6)                                 ; 1E64E duracao_do_passo
    moveq   #$0,d0                                      ; 1E654
    move.w  d0,$40(a6)                                  ; 1E656 vel_x
    move.w  d0,$44(a6)                                  ; 1E65A alvo_vel_x
    move.w  d0,$46(a6)                                  ; 1E65E vel_z
    move.w  d0,$4a(a6)                                  ; 1E662 alvo_vel_z
    moveq   #-$69,d0                                    ; 1E666
    jmp     toca_som.l                                  ; 1E668

maca_2_estado_13_levantando:
    tst.b   $23(a6)                                     ; 1E66E passo_do_script
    bne.w   loc_1E76C                                   ; 1E672
    cmpi.b  #$2,$24(a6)                                 ; 1E676 duracao_do_passo
    bne.w   loc_1E76C                                   ; 1E67C
    clr.b   $7b(a6)                                     ; 1E680 vulnerabilidade
    bra.w   loc_1DD56                                   ; 1E684

sub_1E688:
    move.b  #$ff,$7b(a6)                                ; 1E688 vulnerabilidade
    clr.b   $79(a6)                                     ; 1E68E golpe_recebido
    move.b  #$e,$22(a6)                                 ; 1E692 estado
    lea.l   script_1EFCE(pc),a0                         ; 1E698 script_1EFCE
    move.l  a0,$28(a6)                                  ; 1E69C script
    clr.b   $23(a6)                                     ; 1E6A0 passo_do_script
    move.b  #$1,$24(a6)                                 ; 1E6A4 duracao_do_passo
    moveq   #$0,d0                                      ; 1E6AA
    move.w  d0,$40(a6)                                  ; 1E6AC vel_x
    move.w  d0,$44(a6)                                  ; 1E6B0 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 1E6B4 vel_z
    move.w  d0,$4a(a6)                                  ; 1E6B8 alvo_vel_z
    moveq   #-$69,d0                                    ; 1E6BC
    jmp     toca_som.l                                  ; 1E6BE

maca_2_estado_14_morrendo:
    tst.b   $23(a6)                                     ; 1E6C4 passo_do_script
    beq.w   loc_1E76C                                   ; 1E6C8
    bsr.b   sub_1E6D0                                   ; 1E6CC
    bra.b   maca_2_estado_15_sumindo                    ; 1E6CE

sub_1E6D0:
    move.b  #$ff,$7b(a6)                                ; 1E6D0 vulnerabilidade
    clr.b   $79(a6)                                     ; 1E6D6 golpe_recebido
    move.b  #$f,$22(a6)                                 ; 1E6DA estado
    lea.l   script_1EFF2(pc),a0                         ; 1E6E0 script_1EFF2
    move.l  a0,$28(a6)                                  ; 1E6E4 script
    clr.b   $23(a6)                                     ; 1E6E8 passo_do_script
    move.b  #$1,$24(a6)                                 ; 1E6EC duracao_do_passo
    moveq   #$0,d0                                      ; 1E6F2
    move.w  d0,$40(a6)                                  ; 1E6F4 vel_x
    move.w  d0,$44(a6)                                  ; 1E6F8 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 1E6FC vel_z
    move.w  d0,$4a(a6)                                  ; 1E700 alvo_vel_z
    subq.w  #$1,$ed5a.w                                 ; 1E704 inimigos_vivos
    move.b  $b(a6),$3f(a6)                              ; 1E708 paleta; variante
    move.b  #$1e,$26(a6)                                ; 1E70E temporizador
    rts                                                 ; 1E714

maca_2_estado_15_sumindo:
    btst.b  #$3,$0.w(a6)                                ; 1E716 flags
    beq.b   loc_1E758                                   ; 1E71C
    tst.b   $26(a6)                                     ; 1E71E temporizador
    beq.w   loc_1E76C                                   ; 1E722
    subq.b  #$1,$26(a6)                                 ; 1E726 temporizador
    bne.b   loc_1E734                                   ; 1E72A
    move.b  #$97,$b(a6)                                 ; 1E72C paleta
    bra.b   loc_1E748                                   ; 1E732
loc_1E734:
    move.b  $3f(a6),$b(a6)                              ; 1E734 variante; paleta
    btst.b  #$0,$26(a6)                                 ; 1E73A temporizador
    bne.b   loc_1E748                                   ; 1E740
    move.b  #$0,$b(a6)                                  ; 1E742 paleta
loc_1E748:
    jsr     libera_paleta.l                             ; 1E748 Libera a linha de paleta do objeto.
    jsr     aloca_paleta.l                              ; 1E74E Procura ou carrega a paleta +$0B numa das linhas do hardware.
    bra.w   loc_1E76C                                   ; 1E754
loc_1E758:
    clr.b   $7b(a6)                                     ; 1E758 vulnerabilidade
    clr.w   $0.w(a6)                                    ; 1E75C flags
    jsr     libera_paleta.l                             ; 1E760 Libera a linha de paleta do objeto.
    jmp     oculta_sprite.l                             ; 1E766
loc_1E76C:
    jsr     acelera_x.l                                 ; 1E76C Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z.l                                 ; 1E772 Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade.l                                 ; 1E778 Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao.l                           ; 1E77E Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     colisao_cenario.l                           ; 1E784 Compara com o mapa de alturas.
    jsr     ia_distancias.l                             ; 1E78A Distancia ao quadrado ate cada jogador e escolha do alvo.
    jsr     ia_montaria_livre.l                         ; 1E790 Procura montaria sem dono mais proxima que o jogador.
    jsr     script_com_caixa_salvando.l                 ; 1E796 Salva a posicao base e cai em $BD66.
    jsr     toca_som_do_golpe.l                         ; 1E79C Toca +$3E no segundo passo do script.
    cmpi.b  #$17,$22(a6)                                ; 1E7A2 estado
    beq.b   loc_1E7CC                                   ; 1E7A8
    jsr     sub_0ADB2.l                                 ; 1E7AA
    tst.b   d0                                          ; 1E7B0
    beq.b   loc_1E7DA                                   ; 1E7B2
    cmpi.b  #$10,$22(a6)                                ; 1E7B4 estado
    bne.b   loc_1E7CC                                   ; 1E7BA
    move.b  #$11,$22(a6)                                ; 1E7BC estado
    lea.l   script_1EBE2(pc),a0                         ; 1E7C2 script_1EBE2
    move.l  a0,$28(a6)                                  ; 1E7C6 script
    bra.b   loc_1E7DA                                   ; 1E7CA
loc_1E7CC:
    cmpi.b  #$3,$22(a6)                                 ; 1E7CC estado
    bne.b   loc_1E7DA                                   ; 1E7D2
    move.b  #$1,$25(a6)                                 ; 1E7D4
loc_1E7DA:
    jmp     desenha_base_centro.l                       ; 1E7DA
    cmpi.b  #$e,$22(a6)                                 ; 1E7E0 estado
    bne.b   loc_1E7F6                                   ; 1E7E6
    btst.b  #$0,$24(a6)                                 ; 1E7E8 duracao_do_passo
    beq.b   loc_1E7F6                                   ; 1E7EE
    jmp     oculta_sprite.l                             ; 1E7F0
loc_1E7F6:
    jmp     desenha_base_centro.l                       ; 1E7F6
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 1E7FC
    dc.w    $4E71,$4E71,$4E71,$4E71                     ; 1E80C
loc_1E814:
    dc.w    $5100,$3100,$4100,$2100,$0400,$3900,$2900,$4900; 1E814
tabela_de_estados_maca_2:
    dc.l    maca_2_estado_00_parado
    dc.l    maca_2_estado_01_perseguindo
    dc.l    maca_2_estado_02_investida
    dc.l    maca_2_estado_03_salto_da_investida
    dc.l    maca_2_estado_04_salto_de_degrau
    dc.l    maca_2_estado_04_salto_de_degrau
    dc.l    maca_2_estado_06_atingido_1
    dc.l    maca_2_estado_06_atingido_1
    dc.l    maca_2_estado_06_atingido_1
    dc.l    maca_2_estado_06_atingido_1
    dc.l    maca_2_estado_10_derrubado_1
    dc.l    maca_2_estado_10_derrubado_1
    dc.l    maca_2_estado_12_arremessado
    dc.l    maca_2_estado_13_levantando
    dc.l    maca_2_estado_14_morrendo
    dc.l    maca_2_estado_15_sumindo
    dc.l    maca_2_estado_16_ataque_1
    dc.l    maca_2_estado_16_ataque_1
    dc.l    maca_2_estado_16_ataque_1
    dc.l    maca_2_estado_16_ataque_1
    dc.l    maca_2_estado_16_ataque_1
    dc.l    maca_2_estado_16_ataque_1
    dc.l    maca_2_estado_16_ataque_1
    dc.l    maca_2_estado_16_ataque_1
    dc.l    maca_2_estado_16_ataque_1
    dc.l    maca_2_estado_25_pulo_contra_montado
    dc.l    maca_2_estado_26_sem_uso
tabela_de_reacoes_maca_2:
    dc.l    maca_2_reacao_00
    dc.l    maca_2_reacao_01
    dc.l    maca_2_reacao_02
    dc.l    maca_2_reacao_03
    dc.l    maca_2_reacao_04
    dc.l    maca_2_reacao_04
    dc.l    maca_2_reacao_06
    dc.l    maca_2_reacao_06
    dc.l    maca_2_reacao_06
    dc.l    maca_2_reacao_06
    dc.l    maca_2_reacao_06
tabela_de_alcance_dos_golpes_maca_2:
    dc.w    $0001,$EB18,$0001,$EC7C,$0001,$ECE6,$0001,$ECE6; 1E8BC
    dc.w    $0001,$ECE6,$0001,$ECE6,$0001,$ECE6         ; 1E8CC
tabela_de_golpes_maca_2:
    dc.l    maca_2_golpe_0
    dc.l    maca_2_golpe_1
    dc.l    maca_2_golpe_2
    dc.l    maca_2_golpe_2
    dc.l    maca_2_golpe_2
    dc.l    maca_2_golpe_2
    dc.l    maca_2_golpe_2
    dc.w    $0000,$00FF,$0000,$0000                     ; 1E8F4
script_1E8FC:
* script de 12 bytes por passo, 2 passos
    dc.w    2
    dc.b    $10,$01,$00,$02,$00,$02,$F1,$03,$C6,$FC,$03,$D9     ; dur 16 dx 2 dy 2 quadro 985
    dc.b    $20,$01,$00,$04,$00,$02,$ED,$FF,$C6,$FC,$03,$DA     ; dur 32 dx 4 dy 2 quadro 986
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1E916
script_1E920:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $07,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C0     ; dur 7 dx 7 dy 11 quadro 960
    dc.b    $07,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C1     ; dur 7 dx 7 dy 11 quadro 961
    dc.b    $07,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C2     ; dur 7 dx 7 dy 11 quadro 962
    dc.b    $07,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C3     ; dur 7 dx 7 dy 11 quadro 963
    dc.b    $07,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C4     ; dur 7 dx 7 dy 11 quadro 964
    dc.b    $07,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C5     ; dur 7 dx 7 dy 11 quadro 965
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1E96A
script_1E974:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $07,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C5     ; dur 7 dx 7 dy 11 quadro 965
    dc.b    $07,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C4     ; dur 7 dx 7 dy 11 quadro 964
    dc.b    $07,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C3     ; dur 7 dx 7 dy 11 quadro 963
    dc.b    $07,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C2     ; dur 7 dx 7 dy 11 quadro 962
    dc.b    $07,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C1     ; dur 7 dx 7 dy 11 quadro 961
    dc.b    $07,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C0     ; dur 7 dx 7 dy 11 quadro 960
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1E9BE
script_1E9C8:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $07,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$C6     ; dur 7 dx 2 dy 9 quadro 966
    dc.b    $07,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$C7     ; dur 7 dx 2 dy 9 quadro 967
    dc.b    $07,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$C8     ; dur 7 dx 2 dy 9 quadro 968
    dc.b    $07,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$C9     ; dur 7 dx 2 dy 9 quadro 969
    dc.b    $07,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$CA     ; dur 7 dx 2 dy 9 quadro 970
    dc.b    $07,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$CB     ; dur 7 dx 2 dy 9 quadro 971
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1EA12
script_1EA1C:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $07,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$CB     ; dur 7 dx 2 dy 9 quadro 971
    dc.b    $07,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$CA     ; dur 7 dx 2 dy 9 quadro 970
    dc.b    $07,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$C9     ; dur 7 dx 2 dy 9 quadro 969
    dc.b    $07,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$C8     ; dur 7 dx 2 dy 9 quadro 968
    dc.b    $07,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$C7     ; dur 7 dx 2 dy 9 quadro 967
    dc.b    $07,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$C6     ; dur 7 dx 2 dy 9 quadro 966
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1EA66
script_1EA70:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $06,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D2     ; dur 6 dx 2 dy 0 quadro 978
    dc.b    $06,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D3     ; dur 6 dx 2 dy 0 quadro 979
    dc.b    $06,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D4     ; dur 6 dx 2 dy 0 quadro 980
    dc.b    $06,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D5     ; dur 6 dx 2 dy 0 quadro 981
    dc.b    $06,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D6     ; dur 6 dx 2 dy 0 quadro 982
    dc.b    $06,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D7     ; dur 6 dx 2 dy 0 quadro 983
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1EABA
script_1EAC4:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $04,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D2     ; dur 4 dx 2 dy 0 quadro 978
    dc.b    $04,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D3     ; dur 4 dx 2 dy 0 quadro 979
    dc.b    $04,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D4     ; dur 4 dx 2 dy 0 quadro 980
    dc.b    $04,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D5     ; dur 4 dx 2 dy 0 quadro 981
    dc.b    $04,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D6     ; dur 4 dx 2 dy 0 quadro 982
    dc.b    $04,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D7     ; dur 4 dx 2 dy 0 quadro 983
    dc.w    $FFFF,$0102,$0005,$FA1C,$CCF0               ; 1EB0E
script_1EB18:
* script de 12 bytes por passo, 12 passos
    dc.w    12
    dc.b    $0A,$01,$FF,$F7,$00,$02,$07,$19,$C6,$FC,$03,$F1     ; dur 10 dx -9 dy 2 quadro 1009
    dc.b    $02,$01,$00,$02,$00,$02,$F1,$03,$C6,$FC,$03,$D9     ; dur 2 dx 2 dy 2 quadro 985
    dc.b    $02,$01,$FF,$F8,$00,$02,$05,$17,$C6,$FC,$03,$F1     ; dur 2 dx -8 dy 2 quadro 1009
    dc.b    $0C,$01,$FF,$F8,$00,$02,$05,$17,$C6,$FC,$03,$F1     ; dur 12 dx -8 dy 2 quadro 1009
    dc.b    $04,$01,$00,$03,$00,$02,$EF,$01,$C6,$FC,$03,$F2     ; dur 4 dx 3 dy 2 quadro 1010
    dc.b    $01,$01,$00,$08,$00,$02,$E5,$F7,$C6,$FC,$03,$F3     ; dur 1 dx 8 dy 2 quadro 1011
    dc.b    $03,$01,$00,$08,$00,$02,$E5,$F7,$C6,$FC,$03,$F3     ; dur 3 dx 8 dy 2 quadro 1011
    dc.b    $03,$01,$FF,$FA,$00,$02,$01,$13,$C6,$FC,$03,$F4     ; dur 3 dx -6 dy 2 quadro 1012
    dc.b    $03,$01,$FF,$FA,$00,$02,$01,$13,$C6,$FC,$03,$F4     ; dur 3 dx -6 dy 2 quadro 1012
    dc.b    $03,$01,$00,$08,$00,$02,$E5,$F7,$C6,$FC,$03,$F3     ; dur 3 dx 8 dy 2 quadro 1011
    dc.b    $04,$01,$00,$03,$00,$02,$EF,$01,$C6,$FC,$03,$F2     ; dur 4 dx 3 dy 2 quadro 1010
    dc.b    $04,$01,$FF,$F7,$00,$02,$07,$19,$C6,$FC,$03,$F1     ; dur 4 dx -9 dy 2 quadro 1009
    dc.w    $8000,$0000,$83FF,$14EF,$8400,$F2D3,$8000,$0000; 1EBAA
    dc.w    $8401,$04C7,$8402,$13E6,$8402,$13E6,$8404,$01F0; 1EBBA
    dc.w    $8404,$01F0,$8000,$0000,$8000,$0000,$8000,$0000; 1EBCA
    dc.w    $0102,$0005,$FA1C,$CCF0                     ; 1EBDA
script_1EBE2:
* script de 12 bytes por passo, 9 passos
    dc.w    9
    dc.b    $1E,$01,$FF,$F8,$00,$02,$05,$17,$C6,$FC,$03,$F5     ; dur 30 dx -8 dy 2 quadro 1013
    dc.b    $02,$01,$00,$02,$00,$02,$F1,$03,$C6,$FC,$03,$D9     ; dur 2 dx 2 dy 2 quadro 985
    dc.b    $02,$01,$FF,$F8,$00,$02,$05,$17,$C6,$FC,$03,$F1     ; dur 2 dx -8 dy 2 quadro 1009
    dc.b    $0C,$01,$FF,$F8,$00,$02,$05,$17,$C6,$FC,$03,$F1     ; dur 12 dx -8 dy 2 quadro 1009
    dc.b    $04,$01,$00,$03,$00,$02,$EF,$01,$C6,$FC,$03,$F2     ; dur 4 dx 3 dy 2 quadro 1010
    dc.b    $01,$01,$00,$08,$00,$02,$E5,$F7,$C6,$FC,$03,$F3     ; dur 1 dx 8 dy 2 quadro 1011
    dc.b    $03,$01,$00,$08,$00,$02,$E5,$F7,$C6,$FC,$03,$F3     ; dur 3 dx 8 dy 2 quadro 1011
    dc.b    $04,$01,$FF,$FA,$00,$02,$01,$13,$C6,$FC,$03,$F4     ; dur 4 dx -6 dy 2 quadro 1012
    dc.b    $04,$01,$FF,$F8,$00,$02,$05,$17,$C6,$FC,$03,$F5     ; dur 4 dx -8 dy 2 quadro 1013
    dc.w    $8000,$0000,$83FF,$14EF,$8400,$F2D3,$8000,$0000; 1EC50
    dc.w    $8401,$04C7,$8402,$13E6,$8402,$13E6,$8404,$01F0; 1EC60
    dc.w    $8405,$F4ED,$0202,$0003,$FA1C,$CFEF         ; 1EC70
script_1EC7C:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $1E,$01,$00,$02,$00,$02,$F1,$03,$C6,$FC,$03,$D9     ; dur 30 dx 2 dy 2 quadro 985
    dc.b    $08,$01,$FF,$FA,$00,$02,$01,$13,$C6,$FC,$03,$F6     ; dur 8 dx -6 dy 2 quadro 1014
    dc.b    $04,$01,$FF,$FF,$00,$02,$F7,$09,$C6,$FC,$03,$F7     ; dur 4 dx -1 dy 2 quadro 1015
    dc.b    $01,$01,$00,$0A,$00,$02,$E1,$F3,$C6,$FC,$03,$F8     ; dur 1 dx 10 dy 2 quadro 1016
    dc.b    $03,$01,$00,$0A,$00,$02,$E1,$F3,$C6,$FC,$03,$F8     ; dur 3 dx 10 dy 2 quadro 1016
    dc.b    $04,$01,$00,$02,$00,$02,$F1,$03,$C6,$FC,$03,$D9     ; dur 4 dx 2 dy 2 quadro 985
    dc.w    $8000,$0000,$8406,$F0D4,$8407,$05D4,$8408,$0EE7; 1ECC6
    dc.w    $8408,$0EE7,$8000,$0000,$0504,$0004,$FA1C,$D1E2; 1ECD6
script_1ECE6:
* script de 12 bytes por passo, 9 passos
    dc.w    9
    dc.b    $04,$01,$00,$02,$00,$02,$F1,$03,$C6,$FC,$03,$D9     ; dur 4 dx 2 dy 2 quadro 985
    dc.b    $02,$01,$00,$02,$00,$02,$F1,$03,$C6,$FC,$03,$D9     ; dur 2 dx 2 dy 2 quadro 985
    dc.b    $04,$01,$00,$00,$00,$02,$F5,$07,$C6,$FC,$03,$F9     ; dur 4 dx 0 dy 2 quadro 1017
    dc.b    $03,$01,$FF,$F6,$00,$02,$09,$1B,$C6,$FC,$03,$FA     ; dur 3 dx -10 dy 2 quadro 1018
    dc.b    $01,$01,$00,$0A,$00,$02,$E1,$F3,$C6,$FC,$03,$FB     ; dur 1 dx 10 dy 2 quadro 1019
    dc.b    $03,$01,$00,$0A,$00,$02,$E1,$F3,$C6,$FC,$03,$FB     ; dur 3 dx 10 dy 2 quadro 1019
    dc.b    $04,$01,$FF,$FC,$00,$02,$FD,$0F,$C6,$FC,$03,$FC     ; dur 4 dx -4 dy 2 quadro 1020
    dc.b    $04,$01,$FF,$FA,$00,$02,$01,$13,$C6,$FC,$03,$FD     ; dur 4 dx -6 dy 2 quadro 1021
    dc.b    $05,$01,$FF,$FC,$00,$02,$FD,$0F,$C6,$FC,$03,$FE     ; dur 5 dx -4 dy 2 quadro 1022
    dc.w    $8000,$0000,$8000,$0000,$8000,$0000,$8409,$F2E0; 1ED54
    dc.w    $840A,$0DDA,$840A,$0DDA,$840B,$16E5,$840C,$FEDF; 1ED64
    dc.w    $840D,$EFD7                                 ; 1ED74
loc_1ED78:
    dc.w    $0504,$0000,$0015,$E4F2                     ; 1ED78
script_1ED80:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $08,$01,$00,$00,$00,$00,$F5,$07,$CA,$00,$03,$D8     ; dur 8 dx 0 dy 0 quadro 984
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1ED8E
script_1ED98:
* script de 12 bytes por passo, 5 passos
    dc.w    5
    dc.b    $08,$01,$00,$06,$00,$02,$EF,$01,$C8,$FE,$03,$DD     ; dur 8 dx 6 dy 2 quadro 989
    dc.b    $04,$01,$00,$06,$00,$02,$EF,$01,$C8,$FE,$03,$DE     ; dur 4 dx 6 dy 2 quadro 990
    dc.b    $3C,$01,$FF,$FD,$00,$02,$F8,$0A,$C8,$FE,$03,$DF     ; dur 60 dx -3 dy 2 quadro 991
    dc.b    $3C,$01,$00,$09,$00,$00,$EC,$FE,$CA,$00,$03,$E0     ; dur 60 dx 9 dy 0 quadro 992
    dc.b    $08,$01,$00,$06,$00,$02,$EF,$01,$C8,$FE,$03,$DD     ; dur 8 dx 6 dy 2 quadro 989
    dc.w    $FFFF,$0504,$0004,$001C,$BD00               ; 1EDD6
script_1EDE0:
* script de 12 bytes por passo, 7 passos
    dc.w    7
    dc.b    $08,$01,$00,$06,$00,$02,$EF,$01,$C8,$FE,$03,$DD     ; dur 8 dx 6 dy 2 quadro 989
    dc.b    $04,$01,$00,$06,$00,$02,$EF,$01,$C8,$FE,$03,$DE     ; dur 4 dx 6 dy 2 quadro 990
    dc.b    $10,$01,$FF,$FD,$00,$02,$F8,$0A,$C8,$FE,$03,$DF     ; dur 16 dx -3 dy 2 quadro 991
    dc.b    $04,$01,$00,$09,$00,$00,$EC,$FE,$CA,$00,$03,$E0     ; dur 4 dx 9 dy 0 quadro 992
    dc.b    $04,$01,$00,$08,$00,$00,$ED,$FF,$CA,$00,$03,$E1     ; dur 4 dx 8 dy 0 quadro 993
    dc.b    $FF,$01,$00,$08,$00,$00,$ED,$FF,$CA,$00,$03,$E1     ; dur 255 dx 8 dy 0 quadro 993
    dc.b    $FF,$01,$00,$08,$00,$00,$ED,$FF,$CA,$00,$03,$E1     ; dur 255 dx 8 dy 0 quadro 993
    dc.w    $8000,$0000,$8000,$0000,$8000,$0000,$841E,$FFC4; 1EE36
    dc.w    $841F,$16F8,$8000,$0000,$8000,$0000,$0000,$00FF; 1EE46
    dc.w    $0000,$0000                                 ; 1EE56
script_1EE5A:
* script de 12 bytes por passo, 3 passos
    dc.w    3
    dc.b    $3C,$01,$00,$06,$00,$02,$EF,$01,$C8,$FE,$03,$E4     ; dur 60 dx 6 dy 2 quadro 996
    dc.b    $06,$01,$FF,$F8,$00,$02,$FD,$0F,$C8,$FE,$03,$E5     ; dur 6 dx -8 dy 2 quadro 997
    dc.b    $10,$01,$FF,$F8,$00,$02,$FD,$0F,$C8,$FE,$03,$E5     ; dur 16 dx -8 dy 2 quadro 997
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1EE80
script_1EE8A:
* script de 12 bytes por passo, 3 passos
    dc.w    3
    dc.b    $3C,$01,$00,$00,$00,$00,$F6,$0A,$D8,$00,$03,$E2     ; dur 60 dx 0 dy 0 quadro 994
    dc.b    $10,$01,$FF,$F8,$00,$02,$FD,$0F,$C8,$FE,$03,$E5     ; dur 16 dx -8 dy 2 quadro 997
    dc.b    $06,$01,$FF,$F8,$00,$02,$FD,$0F,$C8,$FE,$03,$E4     ; dur 6 dx -8 dy 2 quadro 996
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1EEB0
script_1EEBA:
* script de 12 bytes por passo, 2 passos
    dc.w    2
    dc.b    $3C,$01,$00,$00,$00,$00,$F6,$0A,$D8,$00,$03,$E2     ; dur 60 dx 0 dy 0 quadro 994
    dc.b    $10,$01,$00,$00,$00,$00,$F6,$0A,$D8,$00,$03,$E3     ; dur 16 dx 0 dy 0 quadro 995
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1EED4
script_1EEDE:
* script de 12 bytes por passo, 5 passos
    dc.w    5
    dc.b    $0C,$01,$FF,$FF,$00,$08,$01,$01,$F8,$F8,$03,$E8     ; dur 12 dx -1 dy 8 quadro 1000
    dc.b    $08,$01,$FF,$F8,$00,$02,$08,$08,$FE,$FE,$03,$E5     ; dur 8 dx -8 dy 2 quadro 997
    dc.b    $10,$01,$FF,$FD,$00,$00,$03,$03,$00,$00,$03,$E6     ; dur 16 dx -3 dy 0 quadro 998
    dc.b    $FF,$01,$00,$02,$00,$13,$FE,$FE,$ED,$ED,$03,$E7     ; dur 255 dx 2 dy 19 quadro 999
    dc.b    $FF,$01,$00,$02,$00,$13,$FE,$FE,$ED,$ED,$03,$E7     ; dur 255 dx 2 dy 19 quadro 999
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1EF1C
script_1EF26:
* script de 12 bytes por passo, 7 passos
    dc.w    7
    dc.b    $0C,$01,$FF,$E4,$00,$00,$12,$26,$D8,$00,$03,$E2     ; dur 12 dx -28 dy 0 quadro 994
    dc.b    $0C,$00,$00,$01,$FF,$EE,$FF,$FF,$12,$12,$03,$E9     ; dur 12 dx 1 dy -18 quadro 1001
    dc.b    $18,$00,$00,$07,$FF,$EE,$F9,$F9,$12,$12,$03,$EA     ; dur 24 dx 7 dy -18 quadro 1002
    dc.b    $08,$00,$FF,$F3,$FF,$DB,$0D,$0D,$25,$25,$03,$EB     ; dur 8 dx -13 dy -37 quadro 1003
    dc.b    $01,$00,$FF,$E8,$FF,$CC,$18,$18,$34,$34,$03,$EC     ; dur 1 dx -24 dy -52 quadro 1004
    dc.b    $FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$03,$EC     ; dur 255 dx 0 dy 0 quadro 1004
    dc.b    $FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$03,$EC     ; dur 255 dx 0 dy 0 quadro 1004
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1EF7C
script_1EF86:
* script de 12 bytes por passo, 5 passos
    dc.w    5
    dc.b    $08,$01,$00,$00,$00,$00,$F6,$0A,$D8,$00,$03,$E2     ; dur 8 dx 0 dy 0 quadro 994
    dc.b    $3C,$01,$FF,$FF,$00,$08,$01,$01,$F8,$F8,$03,$E8     ; dur 60 dx -1 dy 8 quadro 1000
    dc.b    $08,$01,$FF,$FC,$00,$04,$04,$04,$FC,$FC,$03,$ED     ; dur 8 dx -4 dy 4 quadro 1005
    dc.b    $08,$01,$FF,$FD,$00,$04,$03,$03,$FC,$FC,$03,$EE     ; dur 8 dx -3 dy 4 quadro 1006
    dc.b    $08,$01,$FF,$F6,$00,$04,$0A,$0A,$FC,$FC,$03,$EF     ; dur 8 dx -10 dy 4 quadro 1007
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1EFC4
script_1EFCE:
* script de 12 bytes por passo, 2 passos
    dc.w    2
    dc.b    $01,$01,$FF,$FF,$00,$08,$01,$01,$F8,$F8,$03,$E8     ; dur 1 dx -1 dy 8 quadro 1000
    dc.b    $01,$01,$FF,$FF,$00,$08,$01,$01,$F8,$F8,$03,$E8     ; dur 1 dx -1 dy 8 quadro 1000
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1EFE8
script_1EFF2:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $3C,$01,$FF,$FF,$00,$08,$01,$01,$F8,$F8,$03,$E8     ; dur 60 dx -1 dy 8 quadro 1000
    dc.w    $FFFF,$4E71,$4E71                           ; 1F000

sub_1F006:
    bsr.b   sub_1F02C                                   ; 1F006
    move.b  #$5,$79(a6)                                 ; 1F008 golpe_recebido
    moveq   #$7e,d0                                     ; 1F00E
    jmp     cria_arma.l                                 ; 1F010

cria_objeto_1F016:
    move.b  #$10,$70(a6)                                ; 1F016 energia
    bsr.b   sub_1F02C                                   ; 1F01C
    jsr     sub_0C174.l                                 ; 1F01E
    moveq   #$7e,d0                                     ; 1F024
    jmp     cria_arma.l                                 ; 1F026

sub_1F02C:
    move.b  #$7b,$b(a6)                                 ; 1F02C paleta
    move.b  #$23,$3f(a6)                                ; 1F032 variante
    lea.l   soldado_de_maca_3(pc),a0                    ; 1F038 soldado_de_maca_3
    move.l  a0,$2(a6)                                   ; 1F03C manipulador
    lea.l   script_1FCF0(pc),a0                         ; 1F040 script_1FCF0
    move.l  a0,$28(a6)                                  ; 1F044 script
    move.w  #$f808,$52(a6)                              ; 1F048
    move.b  #$1,$24(a6)                                 ; 1F04E duracao_do_passo
    move.b  #$ff,$71(a6)                                ; 1F054
    move.b  #$13,$73(a6)                                ; 1F05A golpes_que_da
    move.b  #$7f,$72(a6)                                ; 1F060 golpes_que_recebe
    jmp     aloca_paleta.l                              ; 1F066

* Manipulador de objeto.
soldado_de_maca_3:
    tst.b   $eccc.w                                     ; 1F06C
    beq.b   loc_1F088                                   ; 1F070
    cmpi.b  #$e,$22(a6)                                 ; 1F072 estado
    beq.b   loc_1F088                                   ; 1F078
    cmpi.b  #$f,$22(a6)                                 ; 1F07A estado
    beq.b   loc_1F088                                   ; 1F080
    jmp     sub_0A83A.l                                 ; 1F082
loc_1F088:
    tst.b   $ec9f.w                                     ; 1F088 magia_em_curso
    beq.b   loc_1F0AA                                   ; 1F08C
    cmpi.b  #$e,$22(a6)                                 ; 1F08E estado
    beq.b   loc_1F0A4                                   ; 1F094
    cmpi.b  #$f,$22(a6)                                 ; 1F096 estado
    beq.b   loc_1F0A4                                   ; 1F09C
    jmp     sub_0A8A0.l                                 ; 1F09E
loc_1F0A4:
    jmp     desenha_base_centro.l                       ; 1F0A4
loc_1F0AA:
    tst.b   $64(a6)                                     ; 1F0AA espera
    beq.b   loc_1F0CC                                   ; 1F0AE
    subq.b  #$1,$64(a6)                                 ; 1F0B0 espera
    move.b  $58(a6),d0                                  ; 1F0B4 colisao
    andi.b  #$c0,d0                                     ; 1F0B8
    bne.b   loc_1F0CC                                   ; 1F0BC
    cmpi.b  #$8,$64(a6)                                 ; 1F0BE espera
    bcs.b   loc_1F0CC                                   ; 1F0C4
    move.b  #$7,$64(a6)                                 ; 1F0C6 espera
loc_1F0CC:
    jsr     restaura_posicao.l                          ; 1F0CC Volta a posicao base antes do deslocamento do script.
    jsr     ia_sorteia_temperamento.l                   ; 1F0D2 A cada 128 quadros troca +$3D.
    bclr.b  #$7,$d(a6)                                  ; 1F0D8
    tst.b   $79(a6)                                     ; 1F0DE golpe_recebido
    beq.b   loc_1F0FA                                   ; 1F0E2
    lea.l   tabela_de_reacoes_maca_3(pc),a0             ; 1F0E4 tabela_de_reacoes_maca_3
    moveq   #$0,d0                                      ; 1F0E8
    move.b  $79(a6),d0                                  ; 1F0EA golpe_recebido
    subq.w  #$1,d0                                      ; 1F0EE
    add.w   d0,d0                                       ; 1F0F0
    add.w   d0,d0                                       ; 1F0F2
    movea.l (a0,d0.w),a0                                ; 1F0F4
    jsr     (a0)                                        ; 1F0F8
loc_1F0FA:
    btst.b  #$3,$0.w(a6)                                ; 1F0FA flags
    bne.b   loc_1F12E                                   ; 1F100
    cmpi.b  #$e,$22(a6)                                 ; 1F102 estado
    beq.b   loc_1F12E                                   ; 1F108
    cmpi.b  #$f,$22(a6)                                 ; 1F10A estado
    beq.b   loc_1F12E                                   ; 1F110
    cmpi.w  #$1500,$54(a6)                              ; 1F112 altura_do_chao
    bcs.b   loc_1F12E                                   ; 1F118
    cmpi.w  #$1400,$18(a6)                              ; 1F11A y
    bcs.b   loc_1F12E                                   ; 1F120
    moveq   #$2,d1                                      ; 1F122
    jsr     ia_perde_registro.l                         ; 1F124 Libera o registro e conta a derrota.
    bsr.w   sub_1FA7C                                   ; 1F12A
loc_1F12E:
    moveq   #$0,d6                                      ; 1F12E
    moveq   #$0,d7                                      ; 1F130
    movea.w $38(a6),a4                                  ; 1F132 registro_de_ia
    lea.l   tabela_de_estados_maca_3(pc),a0             ; 1F136 tabela_de_estados_maca_3
    moveq   #$0,d0                                      ; 1F13A
    move.b  $22(a6),d0                                  ; 1F13C estado
    add.w   d0,d0                                       ; 1F140
    add.w   d0,d0                                       ; 1F142
    movea.l (a0,d0.w),a0                                ; 1F144
    jmp     (a0)                                        ; 1F148
loc_1F14A:
    move.b  #$0,$22(a6)                                 ; 1F14A estado
    lea.l   script_1FCF0(pc),a0                         ; 1F150 script_1FCF0
    move.l  a0,$28(a6)                                  ; 1F154 script
    andi.b  #$1,$23(a6)                                 ; 1F158 passo_do_script
    move.b  #$1,$24(a6)                                 ; 1F15E duracao_do_passo
    moveq   #$0,d0                                      ; 1F164
    move.w  d0,$40(a6)                                  ; 1F166 vel_x
    move.w  d0,$44(a6)                                  ; 1F16A alvo_vel_x
    move.w  d0,$46(a6)                                  ; 1F16E vel_z
    move.w  d0,$4a(a6)                                  ; 1F172 alvo_vel_z

maca_3_estado_00_parado:
    tst.w   $74(a6)                                     ; 1F176 parametro_de_aparicao
    beq.b   loc_1F1A2                                   ; 1F17A
    cmpi.w  #$1000,$74(a6)                              ; 1F17C parametro_de_aparicao
    bcs.b   loc_1F196                                   ; 1F182
    move.w  $74(a6),d0                                  ; 1F184 parametro_de_aparicao
    andi.w  #$f,d0                                      ; 1F188
    cmp.w   $ed5a.w,d0                                  ; 1F18C inimigos_vivos
    bcc.b   loc_1F19E                                   ; 1F190
    bra.w   loc_1FB60                                   ; 1F192
loc_1F196:
    subq.w  #$1,$74(a6)                                 ; 1F196 parametro_de_aparicao
    bra.w   loc_1FB60                                   ; 1F19A
loc_1F19E:
    clr.w   $74(a6)                                     ; 1F19E parametro_de_aparicao
loc_1F1A2:
    bsr.w   maca_3_estado_26_sem_uso                    ; 1F1A2
    tst.w   d3                                          ; 1F1A6
    bpl.w   loc_1F780                                   ; 1F1A8
    tst.b   $1(a4)                                      ; 1F1AC
    bne.w   loc_1F1BE                                   ; 1F1B0
    jsr     ia_montaria_livre.l                         ; 1F1B4 Procura montaria sem dono mais proxima que o jogador.
    bcc.w   loc_1FB60                                   ; 1F1BA
loc_1F1BE:
    move.b  #$1,$22(a6)                                 ; 1F1BE estado
    clr.b   $23(a6)                                     ; 1F1C4 passo_do_script
    move.b  #$1,$24(a6)                                 ; 1F1C8 duracao_do_passo
    moveq   #$20,d0                                     ; 1F1CE
    move.w  d0,$42(a6)                                  ; 1F1D0 acel_x
    move.w  d0,$48(a6)                                  ; 1F1D4 acel_z

maca_3_estado_01_perseguindo:
    bsr.w   maca_3_estado_26_sem_uso                    ; 1F1D8
    tst.w   d3                                          ; 1F1DC
    bpl.w   loc_1F780                                   ; 1F1DE
    tst.b   $1(a4)                                      ; 1F1E2
    bne.b   loc_1F24E                                   ; 1F1E6
    jsr     ia_montaria_livre.l                         ; 1F1E8 Procura montaria sem dono mais proxima que o jogador.
    bcc.w   loc_1F14A                                   ; 1F1EE
    movea.l a3,a5                                       ; 1F1F2
    moveq   #$0,d7                                      ; 1F1F4
    move.w  $2c(a5),d0                                  ; 1F1F6
    addq.w  #$4,d0                                      ; 1F1FA
    sub.w   $2c(a6),d0                                  ; 1F1FC x_base
    bcs.w   loc_1F31C                                   ; 1F200
    cmpi.w  #$8,d0                                      ; 1F204
    bcc.w   loc_1F31C                                   ; 1F208
    move.w  $30(a5),d0                                  ; 1F20C
    addq.w  #$2,d0                                      ; 1F210
    sub.w   $30(a6),d0                                  ; 1F212 z_base
    bcs.w   loc_1F31C                                   ; 1F216
    cmpi.w  #$4,d0                                      ; 1F21A
    bcc.w   loc_1F31C                                   ; 1F21E
    bset.b  #$2,$0.w(a5)                                ; 1F222
    move.b  $70(a6),$f0(a5)                             ; 1F228 energia
    move.b  $3f(a6),$bf(a5)                             ; 1F22E variante
    move.b  $b(a6),$8b(a5)                              ; 1F234 paleta
    clr.b   $7b(a6)                                     ; 1F23A vulnerabilidade
    clr.w   $0.w(a6)                                    ; 1F23E flags
    jsr     libera_paleta.l                             ; 1F242 Libera a linha de paleta do objeto.
    jmp     oculta_sprite.l                             ; 1F248
loc_1F24E:
    cmpi.b  #$1,$24(a6)                                 ; 1F24E duracao_do_passo
    bne.w   loc_1FB60                                   ; 1F254
    move.b  $8(a6),d0                                   ; 1F258 numero_do_slot
    lea.l   $c000.w,a5                                  ; 1F25C objetos
    move.w  #$ffd8,d7                                   ; 1F260
    cmp.b   $ed5c.w,d0                                  ; 1F264 vaga_p1_esquerda
    beq.w   loc_1F31C                                   ; 1F268
    move.w  #$28,d7                                     ; 1F26C
    cmp.b   $ed5d.w,d0                                  ; 1F270 vaga_p1_direita
    beq.w   loc_1F31C                                   ; 1F274
    lea.l   $c200.w,a5                                  ; 1F278 objeto_jogador2
    move.w  #$ffd8,d7                                   ; 1F27C
    cmp.b   $ed5e.w,d0                                  ; 1F280 vaga_p2_esquerda
    beq.w   loc_1F31C                                   ; 1F284
    move.w  #$28,d7                                     ; 1F288
    cmp.b   $ed5f.w,d0                                  ; 1F28C vaga_p2_direita
    beq.w   loc_1F31C                                   ; 1F290
    moveq   #$0,d7                                      ; 1F294
    move.w  #$2,d0                                      ; 1F296
    move.w  #$6,d3                                      ; 1F29A
    lea.l   $ed5c.w,a0                                  ; 1F29E vaga_p1_esquerda
    lea.l   $c200.w,a3                                  ; 1F2A2 objeto_jogador2
    lea.l   $c000.w,a5                                  ; 1F2A6 objetos
    cmpi.b  #$2,$1(a4)                                  ; 1F2AA
    beq.b   loc_1F2C6                                   ; 1F2B0
    move.w  #$6,d0                                      ; 1F2B2
    move.w  #$2,d3                                      ; 1F2B6
    lea.l   $ed5e.w,a0                                  ; 1F2BA vaga_p2_esquerda
    lea.l   $c000.w,a3                                  ; 1F2BE objetos
    lea.l   $c200.w,a5                                  ; 1F2C2 objeto_jogador2
loc_1F2C6:
    tst.w   (a4,d0.w)                                   ; 1F2C6
    bmi.b   loc_1F2D4                                   ; 1F2CA
    tst.b   (a0)+                                       ; 1F2CC
    beq.b   loc_1F31C                                   ; 1F2CE
    tst.b   (a0)+                                       ; 1F2D0
    beq.b   loc_1F31C                                   ; 1F2D2
loc_1F2D4:
    movea.l a3,a5                                       ; 1F2D4
    move.w  $2c(a5),d1                                  ; 1F2D6
    sub.w   $2c(a6),d1                                  ; 1F2DA x_base
    move.w  $30(a5),d2                                  ; 1F2DE
    sub.w   $30(a6),d2                                  ; 1F2E2 z_base
    move.l  (a4,d3.w),d0                                ; 1F2E6
    lea.l   loc_1FC08(pc),a1                            ; 1F2EA
    moveq   #$0,d3                                      ; 1F2EE
    move.b  $3d(a6),d3                                  ; 1F2F0 temperamento
    add.w   d3,d3                                       ; 1F2F4
    add.b   $8(a6),d3                                   ; 1F2F6 numero_do_slot
    andi.w  #$e,d3                                      ; 1F2FA
    move.w  (a1,d3.w),d3                                ; 1F2FE
    sub.l   d0,d3                                       ; 1F302
    bcs.b   loc_1F37A                                   ; 1F304
    neg.w   d1                                          ; 1F306
    neg.w   d2                                          ; 1F308
    cmpi.w  #$200,d3                                    ; 1F30A
    bcc.b   loc_1F37A                                   ; 1F30E
    clr.w   $44(a6)                                     ; 1F310 alvo_vel_x
    clr.w   $4a(a6)                                     ; 1F314 alvo_vel_z
    bra.w   loc_1F43A                                   ; 1F318
loc_1F31C:
    move.w  $2c(a5),d1                                  ; 1F31C
    add.w   d7,d1                                       ; 1F320
    sub.w   $2c(a6),d1                                  ; 1F322 x_base
    move.w  $30(a5),d2                                  ; 1F326
    tst.w   d7                                          ; 1F32A
    bne.b   loc_1F334                                   ; 1F32C
    bset.b  #$7,$d(a6)                                  ; 1F32E
loc_1F334:
    sub.w   $30(a6),d2                                  ; 1F334 z_base
    move.w  d2,d3                                       ; 1F338
    bpl.b   loc_1F33E                                   ; 1F33A
    neg.w   d3                                          ; 1F33C
loc_1F33E:
    cmpi.w  #$3,d3                                      ; 1F33E
    bcc.b   loc_1F37A                                   ; 1F342
    tst.w   d7                                          ; 1F344
    beq.b   loc_1F37A                                   ; 1F346
    bpl.b   loc_1F350                                   ; 1F348
    move.w  d1,d3                                       ; 1F34A
    bmi.b   loc_1F37A                                   ; 1F34C
    bra.b   loc_1F356                                   ; 1F34E
loc_1F350:
    move.w  d1,d3                                       ; 1F350
    bpl.b   loc_1F37A                                   ; 1F352
    neg.w   d3                                          ; 1F354
loc_1F356:
    cmpi.w  #$60,d3                                     ; 1F356
    bcs.b   loc_1F37A                                   ; 1F35A
    tst.b   $64(a6)                                     ; 1F35C espera
    bne.b   loc_1F37A                                   ; 1F360
    move.w  $ed32.w,d4                                  ; 1F362 camera_x
    addi.w  #$a0,d4                                     ; 1F366
    sub.w   $2c(a6),d4                                  ; 1F36A x_base
    bpl.b   loc_1F372                                   ; 1F36E
    neg.w   d4                                          ; 1F370
loc_1F372:
    cmpi.w  #$80,d4                                     ; 1F372
    bcs.w   loc_1F516                                   ; 1F376
loc_1F37A:
    moveq   #$0,d6                                      ; 1F37A
    tst.w   d7                                          ; 1F37C
    bmi.b   loc_1F386                                   ; 1F37E
    bne.b   loc_1F392                                   ; 1F380
    tst.w   d1                                          ; 1F382
    bpl.b   loc_1F392                                   ; 1F384
loc_1F386:
    bsr.b   sub_1F3A4                                   ; 1F386
    tst.w   d0                                          ; 1F388
    bmi.w   loc_1F500                                   ; 1F38A
    bra.w   loc_1F43A                                   ; 1F38E
loc_1F392:
    neg.w   d1                                          ; 1F392
    bsr.b   sub_1F3A4                                   ; 1F394
    tst.w   d0                                          ; 1F396
    bmi.w   loc_1F500                                   ; 1F398
    neg.w   $44(a6)                                     ; 1F39C alvo_vel_x
    bra.w   loc_1F43A                                   ; 1F3A0

sub_1F3A4:
    tst.w   d1                                          ; 1F3A4
    bpl.b   sub_1F3EE                                   ; 1F3A6
    tst.b   $64(a6)                                     ; 1F3A8 espera
    beq.b   loc_1F3B8                                   ; 1F3AC
    bsr.w   sub_1F3EE                                   ; 1F3AE
    neg.w   $44(a6)                                     ; 1F3B2 alvo_vel_x
    rts                                                 ; 1F3B6
loc_1F3B8:
    neg.w   d1                                          ; 1F3B8
    cmpi.w  #$10,d1                                     ; 1F3BA
    bcc.b   loc_1F3CE                                   ; 1F3BE
    tst.w   d7                                          ; 1F3C0
    beq.b   loc_1F3CE                                   ; 1F3C2
    tst.w   d2                                          ; 1F3C4
    beq.b   sub_1F3EE                                   ; 1F3C6
    bset.b  #$1,d6                                      ; 1F3C8
    bra.b   loc_1F3F2                                   ; 1F3CC
loc_1F3CE:
    bset.b  #$1,d6                                      ; 1F3CE
    move.w  d2,d3                                       ; 1F3D2
    bpl.b   loc_1F3D8                                   ; 1F3D4
    neg.w   d3                                          ; 1F3D6
loc_1F3D8:
    tst.b   d7                                          ; 1F3D8
    beq.b   loc_1F3F2                                   ; 1F3DA
    cmpi.w  #$10,d3                                     ; 1F3DC
    bcs.b   loc_1F3EA                                   ; 1F3E0
    cmpi.w  #$80,d1                                     ; 1F3E2
    bcc.b   loc_1F436                                   ; 1F3E6
    bra.b   loc_1F402                                   ; 1F3E8
loc_1F3EA:
    neg.w   d2                                          ; 1F3EA
    bra.b   loc_1F3F6                                   ; 1F3EC

sub_1F3EE:
    bset.b  #$0,d6                                      ; 1F3EE
loc_1F3F2:
    tst.w   d2                                          ; 1F3F2
    beq.b   loc_1F402                                   ; 1F3F4
loc_1F3F6:
    bpl.b   loc_1F3FE                                   ; 1F3F6
    bset.b  #$2,d6                                      ; 1F3F8
    bra.b   loc_1F402                                   ; 1F3FC
loc_1F3FE:
    bset.b  #$3,d6                                      ; 1F3FE
loc_1F402:
    lea.l   loc_198A4.l,a0                              ; 1F402
    andi.w  #$f,d6                                      ; 1F408
    add.w   d6,d6                                       ; 1F40C
    add.w   d6,d6                                       ; 1F40E
    adda.w  d6,a0                                       ; 1F410
    move.w  (a0)+,d0                                    ; 1F412
    move.w  (a0)+,d6                                    ; 1F414
    btst.b  #$3,$0.w(a6)                                ; 1F416 flags
    bne.b   loc_1F426                                   ; 1F41C
    add.w   d0,d0                                       ; 1F41E
    add.w   d0,d0                                       ; 1F420
    add.w   d6,d6                                       ; 1F422
    add.w   d6,d6                                       ; 1F424
loc_1F426:
    add.w   d0,d0                                       ; 1F426
    add.w   d6,d6                                       ; 1F428
    move.w  d0,$44(a6)                                  ; 1F42A alvo_vel_x
    move.w  d6,$4a(a6)                                  ; 1F42E alvo_vel_z
    moveq   #$0,d0                                      ; 1F432
    rts                                                 ; 1F434
loc_1F436:
    moveq   #-$1,d0                                     ; 1F436
    rts                                                 ; 1F438
loc_1F43A:
    move.b  $58(a6),d0                                  ; 1F43A colisao
    andi.w  #$c0,d0                                     ; 1F43E
    beq.b   loc_1F45E                                   ; 1F442
    move.w  $40(a6),d1                                  ; 1F444 vel_x
    btst.b  #$6,d0                                      ; 1F448
    bne.b   loc_1F450                                   ; 1F44C
    neg.w   d1                                          ; 1F44E
loc_1F450:
    tst.w   d1                                          ; 1F450
    bmi.b   loc_1F45E                                   ; 1F452
    cmpi.w  #$41,$66(a6)                                ; 1F454 altura_do_degrau
    bcs.w   loc_1F624                                   ; 1F45A
loc_1F45E:
    moveq   #$0,d1                                      ; 1F45E
    move.w  $2c(a5),d0                                  ; 1F460
    sub.w   $2c(a6),d0                                  ; 1F464 x_base
    beq.b   loc_1F48C                                   ; 1F468
    tst.w   d0                                          ; 1F46A
    bpl.b   loc_1F47E                                   ; 1F46C
    bset.b  #$7,$c(a6)                                  ; 1F46E direcao(b7)/costas(b4)
    tst.w   $44(a6)                                     ; 1F474 alvo_vel_x
    bmi.b   loc_1F48C                                   ; 1F478
    moveq   #$1,d1                                      ; 1F47A
    bra.b   loc_1F48C                                   ; 1F47C
loc_1F47E:
    bclr.b  #$7,$c(a6)                                  ; 1F47E direcao(b7)/costas(b4)
    tst.w   $44(a6)                                     ; 1F484 alvo_vel_x
    bpl.b   loc_1F48C                                   ; 1F488
    moveq   #$1,d1                                      ; 1F48A
loc_1F48C:
    bset.b  #$4,$c(a6)                                  ; 1F48C direcao(b7)/costas(b4)
    move.w  $30(a5),d0                                  ; 1F492
    addq.w  #$4,d0                                      ; 1F496
    sub.w   $30(a6),d0                                  ; 1F498 z_base
    bpl.b   loc_1F4A4                                   ; 1F49C
    bclr.b  #$4,$c(a6)                                  ; 1F49E direcao(b7)/costas(b4)
loc_1F4A4:
    btst.b  #$4,$c(a6)                                  ; 1F4A4 direcao(b7)/costas(b4)
    beq.b   loc_1F4C0                                   ; 1F4AA
    lea.l   script_1FD14(pc),a0                         ; 1F4AC script_1FD14
    tst.w   $4a(a6)                                     ; 1F4B0 alvo_vel_z
    bmi.b   loc_1F4BA                                   ; 1F4B4
    tst.w   d1                                          ; 1F4B6
    beq.b   loc_1F4D2                                   ; 1F4B8
loc_1F4BA:
    lea.l   script_1FD68(pc),a0                         ; 1F4BA script_1FD68
    bra.b   loc_1F4D2                                   ; 1F4BE
loc_1F4C0:
    lea.l   script_1FDBC(pc),a0                         ; 1F4C0 script_1FDBC
    tst.w   $4a(a6)                                     ; 1F4C4 alvo_vel_z
    bpl.b   loc_1F4CE                                   ; 1F4C8
    tst.w   d1                                          ; 1F4CA
    beq.b   loc_1F4D2                                   ; 1F4CC
loc_1F4CE:
    lea.l   script_1FE10(pc),a0                         ; 1F4CE script_1FE10
loc_1F4D2:
    cmp.b   $25(a6),d1                                  ; 1F4D2
    beq.b   loc_1F4E0                                   ; 1F4D6
    neg.b   $23(a6)                                     ; 1F4D8 passo_do_script
    addq.b  #$5,$23(a6)                                 ; 1F4DC passo_do_script
loc_1F4E0:
    move.b  d1,$25(a6)                                  ; 1F4E0
    move.l  a0,$28(a6)                                  ; 1F4E4 script
    tst.w   $44(a6)                                     ; 1F4E8 alvo_vel_x
    bne.w   loc_1FB60                                   ; 1F4EC
    tst.w   $4a(a6)                                     ; 1F4F0 alvo_vel_z
    bne.w   loc_1FB60                                   ; 1F4F4
    addq.b  #$1,$24(a6)                                 ; 1F4F8 duracao_do_passo
    bra.w   loc_1FB60                                   ; 1F4FC
loc_1F500:
    clr.b   $3c(a6)                                     ; 1F500
    move.w  #$40,d0                                     ; 1F504
    neg.w   d7                                          ; 1F508
    move.w  #$300,$44(a6)                               ; 1F50A alvo_vel_x
    lea.l   script_1FE64(pc),a0                         ; 1F510 script_1FE64
    bra.b   loc_1F52A                                   ; 1F514
loc_1F516:
    move.b  #$1,$3c(a6)                                 ; 1F516
    move.w  #$ffa0,d0                                   ; 1F51C
    move.w  #$400,$44(a6)                               ; 1F520 alvo_vel_x
    lea.l   script_1FEB8(pc),a0                         ; 1F526 script_1FEB8
loc_1F52A:
    move.l  a0,$28(a6)                                  ; 1F52A script
    bclr.b  #$7,$c(a6)                                  ; 1F52E direcao(b7)/costas(b4)
    move.w  #$80,$42(a6)                                ; 1F534 acel_x
    tst.w   d7                                          ; 1F53A
    bmi.b   loc_1F54A                                   ; 1F53C
    bset.b  #$7,$c(a6)                                  ; 1F53E direcao(b7)/costas(b4)
    neg.w   $44(a6)                                     ; 1F544 alvo_vel_x
    neg.w   d0                                          ; 1F548
loc_1F54A:
    add.w   $2c(a5),d0                                  ; 1F54A
    move.w  d0,$3a(a6)                                  ; 1F54E
    move.b  #$2,$22(a6)                                 ; 1F552 estado
    moveq   #$0,d0                                      ; 1F558
    move.w  d0,$46(a6)                                  ; 1F55A vel_z
    move.w  d0,$4a(a6)                                  ; 1F55E alvo_vel_z
    move.b  d0,$23(a6)                                  ; 1F562 passo_do_script
    move.b  #$1,$24(a6)                                 ; 1F566 duracao_do_passo

maca_3_estado_02_investida:
    move.w  $3a(a6),d0                                  ; 1F56C
    sub.w   $2c(a6),d0                                  ; 1F570 x_base
    tst.w   $44(a6)                                     ; 1F574 alvo_vel_x
    bmi.b   loc_1F580                                   ; 1F578
    tst.w   d0                                          ; 1F57A
    bpl.b   loc_1F584                                   ; 1F57C
    bra.b   loc_1F5A4                                   ; 1F57E
loc_1F580:
    tst.w   d0                                          ; 1F580
    bpl.b   loc_1F5A4                                   ; 1F582
loc_1F584:
    move.b  $58(a6),d0                                  ; 1F584 colisao
    andi.w  #$c0,d0                                     ; 1F588
    beq.w   loc_1FB60                                   ; 1F58C
    cmpi.w  #$41,$66(a6)                                ; 1F590 altura_do_degrau
    bcs.w   loc_1F624                                   ; 1F596
    move.b  #$1e,$64(a6)                                ; 1F59A espera
    bra.w   loc_1F1BE                                   ; 1F5A0
loc_1F5A4:
    tst.b   $3c(a6)                                     ; 1F5A4
    bne.b   loc_1F5AE                                   ; 1F5A8
    bra.w   loc_1F1BE                                   ; 1F5AA
loc_1F5AE:
    move.b  #$3,$22(a6)                                 ; 1F5AE estado
    move.w  #$fd00,$4c(a6)                              ; 1F5B4 vel_y
    clr.b   $23(a6)                                     ; 1F5BA passo_do_script
    move.b  #$1,$24(a6)                                 ; 1F5BE duracao_do_passo
    lea.l   script_20174(pc),a0                         ; 1F5C4 script_20174
    move.l  a0,$28(a6)                                  ; 1F5C8 script
    bclr.b  #$4,$58(a6)                                 ; 1F5CC colisao
    clr.b   $25(a6)                                     ; 1F5D2

maca_3_estado_03_salto_da_investida:
    btst.b  #$4,$58(a6)                                 ; 1F5D6 colisao
    bne.b   loc_1F606                                   ; 1F5DC
    tst.b   $25(a6)                                     ; 1F5DE
    bne.b   loc_1F5FE                                   ; 1F5E2
    move.b  $58(a6),d0                                  ; 1F5E4 colisao
    andi.w  #$c0,d0                                     ; 1F5E8
    bne.b   loc_1F5FE                                   ; 1F5EC
    moveq   #$1,d5                                      ; 1F5EE
    move.l  a5,-(a7)                                    ; 1F5F0
    moveq   #$0,d0                                      ; 1F5F2
    movea.l (a7)+,a5                                    ; 1F5F4
    tst.b   d0                                          ; 1F5F6
    beq.w   loc_1FB60                                   ; 1F5F8
    bra.b   loc_1F606                                   ; 1F5FC
loc_1F5FE:
    clr.w   $40(a6)                                     ; 1F5FE vel_x
    clr.w   $44(a6)                                     ; 1F602 alvo_vel_x
loc_1F606:
    move.b  #$80,d6                                     ; 1F606
    moveq   #$0,d7                                      ; 1F60A
    tst.w   $44(a6)                                     ; 1F60C alvo_vel_x
    bmi.w   loc_1F1BE                                   ; 1F610
    move.b  #$40,d6                                     ; 1F614
    bra.w   loc_1F1BE                                   ; 1F618
    move.b  #$5,$22(a6)                                 ; 1F61C estado
    bra.b   loc_1F62A                                   ; 1F622
loc_1F624:
    move.b  #$4,$22(a6)                                 ; 1F624 estado
loc_1F62A:
    lea.l   script_2018C(pc),a0                         ; 1F62A script_2018C
    move.l  a0,$28(a6)                                  ; 1F62E script
    move.b  #$7,$24(a6)                                 ; 1F632 duracao_do_passo
    moveq   #$0,d0                                      ; 1F638
    move.b  d0,$23(a6)                                  ; 1F63A passo_do_script
    move.w  d0,$40(a6)                                  ; 1F63E vel_x
    move.w  d0,$42(a6)                                  ; 1F642 acel_x
    move.w  d0,$44(a6)                                  ; 1F646 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 1F64A vel_z
    move.w  d0,$4a(a6)                                  ; 1F64E alvo_vel_z
    move.w  #$10,$42(a6)                                ; 1F652 acel_x
    bclr.b  #$4,$58(a6)                                 ; 1F658 colisao

maca_3_estado_04_salto_de_degrau:
    cmpi.b  #$1,$23(a6)                                 ; 1F65E passo_do_script
    bcs.w   loc_1FB60                                   ; 1F664
    bne.b   loc_1F68E                                   ; 1F668
    cmpi.b  #$1,$24(a6)                                 ; 1F66A duracao_do_passo
    bne.w   loc_1FB60                                   ; 1F670
    move.w  #$fa00,d0                                   ; 1F674
    cmpi.b  #$4,$22(a6)                                 ; 1F678 estado
    beq.b   loc_1F684                                   ; 1F67E
    move.w  #$f800,d0                                   ; 1F680
loc_1F684:
    move.w  d0,$4c(a6)                                  ; 1F684 vel_y
    bclr.b  #$4,$58(a6)                                 ; 1F688 colisao
loc_1F68E:
    btst.b  #$4,$58(a6)                                 ; 1F68E colisao
    bne.b   loc_1F6C4                                   ; 1F694
    move.b  #$ff,$24(a6)                                ; 1F696 duracao_do_passo
    move.b  #$2,$23(a6)                                 ; 1F69C passo_do_script
    tst.b   $4c(a6)                                     ; 1F6A2 vel_y
    bmi.b   loc_1F6AE                                   ; 1F6A6
    move.b  #$3,$23(a6)                                 ; 1F6A8 passo_do_script
loc_1F6AE:
    move.w  #$ff00,d1                                   ; 1F6AE
    btst.b  #$7,$c(a6)                                  ; 1F6B2 direcao(b7)/costas(b4)
    bne.b   loc_1F6BC                                   ; 1F6B8
    neg.w   d1                                          ; 1F6BA
loc_1F6BC:
    move.w  d1,$44(a6)                                  ; 1F6BC alvo_vel_x
    bra.w   loc_1FB60                                   ; 1F6C0
loc_1F6C4:
    cmpi.b  #$4,$23(a6)                                 ; 1F6C4 passo_do_script
    beq.b   loc_1F6F4                                   ; 1F6CA
    move.b  #$4,$22(a6)                                 ; 1F6CC estado
    lea.l   script_2018C(pc),a0                         ; 1F6D2 script_2018C
    move.l  a0,$28(a6)                                  ; 1F6D6 script
    move.b  #$4,$23(a6)                                 ; 1F6DA passo_do_script
    move.b  #$7,$24(a6)                                 ; 1F6E0 duracao_do_passo
    moveq   #$0,d0                                      ; 1F6E6
    move.w  d0,$40(a6)                                  ; 1F6E8 vel_x
    move.w  d0,$42(a6)                                  ; 1F6EC acel_x
    move.w  d0,$44(a6)                                  ; 1F6F0 alvo_vel_x
loc_1F6F4:
    cmpi.b  #$1,$24(a6)                                 ; 1F6F4 duracao_do_passo
    beq.w   loc_1F14A                                   ; 1F6FA
    bra.w   loc_1FB60                                   ; 1F6FE
loc_1F702:
    move.b  #$19,$22(a6)                                ; 1F702 estado
    lea.l   script_201D4(pc),a0                         ; 1F708 script_201D4
    move.l  a0,$28(a6)                                  ; 1F70C script
    move.b  #$1,$24(a6)                                 ; 1F710 duracao_do_passo
    moveq   #$0,d0                                      ; 1F716
    move.b  d0,$23(a6)                                  ; 1F718 passo_do_script
    move.w  d0,$40(a6)                                  ; 1F71C vel_x
    move.w  d0,$42(a6)                                  ; 1F720 acel_x
    move.w  d0,$44(a6)                                  ; 1F724 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 1F728 vel_z
    move.w  d0,$48(a6)                                  ; 1F72C acel_z
    move.w  d0,$4a(a6)                                  ; 1F730 alvo_vel_z

maca_3_estado_25_pulo_contra_montado:
    cmpi.b  #$1,$23(a6)                                 ; 1F734 passo_do_script
    bcs.w   loc_1FB60                                   ; 1F73A
    bne.b   loc_1F756                                   ; 1F73E
    cmpi.b  #$1,$24(a6)                                 ; 1F740 duracao_do_passo
    bne.w   loc_1FB60                                   ; 1F746
    move.w  #$fc00,$4c(a6)                              ; 1F74A vel_y
    bclr.b  #$4,$58(a6)                                 ; 1F750 colisao
loc_1F756:
    btst.b  #$4,$58(a6)                                 ; 1F756 colisao
    bne.w   loc_1F14A                                   ; 1F75C
    bra.w   loc_1FB60                                   ; 1F760

maca_3_estado_26_sem_uso:
    move.w  $ec2a.w,d0                                  ; 1F764 contador_de_quadros
    andi.w  #$7,d0                                      ; 1F768
    cmp.b   $f(a6),d0                                   ; 1F76C fase_de_decisao
    beq.b   loc_1F776                                   ; 1F770
    moveq   #-$1,d3                                     ; 1F772
    rts                                                 ; 1F774
loc_1F776:
    lea.l   tabela_de_alcance_dos_golpes_maca_3(pc),a1  ; 1F776 tabela_de_alcance_dos_golpes_maca_3
    jmp     ia_escolhe_ataque.l                         ; 1F77A
loc_1F780:
    move.b  $3d(a6),d0                                  ; 1F780 temperamento
    andi.b  #$3,d0                                      ; 1F784
    bne.b   loc_1F792                                   ; 1F788
    tst.b   $1(a5)                                      ; 1F78A
    bne.w   loc_1F702                                   ; 1F78E
loc_1F792:
    lea.l   tabela_de_golpes_maca_3(pc),a0              ; 1F792 tabela_de_golpes_maca_3
    add.w   d3,d3                                       ; 1F796
    add.w   d3,d3                                       ; 1F798
    movea.l (a0,d3.w),a0                                ; 1F79A
    jmp     (a0)                                        ; 1F79E

maca_3_golpe_0:
    cmpi.b  #$11,$22(a6)                                ; 1F7A0 estado
    beq.b   maca_3_golpe_1                              ; 1F7A6
    move.b  #$10,$22(a6)                                ; 1F7A8 estado
    lea.l   script_1FF0C(pc),a0                         ; 1F7AE script_1FF0C
    bra.b   loc_1F7DC                                   ; 1F7B2

maca_3_golpe_1:
    move.b  #$12,$22(a6)                                ; 1F7B4 estado
    lea.l   script_20070(pc),a0                         ; 1F7BA script_20070
    bra.b   loc_1F7DC                                   ; 1F7BE

maca_3_golpe_2:
    move.b  #$15,$22(a6)                                ; 1F7C0 estado
    lea.l   script_200DA(pc),a0                         ; 1F7C6 script_200DA
    bra.b   loc_1F7DC                                   ; 1F7CA
    move.b  #$18,$22(a6)                                ; 1F7CC estado
    bchg.b  #$7,$c(a6)                                  ; 1F7D2 direcao(b7)/costas(b4)
    lea.l   loc_2016C(pc),a0                            ; 1F7D8
loc_1F7DC:
    move.l  a0,$28(a6)                                  ; 1F7DC script
    move.b  #$1,$24(a6)                                 ; 1F7E0 duracao_do_passo
    moveq   #$0,d0                                      ; 1F7E6
    move.b  d0,$23(a6)                                  ; 1F7E8 passo_do_script
    move.w  d0,$40(a6)                                  ; 1F7EC vel_x
    move.w  d0,$42(a6)                                  ; 1F7F0 acel_x
    move.w  d0,$44(a6)                                  ; 1F7F4 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 1F7F8 vel_z
    move.w  d0,$48(a6)                                  ; 1F7FC acel_z
    move.w  d0,$4a(a6)                                  ; 1F800 alvo_vel_z
    move.b  #$98,$3e(a6)                                ; 1F804 som_do_golpe

maca_3_estado_16_ataque_1:
    tst.b   $23(a6)                                     ; 1F80A passo_do_script
    bne.w   loc_1FB60                                   ; 1F80E
    cmpi.b  #$2,$24(a6)                                 ; 1F812 duracao_do_passo
    bcs.w   loc_1FB60                                   ; 1F818
    beq.w   loc_1F14A                                   ; 1F81C
    bsr.w   maca_3_estado_26_sem_uso                    ; 1F820
    tst.w   d3                                          ; 1F824
    bpl.w   loc_1F780                                   ; 1F826
    bra.w   loc_1FB60                                   ; 1F82A

maca_3_reacao_00:
    cmpi.b  #$2,$7b(a6)                                 ; 1F82E vulnerabilidade
    bcc.w   maca_3_reacao_04                            ; 1F834
    tst.b   $70(a6)                                     ; 1F838 energia
    beq.w   maca_3_reacao_04                            ; 1F83C
    moveq   #-$6d,d0                                    ; 1F840
    tst.b   $7b(a6)                                     ; 1F842 vulnerabilidade
    bne.b   maca_3_reacao_01                            ; 1F846
    move.b  #$6,$22(a6)                                 ; 1F848 estado
    lea.l   script_2024E(pc),a0                         ; 1F84E script_2024E
    bra.b   loc_1F882                                   ; 1F852

maca_3_reacao_01:
    moveq   #-$6d,d0                                    ; 1F854
    move.b  #$2,$79(a6)                                 ; 1F856 golpe_recebido
    move.b  #$7,$22(a6)                                 ; 1F85C estado
    lea.l   script_2027E(pc),a0                         ; 1F862 script_2027E
    bra.b   loc_1F882                                   ; 1F866

maca_3_reacao_02:
    moveq   #-$6c,d0                                    ; 1F868
    move.b  #$8,$22(a6)                                 ; 1F86A estado
    lea.l   script_202AE(pc),a0                         ; 1F870 script_202AE
    bra.b   loc_1F882                                   ; 1F874

maca_3_reacao_03:
    moveq   #-$6c,d0                                    ; 1F876
    move.b  #$9,$22(a6)                                 ; 1F878 estado
    lea.l   script_202AE(pc),a0                         ; 1F87E script_202AE
loc_1F882:
    move.b  $79(a6),$7b(a6)                             ; 1F882 golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                     ; 1F888 golpe_recebido
    move.l  a0,$28(a6)                                  ; 1F88C script
    jsr     toca_som.l                                  ; 1F890 Poe o comando D0 na fila $EC40.
    clr.b   $23(a6)                                     ; 1F896 passo_do_script
    move.b  #$1,$24(a6)                                 ; 1F89A duracao_do_passo
    moveq   #$0,d0                                      ; 1F8A0
    move.w  d0,$40(a6)                                  ; 1F8A2 vel_x
    move.w  d0,$44(a6)                                  ; 1F8A6 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 1F8AA vel_z
    move.w  d0,$4a(a6)                                  ; 1F8AE alvo_vel_z
    move.b  $7a(a6),d0                                  ; 1F8B2
    jmp     desconta_energia.l                          ; 1F8B6

maca_3_estado_06_atingido_1:
    tst.b   $23(a6)                                     ; 1F8BC passo_do_script
    bne.w   loc_1FB60                                   ; 1F8C0
    cmpi.b  #$2,$24(a6)                                 ; 1F8C4 duracao_do_passo
    bne.w   loc_1FB60                                   ; 1F8CA
    clr.b   $7b(a6)                                     ; 1F8CE vulnerabilidade
    bra.w   loc_1F14A                                   ; 1F8D2

maca_3_reacao_04:
    move.b  #$ff,$79(a6)                                ; 1F8D6 golpe_recebido
    move.b  #$a,$22(a6)                                 ; 1F8DC estado
    lea.l   script_202D2(pc),a0                         ; 1F8E2 script_202D2
    bra.b   loc_1F8F8                                   ; 1F8E6
    move.b  #$ff,$79(a6)                                ; 1F8E8 golpe_recebido
    move.b  #$b,$22(a6)                                 ; 1F8EE estado
    lea.l   script_202D2(pc),a0                         ; 1F8F4 script_202D2
loc_1F8F8:
    move.b  $79(a6),$7b(a6)                             ; 1F8F8 golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                     ; 1F8FE golpe_recebido
    move.l  a0,$28(a6)                                  ; 1F902 script
    clr.b   $23(a6)                                     ; 1F906 passo_do_script
    move.b  #$1,$24(a6)                                 ; 1F90A duracao_do_passo
    moveq   #$0,d0                                      ; 1F910
    move.w  d0,$46(a6)                                  ; 1F912 vel_z
    move.w  d0,$4a(a6)                                  ; 1F916 alvo_vel_z
    move.w  #$fd00,d1                                   ; 1F91A
    btst.b  #$7,$c(a6)                                  ; 1F91E direcao(b7)/costas(b4)
    beq.b   loc_1F928                                   ; 1F924
    neg.w   d1                                          ; 1F926
loc_1F928:
    move.w  #$fc00,$4c(a6)                              ; 1F928 vel_y
    move.w  d1,$40(a6)                                  ; 1F92E vel_x
    move.w  d1,$44(a6)                                  ; 1F932 alvo_vel_x
    bclr.b  #$4,$58(a6)                                 ; 1F936 colisao
    move.b  $7a(a6),d0                                  ; 1F93C
    jsr     desconta_energia.l                          ; 1F940 Desconta D0 da energia +$70.
    moveq   #-$6b,d0                                    ; 1F946
    jsr     toca_som.l                                  ; 1F948 Poe o comando D0 na fila $EC40.
    tst.b   $70(a6)                                     ; 1F94E energia
    bne.b   loc_1F95E                                   ; 1F952
    moveq   #$1,d1                                      ; 1F954
    jsr     sub_195E2.l                                 ; 1F956
    moveq   #$53,d0                                     ; 1F95C
loc_1F95E:
    jmp     toca_som.l                                  ; 1F95E

maca_3_estado_10_derrubado_1:
    btst.b  #$4,$58(a6)                                 ; 1F964 colisao
    bne.w   loc_1FA18                                   ; 1F96A
    bra.w   loc_1FB60                                   ; 1F96E

maca_3_reacao_06:
    move.b  #$ff,$7b(a6)                                ; 1F972 vulnerabilidade
    clr.b   $79(a6)                                     ; 1F978 golpe_recebido
    move.b  #$c,$22(a6)                                 ; 1F97C estado
    lea.l   script_2031A(pc),a0                         ; 1F982 script_2031A
    move.l  a0,$28(a6)                                  ; 1F986 script
    clr.b   $23(a6)                                     ; 1F98A passo_do_script
    move.b  #$d,$24(a6)                                 ; 1F98E duracao_do_passo
    moveq   #$0,d0                                      ; 1F994
    move.w  d0,$40(a6)                                  ; 1F996 vel_x
    move.w  d0,$44(a6)                                  ; 1F99A alvo_vel_x
    move.w  d0,$46(a6)                                  ; 1F99E vel_z
    move.w  d0,$4a(a6)                                  ; 1F9A2 alvo_vel_z
    rts                                                 ; 1F9A6

maca_3_estado_12_arremessado:
    cmpi.b  #$4,$23(a6)                                 ; 1F9A8 passo_do_script
    beq.b   loc_1F9E8                                   ; 1F9AE
    bcs.w   loc_1FB60                                   ; 1F9B0
    btst.b  #$4,$58(a6)                                 ; 1F9B4 colisao
    beq.w   loc_1FB60                                   ; 1F9BA
    moveq   #$4,d0                                      ; 1F9BE
    jsr     desconta_energia.l                          ; 1F9C0 Desconta D0 da energia +$70.
    bchg.b  #$7,$c(a6)                                  ; 1F9C6 direcao(b7)/costas(b4)
    tst.b   $70(a6)                                     ; 1F9CC energia
    bne.w   loc_1FA18                                   ; 1F9D0
    moveq   #$1,d1                                      ; 1F9D4
    jsr     sub_195E2.l                                 ; 1F9D6
    moveq   #$53,d0                                     ; 1F9DC
    jsr     toca_som.l                                  ; 1F9DE Poe o comando D0 na fila $EC40.
    bra.w   loc_1FA18                                   ; 1F9E4
loc_1F9E8:
    move.w  #$ffe0,d0                                   ; 1F9E8
    move.w  #$fd00,d1                                   ; 1F9EC
    btst.b  #$7,$c(a6)                                  ; 1F9F0 direcao(b7)/costas(b4)
    beq.b   loc_1F9FC                                   ; 1F9F6
    neg.w   d0                                          ; 1F9F8
    neg.w   d1                                          ; 1F9FA
loc_1F9FC:
    add.w   d0,$10(a6)                                  ; 1F9FC x
    subi.w  #$30,$18(a6)                                ; 1FA00 y
    move.w  #$fe00,$4c(a6)                              ; 1FA06 vel_y
    move.w  d1,$40(a6)                                  ; 1FA0C vel_x
    move.w  d1,$44(a6)                                  ; 1FA10 alvo_vel_x
    bra.w   loc_1FB60                                   ; 1FA14
loc_1FA18:
    move.b  #$1,$eca5.w                                 ; 1FA18
    tst.b   $70(a6)                                     ; 1FA1E energia
    beq.w   sub_1FA7C                                   ; 1FA22
    move.b  #$ff,$7b(a6)                                ; 1FA26 vulnerabilidade
    clr.b   $79(a6)                                     ; 1FA2C golpe_recebido
    move.b  #$d,$22(a6)                                 ; 1FA30 estado
    lea.l   script_2037A(pc),a0                         ; 1FA36 script_2037A
    move.l  a0,$28(a6)                                  ; 1FA3A script
    clr.b   $23(a6)                                     ; 1FA3E passo_do_script
    move.b  #$1,$24(a6)                                 ; 1FA42 duracao_do_passo
    moveq   #$0,d0                                      ; 1FA48
    move.w  d0,$40(a6)                                  ; 1FA4A vel_x
    move.w  d0,$44(a6)                                  ; 1FA4E alvo_vel_x
    move.w  d0,$46(a6)                                  ; 1FA52 vel_z
    move.w  d0,$4a(a6)                                  ; 1FA56 alvo_vel_z
    moveq   #-$69,d0                                    ; 1FA5A
    jmp     toca_som.l                                  ; 1FA5C

maca_3_estado_13_levantando:
    tst.b   $23(a6)                                     ; 1FA62 passo_do_script
    bne.w   loc_1FB60                                   ; 1FA66
    cmpi.b  #$2,$24(a6)                                 ; 1FA6A duracao_do_passo
    bne.w   loc_1FB60                                   ; 1FA70
    clr.b   $7b(a6)                                     ; 1FA74 vulnerabilidade
    bra.w   loc_1F14A                                   ; 1FA78

sub_1FA7C:
    move.b  #$ff,$7b(a6)                                ; 1FA7C vulnerabilidade
    clr.b   $79(a6)                                     ; 1FA82 golpe_recebido
    move.b  #$e,$22(a6)                                 ; 1FA86 estado
    lea.l   script_203C2(pc),a0                         ; 1FA8C script_203C2
    move.l  a0,$28(a6)                                  ; 1FA90 script
    clr.b   $23(a6)                                     ; 1FA94 passo_do_script
    move.b  #$1,$24(a6)                                 ; 1FA98 duracao_do_passo
    moveq   #$0,d0                                      ; 1FA9E
    move.w  d0,$40(a6)                                  ; 1FAA0 vel_x
    move.w  d0,$44(a6)                                  ; 1FAA4 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 1FAA8 vel_z
    move.w  d0,$4a(a6)                                  ; 1FAAC alvo_vel_z
    moveq   #-$69,d0                                    ; 1FAB0
    jmp     toca_som.l                                  ; 1FAB2

maca_3_estado_14_morrendo:
    tst.b   $23(a6)                                     ; 1FAB8 passo_do_script
    beq.w   loc_1FB60                                   ; 1FABC
    bsr.b   sub_1FAC4                                   ; 1FAC0
    bra.b   maca_3_estado_15_sumindo                    ; 1FAC2

sub_1FAC4:
    move.b  #$ff,$7b(a6)                                ; 1FAC4 vulnerabilidade
    clr.b   $79(a6)                                     ; 1FACA golpe_recebido
    move.b  #$f,$22(a6)                                 ; 1FACE estado
    lea.l   script_203E6(pc),a0                         ; 1FAD4 script_203E6
    move.l  a0,$28(a6)                                  ; 1FAD8 script
    clr.b   $23(a6)                                     ; 1FADC passo_do_script
    move.b  #$1,$24(a6)                                 ; 1FAE0 duracao_do_passo
    moveq   #$0,d0                                      ; 1FAE6
    move.w  d0,$40(a6)                                  ; 1FAE8 vel_x
    move.w  d0,$44(a6)                                  ; 1FAEC alvo_vel_x
    move.w  d0,$46(a6)                                  ; 1FAF0 vel_z
    move.w  d0,$4a(a6)                                  ; 1FAF4 alvo_vel_z
    subq.w  #$1,$ed5a.w                                 ; 1FAF8 inimigos_vivos
    move.b  $b(a6),$3f(a6)                              ; 1FAFC paleta; variante
    move.b  #$1e,$26(a6)                                ; 1FB02 temporizador
    rts                                                 ; 1FB08

maca_3_estado_15_sumindo:
    btst.b  #$3,$0.w(a6)                                ; 1FB0A flags
    beq.b   loc_1FB4C                                   ; 1FB10
    tst.b   $26(a6)                                     ; 1FB12 temporizador
    beq.w   loc_1FB60                                   ; 1FB16
    subq.b  #$1,$26(a6)                                 ; 1FB1A temporizador
    bne.b   loc_1FB28                                   ; 1FB1E
    move.b  #$97,$b(a6)                                 ; 1FB20 paleta
    bra.b   loc_1FB3C                                   ; 1FB26
loc_1FB28:
    move.b  $3f(a6),$b(a6)                              ; 1FB28 variante; paleta
    btst.b  #$0,$26(a6)                                 ; 1FB2E temporizador
    bne.b   loc_1FB3C                                   ; 1FB34
    move.b  #$0,$b(a6)                                  ; 1FB36 paleta
loc_1FB3C:
    jsr     libera_paleta.l                             ; 1FB3C Libera a linha de paleta do objeto.
    jsr     aloca_paleta.l                              ; 1FB42 Procura ou carrega a paleta +$0B numa das linhas do hardware.
    bra.w   loc_1FB60                                   ; 1FB48
loc_1FB4C:
    clr.b   $7b(a6)                                     ; 1FB4C vulnerabilidade
    clr.w   $0.w(a6)                                    ; 1FB50 flags
    jsr     libera_paleta.l                             ; 1FB54 Libera a linha de paleta do objeto.
    jmp     oculta_sprite.l                             ; 1FB5A
loc_1FB60:
    jsr     acelera_x.l                                 ; 1FB60 Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z.l                                 ; 1FB66 Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade.l                                 ; 1FB6C Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao.l                           ; 1FB72 Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     colisao_cenario.l                           ; 1FB78 Compara com o mapa de alturas.
    jsr     ia_distancias.l                             ; 1FB7E Distancia ao quadrado ate cada jogador e escolha do alvo.
    jsr     ia_montaria_livre.l                         ; 1FB84 Procura montaria sem dono mais proxima que o jogador.
    jsr     script_com_caixa_salvando.l                 ; 1FB8A Salva a posicao base e cai em $BD66.
    jsr     toca_som_do_golpe.l                         ; 1FB90 Toca +$3E no segundo passo do script.
    cmpi.b  #$17,$22(a6)                                ; 1FB96 estado
    beq.b   loc_1FBC0                                   ; 1FB9C
    jsr     sub_0ADB2.l                                 ; 1FB9E
    tst.b   d0                                          ; 1FBA4
    beq.b   loc_1FBCE                                   ; 1FBA6
    cmpi.b  #$10,$22(a6)                                ; 1FBA8 estado
    bne.b   loc_1FBC0                                   ; 1FBAE
    move.b  #$11,$22(a6)                                ; 1FBB0 estado
    lea.l   script_1FFD6(pc),a0                         ; 1FBB6 script_1FFD6
    move.l  a0,$28(a6)                                  ; 1FBBA script
    bra.b   loc_1FBCE                                   ; 1FBBE
loc_1FBC0:
    cmpi.b  #$3,$22(a6)                                 ; 1FBC0 estado
    bne.b   loc_1FBCE                                   ; 1FBC6
    move.b  #$1,$25(a6)                                 ; 1FBC8
loc_1FBCE:
    jmp     desenha_base_centro.l                       ; 1FBCE
    cmpi.b  #$e,$22(a6)                                 ; 1FBD4 estado
    bne.b   loc_1FBEA                                   ; 1FBDA
    btst.b  #$0,$24(a6)                                 ; 1FBDC duracao_do_passo
    beq.b   loc_1FBEA                                   ; 1FBE2
    jmp     oculta_sprite.l                             ; 1FBE4
loc_1FBEA:
    jmp     desenha_base_centro.l                       ; 1FBEA
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 1FBF0
    dc.w    $4E71,$4E71,$4E71,$4E71                     ; 1FC00
loc_1FC08:
    dc.w    $5100,$3100,$4100,$2100,$0400,$3900,$2900,$4900; 1FC08
tabela_de_estados_maca_3:
    dc.l    maca_3_estado_00_parado
    dc.l    maca_3_estado_01_perseguindo
    dc.l    maca_3_estado_02_investida
    dc.l    maca_3_estado_03_salto_da_investida
    dc.l    maca_3_estado_04_salto_de_degrau
    dc.l    maca_3_estado_04_salto_de_degrau
    dc.l    maca_3_estado_06_atingido_1
    dc.l    maca_3_estado_06_atingido_1
    dc.l    maca_3_estado_06_atingido_1
    dc.l    maca_3_estado_06_atingido_1
    dc.l    maca_3_estado_10_derrubado_1
    dc.l    maca_3_estado_10_derrubado_1
    dc.l    maca_3_estado_12_arremessado
    dc.l    maca_3_estado_13_levantando
    dc.l    maca_3_estado_14_morrendo
    dc.l    maca_3_estado_15_sumindo
    dc.l    maca_3_estado_16_ataque_1
    dc.l    maca_3_estado_16_ataque_1
    dc.l    maca_3_estado_16_ataque_1
    dc.l    maca_3_estado_16_ataque_1
    dc.l    maca_3_estado_16_ataque_1
    dc.l    maca_3_estado_16_ataque_1
    dc.l    maca_3_estado_16_ataque_1
    dc.l    maca_3_estado_16_ataque_1
    dc.l    maca_3_estado_16_ataque_1
    dc.l    maca_3_estado_25_pulo_contra_montado
    dc.l    maca_3_estado_26_sem_uso
tabela_de_reacoes_maca_3:
    dc.l    maca_3_reacao_00
    dc.l    maca_3_reacao_01
    dc.l    maca_3_reacao_02
    dc.l    maca_3_reacao_03
    dc.l    maca_3_reacao_04
    dc.l    maca_3_reacao_04
    dc.l    maca_3_reacao_06
    dc.l    maca_3_reacao_06
    dc.l    maca_3_reacao_06
    dc.l    maca_3_reacao_06
    dc.l    maca_3_reacao_06
tabela_de_alcance_dos_golpes_maca_3:
    dc.w    $0001,$FF0C,$0002,$0070,$0002,$00DA,$0002,$00DA; 1FCB0
    dc.w    $0002,$00DA,$0002,$00DA,$0002,$00DA         ; 1FCC0
tabela_de_golpes_maca_3:
    dc.l    maca_3_golpe_0
    dc.l    maca_3_golpe_1
    dc.l    maca_3_golpe_2
    dc.l    maca_3_golpe_2
    dc.l    maca_3_golpe_2
    dc.l    maca_3_golpe_2
    dc.l    maca_3_golpe_2
    dc.w    $0000,$00FF,$0000,$0000                     ; 1FCE8
script_1FCF0:
* script de 12 bytes por passo, 2 passos
    dc.w    2
    dc.b    $10,$01,$00,$02,$00,$02,$F1,$03,$C6,$FC,$03,$D9     ; dur 16 dx 2 dy 2 quadro 985
    dc.b    $20,$01,$00,$04,$00,$02,$ED,$FF,$C6,$FC,$03,$DA     ; dur 32 dx 4 dy 2 quadro 986
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1FD0A
script_1FD14:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $06,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C0     ; dur 6 dx 7 dy 11 quadro 960
    dc.b    $06,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C1     ; dur 6 dx 7 dy 11 quadro 961
    dc.b    $06,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C2     ; dur 6 dx 7 dy 11 quadro 962
    dc.b    $06,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C3     ; dur 6 dx 7 dy 11 quadro 963
    dc.b    $06,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C4     ; dur 6 dx 7 dy 11 quadro 964
    dc.b    $06,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C5     ; dur 6 dx 7 dy 11 quadro 965
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1FD5E
script_1FD68:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $06,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C5     ; dur 6 dx 7 dy 11 quadro 965
    dc.b    $06,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C4     ; dur 6 dx 7 dy 11 quadro 964
    dc.b    $06,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C3     ; dur 6 dx 7 dy 11 quadro 963
    dc.b    $06,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C2     ; dur 6 dx 7 dy 11 quadro 962
    dc.b    $06,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C1     ; dur 6 dx 7 dy 11 quadro 961
    dc.b    $06,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C0     ; dur 6 dx 7 dy 11 quadro 960
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1FDB2
script_1FDBC:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $06,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$C6     ; dur 6 dx 2 dy 9 quadro 966
    dc.b    $06,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$C7     ; dur 6 dx 2 dy 9 quadro 967
    dc.b    $06,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$C8     ; dur 6 dx 2 dy 9 quadro 968
    dc.b    $06,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$C9     ; dur 6 dx 2 dy 9 quadro 969
    dc.b    $06,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$CA     ; dur 6 dx 2 dy 9 quadro 970
    dc.b    $06,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$CB     ; dur 6 dx 2 dy 9 quadro 971
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1FE06
script_1FE10:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $06,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$CB     ; dur 6 dx 2 dy 9 quadro 971
    dc.b    $06,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$CA     ; dur 6 dx 2 dy 9 quadro 970
    dc.b    $06,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$C9     ; dur 6 dx 2 dy 9 quadro 969
    dc.b    $06,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$C8     ; dur 6 dx 2 dy 9 quadro 968
    dc.b    $06,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$C7     ; dur 6 dx 2 dy 9 quadro 967
    dc.b    $06,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$C6     ; dur 6 dx 2 dy 9 quadro 966
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1FE5A
script_1FE64:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $06,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D2     ; dur 6 dx 2 dy 0 quadro 978
    dc.b    $06,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D3     ; dur 6 dx 2 dy 0 quadro 979
    dc.b    $06,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D4     ; dur 6 dx 2 dy 0 quadro 980
    dc.b    $06,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D5     ; dur 6 dx 2 dy 0 quadro 981
    dc.b    $06,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D6     ; dur 6 dx 2 dy 0 quadro 982
    dc.b    $06,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D7     ; dur 6 dx 2 dy 0 quadro 983
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1FEAE
script_1FEB8:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $04,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D2     ; dur 4 dx 2 dy 0 quadro 978
    dc.b    $04,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D3     ; dur 4 dx 2 dy 0 quadro 979
    dc.b    $04,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D4     ; dur 4 dx 2 dy 0 quadro 980
    dc.b    $04,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D5     ; dur 4 dx 2 dy 0 quadro 981
    dc.b    $04,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D6     ; dur 4 dx 2 dy 0 quadro 982
    dc.b    $04,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D7     ; dur 4 dx 2 dy 0 quadro 983
    dc.w    $FFFF,$0102,$0005,$FA1C,$CCF0               ; 1FF02
script_1FF0C:
* script de 12 bytes por passo, 12 passos
    dc.w    12
    dc.b    $0A,$01,$FF,$F7,$00,$02,$07,$19,$C6,$FC,$03,$F1     ; dur 10 dx -9 dy 2 quadro 1009
    dc.b    $02,$01,$00,$02,$00,$02,$F1,$03,$C6,$FC,$03,$D9     ; dur 2 dx 2 dy 2 quadro 985
    dc.b    $03,$01,$FF,$F8,$00,$02,$05,$17,$C6,$FC,$03,$F1     ; dur 3 dx -8 dy 2 quadro 1009
    dc.b    $08,$01,$FF,$F8,$00,$02,$05,$17,$C6,$FC,$03,$F1     ; dur 8 dx -8 dy 2 quadro 1009
    dc.b    $04,$01,$00,$03,$00,$02,$EF,$01,$C6,$FC,$03,$F2     ; dur 4 dx 3 dy 2 quadro 1010
    dc.b    $01,$01,$00,$08,$00,$02,$E5,$F7,$C6,$FC,$03,$F3     ; dur 1 dx 8 dy 2 quadro 1011
    dc.b    $02,$01,$00,$08,$00,$02,$E5,$F7,$C6,$FC,$03,$F3     ; dur 2 dx 8 dy 2 quadro 1011
    dc.b    $03,$01,$FF,$FA,$00,$02,$01,$13,$C6,$FC,$03,$F4     ; dur 3 dx -6 dy 2 quadro 1012
    dc.b    $03,$01,$FF,$FA,$00,$02,$01,$13,$C6,$FC,$03,$F4     ; dur 3 dx -6 dy 2 quadro 1012
    dc.b    $03,$01,$00,$08,$00,$02,$E5,$F7,$C6,$FC,$03,$F3     ; dur 3 dx 8 dy 2 quadro 1011
    dc.b    $03,$01,$00,$03,$00,$02,$EF,$01,$C6,$FC,$03,$F2     ; dur 3 dx 3 dy 2 quadro 1010
    dc.b    $04,$01,$FF,$F7,$00,$02,$07,$19,$C6,$FC,$03,$F1     ; dur 4 dx -9 dy 2 quadro 1009
    dc.w    $8000,$0000,$83FF,$14EF,$8400,$F2D3,$8000,$0000; 1FF9E
    dc.w    $8401,$04C7,$8402,$13E6,$8402,$13E6,$8404,$01F0; 1FFAE
    dc.w    $8404,$01F0,$8000,$0000,$8000,$0000,$8000,$0000; 1FFBE
    dc.w    $0102,$0005,$FA1C,$CCF0                     ; 1FFCE
script_1FFD6:
* script de 12 bytes por passo, 9 passos
    dc.w    9
    dc.b    $1E,$01,$FF,$F8,$00,$02,$05,$17,$C6,$FC,$03,$F5     ; dur 30 dx -8 dy 2 quadro 1013
    dc.b    $02,$01,$00,$02,$00,$02,$F1,$03,$C6,$FC,$03,$D9     ; dur 2 dx 2 dy 2 quadro 985
    dc.b    $03,$01,$FF,$F8,$00,$02,$05,$17,$C6,$FC,$03,$F1     ; dur 3 dx -8 dy 2 quadro 1009
    dc.b    $04,$01,$FF,$F8,$00,$02,$05,$17,$C6,$FC,$03,$F1     ; dur 4 dx -8 dy 2 quadro 1009
    dc.b    $04,$01,$00,$03,$00,$02,$EF,$01,$C6,$FC,$03,$F2     ; dur 4 dx 3 dy 2 quadro 1010
    dc.b    $01,$01,$00,$08,$00,$02,$E5,$F7,$C6,$FC,$03,$F3     ; dur 1 dx 8 dy 2 quadro 1011
    dc.b    $02,$01,$00,$08,$00,$02,$E5,$F7,$C6,$FC,$03,$F3     ; dur 2 dx 8 dy 2 quadro 1011
    dc.b    $03,$01,$FF,$FA,$00,$02,$01,$13,$C6,$FC,$03,$F4     ; dur 3 dx -6 dy 2 quadro 1012
    dc.b    $03,$01,$FF,$F8,$00,$02,$05,$17,$C6,$FC,$03,$F5     ; dur 3 dx -8 dy 2 quadro 1013
    dc.w    $8000,$0000,$83FF,$14EF,$8400,$F2D3,$8000,$0000; 20044
    dc.w    $8401,$04C7,$8402,$13E6,$8402,$13E6,$8404,$01F0; 20054
    dc.w    $8405,$F4ED,$0202,$0003,$FA1C,$CFEF         ; 20064
script_20070:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $1E,$01,$00,$02,$00,$02,$F1,$03,$C6,$FC,$03,$D9     ; dur 30 dx 2 dy 2 quadro 985
    dc.b    $03,$01,$FF,$FA,$00,$02,$01,$13,$C6,$FC,$03,$F6     ; dur 3 dx -6 dy 2 quadro 1014
    dc.b    $03,$01,$FF,$FF,$00,$02,$F7,$09,$C6,$FC,$03,$F7     ; dur 3 dx -1 dy 2 quadro 1015
    dc.b    $01,$01,$00,$0A,$00,$02,$E1,$F3,$C6,$FC,$03,$F8     ; dur 1 dx 10 dy 2 quadro 1016
    dc.b    $02,$01,$00,$0A,$00,$02,$E1,$F3,$C6,$FC,$03,$F8     ; dur 2 dx 10 dy 2 quadro 1016
    dc.b    $03,$01,$00,$02,$00,$02,$F1,$03,$C6,$FC,$03,$D9     ; dur 3 dx 2 dy 2 quadro 985
    dc.w    $8000,$0000,$8406,$F0D4,$8407,$05D4,$8408,$0EE7; 200BA
    dc.w    $8408,$0EE7,$8000,$0000,$0504,$0004,$FA1C,$D1E2; 200CA
script_200DA:
* script de 12 bytes por passo, 9 passos
    dc.w    9
    dc.b    $04,$01,$00,$02,$00,$02,$F1,$03,$C6,$FC,$03,$D9     ; dur 4 dx 2 dy 2 quadro 985
    dc.b    $03,$01,$00,$02,$00,$02,$F1,$03,$C6,$FC,$03,$D9     ; dur 3 dx 2 dy 2 quadro 985
    dc.b    $03,$01,$00,$00,$00,$02,$F5,$07,$C6,$FC,$03,$F9     ; dur 3 dx 0 dy 2 quadro 1017
    dc.b    $04,$01,$FF,$F6,$00,$02,$09,$1B,$C6,$FC,$03,$FA     ; dur 4 dx -10 dy 2 quadro 1018
    dc.b    $01,$01,$00,$0A,$00,$02,$E1,$F3,$C6,$FC,$03,$FB     ; dur 1 dx 10 dy 2 quadro 1019
    dc.b    $01,$01,$00,$0A,$00,$02,$E1,$F3,$C6,$FC,$03,$FB     ; dur 1 dx 10 dy 2 quadro 1019
    dc.b    $02,$01,$FF,$FC,$00,$02,$FD,$0F,$C6,$FC,$03,$FC     ; dur 2 dx -4 dy 2 quadro 1020
    dc.b    $03,$01,$FF,$FA,$00,$02,$01,$13,$C6,$FC,$03,$FD     ; dur 3 dx -6 dy 2 quadro 1021
    dc.b    $03,$01,$FF,$FC,$00,$02,$FD,$0F,$C6,$FC,$03,$FE     ; dur 3 dx -4 dy 2 quadro 1022
    dc.w    $8000,$0000,$8000,$0000,$8000,$0000,$8409,$F2E0; 20148
    dc.w    $840A,$0DDA,$840A,$0DDA,$840B,$16E5,$840C,$FEDF; 20158
    dc.w    $840D,$EFD7                                 ; 20168
loc_2016C:
    dc.w    $0504,$0000,$0015,$E4F2                     ; 2016C
script_20174:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $08,$01,$00,$00,$00,$00,$F5,$07,$CA,$00,$03,$D8     ; dur 8 dx 0 dy 0 quadro 984
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 20182
script_2018C:
* script de 12 bytes por passo, 5 passos
    dc.w    5
    dc.b    $08,$01,$00,$06,$00,$02,$EF,$01,$C8,$FE,$03,$DD     ; dur 8 dx 6 dy 2 quadro 989
    dc.b    $04,$01,$00,$06,$00,$02,$EF,$01,$C8,$FE,$03,$DE     ; dur 4 dx 6 dy 2 quadro 990
    dc.b    $3C,$01,$FF,$FD,$00,$02,$F8,$0A,$C8,$FE,$03,$DF     ; dur 60 dx -3 dy 2 quadro 991
    dc.b    $3C,$01,$00,$09,$00,$00,$EC,$FE,$CA,$00,$03,$E0     ; dur 60 dx 9 dy 0 quadro 992
    dc.b    $08,$01,$00,$06,$00,$02,$EF,$01,$C8,$FE,$03,$DD     ; dur 8 dx 6 dy 2 quadro 989
    dc.w    $FFFF,$0504,$0004,$001C,$BD00               ; 201CA
script_201D4:
* script de 12 bytes por passo, 7 passos
    dc.w    7
    dc.b    $08,$01,$00,$06,$00,$02,$EF,$01,$C8,$FE,$03,$DD     ; dur 8 dx 6 dy 2 quadro 989
    dc.b    $04,$01,$00,$06,$00,$02,$EF,$01,$C8,$FE,$03,$DE     ; dur 4 dx 6 dy 2 quadro 990
    dc.b    $10,$01,$FF,$FD,$00,$02,$F8,$0A,$C8,$FE,$03,$DF     ; dur 16 dx -3 dy 2 quadro 991
    dc.b    $04,$01,$00,$09,$00,$00,$EC,$FE,$CA,$00,$03,$E0     ; dur 4 dx 9 dy 0 quadro 992
    dc.b    $04,$01,$00,$08,$00,$00,$ED,$FF,$CA,$00,$03,$E1     ; dur 4 dx 8 dy 0 quadro 993
    dc.b    $FF,$01,$00,$08,$00,$00,$ED,$FF,$CA,$00,$03,$E1     ; dur 255 dx 8 dy 0 quadro 993
    dc.b    $FF,$01,$00,$08,$00,$00,$ED,$FF,$CA,$00,$03,$E1     ; dur 255 dx 8 dy 0 quadro 993
    dc.w    $8000,$0000,$8000,$0000,$8000,$0000,$841E,$FFC4; 2022A
    dc.w    $841F,$16F8,$8000,$0000,$8000,$0000,$0000,$00FF; 2023A
    dc.w    $0000,$0000                                 ; 2024A
script_2024E:
* script de 12 bytes por passo, 3 passos
    dc.w    3
    dc.b    $3C,$01,$00,$06,$00,$02,$EF,$01,$C8,$FE,$03,$E4     ; dur 60 dx 6 dy 2 quadro 996
    dc.b    $06,$01,$FF,$F8,$00,$02,$FD,$0F,$C8,$FE,$03,$E5     ; dur 6 dx -8 dy 2 quadro 997
    dc.b    $10,$01,$FF,$F8,$00,$02,$FD,$0F,$C8,$FE,$03,$E5     ; dur 16 dx -8 dy 2 quadro 997
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 20274
script_2027E:
* script de 12 bytes por passo, 3 passos
    dc.w    3
    dc.b    $3C,$01,$00,$00,$00,$00,$F6,$0A,$D8,$00,$03,$E2     ; dur 60 dx 0 dy 0 quadro 994
    dc.b    $10,$01,$FF,$F8,$00,$02,$FD,$0F,$C8,$FE,$03,$E5     ; dur 16 dx -8 dy 2 quadro 997
    dc.b    $06,$01,$FF,$F8,$00,$02,$FD,$0F,$C8,$FE,$03,$E4     ; dur 6 dx -8 dy 2 quadro 996
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 202A4
script_202AE:
* script de 12 bytes por passo, 2 passos
    dc.w    2
    dc.b    $3C,$01,$00,$00,$00,$00,$F6,$0A,$D8,$00,$03,$E2     ; dur 60 dx 0 dy 0 quadro 994
    dc.b    $10,$01,$00,$00,$00,$00,$F6,$0A,$D8,$00,$03,$E3     ; dur 16 dx 0 dy 0 quadro 995
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 202C8
script_202D2:
* script de 12 bytes por passo, 5 passos
    dc.w    5
    dc.b    $0C,$01,$FF,$FF,$00,$08,$01,$01,$F8,$F8,$03,$E8     ; dur 12 dx -1 dy 8 quadro 1000
    dc.b    $08,$01,$FF,$F8,$00,$02,$08,$08,$FE,$FE,$03,$E5     ; dur 8 dx -8 dy 2 quadro 997
    dc.b    $10,$01,$FF,$FD,$00,$00,$03,$03,$00,$00,$03,$E6     ; dur 16 dx -3 dy 0 quadro 998
    dc.b    $FF,$01,$00,$02,$00,$13,$FE,$FE,$ED,$ED,$03,$E7     ; dur 255 dx 2 dy 19 quadro 999
    dc.b    $FF,$01,$00,$02,$00,$13,$FE,$FE,$ED,$ED,$03,$E7     ; dur 255 dx 2 dy 19 quadro 999
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 20310
script_2031A:
* script de 12 bytes por passo, 7 passos
    dc.w    7
    dc.b    $0C,$01,$FF,$E4,$00,$00,$12,$26,$D8,$00,$03,$E2     ; dur 12 dx -28 dy 0 quadro 994
    dc.b    $0C,$00,$00,$01,$FF,$EE,$FF,$FF,$12,$12,$03,$E9     ; dur 12 dx 1 dy -18 quadro 1001
    dc.b    $18,$00,$00,$07,$FF,$EE,$F9,$F9,$12,$12,$03,$EA     ; dur 24 dx 7 dy -18 quadro 1002
    dc.b    $08,$00,$FF,$F3,$FF,$DB,$0D,$0D,$25,$25,$03,$EB     ; dur 8 dx -13 dy -37 quadro 1003
    dc.b    $01,$00,$FF,$E8,$FF,$CC,$18,$18,$34,$34,$03,$EC     ; dur 1 dx -24 dy -52 quadro 1004
    dc.b    $FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$03,$EC     ; dur 255 dx 0 dy 0 quadro 1004
    dc.b    $FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$03,$EC     ; dur 255 dx 0 dy 0 quadro 1004
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 20370
script_2037A:
* script de 12 bytes por passo, 5 passos
    dc.w    5
    dc.b    $08,$01,$00,$00,$00,$00,$F6,$0A,$D8,$00,$03,$E2     ; dur 8 dx 0 dy 0 quadro 994
    dc.b    $3C,$01,$FF,$FF,$00,$08,$01,$01,$F8,$F8,$03,$E8     ; dur 60 dx -1 dy 8 quadro 1000
    dc.b    $08,$01,$FF,$FC,$00,$04,$04,$04,$FC,$FC,$03,$ED     ; dur 8 dx -4 dy 4 quadro 1005
    dc.b    $08,$01,$FF,$FD,$00,$04,$03,$03,$FC,$FC,$03,$EE     ; dur 8 dx -3 dy 4 quadro 1006
    dc.b    $08,$01,$FF,$F6,$00,$04,$0A,$0A,$FC,$FC,$03,$EF     ; dur 8 dx -10 dy 4 quadro 1007
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 203B8
script_203C2:
* script de 12 bytes por passo, 2 passos
    dc.w    2
    dc.b    $01,$01,$FF,$FF,$00,$08,$01,$01,$F8,$F8,$03,$E8     ; dur 1 dx -1 dy 8 quadro 1000
    dc.b    $01,$01,$FF,$FF,$00,$08,$01,$01,$F8,$F8,$03,$E8     ; dur 1 dx -1 dy 8 quadro 1000
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 203DC
script_203E6:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $3C,$01,$FF,$FF,$00,$08,$01,$01,$F8,$F8,$03,$E8     ; dur 60 dx -1 dy 8 quadro 1000
    dc.w    $FFFF,$4E71,$4E71                           ; 203F4

sub_203FA:
    bsr.b   sub_20436                                   ; 203FA
    clr.b   $5c(a6)                                     ; 203FC
    move.b  $a(a6),$5d(a6)                              ; 20400
    move.b  #$5,$79(a6)                                 ; 20406 golpe_recebido
    moveq   #$7e,d0                                     ; 2040C
    jmp     cria_arma.l                                 ; 2040E

cria_objeto_20414:
    move.b  #$18,$70(a6)                                ; 20414 energia
    bsr.b   sub_20436                                   ; 2041A
    move.b  #$3c,$5c(a6)                                ; 2041C
    move.b  $a(a6),$5d(a6)                              ; 20422
    jsr     sub_0C174.l                                 ; 20428
    moveq   #$7e,d0                                     ; 2042E
    jmp     cria_arma.l                                 ; 20430

sub_20436:
    move.b  #$7d,$b(a6)                                 ; 20436 paleta
    move.b  #$24,$3f(a6)                                ; 2043C variante
    lea.l   soldado_de_maca_4(pc),a0                    ; 20442 soldado_de_maca_4
    move.l  a0,$2(a6)                                   ; 20446 manipulador
    lea.l   script_2111E(pc),a0                         ; 2044A script_2111E
    move.l  a0,$28(a6)                                  ; 2044E script
    move.w  #$f808,$52(a6)                              ; 20452
    move.b  #$1,$24(a6)                                 ; 20458 duracao_do_passo
    move.b  #$ff,$71(a6)                                ; 2045E
    move.b  #$13,$73(a6)                                ; 20464 golpes_que_da
    move.b  #$7f,$72(a6)                                ; 2046A golpes_que_recebe
    jmp     aloca_paleta.l                              ; 20470

* Manipulador de objeto.
soldado_de_maca_4:
    tst.b   $ec9f.w                                     ; 20476 magia_em_curso
    beq.b   loc_20498                                   ; 2047A
    cmpi.b  #$e,$22(a6)                                 ; 2047C estado
    beq.b   loc_20492                                   ; 20482
    cmpi.b  #$f,$22(a6)                                 ; 20484 estado
    beq.b   loc_20492                                   ; 2048A
    jmp     sub_0A8A0.l                                 ; 2048C
loc_20492:
    jmp     desenha_base_centro.l                       ; 20492
loc_20498:
    move.b  $5d(a6),$a(a6)                              ; 20498
    tst.b   $64(a6)                                     ; 2049E espera
    beq.b   loc_204C0                                   ; 204A2
    subq.b  #$1,$64(a6)                                 ; 204A4 espera
    move.b  $58(a6),d0                                  ; 204A8 colisao
    andi.b  #$c0,d0                                     ; 204AC
    bne.b   loc_204C0                                   ; 204B0
    cmpi.b  #$8,$64(a6)                                 ; 204B2 espera
    bcs.b   loc_204C0                                   ; 204B8
    move.b  #$7,$64(a6)                                 ; 204BA espera
loc_204C0:
    jsr     restaura_posicao.l                          ; 204C0 Volta a posicao base antes do deslocamento do script.
    jsr     ia_sorteia_temperamento.l                   ; 204C6 A cada 128 quadros troca +$3D.
    bclr.b  #$7,$d(a6)                                  ; 204CC
    tst.b   $79(a6)                                     ; 204D2 golpe_recebido
    beq.b   loc_204EE                                   ; 204D6
    lea.l   tabela_de_reacoes_maca_4(pc),a0             ; 204D8 tabela_de_reacoes_maca_4
    moveq   #$0,d0                                      ; 204DC
    move.b  $79(a6),d0                                  ; 204DE golpe_recebido
    subq.w  #$1,d0                                      ; 204E2
    add.w   d0,d0                                       ; 204E4
    add.w   d0,d0                                       ; 204E6
    movea.l (a0,d0.w),a0                                ; 204E8
    jsr     (a0)                                        ; 204EC
loc_204EE:
    btst.b  #$3,$0.w(a6)                                ; 204EE flags
    bne.b   loc_20522                                   ; 204F4
    cmpi.b  #$e,$22(a6)                                 ; 204F6 estado
    beq.b   loc_20522                                   ; 204FC
    cmpi.b  #$f,$22(a6)                                 ; 204FE estado
    beq.b   loc_20522                                   ; 20504
    cmpi.w  #$1500,$54(a6)                              ; 20506 altura_do_chao
    bcs.b   loc_20522                                   ; 2050C
    cmpi.w  #$1400,$18(a6)                              ; 2050E y
    bcs.b   loc_20522                                   ; 20514
    moveq   #$2,d1                                      ; 20516
    jsr     ia_perde_registro.l                         ; 20518 Libera o registro e conta a derrota.
    bsr.w   sub_20E8E                                   ; 2051E
loc_20522:
    moveq   #$0,d6                                      ; 20522
    moveq   #$0,d7                                      ; 20524
    movea.w $38(a6),a4                                  ; 20526 registro_de_ia
    lea.l   tabela_de_estados_maca_4(pc),a0             ; 2052A tabela_de_estados_maca_4
    moveq   #$0,d0                                      ; 2052E
    move.b  $22(a6),d0                                  ; 20530 estado
    add.w   d0,d0                                       ; 20534
    add.w   d0,d0                                       ; 20536
    movea.l (a0,d0.w),a0                                ; 20538
    jmp     (a0)                                        ; 2053C
loc_2053E:
    move.b  #$0,$22(a6)                                 ; 2053E estado
    lea.l   script_210FA(pc),a0                         ; 20544 script_210FA
    move.l  a0,$28(a6)                                  ; 20548 script
    andi.b  #$1,$23(a6)                                 ; 2054C passo_do_script
    move.b  #$1,$24(a6)                                 ; 20552 duracao_do_passo
    moveq   #$0,d0                                      ; 20558
    move.w  d0,$40(a6)                                  ; 2055A vel_x
    move.w  d0,$44(a6)                                  ; 2055E alvo_vel_x
    move.w  d0,$46(a6)                                  ; 20562 vel_z
    move.w  d0,$4a(a6)                                  ; 20566 alvo_vel_z

maca_4_estado_00_parado:
    tst.w   $74(a6)                                     ; 2056A parametro_de_aparicao
    beq.b   loc_20596                                   ; 2056E
    cmpi.w  #$1000,$74(a6)                              ; 20570 parametro_de_aparicao
    bcs.b   loc_2058A                                   ; 20576
    move.w  $74(a6),d0                                  ; 20578 parametro_de_aparicao
    andi.w  #$f,d0                                      ; 2057C
    cmp.w   $ed5a.w,d0                                  ; 20580 inimigos_vivos
    bcc.b   loc_20592                                   ; 20584
    bra.w   loc_20F7A                                   ; 20586
loc_2058A:
    subq.w  #$1,$74(a6)                                 ; 2058A parametro_de_aparicao
    bra.w   loc_20F7A                                   ; 2058E
loc_20592:
    clr.w   $74(a6)                                     ; 20592 parametro_de_aparicao
loc_20596:
    tst.b   $5c(a6)                                     ; 20596
    beq.b   loc_205B4                                   ; 2059A
    subq.b  #$1,$5c(a6)                                 ; 2059C
    btst.b  #$0,$5c(a6)                                 ; 205A0
    bne.w   loc_20F7A                                   ; 205A6
    move.b  #$3f,$a(a6)                                 ; 205AA
    bra.w   loc_20F7A                                   ; 205B0
loc_205B4:
    bsr.w   maca_4_estado_26_sem_uso                    ; 205B4
    tst.w   d3                                          ; 205B8
    bpl.w   loc_20B92                                   ; 205BA
    tst.b   $1(a4)                                      ; 205BE
    bne.w   loc_205D0                                   ; 205C2
    jsr     ia_montaria_livre.l                         ; 205C6 Procura montaria sem dono mais proxima que o jogador.
    bcc.w   loc_20F7A                                   ; 205CC
loc_205D0:
    move.b  #$1,$22(a6)                                 ; 205D0 estado
    clr.b   $23(a6)                                     ; 205D6 passo_do_script
    move.b  #$1,$24(a6)                                 ; 205DA duracao_do_passo
    moveq   #$20,d0                                     ; 205E0
    move.w  d0,$42(a6)                                  ; 205E2 acel_x
    move.w  d0,$48(a6)                                  ; 205E6 acel_z

maca_4_estado_01_perseguindo:
    bsr.w   maca_4_estado_26_sem_uso                    ; 205EA
    tst.w   d3                                          ; 205EE
    bpl.w   loc_20B92                                   ; 205F0
    tst.b   $1(a4)                                      ; 205F4
    bne.b   loc_20660                                   ; 205F8
    jsr     ia_montaria_livre.l                         ; 205FA Procura montaria sem dono mais proxima que o jogador.
    bcc.w   loc_2053E                                   ; 20600
    movea.l a3,a5                                       ; 20604
    moveq   #$0,d7                                      ; 20606
    move.w  $2c(a5),d0                                  ; 20608
    addq.w  #$4,d0                                      ; 2060C
    sub.w   $2c(a6),d0                                  ; 2060E x_base
    bcs.w   loc_2072E                                   ; 20612
    cmpi.w  #$8,d0                                      ; 20616
    bcc.w   loc_2072E                                   ; 2061A
    move.w  $30(a5),d0                                  ; 2061E
    addq.w  #$2,d0                                      ; 20622
    sub.w   $30(a6),d0                                  ; 20624 z_base
    bcs.w   loc_2072E                                   ; 20628
    cmpi.w  #$4,d0                                      ; 2062C
    bcc.w   loc_2072E                                   ; 20630
    bset.b  #$2,$0.w(a5)                                ; 20634
    move.b  $70(a6),$f0(a5)                             ; 2063A energia
    move.b  $3f(a6),$bf(a5)                             ; 20640 variante
    move.b  $b(a6),$8b(a5)                              ; 20646 paleta
    clr.b   $7b(a6)                                     ; 2064C vulnerabilidade
    clr.w   $0.w(a6)                                    ; 20650 flags
    jsr     libera_paleta.l                             ; 20654 Libera a linha de paleta do objeto.
    jmp     oculta_sprite.l                             ; 2065A
loc_20660:
    cmpi.b  #$1,$24(a6)                                 ; 20660 duracao_do_passo
    bne.w   loc_20F7A                                   ; 20666
    move.b  $8(a6),d0                                   ; 2066A numero_do_slot
    lea.l   $c000.w,a5                                  ; 2066E objetos
    move.w  #$ffd8,d7                                   ; 20672
    cmp.b   $ed5c.w,d0                                  ; 20676 vaga_p1_esquerda
    beq.w   loc_2072E                                   ; 2067A
    move.w  #$28,d7                                     ; 2067E
    cmp.b   $ed5d.w,d0                                  ; 20682 vaga_p1_direita
    beq.w   loc_2072E                                   ; 20686
    lea.l   $c200.w,a5                                  ; 2068A objeto_jogador2
    move.w  #$ffd8,d7                                   ; 2068E
    cmp.b   $ed5e.w,d0                                  ; 20692 vaga_p2_esquerda
    beq.w   loc_2072E                                   ; 20696
    move.w  #$28,d7                                     ; 2069A
    cmp.b   $ed5f.w,d0                                  ; 2069E vaga_p2_direita
    beq.w   loc_2072E                                   ; 206A2
    moveq   #$0,d7                                      ; 206A6
    move.w  #$2,d0                                      ; 206A8
    move.w  #$6,d3                                      ; 206AC
    lea.l   $ed5c.w,a0                                  ; 206B0 vaga_p1_esquerda
    lea.l   $c200.w,a3                                  ; 206B4 objeto_jogador2
    lea.l   $c000.w,a5                                  ; 206B8 objetos
    cmpi.b  #$2,$1(a4)                                  ; 206BC
    beq.b   loc_206D8                                   ; 206C2
    move.w  #$6,d0                                      ; 206C4
    move.w  #$2,d3                                      ; 206C8
    lea.l   $ed5e.w,a0                                  ; 206CC vaga_p2_esquerda
    lea.l   $c000.w,a3                                  ; 206D0 objetos
    lea.l   $c200.w,a5                                  ; 206D4 objeto_jogador2
loc_206D8:
    tst.w   (a4,d0.w)                                   ; 206D8
    bmi.b   loc_206E6                                   ; 206DC
    tst.b   (a0)+                                       ; 206DE
    beq.b   loc_2072E                                   ; 206E0
    tst.b   (a0)+                                       ; 206E2
    beq.b   loc_2072E                                   ; 206E4
loc_206E6:
    movea.l a3,a5                                       ; 206E6
    move.w  $2c(a5),d1                                  ; 206E8
    sub.w   $2c(a6),d1                                  ; 206EC x_base
    move.w  $30(a5),d2                                  ; 206F0
    sub.w   $30(a6),d2                                  ; 206F4 z_base
    move.l  (a4,d3.w),d0                                ; 206F8
    lea.l   loc_21012(pc),a1                            ; 206FC
    moveq   #$0,d3                                      ; 20700
    move.b  $3d(a6),d3                                  ; 20702 temperamento
    add.w   d3,d3                                       ; 20706
    add.b   $8(a6),d3                                   ; 20708 numero_do_slot
    andi.w  #$e,d3                                      ; 2070C
    move.w  (a1,d3.w),d3                                ; 20710
    sub.l   d0,d3                                       ; 20714
    bcs.b   loc_2078C                                   ; 20716
    neg.w   d1                                          ; 20718
    neg.w   d2                                          ; 2071A
    cmpi.w  #$200,d3                                    ; 2071C
    bcc.b   loc_2078C                                   ; 20720
    clr.w   $44(a6)                                     ; 20722 alvo_vel_x
    clr.w   $4a(a6)                                     ; 20726 alvo_vel_z
    bra.w   loc_2084C                                   ; 2072A
loc_2072E:
    move.w  $2c(a5),d1                                  ; 2072E
    add.w   d7,d1                                       ; 20732
    sub.w   $2c(a6),d1                                  ; 20734 x_base
    move.w  $30(a5),d2                                  ; 20738
    tst.w   d7                                          ; 2073C
    bne.b   loc_20746                                   ; 2073E
    bset.b  #$7,$d(a6)                                  ; 20740
loc_20746:
    sub.w   $30(a6),d2                                  ; 20746 z_base
    move.w  d2,d3                                       ; 2074A
    bpl.b   loc_20750                                   ; 2074C
    neg.w   d3                                          ; 2074E
loc_20750:
    cmpi.w  #$3,d3                                      ; 20750
    bcc.b   loc_2078C                                   ; 20754
    tst.w   d7                                          ; 20756
    beq.b   loc_2078C                                   ; 20758
    bpl.b   loc_20762                                   ; 2075A
    move.w  d1,d3                                       ; 2075C
    bmi.b   loc_2078C                                   ; 2075E
    bra.b   loc_20768                                   ; 20760
loc_20762:
    move.w  d1,d3                                       ; 20762
    bpl.b   loc_2078C                                   ; 20764
    neg.w   d3                                          ; 20766
loc_20768:
    cmpi.w  #$60,d3                                     ; 20768
    bcs.b   loc_2078C                                   ; 2076C
    tst.b   $64(a6)                                     ; 2076E espera
    bne.b   loc_2078C                                   ; 20772
    move.w  $ed32.w,d4                                  ; 20774 camera_x
    addi.w  #$a0,d4                                     ; 20778
    sub.w   $2c(a6),d4                                  ; 2077C x_base
    bpl.b   loc_20784                                   ; 20780
    neg.w   d4                                          ; 20782
loc_20784:
    cmpi.w  #$80,d4                                     ; 20784
    bcs.w   loc_20928                                   ; 20788
loc_2078C:
    moveq   #$0,d6                                      ; 2078C
    tst.w   d7                                          ; 2078E
    bmi.b   loc_20798                                   ; 20790
    bne.b   loc_207A4                                   ; 20792
    tst.w   d1                                          ; 20794
    bpl.b   loc_207A4                                   ; 20796
loc_20798:
    bsr.b   sub_207B6                                   ; 20798
    tst.w   d0                                          ; 2079A
    bmi.w   loc_20912                                   ; 2079C
    bra.w   loc_2084C                                   ; 207A0
loc_207A4:
    neg.w   d1                                          ; 207A4
    bsr.b   sub_207B6                                   ; 207A6
    tst.w   d0                                          ; 207A8
    bmi.w   loc_20912                                   ; 207AA
    neg.w   $44(a6)                                     ; 207AE alvo_vel_x
    bra.w   loc_2084C                                   ; 207B2

sub_207B6:
    tst.w   d1                                          ; 207B6
    bpl.b   sub_20800                                   ; 207B8
    tst.b   $64(a6)                                     ; 207BA espera
    beq.b   loc_207CA                                   ; 207BE
    bsr.w   sub_20800                                   ; 207C0
    neg.w   $44(a6)                                     ; 207C4 alvo_vel_x
    rts                                                 ; 207C8
loc_207CA:
    neg.w   d1                                          ; 207CA
    cmpi.w  #$10,d1                                     ; 207CC
    bcc.b   loc_207E0                                   ; 207D0
    tst.w   d7                                          ; 207D2
    beq.b   loc_207E0                                   ; 207D4
    tst.w   d2                                          ; 207D6
    beq.b   sub_20800                                   ; 207D8
    bset.b  #$1,d6                                      ; 207DA
    bra.b   loc_20804                                   ; 207DE
loc_207E0:
    bset.b  #$1,d6                                      ; 207E0
    move.w  d2,d3                                       ; 207E4
    bpl.b   loc_207EA                                   ; 207E6
    neg.w   d3                                          ; 207E8
loc_207EA:
    tst.b   d7                                          ; 207EA
    beq.b   loc_20804                                   ; 207EC
    cmpi.w  #$10,d3                                     ; 207EE
    bcs.b   loc_207FC                                   ; 207F2
    cmpi.w  #$80,d1                                     ; 207F4
    bcc.b   loc_20848                                   ; 207F8
    bra.b   loc_20814                                   ; 207FA
loc_207FC:
    neg.w   d2                                          ; 207FC
    bra.b   loc_20808                                   ; 207FE

sub_20800:
    bset.b  #$0,d6                                      ; 20800
loc_20804:
    tst.w   d2                                          ; 20804
    beq.b   loc_20814                                   ; 20806
loc_20808:
    bpl.b   loc_20810                                   ; 20808
    bset.b  #$2,d6                                      ; 2080A
    bra.b   loc_20814                                   ; 2080E
loc_20810:
    bset.b  #$3,d6                                      ; 20810
loc_20814:
    lea.l   loc_198A4.l,a0                              ; 20814
    andi.w  #$f,d6                                      ; 2081A
    add.w   d6,d6                                       ; 2081E
    add.w   d6,d6                                       ; 20820
    adda.w  d6,a0                                       ; 20822
    move.w  (a0)+,d0                                    ; 20824
    move.w  (a0)+,d6                                    ; 20826
    btst.b  #$3,$0.w(a6)                                ; 20828 flags
    bne.b   loc_20838                                   ; 2082E
    add.w   d0,d0                                       ; 20830
    add.w   d0,d0                                       ; 20832
    add.w   d6,d6                                       ; 20834
    add.w   d6,d6                                       ; 20836
loc_20838:
    add.w   d0,d0                                       ; 20838
    add.w   d6,d6                                       ; 2083A
    move.w  d0,$44(a6)                                  ; 2083C alvo_vel_x
    move.w  d6,$4a(a6)                                  ; 20840 alvo_vel_z
    moveq   #$0,d0                                      ; 20844
    rts                                                 ; 20846
loc_20848:
    moveq   #-$1,d0                                     ; 20848
    rts                                                 ; 2084A
loc_2084C:
    move.b  $58(a6),d0                                  ; 2084C colisao
    andi.w  #$c0,d0                                     ; 20850
    beq.b   loc_20870                                   ; 20854
    move.w  $40(a6),d1                                  ; 20856 vel_x
    btst.b  #$6,d0                                      ; 2085A
    bne.b   loc_20862                                   ; 2085E
    neg.w   d1                                          ; 20860
loc_20862:
    tst.w   d1                                          ; 20862
    bmi.b   loc_20870                                   ; 20864
    cmpi.w  #$41,$66(a6)                                ; 20866 altura_do_degrau
    bcs.w   loc_20A36                                   ; 2086C
loc_20870:
    moveq   #$0,d1                                      ; 20870
    move.w  $2c(a5),d0                                  ; 20872
    sub.w   $2c(a6),d0                                  ; 20876 x_base
    beq.b   loc_2089E                                   ; 2087A
    tst.w   d0                                          ; 2087C
    bpl.b   loc_20890                                   ; 2087E
    bset.b  #$7,$c(a6)                                  ; 20880 direcao(b7)/costas(b4)
    tst.w   $44(a6)                                     ; 20886 alvo_vel_x
    bmi.b   loc_2089E                                   ; 2088A
    moveq   #$1,d1                                      ; 2088C
    bra.b   loc_2089E                                   ; 2088E
loc_20890:
    bclr.b  #$7,$c(a6)                                  ; 20890 direcao(b7)/costas(b4)
    tst.w   $44(a6)                                     ; 20896 alvo_vel_x
    bpl.b   loc_2089E                                   ; 2089A
    moveq   #$1,d1                                      ; 2089C
loc_2089E:
    bset.b  #$4,$c(a6)                                  ; 2089E direcao(b7)/costas(b4)
    move.w  $30(a5),d0                                  ; 208A4
    addq.w  #$4,d0                                      ; 208A8
    sub.w   $30(a6),d0                                  ; 208AA z_base
    bpl.b   loc_208B6                                   ; 208AE
    bclr.b  #$4,$c(a6)                                  ; 208B0 direcao(b7)/costas(b4)
loc_208B6:
    btst.b  #$4,$c(a6)                                  ; 208B6 direcao(b7)/costas(b4)
    beq.b   loc_208D2                                   ; 208BC
    lea.l   script_21136(pc),a0                         ; 208BE script_21136
    tst.w   $4a(a6)                                     ; 208C2 alvo_vel_z
    bmi.b   loc_208CC                                   ; 208C6
    tst.w   d1                                          ; 208C8
    beq.b   loc_208E4                                   ; 208CA
loc_208CC:
    lea.l   script_2118A(pc),a0                         ; 208CC script_2118A
    bra.b   loc_208E4                                   ; 208D0
loc_208D2:
    lea.l   script_211DE(pc),a0                         ; 208D2 script_211DE
    tst.w   $4a(a6)                                     ; 208D6 alvo_vel_z
    bpl.b   loc_208E0                                   ; 208DA
    tst.w   d1                                          ; 208DC
    beq.b   loc_208E4                                   ; 208DE
loc_208E0:
    lea.l   script_21232(pc),a0                         ; 208E0 script_21232
loc_208E4:
    cmp.b   $25(a6),d1                                  ; 208E4
    beq.b   loc_208F2                                   ; 208E8
    neg.b   $23(a6)                                     ; 208EA passo_do_script
    addq.b  #$5,$23(a6)                                 ; 208EE passo_do_script
loc_208F2:
    move.b  d1,$25(a6)                                  ; 208F2
    move.l  a0,$28(a6)                                  ; 208F6 script
    tst.w   $44(a6)                                     ; 208FA alvo_vel_x
    bne.w   loc_20F7A                                   ; 208FE
    tst.w   $4a(a6)                                     ; 20902 alvo_vel_z
    bne.w   loc_20F7A                                   ; 20906
    addq.b  #$1,$24(a6)                                 ; 2090A duracao_do_passo
    bra.w   loc_20F7A                                   ; 2090E
loc_20912:
    clr.b   $3c(a6)                                     ; 20912
    move.w  #$20,d0                                     ; 20916
    neg.w   d7                                          ; 2091A
    move.w  #$300,$44(a6)                               ; 2091C alvo_vel_x
    lea.l   script_21286(pc),a0                         ; 20922 script_21286
    bra.b   loc_2093C                                   ; 20926
loc_20928:
    move.b  #$1,$3c(a6)                                 ; 20928
    move.w  #$ffa0,d0                                   ; 2092E
    move.w  #$400,$44(a6)                               ; 20932 alvo_vel_x
    lea.l   script_212DA(pc),a0                         ; 20938 script_212DA
loc_2093C:
    move.l  a0,$28(a6)                                  ; 2093C script
    bclr.b  #$7,$c(a6)                                  ; 20940 direcao(b7)/costas(b4)
    move.w  #$80,$42(a6)                                ; 20946 acel_x
    tst.w   d7                                          ; 2094C
    bmi.b   loc_2095C                                   ; 2094E
    bset.b  #$7,$c(a6)                                  ; 20950 direcao(b7)/costas(b4)
    neg.w   $44(a6)                                     ; 20956 alvo_vel_x
    neg.w   d0                                          ; 2095A
loc_2095C:
    add.w   $2c(a5),d0                                  ; 2095C
    move.w  d0,$3a(a6)                                  ; 20960
    move.b  #$2,$22(a6)                                 ; 20964 estado
    moveq   #$0,d0                                      ; 2096A
    move.w  d0,$46(a6)                                  ; 2096C vel_z
    move.w  d0,$4a(a6)                                  ; 20970 alvo_vel_z
    move.b  d0,$23(a6)                                  ; 20974 passo_do_script
    move.b  #$1,$24(a6)                                 ; 20978 duracao_do_passo

maca_4_estado_02_investida:
    move.w  $3a(a6),d0                                  ; 2097E
    sub.w   $2c(a6),d0                                  ; 20982 x_base
    tst.w   $44(a6)                                     ; 20986 alvo_vel_x
    bmi.b   loc_20992                                   ; 2098A
    tst.w   d0                                          ; 2098C
    bpl.b   loc_20996                                   ; 2098E
    bra.b   loc_209B6                                   ; 20990
loc_20992:
    tst.w   d0                                          ; 20992
    bpl.b   loc_209B6                                   ; 20994
loc_20996:
    move.b  $58(a6),d0                                  ; 20996 colisao
    andi.w  #$c0,d0                                     ; 2099A
    beq.w   loc_20F7A                                   ; 2099E
    cmpi.w  #$41,$66(a6)                                ; 209A2 altura_do_degrau
    bcs.w   loc_20A36                                   ; 209A8
    move.b  #$1e,$64(a6)                                ; 209AC espera
    bra.w   loc_205D0                                   ; 209B2
loc_209B6:
    tst.b   $3c(a6)                                     ; 209B6
    bne.b   loc_209C0                                   ; 209BA
    bra.w   loc_205D0                                   ; 209BC
loc_209C0:
    move.b  #$3,$22(a6)                                 ; 209C0 estado
    move.w  #$fd00,$4c(a6)                              ; 209C6 vel_y
    clr.b   $23(a6)                                     ; 209CC passo_do_script
    move.b  #$1,$24(a6)                                 ; 209D0 duracao_do_passo
    lea.l   script_21596(pc),a0                         ; 209D6 script_21596
    move.l  a0,$28(a6)                                  ; 209DA script
    bclr.b  #$4,$58(a6)                                 ; 209DE colisao
    clr.b   $25(a6)                                     ; 209E4

maca_4_estado_03_salto_da_investida:
    btst.b  #$4,$58(a6)                                 ; 209E8 colisao
    bne.b   loc_20A18                                   ; 209EE
    tst.b   $25(a6)                                     ; 209F0
    bne.b   loc_20A10                                   ; 209F4
    move.b  $58(a6),d0                                  ; 209F6 colisao
    andi.w  #$c0,d0                                     ; 209FA
    bne.b   loc_20A10                                   ; 209FE
    moveq   #$1,d5                                      ; 20A00
    move.l  a5,-(a7)                                    ; 20A02
    moveq   #$0,d0                                      ; 20A04
    movea.l (a7)+,a5                                    ; 20A06
    tst.b   d0                                          ; 20A08
    beq.w   loc_20F7A                                   ; 20A0A
    bra.b   loc_20A18                                   ; 20A0E
loc_20A10:
    clr.w   $40(a6)                                     ; 20A10 vel_x
    clr.w   $44(a6)                                     ; 20A14 alvo_vel_x
loc_20A18:
    move.b  #$80,d6                                     ; 20A18
    moveq   #$0,d7                                      ; 20A1C
    tst.w   $44(a6)                                     ; 20A1E alvo_vel_x
    bmi.w   loc_205D0                                   ; 20A22
    move.b  #$40,d6                                     ; 20A26
    bra.w   loc_205D0                                   ; 20A2A
    move.b  #$5,$22(a6)                                 ; 20A2E estado
    bra.b   loc_20A3C                                   ; 20A34
loc_20A36:
    move.b  #$4,$22(a6)                                 ; 20A36 estado
loc_20A3C:
    lea.l   script_215AE(pc),a0                         ; 20A3C script_215AE
    move.l  a0,$28(a6)                                  ; 20A40 script
    move.b  #$7,$24(a6)                                 ; 20A44 duracao_do_passo
    moveq   #$0,d0                                      ; 20A4A
    move.b  d0,$23(a6)                                  ; 20A4C passo_do_script
    move.w  d0,$40(a6)                                  ; 20A50 vel_x
    move.w  d0,$42(a6)                                  ; 20A54 acel_x
    move.w  d0,$44(a6)                                  ; 20A58 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 20A5C vel_z
    move.w  d0,$4a(a6)                                  ; 20A60 alvo_vel_z
    move.w  #$10,$42(a6)                                ; 20A64 acel_x
    bclr.b  #$4,$58(a6)                                 ; 20A6A colisao

maca_4_estado_04_salto_de_degrau:
    cmpi.b  #$1,$23(a6)                                 ; 20A70 passo_do_script
    bcs.w   loc_20F7A                                   ; 20A76
    bne.b   loc_20AA0                                   ; 20A7A
    cmpi.b  #$1,$24(a6)                                 ; 20A7C duracao_do_passo
    bne.w   loc_20F7A                                   ; 20A82
    move.w  #$fa00,d0                                   ; 20A86
    cmpi.b  #$4,$22(a6)                                 ; 20A8A estado
    beq.b   loc_20A96                                   ; 20A90
    move.w  #$f800,d0                                   ; 20A92
loc_20A96:
    move.w  d0,$4c(a6)                                  ; 20A96 vel_y
    bclr.b  #$4,$58(a6)                                 ; 20A9A colisao
loc_20AA0:
    btst.b  #$4,$58(a6)                                 ; 20AA0 colisao
    bne.b   loc_20AD6                                   ; 20AA6
    move.b  #$ff,$24(a6)                                ; 20AA8 duracao_do_passo
    move.b  #$2,$23(a6)                                 ; 20AAE passo_do_script
    tst.b   $4c(a6)                                     ; 20AB4 vel_y
    bmi.b   loc_20AC0                                   ; 20AB8
    move.b  #$3,$23(a6)                                 ; 20ABA passo_do_script
loc_20AC0:
    move.w  #$ff00,d1                                   ; 20AC0
    btst.b  #$7,$c(a6)                                  ; 20AC4 direcao(b7)/costas(b4)
    bne.b   loc_20ACE                                   ; 20ACA
    neg.w   d1                                          ; 20ACC
loc_20ACE:
    move.w  d1,$44(a6)                                  ; 20ACE alvo_vel_x
    bra.w   loc_20F7A                                   ; 20AD2
loc_20AD6:
    cmpi.b  #$4,$23(a6)                                 ; 20AD6 passo_do_script
    beq.b   loc_20B06                                   ; 20ADC
    move.b  #$4,$22(a6)                                 ; 20ADE estado
    lea.l   script_215AE(pc),a0                         ; 20AE4 script_215AE
    move.l  a0,$28(a6)                                  ; 20AE8 script
    move.b  #$4,$23(a6)                                 ; 20AEC passo_do_script
    move.b  #$7,$24(a6)                                 ; 20AF2 duracao_do_passo
    moveq   #$0,d0                                      ; 20AF8
    move.w  d0,$40(a6)                                  ; 20AFA vel_x
    move.w  d0,$42(a6)                                  ; 20AFE acel_x
    move.w  d0,$44(a6)                                  ; 20B02 alvo_vel_x
loc_20B06:
    cmpi.b  #$1,$24(a6)                                 ; 20B06 duracao_do_passo
    beq.w   loc_2053E                                   ; 20B0C
    bra.w   loc_20F7A                                   ; 20B10
loc_20B14:
    move.b  #$19,$22(a6)                                ; 20B14 estado
    lea.l   script_215F6(pc),a0                         ; 20B1A script_215F6
    move.l  a0,$28(a6)                                  ; 20B1E script
    move.b  #$1,$24(a6)                                 ; 20B22 duracao_do_passo
    moveq   #$0,d0                                      ; 20B28
    move.b  d0,$23(a6)                                  ; 20B2A passo_do_script
    move.w  d0,$40(a6)                                  ; 20B2E vel_x
    move.w  d0,$42(a6)                                  ; 20B32 acel_x
    move.w  d0,$44(a6)                                  ; 20B36 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 20B3A vel_z
    move.w  d0,$48(a6)                                  ; 20B3E acel_z
    move.w  d0,$4a(a6)                                  ; 20B42 alvo_vel_z

maca_4_estado_25_pulo_contra_montado:
    cmpi.b  #$1,$23(a6)                                 ; 20B46 passo_do_script
    bcs.w   loc_20F7A                                   ; 20B4C
    bne.b   loc_20B68                                   ; 20B50
    cmpi.b  #$1,$24(a6)                                 ; 20B52 duracao_do_passo
    bne.w   loc_20F7A                                   ; 20B58
    move.w  #$fc00,$4c(a6)                              ; 20B5C vel_y
    bclr.b  #$4,$58(a6)                                 ; 20B62 colisao
loc_20B68:
    btst.b  #$4,$58(a6)                                 ; 20B68 colisao
    bne.w   loc_2053E                                   ; 20B6E
    bra.w   loc_20F7A                                   ; 20B72

maca_4_estado_26_sem_uso:
    move.w  $ec2a.w,d0                                  ; 20B76 contador_de_quadros
    andi.w  #$7,d0                                      ; 20B7A
    cmp.b   $f(a6),d0                                   ; 20B7E fase_de_decisao
    beq.b   loc_20B88                                   ; 20B82
    moveq   #-$1,d3                                     ; 20B84
    rts                                                 ; 20B86
loc_20B88:
    lea.l   tabela_de_alcance_dos_golpes_maca_4(pc),a1  ; 20B88 tabela_de_alcance_dos_golpes_maca_4
    jmp     ia_escolhe_ataque.l                         ; 20B8C
loc_20B92:
    move.b  $3d(a6),d0                                  ; 20B92 temperamento
    andi.b  #$3,d0                                      ; 20B96
    bne.b   loc_20BA4                                   ; 20B9A
    tst.b   $1(a5)                                      ; 20B9C
    bne.w   loc_20B14                                   ; 20BA0
loc_20BA4:
    lea.l   tabela_de_golpes_maca_4(pc),a0              ; 20BA4 tabela_de_golpes_maca_4
    add.w   d3,d3                                       ; 20BA8
    add.w   d3,d3                                       ; 20BAA
    movea.l (a0,d3.w),a0                                ; 20BAC
    jmp     (a0)                                        ; 20BB0

maca_4_golpe_0:
    cmpi.b  #$11,$22(a6)                                ; 20BB2 estado
    beq.b   maca_4_golpe_1                              ; 20BB8
    move.b  #$10,$22(a6)                                ; 20BBA estado
    lea.l   script_2132E(pc),a0                         ; 20BC0 script_2132E
    bra.b   loc_20BEE                                   ; 20BC4

maca_4_golpe_1:
    move.b  #$12,$22(a6)                                ; 20BC6 estado
    lea.l   script_21492(pc),a0                         ; 20BCC script_21492
    bra.b   loc_20BEE                                   ; 20BD0

maca_4_golpe_2:
    move.b  #$15,$22(a6)                                ; 20BD2 estado
    lea.l   script_214FC(pc),a0                         ; 20BD8 script_214FC
    bra.b   loc_20BEE                                   ; 20BDC
    move.b  #$18,$22(a6)                                ; 20BDE estado
    bchg.b  #$7,$c(a6)                                  ; 20BE4 direcao(b7)/costas(b4)
    lea.l   loc_2158E(pc),a0                            ; 20BEA
loc_20BEE:
    move.l  a0,$28(a6)                                  ; 20BEE script
    move.b  #$1,$24(a6)                                 ; 20BF2 duracao_do_passo
    moveq   #$0,d0                                      ; 20BF8
    move.b  d0,$23(a6)                                  ; 20BFA passo_do_script
    move.w  d0,$40(a6)                                  ; 20BFE vel_x
    move.w  d0,$42(a6)                                  ; 20C02 acel_x
    move.w  d0,$44(a6)                                  ; 20C06 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 20C0A vel_z
    move.w  d0,$48(a6)                                  ; 20C0E acel_z
    move.w  d0,$4a(a6)                                  ; 20C12 alvo_vel_z
    move.b  #$98,$3e(a6)                                ; 20C16 som_do_golpe

maca_4_estado_16_ataque_1:
    tst.b   $23(a6)                                     ; 20C1C passo_do_script
    bne.w   loc_20F7A                                   ; 20C20
    cmpi.b  #$2,$24(a6)                                 ; 20C24 duracao_do_passo
    bcs.w   loc_20F7A                                   ; 20C2A
    beq.w   loc_2053E                                   ; 20C2E
    bsr.w   maca_4_estado_26_sem_uso                    ; 20C32
    tst.w   d3                                          ; 20C36
    bpl.w   loc_20B92                                   ; 20C38
    bra.w   loc_20F7A                                   ; 20C3C

maca_4_reacao_00:
    cmpi.b  #$2,$7b(a6)                                 ; 20C40 vulnerabilidade
    bcc.w   maca_4_reacao_04                            ; 20C46
    tst.b   $70(a6)                                     ; 20C4A energia
    beq.w   maca_4_reacao_04                            ; 20C4E
    moveq   #-$6d,d0                                    ; 20C52
    tst.b   $7b(a6)                                     ; 20C54 vulnerabilidade
    bne.b   maca_4_reacao_01                            ; 20C58
    move.b  #$6,$22(a6)                                 ; 20C5A estado
    lea.l   script_21670(pc),a0                         ; 20C60 script_21670
    bra.b   loc_20C94                                   ; 20C64

maca_4_reacao_01:
    moveq   #-$6d,d0                                    ; 20C66
    move.b  #$2,$79(a6)                                 ; 20C68 golpe_recebido
    move.b  #$7,$22(a6)                                 ; 20C6E estado
    lea.l   script_216A0(pc),a0                         ; 20C74 script_216A0
    bra.b   loc_20C94                                   ; 20C78

maca_4_reacao_02:
    moveq   #-$6c,d0                                    ; 20C7A
    move.b  #$8,$22(a6)                                 ; 20C7C estado
    lea.l   script_216D0(pc),a0                         ; 20C82 script_216D0
    bra.b   loc_20C94                                   ; 20C86

maca_4_reacao_03:
    moveq   #-$6c,d0                                    ; 20C88
    move.b  #$9,$22(a6)                                 ; 20C8A estado
    lea.l   script_216D0(pc),a0                         ; 20C90 script_216D0
loc_20C94:
    move.b  $79(a6),$7b(a6)                             ; 20C94 golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                     ; 20C9A golpe_recebido
    move.l  a0,$28(a6)                                  ; 20C9E script
    jsr     toca_som.l                                  ; 20CA2 Poe o comando D0 na fila $EC40.
    clr.b   $23(a6)                                     ; 20CA8 passo_do_script
    move.b  #$1,$24(a6)                                 ; 20CAC duracao_do_passo
    moveq   #$0,d0                                      ; 20CB2
    move.w  d0,$40(a6)                                  ; 20CB4 vel_x
    move.w  d0,$44(a6)                                  ; 20CB8 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 20CBC vel_z
    move.w  d0,$4a(a6)                                  ; 20CC0 alvo_vel_z
    move.b  $7a(a6),d0                                  ; 20CC4
    jmp     desconta_energia.l                          ; 20CC8

maca_4_estado_06_atingido_1:
    tst.b   $23(a6)                                     ; 20CCE passo_do_script
    bne.w   loc_20F7A                                   ; 20CD2
    cmpi.b  #$2,$24(a6)                                 ; 20CD6 duracao_do_passo
    bne.w   loc_20F7A                                   ; 20CDC
    clr.b   $7b(a6)                                     ; 20CE0 vulnerabilidade
    bra.w   loc_2053E                                   ; 20CE4

maca_4_reacao_04:
    move.b  #$ff,$79(a6)                                ; 20CE8 golpe_recebido
    move.b  #$a,$22(a6)                                 ; 20CEE estado
    lea.l   script_216F4(pc),a0                         ; 20CF4 script_216F4
    bra.b   loc_20D0A                                   ; 20CF8
    move.b  #$ff,$79(a6)                                ; 20CFA golpe_recebido
    move.b  #$b,$22(a6)                                 ; 20D00 estado
    lea.l   script_216F4(pc),a0                         ; 20D06 script_216F4
loc_20D0A:
    move.b  $79(a6),$7b(a6)                             ; 20D0A golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                     ; 20D10 golpe_recebido
    move.l  a0,$28(a6)                                  ; 20D14 script
    clr.b   $23(a6)                                     ; 20D18 passo_do_script
    move.b  #$1,$24(a6)                                 ; 20D1C duracao_do_passo
    moveq   #$0,d0                                      ; 20D22
    move.w  d0,$46(a6)                                  ; 20D24 vel_z
    move.w  d0,$4a(a6)                                  ; 20D28 alvo_vel_z
    move.w  #$fd00,d1                                   ; 20D2C
    btst.b  #$7,$c(a6)                                  ; 20D30 direcao(b7)/costas(b4)
    beq.b   loc_20D3A                                   ; 20D36
    neg.w   d1                                          ; 20D38
loc_20D3A:
    move.w  #$fc00,$4c(a6)                              ; 20D3A vel_y
    move.w  d1,$40(a6)                                  ; 20D40 vel_x
    move.w  d1,$44(a6)                                  ; 20D44 alvo_vel_x
    bclr.b  #$4,$58(a6)                                 ; 20D48 colisao
    move.b  $7a(a6),d0                                  ; 20D4E
    jsr     desconta_energia.l                          ; 20D52 Desconta D0 da energia +$70.
    moveq   #-$6b,d0                                    ; 20D58
    jsr     toca_som.l                                  ; 20D5A Poe o comando D0 na fila $EC40.
    tst.b   $70(a6)                                     ; 20D60 energia
    bne.b   loc_20D70                                   ; 20D64
    moveq   #$1,d1                                      ; 20D66
    jsr     sub_195E2.l                                 ; 20D68
    moveq   #$53,d0                                     ; 20D6E
loc_20D70:
    jmp     toca_som.l                                  ; 20D70

maca_4_estado_10_derrubado_1:
    btst.b  #$4,$58(a6)                                 ; 20D76 colisao
    bne.w   loc_20E2A                                   ; 20D7C
    bra.w   loc_20F7A                                   ; 20D80

maca_4_reacao_06:
    move.b  #$ff,$7b(a6)                                ; 20D84 vulnerabilidade
    clr.b   $79(a6)                                     ; 20D8A golpe_recebido
    move.b  #$c,$22(a6)                                 ; 20D8E estado
    lea.l   script_2173C(pc),a0                         ; 20D94 script_2173C
    move.l  a0,$28(a6)                                  ; 20D98 script
    clr.b   $23(a6)                                     ; 20D9C passo_do_script
    move.b  #$d,$24(a6)                                 ; 20DA0 duracao_do_passo
    moveq   #$0,d0                                      ; 20DA6
    move.w  d0,$40(a6)                                  ; 20DA8 vel_x
    move.w  d0,$44(a6)                                  ; 20DAC alvo_vel_x
    move.w  d0,$46(a6)                                  ; 20DB0 vel_z
    move.w  d0,$4a(a6)                                  ; 20DB4 alvo_vel_z
    rts                                                 ; 20DB8

maca_4_estado_12_arremessado:
    cmpi.b  #$4,$23(a6)                                 ; 20DBA passo_do_script
    beq.b   loc_20DFA                                   ; 20DC0
    bcs.w   loc_20F7A                                   ; 20DC2
    btst.b  #$4,$58(a6)                                 ; 20DC6 colisao
    beq.w   loc_20F7A                                   ; 20DCC
    moveq   #$4,d0                                      ; 20DD0
    jsr     desconta_energia.l                          ; 20DD2 Desconta D0 da energia +$70.
    bchg.b  #$7,$c(a6)                                  ; 20DD8 direcao(b7)/costas(b4)
    tst.b   $70(a6)                                     ; 20DDE energia
    bne.w   loc_20E2A                                   ; 20DE2
    moveq   #$1,d1                                      ; 20DE6
    jsr     sub_195E2.l                                 ; 20DE8
    moveq   #$53,d0                                     ; 20DEE
    jsr     toca_som.l                                  ; 20DF0 Poe o comando D0 na fila $EC40.
    bra.w   loc_20E2A                                   ; 20DF6
loc_20DFA:
    move.w  #$ffe0,d0                                   ; 20DFA
    move.w  #$fd00,d1                                   ; 20DFE
    btst.b  #$7,$c(a6)                                  ; 20E02 direcao(b7)/costas(b4)
    beq.b   loc_20E0E                                   ; 20E08
    neg.w   d0                                          ; 20E0A
    neg.w   d1                                          ; 20E0C
loc_20E0E:
    add.w   d0,$10(a6)                                  ; 20E0E x
    subi.w  #$30,$18(a6)                                ; 20E12 y
    move.w  #$fe00,$4c(a6)                              ; 20E18 vel_y
    move.w  d1,$40(a6)                                  ; 20E1E vel_x
    move.w  d1,$44(a6)                                  ; 20E22 alvo_vel_x
    bra.w   loc_20F7A                                   ; 20E26
loc_20E2A:
    move.b  #$1,$eca5.w                                 ; 20E2A
    tst.b   $70(a6)                                     ; 20E30 energia
    beq.w   sub_20E8E                                   ; 20E34
    move.b  #$ff,$7b(a6)                                ; 20E38 vulnerabilidade
    clr.b   $79(a6)                                     ; 20E3E golpe_recebido
    move.b  #$d,$22(a6)                                 ; 20E42 estado
    lea.l   script_2179C(pc),a0                         ; 20E48 script_2179C
    move.l  a0,$28(a6)                                  ; 20E4C script
    clr.b   $23(a6)                                     ; 20E50 passo_do_script
    move.b  #$1,$24(a6)                                 ; 20E54 duracao_do_passo
    moveq   #$0,d0                                      ; 20E5A
    move.w  d0,$40(a6)                                  ; 20E5C vel_x
    move.w  d0,$44(a6)                                  ; 20E60 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 20E64 vel_z
    move.w  d0,$4a(a6)                                  ; 20E68 alvo_vel_z
    moveq   #-$69,d0                                    ; 20E6C
    jmp     toca_som.l                                  ; 20E6E

maca_4_estado_13_levantando:
    tst.b   $23(a6)                                     ; 20E74 passo_do_script
    bne.w   loc_20F7A                                   ; 20E78
    cmpi.b  #$2,$24(a6)                                 ; 20E7C duracao_do_passo
    bne.w   loc_20F7A                                   ; 20E82
    clr.b   $7b(a6)                                     ; 20E86 vulnerabilidade
    bra.w   loc_2053E                                   ; 20E8A

sub_20E8E:
    move.b  #$ff,$7b(a6)                                ; 20E8E vulnerabilidade
    clr.b   $79(a6)                                     ; 20E94 golpe_recebido
    move.b  #$e,$22(a6)                                 ; 20E98 estado
    lea.l   script_217E4(pc),a0                         ; 20E9E script_217E4
    move.l  a0,$28(a6)                                  ; 20EA2 script
    clr.b   $23(a6)                                     ; 20EA6 passo_do_script
    move.b  #$1,$24(a6)                                 ; 20EAA duracao_do_passo
    moveq   #$0,d0                                      ; 20EB0
    move.w  d0,$40(a6)                                  ; 20EB2 vel_x
    move.w  d0,$44(a6)                                  ; 20EB6 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 20EBA vel_z
    move.w  d0,$4a(a6)                                  ; 20EBE alvo_vel_z
    moveq   #-$69,d0                                    ; 20EC2
    jmp     toca_som.l                                  ; 20EC4

maca_4_estado_14_morrendo:
    tst.b   $23(a6)                                     ; 20ECA passo_do_script
    beq.w   loc_20F7A                                   ; 20ECE
    bsr.b   sub_20ED6                                   ; 20ED2
    bra.b   maca_4_estado_15_sumindo                    ; 20ED4

sub_20ED6:
    move.b  #$ff,$7b(a6)                                ; 20ED6 vulnerabilidade
    clr.b   $79(a6)                                     ; 20EDC golpe_recebido
    move.b  #$f,$22(a6)                                 ; 20EE0 estado
    lea.l   script_21808(pc),a0                         ; 20EE6 script_21808
    move.l  a0,$28(a6)                                  ; 20EEA script
    clr.b   $23(a6)                                     ; 20EEE passo_do_script
    move.b  #$1,$24(a6)                                 ; 20EF2 duracao_do_passo
    moveq   #$0,d0                                      ; 20EF8
    move.w  d0,$40(a6)                                  ; 20EFA vel_x
    move.w  d0,$44(a6)                                  ; 20EFE alvo_vel_x
    move.w  d0,$46(a6)                                  ; 20F02 vel_z
    move.w  d0,$4a(a6)                                  ; 20F06 alvo_vel_z
    subq.w  #$1,$ed5a.w                                 ; 20F0A inimigos_vivos
    move.b  $b(a6),$3f(a6)                              ; 20F0E paleta; variante
    move.b  #$1e,$26(a6)                                ; 20F14 temporizador
    rts                                                 ; 20F1A

maca_4_estado_15_sumindo:
    btst.b  #$3,$0.w(a6)                                ; 20F1C flags
    beq.b   loc_20F66                                   ; 20F22
    tst.b   $26(a6)                                     ; 20F24 temporizador
    beq.w   loc_20F7A                                   ; 20F28
    subq.b  #$1,$26(a6)                                 ; 20F2C temporizador
    bne.b   loc_20F42                                   ; 20F30
    move.b  #$97,$b(a6)                                 ; 20F32 paleta
    bsr.b   sub_20F56                                   ; 20F38
    move.b  $a(a6),$5d(a6)                              ; 20F3A
    rts                                                 ; 20F40
loc_20F42:
    move.b  $3f(a6),$b(a6)                              ; 20F42 variante; paleta
    btst.b  #$0,$26(a6)                                 ; 20F48 temporizador
    bne.b   sub_20F56                                   ; 20F4E
    move.b  #$0,$b(a6)                                  ; 20F50 paleta

sub_20F56:
    jsr     libera_paleta.l                             ; 20F56 Libera a linha de paleta do objeto.
    jsr     aloca_paleta.l                              ; 20F5C Procura ou carrega a paleta +$0B numa das linhas do hardware.
    bra.w   loc_20F7A                                   ; 20F62
loc_20F66:
    clr.b   $7b(a6)                                     ; 20F66 vulnerabilidade
    clr.w   $0.w(a6)                                    ; 20F6A flags
    jsr     libera_paleta.l                             ; 20F6E Libera a linha de paleta do objeto.
    jmp     oculta_sprite.l                             ; 20F74
loc_20F7A:
    jsr     acelera_x.l                                 ; 20F7A Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z.l                                 ; 20F80 Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade.l                                 ; 20F86 Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao.l                           ; 20F8C Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     colisao_cenario.l                           ; 20F92 Compara com o mapa de alturas.
    jsr     ia_distancias.l                             ; 20F98 Distancia ao quadrado ate cada jogador e escolha do alvo.
    jsr     ia_montaria_livre.l                         ; 20F9E Procura montaria sem dono mais proxima que o jogador.
    jsr     script_com_caixa_salvando.l                 ; 20FA4 Salva a posicao base e cai em $BD66.
    jsr     toca_som_do_golpe.l                         ; 20FAA Toca +$3E no segundo passo do script.
    cmpi.b  #$17,$22(a6)                                ; 20FB0 estado
    beq.b   loc_20FDA                                   ; 20FB6
    jsr     sub_0ADB2.l                                 ; 20FB8
    tst.b   d0                                          ; 20FBE
    beq.b   loc_20FE8                                   ; 20FC0
    cmpi.b  #$10,$22(a6)                                ; 20FC2 estado
    bne.b   loc_20FDA                                   ; 20FC8
    move.b  #$11,$22(a6)                                ; 20FCA estado
    lea.l   script_213F8(pc),a0                         ; 20FD0 script_213F8
    move.l  a0,$28(a6)                                  ; 20FD4 script
    bra.b   loc_20FE8                                   ; 20FD8
loc_20FDA:
    cmpi.b  #$3,$22(a6)                                 ; 20FDA estado
    bne.b   loc_20FE8                                   ; 20FE0
    move.b  #$1,$25(a6)                                 ; 20FE2
loc_20FE8:
    tst.w   $74(a6)                                     ; 20FE8 parametro_de_aparicao
    beq.b   loc_20FF4                                   ; 20FEC
    jmp     oculta_sprite.l                             ; 20FEE
loc_20FF4:
    jmp     desenha_base_centro.l                       ; 20FF4
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 20FFA
    dc.w    $4E71,$4E71,$4E71,$4E71                     ; 2100A
loc_21012:
    dc.w    $5100,$3100,$4100,$2100,$0400,$3900,$2900,$4900; 21012
tabela_de_estados_maca_4:
    dc.l    maca_4_estado_00_parado
    dc.l    maca_4_estado_01_perseguindo
    dc.l    maca_4_estado_02_investida
    dc.l    maca_4_estado_03_salto_da_investida
    dc.l    maca_4_estado_04_salto_de_degrau
    dc.l    maca_4_estado_04_salto_de_degrau
    dc.l    maca_4_estado_06_atingido_1
    dc.l    maca_4_estado_06_atingido_1
    dc.l    maca_4_estado_06_atingido_1
    dc.l    maca_4_estado_06_atingido_1
    dc.l    maca_4_estado_10_derrubado_1
    dc.l    maca_4_estado_10_derrubado_1
    dc.l    maca_4_estado_12_arremessado
    dc.l    maca_4_estado_13_levantando
    dc.l    maca_4_estado_14_morrendo
    dc.l    maca_4_estado_15_sumindo
    dc.l    maca_4_estado_16_ataque_1
    dc.l    maca_4_estado_16_ataque_1
    dc.l    maca_4_estado_16_ataque_1
    dc.l    maca_4_estado_16_ataque_1
    dc.l    maca_4_estado_16_ataque_1
    dc.l    maca_4_estado_16_ataque_1
    dc.l    maca_4_estado_16_ataque_1
    dc.l    maca_4_estado_16_ataque_1
    dc.l    maca_4_estado_16_ataque_1
    dc.l    maca_4_estado_25_pulo_contra_montado
    dc.l    maca_4_estado_26_sem_uso
tabela_de_reacoes_maca_4:
    dc.l    maca_4_reacao_00
    dc.l    maca_4_reacao_01
    dc.l    maca_4_reacao_02
    dc.l    maca_4_reacao_03
    dc.l    maca_4_reacao_04
    dc.l    maca_4_reacao_04
    dc.l    maca_4_reacao_06
    dc.l    maca_4_reacao_06
    dc.l    maca_4_reacao_06
    dc.l    maca_4_reacao_06
    dc.l    maca_4_reacao_06
tabela_de_alcance_dos_golpes_maca_4:
    dc.w    $0002,$132E,$0002,$1492,$0002,$14FC,$0002,$14FC; 210BA
    dc.w    $0002,$14FC,$0002,$14FC,$0002,$14FC         ; 210CA
tabela_de_golpes_maca_4:
    dc.l    maca_4_golpe_0
    dc.l    maca_4_golpe_1
    dc.l    maca_4_golpe_2
    dc.l    maca_4_golpe_2
    dc.l    maca_4_golpe_2
    dc.l    maca_4_golpe_2
    dc.l    maca_4_golpe_2
    dc.w    $0000,$00FF,$0000,$0000                     ; 210F2
script_210FA:
* script de 12 bytes por passo, 2 passos
    dc.w    2
    dc.b    $10,$01,$00,$02,$00,$02,$F1,$03,$C6,$FC,$03,$D9     ; dur 16 dx 2 dy 2 quadro 985
    dc.b    $20,$01,$00,$04,$00,$02,$ED,$FF,$C6,$FC,$03,$DA     ; dur 32 dx 4 dy 2 quadro 986
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 21114
script_2111E:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $10,$01,$00,$02,$00,$02,$FE,$FE,$FC,$FC,$03,$D9     ; dur 16 dx 2 dy 2 quadro 985
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2112C
script_21136:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $06,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C0     ; dur 6 dx 7 dy 11 quadro 960
    dc.b    $06,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C1     ; dur 6 dx 7 dy 11 quadro 961
    dc.b    $06,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C2     ; dur 6 dx 7 dy 11 quadro 962
    dc.b    $06,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C3     ; dur 6 dx 7 dy 11 quadro 963
    dc.b    $06,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C4     ; dur 6 dx 7 dy 11 quadro 964
    dc.b    $06,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C5     ; dur 6 dx 7 dy 11 quadro 965
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 21180
script_2118A:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $06,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C5     ; dur 6 dx 7 dy 11 quadro 965
    dc.b    $06,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C4     ; dur 6 dx 7 dy 11 quadro 964
    dc.b    $06,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C3     ; dur 6 dx 7 dy 11 quadro 963
    dc.b    $06,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C2     ; dur 6 dx 7 dy 11 quadro 962
    dc.b    $06,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C1     ; dur 6 dx 7 dy 11 quadro 961
    dc.b    $06,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C0     ; dur 6 dx 7 dy 11 quadro 960
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 211D4
script_211DE:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $06,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$C6     ; dur 6 dx 2 dy 9 quadro 966
    dc.b    $06,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$C7     ; dur 6 dx 2 dy 9 quadro 967
    dc.b    $06,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$C8     ; dur 6 dx 2 dy 9 quadro 968
    dc.b    $06,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$C9     ; dur 6 dx 2 dy 9 quadro 969
    dc.b    $06,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$CA     ; dur 6 dx 2 dy 9 quadro 970
    dc.b    $06,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$CB     ; dur 6 dx 2 dy 9 quadro 971
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 21228
script_21232:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $06,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$CB     ; dur 6 dx 2 dy 9 quadro 971
    dc.b    $06,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$CA     ; dur 6 dx 2 dy 9 quadro 970
    dc.b    $06,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$C9     ; dur 6 dx 2 dy 9 quadro 969
    dc.b    $06,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$C8     ; dur 6 dx 2 dy 9 quadro 968
    dc.b    $06,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$C7     ; dur 6 dx 2 dy 9 quadro 967
    dc.b    $06,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$C6     ; dur 6 dx 2 dy 9 quadro 966
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2127C
script_21286:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $06,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D2     ; dur 6 dx 2 dy 0 quadro 978
    dc.b    $06,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D3     ; dur 6 dx 2 dy 0 quadro 979
    dc.b    $06,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D4     ; dur 6 dx 2 dy 0 quadro 980
    dc.b    $06,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D5     ; dur 6 dx 2 dy 0 quadro 981
    dc.b    $06,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D6     ; dur 6 dx 2 dy 0 quadro 982
    dc.b    $06,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D7     ; dur 6 dx 2 dy 0 quadro 983
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 212D0
script_212DA:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $04,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D2     ; dur 4 dx 2 dy 0 quadro 978
    dc.b    $04,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D3     ; dur 4 dx 2 dy 0 quadro 979
    dc.b    $04,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D4     ; dur 4 dx 2 dy 0 quadro 980
    dc.b    $04,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D5     ; dur 4 dx 2 dy 0 quadro 981
    dc.b    $04,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D6     ; dur 4 dx 2 dy 0 quadro 982
    dc.b    $04,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D7     ; dur 4 dx 2 dy 0 quadro 983
    dc.w    $FFFF,$0103,$0005,$FA1C,$CCF0               ; 21324
script_2132E:
* script de 12 bytes por passo, 12 passos
    dc.w    12
    dc.b    $0A,$01,$FF,$F7,$00,$02,$07,$19,$C6,$FC,$03,$F1     ; dur 10 dx -9 dy 2 quadro 1009
    dc.b    $02,$01,$00,$02,$00,$02,$F1,$03,$C6,$FC,$03,$D9     ; dur 2 dx 2 dy 2 quadro 985
    dc.b    $03,$01,$FF,$F8,$00,$02,$05,$17,$C6,$FC,$03,$F1     ; dur 3 dx -8 dy 2 quadro 1009
    dc.b    $08,$01,$FF,$F8,$00,$02,$05,$17,$C6,$FC,$03,$F1     ; dur 8 dx -8 dy 2 quadro 1009
    dc.b    $04,$01,$00,$03,$00,$02,$EF,$01,$C6,$FC,$03,$F2     ; dur 4 dx 3 dy 2 quadro 1010
    dc.b    $01,$01,$00,$08,$00,$02,$E5,$F7,$C6,$FC,$03,$F3     ; dur 1 dx 8 dy 2 quadro 1011
    dc.b    $02,$01,$00,$08,$00,$02,$E5,$F7,$C6,$FC,$03,$F3     ; dur 2 dx 8 dy 2 quadro 1011
    dc.b    $03,$01,$FF,$FA,$00,$02,$01,$13,$C6,$FC,$03,$F4     ; dur 3 dx -6 dy 2 quadro 1012
    dc.b    $03,$01,$FF,$FA,$00,$02,$01,$13,$C6,$FC,$03,$F4     ; dur 3 dx -6 dy 2 quadro 1012
    dc.b    $03,$01,$00,$08,$00,$02,$E5,$F7,$C6,$FC,$03,$F3     ; dur 3 dx 8 dy 2 quadro 1011
    dc.b    $03,$01,$00,$03,$00,$02,$EF,$01,$C6,$FC,$03,$F2     ; dur 3 dx 3 dy 2 quadro 1010
    dc.b    $04,$01,$FF,$F7,$00,$02,$07,$19,$C6,$FC,$03,$F1     ; dur 4 dx -9 dy 2 quadro 1009
    dc.w    $8000,$0000,$83FF,$14EF,$8400,$F2D3,$8000,$0000; 213C0
    dc.w    $8401,$04C7,$8402,$13E6,$8402,$13E6,$8404,$01F0; 213D0
    dc.w    $8404,$01F0,$8000,$0000,$8000,$0000,$8000,$0000; 213E0
    dc.w    $0103,$0005,$FA1C,$CCF0                     ; 213F0
script_213F8:
* script de 12 bytes por passo, 9 passos
    dc.w    9
    dc.b    $1E,$01,$FF,$F8,$00,$02,$05,$17,$C6,$FC,$03,$F5     ; dur 30 dx -8 dy 2 quadro 1013
    dc.b    $02,$01,$00,$02,$00,$02,$F1,$03,$C6,$FC,$03,$D9     ; dur 2 dx 2 dy 2 quadro 985
    dc.b    $03,$01,$FF,$F8,$00,$02,$05,$17,$C6,$FC,$03,$F1     ; dur 3 dx -8 dy 2 quadro 1009
    dc.b    $04,$01,$FF,$F8,$00,$02,$05,$17,$C6,$FC,$03,$F1     ; dur 4 dx -8 dy 2 quadro 1009
    dc.b    $04,$01,$00,$03,$00,$02,$EF,$01,$C6,$FC,$03,$F2     ; dur 4 dx 3 dy 2 quadro 1010
    dc.b    $01,$01,$00,$08,$00,$02,$E5,$F7,$C6,$FC,$03,$F3     ; dur 1 dx 8 dy 2 quadro 1011
    dc.b    $02,$01,$00,$08,$00,$02,$E5,$F7,$C6,$FC,$03,$F3     ; dur 2 dx 8 dy 2 quadro 1011
    dc.b    $03,$01,$FF,$FA,$00,$02,$01,$13,$C6,$FC,$03,$F4     ; dur 3 dx -6 dy 2 quadro 1012
    dc.b    $03,$01,$FF,$F8,$00,$02,$05,$17,$C6,$FC,$03,$F5     ; dur 3 dx -8 dy 2 quadro 1013
    dc.w    $8000,$0000,$83FF,$14EF,$8400,$F2D3,$8000,$0000; 21466
    dc.w    $8401,$04C7,$8402,$13E6,$8402,$13E6,$8404,$01F0; 21476
    dc.w    $8405,$F4ED,$0203,$0003,$FA1C,$CFEF         ; 21486
script_21492:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $1E,$01,$00,$02,$00,$02,$F1,$03,$C6,$FC,$03,$D9     ; dur 30 dx 2 dy 2 quadro 985
    dc.b    $03,$01,$FF,$FA,$00,$02,$01,$13,$C6,$FC,$03,$F6     ; dur 3 dx -6 dy 2 quadro 1014
    dc.b    $03,$01,$FF,$FF,$00,$02,$F7,$09,$C6,$FC,$03,$F7     ; dur 3 dx -1 dy 2 quadro 1015
    dc.b    $01,$01,$00,$0A,$00,$02,$E1,$F3,$C6,$FC,$03,$F8     ; dur 1 dx 10 dy 2 quadro 1016
    dc.b    $02,$01,$00,$0A,$00,$02,$E1,$F3,$C6,$FC,$03,$F8     ; dur 2 dx 10 dy 2 quadro 1016
    dc.b    $03,$01,$00,$02,$00,$02,$F1,$03,$C6,$FC,$03,$D9     ; dur 3 dx 2 dy 2 quadro 985
    dc.w    $8000,$0000,$8406,$F0D4,$8407,$05D4,$8408,$0EE7; 214DC
    dc.w    $8408,$0EE7,$8000,$0000,$0506,$0004,$FA1C,$D1E2; 214EC
script_214FC:
* script de 12 bytes por passo, 9 passos
    dc.w    9
    dc.b    $04,$01,$00,$02,$00,$02,$F1,$03,$C6,$FC,$03,$D9     ; dur 4 dx 2 dy 2 quadro 985
    dc.b    $03,$01,$00,$02,$00,$02,$F1,$03,$C6,$FC,$03,$D9     ; dur 3 dx 2 dy 2 quadro 985
    dc.b    $03,$01,$00,$00,$00,$02,$F5,$07,$C6,$FC,$03,$F9     ; dur 3 dx 0 dy 2 quadro 1017
    dc.b    $04,$01,$FF,$F6,$00,$02,$09,$1B,$C6,$FC,$03,$FA     ; dur 4 dx -10 dy 2 quadro 1018
    dc.b    $01,$01,$00,$0A,$00,$02,$E1,$F3,$C6,$FC,$03,$FB     ; dur 1 dx 10 dy 2 quadro 1019
    dc.b    $01,$01,$00,$0A,$00,$02,$E1,$F3,$C6,$FC,$03,$FB     ; dur 1 dx 10 dy 2 quadro 1019
    dc.b    $02,$01,$FF,$FC,$00,$02,$FD,$0F,$C6,$FC,$03,$FC     ; dur 2 dx -4 dy 2 quadro 1020
    dc.b    $03,$01,$FF,$FA,$00,$02,$01,$13,$C6,$FC,$03,$FD     ; dur 3 dx -6 dy 2 quadro 1021
    dc.b    $03,$01,$FF,$FC,$00,$02,$FD,$0F,$C6,$FC,$03,$FE     ; dur 3 dx -4 dy 2 quadro 1022
    dc.w    $8000,$0000,$8000,$0000,$8000,$0000,$8409,$F2E0; 2156A
    dc.w    $840A,$0DDA,$840A,$0DDA,$840B,$16E5,$840C,$FEDF; 2157A
    dc.w    $840D,$EFD7                                 ; 2158A
loc_2158E:
    dc.w    $0506,$0000,$0015,$E4F2                     ; 2158E
script_21596:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $08,$01,$00,$00,$00,$00,$F5,$07,$CA,$00,$03,$D8     ; dur 8 dx 0 dy 0 quadro 984
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 215A4
script_215AE:
* script de 12 bytes por passo, 5 passos
    dc.w    5
    dc.b    $08,$01,$00,$06,$00,$02,$EF,$01,$C8,$FE,$03,$DD     ; dur 8 dx 6 dy 2 quadro 989
    dc.b    $04,$01,$00,$06,$00,$02,$EF,$01,$C8,$FE,$03,$DE     ; dur 4 dx 6 dy 2 quadro 990
    dc.b    $3C,$01,$FF,$FD,$00,$02,$F8,$0A,$C8,$FE,$03,$DF     ; dur 60 dx -3 dy 2 quadro 991
    dc.b    $3C,$01,$00,$09,$00,$00,$EC,$FE,$CA,$00,$03,$E0     ; dur 60 dx 9 dy 0 quadro 992
    dc.b    $08,$01,$00,$06,$00,$02,$EF,$01,$C8,$FE,$03,$DD     ; dur 8 dx 6 dy 2 quadro 989
    dc.w    $FFFF,$0506,$0004,$001C,$BD00               ; 215EC
script_215F6:
* script de 12 bytes por passo, 7 passos
    dc.w    7
    dc.b    $08,$01,$00,$06,$00,$02,$EF,$01,$C8,$FE,$03,$DD     ; dur 8 dx 6 dy 2 quadro 989
    dc.b    $04,$01,$00,$06,$00,$02,$EF,$01,$C8,$FE,$03,$DE     ; dur 4 dx 6 dy 2 quadro 990
    dc.b    $10,$01,$FF,$FD,$00,$02,$F8,$0A,$C8,$FE,$03,$DF     ; dur 16 dx -3 dy 2 quadro 991
    dc.b    $04,$01,$00,$09,$00,$00,$EC,$FE,$CA,$00,$03,$E0     ; dur 4 dx 9 dy 0 quadro 992
    dc.b    $04,$01,$00,$08,$00,$00,$ED,$FF,$CA,$00,$03,$E1     ; dur 4 dx 8 dy 0 quadro 993
    dc.b    $FF,$01,$00,$08,$00,$00,$ED,$FF,$CA,$00,$03,$E1     ; dur 255 dx 8 dy 0 quadro 993
    dc.b    $FF,$01,$00,$08,$00,$00,$ED,$FF,$CA,$00,$03,$E1     ; dur 255 dx 8 dy 0 quadro 993
    dc.w    $8000,$0000,$8000,$0000,$8000,$0000,$841E,$FFC4; 2164C
    dc.w    $841F,$16F8,$8000,$0000,$8000,$0000,$0000,$00FF; 2165C
    dc.w    $0000,$0000                                 ; 2166C
script_21670:
* script de 12 bytes por passo, 3 passos
    dc.w    3
    dc.b    $3C,$01,$00,$06,$00,$02,$EF,$01,$C8,$FE,$03,$E4     ; dur 60 dx 6 dy 2 quadro 996
    dc.b    $06,$01,$FF,$F8,$00,$02,$FD,$0F,$C8,$FE,$03,$E5     ; dur 6 dx -8 dy 2 quadro 997
    dc.b    $10,$01,$FF,$F8,$00,$02,$FD,$0F,$C8,$FE,$03,$E5     ; dur 16 dx -8 dy 2 quadro 997
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 21696
script_216A0:
* script de 12 bytes por passo, 3 passos
    dc.w    3
    dc.b    $3C,$01,$00,$00,$00,$00,$F6,$0A,$D8,$00,$03,$E2     ; dur 60 dx 0 dy 0 quadro 994
    dc.b    $10,$01,$FF,$F8,$00,$02,$FD,$0F,$C8,$FE,$03,$E5     ; dur 16 dx -8 dy 2 quadro 997
    dc.b    $06,$01,$FF,$F8,$00,$02,$FD,$0F,$C8,$FE,$03,$E4     ; dur 6 dx -8 dy 2 quadro 996
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 216C6
script_216D0:
* script de 12 bytes por passo, 2 passos
    dc.w    2
    dc.b    $3C,$01,$00,$00,$00,$00,$F6,$0A,$D8,$00,$03,$E2     ; dur 60 dx 0 dy 0 quadro 994
    dc.b    $10,$01,$00,$00,$00,$00,$F6,$0A,$D8,$00,$03,$E3     ; dur 16 dx 0 dy 0 quadro 995
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 216EA
script_216F4:
* script de 12 bytes por passo, 5 passos
    dc.w    5
    dc.b    $0C,$01,$FF,$FF,$00,$08,$01,$01,$F8,$F8,$03,$E8     ; dur 12 dx -1 dy 8 quadro 1000
    dc.b    $08,$01,$FF,$F8,$00,$02,$08,$08,$FE,$FE,$03,$E5     ; dur 8 dx -8 dy 2 quadro 997
    dc.b    $10,$01,$FF,$FD,$00,$00,$03,$03,$00,$00,$03,$E6     ; dur 16 dx -3 dy 0 quadro 998
    dc.b    $FF,$01,$00,$02,$00,$13,$FE,$FE,$ED,$ED,$03,$E7     ; dur 255 dx 2 dy 19 quadro 999
    dc.b    $FF,$01,$00,$02,$00,$13,$FE,$FE,$ED,$ED,$03,$E7     ; dur 255 dx 2 dy 19 quadro 999
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 21732
script_2173C:
* script de 12 bytes por passo, 7 passos
    dc.w    7
    dc.b    $0C,$01,$FF,$E4,$00,$00,$12,$26,$D8,$00,$03,$E2     ; dur 12 dx -28 dy 0 quadro 994
    dc.b    $0C,$00,$00,$01,$FF,$EE,$FF,$FF,$12,$12,$03,$E9     ; dur 12 dx 1 dy -18 quadro 1001
    dc.b    $18,$00,$00,$07,$FF,$EE,$F9,$F9,$12,$12,$03,$EA     ; dur 24 dx 7 dy -18 quadro 1002
    dc.b    $08,$00,$FF,$F3,$FF,$DB,$0D,$0D,$25,$25,$03,$EB     ; dur 8 dx -13 dy -37 quadro 1003
    dc.b    $01,$00,$FF,$E8,$FF,$CC,$18,$18,$34,$34,$03,$EC     ; dur 1 dx -24 dy -52 quadro 1004
    dc.b    $FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$03,$EC     ; dur 255 dx 0 dy 0 quadro 1004
    dc.b    $FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$03,$EC     ; dur 255 dx 0 dy 0 quadro 1004
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 21792
script_2179C:
* script de 12 bytes por passo, 5 passos
    dc.w    5
    dc.b    $08,$01,$00,$00,$00,$00,$F6,$0A,$D8,$00,$03,$E2     ; dur 8 dx 0 dy 0 quadro 994
    dc.b    $3C,$01,$FF,$FF,$00,$08,$01,$01,$F8,$F8,$03,$E8     ; dur 60 dx -1 dy 8 quadro 1000
    dc.b    $08,$01,$FF,$FC,$00,$04,$04,$04,$FC,$FC,$03,$ED     ; dur 8 dx -4 dy 4 quadro 1005
    dc.b    $08,$01,$FF,$FD,$00,$04,$03,$03,$FC,$FC,$03,$EE     ; dur 8 dx -3 dy 4 quadro 1006
    dc.b    $08,$01,$FF,$F6,$00,$04,$0A,$0A,$FC,$FC,$03,$EF     ; dur 8 dx -10 dy 4 quadro 1007
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 217DA
script_217E4:
* script de 12 bytes por passo, 2 passos
    dc.w    2
    dc.b    $01,$01,$FF,$FF,$00,$08,$01,$01,$F8,$F8,$03,$E8     ; dur 1 dx -1 dy 8 quadro 1000
    dc.b    $01,$01,$FF,$FF,$00,$08,$01,$01,$F8,$F8,$03,$E8     ; dur 1 dx -1 dy 8 quadro 1000
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 217FE
script_21808:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $3C,$01,$FF,$FF,$00,$08,$01,$01,$F8,$F8,$03,$E8     ; dur 60 dx -1 dy 8 quadro 1000
    dc.w    $FFFF,$4E71,$4E71                           ; 21816

sub_2181C:
    move.b  #$63,$b(a6)                                 ; 2181C paleta
    bsr.b   sub_21898                                   ; 21822
    move.b  #$10,$3f(a6)                                ; 21824 variante
    move.b  #$5,$79(a6)                                 ; 2182A golpe_recebido
    moveq   #$67,d0                                     ; 21830
    jmp     cria_arma.l                                 ; 21832

sub_21838:
    move.b  #$64,$b(a6)                                 ; 21838 paleta
    bsr.b   sub_21898                                   ; 2183E
    move.b  #$11,$3f(a6)                                ; 21840 variante
    move.b  #$5,$79(a6)                                 ; 21846 golpe_recebido
    moveq   #$67,d0                                     ; 2184C
    jmp     cria_arma.l                                 ; 2184E
