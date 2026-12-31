; ====================================================================================================
; Golden Axe (Sega System 16B) - Distancias, vagas de ataque ao redor dos jogadores e disputa por montaria
; ROM do 68000: $0C924 a $0CBD1
; A6 = objeto em execucao; campos e variaveis identificados aparecem nos comentarios.
; ====================================================================================================

; --------------------------------------------------------------------------------
; Procura montaria sem dono mais proxima que o jogador.
ia_montaria_livre:
    lea.l   $e500.w, a0                             ; 0C924  41f8e500  montarias_livres
    moveq   #$f, d0                                 ; 0C928  700f
    move.b  $8(a6), d1                              ; 0C92A  122e0008  numero_do_slot
loc_0C92E:
    tst.b   (a0)                                    ; 0C92E  4a10
    beq.b   loc_0C938                               ; 0C930  6706
    cmp.b   $1(a0), d1                              ; 0C932  b2280001
    beq.b   loc_0C95E                               ; 0C936  6726
loc_0C938:
    addq.l  #$2, a0                                 ; 0C938  5488
    dbra    d0, loc_0C92E                           ; 0C93A  51c8fff2
    lea.l   $e500.w, a0                             ; 0C93E  41f8e500  montarias_livres
    moveq   #$f, d0                                 ; 0C942  700f
loc_0C944:
    tst.b   (a0)                                    ; 0C944  4a10
    beq.b   loc_0C94E                               ; 0C946  6706
    tst.b   $1(a0)                                  ; 0C948  4a280001
    beq.b   loc_0C95A                               ; 0C94C  670c
loc_0C94E:
    addq.l  #$2, a0                                 ; 0C94E  5488
    dbra    d0, loc_0C944                           ; 0C950  51c8fff2
    move.w  #$0, ccr                                ; 0C954  44fc0000
    rts                                             ; 0C958  4e75
loc_0C95A:
    move.b  d1, $1(a0)                              ; 0C95A  11410001
loc_0C95E:
    tst.w   $74(a6)                                 ; 0C95E  4a6e0074  parametro_de_aparicao
    bne.b   loc_0C9B2                               ; 0C962  664e
    tst.b   $7b(a6)                                 ; 0C964  4a2e007b  vulnerabilidade
    bmi.b   loc_0C9B2                               ; 0C968  6b48
    lea.l   $c000.w, a3                             ; 0C96A  47f8c000  objetos
    moveq   #$0, d0                                 ; 0C96E  7000
    move.b  (a0), d0                                ; 0C970  1010
    lsl.w   #$7, d0                                 ; 0C972  ef48
    adda.w  d0, a3                                  ; 0C974  d6c0
    btst.b  #$3, $0(a3)                             ; 0C976  082b00030000
    beq.b   loc_0C9B2                               ; 0C97C  6734
    move.w  $54(a3), d0                             ; 0C97E  302b0054
    cmp.w   $54(a6), d0                             ; 0C982  b06e0054  altura_do_chao
    bne.b   loc_0C9B2                               ; 0C986  662a
    move.w  $2c(a3), d0                             ; 0C988  302b002c
    sub.w   $2c(a6), d0                             ; 0C98C  906e002c  x_base
    bpl.b   loc_0C994                               ; 0C990  6a02
    neg.w   d0                                      ; 0C992  4440
loc_0C994:
    cmpi.w  #$a0, d0                                ; 0C994  0c4000a0
    bcc.b   loc_0C9B2                               ; 0C998  6418
    movea.w $38(a6), a4                             ; 0C99A  386e0038  registro_de_ia
    clr.b   $1(a4)                                  ; 0C99E  422c0001
    moveq   #$ff, d0                                ; 0C9A2  70ff
    move.l  d0, $2(a4)                              ; 0C9A4  29400002
    move.l  d0, $6(a4)                              ; 0C9A8  29400006
    move.w  #$1, ccr                                ; 0C9AC  44fc0001
    rts                                             ; 0C9B0  4e75
loc_0C9B2:
    clr.b   $1(a0)                                  ; 0C9B2  42280001
    move.w  #$0, ccr                                ; 0C9B6  44fc0000
    rts                                             ; 0C9BA  4e75

; --------------------------------------------------------------------------------
sub_0C9BC:
    lea.l   $c000.w, a5                             ; 0C9BC  4bf8c000  objetos
    tst.b   $0(a5)                                  ; 0C9C0  4a2d0000
    bpl.b   loc_0C9DA                               ; 0C9C4  6a14
    tst.b   $1(a5)                                  ; 0C9C6  4a2d0001
    bne.b   loc_0C9DA                               ; 0C9CA  660e
    cmpi.b  #$2, $22(a5)                            ; 0C9CC  0c2d00020022
    bcc.b   loc_0C9DA                               ; 0C9D2  6406
    bsr.b   sub_0C9F6                               ; 0C9D4  6120
    bcs.w   loc_0CA62                               ; 0C9D6  6500008a
loc_0C9DA:
    lea.l   $c200.w, a5                             ; 0C9DA  4bf8c200  objeto_jogador2
    tst.b   $0(a5)                                  ; 0C9DE  4a2d0000
    bpl.w   loc_0CA68                               ; 0C9E2  6a000084
    tst.b   $1(a5)                                  ; 0C9E6  4a2d0001
    bne.b   loc_0CA68                               ; 0C9EA  667c
    cmpi.b  #$2, $22(a5)                            ; 0C9EC  0c2d00020022
    bcc.w   loc_0CA68                               ; 0C9F2  64000074

; --------------------------------------------------------------------------------
sub_0C9F6:
    move.w  $54(a5), d0                             ; 0C9F6  302d0054
    cmp.w   $54(a6), d0                             ; 0C9FA  b06e0054  altura_do_chao
    bne.b   loc_0CA68                               ; 0C9FE  6668
    move.w  $2c(a5), d0                             ; 0CA00  302d002c
    addi.w  #$10, d0                                ; 0CA04  06400010
    sub.w   $2c(a6), d0                             ; 0CA08  906e002c  x_base
    bcs.b   loc_0CA68                               ; 0CA0C  655a
    cmpi.w  #$20, d0                                ; 0CA0E  0c400020
    bcc.b   loc_0CA68                               ; 0CA12  6454
    move.w  $30(a5), d0                             ; 0CA14  302d0030
    addq.w  #$2, d0                                 ; 0CA18  5440
    sub.w   $30(a6), d0                             ; 0CA1A  906e0030  z_base
    bcs.b   loc_0CA68                               ; 0CA1E  6548
    cmpi.w  #$4, d0                                 ; 0CA20  0c400004
    bcc.b   loc_0CA68                               ; 0CA24  6442
    bset.b  #$2, $0(a5)                             ; 0CA26  08ed00020000
    move.b  d7, $1(a5)                              ; 0CA2C  1b470001
    move.w  $10(a6), $2c(a5)                        ; 0CA30  3b6e0010002c  x
    move.w  $14(a6), $30(a5)                        ; 0CA36  3b6e00140030  z
    move.w  $18(a6), $34(a5)                        ; 0CA3C  3b6e00180034  y
    move.b  $c(a6), $c(a5)                          ; 0CA42  1b6e000c000c  direcao(b7)/costas(b4)
    move.b  $65(a6), $65(a5)                        ; 0CA48  1b6e00650065
    clr.b   $7b(a6)                                 ; 0CA4E  422e007b  vulnerabilidade
    clr.w   $0(a6)                                  ; 0CA52  426e0000  flags
    jsr     libera_paleta                           ; 0CA56  4eb90000400e  Libera a linha de paleta do objeto.
    jsr     oculta_sprite                           ; 0CA5C  4eb900004400  Marca o registro de sprite como escondido.
loc_0CA62:
    move.w  #$1, ccr                                ; 0CA62  44fc0001
    rts                                             ; 0CA66  4e75
loc_0CA68:
    move.w  #$0, ccr                                ; 0CA68  44fc0000
    rts                                             ; 0CA6C  4e75

; --------------------------------------------------------------------------------
; Distancia ao quadrado ate cada jogador e escolha do alvo.
ia_distancias:
    movea.w $38(a6), a4                             ; 0CA6E  386e0038  registro_de_ia
    clr.b   $1(a4)                                  ; 0CA72  422c0001
    tst.b   $7b(a6)                                 ; 0CA76  4a2e007b  vulnerabilidade
    bmi.b   loc_0CAAC                               ; 0CA7A  6b30
    tst.w   $74(a6)                                 ; 0CA7C  4a6e0074  parametro_de_aparicao
    bne.b   loc_0CAAC                               ; 0CA80  662a
    lea.l   $c000.w, a5                             ; 0CA82  4bf8c000  objetos
    bsr.b   sub_0CAAE                               ; 0CA86  6126
    move.l  d0, $2(a4)                              ; 0CA88  29400002
    bmi.b   loc_0CA94                               ; 0CA8C  6b06
    move.b  #$1, $1(a4)                             ; 0CA8E  197c00010001
loc_0CA94:
    lea.l   $c200.w, a5                             ; 0CA94  4bf8c200  objeto_jogador2
    bsr.b   sub_0CAAE                               ; 0CA98  6114
    move.l  d0, $6(a4)                              ; 0CA9A  29400006
    bmi.b   loc_0CAAC                               ; 0CA9E  6b0c
    cmp.l   $2(a4), d0                              ; 0CAA0  b0ac0002
    bcc.b   loc_0CAAC                               ; 0CAA4  6406
    move.b  #$2, $1(a4)                             ; 0CAA6  197c00020001
loc_0CAAC:
    rts                                             ; 0CAAC  4e75

; --------------------------------------------------------------------------------
sub_0CAAE:
    moveq   #$ff, d0                                ; 0CAAE  70ff
    tst.b   $0(a5)                                  ; 0CAB0  4a2d0000
    beq.b   loc_0CADA                               ; 0CAB4  6724
    tst.b   $7b(a5)                                 ; 0CAB6  4a2d007b
    bmi.b   loc_0CADA                               ; 0CABA  6b1e
    move.w  $2c(a5), d0                             ; 0CABC  302d002c
    sub.w   $2c(a6), d0                             ; 0CAC0  906e002c  x_base
    bcc.b   loc_0CAC8                               ; 0CAC4  6402
    neg.w   d0                                      ; 0CAC6  4440
loc_0CAC8:
    move.w  $30(a5), d1                             ; 0CAC8  322d0030
    sub.w   $30(a6), d1                             ; 0CACC  926e0030  z_base
    bcc.b   loc_0CAD4                               ; 0CAD0  6402
    neg.w   d1                                      ; 0CAD2  4441
loc_0CAD4:
    mulu.w  d0, d0                                  ; 0CAD4  c0c0
    mulu.w  d1, d1                                  ; 0CAD6  c2c1
    add.l   d1, d0                                  ; 0CAD8  d081
loc_0CADA:
    rts                                             ; 0CADA  4e75

; --------------------------------------------------------------------------------
; Entrega as quatro vagas de ataque em $ED5C-$ED5F.
ia_distribui_vagas:
    move.w  $ed5c.w, d0                             ; 0CADC  3038ed5c  vaga_p1_esquerda
    move.w  $ed5e.w, d1                             ; 0CAE0  3238ed5e  vaga_p2_esquerda
    movem.w d0-d1, -(a7)                            ; 0CAE4  48a7c000
    bsr.b   ia_calcula_vagas                        ; 0CAE8  6132  Dois inimigos mais proximos por jogador.
    movem.w (a7)+, d0-d1                            ; 0CAEA  4c9f0003
    tst.b   d0                                      ; 0CAEE  4a00
    beq.b   loc_0CB04                               ; 0CAF0  6712
    move.w  d0, d2                                  ; 0CAF2  3400
    ror.w   #$8, d0                                 ; 0CAF4  e058
    tst.b   d0                                      ; 0CAF6  4a00
    beq.b   loc_0CB04                               ; 0CAF8  670a
    cmp.w   $ed5c.w, d0                             ; 0CAFA  b078ed5c  vaga_p1_esquerda
    bne.b   loc_0CB04                               ; 0CAFE  6604
    move.w  d2, $ed5c.w                             ; 0CB00  31c2ed5c  vaga_p1_esquerda
loc_0CB04:
    tst.b   d1                                      ; 0CB04  4a01
    beq.b   loc_0CB1A                               ; 0CB06  6712
    move.w  d1, d3                                  ; 0CB08  3601
    ror.w   #$8, d1                                 ; 0CB0A  e059
    tst.b   d1                                      ; 0CB0C  4a01
    beq.b   loc_0CB1A                               ; 0CB0E  670a
    cmp.w   $ed5e.w, d1                             ; 0CB10  b278ed5e  vaga_p2_esquerda
    bne.b   loc_0CB1A                               ; 0CB14  6604
    move.w  d3, $ed5e.w                             ; 0CB16  31c3ed5e  vaga_p2_esquerda
loc_0CB1A:
    rts                                             ; 0CB1A  4e75

; --------------------------------------------------------------------------------
; Dois inimigos mais proximos por jogador.
ia_calcula_vagas:
    clr.l   $ed5c.w                                 ; 0CB1C  42b8ed5c  vaga_p1_esquerda
    lea.l   $c000.w, a3                             ; 0CB20  47f8c000  objetos
    moveq   #$1, d6                                 ; 0CB24  7c01
    move.w  #$2, d7                                 ; 0CB26  3e3c0002
    bsr.b   ia_dois_mais_proximos                   ; 0CB2A  6116  Escolhe o lado de cada um pelo X.
    move.w  d2, $ed5c.w                             ; 0CB2C  31c2ed5c  vaga_p1_esquerda
    lea.l   $c200.w, a3                             ; 0CB30  47f8c200  objeto_jogador2
    moveq   #$2, d6                                 ; 0CB34  7c02
    move.w  #$6, d7                                 ; 0CB36  3e3c0006
    bsr.b   ia_dois_mais_proximos                   ; 0CB3A  6106  Escolhe o lado de cada um pelo X.
    move.w  d2, $ed5e.w                             ; 0CB3C  31c2ed5e  vaga_p2_esquerda
    rts                                             ; 0CB40  4e75

; --------------------------------------------------------------------------------
; Escolhe o lado de cada um pelo X.
ia_dois_mais_proximos:
    lea.l   $ed60.w, a4                             ; 0CB42  49f8ed60  registros_de_ia
    moveq   #$ff, d0                                ; 0CB46  70ff
    moveq   #$ff, d1                                ; 0CB48  72ff
    moveq   #$0, d2                                 ; 0CB4A  7400
    moveq   #$0, d3                                 ; 0CB4C  7600
    moveq   #$f, d4                                 ; 0CB4E  780f
    bsr.b   ia_varre_registros                      ; 0CB50  614e  Varre os 16 registros de $ED60.
    lea.l   $c000.w, a0                             ; 0CB52  41f8c000  objetos
    movea.l a0, a1                                  ; 0CB56  2248
    moveq   #$0, d7                                 ; 0CB58  7e00
    tst.b   d2                                      ; 0CB5A  4a02
    beq.b   loc_0CB9C                               ; 0CB5C  673e
    move.w  d2, d0                                  ; 0CB5E  3002
    lsl.w   #$7, d0                                 ; 0CB60  ef48
    adda.w  d0, a0                                  ; 0CB62  d0c0
    move.w  $30(a0), d0                             ; 0CB64  30280030
    sub.w   $30(a3), d0                             ; 0CB68  906b0030
    bpl.b   loc_0CB70                               ; 0CB6C  6a02
    neg.w   d0                                      ; 0CB6E  4440
loc_0CB70:
    move.w  d3, d1                                  ; 0CB70  3203
    beq.b   loc_0CB8C                               ; 0CB72  6718
    lsl.w   #$7, d1                                 ; 0CB74  ef49
    adda.w  d1, a1                                  ; 0CB76  d2c1
    move.w  $30(a1), d1                             ; 0CB78  32290030
    sub.w   $30(a3), d1                             ; 0CB7C  926b0030
    bpl.b   loc_0CB84                               ; 0CB80  6a02
    neg.w   d1                                      ; 0CB82  4441
loc_0CB84:
    sub.w   d0, d1                                  ; 0CB84  9240
    bcc.b   loc_0CB8C                               ; 0CB86  6404
    exg.l   a0, a1                                  ; 0CB88  c149
    exg.l   d2, d3                                  ; 0CB8A  c543
loc_0CB8C:
    rol.w   #$8, d2                                 ; 0CB8C  e15a
    move.w  $2c(a0), d0                             ; 0CB8E  3028002c
    sub.w   $2c(a3), d0                             ; 0CB92  906b002c
    bcs.b   loc_0CB9C                               ; 0CB96  6504
    rol.w   #$8, d2                                 ; 0CB98  e15a
    rol.w   #$8, d3                                 ; 0CB9A  e15b
loc_0CB9C:
    add.w   d3, d2                                  ; 0CB9C  d443
    rts                                             ; 0CB9E  4e75

; --------------------------------------------------------------------------------
; Varre os 16 registros de $ED60.
ia_varre_registros:
    cmp.b   $1(a4), d6                              ; 0CBA0  bc2c0001
    bne.b   loc_0CBC0                               ; 0CBA4  661a
    move.l  (a4, d7.w), d5                          ; 0CBA6  2a347000
    cmp.l   d5, d0                                  ; 0CBAA  b085
    bls.b   loc_0CBB8                               ; 0CBAC  630a
    move.l  d0, d1                                  ; 0CBAE  2200
    move.b  d2, d3                                  ; 0CBB0  1602
    move.l  d5, d0                                  ; 0CBB2  2005
    move.b  (a4), d2                                ; 0CBB4  1414
    bra.b   loc_0CBC0                               ; 0CBB6  6008
loc_0CBB8:
    cmp.l   d5, d1                                  ; 0CBB8  b285
    bls.b   loc_0CBC0                               ; 0CBBA  6304
    move.l  d5, d1                                  ; 0CBBC  2205
    move.b  (a4), d3                                ; 0CBBE  1614
loc_0CBC0:
    adda.w  #$a, a4                                 ; 0CBC0  d8fc000a
    dbra    d4, ia_varre_registros                  ; 0CBC4  51ccffda
    rts                                             ; 0CBC8  4e75
    dc.w    $4E71,$4E71,$4E71,$4E71                     ; 0CBCA
