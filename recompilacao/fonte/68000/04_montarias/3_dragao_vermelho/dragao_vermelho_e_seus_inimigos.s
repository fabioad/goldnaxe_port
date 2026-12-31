* Golden Axe (Sega System 16B): Dragao vermelho (bola de fogo): livre e com cada inimigo montado
* $31788 a $34C8F

sub_31788:
    bsr.w   cria_objeto_317B8                           ; 31788
    move.b  #$ff,$5c(a6)                                ; 3178C
    move.b  #$c,$22(a6)                                 ; 31792 estado
    move.w  #$708,d0                                    ; 31798
    sub.w   $74(a6),d0                                  ; 3179C parametro_de_aparicao
    move.w  d0,$26(a6)                                  ; 317A0 temporizador
    clr.w   $74(a6)                                     ; 317A4 parametro_de_aparicao
    bset.b  #$2,$80(a6)                                 ; 317A8 objeto_acoplado
    lea.l   script_32ADC(pc),a0                         ; 317AE script_32ADC
    move.l  a0,$28(a6)                                  ; 317B2 script
    rts                                                 ; 317B6

cria_objeto_317B8:
    moveq   #$1b,d0                                     ; 317B8
    move.b  #$8,$f0(a6)                                 ; 317BA acoplado.energia
    bsr.b   sub_31812                                   ; 317C0
    move.b  #$0,$bf(a6)                                 ; 317C2 acoplado.variante
    rts                                                 ; 317C8
    moveq   #$18,d0                                     ; 317CA
    move.b  #$10,$f0(a6)                                ; 317CC acoplado.energia
    bsr.b   sub_31812                                   ; 317D2
    move.b  #$1,$bf(a6)                                 ; 317D4 acoplado.variante
    rts                                                 ; 317DA
    moveq   #$1d,d0                                     ; 317DC
    move.b  #$10,$f0(a6)                                ; 317DE acoplado.energia
    bsr.b   sub_31812                                   ; 317E4
    move.b  #$2,$bf(a6)                                 ; 317E6 acoplado.variante
    rts                                                 ; 317EC
    moveq   #$1a,d0                                     ; 317EE
    move.b  #$10,$f0(a6)                                ; 317F0 acoplado.energia
    bsr.b   sub_31812                                   ; 317F6
    move.b  #$3,$bf(a6)                                 ; 317F8 acoplado.variante
    rts                                                 ; 317FE
    moveq   #$0,d0                                      ; 31800
    move.b  #$18,$f0(a6)                                ; 31802 acoplado.energia
    bsr.b   sub_31812                                   ; 31808
    move.b  #$4,$bf(a6)                                 ; 3180A acoplado.variante
    rts                                                 ; 31810

sub_31812:
    move.w  d0,-(a7)                                    ; 31812
    lea.l   dragao_vermelho_a(pc),a0                    ; 31814 dragao_vermelho_a
    move.l  a0,$2(a6)                                   ; 31818 manipulador
    lea.l   script_32678(pc),a0                         ; 3181C script_32678
    move.l  a0,$28(a6)                                  ; 31820 script
    move.w  #$f40c,$52(a6)                              ; 31824
    move.b  #$44,$b(a6)                                 ; 3182A paleta
    move.b  #$1,$24(a6)                                 ; 31830 duracao_do_passo
    move.b  #$20,$70(a6)                                ; 31836 energia
    move.b  #$10,$73(a6)                                ; 3183C golpes_que_da
    move.b  #$30,$72(a6)                                ; 31842 golpes_que_recebe
    jsr     aloca_paleta.l                              ; 31848 Procura ou carrega a paleta +$0B numa das linhas do hardware.
    jsr     sub_0C174.l                                 ; 3184E
    move.w  (a7)+,d0                                    ; 31854
    jmp     monta_cavaleiro.l                           ; 31856

sub_3185C:
    move.l  a6,-(a7)                                    ; 3185C
    jsr     sub_0C18E.l                                 ; 3185E
    bcc.b   loc_318D6                                   ; 31864
    movea.l (a7),a5                                     ; 31866
    lea.l   dragao_vermelho_a(pc),a0                    ; 31868 dragao_vermelho_a
    move.l  a0,$2(a6)                                   ; 3186C manipulador
    lea.l   script_32678(pc),a0                         ; 31870 script_32678
    move.l  a0,$28(a6)                                  ; 31874 script
    move.w  #$f40c,$52(a6)                              ; 31878
    move.b  #$44,$b(a6)                                 ; 3187E paleta
    move.b  #$1,$24(a6)                                 ; 31884 duracao_do_passo
    move.b  #$20,$70(a6)                                ; 3188A energia
    move.b  #$10,$73(a6)                                ; 31890 golpes_que_da
    move.b  #$30,$72(a6)                                ; 31896 golpes_que_recebe
    move.w  $10(a5),$2c(a6)                             ; 3189C x_base
    move.w  $14(a5),$30(a6)                             ; 318A2 z_base
    move.w  $18(a5),$34(a6)                             ; 318A8 y_base
    move.b  $c(a5),$c(a6)                               ; 318AE direcao(b7)/costas(b4)
    move.b  $65(a5),$65(a6)                             ; 318B4
    addq.b  #$1,$65(a6)                                 ; 318BA
    move.w  #$690,$26(a6)                               ; 318BE temporizador
    bsr.w   sub_322F0                                   ; 318C4
    jsr     aloca_paleta.l                              ; 318C8 Procura ou carrega a paleta +$0B numa das linhas do hardware.
    moveq   #$18,d0                                     ; 318CE
    jsr     monta_cavaleiro.l                           ; 318D0 Mostra o cavaleiro sobre a montaria.
loc_318D6:
    movea.l (a7)+,a6                                    ; 318D6
    rts                                                 ; 318D8

* Manipulador de objeto.
dragao_vermelho_a:
    tst.b   $ec9f.w                                     ; 318DA magia_em_curso
    beq.b   loc_318E6                                   ; 318DE
    jmp     sub_0A8A0.l                                 ; 318E0
loc_318E6:
    tst.b   $64(a6)                                     ; 318E6 espera
    beq.b   loc_31908                                   ; 318EA
    subq.b  #$1,$64(a6)                                 ; 318EC espera
    move.b  $58(a6),d0                                  ; 318F0 colisao
    andi.b  #$c0,d0                                     ; 318F4
    bne.b   loc_31908                                   ; 318F8
    cmpi.b  #$8,$64(a6)                                 ; 318FA espera
    bcs.b   loc_31908                                   ; 31900
    move.b  #$7,$64(a6)                                 ; 31902 espera
loc_31908:
    bclr.b  #$2,$0.w(a6)                                ; 31908 flags
    beq.b   loc_31924                                   ; 3190E
    jmp     sub_0CBDE.l                                 ; 31910
    bsr.w   sub_3228A                                   ; 31916
    move.b  $8b(a6),d0                                  ; 3191A acoplado.paleta
    jsr     monta_cavaleiro.l                           ; 3191E Mostra o cavaleiro sobre a montaria.
loc_31924:
    jsr     restaura_posicao.l                          ; 31924 Volta a posicao base antes do deslocamento do script.
    jsr     ia_sorteia_temperamento.l                   ; 3192A A cada 128 quadros troca +$3D.
    addq.w  #$1,$26(a6)                                 ; 31930 temporizador
    bclr.b  #$7,$d(a6)                                  ; 31934
    tst.b   $79(a6)                                     ; 3193A golpe_recebido
    beq.b   loc_31966                                   ; 3193E
    tst.b   $7b(a6)                                     ; 31940 vulnerabilidade
    bpl.b   loc_31950                                   ; 31944
    clr.b   $79(a6)                                     ; 31946 golpe_recebido
    clr.b   $7a(a6)                                     ; 3194A
    bra.b   loc_31966                                   ; 3194E
loc_31950:
    lea.l   tabela_3261C(pc),a0                         ; 31950 tabela_3261C
    moveq   #$0,d0                                      ; 31954
    move.b  $79(a6),d0                                  ; 31956 golpe_recebido
    subq.w  #$1,d0                                      ; 3195A
    add.w   d0,d0                                       ; 3195C
    add.w   d0,d0                                       ; 3195E
    movea.l (a0,d0.w),a0                                ; 31960
    jsr     (a0)                                        ; 31964
loc_31966:
    btst.b  #$3,$0.w(a6)                                ; 31966 flags
    bne.b   loc_319AA                                   ; 3196C
    cmpi.b  #$c,$22(a6)                                 ; 3196E estado
    bne.b   loc_3197A                                   ; 31974
    addq.w  #$8,$26(a6)                                 ; 31976 temporizador
loc_3197A:
    cmpi.b  #$d,$22(a6)                                 ; 3197A estado
    beq.b   loc_319A6                                   ; 31980
    cmpi.b  #$e,$22(a6)                                 ; 31982 estado
    beq.b   loc_319AA                                   ; 31988
    cmpi.w  #$1500,$54(a6)                              ; 3198A altura_do_chao
    bcs.b   loc_319AA                                   ; 31990
    cmpi.w  #$1400,$18(a6)                              ; 31992 y
    bcs.b   loc_319AA                                   ; 31998
    subq.w  #$1,$ed5a.w                                 ; 3199A inimigos_vivos
    moveq   #$2,d1                                      ; 3199E
    jsr     ia_perde_registro.l                         ; 319A0 Libera o registro e conta a derrota.
loc_319A6:
    bsr.w   sub_324D4                                   ; 319A6
loc_319AA:
    moveq   #$0,d6                                      ; 319AA
    moveq   #$0,d7                                      ; 319AC
    movea.w $38(a6),a4                                  ; 319AE registro_de_ia
    lea.l   tabela_de_estados_vermelho_a(pc),a0         ; 319B2 tabela_de_estados_vermelho_a
    moveq   #$0,d0                                      ; 319B6
    move.b  $22(a6),d0                                  ; 319B8 estado
    add.w   d0,d0                                       ; 319BC
    add.w   d0,d0                                       ; 319BE
    movea.l (a0,d0.w),a0                                ; 319C0
    jmp     (a0)                                        ; 319C4
loc_319C6:
    move.b  #$0,$22(a6)                                 ; 319C6 estado
    lea.l   script_32678(pc),a0                         ; 319CC script_32678
    move.l  a0,$28(a6)                                  ; 319D0 script
    clr.b   $23(a6)                                     ; 319D4 passo_do_script
    move.b  #$1,$24(a6)                                 ; 319D8 duracao_do_passo
    moveq   #$0,d0                                      ; 319DE
    move.w  d0,$40(a6)                                  ; 319E0 vel_x
    move.w  d0,$44(a6)                                  ; 319E4 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 319E8 vel_z
    move.w  d0,$4a(a6)                                  ; 319EC alvo_vel_z

vermelho_a_estado_00:
    tst.w   $74(a6)                                     ; 319F0 parametro_de_aparicao
    beq.b   loc_31A1C                                   ; 319F4
    cmpi.w  #$1000,$74(a6)                              ; 319F6 parametro_de_aparicao
    bcs.b   loc_31A10                                   ; 319FC
    move.w  $74(a6),d0                                  ; 319FE parametro_de_aparicao
    andi.w  #$f,d0                                      ; 31A02
    cmp.w   $ed5a.w,d0                                  ; 31A06 inimigos_vivos
    bcc.b   loc_31A18                                   ; 31A0A
    bra.w   loc_324F0                                   ; 31A0C
loc_31A10:
    subq.w  #$1,$74(a6)                                 ; 31A10 parametro_de_aparicao
    bra.w   loc_324F0                                   ; 31A14
loc_31A18:
    clr.w   $74(a6)                                     ; 31A18 parametro_de_aparicao
loc_31A1C:
    bsr.w   vermelho_a_estado_25                        ; 31A1C
    tst.w   d3                                          ; 31A20
    bpl.w   loc_31FC6                                   ; 31A22
    tst.b   $1(a4)                                      ; 31A26
    beq.w   loc_324F0                                   ; 31A2A
loc_31A2E:
    move.b  #$1,$22(a6)                                 ; 31A2E estado
    clr.b   $23(a6)                                     ; 31A34 passo_do_script
    move.b  #$1,$24(a6)                                 ; 31A38 duracao_do_passo
    moveq   #$20,d0                                     ; 31A3E
    move.w  d0,$42(a6)                                  ; 31A40 acel_x
    move.w  d0,$48(a6)                                  ; 31A44 acel_z

vermelho_a_estado_01:
    bsr.w   vermelho_a_estado_25                        ; 31A48
    tst.w   d3                                          ; 31A4C
    bpl.w   loc_31FC6                                   ; 31A4E
    cmpi.b  #$1,$24(a6)                                 ; 31A52 duracao_do_passo
    bne.w   loc_324F0                                   ; 31A58
    tst.b   $1(a4)                                      ; 31A5C
    beq.w   loc_319C6                                   ; 31A60
    move.b  $8(a6),d0                                   ; 31A64 numero_do_slot
    lea.l   $c000.w,a5                                  ; 31A68 objetos
    move.w  #$ffc0,d7                                   ; 31A6C
    cmp.b   $ed5c.w,d0                                  ; 31A70 vaga_p1_esquerda
    beq.w   loc_31B28                                   ; 31A74
    move.w  #$40,d7                                     ; 31A78
    cmp.b   $ed5d.w,d0                                  ; 31A7C vaga_p1_direita
    beq.w   loc_31B28                                   ; 31A80
    lea.l   $c200.w,a5                                  ; 31A84 objeto_jogador2
    move.w  #$ffc0,d7                                   ; 31A88
    cmp.b   $ed5e.w,d0                                  ; 31A8C vaga_p2_esquerda
    beq.w   loc_31B28                                   ; 31A90
    move.w  #$40,d7                                     ; 31A94
    cmp.b   $ed5f.w,d0                                  ; 31A98 vaga_p2_direita
    beq.w   loc_31B28                                   ; 31A9C
    moveq   #$0,d7                                      ; 31AA0
    move.w  #$2,d0                                      ; 31AA2
    move.w  #$6,d3                                      ; 31AA6
    lea.l   $ed5c.w,a0                                  ; 31AAA vaga_p1_esquerda
    lea.l   $c200.w,a3                                  ; 31AAE objeto_jogador2
    lea.l   $c000.w,a5                                  ; 31AB2 objetos
    cmpi.b  #$2,$1(a4)                                  ; 31AB6
    beq.b   loc_31AD2                                   ; 31ABC
    move.w  #$6,d0                                      ; 31ABE
    move.w  #$2,d3                                      ; 31AC2
    lea.l   $ed5e.w,a0                                  ; 31AC6 vaga_p2_esquerda
    lea.l   $c000.w,a3                                  ; 31ACA objetos
    lea.l   $c200.w,a5                                  ; 31ACE objeto_jogador2
loc_31AD2:
    tst.w   (a4,d0.w)                                   ; 31AD2
    bmi.b   loc_31AE0                                   ; 31AD6
    tst.b   (a0)+                                       ; 31AD8
    beq.b   loc_31B28                                   ; 31ADA
    tst.b   (a0)+                                       ; 31ADC
    beq.b   loc_31B28                                   ; 31ADE
loc_31AE0:
    movea.l a3,a5                                       ; 31AE0
    move.w  $2c(a5),d1                                  ; 31AE2
    sub.w   $2c(a6),d1                                  ; 31AE6 x_base
    move.w  $30(a5),d2                                  ; 31AEA
    sub.w   $30(a6),d2                                  ; 31AEE z_base
    move.l  (a4,d3.w),d0                                ; 31AF2
    lea.l   loc_32550(pc),a1                            ; 31AF6
    moveq   #$0,d3                                      ; 31AFA
    move.b  $3d(a6),d3                                  ; 31AFC temperamento
    add.w   d3,d3                                       ; 31B00
    add.b   $8(a6),d3                                   ; 31B02 numero_do_slot
    andi.w  #$e,d3                                      ; 31B06
    move.w  (a1,d3.w),d3                                ; 31B0A
    sub.l   d0,d3                                       ; 31B0E
    bcs.b   loc_31B7C                                   ; 31B10
    neg.w   d1                                          ; 31B12
    neg.w   d2                                          ; 31B14
    cmpi.w  #$200,d3                                    ; 31B16
    bcc.b   loc_31B7C                                   ; 31B1A
    clr.w   $44(a6)                                     ; 31B1C alvo_vel_x
    clr.w   $4a(a6)                                     ; 31B20 alvo_vel_z
    bra.w   loc_31C1C                                   ; 31B24
loc_31B28:
    move.w  $2c(a5),d1                                  ; 31B28
    add.w   d7,d1                                       ; 31B2C
    sub.w   $2c(a6),d1                                  ; 31B2E x_base
    move.w  $30(a5),d2                                  ; 31B32
    sub.w   $30(a6),d2                                  ; 31B36 z_base
    move.w  d2,d3                                       ; 31B3A
    bpl.b   loc_31B40                                   ; 31B3C
    neg.w   d3                                          ; 31B3E
loc_31B40:
    cmpi.w  #$3,d3                                      ; 31B40
    bcc.b   loc_31B7C                                   ; 31B44
    tst.w   d7                                          ; 31B46
    beq.b   loc_31B7C                                   ; 31B48
    bpl.b   loc_31B52                                   ; 31B4A
    move.w  d1,d3                                       ; 31B4C
    bmi.b   loc_31B7C                                   ; 31B4E
    bra.b   loc_31B58                                   ; 31B50
loc_31B52:
    move.w  d1,d3                                       ; 31B52
    bpl.b   loc_31B7C                                   ; 31B54
    neg.w   d3                                          ; 31B56
loc_31B58:
    cmpi.w  #$10,d3                                     ; 31B58
    bcs.b   loc_31B7C                                   ; 31B5C
    tst.b   $64(a6)                                     ; 31B5E espera
    bne.b   loc_31B7C                                   ; 31B62
    move.w  $ed32.w,d4                                  ; 31B64 camera_x
    addi.w  #$a0,d4                                     ; 31B68
    sub.w   $2c(a6),d4                                  ; 31B6C x_base
    bpl.b   loc_31B74                                   ; 31B70
    neg.w   d4                                          ; 31B72
loc_31B74:
    cmpi.w  #$a0,d4                                     ; 31B74
    bcs.w   loc_31CF8                                   ; 31B78
loc_31B7C:
    moveq   #$0,d6                                      ; 31B7C
    tst.w   d7                                          ; 31B7E
    bmi.b   loc_31B88                                   ; 31B80
    bne.b   loc_31B94                                   ; 31B82
    tst.w   d1                                          ; 31B84
    bpl.b   loc_31B94                                   ; 31B86
loc_31B88:
    bsr.b   sub_31BA4                                   ; 31B88
    tst.w   d0                                          ; 31B8A
    bmi.w   loc_31CE2                                   ; 31B8C
    bra.w   loc_31C1C                                   ; 31B90
loc_31B94:
    neg.w   d1                                          ; 31B94
    bsr.b   sub_31BA4                                   ; 31B96
    tst.w   d0                                          ; 31B98
    bmi.w   loc_31CE2                                   ; 31B9A
    neg.w   $44(a6)                                     ; 31B9E alvo_vel_x
    bra.b   loc_31C1C                                   ; 31BA2

sub_31BA4:
    tst.w   d1                                          ; 31BA4
    bpl.b   sub_31BEA                                   ; 31BA6
    tst.b   $64(a6)                                     ; 31BA8 espera
    beq.b   loc_31BB8                                   ; 31BAC
    bsr.w   sub_31BEA                                   ; 31BAE
    neg.w   $44(a6)                                     ; 31BB2 alvo_vel_x
    rts                                                 ; 31BB6
loc_31BB8:
    neg.w   d1                                          ; 31BB8
    cmpi.w  #$10,d1                                     ; 31BBA
    bcc.b   loc_31BCA                                   ; 31BBE
    tst.w   d2                                          ; 31BC0
    beq.b   sub_31BEA                                   ; 31BC2
    bset.b  #$1,d6                                      ; 31BC4
    bra.b   loc_31BEE                                   ; 31BC8
loc_31BCA:
    bset.b  #$1,d6                                      ; 31BCA
    move.w  d2,d3                                       ; 31BCE
    bpl.b   loc_31BD4                                   ; 31BD0
    neg.w   d3                                          ; 31BD2
loc_31BD4:
    cmpi.w  #$10,d3                                     ; 31BD4
    bcs.b   loc_31BE6                                   ; 31BD8
    tst.b   d7                                          ; 31BDA
    beq.b   loc_31BFE                                   ; 31BDC
    cmpi.w  #$50,d1                                     ; 31BDE
    bcc.b   loc_31C18                                   ; 31BE2
    bra.b   loc_31BFE                                   ; 31BE4
loc_31BE6:
    neg.w   d2                                          ; 31BE6
    bra.b   loc_31BF2                                   ; 31BE8

sub_31BEA:
    bset.b  #$0,d6                                      ; 31BEA
loc_31BEE:
    tst.w   d2                                          ; 31BEE
    beq.b   loc_31BFE                                   ; 31BF0
loc_31BF2:
    bpl.b   loc_31BFA                                   ; 31BF2
    bset.b  #$2,d6                                      ; 31BF4
    bra.b   loc_31BFE                                   ; 31BF8
loc_31BFA:
    bset.b  #$3,d6                                      ; 31BFA
loc_31BFE:
    lea.l   loc_32574(pc),a0                            ; 31BFE
    andi.w  #$f,d6                                      ; 31C02
    add.w   d6,d6                                       ; 31C06
    add.w   d6,d6                                       ; 31C08
    adda.w  d6,a0                                       ; 31C0A
    move.w  (a0)+,$44(a6)                               ; 31C0C alvo_vel_x
    move.w  (a0)+,$4a(a6)                               ; 31C10 alvo_vel_z
    moveq   #$0,d0                                      ; 31C14
    rts                                                 ; 31C16
loc_31C18:
    moveq   #-$1,d0                                     ; 31C18
    rts                                                 ; 31C1A
loc_31C1C:
    move.b  $58(a6),d0                                  ; 31C1C colisao
    andi.w  #$c0,d0                                     ; 31C20
    beq.b   loc_31C40                                   ; 31C24
    move.w  $40(a6),d1                                  ; 31C26 vel_x
    btst.b  #$6,d0                                      ; 31C2A
    bne.b   loc_31C32                                   ; 31C2E
    neg.w   d1                                          ; 31C30
loc_31C32:
    tst.w   d1                                          ; 31C32
    bmi.b   loc_31C40                                   ; 31C34
    cmpi.w  #$41,$66(a6)                                ; 31C36 altura_do_degrau
    bcs.w   loc_31E0A                                   ; 31C3C
loc_31C40:
    moveq   #$0,d1                                      ; 31C40
    move.w  $2c(a5),d0                                  ; 31C42
    sub.w   $2c(a6),d0                                  ; 31C46 x_base
    beq.b   loc_31C6E                                   ; 31C4A
    tst.w   d0                                          ; 31C4C
    bpl.b   loc_31C60                                   ; 31C4E
    bset.b  #$7,$c(a6)                                  ; 31C50 direcao(b7)/costas(b4)
    tst.w   $44(a6)                                     ; 31C56 alvo_vel_x
    bmi.b   loc_31C6E                                   ; 31C5A
    moveq   #$1,d1                                      ; 31C5C
    bra.b   loc_31C6E                                   ; 31C5E
loc_31C60:
    bclr.b  #$7,$c(a6)                                  ; 31C60 direcao(b7)/costas(b4)
    tst.w   $44(a6)                                     ; 31C66 alvo_vel_x
    bpl.b   loc_31C6E                                   ; 31C6A
    moveq   #$1,d1                                      ; 31C6C
loc_31C6E:
    bset.b  #$4,$c(a6)                                  ; 31C6E direcao(b7)/costas(b4)
    move.w  $30(a5),d0                                  ; 31C74
    addq.w  #$4,d0                                      ; 31C78
    sub.w   $30(a6),d0                                  ; 31C7A z_base
    bpl.b   loc_31C86                                   ; 31C7E
    bclr.b  #$4,$c(a6)                                  ; 31C80 direcao(b7)/costas(b4)
loc_31C86:
    btst.b  #$4,$c(a6)                                  ; 31C86 direcao(b7)/costas(b4)
    beq.b   loc_31CA2                                   ; 31C8C
    lea.l   script_32692(pc),a0                         ; 31C8E script_32692
    tst.w   $4a(a6)                                     ; 31C92 alvo_vel_z
    bmi.b   loc_31C9C                                   ; 31C96
    tst.w   d1                                          ; 31C98
    beq.b   loc_31CB4                                   ; 31C9A
loc_31C9C:
    lea.l   script_326DC(pc),a0                         ; 31C9C script_326DC
    bra.b   loc_31CB4                                   ; 31CA0
loc_31CA2:
    lea.l   script_32762(pc),a0                         ; 31CA2 script_32762
    tst.w   $4a(a6)                                     ; 31CA6 alvo_vel_z
    bpl.b   loc_31CB0                                   ; 31CAA
    tst.w   d1                                          ; 31CAC
    beq.b   loc_31CB4                                   ; 31CAE
loc_31CB0:
    lea.l   script_327AC(pc),a0                         ; 31CB0 script_327AC
loc_31CB4:
    cmp.b   $25(a6),d1                                  ; 31CB4
    beq.b   loc_31CC2                                   ; 31CB8
    neg.b   $23(a6)                                     ; 31CBA passo_do_script
    addq.b  #$3,$23(a6)                                 ; 31CBE passo_do_script
loc_31CC2:
    move.b  d1,$25(a6)                                  ; 31CC2
    move.l  a0,$28(a6)                                  ; 31CC6 script
    tst.w   $44(a6)                                     ; 31CCA alvo_vel_x
    bne.w   loc_324F0                                   ; 31CCE
    tst.w   $4a(a6)                                     ; 31CD2 alvo_vel_z
    bne.w   loc_324F0                                   ; 31CD6
    addq.b  #$1,$24(a6)                                 ; 31CDA duracao_do_passo
    bra.w   loc_324F0                                   ; 31CDE
loc_31CE2:
    clr.b   $3c(a6)                                     ; 31CE2
    move.w  #$30,d0                                     ; 31CE6
    neg.w   d7                                          ; 31CEA
    move.w  #$300,$44(a6)                               ; 31CEC alvo_vel_x
    lea.l   script_32832(pc),a0                         ; 31CF2 script_32832
    bra.b   loc_31D10                                   ; 31CF6
loc_31CF8:
    bra.w   vermelho_a_estado_40                        ; 31CF8
    move.b  #$1,$3c(a6)                                 ; 31CFC
    move.w  #$ffa0,d0                                   ; 31D02
    move.w  #$400,$44(a6)                               ; 31D06 alvo_vel_x
    lea.l   script_3287C(pc),a0                         ; 31D0C script_3287C
loc_31D10:
    move.l  a0,$28(a6)                                  ; 31D10 script
    bclr.b  #$7,$c(a6)                                  ; 31D14 direcao(b7)/costas(b4)
    move.w  #$80,$42(a6)                                ; 31D1A acel_x
    tst.w   d7                                          ; 31D20
    bmi.b   loc_31D30                                   ; 31D22
    bset.b  #$7,$c(a6)                                  ; 31D24 direcao(b7)/costas(b4)
    neg.w   $44(a6)                                     ; 31D2A alvo_vel_x
    neg.w   d0                                          ; 31D2E
loc_31D30:
    add.w   $2c(a5),d0                                  ; 31D30
    move.w  d0,$3a(a6)                                  ; 31D34
    move.b  #$2,$22(a6)                                 ; 31D38 estado
    moveq   #$0,d0                                      ; 31D3E
    move.w  d0,$46(a6)                                  ; 31D40 vel_z
    move.w  d0,$4a(a6)                                  ; 31D44 alvo_vel_z
    move.b  d0,$23(a6)                                  ; 31D48 passo_do_script
    move.b  #$1,$24(a6)                                 ; 31D4C duracao_do_passo

vermelho_a_estado_02:
    move.w  $3a(a6),d0                                  ; 31D52
    sub.w   $2c(a6),d0                                  ; 31D56 x_base
    tst.w   $44(a6)                                     ; 31D5A alvo_vel_x
    bmi.b   loc_31D66                                   ; 31D5E
    tst.w   d0                                          ; 31D60
    bpl.b   loc_31D6A                                   ; 31D62
    bra.b   loc_31D8A                                   ; 31D64
loc_31D66:
    tst.w   d0                                          ; 31D66
    bpl.b   loc_31D8A                                   ; 31D68
loc_31D6A:
    move.b  $58(a6),d0                                  ; 31D6A colisao
    andi.w  #$c0,d0                                     ; 31D6E
    beq.w   loc_324F0                                   ; 31D72
    cmpi.w  #$41,$66(a6)                                ; 31D76 altura_do_degrau
    bcs.w   loc_31E0A                                   ; 31D7C
    move.b  #$1e,$64(a6)                                ; 31D80 espera
    bra.w   loc_31A2E                                   ; 31D86
loc_31D8A:
    tst.b   $3c(a6)                                     ; 31D8A
    bne.b   loc_31D94                                   ; 31D8E
    bra.w   loc_31A2E                                   ; 31D90
loc_31D94:
    move.b  #$3,$22(a6)                                 ; 31D94 estado
    move.w  #$fd00,$4c(a6)                              ; 31D9A vel_y
    clr.b   $23(a6)                                     ; 31DA0 passo_do_script
    move.b  #$1,$24(a6)                                 ; 31DA4 duracao_do_passo
    lea.l   script_32992(pc),a0                         ; 31DAA script_32992
    move.l  a0,$28(a6)                                  ; 31DAE script
    bclr.b  #$4,$58(a6)                                 ; 31DB2 colisao
    clr.b   $25(a6)                                     ; 31DB8

vermelho_a_estado_03:
    btst.b  #$4,$58(a6)                                 ; 31DBC colisao
    bne.b   loc_31DEC                                   ; 31DC2
    tst.b   $25(a6)                                     ; 31DC4
    bne.b   loc_31DE4                                   ; 31DC8
    move.b  $58(a6),d0                                  ; 31DCA colisao
    andi.w  #$c0,d0                                     ; 31DCE
    bne.b   loc_31DE4                                   ; 31DD2
    moveq   #$1,d5                                      ; 31DD4
    move.l  a5,-(a7)                                    ; 31DD6
    moveq   #$0,d0                                      ; 31DD8
    movea.l (a7)+,a5                                    ; 31DDA
    tst.b   d0                                          ; 31DDC
    beq.w   loc_324F0                                   ; 31DDE
    bra.b   loc_31DEC                                   ; 31DE2
loc_31DE4:
    clr.w   $40(a6)                                     ; 31DE4 vel_x
    clr.w   $44(a6)                                     ; 31DE8 alvo_vel_x
loc_31DEC:
    move.b  #$80,d6                                     ; 31DEC
    moveq   #$0,d7                                      ; 31DF0
    tst.w   $44(a6)                                     ; 31DF2 alvo_vel_x
    bmi.w   loc_31A2E                                   ; 31DF6
    move.b  #$40,d6                                     ; 31DFA
    bra.w   loc_31A2E                                   ; 31DFE
    move.b  #$5,$22(a6)                                 ; 31E02 estado
    bra.b   loc_31E10                                   ; 31E08
loc_31E0A:
    move.b  #$4,$22(a6)                                 ; 31E0A estado
loc_31E10:
    lea.l   script_329AC(pc),a0                         ; 31E10 script_329AC
    move.l  a0,$28(a6)                                  ; 31E14 script
    move.b  #$7,$24(a6)                                 ; 31E18 duracao_do_passo
    moveq   #$0,d0                                      ; 31E1E
    move.b  d0,$23(a6)                                  ; 31E20 passo_do_script
    move.w  d0,$40(a6)                                  ; 31E24 vel_x
    move.w  d0,$42(a6)                                  ; 31E28 acel_x
    move.w  d0,$44(a6)                                  ; 31E2C alvo_vel_x
    move.w  d0,$46(a6)                                  ; 31E30 vel_z
    move.w  d0,$4a(a6)                                  ; 31E34 alvo_vel_z
    move.w  #$10,$42(a6)                                ; 31E38 acel_x
    bclr.b  #$4,$58(a6)                                 ; 31E3E colisao

vermelho_a_estado_04:
    cmpi.b  #$1,$23(a6)                                 ; 31E44 passo_do_script
    bcs.w   loc_324F0                                   ; 31E4A
    bne.b   loc_31E74                                   ; 31E4E
    cmpi.b  #$1,$24(a6)                                 ; 31E50 duracao_do_passo
    bne.w   loc_324F0                                   ; 31E56
    move.w  #$fa00,d0                                   ; 31E5A
    cmpi.b  #$4,$22(a6)                                 ; 31E5E estado
    beq.b   loc_31E6A                                   ; 31E64
    move.w  #$f800,d0                                   ; 31E66
loc_31E6A:
    move.w  d0,$4c(a6)                                  ; 31E6A vel_y
    bclr.b  #$4,$58(a6)                                 ; 31E6E colisao
loc_31E74:
    btst.b  #$4,$58(a6)                                 ; 31E74 colisao
    bne.b   loc_31EAA                                   ; 31E7A
    move.b  #$ff,$24(a6)                                ; 31E7C duracao_do_passo
    move.b  #$2,$23(a6)                                 ; 31E82 passo_do_script
    tst.b   $4c(a6)                                     ; 31E88 vel_y
    bmi.b   loc_31E94                                   ; 31E8C
    move.b  #$3,$23(a6)                                 ; 31E8E passo_do_script
loc_31E94:
    move.w  #$ff00,d1                                   ; 31E94
    btst.b  #$7,$c(a6)                                  ; 31E98 direcao(b7)/costas(b4)
    bne.b   loc_31EA2                                   ; 31E9E
    neg.w   d1                                          ; 31EA0
loc_31EA2:
    move.w  d1,$44(a6)                                  ; 31EA2 alvo_vel_x
    bra.w   loc_324F0                                   ; 31EA6
loc_31EAA:
    cmpi.b  #$4,$23(a6)                                 ; 31EAA passo_do_script
    beq.b   loc_31EDA                                   ; 31EB0
    move.b  #$4,$22(a6)                                 ; 31EB2 estado
    lea.l   script_329AC(pc),a0                         ; 31EB8 script_329AC
    move.l  a0,$28(a6)                                  ; 31EBC script
    move.b  #$4,$23(a6)                                 ; 31EC0 passo_do_script
    move.b  #$7,$24(a6)                                 ; 31EC6 duracao_do_passo
    moveq   #$0,d0                                      ; 31ECC
    move.w  d0,$40(a6)                                  ; 31ECE vel_x
    move.w  d0,$42(a6)                                  ; 31ED2 acel_x
    move.w  d0,$44(a6)                                  ; 31ED6 alvo_vel_x
loc_31EDA:
    cmpi.b  #$1,$24(a6)                                 ; 31EDA duracao_do_passo
    beq.w   loc_319C6                                   ; 31EE0
    bra.w   loc_324F0                                   ; 31EE4
loc_31EE8:
    move.b  #$18,$22(a6)                                ; 31EE8 estado
    lea.l   script_32A06(pc),a0                         ; 31EEE script_32A06
    move.l  a0,$28(a6)                                  ; 31EF2 script
    move.b  #$7,$24(a6)                                 ; 31EF6 duracao_do_passo
    moveq   #$0,d0                                      ; 31EFC
    move.b  d0,$23(a6)                                  ; 31EFE passo_do_script
    move.w  d0,$40(a6)                                  ; 31F02 vel_x
    move.w  d0,$42(a6)                                  ; 31F06 acel_x
    move.w  d0,$44(a6)                                  ; 31F0A alvo_vel_x
    move.w  d0,$46(a6)                                  ; 31F0E vel_z
    move.w  d0,$4a(a6)                                  ; 31F12 alvo_vel_z
    move.w  #$10,$42(a6)                                ; 31F16 acel_x
    bclr.b  #$4,$58(a6)                                 ; 31F1C colisao

vermelho_a_estado_24:
    cmpi.b  #$1,$23(a6)                                 ; 31F22 passo_do_script
    bcs.w   loc_324F0                                   ; 31F28
    bne.b   loc_31F44                                   ; 31F2C
    cmpi.b  #$1,$24(a6)                                 ; 31F2E duracao_do_passo
    bne.w   loc_324F0                                   ; 31F34
    move.w  #$fa00,$4c(a6)                              ; 31F38 vel_y
    bclr.b  #$4,$58(a6)                                 ; 31F3E colisao
loc_31F44:
    btst.b  #$4,$58(a6)                                 ; 31F44 colisao
    bne.b   loc_31F7A                                   ; 31F4A
    move.b  #$ff,$24(a6)                                ; 31F4C duracao_do_passo
    move.b  #$2,$23(a6)                                 ; 31F52 passo_do_script
    tst.b   $4c(a6)                                     ; 31F58 vel_y
    bmi.b   loc_31F64                                   ; 31F5C
    move.b  #$3,$23(a6)                                 ; 31F5E passo_do_script
loc_31F64:
    move.w  #$ff00,d1                                   ; 31F64
    btst.b  #$7,$c(a6)                                  ; 31F68 direcao(b7)/costas(b4)
    bne.b   loc_31F72                                   ; 31F6E
    neg.w   d1                                          ; 31F70
loc_31F72:
    move.w  d1,$44(a6)                                  ; 31F72 alvo_vel_x
    bra.w   loc_324F0                                   ; 31F76
loc_31F7A:
    cmpi.b  #$4,$23(a6)                                 ; 31F7A passo_do_script
    beq.b   loc_31F9C                                   ; 31F80
    move.b  #$4,$23(a6)                                 ; 31F82 passo_do_script
    move.b  #$7,$24(a6)                                 ; 31F88 duracao_do_passo
    moveq   #$0,d0                                      ; 31F8E
    move.w  d0,$40(a6)                                  ; 31F90 vel_x
    move.w  d0,$42(a6)                                  ; 31F94 acel_x
    move.w  d0,$44(a6)                                  ; 31F98 alvo_vel_x
loc_31F9C:
    cmpi.b  #$1,$24(a6)                                 ; 31F9C duracao_do_passo
    beq.w   loc_32402                                   ; 31FA2
    bra.w   loc_324F0                                   ; 31FA6

vermelho_a_estado_25:
    move.w  $ec2a.w,d0                                  ; 31FAA contador_de_quadros
    andi.w  #$7,d0                                      ; 31FAE
    cmp.b   $f(a6),d0                                   ; 31FB2 fase_de_decisao
    beq.b   loc_31FBC                                   ; 31FB6
    moveq   #-$1,d3                                     ; 31FB8
    rts                                                 ; 31FBA
loc_31FBC:
    lea.l   loc_32638(pc),a1                            ; 31FBC
    jmp     ia_escolhe_ataque.l                         ; 31FC0
loc_31FC6:
    lea.l   tabela_32654(pc),a0                         ; 31FC6 tabela_32654
    add.w   d3,d3                                       ; 31FCA
    add.w   d3,d3                                       ; 31FCC
    movea.l (a0,d3.w),a0                                ; 31FCE
    jmp     (a0)                                        ; 31FD2

vermelho_a_estado_40:
    move.b  #$f,$22(a6)                                 ; 31FD4 estado
    lea.l   script_32918(pc),a0                         ; 31FDA script_32918
    move.l  a0,$28(a6)                                  ; 31FDE script
    move.b  #$1,$24(a6)                                 ; 31FE2 duracao_do_passo
    moveq   #$0,d0                                      ; 31FE8
    move.b  d0,$23(a6)                                  ; 31FEA passo_do_script
    move.w  d0,$40(a6)                                  ; 31FEE vel_x
    move.w  d0,$42(a6)                                  ; 31FF2 acel_x
    move.w  d0,$44(a6)                                  ; 31FF6 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 31FFA vel_z
    move.w  d0,$48(a6)                                  ; 31FFE acel_z
    move.w  d0,$4a(a6)                                  ; 32002 alvo_vel_z

vermelho_a_estado_15:
    tst.b   $23(a6)                                     ; 32006 passo_do_script
    bne.b   loc_32028                                   ; 3200A
    cmpi.b  #$2,$24(a6)                                 ; 3200C duracao_do_passo
    bcs.w   loc_324F0                                   ; 32012
    beq.w   loc_319C6                                   ; 32016
    bsr.w   vermelho_a_estado_25                        ; 3201A
    tst.w   d3                                          ; 3201E
    bpl.w   loc_31FC6                                   ; 32020
    bra.w   loc_324F0                                   ; 32024
loc_32028:
    cmpi.b  #$3,$23(a6)                                 ; 32028 passo_do_script
    bne.w   loc_324F0                                   ; 3202E
    cmpi.b  #$1,$24(a6)                                 ; 32032 duracao_do_passo
    bne.w   loc_324F0                                   ; 32038
    move.l  a6,-(a7)                                    ; 3203C
    jsr     sub_0C18E.l                                 ; 3203E
    bcc.b   loc_32052                                   ; 32044
    subq.w  #$1,$ed5a.w                                 ; 32046 inimigos_vivos
    movea.l (a7),a5                                     ; 3204A
    jsr     sub_3207C.l                                 ; 3204C
loc_32052:
    movea.l (a7)+,a6                                    ; 32052
    bra.w   loc_324F0                                   ; 32054

sub_32058:
    move.l  a6,-(a7)                                    ; 32058
    lea.l   $100(a6),a6                                 ; 3205A acoplado.objeto_acoplado
    tst.w   $0.w(a6)                                    ; 3205E flags
    bne.b   loc_32074                                   ; 32062
    movea.l (a7),a5                                     ; 32064
    jsr     sub_3207C.l                                 ; 32066
    movea.l (a7)+,a6                                    ; 3206C
    move.w  #$0,ccr                                     ; 3206E
    rts                                                 ; 32072
loc_32074:
    movea.l (a7)+,a6                                    ; 32074
    move.w  #$1,ccr                                     ; 32076
    rts                                                 ; 3207A

sub_3207C:
    moveq   #-$43,d0                                    ; 3207C
    jsr     toca_som.l                                  ; 3207E Poe o comando D0 na fila $EC40.
    bsr.w   sub_32140                                   ; 32084
    move.w  a5,$38(a6)                                  ; 32088 registro_de_ia
    move.w  #$8000,$0.w(a6)                             ; 3208C flags
    lea.l   bola_de_fogo(pc),a0                         ; 32092 bola_de_fogo
    move.l  a0,$2(a6)                                   ; 32096 manipulador
    lea.l   script_32B00(pc),a0                         ; 3209A script_32B00
    move.l  a0,$28(a6)                                  ; 3209E script
    move.w  #$f808,$52(a6)                              ; 320A2
    move.b  #$45,$b(a6)                                 ; 320A8 paleta
    move.b  #$1,$24(a6)                                 ; 320AE duracao_do_passo
    move.b  $c(a5),$c(a6)                               ; 320B4 direcao(b7)/costas(b4)
    move.w  #$36,d0                                     ; 320BA
    move.w  #$400,d1                                    ; 320BE
    btst.b  #$7,$c(a6)                                  ; 320C2 direcao(b7)/costas(b4)
    beq.b   loc_320CE                                   ; 320C8
    neg.w   d0                                          ; 320CA
    neg.w   d1                                          ; 320CC
loc_320CE:
    add.w   $10(a5),d0                                  ; 320CE
    move.w  d0,$10(a6)                                  ; 320D2 x
    move.w  $14(a5),$14(a6)                             ; 320D6 z
    move.w  d1,$40(a6)                                  ; 320DC vel_x
    jsr     sub_0C174.l                                 ; 320E0
    move.w  $18(a5),d0                                  ; 320E6
    subi.w  #$1c,d0                                     ; 320EA
    move.w  d0,$34(a6)                                  ; 320EE y_base
    cmp.w   $54(a6),d0                                  ; 320F2 altura_do_chao
    bcs.b   loc_32102                                   ; 320F6
    clr.w   $0.w(a6)                                    ; 320F8 flags
    move.w  #$1,ccr                                     ; 320FC
    rts                                                 ; 32100
loc_32102:
    jsr     aloca_paleta.l                              ; 32102 Procura ou carrega a paleta +$0B numa das linhas do hardware.
    lea.l   $80(a6),a6                                  ; 32108 objeto_acoplado
    move.w  #$8000,$0.w(a6)                             ; 3210C flags
    lea.l   bola_de_fogo_sombra(pc),a0                  ; 32112 bola_de_fogo_sombra
    move.l  a0,$2(a6)                                   ; 32116 manipulador
    move.b  -$74(a6),$c(a6)                             ; 3211A direcao(b7)/costas(b4)
    btst.b  #$7,$c(a6)                                  ; 32120 direcao(b7)/costas(b4)
    bne.b   loc_3212E                                   ; 32126
    bset.b  #$0,$0.w(a6)                                ; 32128 flags
loc_3212E:
    move.b  #$0,$d(a6)                                  ; 3212E
    move.b  #$3f,$a(a6)                                 ; 32134
    move.w  #$0,ccr                                     ; 3213A
    rts                                                 ; 3213E

sub_32140:
    movea.l a6,a0                                       ; 32140
    move.w  #$3f,d0                                     ; 32142
    moveq   #$0,d1                                      ; 32146
    move.b  $8(a6),d2                                   ; 32148 numero_do_slot
    move.b  $88(a6),d3                                  ; 3214C acoplado.numero_do_slot
loc_32150:
    move.l  d1,(a0)+                                    ; 32150
    dbra    d0,loc_32150                                ; 32152
    move.b  d2,$8(a6)                                   ; 32156 numero_do_slot
    move.b  #$2,$9(a6)                                  ; 3215A ordem_de_desenho
    move.b  #$1,$d(a6)                                  ; 32160
    move.b  d3,$88(a6)                                  ; 32166 acoplado.numero_do_slot
    move.b  #$2,$89(a6)                                 ; 3216A acoplado.ordem_de_desenho
    move.b  #$1,$8d(a6)                                 ; 32170
    rts                                                 ; 32176

* Manipulador de objeto.
bola_de_fogo:
    jsr     restaura_posicao.l                          ; 32178 Volta a posicao base antes do deslocamento do script.
    move.w  $ed32.w,d0                                  ; 3217E camera_x
    addi.w  #$a0,d0                                     ; 32182
    sub.w   $10(a6),d0                                  ; 32186 x
    bpl.b   loc_3218E                                   ; 3218A
    neg.w   d0                                          ; 3218C
loc_3218E:
    cmpi.w  #$c0,d0                                     ; 3218E
    bcs.b   loc_3219E                                   ; 32192
    bset.b  #$2,$80(a6)                                 ; 32194 objeto_acoplado
    bra.w   vermelho_a_estado_14                        ; 3219A
loc_3219E:
    move.b  $58(a6),d0                                  ; 3219E colisao
    andi.b  #$c0,d0                                     ; 321A2
    bne.b   loc_32208                                   ; 321A6
    tst.b   $ec9f.w                                     ; 321A8 magia_em_curso
    bne.b   loc_32208                                   ; 321AC
    jsr     integra_x.l                                 ; 321AE
    jsr     colisao_cenario.l                           ; 321B4 Compara com o mapa de alturas.
    cmpi.b  #$1,$24(a6)                                 ; 321BA duracao_do_passo
    bne.b   loc_321E2                                   ; 321C0
    lea.l   loc_32AEC(pc),a0                            ; 321C2
    moveq   #$0,d0                                      ; 321C6
    move.b  $23(a6),d0                                  ; 321C8 passo_do_script
    addq.w  #$1,d0                                      ; 321CC
    cmpi.w  #$3,d0                                      ; 321CE
    bcs.b   loc_321D6                                   ; 321D2
    moveq   #$0,d0                                      ; 321D4
loc_321D6:
    add.w   d0,d0                                       ; 321D6
    add.w   d0,d0                                       ; 321D8
    movea.l (a0,d0.w),a0                                ; 321DA
    move.l  a0,$28(a6)                                  ; 321DE script
loc_321E2:
    jsr     script_com_caixa_salvando.l                 ; 321E2 Salva a posicao base e cai em $BD66.
    lea.l   sub_0ADB2.l,a0                              ; 321E8
    cmpi.b  #$8,$ed09.w                                 ; 321EE
    bcc.b   loc_321FC                                   ; 321F4
    lea.l   aplica_golpe.l,a0                           ; 321F6 aplica_golpe
loc_321FC:
    jsr     (a0)                                        ; 321FC
    tst.b   d0                                          ; 321FE
    bne.b   loc_32208                                   ; 32200
    jmp     desenha_base_centro.l                       ; 32202
loc_32208:
    moveq   #-$61,d0                                    ; 32208
    jsr     toca_som.l                                  ; 3220A Poe o comando D0 na fila $EC40.
    bset.b  #$2,$80(a6)                                 ; 32210 objeto_acoplado
    lea.l   bola_de_fogo_impacto(pc),a0                 ; 32216 bola_de_fogo_impacto
    move.l  a0,$2(a6)                                   ; 3221A manipulador
    lea.l   script_32B90(pc),a0                         ; 3221E script_32B90
    move.l  a0,$28(a6)                                  ; 32222 script
    clr.b   $23(a6)                                     ; 32226 passo_do_script
    move.b  #$1,$24(a6)                                 ; 3222A duracao_do_passo

* Manipulador de objeto.
bola_de_fogo_impacto:
    jsr     restaura_posicao.l                          ; 32230 Volta a posicao base antes do deslocamento do script.
    tst.b   $23(a6)                                     ; 32236 passo_do_script
    bne.b   loc_32246                                   ; 3223A
    cmpi.b  #$2,$24(a6)                                 ; 3223C duracao_do_passo
    beq.w   vermelho_a_estado_14                        ; 32242
loc_32246:
    jsr     script_com_caixa_salvando.l                 ; 32246 Salva a posicao base e cai em $BD66.
    jmp     desenha_base_centro.l                       ; 3224C

* Manipulador de objeto.
bola_de_fogo_sombra:
    btst.b  #$2,$0.w(a6)                                ; 32252 flags
    beq.b   loc_32268                                   ; 32258
    clr.b   $7b(a6)                                     ; 3225A vulnerabilidade
    clr.w   $0.w(a6)                                    ; 3225E flags
    jmp     oculta_sprite.l                             ; 32262
loc_32268:
    move.w  -$7a(a6),$6(a6)                             ; 32268 quadro
    move.w  -$70(a6),$10(a6)                            ; 3226E x
    move.w  -$50(a6),d0                                 ; 32274
    addq.w  #$8,d0                                      ; 32278
    move.w  d0,$14(a6)                                  ; 3227A z
    move.w  -$2c(a6),$18(a6)                            ; 3227E y
    jmp     desenha_base_centro.l                       ; 32284

sub_3228A:
    move.b  #$b,$22(a6)                                 ; 3228A estado
    lea.l   script_32AA2(pc),a0                         ; 32290 script_32AA2
    clr.b   $79(a6)                                     ; 32294 golpe_recebido
    move.l  a0,$28(a6)                                  ; 32298 script
    clr.b   $23(a6)                                     ; 3229C passo_do_script
    move.b  #$1,$24(a6)                                 ; 322A0 duracao_do_passo
    moveq   #$0,d0                                      ; 322A6
    move.b  d0,$7b(a6)                                  ; 322A8 vulnerabilidade
    move.w  d0,$40(a6)                                  ; 322AC vel_x
    move.w  d0,$44(a6)                                  ; 322B0 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 322B4 vel_z
    move.w  d0,$4a(a6)                                  ; 322B8 alvo_vel_z
    bra.b   sub_322D4                                   ; 322BC

vermelho_a_estado_11:
    tst.b   $23(a6)                                     ; 322BE passo_do_script
    bne.w   loc_324F0                                   ; 322C2
    cmpi.b  #$2,$24(a6)                                 ; 322C6 duracao_do_passo
    bne.w   loc_324F0                                   ; 322CC
    bra.w   loc_319C6                                   ; 322D0

sub_322D4:
    lea.l   $e500.w,a0                                  ; 322D4 montarias_livres
    moveq   #$f,d0                                      ; 322D8
    move.b  $8(a6),d1                                   ; 322DA numero_do_slot
loc_322DE:
    cmp.b   (a0),d1                                     ; 322DE
    beq.b   loc_322EC                                   ; 322E0
    addq.l  #$2,a0                                      ; 322E2
    dbra    d0,loc_322DE                                ; 322E4
    bra.w   vermelho_a_estado_13                        ; 322E8
loc_322EC:
    clr.w   (a0)                                        ; 322EC
    rts                                                 ; 322EE

sub_322F0:
    moveq   #-$6b,d0                                    ; 322F0
    move.b  #$6,$22(a6)                                 ; 322F2 estado
    lea.l   script_32A4E(pc),a0                         ; 322F8 script_32A4E
    move.b  #$ff,$7b(a6)                                ; 322FC vulnerabilidade
    clr.b   $79(a6)                                     ; 32302 golpe_recebido
    move.l  a0,$28(a6)                                  ; 32306 script
    jsr     toca_som.l                                  ; 3230A Poe o comando D0 na fila $EC40.
    clr.b   $23(a6)                                     ; 32310 passo_do_script
    move.b  #$1,$24(a6)                                 ; 32314 duracao_do_passo
    moveq   #$0,d0                                      ; 3231A
    move.w  d0,$40(a6)                                  ; 3231C vel_x
    move.w  d0,$44(a6)                                  ; 32320 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 32324 vel_z
    move.w  d0,$4a(a6)                                  ; 32328 alvo_vel_z
    rts                                                 ; 3232C

vermelho_a_estado_26:
    bsr.b   sub_322F0                                   ; 3232E
    move.l  a6,-(a7)                                    ; 32330
    jsr     sub_0C18E.l                                 ; 32332
    bcc.b   loc_3237E                                   ; 32338
    movea.l (a7),a5                                     ; 3233A
    move.w  $10(a5),$2c(a6)                             ; 3233C x_base
    move.w  $14(a5),$30(a6)                             ; 32342 z_base
    move.w  $18(a5),$34(a6)                             ; 32348 y_base
    move.b  $c(a5),$c(a6)                               ; 3234E direcao(b7)/costas(b4)
    move.b  $f0(a5),$70(a6)                             ; 32354 energia
    move.b  $7a(a5),$7a(a6)                             ; 3235A
    move.b  $5b(a5),$5b(a6)                             ; 32360
    moveq   #$0,d0                                      ; 32366
    move.b  $bf(a5),d0                                  ; 32368
    move.b  d0,$3f(a6)                                  ; 3236C variante
    add.w   d0,d0                                       ; 32370
    add.w   d0,d0                                       ; 32372
    lea.l   tabela_32560(pc),a0                         ; 32374 tabela_32560
    movea.l (a0,d0.w),a0                                ; 32378
    jsr     (a0)                                        ; 3237C
loc_3237E:
    movea.l (a7)+,a6                                    ; 3237E
    rts                                                 ; 32380

vermelho_a_estado_06:
    tst.b   $23(a6)                                     ; 32382 passo_do_script
    bne.w   loc_324F0                                   ; 32386
    cmpi.b  #$2,$24(a6)                                 ; 3238A duracao_do_passo
    bne.w   loc_324F0                                   ; 32390

vermelho_a_estado_32:
    cmpi.w  #$654,$26(a6)                               ; 32394 temporizador
    bcs.b   loc_323A2                                   ; 3239A
    move.w  #$654,$26(a6)                               ; 3239C temporizador
loc_323A2:
    bset.b  #$2,$80(a6)                                 ; 323A2 objeto_acoplado
    move.b  #$c,$22(a6)                                 ; 323A8 estado
    lea.l   script_32ADC(pc),a0                         ; 323AE script_32ADC
    move.l  a0,$28(a6)                                  ; 323B2 script
    clr.b   $23(a6)                                     ; 323B6 passo_do_script
    move.b  #$1,$24(a6)                                 ; 323BA duracao_do_passo
    subq.w  #$1,$ed5a.w                                 ; 323C0 inimigos_vivos
    lea.l   $e500.w,a0                                  ; 323C4 montarias_livres
    moveq   #$f,d0                                      ; 323C8
loc_323CA:
    tst.b   (a0)                                        ; 323CA
    beq.b   loc_323D8                                   ; 323CC
    addq.l  #$2,a0                                      ; 323CE
    dbra    d0,loc_323CA                                ; 323D0
    bra.w   vermelho_a_estado_12                        ; 323D4
loc_323D8:
    move.b  $8(a6),(a0)+                                ; 323D8 numero_do_slot
    clr.b   (a0)                                        ; 323DC

vermelho_a_estado_12:
    cmpi.b  #$3,$65(a6)                                 ; 323DE
    bcc.b   loc_323FE                                   ; 323E4
    cmpi.w  #$708,$26(a6)                               ; 323E6 temporizador
    bcc.b   loc_323FE                                   ; 323EC
    moveq   #$3,d7                                      ; 323EE
    jsr     sub_0C9BC.l                                 ; 323F0
    bcs.w   sub_322D4                                   ; 323F6
    bra.w   loc_324F0                                   ; 323FA
loc_323FE:
    bsr.w   sub_322D4                                   ; 323FE
loc_32402:
    move.b  #$d,$22(a6)                                 ; 32402 estado
    clr.b   $23(a6)                                     ; 32408 passo_do_script
    move.b  #$1,$24(a6)                                 ; 3240C duracao_do_passo
    move.w  #$80,$42(a6)                                ; 32412 acel_x
    move.w  #$80,$48(a6)                                ; 32418 acel_z

vermelho_a_estado_13:
    move.w  $14(a6),d6                                  ; 3241E z
    tst.b   $5c(a6)                                     ; 32422
    bmi.b   loc_3242E                                   ; 32426
    jsr     sub_0C0DA.l                                 ; 32428
loc_3242E:
    moveq   #$8,d0                                      ; 3242E
    sub.w   $14(a6),d6                                  ; 32430 z
    bcc.b   loc_3243A                                   ; 32434
    neg.w   d6                                          ; 32436
    moveq   #$4,d0                                      ; 32438
loc_3243A:
    cmpi.w  #$8,d6                                      ; 3243A
    bcc.b   loc_32442                                   ; 3243E
    moveq   #$0,d0                                      ; 32440
loc_32442:
    bset.b  #$1,d0                                      ; 32442
    move.w  $ed32.w,d6                                  ; 32446 camera_x
    cmpi.w  #$1200,d6                                   ; 3244A
    bcs.b   loc_32460                                   ; 3244E
    cmpi.w  #$12c0,d6                                   ; 32450
    bcc.b   loc_32468                                   ; 32454
    addi.w  #$a0,d6                                     ; 32456
    sub.w   $10(a6),d6                                  ; 3245A x
    bcc.b   loc_32468                                   ; 3245E
loc_32460:
    bset.b  #$0,d0                                      ; 32460
    bclr.b  #$1,d0                                      ; 32464
loc_32468:
    move.w  d0,d6                                       ; 32468
    lea.l   loc_32574(pc),a0                            ; 3246A
    andi.w  #$f,d6                                      ; 3246E
    add.w   d6,d6                                       ; 32472
    add.w   d6,d6                                       ; 32474
    adda.w  d6,a0                                       ; 32476
    move.w  (a0)+,d1                                    ; 32478
    add.w   d1,d1                                       ; 3247A
    add.w   d1,d1                                       ; 3247C
    move.w  d1,$44(a6)                                  ; 3247E alvo_vel_x
    move.w  (a0)+,d1                                    ; 32482
    add.w   d1,d1                                       ; 32484
    add.w   d1,d1                                       ; 32486
    move.w  d1,$4a(a6)                                  ; 32488 alvo_vel_z
    lea.l   script_327F6(pc),a0                         ; 3248C script_327F6
    btst.b  #$2,d0                                      ; 32490
    bne.b   loc_324A4                                   ; 32494
    lea.l   script_32726(pc),a0                         ; 32496 script_32726
    btst.b  #$3,d0                                      ; 3249A
    bne.b   loc_324A4                                   ; 3249E
    lea.l   script_328C6(pc),a0                         ; 324A0 script_328C6
loc_324A4:
    move.l  a0,$28(a6)                                  ; 324A4 script
    bset.b  #$7,$c(a6)                                  ; 324A8 direcao(b7)/costas(b4)
    btst.b  #$1,d0                                      ; 324AE
    bne.b   loc_324BA                                   ; 324B2
    bclr.b  #$7,$c(a6)                                  ; 324B4 direcao(b7)/costas(b4)
loc_324BA:
    move.b  $58(a6),d0                                  ; 324BA colisao
    andi.b  #$c0,d0                                     ; 324BE
    beq.w   loc_324F0                                   ; 324C2
    cmpi.w  #$41,$66(a6)                                ; 324C6 altura_do_degrau
    bcs.w   loc_31EE8                                   ; 324CC
    bra.w   loc_324F0                                   ; 324D0

sub_324D4:
    move.b  #$e,$22(a6)                                 ; 324D4 estado
    rts                                                 ; 324DA

vermelho_a_estado_14:
    clr.b   $7b(a6)                                     ; 324DC vulnerabilidade
    clr.w   $0.w(a6)                                    ; 324E0 flags
    jsr     libera_paleta.l                             ; 324E4 Libera a linha de paleta do objeto.
    jmp     oculta_sprite.l                             ; 324EA
loc_324F0:
    jsr     acelera_x.l                                 ; 324F0 Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z.l                                 ; 324F6 Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade.l                                 ; 324FC Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao.l                           ; 32502 Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     colisao_cenario.l                           ; 32508 Compara com o mapa de alturas.
    jsr     ia_distancias.l                             ; 3250E Distancia ao quadrado ate cada jogador e escolha do alvo.
    jsr     script_com_caixa_salvando.l                 ; 32514 Salva a posicao base e cai em $BD66.
    jsr     sub_0ADB2.l                                 ; 3251A
    tst.b   d0                                          ; 32520
    beq.b   loc_32532                                   ; 32522
    cmpi.b  #$3,$22(a6)                                 ; 32524 estado
    bne.b   loc_32532                                   ; 3252A
    move.b  #$1,$25(a6)                                 ; 3252C
loc_32532:
    jmp     desenha_base_centro.l                       ; 32532
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 32538
    dc.w    $4E71,$4E71,$4E71,$4E71                     ; 32548
loc_32550:
    dc.w    $2900,$1900,$2100,$1100,$0D00,$1D00,$1500,$2500; 32550
tabela_32560:
    dc.l    sub_18AD2
    dc.l    sub_18AF0
    dc.l    sub_18B0C
    dc.l    sub_1A092
    dc.l    sub_1B434
loc_32574:
    dc.w    $0000,$0000,$0180,$0000,$FE80,$0000,$0000,$0000; 32574
    dc.w    $0000,$FE80,$0110,$FEF0,$FEF0,$FEF0,$0000,$0000; 32584
    dc.w    $0000,$0180,$0110,$0110,$FEF0,$0110,$0000,$0000; 32594
    dc.w    $0000,$0000,$0000,$0000,$0000,$0000,$0000,$0000; 325A4
tabela_de_estados_vermelho_a:
    dc.l    vermelho_a_estado_00
    dc.l    vermelho_a_estado_01
    dc.l    vermelho_a_estado_02
    dc.l    vermelho_a_estado_03
    dc.l    vermelho_a_estado_04
    dc.l    vermelho_a_estado_04
    dc.l    vermelho_a_estado_06
    dc.l    vermelho_a_estado_06
    dc.l    vermelho_a_estado_06
    dc.l    vermelho_a_estado_06
    dc.l    vermelho_a_estado_06
    dc.l    vermelho_a_estado_11
    dc.l    vermelho_a_estado_12
    dc.l    vermelho_a_estado_13
    dc.l    vermelho_a_estado_14
    dc.l    vermelho_a_estado_15
    dc.l    vermelho_a_estado_15
    dc.l    vermelho_a_estado_15
    dc.l    vermelho_a_estado_15
    dc.l    vermelho_a_estado_15
    dc.l    vermelho_a_estado_15
    dc.l    vermelho_a_estado_15
    dc.l    vermelho_a_estado_15
    dc.l    vermelho_a_estado_15
    dc.l    vermelho_a_estado_24
    dc.l    vermelho_a_estado_25
tabela_3261C:
    dc.l    vermelho_a_estado_26
    dc.l    vermelho_a_estado_26
    dc.l    vermelho_a_estado_26
    dc.l    vermelho_a_estado_26
    dc.l    vermelho_a_estado_26
    dc.l    vermelho_a_estado_26
    dc.l    vermelho_a_estado_32
loc_32638:
    dc.w    $0003,$2902,$0003,$2902,$0003,$2902,$0003,$2902; 32638
    dc.w    $0003,$2902,$0003,$2902,$0003,$2902         ; 32648
tabela_32654:
    dc.l    vermelho_a_estado_40
    dc.l    vermelho_a_estado_40
    dc.l    vermelho_a_estado_40
    dc.l    vermelho_a_estado_40
    dc.l    vermelho_a_estado_40
    dc.l    vermelho_a_estado_40
    dc.l    vermelho_a_estado_40
    dc.w    $0000,$00FF,$0000,$0000                     ; 32670
script_32678:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $1E,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71     ; dur 30 dx -6 dy 0 quadro 625
    dc.w    $8126,$0EE8,$0000,$00FF,$0000,$0000         ; 32686
script_32692:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $06,$01,$00,$0A,$00,$0B,$EA,$02,$B9,$F5,$02,$65     ; dur 6 dx 10 dy 11 quadro 613
    dc.b    $06,$01,$00,$09,$00,$0C,$EB,$03,$B8,$F4,$02,$66     ; dur 6 dx 9 dy 12 quadro 614
    dc.b    $06,$01,$00,$06,$00,$02,$EE,$06,$C2,$FE,$02,$67     ; dur 6 dx 6 dy 2 quadro 615
    dc.b    $06,$01,$00,$07,$00,$03,$ED,$05,$C1,$FD,$02,$68     ; dur 6 dx 7 dy 3 quadro 616
    dc.w    $8121,$FEE8,$8121,$FFE8,$8121,$02F1,$8121,$01F1; 326C4
    dc.w    $0000,$00FF,$0000,$0000                     ; 326D4
script_326DC:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $06,$01,$00,$07,$00,$03,$ED,$05,$C1,$FD,$02,$68     ; dur 6 dx 7 dy 3 quadro 616
    dc.b    $06,$01,$00,$06,$00,$02,$EE,$06,$C2,$FE,$02,$67     ; dur 6 dx 6 dy 2 quadro 615
    dc.b    $06,$01,$00,$09,$00,$0C,$EB,$03,$B8,$F4,$02,$66     ; dur 6 dx 9 dy 12 quadro 614
    dc.b    $06,$01,$00,$0A,$00,$0B,$EA,$02,$B9,$F5,$02,$65     ; dur 6 dx 10 dy 11 quadro 613
    dc.w    $8121,$01F1,$8121,$02F1,$8121,$FFE8,$8121,$FEE8; 3270E
    dc.w    $0000,$00FF,$0000,$0000                     ; 3271E
script_32726:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $04,$01,$00,$0A,$00,$0B,$EA,$02,$B9,$F5,$02,$65     ; dur 4 dx 10 dy 11 quadro 613
    dc.b    $04,$01,$00,$09,$00,$0C,$EB,$03,$B8,$F4,$02,$66     ; dur 4 dx 9 dy 12 quadro 614
    dc.b    $04,$01,$00,$06,$00,$02,$EE,$06,$C2,$FE,$02,$67     ; dur 4 dx 6 dy 2 quadro 615
    dc.b    $04,$01,$00,$07,$00,$03,$ED,$05,$C1,$FD,$02,$68     ; dur 4 dx 7 dy 3 quadro 616
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 32758
script_32762:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $06,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$69     ; dur 6 dx -5 dy 0 quadro 617
    dc.b    $06,$01,$FF,$FA,$00,$05,$FA,$12,$BF,$FB,$02,$6A     ; dur 6 dx -6 dy 5 quadro 618
    dc.b    $06,$01,$00,$04,$00,$03,$F0,$08,$C1,$FD,$02,$6B     ; dur 6 dx 4 dy 3 quadro 619
    dc.b    $06,$01,$FF,$FC,$00,$03,$F8,$10,$C1,$FD,$02,$6C     ; dur 6 dx -4 dy 3 quadro 620
    dc.w    $8122,$0BEE,$8122,$0CEA,$8122,$02EB,$8122,$0AEC; 32794
    dc.w    $0000,$00FF,$0000,$0000                     ; 327A4
script_327AC:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $06,$01,$FF,$FC,$00,$03,$F8,$10,$C1,$FD,$02,$6C     ; dur 6 dx -4 dy 3 quadro 620
    dc.b    $06,$01,$00,$04,$00,$03,$F0,$08,$C1,$FD,$02,$6B     ; dur 6 dx 4 dy 3 quadro 619
    dc.b    $06,$01,$FF,$FA,$00,$05,$FA,$12,$BF,$FB,$02,$6A     ; dur 6 dx -6 dy 5 quadro 618
    dc.b    $06,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$69     ; dur 6 dx -5 dy 0 quadro 617
    dc.w    $8122,$0AEC,$8122,$02EB,$8122,$0CEA,$8122,$0BEE; 327DE
    dc.w    $0000,$00FF,$0000,$0000                     ; 327EE
script_327F6:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $04,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$69     ; dur 4 dx -5 dy 0 quadro 617
    dc.b    $04,$01,$FF,$FA,$00,$05,$FA,$12,$BF,$FB,$02,$6A     ; dur 4 dx -6 dy 5 quadro 618
    dc.b    $04,$01,$00,$04,$00,$03,$F0,$08,$C1,$FD,$02,$6B     ; dur 4 dx 4 dy 3 quadro 619
    dc.b    $04,$01,$FF,$FC,$00,$03,$F8,$10,$C1,$FD,$02,$6C     ; dur 4 dx -4 dy 3 quadro 620
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 32828
script_32832:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $06,$01,$00,$02,$00,$00,$F2,$0A,$C4,$00,$02,$6D     ; dur 6 dx 2 dy 0 quadro 621
    dc.b    $06,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$6E     ; dur 6 dx -5 dy 0 quadro 622
    dc.b    $06,$01,$FF,$FE,$FF,$FE,$F6,$0E,$C6,$02,$02,$6F     ; dur 6 dx -2 dy -2 quadro 623
    dc.b    $06,$01,$FF,$FB,$FF,$FE,$F9,$11,$C6,$02,$02,$70     ; dur 6 dx -5 dy -2 quadro 624
    dc.w    $8123,$07EC,$8123,$0EEA,$8123,$0BEE,$8123,$0EEC; 32864
    dc.w    $0000,$00FF,$0000,$0000                     ; 32874
script_3287C:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $04,$01,$00,$02,$00,$00,$F2,$0A,$C4,$00,$02,$6D     ; dur 4 dx 2 dy 0 quadro 621
    dc.b    $04,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$6E     ; dur 4 dx -5 dy 0 quadro 622
    dc.b    $04,$01,$FF,$FE,$FF,$FE,$F6,$0E,$C6,$02,$02,$6F     ; dur 4 dx -2 dy -2 quadro 623
    dc.b    $04,$01,$FF,$FB,$FF,$FE,$F9,$11,$C6,$02,$02,$70     ; dur 4 dx -5 dy -2 quadro 624
    dc.w    $8123,$07EC,$8123,$0EEA,$8123,$0BEE,$8123,$0EEC; 328AE
    dc.w    $0000,$00FF,$0000,$0000                     ; 328BE
script_328C6:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $04,$01,$00,$02,$00,$00,$F2,$0A,$C4,$00,$02,$6D     ; dur 4 dx 2 dy 0 quadro 621
    dc.b    $04,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$6E     ; dur 4 dx -5 dy 0 quadro 622
    dc.b    $04,$01,$FF,$FE,$FF,$FE,$F6,$0E,$C6,$02,$02,$6F     ; dur 4 dx -2 dy -2 quadro 623
    dc.b    $04,$01,$FF,$FB,$FF,$FE,$F9,$11,$C6,$02,$02,$70     ; dur 4 dx -5 dy -2 quadro 624
    dc.w    $FFFF,$0504,$0000,$3C78,$D8E2               ; 328F8

vermelho_a_estado_33:
    move.b  d1,d7                                       ; 32902
    dc.w    $FFFA,$0000,$FA12,$C400,$0271,$FFFF,$0000,$00FF; 32904
    dc.w    $0000,$0000                                 ; 32914
script_32918:
* script de 12 bytes por passo, 7 passos
    dc.w    7
    dc.b    $1E,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71     ; dur 30 dx -6 dy 0 quadro 625
    dc.b    $04,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71     ; dur 4 dx -6 dy 0 quadro 625
    dc.b    $08,$01,$00,$00,$00,$00,$F4,$0C,$C4,$00,$02,$72     ; dur 8 dx 0 dy 0 quadro 626
    dc.b    $12,$01,$00,$04,$00,$00,$F0,$08,$C4,$00,$02,$73     ; dur 18 dx 4 dy 0 quadro 627
    dc.b    $08,$01,$00,$08,$00,$00,$EC,$04,$C4,$00,$02,$74     ; dur 8 dx 8 dy 0 quadro 628
    dc.b    $1E,$01,$00,$04,$00,$00,$F0,$08,$C4,$00,$02,$73     ; dur 30 dx 4 dy 0 quadro 627
    dc.b    $04,$01,$00,$00,$00,$00,$F4,$0C,$C4,$00,$02,$72     ; dur 4 dx 0 dy 0 quadro 626
    dc.w    $8126,$0EE8,$8126,$0EE8,$8126,$08E9,$8126,$04EA; 3296E
    dc.w    $8126,$FFEA,$8126,$04EA,$8126,$08E9,$0504,$0000; 3297E
    dc.w    $0034,$D0F0                                 ; 3298E
script_32992:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $FF,$01,$00,$00,$FF,$FC,$F4,$0C,$C8,$04,$02,$7C     ; dur 255 dx 0 dy -4 quadro 636
    dc.w    $8126,$09EC,$0000,$00FF,$0000,$0000         ; 329A0
script_329AC:
* script de 12 bytes por passo, 5 passos
    dc.w    5
    dc.b    $04,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A     ; dur 4 dx 13 dy 0 quadro 634
    dc.b    $02,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A     ; dur 2 dx 13 dy 0 quadro 634
    dc.b    $3C,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A     ; dur 60 dx 13 dy 0 quadro 634
    dc.b    $3C,$01,$00,$02,$00,$00,$F2,$0A,$C4,$00,$02,$7B     ; dur 60 dx 2 dy 0 quadro 635
    dc.b    $02,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A     ; dur 2 dx 13 dy 0 quadro 634
    dc.w    $8124,$F9E4,$8124,$F9E4,$8124,$F9E4,$8124,$03E2; 329EA
    dc.w    $8124,$F9E4,$0000,$00FF,$0000,$0000         ; 329FA
script_32A06:
* script de 12 bytes por passo, 5 passos
    dc.w    5
    dc.b    $04,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A     ; dur 4 dx 13 dy 0 quadro 634
    dc.b    $02,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A     ; dur 2 dx 13 dy 0 quadro 634
    dc.b    $3C,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A     ; dur 60 dx 13 dy 0 quadro 634
    dc.b    $3C,$01,$00,$02,$00,$00,$F2,$0A,$C4,$00,$02,$7B     ; dur 60 dx 2 dy 0 quadro 635
    dc.b    $02,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A     ; dur 2 dx 13 dy 0 quadro 634
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 32A44
script_32A4E:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $1E,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71     ; dur 30 dx -6 dy 0 quadro 625
    dc.b    $04,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71     ; dur 4 dx -6 dy 0 quadro 625
    dc.b    $04,$01,$FF,$FC,$00,$00,$F8,$10,$C4,$00,$02,$78     ; dur 4 dx -4 dy 0 quadro 632
    dc.b    $04,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$79     ; dur 4 dx -6 dy 0 quadro 633
    dc.b    $08,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$79     ; dur 8 dx -6 dy 0 quadro 633
    dc.b    $0C,$01,$FF,$FC,$00,$00,$F8,$10,$C4,$00,$02,$78     ; dur 12 dx -4 dy 0 quadro 632
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 32A98
script_32AA2:
* script de 12 bytes por passo, 3 passos
    dc.w    3
    dc.b    $0A,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71     ; dur 10 dx -6 dy 0 quadro 625
    dc.b    $08,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D     ; dur 8 dx 5 dy 0 quadro 637
    dc.b    $08,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D     ; dur 8 dx 5 dy 0 quadro 637
    dc.w    $8126,$0EE8,$8129,$F400,$812A,$0200,$0000,$00FF; 32AC8
    dc.w    $0000,$0000                                 ; 32AD8
script_32ADC:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $08,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D     ; dur 8 dx 5 dy 0 quadro 637
    dc.w    $FFFF                                       ; 32AEA
loc_32AEC:
    dc.w    $0003,$2B00,$0003,$2B30,$0003,$2B60,$0508,$0000; 32AEC
    dc.w    $F808,$F4FF                                 ; 32AFC
script_32B00:
* script de 12 bytes por passo, 3 passos
    dc.w    3
    dc.b    $04,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$01,$10     ; dur 4 dx -8 dy 0 quadro 272
    dc.b    $04,$01,$FF,$FC,$00,$00,$04,$04,$28,$28,$01,$11     ; dur 4 dx -4 dy 0 quadro 273
    dc.b    $04,$01,$FF,$FA,$00,$00,$06,$06,$28,$28,$01,$12     ; dur 4 dx -6 dy 0 quadro 274
    dc.w    $FFFF,$0508,$0001,$F808,$F4FF               ; 32B26
script_32B30:
* script de 12 bytes por passo, 3 passos
    dc.w    3
    dc.b    $04,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$01,$10     ; dur 4 dx -8 dy 0 quadro 272
    dc.b    $04,$01,$FF,$FC,$00,$00,$04,$04,$28,$28,$01,$11     ; dur 4 dx -4 dy 0 quadro 273
    dc.b    $04,$01,$FF,$FA,$00,$00,$06,$06,$28,$28,$01,$12     ; dur 4 dx -6 dy 0 quadro 274
    dc.w    $FFFF,$0508,$0002,$F808,$F4FF               ; 32B56
script_32B60:
* script de 12 bytes por passo, 3 passos
    dc.w    3
    dc.b    $04,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$01,$10     ; dur 4 dx -8 dy 0 quadro 272
    dc.b    $04,$01,$FF,$FC,$00,$00,$04,$04,$28,$28,$01,$11     ; dur 4 dx -4 dy 0 quadro 273
    dc.b    $04,$01,$FF,$FA,$00,$00,$06,$06,$28,$28,$01,$12     ; dur 4 dx -6 dy 0 quadro 274
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 32B86
script_32B90:
* script de 12 bytes por passo, 3 passos
    dc.w    3
    dc.b    $06,$01,$FF,$FF,$00,$21,$01,$01,$07,$07,$01,$15     ; dur 6 dx -1 dy 33 quadro 277
    dc.b    $04,$01,$00,$00,$00,$07,$00,$00,$21,$21,$01,$13     ; dur 4 dx 0 dy 7 quadro 275
    dc.b    $04,$01,$00,$01,$00,$11,$FF,$FF,$17,$17,$01,$14     ; dur 4 dx 1 dy 17 quadro 276
    dc.w    $FFFF,$4E71,$4E71,$7063,$1D7C,$0010,$00F0,$612C; 32BB6
    dc.w    $1D7C,$0010,$00BF,$4E75                     ; 32BC6
    moveq   #$64,d0                                     ; 32BCE
    move.b  #$10,$f0(a6)                                ; 32BD0 acoplado.energia
    bsr.b   sub_32BF2                                   ; 32BD6
    move.b  #$11,$bf(a6)                                ; 32BD8 acoplado.variante
    rts                                                 ; 32BDE
    moveq   #$65,d0                                     ; 32BE0
    move.b  #$10,$f0(a6)                                ; 32BE2 acoplado.energia
    bsr.b   sub_32BF2                                   ; 32BE8
    move.b  #$12,$bf(a6)                                ; 32BEA acoplado.variante
    rts                                                 ; 32BF0

sub_32BF2:
    move.w  d0,-(a7)                                    ; 32BF2
    lea.l   dragao_vermelho_b(pc),a0                    ; 32BF4 dragao_vermelho_b
    move.l  a0,$2(a6)                                   ; 32BF8 manipulador
    lea.l   script_33798(pc),a0                         ; 32BFC script_33798
    move.l  a0,$28(a6)                                  ; 32C00 script
    move.w  #$f40c,$52(a6)                              ; 32C04
    move.b  #$44,$b(a6)                                 ; 32C0A paleta
    move.b  #$1,$24(a6)                                 ; 32C10 duracao_do_passo
    move.b  #$20,$70(a6)                                ; 32C16 energia
    move.b  #$10,$73(a6)                                ; 32C1C golpes_que_da
    move.b  #$30,$72(a6)                                ; 32C22 golpes_que_recebe
    jsr     aloca_paleta.l                              ; 32C28 Procura ou carrega a paleta +$0B numa das linhas do hardware.
    jsr     sub_0C174.l                                 ; 32C2E
    move.w  (a7)+,d0                                    ; 32C34
    jmp     monta_cavaleiro.l                           ; 32C36

* Manipulador de objeto.
dragao_vermelho_b:
    tst.b   $ec9f.w                                     ; 32C3C magia_em_curso
    beq.b   loc_32C48                                   ; 32C40
    jmp     sub_0A8A0.l                                 ; 32C42
loc_32C48:
    tst.b   $64(a6)                                     ; 32C48 espera
    beq.b   loc_32C6A                                   ; 32C4C
    subq.b  #$1,$64(a6)                                 ; 32C4E espera
    move.b  $58(a6),d0                                  ; 32C52 colisao
    andi.b  #$c0,d0                                     ; 32C56
    bne.b   loc_32C6A                                   ; 32C5A
    cmpi.b  #$8,$64(a6)                                 ; 32C5C espera
    bcs.b   loc_32C6A                                   ; 32C62
    move.b  #$7,$64(a6)                                 ; 32C64 espera
loc_32C6A:
    bclr.b  #$2,$0.w(a6)                                ; 32C6A flags
    beq.b   loc_32C86                                   ; 32C70
    jmp     sub_0CBDE.l                                 ; 32C72
    bsr.w   sub_333BA                                   ; 32C78
    move.b  $8b(a6),d0                                  ; 32C7C acoplado.paleta
    jsr     monta_cavaleiro.l                           ; 32C80 Mostra o cavaleiro sobre a montaria.
loc_32C86:
    jsr     restaura_posicao.l                          ; 32C86 Volta a posicao base antes do deslocamento do script.
    jsr     ia_sorteia_temperamento.l                   ; 32C8C A cada 128 quadros troca +$3D.
    addq.w  #$1,$26(a6)                                 ; 32C92 temporizador
    bclr.b  #$7,$d(a6)                                  ; 32C96
    tst.b   $79(a6)                                     ; 32C9C golpe_recebido
    beq.b   loc_32CC8                                   ; 32CA0
    tst.b   $7b(a6)                                     ; 32CA2 vulnerabilidade
    bpl.b   loc_32CB2                                   ; 32CA6
    clr.b   $79(a6)                                     ; 32CA8 golpe_recebido
    clr.b   $7a(a6)                                     ; 32CAC
    bra.b   loc_32CC8                                   ; 32CB0
loc_32CB2:
    lea.l   tabela_3373C(pc),a0                         ; 32CB2 tabela_3373C
    moveq   #$0,d0                                      ; 32CB6
    move.b  $79(a6),d0                                  ; 32CB8 golpe_recebido
    subq.w  #$1,d0                                      ; 32CBC
    add.w   d0,d0                                       ; 32CBE
    add.w   d0,d0                                       ; 32CC0
    movea.l (a0,d0.w),a0                                ; 32CC2
    jsr     (a0)                                        ; 32CC6
loc_32CC8:
    btst.b  #$3,$0.w(a6)                                ; 32CC8 flags
    bne.b   loc_32D0C                                   ; 32CCE
    cmpi.b  #$c,$22(a6)                                 ; 32CD0 estado
    bne.b   loc_32CDC                                   ; 32CD6
    addq.w  #$8,$26(a6)                                 ; 32CD8 temporizador
loc_32CDC:
    cmpi.b  #$d,$22(a6)                                 ; 32CDC estado
    beq.b   loc_32D08                                   ; 32CE2
    cmpi.b  #$e,$22(a6)                                 ; 32CE4 estado
    beq.b   loc_32D0C                                   ; 32CEA
    cmpi.w  #$1500,$54(a6)                              ; 32CEC altura_do_chao
    bcs.b   loc_32D0C                                   ; 32CF2
    cmpi.w  #$1400,$18(a6)                              ; 32CF4 y
    bcs.b   loc_32D0C                                   ; 32CFA
    subq.w  #$1,$ed5a.w                                 ; 32CFC inimigos_vivos
    moveq   #$2,d1                                      ; 32D00
    jsr     ia_perde_registro.l                         ; 32D02 Libera o registro e conta a derrota.
loc_32D08:
    bsr.w   sub_335FC                                   ; 32D08
loc_32D0C:
    moveq   #$0,d6                                      ; 32D0C
    moveq   #$0,d7                                      ; 32D0E
    movea.w $38(a6),a4                                  ; 32D10 registro_de_ia
    lea.l   tabela_de_estados_vermelho_b(pc),a0         ; 32D14 tabela_de_estados_vermelho_b
    moveq   #$0,d0                                      ; 32D18
    move.b  $22(a6),d0                                  ; 32D1A estado
    add.w   d0,d0                                       ; 32D1E
    add.w   d0,d0                                       ; 32D20
    movea.l (a0,d0.w),a0                                ; 32D22
    jmp     (a0)                                        ; 32D26
loc_32D28:
    move.b  #$0,$22(a6)                                 ; 32D28 estado
    lea.l   script_33798(pc),a0                         ; 32D2E script_33798
    move.l  a0,$28(a6)                                  ; 32D32 script
    clr.b   $23(a6)                                     ; 32D36 passo_do_script
    move.b  #$1,$24(a6)                                 ; 32D3A duracao_do_passo
    moveq   #$0,d0                                      ; 32D40
    move.w  d0,$40(a6)                                  ; 32D42 vel_x
    move.w  d0,$44(a6)                                  ; 32D46 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 32D4A vel_z
    move.w  d0,$4a(a6)                                  ; 32D4E alvo_vel_z

vermelho_b_estado_00:
    tst.w   $74(a6)                                     ; 32D52 parametro_de_aparicao
    beq.b   loc_32D7E                                   ; 32D56
    cmpi.w  #$1000,$74(a6)                              ; 32D58 parametro_de_aparicao
    bcs.b   loc_32D72                                   ; 32D5E
    move.w  $74(a6),d0                                  ; 32D60 parametro_de_aparicao
    andi.w  #$f,d0                                      ; 32D64
    cmp.w   $ed5a.w,d0                                  ; 32D68 inimigos_vivos
    bcc.b   loc_32D7A                                   ; 32D6C
    bra.w   loc_33618                                   ; 32D6E
loc_32D72:
    subq.w  #$1,$74(a6)                                 ; 32D72 parametro_de_aparicao
    bra.w   loc_33618                                   ; 32D76
loc_32D7A:
    clr.w   $74(a6)                                     ; 32D7A parametro_de_aparicao
loc_32D7E:
    bsr.w   vermelho_b_estado_25                        ; 32D7E
    tst.w   d3                                          ; 32D82
    bpl.w   loc_33328                                   ; 32D84
    tst.b   $1(a4)                                      ; 32D88
    beq.w   loc_33618                                   ; 32D8C
loc_32D90:
    move.b  #$1,$22(a6)                                 ; 32D90 estado
    clr.b   $23(a6)                                     ; 32D96 passo_do_script
    move.b  #$1,$24(a6)                                 ; 32D9A duracao_do_passo
    moveq   #$20,d0                                     ; 32DA0
    move.w  d0,$42(a6)                                  ; 32DA2 acel_x
    move.w  d0,$48(a6)                                  ; 32DA6 acel_z

vermelho_b_estado_01:
    bsr.w   vermelho_b_estado_25                        ; 32DAA
    tst.w   d3                                          ; 32DAE
    bpl.w   loc_33328                                   ; 32DB0
    cmpi.b  #$1,$24(a6)                                 ; 32DB4 duracao_do_passo
    bne.w   loc_33618                                   ; 32DBA
    tst.b   $1(a4)                                      ; 32DBE
    beq.w   loc_32D28                                   ; 32DC2
    move.b  $8(a6),d0                                   ; 32DC6 numero_do_slot
    lea.l   $c000.w,a5                                  ; 32DCA objetos
    move.w  #$ffc0,d7                                   ; 32DCE
    cmp.b   $ed5c.w,d0                                  ; 32DD2 vaga_p1_esquerda
    beq.w   loc_32E8A                                   ; 32DD6
    move.w  #$40,d7                                     ; 32DDA
    cmp.b   $ed5d.w,d0                                  ; 32DDE vaga_p1_direita
    beq.w   loc_32E8A                                   ; 32DE2
    lea.l   $c200.w,a5                                  ; 32DE6 objeto_jogador2
    move.w  #$ffc0,d7                                   ; 32DEA
    cmp.b   $ed5e.w,d0                                  ; 32DEE vaga_p2_esquerda
    beq.w   loc_32E8A                                   ; 32DF2
    move.w  #$40,d7                                     ; 32DF6
    cmp.b   $ed5f.w,d0                                  ; 32DFA vaga_p2_direita
    beq.w   loc_32E8A                                   ; 32DFE
    moveq   #$0,d7                                      ; 32E02
    move.w  #$2,d0                                      ; 32E04
    move.w  #$6,d3                                      ; 32E08
    lea.l   $ed5c.w,a0                                  ; 32E0C vaga_p1_esquerda
    lea.l   $c200.w,a3                                  ; 32E10 objeto_jogador2
    lea.l   $c000.w,a5                                  ; 32E14 objetos
    cmpi.b  #$2,$1(a4)                                  ; 32E18
    beq.b   loc_32E34                                   ; 32E1E
    move.w  #$6,d0                                      ; 32E20
    move.w  #$2,d3                                      ; 32E24
    lea.l   $ed5e.w,a0                                  ; 32E28 vaga_p2_esquerda
    lea.l   $c000.w,a3                                  ; 32E2C objetos
    lea.l   $c200.w,a5                                  ; 32E30 objeto_jogador2
loc_32E34:
    tst.w   (a4,d0.w)                                   ; 32E34
    bmi.b   loc_32E42                                   ; 32E38
    tst.b   (a0)+                                       ; 32E3A
    beq.b   loc_32E8A                                   ; 32E3C
    tst.b   (a0)+                                       ; 32E3E
    beq.b   loc_32E8A                                   ; 32E40
loc_32E42:
    movea.l a3,a5                                       ; 32E42
    move.w  $2c(a5),d1                                  ; 32E44
    sub.w   $2c(a6),d1                                  ; 32E48 x_base
    move.w  $30(a5),d2                                  ; 32E4C
    sub.w   $30(a6),d2                                  ; 32E50 z_base
    move.l  (a4,d3.w),d0                                ; 32E54
    lea.l   loc_33678(pc),a1                            ; 32E58
    moveq   #$0,d3                                      ; 32E5C
    move.b  $3d(a6),d3                                  ; 32E5E temperamento
    add.w   d3,d3                                       ; 32E62
    add.b   $8(a6),d3                                   ; 32E64 numero_do_slot
    andi.w  #$e,d3                                      ; 32E68
    move.w  (a1,d3.w),d3                                ; 32E6C
    sub.l   d0,d3                                       ; 32E70
    bcs.b   loc_32EDE                                   ; 32E72
    neg.w   d1                                          ; 32E74
    neg.w   d2                                          ; 32E76
    cmpi.w  #$200,d3                                    ; 32E78
    bcc.b   loc_32EDE                                   ; 32E7C
    clr.w   $44(a6)                                     ; 32E7E alvo_vel_x
    clr.w   $4a(a6)                                     ; 32E82 alvo_vel_z
    bra.w   loc_32F7E                                   ; 32E86
loc_32E8A:
    move.w  $2c(a5),d1                                  ; 32E8A
    add.w   d7,d1                                       ; 32E8E
    sub.w   $2c(a6),d1                                  ; 32E90 x_base
    move.w  $30(a5),d2                                  ; 32E94
    sub.w   $30(a6),d2                                  ; 32E98 z_base
    move.w  d2,d3                                       ; 32E9C
    bpl.b   loc_32EA2                                   ; 32E9E
    neg.w   d3                                          ; 32EA0
loc_32EA2:
    cmpi.w  #$3,d3                                      ; 32EA2
    bcc.b   loc_32EDE                                   ; 32EA6
    tst.w   d7                                          ; 32EA8
    beq.b   loc_32EDE                                   ; 32EAA
    bpl.b   loc_32EB4                                   ; 32EAC
    move.w  d1,d3                                       ; 32EAE
    bmi.b   loc_32EDE                                   ; 32EB0
    bra.b   loc_32EBA                                   ; 32EB2
loc_32EB4:
    move.w  d1,d3                                       ; 32EB4
    bpl.b   loc_32EDE                                   ; 32EB6
    neg.w   d3                                          ; 32EB8
loc_32EBA:
    cmpi.w  #$10,d3                                     ; 32EBA
    bcs.b   loc_32EDE                                   ; 32EBE
    tst.b   $64(a6)                                     ; 32EC0 espera
    bne.b   loc_32EDE                                   ; 32EC4
    move.w  $ed32.w,d4                                  ; 32EC6 camera_x
    addi.w  #$a0,d4                                     ; 32ECA
    sub.w   $2c(a6),d4                                  ; 32ECE x_base
    bpl.b   loc_32ED6                                   ; 32ED2
    neg.w   d4                                          ; 32ED4
loc_32ED6:
    cmpi.w  #$a0,d4                                     ; 32ED6
    bcs.w   loc_3305A                                   ; 32EDA
loc_32EDE:
    moveq   #$0,d6                                      ; 32EDE
    tst.w   d7                                          ; 32EE0
    bmi.b   loc_32EEA                                   ; 32EE2
    bne.b   loc_32EF6                                   ; 32EE4
    tst.w   d1                                          ; 32EE6
    bpl.b   loc_32EF6                                   ; 32EE8
loc_32EEA:
    bsr.b   sub_32F06                                   ; 32EEA
    tst.w   d0                                          ; 32EEC
    bmi.w   loc_33044                                   ; 32EEE
    bra.w   loc_32F7E                                   ; 32EF2
loc_32EF6:
    neg.w   d1                                          ; 32EF6
    bsr.b   sub_32F06                                   ; 32EF8
    tst.w   d0                                          ; 32EFA
    bmi.w   loc_33044                                   ; 32EFC
    neg.w   $44(a6)                                     ; 32F00 alvo_vel_x
    bra.b   loc_32F7E                                   ; 32F04

sub_32F06:
    tst.w   d1                                          ; 32F06
    bpl.b   sub_32F4C                                   ; 32F08
    tst.b   $64(a6)                                     ; 32F0A espera
    beq.b   loc_32F1A                                   ; 32F0E
    bsr.w   sub_32F4C                                   ; 32F10
    neg.w   $44(a6)                                     ; 32F14 alvo_vel_x
    rts                                                 ; 32F18
loc_32F1A:
    neg.w   d1                                          ; 32F1A
    cmpi.w  #$10,d1                                     ; 32F1C
    bcc.b   loc_32F2C                                   ; 32F20
    tst.w   d2                                          ; 32F22
    beq.b   sub_32F4C                                   ; 32F24
    bset.b  #$1,d6                                      ; 32F26
    bra.b   loc_32F50                                   ; 32F2A
loc_32F2C:
    bset.b  #$1,d6                                      ; 32F2C
    move.w  d2,d3                                       ; 32F30
    bpl.b   loc_32F36                                   ; 32F32
    neg.w   d3                                          ; 32F34
loc_32F36:
    cmpi.w  #$10,d3                                     ; 32F36
    bcs.b   loc_32F48                                   ; 32F3A
    tst.b   d7                                          ; 32F3C
    beq.b   loc_32F60                                   ; 32F3E
    cmpi.w  #$50,d1                                     ; 32F40
    bcc.b   loc_32F7A                                   ; 32F44
    bra.b   loc_32F60                                   ; 32F46
loc_32F48:
    neg.w   d2                                          ; 32F48
    bra.b   loc_32F54                                   ; 32F4A

sub_32F4C:
    bset.b  #$0,d6                                      ; 32F4C
loc_32F50:
    tst.w   d2                                          ; 32F50
    beq.b   loc_32F60                                   ; 32F52
loc_32F54:
    bpl.b   loc_32F5C                                   ; 32F54
    bset.b  #$2,d6                                      ; 32F56
    bra.b   loc_32F60                                   ; 32F5A
loc_32F5C:
    bset.b  #$3,d6                                      ; 32F5C
loc_32F60:
    lea.l   loc_33694(pc),a0                            ; 32F60
    andi.w  #$f,d6                                      ; 32F64
    add.w   d6,d6                                       ; 32F68
    add.w   d6,d6                                       ; 32F6A
    adda.w  d6,a0                                       ; 32F6C
    move.w  (a0)+,$44(a6)                               ; 32F6E alvo_vel_x
    move.w  (a0)+,$4a(a6)                               ; 32F72 alvo_vel_z
    moveq   #$0,d0                                      ; 32F76
    rts                                                 ; 32F78
loc_32F7A:
    moveq   #-$1,d0                                     ; 32F7A
    rts                                                 ; 32F7C
loc_32F7E:
    move.b  $58(a6),d0                                  ; 32F7E colisao
    andi.w  #$c0,d0                                     ; 32F82
    beq.b   loc_32FA2                                   ; 32F86
    move.w  $40(a6),d1                                  ; 32F88 vel_x
    btst.b  #$6,d0                                      ; 32F8C
    bne.b   loc_32F94                                   ; 32F90
    neg.w   d1                                          ; 32F92
loc_32F94:
    tst.w   d1                                          ; 32F94
    bmi.b   loc_32FA2                                   ; 32F96
    cmpi.w  #$41,$66(a6)                                ; 32F98 altura_do_degrau
    bcs.w   loc_3316C                                   ; 32F9E
loc_32FA2:
    moveq   #$0,d1                                      ; 32FA2
    move.w  $2c(a5),d0                                  ; 32FA4
    sub.w   $2c(a6),d0                                  ; 32FA8 x_base
    beq.b   loc_32FD0                                   ; 32FAC
    tst.w   d0                                          ; 32FAE
    bpl.b   loc_32FC2                                   ; 32FB0
    bset.b  #$7,$c(a6)                                  ; 32FB2 direcao(b7)/costas(b4)
    tst.w   $44(a6)                                     ; 32FB8 alvo_vel_x
    bmi.b   loc_32FD0                                   ; 32FBC
    moveq   #$1,d1                                      ; 32FBE
    bra.b   loc_32FD0                                   ; 32FC0
loc_32FC2:
    bclr.b  #$7,$c(a6)                                  ; 32FC2 direcao(b7)/costas(b4)
    tst.w   $44(a6)                                     ; 32FC8 alvo_vel_x
    bpl.b   loc_32FD0                                   ; 32FCC
    moveq   #$1,d1                                      ; 32FCE
loc_32FD0:
    bset.b  #$4,$c(a6)                                  ; 32FD0 direcao(b7)/costas(b4)
    move.w  $30(a5),d0                                  ; 32FD6
    addq.w  #$4,d0                                      ; 32FDA
    sub.w   $30(a6),d0                                  ; 32FDC z_base
    bpl.b   loc_32FE8                                   ; 32FE0
    bclr.b  #$4,$c(a6)                                  ; 32FE2 direcao(b7)/costas(b4)
loc_32FE8:
    btst.b  #$4,$c(a6)                                  ; 32FE8 direcao(b7)/costas(b4)
    beq.b   loc_33004                                   ; 32FEE
    lea.l   script_337B2(pc),a0                         ; 32FF0 script_337B2
    tst.w   $4a(a6)                                     ; 32FF4 alvo_vel_z
    bmi.b   loc_32FFE                                   ; 32FF8
    tst.w   d1                                          ; 32FFA
    beq.b   loc_33016                                   ; 32FFC
loc_32FFE:
    lea.l   script_337FC(pc),a0                         ; 32FFE script_337FC
    bra.b   loc_33016                                   ; 33002
loc_33004:
    lea.l   script_33882(pc),a0                         ; 33004 script_33882
    tst.w   $4a(a6)                                     ; 33008 alvo_vel_z
    bpl.b   loc_33012                                   ; 3300C
    tst.w   d1                                          ; 3300E
    beq.b   loc_33016                                   ; 33010
loc_33012:
    lea.l   script_338CC(pc),a0                         ; 33012 script_338CC
loc_33016:
    cmp.b   $25(a6),d1                                  ; 33016
    beq.b   loc_33024                                   ; 3301A
    neg.b   $23(a6)                                     ; 3301C passo_do_script
    addq.b  #$3,$23(a6)                                 ; 33020 passo_do_script
loc_33024:
    move.b  d1,$25(a6)                                  ; 33024
    move.l  a0,$28(a6)                                  ; 33028 script
    tst.w   $44(a6)                                     ; 3302C alvo_vel_x
    bne.w   loc_33618                                   ; 33030
    tst.w   $4a(a6)                                     ; 33034 alvo_vel_z
    bne.w   loc_33618                                   ; 33038
    addq.b  #$1,$24(a6)                                 ; 3303C duracao_do_passo
    bra.w   loc_33618                                   ; 33040
loc_33044:
    clr.b   $3c(a6)                                     ; 33044
    move.w  #$30,d0                                     ; 33048
    neg.w   d7                                          ; 3304C
    move.w  #$300,$44(a6)                               ; 3304E alvo_vel_x
    lea.l   script_33952(pc),a0                         ; 33054 script_33952
    bra.b   loc_33072                                   ; 33058
loc_3305A:
    bra.w   vermelho_b_estado_40                        ; 3305A
    move.b  #$1,$3c(a6)                                 ; 3305E
    move.w  #$ffa0,d0                                   ; 33064
    move.w  #$400,$44(a6)                               ; 33068 alvo_vel_x
    lea.l   script_3399C(pc),a0                         ; 3306E script_3399C
loc_33072:
    move.l  a0,$28(a6)                                  ; 33072 script
    bclr.b  #$7,$c(a6)                                  ; 33076 direcao(b7)/costas(b4)
    move.w  #$80,$42(a6)                                ; 3307C acel_x
    tst.w   d7                                          ; 33082
    bmi.b   loc_33092                                   ; 33084
    bset.b  #$7,$c(a6)                                  ; 33086 direcao(b7)/costas(b4)
    neg.w   $44(a6)                                     ; 3308C alvo_vel_x
    neg.w   d0                                          ; 33090
loc_33092:
    add.w   $2c(a5),d0                                  ; 33092
    move.w  d0,$3a(a6)                                  ; 33096
    move.b  #$2,$22(a6)                                 ; 3309A estado
    moveq   #$0,d0                                      ; 330A0
    move.w  d0,$46(a6)                                  ; 330A2 vel_z
    move.w  d0,$4a(a6)                                  ; 330A6 alvo_vel_z
    move.b  d0,$23(a6)                                  ; 330AA passo_do_script
    move.b  #$1,$24(a6)                                 ; 330AE duracao_do_passo

vermelho_b_estado_02:
    move.w  $3a(a6),d0                                  ; 330B4
    sub.w   $2c(a6),d0                                  ; 330B8 x_base
    tst.w   $44(a6)                                     ; 330BC alvo_vel_x
    bmi.b   loc_330C8                                   ; 330C0
    tst.w   d0                                          ; 330C2
    bpl.b   loc_330CC                                   ; 330C4
    bra.b   loc_330EC                                   ; 330C6
loc_330C8:
    tst.w   d0                                          ; 330C8
    bpl.b   loc_330EC                                   ; 330CA
loc_330CC:
    move.b  $58(a6),d0                                  ; 330CC colisao
    andi.w  #$c0,d0                                     ; 330D0
    beq.w   loc_33618                                   ; 330D4
    cmpi.w  #$41,$66(a6)                                ; 330D8 altura_do_degrau
    bcs.w   loc_3316C                                   ; 330DE
    move.b  #$1e,$64(a6)                                ; 330E2 espera
    bra.w   loc_32D90                                   ; 330E8
loc_330EC:
    tst.b   $3c(a6)                                     ; 330EC
    bne.b   loc_330F6                                   ; 330F0
    bra.w   loc_32D90                                   ; 330F2
loc_330F6:
    move.b  #$3,$22(a6)                                 ; 330F6 estado
    move.w  #$fd00,$4c(a6)                              ; 330FC vel_y
    clr.b   $23(a6)                                     ; 33102 passo_do_script
    move.b  #$1,$24(a6)                                 ; 33106 duracao_do_passo
    lea.l   script_33AB2(pc),a0                         ; 3310C script_33AB2
    move.l  a0,$28(a6)                                  ; 33110 script
    bclr.b  #$4,$58(a6)                                 ; 33114 colisao
    clr.b   $25(a6)                                     ; 3311A

vermelho_b_estado_03:
    btst.b  #$4,$58(a6)                                 ; 3311E colisao
    bne.b   loc_3314E                                   ; 33124
    tst.b   $25(a6)                                     ; 33126
    bne.b   loc_33146                                   ; 3312A
    move.b  $58(a6),d0                                  ; 3312C colisao
    andi.w  #$c0,d0                                     ; 33130
    bne.b   loc_33146                                   ; 33134
    moveq   #$1,d5                                      ; 33136
    move.l  a5,-(a7)                                    ; 33138
    moveq   #$0,d0                                      ; 3313A
    movea.l (a7)+,a5                                    ; 3313C
    tst.b   d0                                          ; 3313E
    beq.w   loc_33618                                   ; 33140
    bra.b   loc_3314E                                   ; 33144
loc_33146:
    clr.w   $40(a6)                                     ; 33146 vel_x
    clr.w   $44(a6)                                     ; 3314A alvo_vel_x
loc_3314E:
    move.b  #$80,d6                                     ; 3314E
    moveq   #$0,d7                                      ; 33152
    tst.w   $44(a6)                                     ; 33154 alvo_vel_x
    bmi.w   loc_32D90                                   ; 33158
    move.b  #$40,d6                                     ; 3315C
    bra.w   loc_32D90                                   ; 33160
    move.b  #$5,$22(a6)                                 ; 33164 estado
    bra.b   loc_33172                                   ; 3316A
loc_3316C:
    move.b  #$4,$22(a6)                                 ; 3316C estado
loc_33172:
    lea.l   script_33ACC(pc),a0                         ; 33172 script_33ACC
    move.l  a0,$28(a6)                                  ; 33176 script
    move.b  #$7,$24(a6)                                 ; 3317A duracao_do_passo
    moveq   #$0,d0                                      ; 33180
    move.b  d0,$23(a6)                                  ; 33182 passo_do_script
    move.w  d0,$40(a6)                                  ; 33186 vel_x
    move.w  d0,$42(a6)                                  ; 3318A acel_x
    move.w  d0,$44(a6)                                  ; 3318E alvo_vel_x
    move.w  d0,$46(a6)                                  ; 33192 vel_z
    move.w  d0,$4a(a6)                                  ; 33196 alvo_vel_z
    move.w  #$10,$42(a6)                                ; 3319A acel_x
    bclr.b  #$4,$58(a6)                                 ; 331A0 colisao

vermelho_b_estado_04:
    cmpi.b  #$1,$23(a6)                                 ; 331A6 passo_do_script
    bcs.w   loc_33618                                   ; 331AC
    bne.b   loc_331D6                                   ; 331B0
    cmpi.b  #$1,$24(a6)                                 ; 331B2 duracao_do_passo
    bne.w   loc_33618                                   ; 331B8
    move.w  #$fa00,d0                                   ; 331BC
    cmpi.b  #$4,$22(a6)                                 ; 331C0 estado
    beq.b   loc_331CC                                   ; 331C6
    move.w  #$f800,d0                                   ; 331C8
loc_331CC:
    move.w  d0,$4c(a6)                                  ; 331CC vel_y
    bclr.b  #$4,$58(a6)                                 ; 331D0 colisao
loc_331D6:
    btst.b  #$4,$58(a6)                                 ; 331D6 colisao
    bne.b   loc_3320C                                   ; 331DC
    move.b  #$ff,$24(a6)                                ; 331DE duracao_do_passo
    move.b  #$2,$23(a6)                                 ; 331E4 passo_do_script
    tst.b   $4c(a6)                                     ; 331EA vel_y
    bmi.b   loc_331F6                                   ; 331EE
    move.b  #$3,$23(a6)                                 ; 331F0 passo_do_script
loc_331F6:
    move.w  #$ff00,d1                                   ; 331F6
    btst.b  #$7,$c(a6)                                  ; 331FA direcao(b7)/costas(b4)
    bne.b   loc_33204                                   ; 33200
    neg.w   d1                                          ; 33202
loc_33204:
    move.w  d1,$44(a6)                                  ; 33204 alvo_vel_x
    bra.w   loc_33618                                   ; 33208
loc_3320C:
    cmpi.b  #$4,$23(a6)                                 ; 3320C passo_do_script
    beq.b   loc_3323C                                   ; 33212
    move.b  #$4,$22(a6)                                 ; 33214 estado
    lea.l   script_33ACC(pc),a0                         ; 3321A script_33ACC
    move.l  a0,$28(a6)                                  ; 3321E script
    move.b  #$4,$23(a6)                                 ; 33222 passo_do_script
    move.b  #$7,$24(a6)                                 ; 33228 duracao_do_passo
    moveq   #$0,d0                                      ; 3322E
    move.w  d0,$40(a6)                                  ; 33230 vel_x
    move.w  d0,$42(a6)                                  ; 33234 acel_x
    move.w  d0,$44(a6)                                  ; 33238 alvo_vel_x
loc_3323C:
    cmpi.b  #$1,$24(a6)                                 ; 3323C duracao_do_passo
    beq.w   loc_32D28                                   ; 33242
    bra.w   loc_33618                                   ; 33246
loc_3324A:
    move.b  #$18,$22(a6)                                ; 3324A estado
    lea.l   script_33B26(pc),a0                         ; 33250 script_33B26
    move.l  a0,$28(a6)                                  ; 33254 script
    move.b  #$7,$24(a6)                                 ; 33258 duracao_do_passo
    moveq   #$0,d0                                      ; 3325E
    move.b  d0,$23(a6)                                  ; 33260 passo_do_script
    move.w  d0,$40(a6)                                  ; 33264 vel_x
    move.w  d0,$42(a6)                                  ; 33268 acel_x
    move.w  d0,$44(a6)                                  ; 3326C alvo_vel_x
    move.w  d0,$46(a6)                                  ; 33270 vel_z
    move.w  d0,$4a(a6)                                  ; 33274 alvo_vel_z
    move.w  #$10,$42(a6)                                ; 33278 acel_x
    bclr.b  #$4,$58(a6)                                 ; 3327E colisao

vermelho_b_estado_24:
    cmpi.b  #$1,$23(a6)                                 ; 33284 passo_do_script
    bcs.w   loc_33618                                   ; 3328A
    bne.b   loc_332A6                                   ; 3328E
    cmpi.b  #$1,$24(a6)                                 ; 33290 duracao_do_passo
    bne.w   loc_33618                                   ; 33296
    move.w  #$fa00,$4c(a6)                              ; 3329A vel_y
    bclr.b  #$4,$58(a6)                                 ; 332A0 colisao
loc_332A6:
    btst.b  #$4,$58(a6)                                 ; 332A6 colisao
    bne.b   loc_332DC                                   ; 332AC
    move.b  #$ff,$24(a6)                                ; 332AE duracao_do_passo
    move.b  #$2,$23(a6)                                 ; 332B4 passo_do_script
    tst.b   $4c(a6)                                     ; 332BA vel_y
    bmi.b   loc_332C6                                   ; 332BE
    move.b  #$3,$23(a6)                                 ; 332C0 passo_do_script
loc_332C6:
    move.w  #$ff00,d1                                   ; 332C6
    btst.b  #$7,$c(a6)                                  ; 332CA direcao(b7)/costas(b4)
    bne.b   loc_332D4                                   ; 332D0
    neg.w   d1                                          ; 332D2
loc_332D4:
    move.w  d1,$44(a6)                                  ; 332D4 alvo_vel_x
    bra.w   loc_33618                                   ; 332D8
loc_332DC:
    cmpi.b  #$4,$23(a6)                                 ; 332DC passo_do_script
    beq.b   loc_332FE                                   ; 332E2
    move.b  #$4,$23(a6)                                 ; 332E4 passo_do_script
    move.b  #$7,$24(a6)                                 ; 332EA duracao_do_passo
    moveq   #$0,d0                                      ; 332F0
    move.w  d0,$40(a6)                                  ; 332F2 vel_x
    move.w  d0,$42(a6)                                  ; 332F6 acel_x
    move.w  d0,$44(a6)                                  ; 332FA alvo_vel_x
loc_332FE:
    cmpi.b  #$1,$24(a6)                                 ; 332FE duracao_do_passo
    beq.w   loc_33534                                   ; 33304
    bra.w   loc_33618                                   ; 33308

vermelho_b_estado_25:
    move.w  $ec2a.w,d0                                  ; 3330C contador_de_quadros
    andi.w  #$7,d0                                      ; 33310
    cmp.b   $f(a6),d0                                   ; 33314 fase_de_decisao
    beq.b   loc_3331E                                   ; 33318
    moveq   #-$1,d3                                     ; 3331A
    rts                                                 ; 3331C
loc_3331E:
    lea.l   loc_33758(pc),a1                            ; 3331E
    jmp     ia_escolhe_ataque.l                         ; 33322
loc_33328:
    lea.l   tabela_33774(pc),a0                         ; 33328 tabela_33774
    add.w   d3,d3                                       ; 3332C
    add.w   d3,d3                                       ; 3332E
    movea.l (a0,d3.w),a0                                ; 33330
    jmp     (a0)                                        ; 33334

vermelho_b_estado_40:
    move.b  #$f,$22(a6)                                 ; 33336 estado
    lea.l   script_33A38(pc),a0                         ; 3333C script_33A38
    move.l  a0,$28(a6)                                  ; 33340 script
    move.b  #$1,$24(a6)                                 ; 33344 duracao_do_passo
    moveq   #$0,d0                                      ; 3334A
    move.b  d0,$23(a6)                                  ; 3334C passo_do_script
    move.w  d0,$40(a6)                                  ; 33350 vel_x
    move.w  d0,$42(a6)                                  ; 33354 acel_x
    move.w  d0,$44(a6)                                  ; 33358 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 3335C vel_z
    move.w  d0,$48(a6)                                  ; 33360 acel_z
    move.w  d0,$4a(a6)                                  ; 33364 alvo_vel_z

vermelho_b_estado_15:
    tst.b   $23(a6)                                     ; 33368 passo_do_script
    bne.b   loc_3338A                                   ; 3336C
    cmpi.b  #$2,$24(a6)                                 ; 3336E duracao_do_passo
    bcs.w   loc_33618                                   ; 33374
    beq.w   loc_32D28                                   ; 33378
    bsr.w   vermelho_b_estado_25                        ; 3337C
    tst.w   d3                                          ; 33380
    bpl.w   loc_33328                                   ; 33382
    bra.w   loc_33618                                   ; 33386
loc_3338A:
    cmpi.b  #$3,$23(a6)                                 ; 3338A passo_do_script
    bne.w   loc_33618                                   ; 33390
    cmpi.b  #$1,$24(a6)                                 ; 33394 duracao_do_passo
    bne.w   loc_33618                                   ; 3339A
    move.l  a6,-(a7)                                    ; 3339E
    jsr     sub_0C18E.l                                 ; 333A0
    bcc.b   loc_333B4                                   ; 333A6
    subq.w  #$1,$ed5a.w                                 ; 333A8 inimigos_vivos
    movea.l (a7),a5                                     ; 333AC
    jsr     sub_3207C.l                                 ; 333AE
loc_333B4:
    movea.l (a7)+,a6                                    ; 333B4
    bra.w   loc_33618                                   ; 333B6

sub_333BA:
    move.b  #$b,$22(a6)                                 ; 333BA estado
    lea.l   script_33BC2(pc),a0                         ; 333C0 script_33BC2
    clr.b   $79(a6)                                     ; 333C4 golpe_recebido
    move.l  a0,$28(a6)                                  ; 333C8 script
    clr.b   $23(a6)                                     ; 333CC passo_do_script
    move.b  #$1,$24(a6)                                 ; 333D0 duracao_do_passo
    moveq   #$0,d0                                      ; 333D6
    move.b  d0,$7b(a6)                                  ; 333D8 vulnerabilidade
    move.w  d0,$40(a6)                                  ; 333DC vel_x
    move.w  d0,$44(a6)                                  ; 333E0 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 333E4 vel_z
    move.w  d0,$4a(a6)                                  ; 333E8 alvo_vel_z
    bra.b   sub_33404                                   ; 333EC

vermelho_b_estado_11:
    tst.b   $23(a6)                                     ; 333EE passo_do_script
    bne.w   loc_33618                                   ; 333F2
    cmpi.b  #$2,$24(a6)                                 ; 333F6 duracao_do_passo
    bne.w   loc_33618                                   ; 333FC
    bra.w   loc_32D28                                   ; 33400

sub_33404:
    lea.l   $e500.w,a0                                  ; 33404 montarias_livres
    moveq   #$f,d0                                      ; 33408
    move.b  $8(a6),d1                                   ; 3340A numero_do_slot
loc_3340E:
    cmp.b   (a0),d1                                     ; 3340E
    beq.b   loc_3341C                                   ; 33410
    addq.l  #$2,a0                                      ; 33412
    dbra    d0,loc_3340E                                ; 33414
    bra.w   vermelho_b_estado_13                        ; 33418
loc_3341C:
    clr.w   (a0)                                        ; 3341C
    rts                                                 ; 3341E

sub_33420:
    moveq   #-$6b,d0                                    ; 33420
    move.b  #$6,$22(a6)                                 ; 33422 estado
    lea.l   script_33B6E(pc),a0                         ; 33428 script_33B6E
    move.b  #$ff,$7b(a6)                                ; 3342C vulnerabilidade
    clr.b   $79(a6)                                     ; 33432 golpe_recebido
    move.l  a0,$28(a6)                                  ; 33436 script
    jsr     toca_som.l                                  ; 3343A Poe o comando D0 na fila $EC40.
    clr.b   $23(a6)                                     ; 33440 passo_do_script
    move.b  #$1,$24(a6)                                 ; 33444 duracao_do_passo
    moveq   #$0,d0                                      ; 3344A
    move.w  d0,$40(a6)                                  ; 3344C vel_x
    move.w  d0,$44(a6)                                  ; 33450 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 33454 vel_z
    move.w  d0,$4a(a6)                                  ; 33458 alvo_vel_z
    rts                                                 ; 3345C

vermelho_b_estado_26:
    bsr.b   sub_33420                                   ; 3345E
    move.l  a6,-(a7)                                    ; 33460
    jsr     sub_0C18E.l                                 ; 33462
    bcc.b   loc_334B0                                   ; 33468
    movea.l (a7),a5                                     ; 3346A
    move.w  $10(a5),$2c(a6)                             ; 3346C x_base
    move.w  $14(a5),$30(a6)                             ; 33472 z_base
    move.w  $18(a5),$34(a6)                             ; 33478 y_base
    move.b  $c(a5),$c(a6)                               ; 3347E direcao(b7)/costas(b4)
    move.b  $f0(a5),$70(a6)                             ; 33484 energia
    move.b  $7a(a5),$7a(a6)                             ; 3348A
    move.b  $5b(a5),$5b(a6)                             ; 33490
    move.b  $bf(a5),d0                                  ; 33496
    move.b  d0,$3f(a6)                                  ; 3349A variante
    andi.w  #$f,d0                                      ; 3349E
    add.w   d0,d0                                       ; 334A2
    add.w   d0,d0                                       ; 334A4
    lea.l   tabela_33688(pc),a0                         ; 334A6 tabela_33688
    movea.l (a0,d0.w),a0                                ; 334AA
    jsr     (a0)                                        ; 334AE
loc_334B0:
    movea.l (a7)+,a6                                    ; 334B0
    rts                                                 ; 334B2

vermelho_b_estado_06:
    tst.b   $23(a6)                                     ; 334B4 passo_do_script
    bne.w   loc_33618                                   ; 334B8
    cmpi.b  #$2,$24(a6)                                 ; 334BC duracao_do_passo
    bne.w   loc_33618                                   ; 334C2

vermelho_b_estado_32:
    cmpi.w  #$654,$26(a6)                               ; 334C6 temporizador
    bcs.b   loc_334D4                                   ; 334CC
    move.w  #$654,$26(a6)                               ; 334CE temporizador
loc_334D4:
    bset.b  #$2,$80(a6)                                 ; 334D4 objeto_acoplado
    move.b  #$c,$22(a6)                                 ; 334DA estado
    lea.l   script_33BFC(pc),a0                         ; 334E0 script_33BFC
    move.l  a0,$28(a6)                                  ; 334E4 script
    clr.b   $23(a6)                                     ; 334E8 passo_do_script
    move.b  #$1,$24(a6)                                 ; 334EC duracao_do_passo
    subq.w  #$1,$ed5a.w                                 ; 334F2 inimigos_vivos
    lea.l   $e500.w,a0                                  ; 334F6 montarias_livres
    moveq   #$f,d0                                      ; 334FA
loc_334FC:
    tst.b   (a0)                                        ; 334FC
    beq.b   loc_3350A                                   ; 334FE
    addq.l  #$2,a0                                      ; 33500
    dbra    d0,loc_334FC                                ; 33502
    bra.w   vermelho_b_estado_12                        ; 33506
loc_3350A:
    move.b  $8(a6),(a0)+                                ; 3350A numero_do_slot
    clr.b   (a0)                                        ; 3350E

vermelho_b_estado_12:
    cmpi.b  #$3,$65(a6)                                 ; 33510
    bcc.b   loc_33530                                   ; 33516
    cmpi.w  #$708,$26(a6)                               ; 33518 temporizador
    bcc.b   loc_33530                                   ; 3351E
    moveq   #$3,d7                                      ; 33520
    jsr     sub_0C9BC.l                                 ; 33522
    bcs.w   sub_33404                                   ; 33528
    bra.w   loc_33618                                   ; 3352C
loc_33530:
    bsr.w   sub_33404                                   ; 33530
loc_33534:
    move.b  #$d,$22(a6)                                 ; 33534 estado
    clr.b   $23(a6)                                     ; 3353A passo_do_script
    move.b  #$1,$24(a6)                                 ; 3353E duracao_do_passo
    move.w  #$80,$42(a6)                                ; 33544 acel_x
    move.w  #$80,$48(a6)                                ; 3354A acel_z

vermelho_b_estado_13:
    jsr     sub_0C0DA.l                                 ; 33550
    moveq   #$8,d0                                      ; 33556
    sub.w   $14(a6),d6                                  ; 33558 z
    bcc.b   loc_33562                                   ; 3355C
    neg.w   d6                                          ; 3355E
    moveq   #$4,d0                                      ; 33560
loc_33562:
    cmpi.w  #$8,d6                                      ; 33562
    bcc.b   loc_3356A                                   ; 33566
    moveq   #$0,d0                                      ; 33568
loc_3356A:
    bset.b  #$1,d0                                      ; 3356A
    move.w  $ed32.w,d6                                  ; 3356E camera_x
    cmpi.w  #$1200,d6                                   ; 33572
    bcs.b   loc_33588                                   ; 33576
    cmpi.w  #$12c0,d6                                   ; 33578
    bcc.b   loc_33590                                   ; 3357C
    addi.w  #$a0,d6                                     ; 3357E
    sub.w   $10(a6),d6                                  ; 33582 x
    bcc.b   loc_33590                                   ; 33586
loc_33588:
    bset.b  #$0,d0                                      ; 33588
    bclr.b  #$1,d0                                      ; 3358C
loc_33590:
    move.w  d0,d6                                       ; 33590
    lea.l   loc_33694(pc),a0                            ; 33592
    andi.w  #$f,d6                                      ; 33596
    add.w   d6,d6                                       ; 3359A
    add.w   d6,d6                                       ; 3359C
    adda.w  d6,a0                                       ; 3359E
    move.w  (a0)+,d1                                    ; 335A0
    add.w   d1,d1                                       ; 335A2
    add.w   d1,d1                                       ; 335A4
    move.w  d1,$44(a6)                                  ; 335A6 alvo_vel_x
    move.w  (a0)+,d1                                    ; 335AA
    add.w   d1,d1                                       ; 335AC
    add.w   d1,d1                                       ; 335AE
    move.w  d1,$4a(a6)                                  ; 335B0 alvo_vel_z
    lea.l   script_33916(pc),a0                         ; 335B4 script_33916
    btst.b  #$2,d0                                      ; 335B8
    bne.b   loc_335CC                                   ; 335BC
    lea.l   script_33846(pc),a0                         ; 335BE script_33846
    btst.b  #$3,d0                                      ; 335C2
    bne.b   loc_335CC                                   ; 335C6
    lea.l   script_339E6(pc),a0                         ; 335C8 script_339E6
loc_335CC:
    move.l  a0,$28(a6)                                  ; 335CC script
    bset.b  #$7,$c(a6)                                  ; 335D0 direcao(b7)/costas(b4)
    btst.b  #$1,d0                                      ; 335D6
    bne.b   loc_335E2                                   ; 335DA
    bclr.b  #$7,$c(a6)                                  ; 335DC direcao(b7)/costas(b4)
loc_335E2:
    move.b  $58(a6),d0                                  ; 335E2 colisao
    andi.b  #$c0,d0                                     ; 335E6
    beq.w   loc_33618                                   ; 335EA
    cmpi.w  #$41,$66(a6)                                ; 335EE altura_do_degrau
    bcs.w   loc_3324A                                   ; 335F4
    bra.w   loc_33618                                   ; 335F8

sub_335FC:
    move.b  #$e,$22(a6)                                 ; 335FC estado
    rts                                                 ; 33602

vermelho_b_estado_14:
    clr.b   $7b(a6)                                     ; 33604 vulnerabilidade
    clr.w   $0.w(a6)                                    ; 33608 flags
    jsr     libera_paleta.l                             ; 3360C Libera a linha de paleta do objeto.
    jmp     oculta_sprite.l                             ; 33612
loc_33618:
    jsr     acelera_x.l                                 ; 33618 Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z.l                                 ; 3361E Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade.l                                 ; 33624 Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao.l                           ; 3362A Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     colisao_cenario.l                           ; 33630 Compara com o mapa de alturas.
    jsr     ia_distancias.l                             ; 33636 Distancia ao quadrado ate cada jogador e escolha do alvo.
    jsr     script_com_caixa_salvando.l                 ; 3363C Salva a posicao base e cai em $BD66.
    jsr     sub_0ADB2.l                                 ; 33642
    tst.b   d0                                          ; 33648
    beq.b   loc_3365A                                   ; 3364A
    cmpi.b  #$3,$22(a6)                                 ; 3364C estado
    bne.b   loc_3365A                                   ; 33652
    move.b  #$1,$25(a6)                                 ; 33654
loc_3365A:
    jmp     desenha_base_centro.l                       ; 3365A
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 33660
    dc.w    $4E71,$4E71,$4E71,$4E71                     ; 33670
loc_33678:
    dc.w    $2900,$1900,$2100,$1100,$0D00,$1D00,$1500,$2500; 33678
tabela_33688:
    dc.l    sub_2181C
    dc.l    sub_21838
    dc.l    sub_229B2
loc_33694:
    dc.w    $0000,$0000,$0180,$0000,$FE80,$0000,$0000,$0000; 33694
    dc.w    $0000,$FE80,$0110,$FEF0,$FEF0,$FEF0,$0000,$0000; 336A4
    dc.w    $0000,$0180,$0110,$0110,$FEF0,$0110,$0000,$0000; 336B4
    dc.w    $0000,$0000,$0000,$0000,$0000,$0000,$0000,$0000; 336C4
tabela_de_estados_vermelho_b:
    dc.l    vermelho_b_estado_00
    dc.l    vermelho_b_estado_01
    dc.l    vermelho_b_estado_02
    dc.l    vermelho_b_estado_03
    dc.l    vermelho_b_estado_04
    dc.l    vermelho_b_estado_04
    dc.l    vermelho_b_estado_06
    dc.l    vermelho_b_estado_06
    dc.l    vermelho_b_estado_06
    dc.l    vermelho_b_estado_06
    dc.l    vermelho_b_estado_06
    dc.l    vermelho_b_estado_11
    dc.l    vermelho_b_estado_12
    dc.l    vermelho_b_estado_13
    dc.l    vermelho_b_estado_14
    dc.l    vermelho_b_estado_15
    dc.l    vermelho_b_estado_15
    dc.l    vermelho_b_estado_15
    dc.l    vermelho_b_estado_15
    dc.l    vermelho_b_estado_15
    dc.l    vermelho_b_estado_15
    dc.l    vermelho_b_estado_15
    dc.l    vermelho_b_estado_15
    dc.l    vermelho_b_estado_15
    dc.l    vermelho_b_estado_24
    dc.l    vermelho_b_estado_25
tabela_3373C:
    dc.l    vermelho_b_estado_26
    dc.l    vermelho_b_estado_26
    dc.l    vermelho_b_estado_26
    dc.l    vermelho_b_estado_26
    dc.l    vermelho_b_estado_26
    dc.l    vermelho_b_estado_26
    dc.l    vermelho_b_estado_32
loc_33758:
    dc.w    $0003,$3A22,$0003,$3A22,$0003,$3A22,$0003,$3A22; 33758
    dc.w    $0003,$3A22,$0003,$3A22,$0003,$3A22         ; 33768
tabela_33774:
    dc.l    vermelho_b_estado_40
    dc.l    vermelho_b_estado_40
    dc.l    vermelho_b_estado_40
    dc.l    vermelho_b_estado_40
    dc.l    vermelho_b_estado_40
    dc.l    vermelho_b_estado_40
    dc.l    vermelho_b_estado_40
    dc.w    $0000,$00FF,$0000,$0000                     ; 33790
script_33798:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $1E,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71     ; dur 30 dx -6 dy 0 quadro 625
    dc.w    $82E9,$06ED,$0000,$00FF,$0000,$0000         ; 337A6
script_337B2:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $06,$01,$00,$0A,$00,$0B,$EA,$02,$B9,$F5,$02,$65     ; dur 6 dx 10 dy 11 quadro 613
    dc.b    $06,$01,$00,$09,$00,$0C,$EB,$03,$B8,$F4,$02,$66     ; dur 6 dx 9 dy 12 quadro 614
    dc.b    $06,$01,$00,$06,$00,$02,$EE,$06,$C2,$FE,$02,$67     ; dur 6 dx 6 dy 2 quadro 615
    dc.b    $06,$01,$00,$07,$00,$03,$ED,$05,$C1,$FD,$02,$68     ; dur 6 dx 7 dy 3 quadro 616
    dc.w    $82E7,$F9EA,$82E7,$FBE9,$82E7,$FDF2,$82E7,$FDF2; 337E4
    dc.w    $0000,$00FF,$0000,$0000                     ; 337F4
script_337FC:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $06,$01,$00,$07,$00,$03,$ED,$05,$C1,$FD,$02,$68     ; dur 6 dx 7 dy 3 quadro 616
    dc.b    $06,$01,$00,$06,$00,$02,$EE,$06,$C2,$FE,$02,$67     ; dur 6 dx 6 dy 2 quadro 615
    dc.b    $06,$01,$00,$09,$00,$0C,$EB,$03,$B8,$F4,$02,$66     ; dur 6 dx 9 dy 12 quadro 614
    dc.b    $06,$01,$00,$0A,$00,$0B,$EA,$02,$B9,$F5,$02,$65     ; dur 6 dx 10 dy 11 quadro 613
    dc.w    $82E7,$FDF2,$82E7,$FDF2,$82E7,$FBE9,$82E7,$F9EA; 3382E
    dc.w    $0000,$00FF,$0000,$0000                     ; 3383E
script_33846:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $04,$01,$00,$0A,$00,$0B,$EA,$02,$B9,$F5,$02,$65     ; dur 4 dx 10 dy 11 quadro 613
    dc.b    $04,$01,$00,$09,$00,$0C,$EB,$03,$B8,$F4,$02,$66     ; dur 4 dx 9 dy 12 quadro 614
    dc.b    $04,$01,$00,$06,$00,$02,$EE,$06,$C2,$FE,$02,$67     ; dur 4 dx 6 dy 2 quadro 615
    dc.b    $04,$01,$00,$07,$00,$03,$ED,$05,$C1,$FD,$02,$68     ; dur 4 dx 7 dy 3 quadro 616
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 33878
script_33882:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $06,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$69     ; dur 6 dx -5 dy 0 quadro 617
    dc.b    $06,$01,$FF,$FA,$00,$05,$FA,$12,$BF,$FB,$02,$6A     ; dur 6 dx -6 dy 5 quadro 618
    dc.b    $06,$01,$00,$04,$00,$03,$F0,$08,$C1,$FD,$02,$6B     ; dur 6 dx 4 dy 3 quadro 619
    dc.b    $06,$01,$FF,$FC,$00,$03,$F8,$10,$C1,$FD,$02,$6C     ; dur 6 dx -4 dy 3 quadro 620
    dc.w    $82E8,$07F2,$82E8,$08EE,$82E8,$FEEF,$82E8,$06F0; 338B4
    dc.w    $0000,$00FF,$0000,$0000                     ; 338C4
script_338CC:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $06,$01,$FF,$FC,$00,$03,$F8,$10,$C1,$FD,$02,$6C     ; dur 6 dx -4 dy 3 quadro 620
    dc.b    $06,$01,$00,$04,$00,$03,$F0,$08,$C1,$FD,$02,$6B     ; dur 6 dx 4 dy 3 quadro 619
    dc.b    $06,$01,$FF,$FA,$00,$05,$FA,$12,$BF,$FB,$02,$6A     ; dur 6 dx -6 dy 5 quadro 618
    dc.b    $06,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$69     ; dur 6 dx -5 dy 0 quadro 617
    dc.w    $82E8,$06F0,$82E8,$FEEF,$82E8,$08EE,$82E8,$07F2; 338FE
    dc.w    $0000,$00FF,$0000,$0000                     ; 3390E
script_33916:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $04,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$69     ; dur 4 dx -5 dy 0 quadro 617
    dc.b    $04,$01,$FF,$FA,$00,$05,$FA,$12,$BF,$FB,$02,$6A     ; dur 4 dx -6 dy 5 quadro 618
    dc.b    $04,$01,$00,$04,$00,$03,$F0,$08,$C1,$FD,$02,$6B     ; dur 4 dx 4 dy 3 quadro 619
    dc.b    $04,$01,$FF,$FC,$00,$03,$F8,$10,$C1,$FD,$02,$6C     ; dur 4 dx -4 dy 3 quadro 620
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 33948
script_33952:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $06,$01,$00,$02,$00,$00,$F2,$0A,$C4,$00,$02,$6D     ; dur 6 dx 2 dy 0 quadro 621
    dc.b    $06,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$6E     ; dur 6 dx -5 dy 0 quadro 622
    dc.b    $06,$01,$FF,$FE,$FF,$FE,$F6,$0E,$C6,$02,$02,$6F     ; dur 6 dx -2 dy -2 quadro 623
    dc.b    $06,$01,$FF,$FB,$FF,$FE,$F9,$11,$C6,$02,$02,$70     ; dur 6 dx -5 dy -2 quadro 624
    dc.w    $82E9,$FEED,$82E9,$05EB,$82E9,$02EF,$82E9,$05ED; 33984
    dc.w    $0000,$00FF,$0000,$0000                     ; 33994
script_3399C:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $04,$01,$00,$02,$00,$00,$F2,$0A,$C4,$00,$02,$6D     ; dur 4 dx 2 dy 0 quadro 621
    dc.b    $04,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$6E     ; dur 4 dx -5 dy 0 quadro 622
    dc.b    $04,$01,$FF,$FE,$FF,$FE,$F6,$0E,$C6,$02,$02,$6F     ; dur 4 dx -2 dy -2 quadro 623
    dc.b    $04,$01,$FF,$FB,$FF,$FE,$F9,$11,$C6,$02,$02,$70     ; dur 4 dx -5 dy -2 quadro 624
    dc.w    $82E9,$FEED,$82E9,$05EB,$82E9,$02EF,$82E9,$05ED; 339CE
    dc.w    $0000,$00FF,$0000,$0000                     ; 339DE
script_339E6:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $04,$01,$00,$02,$00,$00,$F2,$0A,$C4,$00,$02,$6D     ; dur 4 dx 2 dy 0 quadro 621
    dc.b    $04,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$6E     ; dur 4 dx -5 dy 0 quadro 622
    dc.b    $04,$01,$FF,$FE,$FF,$FE,$F6,$0E,$C6,$02,$02,$6F     ; dur 4 dx -2 dy -2 quadro 623
    dc.b    $04,$01,$FF,$FB,$FF,$FE,$F9,$11,$C6,$02,$02,$70     ; dur 4 dx -5 dy -2 quadro 624
    dc.w    $FFFF,$0504,$0000,$3C78,$D8E2               ; 33A18

vermelho_b_estado_33:
    move.b  d1,d7                                       ; 33A22
    dc.w    $FFFA,$0000,$FA12,$C400,$0271,$FFFF,$0000,$00FF; 33A24
    dc.w    $0000,$0000                                 ; 33A34
script_33A38:
* script de 12 bytes por passo, 7 passos
    dc.w    7
    dc.b    $1E,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71     ; dur 30 dx -6 dy 0 quadro 625
    dc.b    $04,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71     ; dur 4 dx -6 dy 0 quadro 625
    dc.b    $08,$01,$00,$00,$00,$00,$F4,$0C,$C4,$00,$02,$72     ; dur 8 dx 0 dy 0 quadro 626
    dc.b    $12,$01,$00,$04,$00,$00,$F0,$08,$C4,$00,$02,$73     ; dur 18 dx 4 dy 0 quadro 627
    dc.b    $08,$01,$00,$08,$00,$00,$EC,$04,$C4,$00,$02,$74     ; dur 8 dx 8 dy 0 quadro 628
    dc.b    $1E,$01,$00,$04,$00,$00,$F0,$08,$C4,$00,$02,$73     ; dur 30 dx 4 dy 0 quadro 627
    dc.b    $04,$01,$00,$00,$00,$00,$F4,$0C,$C4,$00,$02,$72     ; dur 4 dx 0 dy 0 quadro 626
    dc.w    $82E9,$06ED,$82E9,$06ED,$82E9,$00EE,$82E9,$FCEF; 33A8E
    dc.w    $82E9,$F7EF,$82E9,$FCEF,$82E9,$00EE,$0504,$0000; 33A9E
    dc.w    $0034,$D0F0                                 ; 33AAE
script_33AB2:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $FF,$01,$00,$00,$FF,$FC,$F4,$0C,$C8,$04,$02,$7C     ; dur 255 dx 0 dy -4 quadro 636
    dc.w    $82EA,$FDF8,$0000,$00FF,$0000,$0000         ; 33AC0
script_33ACC:
* script de 12 bytes por passo, 5 passos
    dc.w    5
    dc.b    $04,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A     ; dur 4 dx 13 dy 0 quadro 634
    dc.b    $02,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A     ; dur 2 dx 13 dy 0 quadro 634
    dc.b    $3C,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A     ; dur 60 dx 13 dy 0 quadro 634
    dc.b    $3C,$01,$00,$02,$00,$00,$F2,$0A,$C4,$00,$02,$7B     ; dur 60 dx 2 dy 0 quadro 635
    dc.b    $02,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A     ; dur 2 dx 13 dy 0 quadro 634
    dc.w    $82EA,$F0EA,$82EA,$F0EA,$82EA,$F0EA,$82EA,$FBE7; 33B0A
    dc.w    $82EA,$F0EA,$0000,$00FF,$0000,$0000         ; 33B1A
script_33B26:
* script de 12 bytes por passo, 5 passos
    dc.w    5
    dc.b    $04,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A     ; dur 4 dx 13 dy 0 quadro 634
    dc.b    $02,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A     ; dur 2 dx 13 dy 0 quadro 634
    dc.b    $3C,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A     ; dur 60 dx 13 dy 0 quadro 634
    dc.b    $3C,$01,$00,$02,$00,$00,$F2,$0A,$C4,$00,$02,$7B     ; dur 60 dx 2 dy 0 quadro 635
    dc.b    $02,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A     ; dur 2 dx 13 dy 0 quadro 634
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 33B64
script_33B6E:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $1E,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71     ; dur 30 dx -6 dy 0 quadro 625
    dc.b    $04,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71     ; dur 4 dx -6 dy 0 quadro 625
    dc.b    $04,$01,$FF,$FC,$00,$00,$F8,$10,$C4,$00,$02,$78     ; dur 4 dx -4 dy 0 quadro 632
    dc.b    $04,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$79     ; dur 4 dx -6 dy 0 quadro 633
    dc.b    $08,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$79     ; dur 8 dx -6 dy 0 quadro 633
    dc.b    $0C,$01,$FF,$FC,$00,$00,$F8,$10,$C4,$00,$02,$78     ; dur 12 dx -4 dy 0 quadro 632
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 33BB8
script_33BC2:
* script de 12 bytes por passo, 3 passos
    dc.w    3
    dc.b    $0A,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71     ; dur 10 dx -6 dy 0 quadro 625
    dc.b    $08,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D     ; dur 8 dx 5 dy 0 quadro 637
    dc.b    $08,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D     ; dur 8 dx 5 dy 0 quadro 637
    dc.w    $82E9,$06ED,$82EB,$F900,$82EC,$FD00,$0000,$00FF; 33BE8
    dc.w    $0000,$0000                                 ; 33BF8
script_33BFC:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $08,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D     ; dur 8 dx 5 dy 0 quadro 637
    dc.w    $FFFF,$4E71,$4E71,$7079,$1D7C,$0008,$00F0   ; 33C0A
    bsr.b   sub_33C6A                                   ; 33C18
    move.b  #$20,$bf(a6)                                ; 33C1A acoplado.variante
    rts                                                 ; 33C20
    moveq   #$78,d0                                     ; 33C22
    move.b  #$10,$f0(a6)                                ; 33C24 acoplado.energia
    bsr.b   sub_33C6A                                   ; 33C2A
    move.b  #$21,$bf(a6)                                ; 33C2C acoplado.variante
    rts                                                 ; 33C32
    moveq   #$77,d0                                     ; 33C34
    move.b  #$10,$f0(a6)                                ; 33C36 acoplado.energia
    bsr.b   sub_33C6A                                   ; 33C3C
    move.b  #$22,$bf(a6)                                ; 33C3E acoplado.variante
    rts                                                 ; 33C44
    moveq   #$7b,d0                                     ; 33C46
    move.b  #$10,$f0(a6)                                ; 33C48 acoplado.energia
    bsr.b   sub_33C6A                                   ; 33C4E
    move.b  #$22,$bf(a6)                                ; 33C50 acoplado.variante
    rts                                                 ; 33C56
    moveq   #$0,d0                                      ; 33C58
    move.b  #$18,$f0(a6)                                ; 33C5A acoplado.energia
    bsr.b   sub_33C6A                                   ; 33C60
    move.b  #$22,$bf(a6)                                ; 33C62 acoplado.variante
    rts                                                 ; 33C68

sub_33C6A:
    move.w  d0,-(a7)                                    ; 33C6A
    lea.l   dragao_vermelho_c(pc),a0                    ; 33C6C dragao_vermelho_c
    move.l  a0,$2(a6)                                   ; 33C70 manipulador
    lea.l   script_34818(pc),a0                         ; 33C74 script_34818
    move.l  a0,$28(a6)                                  ; 33C78 script
    move.w  #$f40c,$52(a6)                              ; 33C7C
    move.b  #$44,$b(a6)                                 ; 33C82 paleta
    move.b  #$1,$24(a6)                                 ; 33C88 duracao_do_passo
    move.b  #$20,$70(a6)                                ; 33C8E energia
    move.b  #$10,$73(a6)                                ; 33C94 golpes_que_da
    move.b  #$30,$72(a6)                                ; 33C9A golpes_que_recebe
    jsr     aloca_paleta.l                              ; 33CA0 Procura ou carrega a paleta +$0B numa das linhas do hardware.
    jsr     sub_0C174.l                                 ; 33CA6
    move.w  (a7)+,d0                                    ; 33CAC
    jmp     monta_cavaleiro.l                           ; 33CAE

* Manipulador de objeto.
dragao_vermelho_c:
    tst.b   $ec9f.w                                     ; 33CB4 magia_em_curso
    beq.b   loc_33CC0                                   ; 33CB8
    jmp     sub_0A8A0.l                                 ; 33CBA
loc_33CC0:
    tst.b   $64(a6)                                     ; 33CC0 espera
    beq.b   loc_33CE2                                   ; 33CC4
    subq.b  #$1,$64(a6)                                 ; 33CC6 espera
    move.b  $58(a6),d0                                  ; 33CCA colisao
    andi.b  #$c0,d0                                     ; 33CCE
    bne.b   loc_33CE2                                   ; 33CD2
    cmpi.b  #$8,$64(a6)                                 ; 33CD4 espera
    bcs.b   loc_33CE2                                   ; 33CDA
    move.b  #$7,$64(a6)                                 ; 33CDC espera
loc_33CE2:
    bclr.b  #$2,$0.w(a6)                                ; 33CE2 flags
    beq.b   loc_33CFE                                   ; 33CE8
    jmp     sub_0CBDE.l                                 ; 33CEA
    bsr.w   sub_34432                                   ; 33CF0
    move.b  $8b(a6),d0                                  ; 33CF4 acoplado.paleta
    jsr     monta_cavaleiro.l                           ; 33CF8 Mostra o cavaleiro sobre a montaria.
loc_33CFE:
    jsr     restaura_posicao.l                          ; 33CFE Volta a posicao base antes do deslocamento do script.
    jsr     ia_sorteia_temperamento.l                   ; 33D04 A cada 128 quadros troca +$3D.
    addq.w  #$1,$26(a6)                                 ; 33D0A temporizador
    bclr.b  #$7,$d(a6)                                  ; 33D0E
    tst.b   $79(a6)                                     ; 33D14 golpe_recebido
    beq.b   loc_33D40                                   ; 33D18
    tst.b   $7b(a6)                                     ; 33D1A vulnerabilidade
    bpl.b   loc_33D2A                                   ; 33D1E
    clr.b   $79(a6)                                     ; 33D20 golpe_recebido
    clr.b   $7a(a6)                                     ; 33D24
    bra.b   loc_33D40                                   ; 33D28
loc_33D2A:
    lea.l   tabela_347BC(pc),a0                         ; 33D2A tabela_347BC
    moveq   #$0,d0                                      ; 33D2E
    move.b  $79(a6),d0                                  ; 33D30 golpe_recebido
    subq.w  #$1,d0                                      ; 33D34
    add.w   d0,d0                                       ; 33D36
    add.w   d0,d0                                       ; 33D38
    movea.l (a0,d0.w),a0                                ; 33D3A
    jsr     (a0)                                        ; 33D3E
loc_33D40:
    btst.b  #$3,$0.w(a6)                                ; 33D40 flags
    bne.b   loc_33D84                                   ; 33D46
    cmpi.b  #$c,$22(a6)                                 ; 33D48 estado
    bne.b   loc_33D54                                   ; 33D4E
    addq.w  #$8,$26(a6)                                 ; 33D50 temporizador
loc_33D54:
    cmpi.b  #$d,$22(a6)                                 ; 33D54 estado
    beq.b   loc_33D80                                   ; 33D5A
    cmpi.b  #$e,$22(a6)                                 ; 33D5C estado
    beq.b   loc_33D84                                   ; 33D62
    cmpi.w  #$1500,$54(a6)                              ; 33D64 altura_do_chao
    bcs.b   loc_33D84                                   ; 33D6A
    cmpi.w  #$1400,$18(a6)                              ; 33D6C y
    bcs.b   loc_33D84                                   ; 33D72
    subq.w  #$1,$ed5a.w                                 ; 33D74 inimigos_vivos
    moveq   #$2,d1                                      ; 33D78
    jsr     ia_perde_registro.l                         ; 33D7A Libera o registro e conta a derrota.
loc_33D80:
    bsr.w   sub_34674                                   ; 33D80
loc_33D84:
    moveq   #$0,d6                                      ; 33D84
    moveq   #$0,d7                                      ; 33D86
    movea.w $38(a6),a4                                  ; 33D88 registro_de_ia
    lea.l   tabela_de_estados_vermelho_c(pc),a0         ; 33D8C tabela_de_estados_vermelho_c
    moveq   #$0,d0                                      ; 33D90
    move.b  $22(a6),d0                                  ; 33D92 estado
    add.w   d0,d0                                       ; 33D96
    add.w   d0,d0                                       ; 33D98
    movea.l (a0,d0.w),a0                                ; 33D9A
    jmp     (a0)                                        ; 33D9E
loc_33DA0:
    move.b  #$0,$22(a6)                                 ; 33DA0 estado
    lea.l   script_34818(pc),a0                         ; 33DA6 script_34818
    move.l  a0,$28(a6)                                  ; 33DAA script
    clr.b   $23(a6)                                     ; 33DAE passo_do_script
    move.b  #$1,$24(a6)                                 ; 33DB2 duracao_do_passo
    moveq   #$0,d0                                      ; 33DB8
    move.w  d0,$40(a6)                                  ; 33DBA vel_x
    move.w  d0,$44(a6)                                  ; 33DBE alvo_vel_x
    move.w  d0,$46(a6)                                  ; 33DC2 vel_z
    move.w  d0,$4a(a6)                                  ; 33DC6 alvo_vel_z

vermelho_c_estado_00:
    tst.w   $74(a6)                                     ; 33DCA parametro_de_aparicao
    beq.b   loc_33DF6                                   ; 33DCE
    cmpi.w  #$1000,$74(a6)                              ; 33DD0 parametro_de_aparicao
    bcs.b   loc_33DEA                                   ; 33DD6
    move.w  $74(a6),d0                                  ; 33DD8 parametro_de_aparicao
    andi.w  #$f,d0                                      ; 33DDC
    cmp.w   $ed5a.w,d0                                  ; 33DE0 inimigos_vivos
    bcc.b   loc_33DF2                                   ; 33DE4
    bra.w   loc_34690                                   ; 33DE6
loc_33DEA:
    subq.w  #$1,$74(a6)                                 ; 33DEA parametro_de_aparicao
    bra.w   loc_34690                                   ; 33DEE
loc_33DF2:
    clr.w   $74(a6)                                     ; 33DF2 parametro_de_aparicao
loc_33DF6:
    bsr.w   vermelho_c_estado_25                        ; 33DF6
    tst.w   d3                                          ; 33DFA
    bpl.w   loc_343A0                                   ; 33DFC
    tst.b   $1(a4)                                      ; 33E00
    beq.w   loc_34690                                   ; 33E04
loc_33E08:
    move.b  #$1,$22(a6)                                 ; 33E08 estado
    clr.b   $23(a6)                                     ; 33E0E passo_do_script
    move.b  #$1,$24(a6)                                 ; 33E12 duracao_do_passo
    moveq   #$20,d0                                     ; 33E18
    move.w  d0,$42(a6)                                  ; 33E1A acel_x
    move.w  d0,$48(a6)                                  ; 33E1E acel_z

vermelho_c_estado_01:
    bsr.w   vermelho_c_estado_25                        ; 33E22
    tst.w   d3                                          ; 33E26
    bpl.w   loc_343A0                                   ; 33E28
    cmpi.b  #$1,$24(a6)                                 ; 33E2C duracao_do_passo
    bne.w   loc_34690                                   ; 33E32
    tst.b   $1(a4)                                      ; 33E36
    beq.w   loc_33DA0                                   ; 33E3A
    move.b  $8(a6),d0                                   ; 33E3E numero_do_slot
    lea.l   $c000.w,a5                                  ; 33E42 objetos
    move.w  #$ffc0,d7                                   ; 33E46
    cmp.b   $ed5c.w,d0                                  ; 33E4A vaga_p1_esquerda
    beq.w   loc_33F02                                   ; 33E4E
    move.w  #$40,d7                                     ; 33E52
    cmp.b   $ed5d.w,d0                                  ; 33E56 vaga_p1_direita
    beq.w   loc_33F02                                   ; 33E5A
    lea.l   $c200.w,a5                                  ; 33E5E objeto_jogador2
    move.w  #$ffc0,d7                                   ; 33E62
    cmp.b   $ed5e.w,d0                                  ; 33E66 vaga_p2_esquerda
    beq.w   loc_33F02                                   ; 33E6A
    move.w  #$40,d7                                     ; 33E6E
    cmp.b   $ed5f.w,d0                                  ; 33E72 vaga_p2_direita
    beq.w   loc_33F02                                   ; 33E76
    moveq   #$0,d7                                      ; 33E7A
    move.w  #$2,d0                                      ; 33E7C
    move.w  #$6,d3                                      ; 33E80
    lea.l   $ed5c.w,a0                                  ; 33E84 vaga_p1_esquerda
    lea.l   $c200.w,a3                                  ; 33E88 objeto_jogador2
    lea.l   $c000.w,a5                                  ; 33E8C objetos
    cmpi.b  #$2,$1(a4)                                  ; 33E90
    beq.b   loc_33EAC                                   ; 33E96
    move.w  #$6,d0                                      ; 33E98
    move.w  #$2,d3                                      ; 33E9C
    lea.l   $ed5e.w,a0                                  ; 33EA0 vaga_p2_esquerda
    lea.l   $c000.w,a3                                  ; 33EA4 objetos
    lea.l   $c200.w,a5                                  ; 33EA8 objeto_jogador2
loc_33EAC:
    tst.w   (a4,d0.w)                                   ; 33EAC
    bmi.b   loc_33EBA                                   ; 33EB0
    tst.b   (a0)+                                       ; 33EB2
    beq.b   loc_33F02                                   ; 33EB4
    tst.b   (a0)+                                       ; 33EB6
    beq.b   loc_33F02                                   ; 33EB8
loc_33EBA:
    movea.l a3,a5                                       ; 33EBA
    move.w  $2c(a5),d1                                  ; 33EBC
    sub.w   $2c(a6),d1                                  ; 33EC0 x_base
    move.w  $30(a5),d2                                  ; 33EC4
    sub.w   $30(a6),d2                                  ; 33EC8 z_base
    move.l  (a4,d3.w),d0                                ; 33ECC
    lea.l   loc_346F0(pc),a1                            ; 33ED0
    moveq   #$0,d3                                      ; 33ED4
    move.b  $3d(a6),d3                                  ; 33ED6 temperamento
    add.w   d3,d3                                       ; 33EDA
    add.b   $8(a6),d3                                   ; 33EDC numero_do_slot
    andi.w  #$e,d3                                      ; 33EE0
    move.w  (a1,d3.w),d3                                ; 33EE4
    sub.l   d0,d3                                       ; 33EE8
    bcs.b   loc_33F56                                   ; 33EEA
    neg.w   d1                                          ; 33EEC
    neg.w   d2                                          ; 33EEE
    cmpi.w  #$200,d3                                    ; 33EF0
    bcc.b   loc_33F56                                   ; 33EF4
    clr.w   $44(a6)                                     ; 33EF6 alvo_vel_x
    clr.w   $4a(a6)                                     ; 33EFA alvo_vel_z
    bra.w   loc_33FF6                                   ; 33EFE
loc_33F02:
    move.w  $2c(a5),d1                                  ; 33F02
    add.w   d7,d1                                       ; 33F06
    sub.w   $2c(a6),d1                                  ; 33F08 x_base
    move.w  $30(a5),d2                                  ; 33F0C
    sub.w   $30(a6),d2                                  ; 33F10 z_base
    move.w  d2,d3                                       ; 33F14
    bpl.b   loc_33F1A                                   ; 33F16
    neg.w   d3                                          ; 33F18
loc_33F1A:
    cmpi.w  #$3,d3                                      ; 33F1A
    bcc.b   loc_33F56                                   ; 33F1E
    tst.w   d7                                          ; 33F20
    beq.b   loc_33F56                                   ; 33F22
    bpl.b   loc_33F2C                                   ; 33F24
    move.w  d1,d3                                       ; 33F26
    bmi.b   loc_33F56                                   ; 33F28
    bra.b   loc_33F32                                   ; 33F2A
loc_33F2C:
    move.w  d1,d3                                       ; 33F2C
    bpl.b   loc_33F56                                   ; 33F2E
    neg.w   d3                                          ; 33F30
loc_33F32:
    cmpi.w  #$10,d3                                     ; 33F32
    bcs.b   loc_33F56                                   ; 33F36
    tst.b   $64(a6)                                     ; 33F38 espera
    bne.b   loc_33F56                                   ; 33F3C
    move.w  $ed32.w,d4                                  ; 33F3E camera_x
    addi.w  #$a0,d4                                     ; 33F42
    sub.w   $2c(a6),d4                                  ; 33F46 x_base
    bpl.b   loc_33F4E                                   ; 33F4A
    neg.w   d4                                          ; 33F4C
loc_33F4E:
    cmpi.w  #$a0,d4                                     ; 33F4E
    bcs.w   loc_340D2                                   ; 33F52
loc_33F56:
    moveq   #$0,d6                                      ; 33F56
    tst.w   d7                                          ; 33F58
    bmi.b   loc_33F62                                   ; 33F5A
    bne.b   loc_33F6E                                   ; 33F5C
    tst.w   d1                                          ; 33F5E
    bpl.b   loc_33F6E                                   ; 33F60
loc_33F62:
    bsr.b   sub_33F7E                                   ; 33F62
    tst.w   d0                                          ; 33F64
    bmi.w   loc_340BC                                   ; 33F66
    bra.w   loc_33FF6                                   ; 33F6A
loc_33F6E:
    neg.w   d1                                          ; 33F6E
    bsr.b   sub_33F7E                                   ; 33F70
    tst.w   d0                                          ; 33F72
    bmi.w   loc_340BC                                   ; 33F74
    neg.w   $44(a6)                                     ; 33F78 alvo_vel_x
    bra.b   loc_33FF6                                   ; 33F7C

sub_33F7E:
    tst.w   d1                                          ; 33F7E
    bpl.b   sub_33FC4                                   ; 33F80
loc_33F82:
    neg.w   d1                                          ; 33F82
    cmpi.w  #$10,d1                                     ; 33F84
    bcc.b   loc_33F94                                   ; 33F88
    tst.w   d2                                          ; 33F8A
    beq.b   sub_33FC4                                   ; 33F8C
    bset.b  #$1,d6                                      ; 33F8E
    bra.b   loc_33FC8                                   ; 33F92
loc_33F94:
    bset.b  #$1,d6                                      ; 33F94
    move.w  d2,d3                                       ; 33F98
    bpl.b   loc_33F9E                                   ; 33F9A
    neg.w   d3                                          ; 33F9C
loc_33F9E:
    cmpi.w  #$10,d3                                     ; 33F9E
    bcs.b   loc_33FB0                                   ; 33FA2
    tst.b   d7                                          ; 33FA4
    beq.b   loc_33FD8                                   ; 33FA6
    cmpi.w  #$50,d1                                     ; 33FA8
    bcc.b   loc_33FF2                                   ; 33FAC
    bra.b   loc_33FD8                                   ; 33FAE
loc_33FB0:
    neg.w   d2                                          ; 33FB0
    bra.b   loc_33FCC                                   ; 33FB2
    tst.b   $64(a6)                                     ; 33FB4 espera
    beq.b   loc_33F82                                   ; 33FB8
    bsr.w   sub_33FC4                                   ; 33FBA
    neg.w   $44(a6)                                     ; 33FBE alvo_vel_x
    rts                                                 ; 33FC2

sub_33FC4:
    bset.b  #$0,d6                                      ; 33FC4
loc_33FC8:
    tst.w   d2                                          ; 33FC8
    beq.b   loc_33FD8                                   ; 33FCA
loc_33FCC:
    bpl.b   loc_33FD4                                   ; 33FCC
    bset.b  #$2,d6                                      ; 33FCE
    bra.b   loc_33FD8                                   ; 33FD2
loc_33FD4:
    bset.b  #$3,d6                                      ; 33FD4
loc_33FD8:
    lea.l   loc_34714(pc),a0                            ; 33FD8
    andi.w  #$f,d6                                      ; 33FDC
    add.w   d6,d6                                       ; 33FE0
    add.w   d6,d6                                       ; 33FE2
    adda.w  d6,a0                                       ; 33FE4
    move.w  (a0)+,$44(a6)                               ; 33FE6 alvo_vel_x
    move.w  (a0)+,$4a(a6)                               ; 33FEA alvo_vel_z
    moveq   #$0,d0                                      ; 33FEE
    rts                                                 ; 33FF0
loc_33FF2:
    moveq   #-$1,d0                                     ; 33FF2
    rts                                                 ; 33FF4
loc_33FF6:
    move.b  $58(a6),d0                                  ; 33FF6 colisao
    andi.w  #$c0,d0                                     ; 33FFA
    beq.b   loc_3401A                                   ; 33FFE
    move.w  $40(a6),d1                                  ; 34000 vel_x
    btst.b  #$6,d0                                      ; 34004
    bne.b   loc_3400C                                   ; 34008
    neg.w   d1                                          ; 3400A
loc_3400C:
    tst.w   d1                                          ; 3400C
    bmi.b   loc_3401A                                   ; 3400E
    cmpi.w  #$41,$66(a6)                                ; 34010 altura_do_degrau
    bcs.w   loc_341E4                                   ; 34016
loc_3401A:
    moveq   #$0,d1                                      ; 3401A
    move.w  $2c(a5),d0                                  ; 3401C
    sub.w   $2c(a6),d0                                  ; 34020 x_base
    beq.b   loc_34048                                   ; 34024
    tst.w   d0                                          ; 34026
    bpl.b   loc_3403A                                   ; 34028
    bset.b  #$7,$c(a6)                                  ; 3402A direcao(b7)/costas(b4)
    tst.w   $44(a6)                                     ; 34030 alvo_vel_x
    bmi.b   loc_34048                                   ; 34034
    moveq   #$1,d1                                      ; 34036
    bra.b   loc_34048                                   ; 34038
loc_3403A:
    bclr.b  #$7,$c(a6)                                  ; 3403A direcao(b7)/costas(b4)
    tst.w   $44(a6)                                     ; 34040 alvo_vel_x
    bpl.b   loc_34048                                   ; 34044
    moveq   #$1,d1                                      ; 34046
loc_34048:
    bset.b  #$4,$c(a6)                                  ; 34048 direcao(b7)/costas(b4)
    move.w  $30(a5),d0                                  ; 3404E
    addq.w  #$4,d0                                      ; 34052
    sub.w   $30(a6),d0                                  ; 34054 z_base
    bpl.b   loc_34060                                   ; 34058
    bclr.b  #$4,$c(a6)                                  ; 3405A direcao(b7)/costas(b4)
loc_34060:
    btst.b  #$4,$c(a6)                                  ; 34060 direcao(b7)/costas(b4)
    beq.b   loc_3407C                                   ; 34066
    lea.l   script_34832(pc),a0                         ; 34068 script_34832
    tst.w   $4a(a6)                                     ; 3406C alvo_vel_z
    bmi.b   loc_34076                                   ; 34070
    tst.w   d1                                          ; 34072
    beq.b   loc_3408E                                   ; 34074
loc_34076:
    lea.l   script_3487C(pc),a0                         ; 34076 script_3487C
    bra.b   loc_3408E                                   ; 3407A
loc_3407C:
    lea.l   script_34902(pc),a0                         ; 3407C script_34902
    tst.w   $4a(a6)                                     ; 34080 alvo_vel_z
    bpl.b   loc_3408A                                   ; 34084
    tst.w   d1                                          ; 34086
    beq.b   loc_3408E                                   ; 34088
loc_3408A:
    lea.l   script_3494C(pc),a0                         ; 3408A script_3494C
loc_3408E:
    cmp.b   $25(a6),d1                                  ; 3408E
    beq.b   loc_3409C                                   ; 34092
    neg.b   $23(a6)                                     ; 34094 passo_do_script
    addq.b  #$3,$23(a6)                                 ; 34098 passo_do_script
loc_3409C:
    move.b  d1,$25(a6)                                  ; 3409C
    move.l  a0,$28(a6)                                  ; 340A0 script
    tst.w   $44(a6)                                     ; 340A4 alvo_vel_x
    bne.w   loc_34690                                   ; 340A8
    tst.w   $4a(a6)                                     ; 340AC alvo_vel_z
    bne.w   loc_34690                                   ; 340B0
    addq.b  #$1,$24(a6)                                 ; 340B4 duracao_do_passo
    bra.w   loc_34690                                   ; 340B8
loc_340BC:
    clr.b   $3c(a6)                                     ; 340BC
    move.w  #$30,d0                                     ; 340C0
    neg.w   d7                                          ; 340C4
    move.w  #$300,$44(a6)                               ; 340C6 alvo_vel_x
    lea.l   script_349D2(pc),a0                         ; 340CC script_349D2
    bra.b   loc_340EA                                   ; 340D0
loc_340D2:
    bra.w   vermelho_c_estado_40                        ; 340D2
    move.b  #$1,$3c(a6)                                 ; 340D6
    move.w  #$ffa0,d0                                   ; 340DC
    move.w  #$400,$44(a6)                               ; 340E0 alvo_vel_x
    lea.l   script_34A1C(pc),a0                         ; 340E6 script_34A1C
loc_340EA:
    move.l  a0,$28(a6)                                  ; 340EA script
    bclr.b  #$7,$c(a6)                                  ; 340EE direcao(b7)/costas(b4)
    move.w  #$80,$42(a6)                                ; 340F4 acel_x
    tst.w   d7                                          ; 340FA
    bmi.b   loc_3410A                                   ; 340FC
    bset.b  #$7,$c(a6)                                  ; 340FE direcao(b7)/costas(b4)
    neg.w   $44(a6)                                     ; 34104 alvo_vel_x
    neg.w   d0                                          ; 34108
loc_3410A:
    add.w   $2c(a5),d0                                  ; 3410A
    move.w  d0,$3a(a6)                                  ; 3410E
    move.b  #$2,$22(a6)                                 ; 34112 estado
    moveq   #$0,d0                                      ; 34118
    move.w  d0,$46(a6)                                  ; 3411A vel_z
    move.w  d0,$4a(a6)                                  ; 3411E alvo_vel_z
    move.b  d0,$23(a6)                                  ; 34122 passo_do_script
    move.b  #$1,$24(a6)                                 ; 34126 duracao_do_passo

vermelho_c_estado_02:
    move.w  $3a(a6),d0                                  ; 3412C
    sub.w   $2c(a6),d0                                  ; 34130 x_base
    tst.w   $44(a6)                                     ; 34134 alvo_vel_x
    bmi.b   loc_34140                                   ; 34138
    tst.w   d0                                          ; 3413A
    bpl.b   loc_34144                                   ; 3413C
    bra.b   loc_34164                                   ; 3413E
loc_34140:
    tst.w   d0                                          ; 34140
    bpl.b   loc_34164                                   ; 34142
loc_34144:
    move.b  $58(a6),d0                                  ; 34144 colisao
    andi.w  #$c0,d0                                     ; 34148
    beq.w   loc_34690                                   ; 3414C
    cmpi.w  #$41,$66(a6)                                ; 34150 altura_do_degrau
    bcs.w   loc_341E4                                   ; 34156
    move.b  #$1e,$64(a6)                                ; 3415A espera
    bra.w   loc_33E08                                   ; 34160
loc_34164:
    tst.b   $3c(a6)                                     ; 34164
    bne.b   loc_3416E                                   ; 34168
    bra.w   loc_33E08                                   ; 3416A
loc_3416E:
    move.b  #$3,$22(a6)                                 ; 3416E estado
    move.w  #$fd00,$4c(a6)                              ; 34174 vel_y
    clr.b   $23(a6)                                     ; 3417A passo_do_script
    move.b  #$1,$24(a6)                                 ; 3417E duracao_do_passo
    lea.l   script_34B32(pc),a0                         ; 34184 script_34B32
    move.l  a0,$28(a6)                                  ; 34188 script
    bclr.b  #$4,$58(a6)                                 ; 3418C colisao
    clr.b   $25(a6)                                     ; 34192

vermelho_c_estado_03:
    btst.b  #$4,$58(a6)                                 ; 34196 colisao
    bne.b   loc_341C6                                   ; 3419C
    tst.b   $25(a6)                                     ; 3419E
    bne.b   loc_341BE                                   ; 341A2
    move.b  $58(a6),d0                                  ; 341A4 colisao
    andi.w  #$c0,d0                                     ; 341A8
    bne.b   loc_341BE                                   ; 341AC
    moveq   #$1,d5                                      ; 341AE
    move.l  a5,-(a7)                                    ; 341B0
    moveq   #$0,d0                                      ; 341B2
    movea.l (a7)+,a5                                    ; 341B4
    tst.b   d0                                          ; 341B6
    beq.w   loc_34690                                   ; 341B8
    bra.b   loc_341C6                                   ; 341BC
loc_341BE:
    clr.w   $40(a6)                                     ; 341BE vel_x
    clr.w   $44(a6)                                     ; 341C2 alvo_vel_x
loc_341C6:
    move.b  #$80,d6                                     ; 341C6
    moveq   #$0,d7                                      ; 341CA
    tst.w   $44(a6)                                     ; 341CC alvo_vel_x
    bmi.w   loc_33E08                                   ; 341D0
    move.b  #$40,d6                                     ; 341D4
    bra.w   loc_33E08                                   ; 341D8
    move.b  #$5,$22(a6)                                 ; 341DC estado
    bra.b   loc_341EA                                   ; 341E2
loc_341E4:
    move.b  #$4,$22(a6)                                 ; 341E4 estado
loc_341EA:
    lea.l   script_34B4C(pc),a0                         ; 341EA script_34B4C
    move.l  a0,$28(a6)                                  ; 341EE script
    move.b  #$7,$24(a6)                                 ; 341F2 duracao_do_passo
    moveq   #$0,d0                                      ; 341F8
    move.b  d0,$23(a6)                                  ; 341FA passo_do_script
    move.w  d0,$40(a6)                                  ; 341FE vel_x
    move.w  d0,$42(a6)                                  ; 34202 acel_x
    move.w  d0,$44(a6)                                  ; 34206 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 3420A vel_z
    move.w  d0,$4a(a6)                                  ; 3420E alvo_vel_z
    move.w  #$10,$42(a6)                                ; 34212 acel_x
    bclr.b  #$4,$58(a6)                                 ; 34218 colisao

vermelho_c_estado_04:
    cmpi.b  #$1,$23(a6)                                 ; 3421E passo_do_script
    bcs.w   loc_34690                                   ; 34224
    bne.b   loc_3424E                                   ; 34228
    cmpi.b  #$1,$24(a6)                                 ; 3422A duracao_do_passo
    bne.w   loc_34690                                   ; 34230
    move.w  #$fa00,d0                                   ; 34234
    cmpi.b  #$4,$22(a6)                                 ; 34238 estado
    beq.b   loc_34244                                   ; 3423E
    move.w  #$f800,d0                                   ; 34240
loc_34244:
    move.w  d0,$4c(a6)                                  ; 34244 vel_y
    bclr.b  #$4,$58(a6)                                 ; 34248 colisao
loc_3424E:
    btst.b  #$4,$58(a6)                                 ; 3424E colisao
    bne.b   loc_34284                                   ; 34254
    move.b  #$ff,$24(a6)                                ; 34256 duracao_do_passo
    move.b  #$2,$23(a6)                                 ; 3425C passo_do_script
    tst.b   $4c(a6)                                     ; 34262 vel_y
    bmi.b   loc_3426E                                   ; 34266
    move.b  #$3,$23(a6)                                 ; 34268 passo_do_script
loc_3426E:
    move.w  #$ff00,d1                                   ; 3426E
    btst.b  #$7,$c(a6)                                  ; 34272 direcao(b7)/costas(b4)
    bne.b   loc_3427C                                   ; 34278
    neg.w   d1                                          ; 3427A
loc_3427C:
    move.w  d1,$44(a6)                                  ; 3427C alvo_vel_x
    bra.w   loc_34690                                   ; 34280
loc_34284:
    cmpi.b  #$4,$23(a6)                                 ; 34284 passo_do_script
    beq.b   loc_342B4                                   ; 3428A
    move.b  #$4,$22(a6)                                 ; 3428C estado
    lea.l   script_34B4C(pc),a0                         ; 34292 script_34B4C
    move.l  a0,$28(a6)                                  ; 34296 script
    move.b  #$4,$23(a6)                                 ; 3429A passo_do_script
    move.b  #$7,$24(a6)                                 ; 342A0 duracao_do_passo
    moveq   #$0,d0                                      ; 342A6
    move.w  d0,$40(a6)                                  ; 342A8 vel_x
    move.w  d0,$42(a6)                                  ; 342AC acel_x
    move.w  d0,$44(a6)                                  ; 342B0 alvo_vel_x
loc_342B4:
    cmpi.b  #$1,$24(a6)                                 ; 342B4 duracao_do_passo
    beq.w   loc_33DA0                                   ; 342BA
    bra.w   loc_34690                                   ; 342BE
loc_342C2:
    move.b  #$18,$22(a6)                                ; 342C2 estado
    lea.l   script_34BA6(pc),a0                         ; 342C8 script_34BA6
    move.l  a0,$28(a6)                                  ; 342CC script
    move.b  #$7,$24(a6)                                 ; 342D0 duracao_do_passo
    moveq   #$0,d0                                      ; 342D6
    move.b  d0,$23(a6)                                  ; 342D8 passo_do_script
    move.w  d0,$40(a6)                                  ; 342DC vel_x
    move.w  d0,$42(a6)                                  ; 342E0 acel_x
    move.w  d0,$44(a6)                                  ; 342E4 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 342E8 vel_z
    move.w  d0,$4a(a6)                                  ; 342EC alvo_vel_z
    move.w  #$10,$42(a6)                                ; 342F0 acel_x
    bclr.b  #$4,$58(a6)                                 ; 342F6 colisao

vermelho_c_estado_24:
    cmpi.b  #$1,$23(a6)                                 ; 342FC passo_do_script
    bcs.w   loc_34690                                   ; 34302
    bne.b   loc_3431E                                   ; 34306
    cmpi.b  #$1,$24(a6)                                 ; 34308 duracao_do_passo
    bne.w   loc_34690                                   ; 3430E
    move.w  #$fa00,$4c(a6)                              ; 34312 vel_y
    bclr.b  #$4,$58(a6)                                 ; 34318 colisao
loc_3431E:
    btst.b  #$4,$58(a6)                                 ; 3431E colisao
    bne.b   loc_34354                                   ; 34324
    move.b  #$ff,$24(a6)                                ; 34326 duracao_do_passo
    move.b  #$2,$23(a6)                                 ; 3432C passo_do_script
    tst.b   $4c(a6)                                     ; 34332 vel_y
    bmi.b   loc_3433E                                   ; 34336
    move.b  #$3,$23(a6)                                 ; 34338 passo_do_script
loc_3433E:
    move.w  #$ff00,d1                                   ; 3433E
    btst.b  #$7,$c(a6)                                  ; 34342 direcao(b7)/costas(b4)
    bne.b   loc_3434C                                   ; 34348
    neg.w   d1                                          ; 3434A
loc_3434C:
    move.w  d1,$44(a6)                                  ; 3434C alvo_vel_x
    bra.w   loc_34690                                   ; 34350
loc_34354:
    cmpi.b  #$4,$23(a6)                                 ; 34354 passo_do_script
    beq.b   loc_34376                                   ; 3435A
    move.b  #$4,$23(a6)                                 ; 3435C passo_do_script
    move.b  #$7,$24(a6)                                 ; 34362 duracao_do_passo
    moveq   #$0,d0                                      ; 34368
    move.w  d0,$40(a6)                                  ; 3436A vel_x
    move.w  d0,$42(a6)                                  ; 3436E acel_x
    move.w  d0,$44(a6)                                  ; 34372 alvo_vel_x
loc_34376:
    cmpi.b  #$1,$24(a6)                                 ; 34376 duracao_do_passo
    beq.w   loc_345AC                                   ; 3437C
    bra.w   loc_34690                                   ; 34380

vermelho_c_estado_25:
    move.w  $ec2a.w,d0                                  ; 34384 contador_de_quadros
    andi.w  #$7,d0                                      ; 34388
    cmp.b   $f(a6),d0                                   ; 3438C fase_de_decisao
    beq.b   loc_34396                                   ; 34390
    moveq   #-$1,d3                                     ; 34392
    rts                                                 ; 34394
loc_34396:
    lea.l   loc_347D8(pc),a1                            ; 34396
    jmp     ia_escolhe_ataque.l                         ; 3439A
loc_343A0:
    lea.l   tabela_347F4(pc),a0                         ; 343A0 tabela_347F4
    add.w   d3,d3                                       ; 343A4
    add.w   d3,d3                                       ; 343A6
    movea.l (a0,d3.w),a0                                ; 343A8
    jmp     (a0)                                        ; 343AC

vermelho_c_estado_40:
    move.b  #$f,$22(a6)                                 ; 343AE estado
    lea.l   script_34AB8(pc),a0                         ; 343B4 script_34AB8
    move.l  a0,$28(a6)                                  ; 343B8 script
    move.b  #$1,$24(a6)                                 ; 343BC duracao_do_passo
    moveq   #$0,d0                                      ; 343C2
    move.b  d0,$23(a6)                                  ; 343C4 passo_do_script
    move.w  d0,$40(a6)                                  ; 343C8 vel_x
    move.w  d0,$42(a6)                                  ; 343CC acel_x
    move.w  d0,$44(a6)                                  ; 343D0 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 343D4 vel_z
    move.w  d0,$48(a6)                                  ; 343D8 acel_z
    move.w  d0,$4a(a6)                                  ; 343DC alvo_vel_z

vermelho_c_estado_15:
    tst.b   $23(a6)                                     ; 343E0 passo_do_script
    bne.b   loc_34402                                   ; 343E4
    cmpi.b  #$2,$24(a6)                                 ; 343E6 duracao_do_passo
    bcs.w   loc_34690                                   ; 343EC
    beq.w   loc_33DA0                                   ; 343F0
    bsr.w   vermelho_c_estado_25                        ; 343F4
    tst.w   d3                                          ; 343F8
    bpl.w   loc_343A0                                   ; 343FA
    bra.w   loc_34690                                   ; 343FE
loc_34402:
    cmpi.b  #$3,$23(a6)                                 ; 34402 passo_do_script
    bne.w   loc_34690                                   ; 34408
    cmpi.b  #$1,$24(a6)                                 ; 3440C duracao_do_passo
    bne.w   loc_34690                                   ; 34412
    move.l  a6,-(a7)                                    ; 34416
    jsr     sub_0C18E.l                                 ; 34418
    bcc.b   loc_3442C                                   ; 3441E
    subq.w  #$1,$ed5a.w                                 ; 34420 inimigos_vivos
    movea.l (a7),a5                                     ; 34424
    jsr     sub_3207C.l                                 ; 34426
loc_3442C:
    movea.l (a7)+,a6                                    ; 3442C
    bra.w   loc_34690                                   ; 3442E

sub_34432:
    move.b  #$b,$22(a6)                                 ; 34432 estado
    lea.l   script_34C42(pc),a0                         ; 34438 script_34C42
    clr.b   $79(a6)                                     ; 3443C golpe_recebido
    move.l  a0,$28(a6)                                  ; 34440 script
    clr.b   $23(a6)                                     ; 34444 passo_do_script
    move.b  #$1,$24(a6)                                 ; 34448 duracao_do_passo
    moveq   #$0,d0                                      ; 3444E
    move.b  d0,$7b(a6)                                  ; 34450 vulnerabilidade
    move.w  d0,$40(a6)                                  ; 34454 vel_x
    move.w  d0,$44(a6)                                  ; 34458 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 3445C vel_z
    move.w  d0,$4a(a6)                                  ; 34460 alvo_vel_z
    bra.b   sub_3447C                                   ; 34464

vermelho_c_estado_11:
    tst.b   $23(a6)                                     ; 34466 passo_do_script
    bne.w   loc_34690                                   ; 3446A
    cmpi.b  #$2,$24(a6)                                 ; 3446E duracao_do_passo
    bne.w   loc_34690                                   ; 34474
    bra.w   loc_33DA0                                   ; 34478

sub_3447C:
    lea.l   $e500.w,a0                                  ; 3447C montarias_livres
    moveq   #$f,d0                                      ; 34480
    move.b  $8(a6),d1                                   ; 34482 numero_do_slot
loc_34486:
    cmp.b   (a0),d1                                     ; 34486
    beq.b   loc_34494                                   ; 34488
    addq.l  #$2,a0                                      ; 3448A
    dbra    d0,loc_34486                                ; 3448C
    bra.w   vermelho_c_estado_13                        ; 34490
loc_34494:
    clr.w   (a0)                                        ; 34494
    rts                                                 ; 34496

sub_34498:
    moveq   #-$6b,d0                                    ; 34498
    move.b  #$6,$22(a6)                                 ; 3449A estado
    lea.l   script_34BEE(pc),a0                         ; 344A0 script_34BEE
    move.b  #$ff,$7b(a6)                                ; 344A4 vulnerabilidade
    clr.b   $79(a6)                                     ; 344AA golpe_recebido
    move.l  a0,$28(a6)                                  ; 344AE script
    jsr     toca_som.l                                  ; 344B2 Poe o comando D0 na fila $EC40.
    clr.b   $23(a6)                                     ; 344B8 passo_do_script
    move.b  #$1,$24(a6)                                 ; 344BC duracao_do_passo
    moveq   #$0,d0                                      ; 344C2
    move.w  d0,$40(a6)                                  ; 344C4 vel_x
    move.w  d0,$44(a6)                                  ; 344C8 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 344CC vel_z
    move.w  d0,$4a(a6)                                  ; 344D0 alvo_vel_z
    rts                                                 ; 344D4

vermelho_c_estado_26:
    bsr.b   sub_34498                                   ; 344D6
    move.l  a6,-(a7)                                    ; 344D8
    jsr     sub_0C18E.l                                 ; 344DA
    bcc.b   loc_34528                                   ; 344E0
    movea.l (a7),a5                                     ; 344E2
    move.w  $10(a5),$2c(a6)                             ; 344E4 x_base
    move.w  $14(a5),$30(a6)                             ; 344EA z_base
    move.w  $18(a5),$34(a6)                             ; 344F0 y_base
    move.b  $c(a5),$c(a6)                               ; 344F6 direcao(b7)/costas(b4)
    move.b  $f0(a5),$70(a6)                             ; 344FC energia
    move.b  $7a(a5),$7a(a6)                             ; 34502
    move.b  $5b(a5),$5b(a6)                             ; 34508
    move.b  $bf(a5),d0                                  ; 3450E
    move.b  d0,$3f(a6)                                  ; 34512 variante
    andi.w  #$f,d0                                      ; 34516
    add.w   d0,d0                                       ; 3451A
    add.w   d0,d0                                       ; 3451C
    lea.l   tabela_34700(pc),a0                         ; 3451E tabela_34700
    movea.l (a0,d0.w),a0                                ; 34522
    jsr     (a0)                                        ; 34526
loc_34528:
    movea.l (a7)+,a6                                    ; 34528
    rts                                                 ; 3452A

vermelho_c_estado_06:
    tst.b   $23(a6)                                     ; 3452C passo_do_script
    bne.w   loc_34690                                   ; 34530
    cmpi.b  #$2,$24(a6)                                 ; 34534 duracao_do_passo
    bne.w   loc_34690                                   ; 3453A

vermelho_c_estado_32:
    cmpi.w  #$654,$26(a6)                               ; 3453E temporizador
    bcs.b   loc_3454C                                   ; 34544
    move.w  #$654,$26(a6)                               ; 34546 temporizador
loc_3454C:
    bset.b  #$2,$80(a6)                                 ; 3454C objeto_acoplado
    move.b  #$c,$22(a6)                                 ; 34552 estado
    lea.l   script_34C7C(pc),a0                         ; 34558 script_34C7C
    move.l  a0,$28(a6)                                  ; 3455C script
    clr.b   $23(a6)                                     ; 34560 passo_do_script
    move.b  #$1,$24(a6)                                 ; 34564 duracao_do_passo
    subq.w  #$1,$ed5a.w                                 ; 3456A inimigos_vivos
    lea.l   $e500.w,a0                                  ; 3456E montarias_livres
    moveq   #$f,d0                                      ; 34572
loc_34574:
    tst.b   (a0)                                        ; 34574
    beq.b   loc_34582                                   ; 34576
    addq.l  #$2,a0                                      ; 34578
    dbra    d0,loc_34574                                ; 3457A
    bra.w   vermelho_c_estado_12                        ; 3457E
loc_34582:
    move.b  $8(a6),(a0)+                                ; 34582 numero_do_slot
    clr.b   (a0)                                        ; 34586

vermelho_c_estado_12:
    cmpi.b  #$3,$65(a6)                                 ; 34588
    bcc.b   loc_345A8                                   ; 3458E
    cmpi.w  #$708,$26(a6)                               ; 34590 temporizador
    bcc.b   loc_345A8                                   ; 34596
    moveq   #$3,d7                                      ; 34598
    jsr     sub_0C9BC.l                                 ; 3459A
    bcs.w   sub_3447C                                   ; 345A0
    bra.w   loc_34690                                   ; 345A4
loc_345A8:
    bsr.w   sub_3447C                                   ; 345A8
loc_345AC:
    move.b  #$d,$22(a6)                                 ; 345AC estado
    clr.b   $23(a6)                                     ; 345B2 passo_do_script
    move.b  #$1,$24(a6)                                 ; 345B6 duracao_do_passo
    move.w  #$80,$42(a6)                                ; 345BC acel_x
    move.w  #$80,$48(a6)                                ; 345C2 acel_z

vermelho_c_estado_13:
    jsr     sub_0C0DA.l                                 ; 345C8
    moveq   #$8,d0                                      ; 345CE
    sub.w   $14(a6),d6                                  ; 345D0 z
    bcc.b   loc_345DA                                   ; 345D4
    neg.w   d6                                          ; 345D6
    moveq   #$4,d0                                      ; 345D8
loc_345DA:
    cmpi.w  #$8,d6                                      ; 345DA
    bcc.b   loc_345E2                                   ; 345DE
    moveq   #$0,d0                                      ; 345E0
loc_345E2:
    bset.b  #$1,d0                                      ; 345E2
    move.w  $ed32.w,d6                                  ; 345E6 camera_x
    cmpi.w  #$1200,d6                                   ; 345EA
    bcs.b   loc_34600                                   ; 345EE
    cmpi.w  #$12c0,d6                                   ; 345F0
    bcc.b   loc_34608                                   ; 345F4
    addi.w  #$a0,d6                                     ; 345F6
    sub.w   $10(a6),d6                                  ; 345FA x
    bcc.b   loc_34608                                   ; 345FE
loc_34600:
    bset.b  #$0,d0                                      ; 34600
    bclr.b  #$1,d0                                      ; 34604
loc_34608:
    move.w  d0,d6                                       ; 34608
    lea.l   loc_34714(pc),a0                            ; 3460A
    andi.w  #$f,d6                                      ; 3460E
    add.w   d6,d6                                       ; 34612
    add.w   d6,d6                                       ; 34614
    adda.w  d6,a0                                       ; 34616
    move.w  (a0)+,d1                                    ; 34618
    add.w   d1,d1                                       ; 3461A
    add.w   d1,d1                                       ; 3461C
    move.w  d1,$44(a6)                                  ; 3461E alvo_vel_x
    move.w  (a0)+,d1                                    ; 34622
    add.w   d1,d1                                       ; 34624
    add.w   d1,d1                                       ; 34626
    move.w  d1,$4a(a6)                                  ; 34628 alvo_vel_z
    lea.l   script_34996(pc),a0                         ; 3462C script_34996
    btst.b  #$2,d0                                      ; 34630
    bne.b   loc_34644                                   ; 34634
    lea.l   script_348C6(pc),a0                         ; 34636 script_348C6
    btst.b  #$3,d0                                      ; 3463A
    bne.b   loc_34644                                   ; 3463E
    lea.l   script_34A66(pc),a0                         ; 34640 script_34A66
loc_34644:
    move.l  a0,$28(a6)                                  ; 34644 script
    bset.b  #$7,$c(a6)                                  ; 34648 direcao(b7)/costas(b4)
    btst.b  #$1,d0                                      ; 3464E
    bne.b   loc_3465A                                   ; 34652
    bclr.b  #$7,$c(a6)                                  ; 34654 direcao(b7)/costas(b4)
loc_3465A:
    move.b  $58(a6),d0                                  ; 3465A colisao
    andi.b  #$c0,d0                                     ; 3465E
    beq.w   loc_34690                                   ; 34662
    cmpi.w  #$41,$66(a6)                                ; 34666 altura_do_degrau
    bcs.w   loc_342C2                                   ; 3466C
    bra.w   loc_34690                                   ; 34670

sub_34674:
    move.b  #$e,$22(a6)                                 ; 34674 estado
    rts                                                 ; 3467A

vermelho_c_estado_14:
    clr.b   $7b(a6)                                     ; 3467C vulnerabilidade
    clr.w   $0.w(a6)                                    ; 34680 flags
    jsr     libera_paleta.l                             ; 34684 Libera a linha de paleta do objeto.
    jmp     oculta_sprite.l                             ; 3468A
loc_34690:
    jsr     acelera_x.l                                 ; 34690 Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z.l                                 ; 34696 Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade.l                                 ; 3469C Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao.l                           ; 346A2 Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     colisao_cenario.l                           ; 346A8 Compara com o mapa de alturas.
    jsr     ia_distancias.l                             ; 346AE Distancia ao quadrado ate cada jogador e escolha do alvo.
    jsr     script_com_caixa_salvando.l                 ; 346B4 Salva a posicao base e cai em $BD66.
    jsr     sub_0ADB2.l                                 ; 346BA
    tst.b   d0                                          ; 346C0
    beq.b   loc_346D2                                   ; 346C2
    cmpi.b  #$3,$22(a6)                                 ; 346C4 estado
    bne.b   loc_346D2                                   ; 346CA
    move.b  #$1,$25(a6)                                 ; 346CC
loc_346D2:
    jmp     desenha_base_centro.l                       ; 346D2
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 346D8
    dc.w    $4E71,$4E71,$4E71,$4E71                     ; 346E8
loc_346F0:
    dc.w    $2900,$1900,$2100,$1100,$0D00,$1D00,$1500,$2500; 346F0
tabela_34700:
    dc.l    sub_1C80A
    dc.l    sub_1C828
    dc.l    sub_1DC2C
    dc.l    sub_1F006
    dc.l    sub_203FA
loc_34714:
    dc.w    $0000,$0000,$0180,$0000,$FE80,$0000,$0000,$0000; 34714
    dc.w    $0000,$FE80,$0110,$FEF0,$FEF0,$FEF0,$0000,$0000; 34724
    dc.w    $0000,$0180,$0110,$0110,$FEF0,$0110,$0000,$0000; 34734
    dc.w    $0000,$0000,$0000,$0000,$0000,$0000,$0000,$0000; 34744
tabela_de_estados_vermelho_c:
    dc.l    vermelho_c_estado_00
    dc.l    vermelho_c_estado_01
    dc.l    vermelho_c_estado_02
    dc.l    vermelho_c_estado_03
    dc.l    vermelho_c_estado_04
    dc.l    vermelho_c_estado_04
    dc.l    vermelho_c_estado_06
    dc.l    vermelho_c_estado_06
    dc.l    vermelho_c_estado_06
    dc.l    vermelho_c_estado_06
    dc.l    vermelho_c_estado_06
    dc.l    vermelho_c_estado_11
    dc.l    vermelho_c_estado_12
    dc.l    vermelho_c_estado_13
    dc.l    vermelho_c_estado_14
    dc.l    vermelho_c_estado_15
    dc.l    vermelho_c_estado_15
    dc.l    vermelho_c_estado_15
    dc.l    vermelho_c_estado_15
    dc.l    vermelho_c_estado_15
    dc.l    vermelho_c_estado_15
    dc.l    vermelho_c_estado_15
    dc.l    vermelho_c_estado_15
    dc.l    vermelho_c_estado_15
    dc.l    vermelho_c_estado_24
    dc.l    vermelho_c_estado_25
tabela_347BC:
    dc.l    vermelho_c_estado_26
    dc.l    vermelho_c_estado_26
    dc.l    vermelho_c_estado_26
    dc.l    vermelho_c_estado_26
    dc.l    vermelho_c_estado_26
    dc.l    vermelho_c_estado_26
    dc.l    vermelho_c_estado_32
loc_347D8:
    dc.w    $0003,$4AA2,$0003,$4AA2,$0003,$4AA2,$0003,$4AA2; 347D8
    dc.w    $0003,$4AA2,$0003,$4AA2,$0003,$4AA2         ; 347E8
tabela_347F4:
    dc.l    vermelho_c_estado_40
    dc.l    vermelho_c_estado_40
    dc.l    vermelho_c_estado_40
    dc.l    vermelho_c_estado_40
    dc.l    vermelho_c_estado_40
    dc.l    vermelho_c_estado_40
    dc.l    vermelho_c_estado_40
    dc.w    $0000,$00FF,$0000,$0000                     ; 34810
script_34818:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $1E,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71     ; dur 30 dx -6 dy 0 quadro 625
    dc.w    $83CF,$0EE4,$0000,$00FF,$0000,$0000         ; 34826
script_34832:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $06,$01,$00,$0A,$00,$0B,$EA,$02,$B9,$F5,$02,$65     ; dur 6 dx 10 dy 11 quadro 613
    dc.b    $06,$01,$00,$09,$00,$0C,$EB,$03,$B8,$F4,$02,$66     ; dur 6 dx 9 dy 12 quadro 614
    dc.b    $06,$01,$00,$06,$00,$02,$EE,$06,$C2,$FE,$02,$67     ; dur 6 dx 6 dy 2 quadro 615
    dc.b    $06,$01,$00,$07,$00,$03,$ED,$05,$C1,$FD,$02,$68     ; dur 6 dx 7 dy 3 quadro 616
    dc.w    $83CC,$FFE5,$83CC,$00E5,$83CC,$03EE,$83CC,$02EE; 34864
    dc.w    $0000,$00FF,$0000,$0000                     ; 34874
script_3487C:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $06,$01,$00,$07,$00,$03,$ED,$05,$C1,$FD,$02,$68     ; dur 6 dx 7 dy 3 quadro 616
    dc.b    $06,$01,$00,$06,$00,$02,$EE,$06,$C2,$FE,$02,$67     ; dur 6 dx 6 dy 2 quadro 615
    dc.b    $06,$01,$00,$09,$00,$0C,$EB,$03,$B8,$F4,$02,$66     ; dur 6 dx 9 dy 12 quadro 614
    dc.b    $06,$01,$00,$0A,$00,$0B,$EA,$02,$B9,$F5,$02,$65     ; dur 6 dx 10 dy 11 quadro 613
    dc.w    $83CC,$02EE,$83CC,$03EE,$83CC,$00E5,$83CC,$FFE5; 348AE
    dc.w    $0000,$00FF,$0000,$0000                     ; 348BE
script_348C6:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $04,$01,$00,$0A,$00,$0B,$EA,$02,$B9,$F5,$02,$65     ; dur 4 dx 10 dy 11 quadro 613
    dc.b    $04,$01,$00,$09,$00,$0C,$EB,$03,$B8,$F4,$02,$66     ; dur 4 dx 9 dy 12 quadro 614
    dc.b    $04,$01,$00,$06,$00,$02,$EE,$06,$C2,$FE,$02,$67     ; dur 4 dx 6 dy 2 quadro 615
    dc.b    $04,$01,$00,$07,$00,$03,$ED,$05,$C1,$FD,$02,$68     ; dur 4 dx 7 dy 3 quadro 616
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 348F8
script_34902:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $06,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$69     ; dur 6 dx -5 dy 0 quadro 617
    dc.b    $06,$01,$FF,$FA,$00,$05,$FA,$12,$BF,$FB,$02,$6A     ; dur 6 dx -6 dy 5 quadro 618
    dc.b    $06,$01,$00,$04,$00,$03,$F0,$08,$C1,$FD,$02,$6B     ; dur 6 dx 4 dy 3 quadro 619
    dc.b    $06,$01,$FF,$FC,$00,$03,$F8,$10,$C1,$FD,$02,$6C     ; dur 6 dx -4 dy 3 quadro 620
    dc.w    $83CD,$0AEF,$83CD,$0CEB,$83CD,$03EC,$83CD,$0AED; 34934
    dc.w    $0000,$00FF,$0000,$0000                     ; 34944
script_3494C:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $06,$01,$FF,$FC,$00,$03,$F8,$10,$C1,$FD,$02,$6C     ; dur 6 dx -4 dy 3 quadro 620
    dc.b    $06,$01,$00,$04,$00,$03,$F0,$08,$C1,$FD,$02,$6B     ; dur 6 dx 4 dy 3 quadro 619
    dc.b    $06,$01,$FF,$FA,$00,$05,$FA,$12,$BF,$FB,$02,$6A     ; dur 6 dx -6 dy 5 quadro 618
    dc.b    $06,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$69     ; dur 6 dx -5 dy 0 quadro 617
    dc.w    $83CD,$0AED,$83CD,$03EC,$83CD,$0CEB,$83CD,$0AEF; 3497E
    dc.w    $0000,$00FF,$0000,$0000                     ; 3498E
script_34996:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $04,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$69     ; dur 4 dx -5 dy 0 quadro 617
    dc.b    $04,$01,$FF,$FA,$00,$05,$FA,$12,$BF,$FB,$02,$6A     ; dur 4 dx -6 dy 5 quadro 618
    dc.b    $04,$01,$00,$04,$00,$03,$F0,$08,$C1,$FD,$02,$6B     ; dur 4 dx 4 dy 3 quadro 619
    dc.b    $04,$01,$FF,$FC,$00,$03,$F8,$10,$C1,$FD,$02,$6C     ; dur 4 dx -4 dy 3 quadro 620
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 349C8
script_349D2:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $06,$01,$00,$02,$00,$00,$F2,$0A,$C4,$00,$02,$6D     ; dur 6 dx 2 dy 0 quadro 621
    dc.b    $06,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$6E     ; dur 6 dx -5 dy 0 quadro 622
    dc.b    $06,$01,$FF,$FE,$FF,$FE,$F6,$0E,$C6,$02,$02,$6F     ; dur 6 dx -2 dy -2 quadro 623
    dc.b    $06,$01,$FF,$FB,$FF,$FE,$F9,$11,$C6,$02,$02,$70     ; dur 6 dx -5 dy -2 quadro 624
    dc.w    $83CF,$06E4,$83CF,$0DE2,$83CF,$0AE6,$83CF,$0DE4; 34A04
    dc.w    $0000,$00FF,$0000,$0000                     ; 34A14
script_34A1C:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $04,$01,$00,$02,$00,$00,$F2,$0A,$C4,$00,$02,$6D     ; dur 4 dx 2 dy 0 quadro 621
    dc.b    $04,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$6E     ; dur 4 dx -5 dy 0 quadro 622
    dc.b    $04,$01,$FF,$FE,$FF,$FE,$F6,$0E,$C6,$02,$02,$6F     ; dur 4 dx -2 dy -2 quadro 623
    dc.b    $04,$01,$FF,$FB,$FF,$FE,$F9,$11,$C6,$02,$02,$70     ; dur 4 dx -5 dy -2 quadro 624
    dc.w    $83CF,$06E4,$83CF,$0DE2,$83CF,$0AE6,$83CF,$0DE4; 34A4E
    dc.w    $0000,$00FF,$0000,$0000                     ; 34A5E
script_34A66:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $04,$01,$00,$02,$00,$00,$F2,$0A,$C4,$00,$02,$6D     ; dur 4 dx 2 dy 0 quadro 621
    dc.b    $04,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$6E     ; dur 4 dx -5 dy 0 quadro 622
    dc.b    $04,$01,$FF,$FE,$FF,$FE,$F6,$0E,$C6,$02,$02,$6F     ; dur 4 dx -2 dy -2 quadro 623
    dc.b    $04,$01,$FF,$FB,$FF,$FE,$F9,$11,$C6,$02,$02,$70     ; dur 4 dx -5 dy -2 quadro 624
    dc.w    $FFFF,$0504,$0000,$3C78,$D8E2               ; 34A98

vermelho_c_estado_33:
    move.b  d1,d7                                       ; 34AA2
    dc.w    $FFFA,$0000,$FA12,$C400,$0271,$FFFF,$0000,$00FF; 34AA4
    dc.w    $0000,$0000                                 ; 34AB4
script_34AB8:
* script de 12 bytes por passo, 7 passos
    dc.w    7
    dc.b    $1E,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71     ; dur 30 dx -6 dy 0 quadro 625
    dc.b    $04,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71     ; dur 4 dx -6 dy 0 quadro 625
    dc.b    $08,$01,$00,$00,$00,$00,$F4,$0C,$C4,$00,$02,$72     ; dur 8 dx 0 dy 0 quadro 626
    dc.b    $12,$01,$00,$04,$00,$00,$F0,$08,$C4,$00,$02,$73     ; dur 18 dx 4 dy 0 quadro 627
    dc.b    $08,$01,$00,$08,$00,$00,$EC,$04,$C4,$00,$02,$74     ; dur 8 dx 8 dy 0 quadro 628
    dc.b    $1E,$01,$00,$04,$00,$00,$F0,$08,$C4,$00,$02,$73     ; dur 30 dx 4 dy 0 quadro 627
    dc.b    $04,$01,$00,$00,$00,$00,$F4,$0C,$C4,$00,$02,$72     ; dur 4 dx 0 dy 0 quadro 626
    dc.w    $83CF,$0EE4,$83CF,$0EE4,$83CF,$08E5,$83CF,$04E6; 34B0E
    dc.w    $83CF,$FFE6,$83CF,$04E6,$83CF,$08E5,$0504,$0000; 34B1E
    dc.w    $0034,$D0F0                                 ; 34B2E
script_34B32:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $FF,$01,$00,$00,$FF,$FC,$F4,$0C,$C8,$04,$02,$7C     ; dur 255 dx 0 dy -4 quadro 636
    dc.w    $83CE,$02EF,$0000,$00FF,$0000,$0000         ; 34B40
script_34B4C:
* script de 12 bytes por passo, 5 passos
    dc.w    5
    dc.b    $04,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A     ; dur 4 dx 13 dy 0 quadro 634
    dc.b    $02,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A     ; dur 2 dx 13 dy 0 quadro 634
    dc.b    $3C,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A     ; dur 60 dx 13 dy 0 quadro 634
    dc.b    $3C,$01,$00,$02,$00,$00,$F2,$0A,$C4,$00,$02,$7B     ; dur 60 dx 2 dy 0 quadro 635
    dc.b    $02,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A     ; dur 2 dx 13 dy 0 quadro 634
    dc.w    $83CE,$F5E1,$83CE,$F5E1,$83CE,$F5E1,$83CE,$00DE; 34B8A
    dc.w    $83CE,$F5E1,$0000,$00FF,$0000,$0000         ; 34B9A
script_34BA6:
* script de 12 bytes por passo, 5 passos
    dc.w    5
    dc.b    $04,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A     ; dur 4 dx 13 dy 0 quadro 634
    dc.b    $02,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A     ; dur 2 dx 13 dy 0 quadro 634
    dc.b    $3C,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A     ; dur 60 dx 13 dy 0 quadro 634
    dc.b    $3C,$01,$00,$02,$00,$00,$F2,$0A,$C4,$00,$02,$7B     ; dur 60 dx 2 dy 0 quadro 635
    dc.b    $02,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A     ; dur 2 dx 13 dy 0 quadro 634
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 34BE4
script_34BEE:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $1E,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71     ; dur 30 dx -6 dy 0 quadro 625
    dc.b    $04,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71     ; dur 4 dx -6 dy 0 quadro 625
    dc.b    $04,$01,$FF,$FC,$00,$00,$F8,$10,$C4,$00,$02,$78     ; dur 4 dx -4 dy 0 quadro 632
    dc.b    $04,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$79     ; dur 4 dx -6 dy 0 quadro 633
    dc.b    $08,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$79     ; dur 8 dx -6 dy 0 quadro 633
    dc.b    $0C,$01,$FF,$FC,$00,$00,$F8,$10,$C4,$00,$02,$78     ; dur 12 dx -4 dy 0 quadro 632
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 34C38
script_34C42:
* script de 12 bytes por passo, 3 passos
    dc.w    3
    dc.b    $0A,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71     ; dur 10 dx -6 dy 0 quadro 625
    dc.b    $08,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D     ; dur 8 dx 5 dy 0 quadro 637
    dc.b    $08,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D     ; dur 8 dx 5 dy 0 quadro 637
    dc.w    $83CF,$0EE4,$83D0,$F200,$83D1,$FC00,$0000,$00FF; 34C68
    dc.w    $0000,$0000                                 ; 34C78
script_34C7C:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $08,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D     ; dur 8 dx 5 dy 0 quadro 637
    dc.w    $FFFF,$4E71,$4E71                           ; 34C8A
