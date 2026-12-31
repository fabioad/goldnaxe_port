* Golden Axe (Sega System 16B): Escolha do ataque por alcance e colisao entre golpe e corpo
* $0A8D0 a $0AEAF
    move.w  d0,$1f0000.l                                ; 0A8D0
    move.w  d1,$1f0002.l                                ; 0A8D6
    cmpi.w  #$46,$eca2.w                                ; 0A8DC
    bcs.b   loc_0A910                                   ; 0A8E2
    move.w  $ec2a.w,d0                                  ; 0A8E4 contador_de_quadros
    move.b  $ed09.w,d1                                  ; 0A8E8
    ror.w   #$1,d1                                      ; 0A8EC
    move.w  d0,d2                                       ; 0A8EE
    andi.w  #$1,d1                                      ; 0A8F0
    andi.w  #$1,d2                                      ; 0A8F4
    cmp.w   d1,d2                                       ; 0A8F8
    beq.b   loc_0A902                                   ; 0A8FA
    move.w  #$0,$6(a6)                                  ; 0A8FC quadro
loc_0A902:
    ror.w   #$1,d0                                      ; 0A902
    ror.w   #$1,d0                                      ; 0A904
    bcc.b   loc_0A910                                   ; 0A906
    andi.w  #$1,d0                                      ; 0A908
    move.b  d0,$a(a6)                                   ; 0A90C
loc_0A910:
    jsr     desenha_base_centro.l                       ; 0A910 Ancora: centro em X e base em Y.
    move.w  $1f0000.l,d1                                ; 0A916
    bset.b  #$3,$0.w(a6)                                ; 0A91C flags
    move.w  #$1,$1f0000.l                               ; 0A922
    move.b  d1,$a(a6)                                   ; 0A92A
    move.w  $1f0006.l,$6(a6)                            ; 0A92E quadro
loc_0A936:
    rts                                                 ; 0A936

* Toca +$3E no segundo passo do script.
toca_som_do_golpe:
    move.b  $3e(a6),d0                                  ; 0A938 som_do_golpe
    beq.b   loc_0A958                                   ; 0A93C
    cmpi.b  #$1,$23(a6)                                 ; 0A93E passo_do_script
    bne.b   loc_0A958                                   ; 0A944
    cmpi.b  #$1,$24(a6)                                 ; 0A946 duracao_do_passo
    bne.b   loc_0A958                                   ; 0A94C
    clr.b   $3e(a6)                                     ; 0A94E som_do_golpe
    jmp     toca_som.l                                  ; 0A952
loc_0A958:
    rts                                                 ; 0A958

* IA: testa os jogadores e devolve em D3 o ataque possivel, ou -1.
ia_escolhe_ataque:
    move.w  #$ffff,d3                                   ; 0A95A
    tst.b   $eccc.w                                     ; 0A95E
    bne.w   loc_0A9F0                                   ; 0A962
    lea.l   $ffffc000.l,a5                              ; 0A966
    tst.b   $0.w(a5)                                    ; 0A96C
    bpl.b   loc_0A97C                                   ; 0A970
    moveq   #$7,d2                                      ; 0A972
    bsr.w   ia_classifica_ataque                        ; 0A974 IA: golpe, sequencia, arremesso ou investida segundo distancia e alvo.
    tst.w   d3                                          ; 0A978
    bpl.b   loc_0A9F0                                   ; 0A97A
loc_0A97C:
    lea.l   $ffffc200.l,a5                              ; 0A97C
    tst.b   $0.w(a5)                                    ; 0A982
    bpl.b   loc_0A9F0                                   ; 0A986
    moveq   #$7,d2                                      ; 0A988
    bra.w   ia_classifica_ataque                        ; 0A98A

* Jogador: testa os inimigos e escolhe o golpe conforme distancia e estado do alvo.
jogador_escolhe_ataque:
    move.w  #$ffff,d3                                   ; 0A98E
    lea.l   $ffffc400.l,a5                              ; 0A992
    moveq   #$1f,d2                                     ; 0A998
loc_0A99A:
    tst.b   $0.w(a5)                                    ; 0A99A
    bpl.b   loc_0A9C6                                   ; 0A99E
    move.w  d2,-(a7)                                    ; 0A9A0
    moveq   #$7,d2                                      ; 0A9A2
    bsr.b   sub_0A9F2                                   ; 0A9A4
    move.w  (a7)+,d2                                    ; 0A9A6
    tst.w   d3                                          ; 0A9A8
    bmi.b   loc_0A9C6                                   ; 0A9AA
    cmpi.w  #$6,d3                                      ; 0A9AC
    bne.b   loc_0A9F0                                   ; 0A9B0
    clr.b   $5b(a5)                                     ; 0A9B2
    cmpi.b  #$4,$ed09.w                                 ; 0A9B6
    bcs.b   loc_0A9F0                                   ; 0A9BC
    move.b  #$1,$5b(a5)                                 ; 0A9BE
    bra.b   loc_0A9F0                                   ; 0A9C4
loc_0A9C6:
    lea.l   $80(a5),a5                                  ; 0A9C6
    dbra    d2,loc_0A99A                                ; 0A9CA
    lea.l   $ffffc200.l,a5                              ; 0A9CE
    tst.b   $ed09.w                                     ; 0A9D4
    beq.b   loc_0A9E0                                   ; 0A9D8
    lea.l   $ffffc000.l,a5                              ; 0A9DA
loc_0A9E0:
    tst.b   $0.w(a5)                                    ; 0A9E0
    bpl.b   loc_0A9EE                                   ; 0A9E4
    moveq   #$7,d2                                      ; 0A9E6
    bsr.b   sub_0A9F2                                   ; 0A9E8
    tst.w   d3                                          ; 0A9EA
    bpl.b   loc_0A9F0                                   ; 0A9EC
loc_0A9EE:
    moveq   #$0,d3                                      ; 0A9EE
loc_0A9F0:
    rts                                                 ; 0A9F0

sub_0A9F2:
    bsr.w   distancia_ate_a_caixa                       ; 0A9F2 Falha se Z >= D2 ou diferenca de chao >= $20; D0 = distancia ate a caixa do alvo.
    tst.w   d3                                          ; 0A9F6
    bpl.b   loc_0A9FC                                   ; 0A9F8
    rts                                                 ; 0A9FA
loc_0A9FC:
    btst.b  #$0,$72(a5)                                 ; 0A9FC
    beq.b   loc_0AA1E                                   ; 0AA02
    cmpi.b  #$2,$7b(a5)                                 ; 0AA04
    bcc.b   loc_0AA1E                                   ; 0AA0A
    moveq   #$0,d3                                      ; 0AA0C
    cmpi.b  #$1,$78(a6)                                 ; 0AA0E
    bne.w   teste_de_alcance                            ; 0AA14
    moveq   #$1,d3                                      ; 0AA18
    bra.w   teste_de_alcance                            ; 0AA1A
loc_0AA1E:
    btst.b  #$4,$72(a5)                                 ; 0AA1E
    beq.b   loc_0AA30                                   ; 0AA24
    moveq   #$4,d3                                      ; 0AA26
    cmpi.w  #$20,d0                                     ; 0AA28
    bcc.w   teste_de_alcance                            ; 0AA2C
loc_0AA30:
    btst.b  #$6,$72(a5)                                 ; 0AA30
    beq.b   loc_0AA4A                                   ; 0AA36
    btst.b  #$6,$73(a6)                                 ; 0AA38 golpes_que_da
    beq.b   loc_0AA4A                                   ; 0AA3E
    moveq   #$6,d3                                      ; 0AA40
    cmpi.w  #$18,d0                                     ; 0AA42
    bcs.w   teste_de_alcance                            ; 0AA46
loc_0AA4A:
    moveq   #$5,d3                                      ; 0AA4A
    cmpi.b  #$4,$7b(a5)                                 ; 0AA4C
    bcc.w   teste_de_alcance                            ; 0AA52
    btst.b  #$2,$72(a5)                                 ; 0AA56
    beq.w   teste_de_alcance                            ; 0AA5C
    moveq   #$2,d3                                      ; 0AA60
    cmpi.b  #$2,$7b(a5)                                 ; 0AA62
    beq.w   teste_de_alcance                            ; 0AA68
    moveq   #$3,d3                                      ; 0AA6C
    btst.b  #$3,$72(a5)                                 ; 0AA6E
    bne.w   teste_de_alcance                            ; 0AA74
    moveq   #$5,d3                                      ; 0AA78
    bra.w   teste_de_alcance                            ; 0AA7A

* IA: golpe, sequencia, arremesso ou investida segundo distancia e alvo.
ia_classifica_ataque:
    bsr.w   distancia_ate_a_caixa                       ; 0AA7E Falha se Z >= D2 ou diferenca de chao >= $20; D0 = distancia ate a caixa do alvo.
    tst.w   d3                                          ; 0AA82
    bpl.b   loc_0AA88                                   ; 0AA84
    rts                                                 ; 0AA86
loc_0AA88:
    btst.b  #$0,$73(a6)                                 ; 0AA88 golpes_que_da
    beq.b   loc_0AAAA                                   ; 0AA8E
    cmpi.b  #$2,$7b(a5)                                 ; 0AA90
    bcc.b   loc_0AAAA                                   ; 0AA96
    moveq   #$0,d3                                      ; 0AA98
    cmpi.b  #$1,$78(a6)                                 ; 0AA9A
    bne.w   teste_de_alcance                            ; 0AAA0
    moveq   #$1,d3                                      ; 0AAA4
    bra.w   teste_de_alcance                            ; 0AAA6
loc_0AAAA:
    btst.b  #$4,$73(a6)                                 ; 0AAAA golpes_que_da
    beq.b   loc_0AABC                                   ; 0AAB0
    moveq   #$4,d3                                      ; 0AAB2
    cmpi.w  #$20,d0                                     ; 0AAB4
    bcc.w   teste_de_alcance                            ; 0AAB8
loc_0AABC:
    btst.b  #$6,$73(a6)                                 ; 0AABC golpes_que_da
    beq.b   loc_0AAD6                                   ; 0AAC2
    btst.b  #$6,$72(a5)                                 ; 0AAC4
    beq.b   loc_0AAD6                                   ; 0AACA
    moveq   #$6,d3                                      ; 0AACC
    cmpi.w  #$18,d0                                     ; 0AACE
    bcs.w   teste_de_alcance                            ; 0AAD2
loc_0AAD6:
    moveq   #$5,d3                                      ; 0AAD6
    cmpi.b  #$4,$7b(a5)                                 ; 0AAD8
    bcc.w   teste_de_alcance                            ; 0AADE
    btst.b  #$2,$73(a6)                                 ; 0AAE2 golpes_que_da
    beq.w   teste_de_alcance                            ; 0AAE8
    moveq   #$2,d3                                      ; 0AAEC
    cmpi.b  #$2,$7b(a5)                                 ; 0AAEE
    beq.w   teste_de_alcance                            ; 0AAF4
    moveq   #$3,d3                                      ; 0AAF8
    btst.b  #$3,$73(a6)                                 ; 0AAFA golpes_que_da
    bne.w   teste_de_alcance                            ; 0AB00
    moveq   #$5,d3                                      ; 0AB04
    bra.w   teste_de_alcance                            ; 0AB06

* Falha se Z >= D2 ou diferenca de chao >= $20; D0 = distancia ate a caixa do alvo.
distancia_ate_a_caixa:
    moveq   #$0,d3                                      ; 0AB0A
    tst.b   $7b(a5)                                     ; 0AB0C
    bmi.b   loc_0AB54                                   ; 0AB10
    move.w  $68(a5),d0                                  ; 0AB12
    beq.b   loc_0AB54                                   ; 0AB16
    move.w  $30(a5),d1                                  ; 0AB18
    sub.w   $30(a6),d1                                  ; 0AB1C z_base
    bpl.b   loc_0AB24                                   ; 0AB20
    neg.w   d1                                          ; 0AB22
loc_0AB24:
    cmp.w   d2,d1                                       ; 0AB24
    bcc.b   loc_0AB54                                   ; 0AB26
    move.w  $54(a5),d1                                  ; 0AB28
    sub.w   $54(a6),d1                                  ; 0AB2C altura_do_chao
    bpl.b   loc_0AB34                                   ; 0AB30
    neg.w   d1                                          ; 0AB32
loc_0AB34:
    cmpi.w  #$20,d1                                     ; 0AB34
    bcc.b   loc_0AB54                                   ; 0AB38
    sub.w   $2c(a6),d0                                  ; 0AB3A x_base
    btst.b  #$7,$c(a6)                                  ; 0AB3E direcao(b7)/costas(b4)
    beq.b   loc_0AB4E                                   ; 0AB44
    move.w  $2c(a6),d0                                  ; 0AB46 x_base
    sub.w   $6a(a5),d0                                  ; 0AB4A
loc_0AB4E:
    tst.w   d0                                          ; 0AB4E
    bpl.w   loc_0AB56                                   ; 0AB50
loc_0AB54:
    moveq   #-$1,d3                                     ; 0AB54
loc_0AB56:
    rts                                                 ; 0AB56

* Usa os dois circuitos 315-5250 em $1F0000 e $1E0000 para o quadro que acerta.
teste_de_alcance:
    move.w  d3,d0                                       ; 0AB58
    add.w   d0,d0                                       ; 0AB5A
    add.w   d0,d0                                       ; 0AB5C
    movea.l (a1,d0.w),a0                                ; 0AB5E
    moveq   #$0,d0                                      ; 0AB62
    move.b  -$5(a0),d0                                  ; 0AB64
    move.w  d0,$1f0000.l                                ; 0AB68
    move.w  #$c,$1f0002.l                               ; 0AB6E
    move.w  $1f0006.l,d0                                ; 0AB76
    move.w  $4(a0,d0.w),d0                              ; 0AB7C
    move.b  -$4(a0),d4                                  ; 0AB80
    move.b  -$3(a0),d5                                  ; 0AB84
    move.b  -$2(a0),d6                                  ; 0AB88
    move.b  -$1(a0),d7                                  ; 0AB8C
    ext.w   d4                                          ; 0AB90
    ext.w   d5                                          ; 0AB92
    ext.w   d6                                          ; 0AB94
    ext.w   d7                                          ; 0AB96
    btst.b  #$7,$c(a6)                                  ; 0AB98 direcao(b7)/costas(b4)
    beq.b   loc_0ABA8                                   ; 0AB9E
    neg.w   d0                                          ; 0ABA0
    neg.w   d4                                          ; 0ABA2
    neg.w   d5                                          ; 0ABA4
    exg     d4,d5                                       ; 0ABA6
loc_0ABA8:
    add.w   $10(a6),d4                                  ; 0ABA8 x
    add.w   d0,d4                                       ; 0ABAC
    add.w   $10(a6),d5                                  ; 0ABAE x
    add.w   d0,d5                                       ; 0ABB2
    add.w   $18(a6),d6                                  ; 0ABB4 y
    add.w   $18(a6),d7                                  ; 0ABB8 y
    lea.l   $1e0000.l,a0                                ; 0ABBC
    clr.w   $8(a0)                                      ; 0ABC2
    move.w  $6a(a5),d0                                  ; 0ABC6
    sub.w   $68(a5),d0                                  ; 0ABCA
    asr.w   #$1,d0                                      ; 0ABCE
    sub.w   d0,d4                                       ; 0ABD0
    add.w   d0,d5                                       ; 0ABD2
    add.w   $68(a5),d0                                  ; 0ABD4
    move.w  d4,$2(a0)                                   ; 0ABD8
    move.w  d5,$0.w(a0)                                 ; 0ABDC
    move.w  d0,$4(a0)                                   ; 0ABE0
    move.w  $6e(a5),d0                                  ; 0ABE4
    sub.w   $6c(a5),d0                                  ; 0ABE8
    asr.w   #$1,d0                                      ; 0ABEC
    sub.w   d0,d6                                       ; 0ABEE
    add.w   d0,d7                                       ; 0ABF0
    add.w   $6c(a5),d0                                  ; 0ABF2
    move.w  d6,$2(a0)                                   ; 0ABF6
    move.w  d7,$0.w(a0)                                 ; 0ABFA
    move.w  d0,$4(a0)                                   ; 0ABFE
    move.w  $8(a0),d0                                   ; 0AC02
    andi.w  #$3,d0                                      ; 0AC06
    cmpi.w  #$3,d0                                      ; 0AC0A
    bne.w   loc_0AC4C                                   ; 0AC0E
    cmpi.w  #$6,d3                                      ; 0AC12
    bne.b   loc_0AC4A                                   ; 0AC16
    btst.b  #$7,$73(a6)                                 ; 0AC18 golpes_que_da
    bne.b   loc_0AC4A                                   ; 0AC1E
    moveq   #$7,d0                                      ; 0AC20
    add.b   $71(a6),d0                                  ; 0AC22
    move.b  d0,$79(a5)                                  ; 0AC26
    move.w  $10(a6),$2c(a5)                             ; 0AC2A x
    move.w  $14(a6),$30(a5)                             ; 0AC30 z
    bclr.b  #$7,$c(a5)                                  ; 0AC36
    btst.b  #$7,$c(a6)                                  ; 0AC3C direcao(b7)/costas(b4)
    bne.b   loc_0AC4A                                   ; 0AC42
    bset.b  #$7,$c(a5)                                  ; 0AC44
loc_0AC4A:
    rts                                                 ; 0AC4A
loc_0AC4C:
    moveq   #-$1,d3                                     ; 0AC4C
    rts                                                 ; 0AC4E

sub_0AC50:
    move.b  -$4(a0),d4                                  ; 0AC50
    move.b  -$3(a0),d5                                  ; 0AC54
    move.b  -$2(a0),d6                                  ; 0AC58
    move.b  -$1(a0),d7                                  ; 0AC5C
    ext.w   d4                                          ; 0AC60
    ext.w   d5                                          ; 0AC62
    ext.w   d6                                          ; 0AC64
    ext.w   d7                                          ; 0AC66
    btst.b  #$7,$c(a6)                                  ; 0AC68 direcao(b7)/costas(b4)
    beq.b   loc_0AC76                                   ; 0AC6E
    neg.w   d4                                          ; 0AC70
    neg.w   d5                                          ; 0AC72
    exg     d4,d5                                       ; 0AC74
loc_0AC76:
    add.w   $10(a6),d4                                  ; 0AC76 x
    add.w   $10(a6),d5                                  ; 0AC7A x
    add.w   $18(a6),d6                                  ; 0AC7E y
    add.w   $18(a6),d7                                  ; 0AC82 y
    move.b  -$8(a0),$76(a6)                             ; 0AC86
    move.b  -$7(a0),$77(a6)                             ; 0AC8C
    rts                                                 ; 0AC92

sub_0AC94:
    move.w  #$ffff,d3                                   ; 0AC94
    tst.b   $eccc.w                                     ; 0AC98
    bne.w   loc_0A9F0                                   ; 0AC9C
    lea.l   $ffffc000.l,a5                              ; 0ACA0
    tst.b   $0.w(a5)                                    ; 0ACA6
    bpl.b   loc_0ACBC                                   ; 0ACAA
    tst.b   $7b(a5)                                     ; 0ACAC
    bmi.b   loc_0ACBC                                   ; 0ACB0
    moveq   #$7,d2                                      ; 0ACB2
    bsr.b   sub_0ACD4                                   ; 0ACB4
    tst.w   d3                                          ; 0ACB6
    bpl.w   loc_0A9F0                                   ; 0ACB8
loc_0ACBC:
    lea.l   $ffffc200.l,a5                              ; 0ACBC
    tst.b   $0.w(a5)                                    ; 0ACC2
    bpl.w   loc_0A9F0                                   ; 0ACC6
    tst.b   $7b(a5)                                     ; 0ACCA
    bmi.w   loc_0A9F0                                   ; 0ACCE
    moveq   #$7,d2                                      ; 0ACD2

sub_0ACD4:
    moveq   #$0,d3                                      ; 0ACD4
    tst.b   $7b(a5)                                     ; 0ACD6
    bmi.b   loc_0AD22                                   ; 0ACDA
    move.w  $68(a5),d0                                  ; 0ACDC
    beq.b   loc_0AD22                                   ; 0ACE0
    move.w  $30(a5),d1                                  ; 0ACE2
    sub.w   $30(a6),d1                                  ; 0ACE6 z_base
    bpl.b   loc_0ACEE                                   ; 0ACEA
    neg.w   d1                                          ; 0ACEC
loc_0ACEE:
    cmp.w   d2,d1                                       ; 0ACEE
    bcc.b   loc_0AD22                                   ; 0ACF0
    move.w  $54(a5),d1                                  ; 0ACF2
    sub.w   $54(a6),d1                                  ; 0ACF6 altura_do_chao
    bpl.b   loc_0ACFE                                   ; 0ACFA
    neg.w   d1                                          ; 0ACFC
loc_0ACFE:
    cmpi.w  #$20,d1                                     ; 0ACFE
    bcc.b   loc_0AD22                                   ; 0AD02
    sub.w   $2c(a6),d0                                  ; 0AD04 x_base
    btst.b  #$7,$c(a6)                                  ; 0AD08 direcao(b7)/costas(b4)
    bne.b   loc_0AD18                                   ; 0AD0E
    move.w  $2c(a6),d0                                  ; 0AD10 x_base
    sub.w   $6a(a5),d0                                  ; 0AD14
loc_0AD18:
    tst.w   d0                                          ; 0AD18
    bmi.b   loc_0AD22                                   ; 0AD1A
    cmpi.w  #$40,d0                                     ; 0AD1C
    bcs.b   loc_0AD24                                   ; 0AD20
loc_0AD22:
    moveq   #-$1,d3                                     ; 0AD22
loc_0AD24:
    rts                                                 ; 0AD24

* Colisao golpe contra corpo; escreve +$79 no alvo.
aplica_golpe:
    movea.l $28(a6),a0                                  ; 0AD26 script
    move.b  -$5(a0),d0                                  ; 0AD2A
    bmi.w   loc_0AEAC                                   ; 0AD2E
    cmp.b   $23(a6),d0                                  ; 0AD32 passo_do_script
    bne.w   loc_0AEAC                                   ; 0AD36
    bsr.w   sub_0AC50                                   ; 0AD3A
    moveq   #$0,d0                                      ; 0AD3E
    lea.l   $ffffc400.l,a5                              ; 0AD40
    moveq   #$1f,d2                                     ; 0AD46
    moveq   #$0,d3                                      ; 0AD48
loc_0AD4A:
    tst.b   $0.w(a5)                                    ; 0AD4A
    bpl.b   loc_0AD7E                                   ; 0AD4E
    move.w  d2,-(a7)                                    ; 0AD50
    move.w  #$7,d2                                      ; 0AD52
    tst.b   $1(a5)                                      ; 0AD56
    beq.b   loc_0AD60                                   ; 0AD5A
    move.b  $1(a5),d2                                   ; 0AD5C
loc_0AD60:
    bsr.w   sub_0AE10                                   ; 0AD60
    move.w  (a7)+,d2                                    ; 0AD64
    tst.w   d0                                          ; 0AD66
    beq.b   loc_0AD7E                                   ; 0AD68
    addq.w  #$1,d3                                      ; 0AD6A
    clr.b   $5b(a5)                                     ; 0AD6C
    cmpi.b  #$4,$ed09.w                                 ; 0AD70
    bcs.b   loc_0AD7E                                   ; 0AD76
    move.b  #$1,$5b(a5)                                 ; 0AD78
loc_0AD7E:
    lea.l   $80(a5),a5                                  ; 0AD7E
    dbra    d2,loc_0AD4A                                ; 0AD82
    lea.l   $ffffc200.l,a5                              ; 0AD86
    cmpi.b  #$4,$ed09.w                                 ; 0AD8C
    bcs.b   loc_0AD9A                                   ; 0AD92
    lea.l   $ffffc000.l,a5                              ; 0AD94
loc_0AD9A:
    tst.b   $0.w(a5)                                    ; 0AD9A
    bpl.b   loc_0ADAE                                   ; 0AD9E
    move.w  #$7,d2                                      ; 0ADA0
    bsr.w   sub_0AE10                                   ; 0ADA4
    tst.w   d0                                          ; 0ADA8
    beq.b   loc_0ADAE                                   ; 0ADAA
    addq.w  #$1,d3                                      ; 0ADAC
loc_0ADAE:
    move.w  d3,d0                                       ; 0ADAE
    rts                                                 ; 0ADB0

sub_0ADB2:
    tst.b   $eccc.w                                     ; 0ADB2
    bne.w   loc_0AEAC                                   ; 0ADB6
    movea.l $28(a6),a0                                  ; 0ADBA script
    move.b  -$5(a0),d0                                  ; 0ADBE
    bmi.w   loc_0AEAC                                   ; 0ADC2
    cmp.b   $23(a6),d0                                  ; 0ADC6 passo_do_script
    bne.w   loc_0AEAC                                   ; 0ADCA
    bsr.w   sub_0AC50                                   ; 0ADCE
    moveq   #$0,d0                                      ; 0ADD2
    moveq   #$0,d3                                      ; 0ADD4
    lea.l   $ffffc000.l,a5                              ; 0ADD6
    tst.b   $0.w(a5)                                    ; 0ADDC
    bpl.w   loc_0ADF2                                   ; 0ADE0
    move.w  #$7,d2                                      ; 0ADE4
    bsr.w   sub_0AE10                                   ; 0ADE8
    tst.w   d0                                          ; 0ADEC
    beq.b   loc_0ADF2                                   ; 0ADEE
    addq.w  #$1,d3                                      ; 0ADF0
loc_0ADF2:
    lea.l   $ffffc200.l,a5                              ; 0ADF2
    tst.b   $0.w(a5)                                    ; 0ADF8
    bpl.b   loc_0AE0C                                   ; 0ADFC
    move.w  #$7,d2                                      ; 0ADFE
    bsr.w   sub_0AE10                                   ; 0AE02
    tst.w   d0                                          ; 0AE06
    beq.b   loc_0AE0C                                   ; 0AE08
    addq.w  #$1,d3                                      ; 0AE0A
loc_0AE0C:
    move.w  d3,d0                                       ; 0AE0C
    rts                                                 ; 0AE0E

sub_0AE10:
    tst.b   $7b(a5)                                     ; 0AE10
    bmi.w   loc_0AEAC                                   ; 0AE14
    move.w  $68(a5),d0                                  ; 0AE18
    beq.w   loc_0AEAC                                   ; 0AE1C
    move.w  $30(a5),d1                                  ; 0AE20
    sub.w   $30(a6),d1                                  ; 0AE24 z_base
    bpl.b   loc_0AE2C                                   ; 0AE28
    neg.w   d1                                          ; 0AE2A
loc_0AE2C:
    cmp.w   d2,d1                                       ; 0AE2C
    bcc.w   loc_0AEAC                                   ; 0AE2E
    lea.l   $1f1000.l,a0                                ; 0AE32
    clr.w   $8(a0)                                      ; 0AE38
    move.w  $6a(a5),d0                                  ; 0AE3C
    sub.w   $68(a5),d0                                  ; 0AE40
    asr.w   #$1,d0                                      ; 0AE44
    sub.w   d0,d4                                       ; 0AE46
    add.w   d0,d5                                       ; 0AE48
    add.w   $68(a5),d0                                  ; 0AE4A
    move.w  d4,$2(a0)                                   ; 0AE4E
    move.w  d5,$0.w(a0)                                 ; 0AE52
    move.w  d0,$4(a0)                                   ; 0AE56
    move.w  $6e(a5),d0                                  ; 0AE5A
    sub.w   $6c(a5),d0                                  ; 0AE5E
    asr.w   #$1,d0                                      ; 0AE62
    sub.w   d0,d6                                       ; 0AE64
    add.w   d0,d7                                       ; 0AE66
    add.w   $6c(a5),d0                                  ; 0AE68
    move.w  d6,$2(a0)                                   ; 0AE6C
    move.w  d7,$0.w(a0)                                 ; 0AE70
    move.w  d0,$4(a0)                                   ; 0AE74
    move.w  $8(a0),d0                                   ; 0AE78
    andi.w  #$3,d0                                      ; 0AE7C
    cmpi.w  #$3,d0                                      ; 0AE80
    bne.w   loc_0AEAC                                   ; 0AE84
    move.b  $76(a6),$79(a5)                             ; 0AE88
    move.b  $77(a6),$7a(a5)                             ; 0AE8E
    bclr.b  #$7,$c(a5)                                  ; 0AE94
    btst.b  #$7,$c(a6)                                  ; 0AE9A direcao(b7)/costas(b4)
    bne.b   loc_0AEA8                                   ; 0AEA0
    bset.b  #$7,$c(a5)                                  ; 0AEA2
loc_0AEA8:
    moveq   #$1,d0                                      ; 0AEA8
    rts                                                 ; 0AEAA
loc_0AEAC:
    moveq   #$0,d0                                      ; 0AEAC
    rts                                                 ; 0AEAE
