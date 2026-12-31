* Golden Axe (Sega System 16B): Magia: despacho por personagem e nivel, frascos e particulas
* $077B8 a $07D31

* Comeca a magia de Ax Battler.
magia_ax:
    lea.l   loc_07CDE(pc),a1                            ; 077B8
    bra.b   loc_077C8                                   ; 077BC

* Comeca a magia de Tyris Flare.
magia_tyris:
    lea.l   loc_07CF6(pc),a1                            ; 077BE
    bra.b   loc_077C8                                   ; 077C2

* Comeca a magia de Gilius Thunderhead.
magia_gilius:
    lea.l   loc_07D1A(pc),a1                            ; 077C4
loc_077C8:
    tst.b   $ec9f.w                                     ; 077C8 magia_em_curso
    bne.w   loc_078BC                                   ; 077CC
    bsr.w   sub_0793E                                   ; 077D0
    exg     a2,a6                                       ; 077D4
    move.w  #$8000,$0.w(a6)                             ; 077D6 flags
    lea.l   dispara_magia(pc),a0                        ; 077DC dispara_magia
    move.l  a0,$2(a6)                                   ; 077E0 manipulador
    move.l  a1,$28(a6)                                  ; 077E4 script
    move.w  a2,$38(a6)                                  ; 077E8 registro_de_ia
    movea.w $38(a2),a0                                  ; 077EC
    move.b  $30(a0),$22(a6)                             ; 077F0 estado
    lea.l   $80(a6),a6                                  ; 077F6 objeto_acoplado
    moveq   #$0,d5                                      ; 077FA
    move.b  -$5e(a6),d5                                 ; 077FC
    move.w  d5,d0                                       ; 07800
    move.l  #partida,d6                                 ; 07802
    addq.w  #$1,d0                                      ; 07808
    divu.w  d0,d6                                       ; 0780A
    subq.w  #$1,d5                                      ; 0780C
loc_0780E:
    move.w  #$8000,$0.w(a6)                             ; 0780E flags
    lea.l   frasco_da_magia(pc),a0                      ; 07814 frasco_da_magia
    move.l  a0,$2(a6)                                   ; 07818 manipulador
    move.b  #$4a,$b(a6)                                 ; 0781C paleta
    lea.l   script_07CC0(pc),a0                         ; 07822 script_07CC0
    move.l  a0,$28(a6)                                  ; 07826 script
    clr.b   $23(a6)                                     ; 0782A passo_do_script
    move.b  #$1,$24(a6)                                 ; 0782E duracao_do_passo
    move.b  d5,$22(a6)                                  ; 07834 estado
    lea.l   loc_07CB4(pc),a0                            ; 07838
    movea.w $38(a2),a1                                  ; 0783C
    moveq   #$0,d0                                      ; 07840
    move.b  $37(a1),d0                                  ; 07842
    add.w   d0,d0                                       ; 07846
    add.w   d0,d0                                       ; 07848
    adda.w  d0,a0                                       ; 0784A
    move.w  (a0)+,d0                                    ; 0784C
    move.w  (a0),d1                                     ; 0784E
    btst.b  #$7,$c(a2)                                  ; 07850
    beq.b   loc_0785A                                   ; 07856
    neg.w   d0                                          ; 07858
loc_0785A:
    move.w  $2c(a2),$2c(a6)                             ; 0785A x_base
    move.w  $30(a2),$30(a6)                             ; 07860 z_base
    move.w  $34(a2),$34(a6)                             ; 07866 y_base
    add.w   d0,$2c(a6)                                  ; 0786C x_base
    addq.w  #$1,$2c(a6)                                 ; 07870 x_base
    add.w   d1,$34(a6)                                  ; 07874 y_base
    move.w  d5,d0                                       ; 07878
    moveq   #$0,d1                                      ; 0787A
loc_0787C:
    add.w   d6,d1                                       ; 0787C
    dbra    d0,loc_0787C                                ; 0787E
    subi.w  #$200,d1                                    ; 07882
    move.w  d1,$40(a6)                                  ; 07886 vel_x
    move.w  #$fb80,$4c(a6)                              ; 0788A vel_y
    move.w  #$20,$4e(a6)                                ; 07890
    move.w  #$600,$50(a6)                               ; 07896
    jsr     aloca_paleta.l                              ; 0789C Procura ou carrega a paleta +$0B numa das linhas do hardware.
    lea.l   $80(a6),a6                                  ; 078A2 objeto_acoplado
    dbra    d5,loc_0780E                                ; 078A6
    move.b  #$98,d0                                     ; 078AA
    jsr     toca_som.l                                  ; 078AE Poe o comando D0 na fila $EC40.
    exg     a2,a6                                       ; 078B4
    move.w  #$0,ccr                                     ; 078B6
    rts                                                 ; 078BA
loc_078BC:
    move.w  #$1,ccr                                     ; 078BC
    rts                                                 ; 078C0

* Frascos que sobem antes da magia.
frasco_da_magia:
    jsr     restaura_posicao.l                          ; 078C2 Volta a posicao base antes do deslocamento do script.
    cmpi.b  #$2,$24(a6)                                 ; 078C8 duracao_do_passo
    bne.b   loc_078F4                                   ; 078CE
    cmpi.b  #$1,$23(a6)                                 ; 078D0 passo_do_script
    bcs.b   loc_078EE                                   ; 078D6
    bne.b   loc_078F4                                   ; 078D8
    clr.w   $50(a6)                                     ; 078DA
    clr.w   $4e(a6)                                     ; 078DE
    move.b  #$9e,d0                                     ; 078E2
    jsr     toca_som.l                                  ; 078E6 Poe o comando D0 na fila $EC40.
    bra.b   loc_078F4                                   ; 078EC
loc_078EE:
    move.b  #$1,$d401.w                                 ; 078EE
loc_078F4:
    jsr     sub_045EC.l                                 ; 078F4
    jsr     integra_x.l                                 ; 078FA
    jsr     integra_y.l                                 ; 07900
    jsr     script_simples_salvando.l                   ; 07906 Salva a posicao base e cai em $BE34.
    jmp     desenha_base_centro.l                       ; 0790C

* Escolhe a rotina de magia pelo nivel.
dispara_magia:
    tst.b   $1(a6)                                      ; 07912
    bne.b   loc_0791A                                   ; 07916
    rts                                                 ; 07918
loc_0791A:
    movea.l $28(a6),a1                                  ; 0791A script
    moveq   #$0,d0                                      ; 0791E
    move.b  $22(a6),d0                                  ; 07920 estado
    add.w   d0,d0                                       ; 07924
    add.w   d0,d0                                       ; 07926
    movea.l (a1,d0.w),a1                                ; 07928
    move.w  a6,-(a7)                                    ; 0792C
    movea.w $38(a6),a4                                  ; 0792E registro_de_ia
    bsr.b   sub_0793E                                   ; 07932
    jsr     (a1)                                        ; 07934
    movea.w (a7)+,a6                                    ; 07936
    movea.l $2(a6),a0                                   ; 07938 manipulador
    jmp     (a0)                                        ; 0793C

sub_0793E:
    lea.l   $d400.w,a2                                  ; 0793E
    movea.w a2,a0                                       ; 07942
    moveq   #$0,d2                                      ; 07944
    moveq   #$f,d1                                      ; 07946
loc_07948:
    move.w  #$1f,d0                                     ; 07948
    move.b  $8(a0),d3                                   ; 0794C
loc_07950:
    move.l  d2,(a0)+                                    ; 07950
    dbra    d0,loc_07950                                ; 07952
    move.b  d3,-$78(a0)                                 ; 07956
    move.b  #$81,-$73(a0)                               ; 0795A
    move.b  #$2,-$77(a0)                                ; 07960
    dbra    d1,loc_07948                                ; 07966
    rts                                                 ; 0796A

sub_0796C:
    move.w  $58(a6),d1                                  ; 0796C colisao
    sub.w   d0,$58(a6)                                  ; 07970 colisao
    cmp.w   d2,d1                                       ; 07974
    blt.b   loc_07998                                   ; 07976
    cmp.w   d3,d1                                       ; 07978
    bgt.b   loc_07998                                   ; 0797A
    jsr     seno_cosseno.l                              ; 0797C Tabela de seno.
    muls.w  $56(a6),d1                                  ; 07982
    asr.l   #$8,d1                                      ; 07986
    add.w   d4,d1                                       ; 07988
    move.w  d1,$18(a6)                                  ; 0798A y
    jsr     integra_x.l                                 ; 0798E
    move.w  #$4,ccr                                     ; 07994
loc_07998:
    rts                                                 ; 07998

sub_0799A:
    add.w   $ed32.w,d1                                  ; 0799A camera_x
    move.w  d1,$64(a6)                                  ; 0799E espera
    move.w  d3,$66(a6)                                  ; 079A2 altura_do_degrau
    bsr.b   sub_079D6                                   ; 079A6
    sub.w   d0,d4                                       ; 079A8
    move.w  d4,$56(a6)                                  ; 079AA
    move.w  d0,$68(a6)                                  ; 079AE caixa
    rts                                                 ; 079B2

sub_079B4:
    move.w  $1e(a4),d3                                  ; 079B4
    move.w  $20(a4),d4                                  ; 079B8
    add.w   $ed32.w,d1                                  ; 079BC camera_x
    move.w  d1,d2                                       ; 079C0
    bsr.b   sub_079E6                                   ; 079C2
    move.w  d0,$20(a6)                                  ; 079C4
    move.w  d0,$18(a6)                                  ; 079C8 y
    move.w  d0,$6e(a6)                                  ; 079CC
    move.w  d0,$34(a6)                                  ; 079D0 y_base
    rts                                                 ; 079D4

sub_079D6:
    move.w  d4,$20(a6)                                  ; 079D6
    move.w  d4,$18(a6)                                  ; 079DA y
    move.w  d4,$6e(a6)                                  ; 079DE
    move.w  d4,$34(a6)                                  ; 079E2 y_base

sub_079E6:
    move.w  d2,$1c(a6)                                  ; 079E6
    move.w  d2,$10(a6)                                  ; 079EA x
    move.w  d2,$6a(a6)                                  ; 079EE
    move.w  d2,$2c(a6)                                  ; 079F2 x_base
    move.w  d3,$1e(a6)                                  ; 079F6
    move.w  d3,$14(a6)                                  ; 079FA z
    move.w  d3,$6c(a6)                                  ; 079FE
    move.w  d3,$30(a6)                                  ; 07A02 z_base
    add.w   $ed28.w,d0                                  ; 07A06
    sub.w   $ecfa.w,d0                                  ; 07A0A
    subi.w  #$1000,d3                                   ; 07A0E
    move.w  d3,d2                                       ; 07A12
    asr.w   #$2,d2                                      ; 07A14
    sub.w   d2,d3                                       ; 07A16
    sub.w   d3,d0                                       ; 07A18
    addi.w  #$1000,d0                                   ; 07A1A
    rts                                                 ; 07A1E

sub_07A20:
    move.b  $22(a6),d1                                  ; 07A20 estado
    andi.w  #$7,d1                                      ; 07A24
    beq.b   loc_07A4E                                   ; 07A28
    subq.w  #$1,d1                                      ; 07A2A
loc_07A2C:
    lea.l   -$80(a6),a0                                 ; 07A2C
    btst.b  #$3,$0.w(a0)                                ; 07A30
    bne.b   loc_07A3E                                   ; 07A36
loc_07A38:
    dbra    d1,loc_07A2C                                ; 07A38
    rts                                                 ; 07A3C
loc_07A3E:
    move.w  $14(a0),d0                                  ; 07A3E
    sub.w   $14(a6),d0                                  ; 07A42 z
    bcc.b   loc_07A4A                                   ; 07A46
    neg.w   d0                                          ; 07A48
loc_07A4A:
    cmp.w   d2,d0                                       ; 07A4A
    bcs.b   loc_07A38                                   ; 07A4C
loc_07A4E:
    rts                                                 ; 07A4E

sub_07A50:
    move.w  $10(a6),d0                                  ; 07A50 x
    bsr.w   sub_07ADE                                   ; 07A54
loc_07A58:
    sub.b   d2,d1                                       ; 07A58
    bls.b   loc_07A66                                   ; 07A5A
    adda.w  #$40,a0                                     ; 07A5C
    bsr.w   sub_07B0E                                   ; 07A60
    bra.b   loc_07A58                                   ; 07A64
loc_07A66:
    neg.b   d1                                          ; 07A66
    rts                                                 ; 07A68

sub_07A6A:
    move.w  $10(a6),d0                                  ; 07A6A x
    bsr.b   sub_07ADE                                   ; 07A6E
loc_07A70:
    sub.b   d2,d1                                       ; 07A70
    bls.b   loc_07A66                                   ; 07A72
    suba.w  #$40,a0                                     ; 07A74
    bsr.w   sub_07B0E                                   ; 07A78
    bra.b   loc_07A70                                   ; 07A7C

sub_07A7E:
    move.w  $14(a6),d0                                  ; 07A7E z
    andi.w  #$fff8,d0                                   ; 07A82
    bsr.b   sub_07AD2                                   ; 07A86
loc_07A88:
    sub.b   d2,d1                                       ; 07A88
    bcc.b   loc_07A8E                                   ; 07A8A
    neg.b   d1                                          ; 07A8C
loc_07A8E:
    cmpi.b  #$b,d1                                      ; 07A8E
    bcs.b   loc_07A9A                                   ; 07A92
    subi.w  #$ff8,d0                                    ; 07A94
    rts                                                 ; 07A98
loc_07A9A:
    subq.w  #$1,a0                                      ; 07A9A
    subq.w  #$8,d0                                      ; 07A9C
    bsr.w   sub_07B0E                                   ; 07A9E
    bra.b   loc_07A88                                   ; 07AA2

sub_07AA4:
    move.w  $14(a6),d0                                  ; 07AA4 z
    andi.w  #$fff8,d0                                   ; 07AA8
    bsr.b   sub_07AD2                                   ; 07AAC
loc_07AAE:
    sub.b   d2,d1                                       ; 07AAE
    bcc.b   loc_07AB4                                   ; 07AB0
    neg.b   d1                                          ; 07AB2
loc_07AB4:
    cmpi.b  #$b,d1                                      ; 07AB4
    bcs.b   loc_07AC0                                   ; 07AB8
loc_07ABA:
    subi.w  #$1009,d0                                   ; 07ABA
    rts                                                 ; 07ABE
loc_07AC0:
    add.b   d2,d1                                       ; 07AC0
    cmpi.b  #$e0,d1                                     ; 07AC2
    bcc.b   loc_07ABA                                   ; 07AC6
    addq.w  #$1,a0                                      ; 07AC8
    addq.w  #$8,d0                                      ; 07ACA
    bsr.w   sub_07B0E                                   ; 07ACC
    bra.b   loc_07AAE                                   ; 07AD0

sub_07AD2:
    move.b  (a0),d2                                     ; 07AD2
    move.b  $58(a6),d4                                  ; 07AD4 colisao
    andi.b  #$c0,d4                                     ; 07AD8
    bne.b   sub_07AE8                                   ; 07ADC

sub_07ADE:
    move.w  $18(a6),d2                                  ; 07ADE y
    subi.w  #$e00,d2                                    ; 07AE2
    lsr.w   #$3,d2                                      ; 07AE6

sub_07AE8:
    lea.l   $10c000.l,a0                                ; 07AE8
    move.w  $14(a6),d1                                  ; 07AEE z
    subi.w  #$f80,d1                                    ; 07AF2
    andi.w  #$1f8,d1                                    ; 07AF6
    lsr.w   #$3,d1                                      ; 07AFA
    adda.w  d1,a0                                       ; 07AFC
    move.w  $10(a6),d1                                  ; 07AFE x
    subi.w  #$1000,d1                                   ; 07B02
    andi.w  #$3ff8,d1                                   ; 07B06
    lsl.w   #$3,d1                                      ; 07B0A
    adda.w  d1,a0                                       ; 07B0C

sub_07B0E:
    move.w  #$ff,d1                                     ; 07B0E
    cmp.b   (a0),d1                                     ; 07B12
    bcs.b   loc_07B18                                   ; 07B14
    move.b  (a0),d1                                     ; 07B16
loc_07B18:
    rts                                                 ; 07B18

sub_07B1A:
    bsr.b   sub_07B3A                                   ; 07B1A
    bsr.w   sub_07C06                                   ; 07B1C
    bsr.w   sub_07BC8                                   ; 07B20
    bsr.w   sub_07B8A                                   ; 07B24
    bra.b   loc_07B4C                                   ; 07B28

sub_07B2A:
    bsr.b   sub_07B3A                                   ; 07B2A
    bsr.w   sub_07B8A                                   ; 07B2C
    bsr.w   sub_07BC8                                   ; 07B30
    bsr.w   sub_07C06                                   ; 07B34
    bra.b   loc_07B4C                                   ; 07B38

sub_07B3A:
    move.l  (a7)+,d0                                    ; 07B3A
    move.w  $52(a6),-(a7)                               ; 07B3C
    move.w  $54(a6),-(a7)                               ; 07B40 altura_do_chao
    move.w  $56(a6),-(a7)                               ; 07B44
    move.l  d0,-(a7)                                    ; 07B48
    rts                                                 ; 07B4A
loc_07B4C:
    move.w  $52(a6),d0                                  ; 07B4C
    add.w   $64(a6),d0                                  ; 07B50 espera
    move.w  d0,$10(a6)                                  ; 07B54 x
    move.w  d0,$2c(a6)                                  ; 07B58 x_base
    move.w  $54(a6),d0                                  ; 07B5C altura_do_chao
    add.w   $66(a6),d0                                  ; 07B60 altura_do_degrau
    move.w  d0,$14(a6)                                  ; 07B64 z
    move.w  d0,$30(a6)                                  ; 07B68 z_base
    move.w  $56(a6),d0                                  ; 07B6C
    add.w   $68(a6),d0                                  ; 07B70 caixa
    move.w  d0,$18(a6)                                  ; 07B74 y
    move.w  d0,$34(a6)                                  ; 07B78 y_base
    move.w  (a7)+,$56(a6)                               ; 07B7C
    move.w  (a7)+,$54(a6)                               ; 07B80 altura_do_chao
    move.w  (a7)+,$52(a6)                               ; 07B84
    rts                                                 ; 07B88

sub_07B8A:
    move.w  $5e(a6),d1                                  ; 07B8A
    add.w   $58(a6),d1                                  ; 07B8E colisao
    move.w  d1,$58(a6)                                  ; 07B92 colisao
    jsr     seno_cosseno.l                              ; 07B96 Tabela de seno.
    move.w  d0,d6                                       ; 07B9C
    move.w  d1,d7                                       ; 07B9E
    move.w  $54(a6),d3                                  ; 07BA0 altura_do_chao
    move.w  $56(a6),d4                                  ; 07BA4
    muls.w  d3,d0                                       ; 07BA8
    muls.w  d4,d1                                       ; 07BAA
    sub.l   d1,d0                                       ; 07BAC
    asr.l   #$8,d0                                      ; 07BAE
    move.w  d0,$54(a6)                                  ; 07BB0 altura_do_chao
    move.w  d6,d0                                       ; 07BB4
    move.w  d7,d1                                       ; 07BB6
    muls.w  d4,d0                                       ; 07BB8
    muls.w  d3,d1                                       ; 07BBA
    add.l   d1,d0                                       ; 07BBC
    asr.l   #$8,d0                                      ; 07BBE
    neg.w   d0                                          ; 07BC0
    move.w  d0,$56(a6)                                  ; 07BC2
    rts                                                 ; 07BC6

sub_07BC8:
    move.w  $60(a6),d1                                  ; 07BC8
    add.w   $5a(a6),d1                                  ; 07BCC
    move.w  d1,$5a(a6)                                  ; 07BD0
    jsr     seno_cosseno.l                              ; 07BD4 Tabela de seno.
    move.w  d0,d6                                       ; 07BDA
    move.w  d1,d7                                       ; 07BDC
    move.w  $52(a6),d2                                  ; 07BDE
    move.w  $56(a6),d4                                  ; 07BE2
    muls.w  d2,d0                                       ; 07BE6
    muls.w  d4,d1                                       ; 07BE8
    add.l   d1,d0                                       ; 07BEA
    asr.l   #$8,d0                                      ; 07BEC
    move.w  d0,$52(a6)                                  ; 07BEE
    move.w  d6,d0                                       ; 07BF2
    move.w  d7,d1                                       ; 07BF4
    muls.w  d4,d0                                       ; 07BF6
    muls.w  d2,d1                                       ; 07BF8
    sub.l   d1,d0                                       ; 07BFA
    asr.l   #$8,d0                                      ; 07BFC
    neg.w   d0                                          ; 07BFE
    move.w  d0,$56(a6)                                  ; 07C00
    rts                                                 ; 07C04

sub_07C06:
    move.w  $62(a6),d1                                  ; 07C06
    add.w   $5c(a6),d1                                  ; 07C0A
    move.w  d1,$5c(a6)                                  ; 07C0E
    jsr     seno_cosseno.l                              ; 07C12 Tabela de seno.
    move.w  d0,d6                                       ; 07C18
    move.w  d1,d7                                       ; 07C1A
    move.w  $52(a6),d2                                  ; 07C1C
    move.w  $54(a6),d3                                  ; 07C20 altura_do_chao
    muls.w  d2,d0                                       ; 07C24
    muls.w  d3,d1                                       ; 07C26
    sub.l   d1,d0                                       ; 07C28
    asr.l   #$8,d0                                      ; 07C2A
    move.w  d0,$52(a6)                                  ; 07C2C
    move.w  d6,d0                                       ; 07C30
    move.w  d7,d1                                       ; 07C32
    muls.w  d3,d0                                       ; 07C34
    muls.w  d2,d1                                       ; 07C36
    add.l   d1,d0                                       ; 07C38
    asr.l   #$8,d0                                      ; 07C3A
    move.w  d0,$54(a6)                                  ; 07C3C altura_do_chao
    rts                                                 ; 07C40

sub_07C42:
    move.w  d0,$1c(a6)                                  ; 07C42
    move.w  d0,$10(a6)                                  ; 07C46 x
    move.w  d0,$2c(a6)                                  ; 07C4A x_base
    move.w  d1,$1e(a6)                                  ; 07C4E
    move.w  d1,$14(a6)                                  ; 07C52 z
    move.w  d1,$30(a6)                                  ; 07C56 z_base
    move.w  d2,$20(a6)                                  ; 07C5A
    move.w  d2,$18(a6)                                  ; 07C5E y
    move.w  d2,$34(a6)                                  ; 07C62 y_base

sub_07C66:
    move.w  #$8000,$0.w(a6)                             ; 07C66 flags
    move.l  a1,$2(a6)                                   ; 07C6C manipulador
    move.l  a0,$28(a6)                                  ; 07C70 script
    move.b  d6,$22(a6)                                  ; 07C74 estado
    move.b  d7,$b(a6)                                   ; 07C78 paleta
    clr.b   $23(a6)                                     ; 07C7C passo_do_script
    move.b  #$1,$24(a6)                                 ; 07C80 duracao_do_passo
    movem.l a0-a1,-(a7)                                 ; 07C86
    jsr     aloca_paleta.l                              ; 07C8A Procura ou carrega a paleta +$0B numa das linhas do hardware.
    movem.l (a7)+,a0-a1                                 ; 07C90
    rts                                                 ; 07C94
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 07C96
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71   ; 07CA6
loc_07CB4:
    dc.w    $000F,$FFDC,$000D,$FFDF,$FFF3,$FFEC         ; 07CB4
script_07CC0:
    dc.w    $0004,$0400,$0000,$0000,$0415,$2000,$0000,$0000; 07CC0
    dc.w    $0205,$0800,$0000,$0000,$0205,$0400,$0000   ; 07CD0
loc_07CDE:
    dc.w    $0000,$0414,$0000,$7D5E,$0000,$7D5E,$0000,$7D50; 07CDE
    dc.w    $0000,$7D50,$0000,$7D42                     ; 07CEE
loc_07CF6:
    dc.w    $0000,$7D32,$0000,$82F8,$0000,$82F8,$0000,$82F8; 07CF6
    dc.w    $0000,$82F8,$0000,$8466,$0000,$8480,$0000,$85C6; 07D06
    dc.w    $0000,$8526                                 ; 07D16
loc_07D1A:
    dc.w    $0000,$86A6,$0000,$92EC,$0000,$94E2,$0000,$94E2; 07D1A
    dc.w    $0000,$936E,$4E71,$4E71                     ; 07D2A
