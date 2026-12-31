* Golden Axe (Sega System 16B): Interpretadores de script de animacao ($BD66, $BE34, $BEBE)
* $0BD2E a $0BF41

* Volta a posicao base antes do deslocamento do script.
restaura_posicao:
    move.w  $2c(a6),d0                                  ; 0BD2E x_base
    move.w  d0,$10(a6)                                  ; 0BD32 x
    move.w  d0,$1c(a6)                                  ; 0BD36
    move.w  $30(a6),d0                                  ; 0BD3A z_base
    move.w  d0,$14(a6)                                  ; 0BD3E z
    move.w  d0,$1e(a6)                                  ; 0BD42
    move.w  $34(a6),d0                                  ; 0BD46 y_base
    move.w  d0,$18(a6)                                  ; 0BD4A y
    move.w  d0,$20(a6)                                  ; 0BD4E
    rts                                                 ; 0BD52

* Salva a posicao base e cai em $BD66.
script_com_caixa_salvando:
    move.w  $10(a6),$2c(a6)                             ; 0BD54 x; x_base
    move.w  $14(a6),$30(a6)                             ; 0BD5A z; z_base
    move.w  $18(a6),$34(a6)                             ; 0BD60 y; y_base

* Interpretador principal: registros de 12 bytes com caixa de colisao.
script_com_caixa:
    movea.l $28(a6),a0                                  ; 0BD66 script
    moveq   #$0,d0                                      ; 0BD6A
    move.b  $23(a6),d0                                  ; 0BD6C passo_do_script
    subq.b  #$1,$24(a6)                                 ; 0BD70 duracao_do_passo
    beq.b   loc_0BD7E                                   ; 0BD74
    addq.l  #$3,a0                                      ; 0BD76
    bsr.w   indice_x12                                  ; 0BD78 Indice do passo vezes 12.
    bra.b   loc_0BD8E                                   ; 0BD7C
loc_0BD7E:
    addq.w  #$1,d0                                      ; 0BD7E
    cmp.w   (a0)+,d0                                    ; 0BD80
    bcs.b   loc_0BD86                                   ; 0BD82
    moveq   #$0,d0                                      ; 0BD84
loc_0BD86:
    bsr.w   indice_x12                                  ; 0BD86 Indice do passo vezes 12.
    move.b  (a0)+,$24(a6)                               ; 0BD8A duracao_do_passo
loc_0BD8E:
    bclr.b  #$0,$0.w(a6)                                ; 0BD8E flags
    bclr.b  #$1,$0.w(a6)                                ; 0BD94 flags
    move.b  (a0)+,d0                                    ; 0BD9A
    or.b    d0,$0.w(a6)                                 ; 0BD9C flags
    move.w  (a0)+,d0                                    ; 0BDA0
    move.w  (a0)+,d1                                    ; 0BDA2
    move.b  (a0)+,d2                                    ; 0BDA4
    move.b  (a0)+,d3                                    ; 0BDA6
    move.b  (a0)+,d4                                    ; 0BDA8
    move.b  (a0)+,d5                                    ; 0BDAA
    ext.w   d2                                          ; 0BDAC
    ext.w   d3                                          ; 0BDAE
    ext.w   d4                                          ; 0BDB0
    ext.w   d5                                          ; 0BDB2
    btst.b  #$7,$c(a6)                                  ; 0BDB4 direcao(b7)/costas(b4)
    beq.b   loc_0BDCA                                   ; 0BDBA
    bchg.b  #$0,$0.w(a6)                                ; 0BDBC flags
    neg.w   d0                                          ; 0BDC2
    neg.w   d2                                          ; 0BDC4
    neg.w   d3                                          ; 0BDC6
    exg     d2,d3                                       ; 0BDC8
loc_0BDCA:
    btst.b  #$5,$c(a6)                                  ; 0BDCA direcao(b7)/costas(b4)
    beq.b   loc_0BDDA                                   ; 0BDD0
    bchg.b  #$1,$0.w(a6)                                ; 0BDD2 flags
    neg.w   d1                                          ; 0BDD8
loc_0BDDA:
    move.w  d0,$2e(a6)                                  ; 0BDDA
    add.w   $10(a6),d0                                  ; 0BDDE x
    move.w  d0,$10(a6)                                  ; 0BDE2 x
    move.w  d1,$36(a6)                                  ; 0BDE6
    add.w   $18(a6),d1                                  ; 0BDEA y
    move.w  d1,$18(a6)                                  ; 0BDEE y
    move.w  (a0),$6(a6)                                 ; 0BDF2 quadro
    add.w   d0,d2                                       ; 0BDF6
    add.w   d0,d3                                       ; 0BDF8
    add.w   d1,d4                                       ; 0BDFA
    add.w   d1,d5                                       ; 0BDFC
    move.w  d3,$6a(a6)                                  ; 0BDFE
    move.w  d4,$6c(a6)                                  ; 0BE02
    move.w  d5,$6e(a6)                                  ; 0BE06
    move.w  d2,$68(a6)                                  ; 0BE0A caixa
    rts                                                 ; 0BE0E

* Indice do passo vezes 12.
indice_x12:
    move.b  d0,$23(a6)                                  ; 0BE10 passo_do_script
    add.w   d0,d0                                       ; 0BE14
    add.w   d0,d0                                       ; 0BE16
    move.w  d0,d1                                       ; 0BE18
    add.w   d0,d0                                       ; 0BE1A
    add.w   d1,d0                                       ; 0BE1C
    adda.w  d0,a0                                       ; 0BE1E
    rts                                                 ; 0BE20

* Salva a posicao base e cai em $BE34.
script_simples_salvando:
    move.w  $10(a6),$2c(a6)                             ; 0BE22 x; x_base
    move.w  $14(a6),$30(a6)                             ; 0BE28 z; z_base
    move.w  $18(a6),$34(a6)                             ; 0BE2E y; y_base

* Interpretador curto: registros de 8 bytes.
script_simples:
    movea.l $28(a6),a0                                  ; 0BE34 script
    moveq   #$0,d0                                      ; 0BE38
    move.b  $23(a6),d0                                  ; 0BE3A passo_do_script
    subq.b  #$1,$24(a6)                                 ; 0BE3E duracao_do_passo
    beq.b   loc_0BE4C                                   ; 0BE42
    addq.l  #$3,a0                                      ; 0BE44
    bsr.w   indice_x8                                   ; 0BE46 Indice do passo vezes 8.
    bra.b   loc_0BE5C                                   ; 0BE4A
loc_0BE4C:
    addq.w  #$1,d0                                      ; 0BE4C
    cmp.w   (a0)+,d0                                    ; 0BE4E
    bcs.b   loc_0BE54                                   ; 0BE50
    moveq   #$0,d0                                      ; 0BE52
loc_0BE54:
    bsr.w   indice_x8                                   ; 0BE54 Indice do passo vezes 8.
    move.b  (a0)+,$24(a6)                               ; 0BE58 duracao_do_passo
loc_0BE5C:
    bclr.b  #$0,$0.w(a6)                                ; 0BE5C flags
    bclr.b  #$1,$0.w(a6)                                ; 0BE62 flags
    move.b  (a0)+,d0                                    ; 0BE68
    or.b    d0,$0.w(a6)                                 ; 0BE6A flags
    move.w  (a0)+,d0                                    ; 0BE6E
    move.w  (a0)+,d1                                    ; 0BE70
    btst.b  #$7,$c(a6)                                  ; 0BE72 direcao(b7)/costas(b4)
    beq.b   loc_0BE82                                   ; 0BE78
    bchg.b  #$0,$0.w(a6)                                ; 0BE7A flags
    neg.w   d0                                          ; 0BE80
loc_0BE82:
    btst.b  #$5,$c(a6)                                  ; 0BE82 direcao(b7)/costas(b4)
    beq.b   loc_0BE92                                   ; 0BE88
    bchg.b  #$1,$0.w(a6)                                ; 0BE8A flags
    neg.w   d1                                          ; 0BE90
loc_0BE92:
    move.w  d0,$2e(a6)                                  ; 0BE92
    add.w   $10(a6),d0                                  ; 0BE96 x
    move.w  d0,$10(a6)                                  ; 0BE9A x
    move.w  d1,$36(a6)                                  ; 0BE9E
    add.w   $18(a6),d1                                  ; 0BEA2 y
    move.w  d1,$18(a6)                                  ; 0BEA6 y
    move.w  (a0),$6(a6)                                 ; 0BEAA quadro
    rts                                                 ; 0BEAE

* Indice do passo vezes 8.
indice_x8:
    move.b  d0,$23(a6)                                  ; 0BEB0 passo_do_script
    add.w   d0,d0                                       ; 0BEB4
    add.w   d0,d0                                       ; 0BEB6
    add.w   d0,d0                                       ; 0BEB8
    adda.w  d0,a0                                       ; 0BEBA
    rts                                                 ; 0BEBC

* Quadro da arma ou montaria no mesmo passo do script do dono.
script_acoplado:
    move.w  -$70(a6),d0                                 ; 0BEBE
    move.w  d0,$10(a6)                                  ; 0BEC2 x
    move.w  d0,$2c(a6)                                  ; 0BEC6 x_base
    move.w  -$6c(a6),d0                                 ; 0BECA
    move.w  d0,$14(a6)                                  ; 0BECE z
    move.w  d0,$30(a6)                                  ; 0BED2 z_base
    move.w  -$68(a6),d0                                 ; 0BED6
    move.w  d0,$18(a6)                                  ; 0BEDA y
    move.w  d0,$34(a6)                                  ; 0BEDE y_base
    movea.l -$58(a6),a0                                 ; 0BEE2
    move.w  (a0)+,d0                                    ; 0BEE6
    bsr.w   indice_x12                                  ; 0BEE8 Indice do passo vezes 12.
    moveq   #$0,d0                                      ; 0BEEC
    move.w  d0,$6(a6)                                   ; 0BEEE quadro
    cmpi.w  #$ffff,(a0)                                 ; 0BEF2
    bne.b   loc_0BEFA                                   ; 0BEF6
    rts                                                 ; 0BEF8
loc_0BEFA:
    move.b  -$5d(a6),d0                                 ; 0BEFA
    add.w   d0,d0                                       ; 0BEFE
    add.w   d0,d0                                       ; 0BF00
    adda.w  d0,a0                                       ; 0BF02
    bclr.b  #$0,$0.w(a6)                                ; 0BF04 flags
    move.w  (a0)+,d0                                    ; 0BF0A
    move.b  (a0)+,d1                                    ; 0BF0C
    move.b  (a0)+,d2                                    ; 0BF0E
    ext.w   d1                                          ; 0BF10
    ext.w   d2                                          ; 0BF12
    btst.b  #$f,d0                                      ; 0BF14
    beq.b   loc_0BF20                                   ; 0BF18
    bset.b  #$0,$0.w(a6)                                ; 0BF1A flags
loc_0BF20:
    btst.b  #$7,-$74(a6)                                ; 0BF20
    beq.b   loc_0BF30                                   ; 0BF26
    bchg.b  #$0,$0.w(a6)                                ; 0BF28 flags
    neg.w   d1                                          ; 0BF2E
loc_0BF30:
    andi.w  #$7fff,d0                                   ; 0BF30
    move.w  d0,$6(a6)                                   ; 0BF34 quadro
    add.w   d1,$10(a6)                                  ; 0BF38 x
    add.w   d2,$18(a6)                                  ; 0BF3C y
    rts                                                 ; 0BF40
