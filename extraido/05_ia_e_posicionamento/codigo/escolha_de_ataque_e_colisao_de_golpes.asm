; ====================================================================================================
; Golden Axe (Sega System 16B) - Escolha do ataque por alcance e colisao entre golpe e corpo
; ROM do 68000: $0A8D0 a $0AEAF
; A6 = objeto em execucao; campos e variaveis identificados aparecem nos comentarios.
; ====================================================================================================
    move.w  d0, $1f0000.l                           ; 0A8D0  33c0001f0000
    move.w  d1, $1f0002.l                           ; 0A8D6  33c1001f0002
    cmpi.w  #$46, $eca2.w                           ; 0A8DC  0c780046eca2
    bcs.b   loc_0A910                               ; 0A8E2  652c
    move.w  $ec2a.w, d0                             ; 0A8E4  3038ec2a  contador_de_quadros
    move.b  $ed09.w, d1                             ; 0A8E8  1238ed09
    ror.w   #$1, d1                                 ; 0A8EC  e259
    move.w  d0, d2                                  ; 0A8EE  3400
    andi.w  #$1, d1                                 ; 0A8F0  02410001
    andi.w  #$1, d2                                 ; 0A8F4  02420001
    cmp.w   d1, d2                                  ; 0A8F8  b441
    beq.b   loc_0A902                               ; 0A8FA  6706
    move.w  #$0, $6(a6)                             ; 0A8FC  3d7c00000006  quadro
loc_0A902:
    ror.w   #$1, d0                                 ; 0A902  e258
    ror.w   #$1, d0                                 ; 0A904  e258
    bcc.b   loc_0A910                               ; 0A906  6408
    andi.w  #$1, d0                                 ; 0A908  02400001
    move.b  d0, $a(a6)                              ; 0A90C  1d40000a
loc_0A910:
    jsr     desenha_base_centro                     ; 0A910  4eb9000041fa  Ancora: centro em X e base em Y.
    move.w  $1f0000.l, d1                           ; 0A916  3239001f0000
    bset.b  #$3, $0(a6)                             ; 0A91C  08ee00030000  flags
    move.w  #$1, $1f0000.l                          ; 0A922  33fc0001001f0000
    move.b  d1, $a(a6)                              ; 0A92A  1d41000a
    move.w  $1f0006.l, $6(a6)                       ; 0A92E  3d79001f00060006  quadro
loc_0A936:
    rts                                             ; 0A936  4e75

; --------------------------------------------------------------------------------
; Toca +$3E no segundo passo do script.
toca_som_do_golpe:
    move.b  $3e(a6), d0                             ; 0A938  102e003e  som_do_golpe
    beq.b   loc_0A958                               ; 0A93C  671a
    cmpi.b  #$1, $23(a6)                            ; 0A93E  0c2e00010023  passo_do_script
    bne.b   loc_0A958                               ; 0A944  6612
    cmpi.b  #$1, $24(a6)                            ; 0A946  0c2e00010024  duracao_do_passo
    bne.b   loc_0A958                               ; 0A94C  660a
    clr.b   $3e(a6)                                 ; 0A94E  422e003e  som_do_golpe
    jmp     toca_som                                ; 0A952  4ef900003616
loc_0A958:
    rts                                             ; 0A958  4e75

; --------------------------------------------------------------------------------
; IA: testa os jogadores e devolve em D3 o ataque possivel, ou -1.
ia_escolhe_ataque:
    move.w  #$ffff, d3                              ; 0A95A  363cffff
    tst.b   $eccc.w                                 ; 0A95E  4a38eccc
    bne.w   loc_0A9F0                               ; 0A962  6600008c
    lea.l   $ffffc000.l, a5                         ; 0A966  4bf9ffffc000
    tst.b   $0(a5)                                  ; 0A96C  4a2d0000
    bpl.b   loc_0A97C                               ; 0A970  6a0a
    moveq   #$7, d2                                 ; 0A972  7407
    bsr.w   ia_classifica_ataque                    ; 0A974  61000108  IA: golpe, sequencia, arremesso ou investida segundo distancia e alvo.
    tst.w   d3                                      ; 0A978  4a43
    bpl.b   loc_0A9F0                               ; 0A97A  6a74
loc_0A97C:
    lea.l   $ffffc200.l, a5                         ; 0A97C  4bf9ffffc200
    tst.b   $0(a5)                                  ; 0A982  4a2d0000
    bpl.b   loc_0A9F0                               ; 0A986  6a68
    moveq   #$7, d2                                 ; 0A988  7407
    bra.w   ia_classifica_ataque                    ; 0A98A  600000f2

; --------------------------------------------------------------------------------
; Jogador: testa os inimigos e escolhe o golpe conforme distancia e estado do alvo.
jogador_escolhe_ataque:
    move.w  #$ffff, d3                              ; 0A98E  363cffff
    lea.l   $ffffc400.l, a5                         ; 0A992  4bf9ffffc400
    moveq   #$1f, d2                                ; 0A998  741f
loc_0A99A:
    tst.b   $0(a5)                                  ; 0A99A  4a2d0000
    bpl.b   loc_0A9C6                               ; 0A99E  6a26
    move.w  d2, -(a7)                               ; 0A9A0  3f02
    moveq   #$7, d2                                 ; 0A9A2  7407
    bsr.b   sub_0A9F2                               ; 0A9A4  614c
    move.w  (a7)+, d2                               ; 0A9A6  341f
    tst.w   d3                                      ; 0A9A8  4a43
    bmi.b   loc_0A9C6                               ; 0A9AA  6b1a
    cmpi.w  #$6, d3                                 ; 0A9AC  0c430006
    bne.b   loc_0A9F0                               ; 0A9B0  663e
    clr.b   $5b(a5)                                 ; 0A9B2  422d005b
    cmpi.b  #$4, $ed09.w                            ; 0A9B6  0c380004ed09
    bcs.b   loc_0A9F0                               ; 0A9BC  6532
    move.b  #$1, $5b(a5)                            ; 0A9BE  1b7c0001005b
    bra.b   loc_0A9F0                               ; 0A9C4  602a
loc_0A9C6:
    lea.l   $80(a5), a5                             ; 0A9C6  4bed0080
    dbra    d2, loc_0A99A                           ; 0A9CA  51caffce
    lea.l   $ffffc200.l, a5                         ; 0A9CE  4bf9ffffc200
    tst.b   $ed09.w                                 ; 0A9D4  4a38ed09
    beq.b   loc_0A9E0                               ; 0A9D8  6706
    lea.l   $ffffc000.l, a5                         ; 0A9DA  4bf9ffffc000
loc_0A9E0:
    tst.b   $0(a5)                                  ; 0A9E0  4a2d0000
    bpl.b   loc_0A9EE                               ; 0A9E4  6a08
    moveq   #$7, d2                                 ; 0A9E6  7407
    bsr.b   sub_0A9F2                               ; 0A9E8  6108
    tst.w   d3                                      ; 0A9EA  4a43
    bpl.b   loc_0A9F0                               ; 0A9EC  6a02
loc_0A9EE:
    moveq   #$0, d3                                 ; 0A9EE  7600
loc_0A9F0:
    rts                                             ; 0A9F0  4e75

; --------------------------------------------------------------------------------
sub_0A9F2:
    bsr.w   distancia_ate_a_caixa                   ; 0A9F2  61000116  Falha se Z >= D2 ou diferenca de chao >= $20; D0 = distancia ate a caixa do alvo.
    tst.w   d3                                      ; 0A9F6  4a43
    bpl.b   loc_0A9FC                               ; 0A9F8  6a02
    rts                                             ; 0A9FA  4e75
loc_0A9FC:
    btst.b  #$0, $72(a5)                            ; 0A9FC  082d00000072
    beq.b   loc_0AA1E                               ; 0AA02  671a
    cmpi.b  #$2, $7b(a5)                            ; 0AA04  0c2d0002007b
    bcc.b   loc_0AA1E                               ; 0AA0A  6412
    moveq   #$0, d3                                 ; 0AA0C  7600
    cmpi.b  #$1, $78(a6)                            ; 0AA0E  0c2e00010078
    bne.w   teste_de_alcance                        ; 0AA14  66000142
    moveq   #$1, d3                                 ; 0AA18  7601
    bra.w   teste_de_alcance                        ; 0AA1A  6000013c
loc_0AA1E:
    btst.b  #$4, $72(a5)                            ; 0AA1E  082d00040072
    beq.b   loc_0AA30                               ; 0AA24  670a
    moveq   #$4, d3                                 ; 0AA26  7604
    cmpi.w  #$20, d0                                ; 0AA28  0c400020
    bcc.w   teste_de_alcance                        ; 0AA2C  6400012a
loc_0AA30:
    btst.b  #$6, $72(a5)                            ; 0AA30  082d00060072
    beq.b   loc_0AA4A                               ; 0AA36  6712
    btst.b  #$6, $73(a6)                            ; 0AA38  082e00060073  golpes_que_da
    beq.b   loc_0AA4A                               ; 0AA3E  670a
    moveq   #$6, d3                                 ; 0AA40  7606
    cmpi.w  #$18, d0                                ; 0AA42  0c400018
    bcs.w   teste_de_alcance                        ; 0AA46  65000110
loc_0AA4A:
    moveq   #$5, d3                                 ; 0AA4A  7605
    cmpi.b  #$4, $7b(a5)                            ; 0AA4C  0c2d0004007b
    bcc.w   teste_de_alcance                        ; 0AA52  64000104
    btst.b  #$2, $72(a5)                            ; 0AA56  082d00020072
    beq.w   teste_de_alcance                        ; 0AA5C  670000fa
    moveq   #$2, d3                                 ; 0AA60  7602
    cmpi.b  #$2, $7b(a5)                            ; 0AA62  0c2d0002007b
    beq.w   teste_de_alcance                        ; 0AA68  670000ee
    moveq   #$3, d3                                 ; 0AA6C  7603
    btst.b  #$3, $72(a5)                            ; 0AA6E  082d00030072
    bne.w   teste_de_alcance                        ; 0AA74  660000e2
    moveq   #$5, d3                                 ; 0AA78  7605
    bra.w   teste_de_alcance                        ; 0AA7A  600000dc

; --------------------------------------------------------------------------------
; IA: golpe, sequencia, arremesso ou investida segundo distancia e alvo.
ia_classifica_ataque:
    bsr.w   distancia_ate_a_caixa                   ; 0AA7E  6100008a  Falha se Z >= D2 ou diferenca de chao >= $20; D0 = distancia ate a caixa do alvo.
    tst.w   d3                                      ; 0AA82  4a43
    bpl.b   loc_0AA88                               ; 0AA84  6a02
    rts                                             ; 0AA86  4e75
loc_0AA88:
    btst.b  #$0, $73(a6)                            ; 0AA88  082e00000073  golpes_que_da
    beq.b   loc_0AAAA                               ; 0AA8E  671a
    cmpi.b  #$2, $7b(a5)                            ; 0AA90  0c2d0002007b
    bcc.b   loc_0AAAA                               ; 0AA96  6412
    moveq   #$0, d3                                 ; 0AA98  7600
    cmpi.b  #$1, $78(a6)                            ; 0AA9A  0c2e00010078
    bne.w   teste_de_alcance                        ; 0AAA0  660000b6
    moveq   #$1, d3                                 ; 0AAA4  7601
    bra.w   teste_de_alcance                        ; 0AAA6  600000b0
loc_0AAAA:
    btst.b  #$4, $73(a6)                            ; 0AAAA  082e00040073  golpes_que_da
    beq.b   loc_0AABC                               ; 0AAB0  670a
    moveq   #$4, d3                                 ; 0AAB2  7604
    cmpi.w  #$20, d0                                ; 0AAB4  0c400020
    bcc.w   teste_de_alcance                        ; 0AAB8  6400009e
loc_0AABC:
    btst.b  #$6, $73(a6)                            ; 0AABC  082e00060073  golpes_que_da
    beq.b   loc_0AAD6                               ; 0AAC2  6712
    btst.b  #$6, $72(a5)                            ; 0AAC4  082d00060072
    beq.b   loc_0AAD6                               ; 0AACA  670a
    moveq   #$6, d3                                 ; 0AACC  7606
    cmpi.w  #$18, d0                                ; 0AACE  0c400018
    bcs.w   teste_de_alcance                        ; 0AAD2  65000084
loc_0AAD6:
    moveq   #$5, d3                                 ; 0AAD6  7605
    cmpi.b  #$4, $7b(a5)                            ; 0AAD8  0c2d0004007b
    bcc.w   teste_de_alcance                        ; 0AADE  64000078
    btst.b  #$2, $73(a6)                            ; 0AAE2  082e00020073  golpes_que_da
    beq.w   teste_de_alcance                        ; 0AAE8  6700006e
    moveq   #$2, d3                                 ; 0AAEC  7602
    cmpi.b  #$2, $7b(a5)                            ; 0AAEE  0c2d0002007b
    beq.w   teste_de_alcance                        ; 0AAF4  67000062
    moveq   #$3, d3                                 ; 0AAF8  7603
    btst.b  #$3, $73(a6)                            ; 0AAFA  082e00030073  golpes_que_da
    bne.w   teste_de_alcance                        ; 0AB00  66000056
    moveq   #$5, d3                                 ; 0AB04  7605
    bra.w   teste_de_alcance                        ; 0AB06  60000050

; --------------------------------------------------------------------------------
; Falha se Z >= D2 ou diferenca de chao >= $20; D0 = distancia ate a caixa do alvo.
distancia_ate_a_caixa:
    moveq   #$0, d3                                 ; 0AB0A  7600
    tst.b   $7b(a5)                                 ; 0AB0C  4a2d007b
    bmi.b   loc_0AB54                               ; 0AB10  6b42
    move.w  $68(a5), d0                             ; 0AB12  302d0068
    beq.b   loc_0AB54                               ; 0AB16  673c
    move.w  $30(a5), d1                             ; 0AB18  322d0030
    sub.w   $30(a6), d1                             ; 0AB1C  926e0030  z_base
    bpl.b   loc_0AB24                               ; 0AB20  6a02
    neg.w   d1                                      ; 0AB22  4441
loc_0AB24:
    cmp.w   d2, d1                                  ; 0AB24  b242
    bcc.b   loc_0AB54                               ; 0AB26  642c
    move.w  $54(a5), d1                             ; 0AB28  322d0054
    sub.w   $54(a6), d1                             ; 0AB2C  926e0054  altura_do_chao
    bpl.b   loc_0AB34                               ; 0AB30  6a02
    neg.w   d1                                      ; 0AB32  4441
loc_0AB34:
    cmpi.w  #$20, d1                                ; 0AB34  0c410020
    bcc.b   loc_0AB54                               ; 0AB38  641a
    sub.w   $2c(a6), d0                             ; 0AB3A  906e002c  x_base
    btst.b  #$7, $c(a6)                             ; 0AB3E  082e0007000c  direcao(b7)/costas(b4)
    beq.b   loc_0AB4E                               ; 0AB44  6708
    move.w  $2c(a6), d0                             ; 0AB46  302e002c  x_base
    sub.w   $6a(a5), d0                             ; 0AB4A  906d006a
loc_0AB4E:
    tst.w   d0                                      ; 0AB4E  4a40
    bpl.w   loc_0AB56                               ; 0AB50  6a000004
loc_0AB54:
    moveq   #$ff, d3                                ; 0AB54  76ff
loc_0AB56:
    rts                                             ; 0AB56  4e75

; --------------------------------------------------------------------------------
; Usa os dois circuitos 315-5250 em $1F0000 e $1E0000 para o quadro que acerta.
teste_de_alcance:
    move.w  d3, d0                                  ; 0AB58  3003
    add.w   d0, d0                                  ; 0AB5A  d040
    add.w   d0, d0                                  ; 0AB5C  d040
    movea.l (a1, d0.w), a0                          ; 0AB5E  20710000
    moveq   #$0, d0                                 ; 0AB62  7000
    move.b  -$5(a0), d0                             ; 0AB64  1028fffb
    move.w  d0, $1f0000.l                           ; 0AB68  33c0001f0000
    move.w  #$c, $1f0002.l                          ; 0AB6E  33fc000c001f0002
    move.w  $1f0006.l, d0                           ; 0AB76  3039001f0006
    move.w  $4(a0, d0.w), d0                        ; 0AB7C  30300004
    move.b  -$4(a0), d4                             ; 0AB80  1828fffc
    move.b  -$3(a0), d5                             ; 0AB84  1a28fffd
    move.b  -$2(a0), d6                             ; 0AB88  1c28fffe
    move.b  -$1(a0), d7                             ; 0AB8C  1e28ffff
    ext.w   d4                                      ; 0AB90  4884
    ext.w   d5                                      ; 0AB92  4885
    ext.w   d6                                      ; 0AB94  4886
    ext.w   d7                                      ; 0AB96  4887
    btst.b  #$7, $c(a6)                             ; 0AB98  082e0007000c  direcao(b7)/costas(b4)
    beq.b   loc_0ABA8                               ; 0AB9E  6708
    neg.w   d0                                      ; 0ABA0  4440
    neg.w   d4                                      ; 0ABA2  4444
    neg.w   d5                                      ; 0ABA4  4445
    exg.l   d4, d5                                  ; 0ABA6  c945
loc_0ABA8:
    add.w   $10(a6), d4                             ; 0ABA8  d86e0010  x
    add.w   d0, d4                                  ; 0ABAC  d840
    add.w   $10(a6), d5                             ; 0ABAE  da6e0010  x
    add.w   d0, d5                                  ; 0ABB2  da40
    add.w   $18(a6), d6                             ; 0ABB4  dc6e0018  y
    add.w   $18(a6), d7                             ; 0ABB8  de6e0018  y
    lea.l   $1e0000.l, a0                           ; 0ABBC  41f9001e0000
    clr.w   $8(a0)                                  ; 0ABC2  42680008
    move.w  $6a(a5), d0                             ; 0ABC6  302d006a
    sub.w   $68(a5), d0                             ; 0ABCA  906d0068
    asr.w   #$1, d0                                 ; 0ABCE  e240
    sub.w   d0, d4                                  ; 0ABD0  9840
    add.w   d0, d5                                  ; 0ABD2  da40
    add.w   $68(a5), d0                             ; 0ABD4  d06d0068
    move.w  d4, $2(a0)                              ; 0ABD8  31440002
    move.w  d5, $0(a0)                              ; 0ABDC  31450000
    move.w  d0, $4(a0)                              ; 0ABE0  31400004
    move.w  $6e(a5), d0                             ; 0ABE4  302d006e
    sub.w   $6c(a5), d0                             ; 0ABE8  906d006c
    asr.w   #$1, d0                                 ; 0ABEC  e240
    sub.w   d0, d6                                  ; 0ABEE  9c40
    add.w   d0, d7                                  ; 0ABF0  de40
    add.w   $6c(a5), d0                             ; 0ABF2  d06d006c
    move.w  d6, $2(a0)                              ; 0ABF6  31460002
    move.w  d7, $0(a0)                              ; 0ABFA  31470000
    move.w  d0, $4(a0)                              ; 0ABFE  31400004
    move.w  $8(a0), d0                              ; 0AC02  30280008
    andi.w  #$3, d0                                 ; 0AC06  02400003
    cmpi.w  #$3, d0                                 ; 0AC0A  0c400003
    bne.w   loc_0AC4C                               ; 0AC0E  6600003c
    cmpi.w  #$6, d3                                 ; 0AC12  0c430006
    bne.b   loc_0AC4A                               ; 0AC16  6632
    btst.b  #$7, $73(a6)                            ; 0AC18  082e00070073  golpes_que_da
    bne.b   loc_0AC4A                               ; 0AC1E  662a
    moveq   #$7, d0                                 ; 0AC20  7007
    add.b   $71(a6), d0                             ; 0AC22  d02e0071
    move.b  d0, $79(a5)                             ; 0AC26  1b400079
    move.w  $10(a6), $2c(a5)                        ; 0AC2A  3b6e0010002c  x
    move.w  $14(a6), $30(a5)                        ; 0AC30  3b6e00140030  z
    bclr.b  #$7, $c(a5)                             ; 0AC36  08ad0007000c
    btst.b  #$7, $c(a6)                             ; 0AC3C  082e0007000c  direcao(b7)/costas(b4)
    bne.b   loc_0AC4A                               ; 0AC42  6606
    bset.b  #$7, $c(a5)                             ; 0AC44  08ed0007000c
loc_0AC4A:
    rts                                             ; 0AC4A  4e75
loc_0AC4C:
    moveq   #$ff, d3                                ; 0AC4C  76ff
    rts                                             ; 0AC4E  4e75

; --------------------------------------------------------------------------------
sub_0AC50:
    move.b  -$4(a0), d4                             ; 0AC50  1828fffc
    move.b  -$3(a0), d5                             ; 0AC54  1a28fffd
    move.b  -$2(a0), d6                             ; 0AC58  1c28fffe
    move.b  -$1(a0), d7                             ; 0AC5C  1e28ffff
    ext.w   d4                                      ; 0AC60  4884
    ext.w   d5                                      ; 0AC62  4885
    ext.w   d6                                      ; 0AC64  4886
    ext.w   d7                                      ; 0AC66  4887
    btst.b  #$7, $c(a6)                             ; 0AC68  082e0007000c  direcao(b7)/costas(b4)
    beq.b   loc_0AC76                               ; 0AC6E  6706
    neg.w   d4                                      ; 0AC70  4444
    neg.w   d5                                      ; 0AC72  4445
    exg.l   d4, d5                                  ; 0AC74  c945
loc_0AC76:
    add.w   $10(a6), d4                             ; 0AC76  d86e0010  x
    add.w   $10(a6), d5                             ; 0AC7A  da6e0010  x
    add.w   $18(a6), d6                             ; 0AC7E  dc6e0018  y
    add.w   $18(a6), d7                             ; 0AC82  de6e0018  y
    move.b  -$8(a0), $76(a6)                        ; 0AC86  1d68fff80076
    move.b  -$7(a0), $77(a6)                        ; 0AC8C  1d68fff90077
    rts                                             ; 0AC92  4e75

; --------------------------------------------------------------------------------
sub_0AC94:
    move.w  #$ffff, d3                              ; 0AC94  363cffff
    tst.b   $eccc.w                                 ; 0AC98  4a38eccc
    bne.w   loc_0A9F0                               ; 0AC9C  6600fd52
    lea.l   $ffffc000.l, a5                         ; 0ACA0  4bf9ffffc000
    tst.b   $0(a5)                                  ; 0ACA6  4a2d0000
    bpl.b   loc_0ACBC                               ; 0ACAA  6a10
    tst.b   $7b(a5)                                 ; 0ACAC  4a2d007b
    bmi.b   loc_0ACBC                               ; 0ACB0  6b0a
    moveq   #$7, d2                                 ; 0ACB2  7407
    bsr.b   sub_0ACD4                               ; 0ACB4  611e
    tst.w   d3                                      ; 0ACB6  4a43
    bpl.w   loc_0A9F0                               ; 0ACB8  6a00fd36
loc_0ACBC:
    lea.l   $ffffc200.l, a5                         ; 0ACBC  4bf9ffffc200
    tst.b   $0(a5)                                  ; 0ACC2  4a2d0000
    bpl.w   loc_0A9F0                               ; 0ACC6  6a00fd28
    tst.b   $7b(a5)                                 ; 0ACCA  4a2d007b
    bmi.w   loc_0A9F0                               ; 0ACCE  6b00fd20
    moveq   #$7, d2                                 ; 0ACD2  7407

; --------------------------------------------------------------------------------
sub_0ACD4:
    moveq   #$0, d3                                 ; 0ACD4  7600
    tst.b   $7b(a5)                                 ; 0ACD6  4a2d007b
    bmi.b   loc_0AD22                               ; 0ACDA  6b46
    move.w  $68(a5), d0                             ; 0ACDC  302d0068
    beq.b   loc_0AD22                               ; 0ACE0  6740
    move.w  $30(a5), d1                             ; 0ACE2  322d0030
    sub.w   $30(a6), d1                             ; 0ACE6  926e0030  z_base
    bpl.b   loc_0ACEE                               ; 0ACEA  6a02
    neg.w   d1                                      ; 0ACEC  4441
loc_0ACEE:
    cmp.w   d2, d1                                  ; 0ACEE  b242
    bcc.b   loc_0AD22                               ; 0ACF0  6430
    move.w  $54(a5), d1                             ; 0ACF2  322d0054
    sub.w   $54(a6), d1                             ; 0ACF6  926e0054  altura_do_chao
    bpl.b   loc_0ACFE                               ; 0ACFA  6a02
    neg.w   d1                                      ; 0ACFC  4441
loc_0ACFE:
    cmpi.w  #$20, d1                                ; 0ACFE  0c410020
    bcc.b   loc_0AD22                               ; 0AD02  641e
    sub.w   $2c(a6), d0                             ; 0AD04  906e002c  x_base
    btst.b  #$7, $c(a6)                             ; 0AD08  082e0007000c  direcao(b7)/costas(b4)
    bne.b   loc_0AD18                               ; 0AD0E  6608
    move.w  $2c(a6), d0                             ; 0AD10  302e002c  x_base
    sub.w   $6a(a5), d0                             ; 0AD14  906d006a
loc_0AD18:
    tst.w   d0                                      ; 0AD18  4a40
    bmi.b   loc_0AD22                               ; 0AD1A  6b06
    cmpi.w  #$40, d0                                ; 0AD1C  0c400040
    bcs.b   loc_0AD24                               ; 0AD20  6502
loc_0AD22:
    moveq   #$ff, d3                                ; 0AD22  76ff
loc_0AD24:
    rts                                             ; 0AD24  4e75

; --------------------------------------------------------------------------------
; Colisao golpe contra corpo; escreve +$79 no alvo.
aplica_golpe:
    movea.l $28(a6), a0                             ; 0AD26  206e0028  script
    move.b  -$5(a0), d0                             ; 0AD2A  1028fffb
    bmi.w   loc_0AEAC                               ; 0AD2E  6b00017c
    cmp.b   $23(a6), d0                             ; 0AD32  b02e0023  passo_do_script
    bne.w   loc_0AEAC                               ; 0AD36  66000174
    bsr.w   sub_0AC50                               ; 0AD3A  6100ff14
    moveq   #$0, d0                                 ; 0AD3E  7000
    lea.l   $ffffc400.l, a5                         ; 0AD40  4bf9ffffc400
    moveq   #$1f, d2                                ; 0AD46  741f
    moveq   #$0, d3                                 ; 0AD48  7600
loc_0AD4A:
    tst.b   $0(a5)                                  ; 0AD4A  4a2d0000
    bpl.b   loc_0AD7E                               ; 0AD4E  6a2e
    move.w  d2, -(a7)                               ; 0AD50  3f02
    move.w  #$7, d2                                 ; 0AD52  343c0007
    tst.b   $1(a5)                                  ; 0AD56  4a2d0001
    beq.b   loc_0AD60                               ; 0AD5A  6704
    move.b  $1(a5), d2                              ; 0AD5C  142d0001
loc_0AD60:
    bsr.w   sub_0AE10                               ; 0AD60  610000ae
    move.w  (a7)+, d2                               ; 0AD64  341f
    tst.w   d0                                      ; 0AD66  4a40
    beq.b   loc_0AD7E                               ; 0AD68  6714
    addq.w  #$1, d3                                 ; 0AD6A  5243
    clr.b   $5b(a5)                                 ; 0AD6C  422d005b
    cmpi.b  #$4, $ed09.w                            ; 0AD70  0c380004ed09
    bcs.b   loc_0AD7E                               ; 0AD76  6506
    move.b  #$1, $5b(a5)                            ; 0AD78  1b7c0001005b
loc_0AD7E:
    lea.l   $80(a5), a5                             ; 0AD7E  4bed0080
    dbra    d2, loc_0AD4A                           ; 0AD82  51caffc6
    lea.l   $ffffc200.l, a5                         ; 0AD86  4bf9ffffc200
    cmpi.b  #$4, $ed09.w                            ; 0AD8C  0c380004ed09
    bcs.b   loc_0AD9A                               ; 0AD92  6506
    lea.l   $ffffc000.l, a5                         ; 0AD94  4bf9ffffc000
loc_0AD9A:
    tst.b   $0(a5)                                  ; 0AD9A  4a2d0000
    bpl.b   loc_0ADAE                               ; 0AD9E  6a0e
    move.w  #$7, d2                                 ; 0ADA0  343c0007
    bsr.w   sub_0AE10                               ; 0ADA4  6100006a
    tst.w   d0                                      ; 0ADA8  4a40
    beq.b   loc_0ADAE                               ; 0ADAA  6702
    addq.w  #$1, d3                                 ; 0ADAC  5243
loc_0ADAE:
    move.w  d3, d0                                  ; 0ADAE  3003
    rts                                             ; 0ADB0  4e75

; --------------------------------------------------------------------------------
sub_0ADB2:
    tst.b   $eccc.w                                 ; 0ADB2  4a38eccc
    bne.w   loc_0AEAC                               ; 0ADB6  660000f4
    movea.l $28(a6), a0                             ; 0ADBA  206e0028  script
    move.b  -$5(a0), d0                             ; 0ADBE  1028fffb
    bmi.w   loc_0AEAC                               ; 0ADC2  6b0000e8
    cmp.b   $23(a6), d0                             ; 0ADC6  b02e0023  passo_do_script
    bne.w   loc_0AEAC                               ; 0ADCA  660000e0
    bsr.w   sub_0AC50                               ; 0ADCE  6100fe80
    moveq   #$0, d0                                 ; 0ADD2  7000
    moveq   #$0, d3                                 ; 0ADD4  7600
    lea.l   $ffffc000.l, a5                         ; 0ADD6  4bf9ffffc000
    tst.b   $0(a5)                                  ; 0ADDC  4a2d0000
    bpl.w   loc_0ADF2                               ; 0ADE0  6a000010
    move.w  #$7, d2                                 ; 0ADE4  343c0007
    bsr.w   sub_0AE10                               ; 0ADE8  61000026
    tst.w   d0                                      ; 0ADEC  4a40
    beq.b   loc_0ADF2                               ; 0ADEE  6702
    addq.w  #$1, d3                                 ; 0ADF0  5243
loc_0ADF2:
    lea.l   $ffffc200.l, a5                         ; 0ADF2  4bf9ffffc200
    tst.b   $0(a5)                                  ; 0ADF8  4a2d0000
    bpl.b   loc_0AE0C                               ; 0ADFC  6a0e
    move.w  #$7, d2                                 ; 0ADFE  343c0007
    bsr.w   sub_0AE10                               ; 0AE02  6100000c
    tst.w   d0                                      ; 0AE06  4a40
    beq.b   loc_0AE0C                               ; 0AE08  6702
    addq.w  #$1, d3                                 ; 0AE0A  5243
loc_0AE0C:
    move.w  d3, d0                                  ; 0AE0C  3003
    rts                                             ; 0AE0E  4e75

; --------------------------------------------------------------------------------
sub_0AE10:
    tst.b   $7b(a5)                                 ; 0AE10  4a2d007b
    bmi.w   loc_0AEAC                               ; 0AE14  6b000096
    move.w  $68(a5), d0                             ; 0AE18  302d0068
    beq.w   loc_0AEAC                               ; 0AE1C  6700008e
    move.w  $30(a5), d1                             ; 0AE20  322d0030
    sub.w   $30(a6), d1                             ; 0AE24  926e0030  z_base
    bpl.b   loc_0AE2C                               ; 0AE28  6a02
    neg.w   d1                                      ; 0AE2A  4441
loc_0AE2C:
    cmp.w   d2, d1                                  ; 0AE2C  b242
    bcc.w   loc_0AEAC                               ; 0AE2E  6400007c
    lea.l   $1f1000.l, a0                           ; 0AE32  41f9001f1000
    clr.w   $8(a0)                                  ; 0AE38  42680008
    move.w  $6a(a5), d0                             ; 0AE3C  302d006a
    sub.w   $68(a5), d0                             ; 0AE40  906d0068
    asr.w   #$1, d0                                 ; 0AE44  e240
    sub.w   d0, d4                                  ; 0AE46  9840
    add.w   d0, d5                                  ; 0AE48  da40
    add.w   $68(a5), d0                             ; 0AE4A  d06d0068
    move.w  d4, $2(a0)                              ; 0AE4E  31440002
    move.w  d5, $0(a0)                              ; 0AE52  31450000
    move.w  d0, $4(a0)                              ; 0AE56  31400004
    move.w  $6e(a5), d0                             ; 0AE5A  302d006e
    sub.w   $6c(a5), d0                             ; 0AE5E  906d006c
    asr.w   #$1, d0                                 ; 0AE62  e240
    sub.w   d0, d6                                  ; 0AE64  9c40
    add.w   d0, d7                                  ; 0AE66  de40
    add.w   $6c(a5), d0                             ; 0AE68  d06d006c
    move.w  d6, $2(a0)                              ; 0AE6C  31460002
    move.w  d7, $0(a0)                              ; 0AE70  31470000
    move.w  d0, $4(a0)                              ; 0AE74  31400004
    move.w  $8(a0), d0                              ; 0AE78  30280008
    andi.w  #$3, d0                                 ; 0AE7C  02400003
    cmpi.w  #$3, d0                                 ; 0AE80  0c400003
    bne.w   loc_0AEAC                               ; 0AE84  66000026
    move.b  $76(a6), $79(a5)                        ; 0AE88  1b6e00760079
    move.b  $77(a6), $7a(a5)                        ; 0AE8E  1b6e0077007a
    bclr.b  #$7, $c(a5)                             ; 0AE94  08ad0007000c
    btst.b  #$7, $c(a6)                             ; 0AE9A  082e0007000c  direcao(b7)/costas(b4)
    bne.b   loc_0AEA8                               ; 0AEA0  6606
    bset.b  #$7, $c(a5)                             ; 0AEA2  08ed0007000c
loc_0AEA8:
    moveq   #$1, d0                                 ; 0AEA8  7001
    rts                                             ; 0AEAA  4e75
loc_0AEAC:
    moveq   #$0, d0                                 ; 0AEAC  7000
    rts                                             ; 0AEAE  4e75
