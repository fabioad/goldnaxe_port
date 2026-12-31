; ====================================================================================================
; Golden Axe (Sega System 16B) - Interpretadores de script de animacao ($BD66, $BE34, $BEBE)
; ROM do 68000: $0BD2E a $0BF41
; A6 = objeto em execucao; campos e variaveis identificados aparecem nos comentarios.
; ====================================================================================================

; --------------------------------------------------------------------------------
; Volta a posicao base antes do deslocamento do script.
restaura_posicao:
    move.w  $2c(a6), d0                             ; 0BD2E  302e002c  x_base
    move.w  d0, $10(a6)                             ; 0BD32  3d400010  x
    move.w  d0, $1c(a6)                             ; 0BD36  3d40001c
    move.w  $30(a6), d0                             ; 0BD3A  302e0030  z_base
    move.w  d0, $14(a6)                             ; 0BD3E  3d400014  z
    move.w  d0, $1e(a6)                             ; 0BD42  3d40001e
    move.w  $34(a6), d0                             ; 0BD46  302e0034  y_base
    move.w  d0, $18(a6)                             ; 0BD4A  3d400018  y
    move.w  d0, $20(a6)                             ; 0BD4E  3d400020
    rts                                             ; 0BD52  4e75

; --------------------------------------------------------------------------------
; Salva a posicao base e cai em $BD66.
script_com_caixa_salvando:
    move.w  $10(a6), $2c(a6)                        ; 0BD54  3d6e0010002c  x; x_base
    move.w  $14(a6), $30(a6)                        ; 0BD5A  3d6e00140030  z; z_base
    move.w  $18(a6), $34(a6)                        ; 0BD60  3d6e00180034  y; y_base

; --------------------------------------------------------------------------------
; Interpretador principal: registros de 12 bytes com caixa de colisao.
script_com_caixa:
    movea.l $28(a6), a0                             ; 0BD66  206e0028  script
    moveq   #$0, d0                                 ; 0BD6A  7000
    move.b  $23(a6), d0                             ; 0BD6C  102e0023  passo_do_script
    subq.b  #$1, $24(a6)                            ; 0BD70  532e0024  duracao_do_passo
    beq.b   loc_0BD7E                               ; 0BD74  6708
    addq.l  #$3, a0                                 ; 0BD76  5688
    bsr.w   indice_x12                              ; 0BD78  61000096  Indice do passo vezes 12.
    bra.b   loc_0BD8E                               ; 0BD7C  6010
loc_0BD7E:
    addq.w  #$1, d0                                 ; 0BD7E  5240
    cmp.w   (a0)+, d0                               ; 0BD80  b058
    bcs.b   loc_0BD86                               ; 0BD82  6502
    moveq   #$0, d0                                 ; 0BD84  7000
loc_0BD86:
    bsr.w   indice_x12                              ; 0BD86  61000088  Indice do passo vezes 12.
    move.b  (a0)+, $24(a6)                          ; 0BD8A  1d580024  duracao_do_passo
loc_0BD8E:
    bclr.b  #$0, $0(a6)                             ; 0BD8E  08ae00000000  flags
    bclr.b  #$1, $0(a6)                             ; 0BD94  08ae00010000  flags
    move.b  (a0)+, d0                               ; 0BD9A  1018
    or.b    d0, $0(a6)                              ; 0BD9C  812e0000  flags
    move.w  (a0)+, d0                               ; 0BDA0  3018
    move.w  (a0)+, d1                               ; 0BDA2  3218
    move.b  (a0)+, d2                               ; 0BDA4  1418
    move.b  (a0)+, d3                               ; 0BDA6  1618
    move.b  (a0)+, d4                               ; 0BDA8  1818
    move.b  (a0)+, d5                               ; 0BDAA  1a18
    ext.w   d2                                      ; 0BDAC  4882
    ext.w   d3                                      ; 0BDAE  4883
    ext.w   d4                                      ; 0BDB0  4884
    ext.w   d5                                      ; 0BDB2  4885
    btst.b  #$7, $c(a6)                             ; 0BDB4  082e0007000c  direcao(b7)/costas(b4)
    beq.b   loc_0BDCA                               ; 0BDBA  670e
    bchg.b  #$0, $0(a6)                             ; 0BDBC  086e00000000  flags
    neg.w   d0                                      ; 0BDC2  4440
    neg.w   d2                                      ; 0BDC4  4442
    neg.w   d3                                      ; 0BDC6  4443
    exg.l   d2, d3                                  ; 0BDC8  c543
loc_0BDCA:
    btst.b  #$5, $c(a6)                             ; 0BDCA  082e0005000c  direcao(b7)/costas(b4)
    beq.b   loc_0BDDA                               ; 0BDD0  6708
    bchg.b  #$1, $0(a6)                             ; 0BDD2  086e00010000  flags
    neg.w   d1                                      ; 0BDD8  4441
loc_0BDDA:
    move.w  d0, $2e(a6)                             ; 0BDDA  3d40002e
    add.w   $10(a6), d0                             ; 0BDDE  d06e0010  x
    move.w  d0, $10(a6)                             ; 0BDE2  3d400010  x
    move.w  d1, $36(a6)                             ; 0BDE6  3d410036
    add.w   $18(a6), d1                             ; 0BDEA  d26e0018  y
    move.w  d1, $18(a6)                             ; 0BDEE  3d410018  y
    move.w  (a0), $6(a6)                            ; 0BDF2  3d500006  quadro
    add.w   d0, d2                                  ; 0BDF6  d440
    add.w   d0, d3                                  ; 0BDF8  d640
    add.w   d1, d4                                  ; 0BDFA  d841
    add.w   d1, d5                                  ; 0BDFC  da41
    move.w  d3, $6a(a6)                             ; 0BDFE  3d43006a
    move.w  d4, $6c(a6)                             ; 0BE02  3d44006c
    move.w  d5, $6e(a6)                             ; 0BE06  3d45006e
    move.w  d2, $68(a6)                             ; 0BE0A  3d420068  caixa
    rts                                             ; 0BE0E  4e75

; --------------------------------------------------------------------------------
; Indice do passo vezes 12.
indice_x12:
    move.b  d0, $23(a6)                             ; 0BE10  1d400023  passo_do_script
    add.w   d0, d0                                  ; 0BE14  d040
    add.w   d0, d0                                  ; 0BE16  d040
    move.w  d0, d1                                  ; 0BE18  3200
    add.w   d0, d0                                  ; 0BE1A  d040
    add.w   d1, d0                                  ; 0BE1C  d041
    adda.w  d0, a0                                  ; 0BE1E  d0c0
    rts                                             ; 0BE20  4e75

; --------------------------------------------------------------------------------
; Salva a posicao base e cai em $BE34.
script_simples_salvando:
    move.w  $10(a6), $2c(a6)                        ; 0BE22  3d6e0010002c  x; x_base
    move.w  $14(a6), $30(a6)                        ; 0BE28  3d6e00140030  z; z_base
    move.w  $18(a6), $34(a6)                        ; 0BE2E  3d6e00180034  y; y_base

; --------------------------------------------------------------------------------
; Interpretador curto: registros de 8 bytes.
script_simples:
    movea.l $28(a6), a0                             ; 0BE34  206e0028  script
    moveq   #$0, d0                                 ; 0BE38  7000
    move.b  $23(a6), d0                             ; 0BE3A  102e0023  passo_do_script
    subq.b  #$1, $24(a6)                            ; 0BE3E  532e0024  duracao_do_passo
    beq.b   loc_0BE4C                               ; 0BE42  6708
    addq.l  #$3, a0                                 ; 0BE44  5688
    bsr.w   indice_x8                               ; 0BE46  61000068  Indice do passo vezes 8.
    bra.b   loc_0BE5C                               ; 0BE4A  6010
loc_0BE4C:
    addq.w  #$1, d0                                 ; 0BE4C  5240
    cmp.w   (a0)+, d0                               ; 0BE4E  b058
    bcs.b   loc_0BE54                               ; 0BE50  6502
    moveq   #$0, d0                                 ; 0BE52  7000
loc_0BE54:
    bsr.w   indice_x8                               ; 0BE54  6100005a  Indice do passo vezes 8.
    move.b  (a0)+, $24(a6)                          ; 0BE58  1d580024  duracao_do_passo
loc_0BE5C:
    bclr.b  #$0, $0(a6)                             ; 0BE5C  08ae00000000  flags
    bclr.b  #$1, $0(a6)                             ; 0BE62  08ae00010000  flags
    move.b  (a0)+, d0                               ; 0BE68  1018
    or.b    d0, $0(a6)                              ; 0BE6A  812e0000  flags
    move.w  (a0)+, d0                               ; 0BE6E  3018
    move.w  (a0)+, d1                               ; 0BE70  3218
    btst.b  #$7, $c(a6)                             ; 0BE72  082e0007000c  direcao(b7)/costas(b4)
    beq.b   loc_0BE82                               ; 0BE78  6708
    bchg.b  #$0, $0(a6)                             ; 0BE7A  086e00000000  flags
    neg.w   d0                                      ; 0BE80  4440
loc_0BE82:
    btst.b  #$5, $c(a6)                             ; 0BE82  082e0005000c  direcao(b7)/costas(b4)
    beq.b   loc_0BE92                               ; 0BE88  6708
    bchg.b  #$1, $0(a6)                             ; 0BE8A  086e00010000  flags
    neg.w   d1                                      ; 0BE90  4441
loc_0BE92:
    move.w  d0, $2e(a6)                             ; 0BE92  3d40002e
    add.w   $10(a6), d0                             ; 0BE96  d06e0010  x
    move.w  d0, $10(a6)                             ; 0BE9A  3d400010  x
    move.w  d1, $36(a6)                             ; 0BE9E  3d410036
    add.w   $18(a6), d1                             ; 0BEA2  d26e0018  y
    move.w  d1, $18(a6)                             ; 0BEA6  3d410018  y
    move.w  (a0), $6(a6)                            ; 0BEAA  3d500006  quadro
    rts                                             ; 0BEAE  4e75

; --------------------------------------------------------------------------------
; Indice do passo vezes 8.
indice_x8:
    move.b  d0, $23(a6)                             ; 0BEB0  1d400023  passo_do_script
    add.w   d0, d0                                  ; 0BEB4  d040
    add.w   d0, d0                                  ; 0BEB6  d040
    add.w   d0, d0                                  ; 0BEB8  d040
    adda.w  d0, a0                                  ; 0BEBA  d0c0
    rts                                             ; 0BEBC  4e75

; --------------------------------------------------------------------------------
; Quadro da arma ou montaria no mesmo passo do script do dono.
script_acoplado:
    move.w  -$70(a6), d0                            ; 0BEBE  302eff90
    move.w  d0, $10(a6)                             ; 0BEC2  3d400010  x
    move.w  d0, $2c(a6)                             ; 0BEC6  3d40002c  x_base
    move.w  -$6c(a6), d0                            ; 0BECA  302eff94
    move.w  d0, $14(a6)                             ; 0BECE  3d400014  z
    move.w  d0, $30(a6)                             ; 0BED2  3d400030  z_base
    move.w  -$68(a6), d0                            ; 0BED6  302eff98
    move.w  d0, $18(a6)                             ; 0BEDA  3d400018  y
    move.w  d0, $34(a6)                             ; 0BEDE  3d400034  y_base
    movea.l -$58(a6), a0                            ; 0BEE2  206effa8
    move.w  (a0)+, d0                               ; 0BEE6  3018
    bsr.w   indice_x12                              ; 0BEE8  6100ff26  Indice do passo vezes 12.
    moveq   #$0, d0                                 ; 0BEEC  7000
    move.w  d0, $6(a6)                              ; 0BEEE  3d400006  quadro
    cmpi.w  #$ffff, (a0)                            ; 0BEF2  0c50ffff
    bne.b   loc_0BEFA                               ; 0BEF6  6602
    rts                                             ; 0BEF8  4e75
loc_0BEFA:
    move.b  -$5d(a6), d0                            ; 0BEFA  102effa3
    add.w   d0, d0                                  ; 0BEFE  d040
    add.w   d0, d0                                  ; 0BF00  d040
    adda.w  d0, a0                                  ; 0BF02  d0c0
    bclr.b  #$0, $0(a6)                             ; 0BF04  08ae00000000  flags
    move.w  (a0)+, d0                               ; 0BF0A  3018
    move.b  (a0)+, d1                               ; 0BF0C  1218
    move.b  (a0)+, d2                               ; 0BF0E  1418
    ext.w   d1                                      ; 0BF10  4881
    ext.w   d2                                      ; 0BF12  4882
    btst.b  #$f, d0                                 ; 0BF14  0800000f
    beq.b   loc_0BF20                               ; 0BF18  6706
    bset.b  #$0, $0(a6)                             ; 0BF1A  08ee00000000  flags
loc_0BF20:
    btst.b  #$7, -$74(a6)                           ; 0BF20  082e0007ff8c
    beq.b   loc_0BF30                               ; 0BF26  6708
    bchg.b  #$0, $0(a6)                             ; 0BF28  086e00000000  flags
    neg.w   d1                                      ; 0BF2E  4441
loc_0BF30:
    andi.w  #$7fff, d0                              ; 0BF30  02407fff
    move.w  d0, $6(a6)                              ; 0BF34  3d400006  quadro
    add.w   d1, $10(a6)                             ; 0BF38  d36e0010  x
    add.w   d2, $18(a6)                             ; 0BF3C  d56e0018  y
    rts                                             ; 0BF40  4e75
