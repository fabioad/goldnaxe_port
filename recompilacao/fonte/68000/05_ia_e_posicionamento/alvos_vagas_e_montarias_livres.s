* Golden Axe (Sega System 16B): Distancias, vagas de ataque ao redor dos jogadores e disputa por montaria
* $0C924 a $0CBD1

* Procura montaria sem dono mais proxima que o jogador.
ia_montaria_livre:
    lea.l   $e500.w,a0                                  ; 0C924 montarias_livres
    moveq   #$f,d0                                      ; 0C928
    move.b  $8(a6),d1                                   ; 0C92A numero_do_slot
loc_0C92E:
    tst.b   (a0)                                        ; 0C92E
    beq.b   loc_0C938                                   ; 0C930
    cmp.b   $1(a0),d1                                   ; 0C932
    beq.b   loc_0C95E                                   ; 0C936
loc_0C938:
    addq.l  #$2,a0                                      ; 0C938
    dbra    d0,loc_0C92E                                ; 0C93A
    lea.l   $e500.w,a0                                  ; 0C93E montarias_livres
    moveq   #$f,d0                                      ; 0C942
loc_0C944:
    tst.b   (a0)                                        ; 0C944
    beq.b   loc_0C94E                                   ; 0C946
    tst.b   $1(a0)                                      ; 0C948
    beq.b   loc_0C95A                                   ; 0C94C
loc_0C94E:
    addq.l  #$2,a0                                      ; 0C94E
    dbra    d0,loc_0C944                                ; 0C950
    move.w  #$0,ccr                                     ; 0C954
    rts                                                 ; 0C958
loc_0C95A:
    move.b  d1,$1(a0)                                   ; 0C95A
loc_0C95E:
    tst.w   $74(a6)                                     ; 0C95E parametro_de_aparicao
    bne.b   loc_0C9B2                                   ; 0C962
    tst.b   $7b(a6)                                     ; 0C964 vulnerabilidade
    bmi.b   loc_0C9B2                                   ; 0C968
    lea.l   $c000.w,a3                                  ; 0C96A objetos
    moveq   #$0,d0                                      ; 0C96E
    move.b  (a0),d0                                     ; 0C970
    lsl.w   #$7,d0                                      ; 0C972
    adda.w  d0,a3                                       ; 0C974
    btst.b  #$3,$0.w(a3)                                ; 0C976
    beq.b   loc_0C9B2                                   ; 0C97C
    move.w  $54(a3),d0                                  ; 0C97E
    cmp.w   $54(a6),d0                                  ; 0C982 altura_do_chao
    bne.b   loc_0C9B2                                   ; 0C986
    move.w  $2c(a3),d0                                  ; 0C988
    sub.w   $2c(a6),d0                                  ; 0C98C x_base
    bpl.b   loc_0C994                                   ; 0C990
    neg.w   d0                                          ; 0C992
loc_0C994:
    cmpi.w  #$a0,d0                                     ; 0C994
    bcc.b   loc_0C9B2                                   ; 0C998
    movea.w $38(a6),a4                                  ; 0C99A registro_de_ia
    clr.b   $1(a4)                                      ; 0C99E
    moveq   #-$1,d0                                     ; 0C9A2
    move.l  d0,$2(a4)                                   ; 0C9A4
    move.l  d0,$6(a4)                                   ; 0C9A8
    move.w  #$1,ccr                                     ; 0C9AC
    rts                                                 ; 0C9B0
loc_0C9B2:
    clr.b   $1(a0)                                      ; 0C9B2
    move.w  #$0,ccr                                     ; 0C9B6
    rts                                                 ; 0C9BA

sub_0C9BC:
    lea.l   $c000.w,a5                                  ; 0C9BC objetos
    tst.b   $0.w(a5)                                    ; 0C9C0
    bpl.b   loc_0C9DA                                   ; 0C9C4
    tst.b   $1(a5)                                      ; 0C9C6
    bne.b   loc_0C9DA                                   ; 0C9CA
    cmpi.b  #$2,$22(a5)                                 ; 0C9CC
    bcc.b   loc_0C9DA                                   ; 0C9D2
    bsr.b   sub_0C9F6                                   ; 0C9D4
    bcs.w   loc_0CA62                                   ; 0C9D6
loc_0C9DA:
    lea.l   $c200.w,a5                                  ; 0C9DA objeto_jogador2
    tst.b   $0.w(a5)                                    ; 0C9DE
    bpl.w   loc_0CA68                                   ; 0C9E2
    tst.b   $1(a5)                                      ; 0C9E6
    bne.b   loc_0CA68                                   ; 0C9EA
    cmpi.b  #$2,$22(a5)                                 ; 0C9EC
    bcc.w   loc_0CA68                                   ; 0C9F2

sub_0C9F6:
    move.w  $54(a5),d0                                  ; 0C9F6
    cmp.w   $54(a6),d0                                  ; 0C9FA altura_do_chao
    bne.b   loc_0CA68                                   ; 0C9FE
    move.w  $2c(a5),d0                                  ; 0CA00
    addi.w  #$10,d0                                     ; 0CA04
    sub.w   $2c(a6),d0                                  ; 0CA08 x_base
    bcs.b   loc_0CA68                                   ; 0CA0C
    cmpi.w  #$20,d0                                     ; 0CA0E
    bcc.b   loc_0CA68                                   ; 0CA12
    move.w  $30(a5),d0                                  ; 0CA14
    addq.w  #$2,d0                                      ; 0CA18
    sub.w   $30(a6),d0                                  ; 0CA1A z_base
    bcs.b   loc_0CA68                                   ; 0CA1E
    cmpi.w  #$4,d0                                      ; 0CA20
    bcc.b   loc_0CA68                                   ; 0CA24
    bset.b  #$2,$0.w(a5)                                ; 0CA26
    move.b  d7,$1(a5)                                   ; 0CA2C
    move.w  $10(a6),$2c(a5)                             ; 0CA30 x
    move.w  $14(a6),$30(a5)                             ; 0CA36 z
    move.w  $18(a6),$34(a5)                             ; 0CA3C y
    move.b  $c(a6),$c(a5)                               ; 0CA42 direcao(b7)/costas(b4)
    move.b  $65(a6),$65(a5)                             ; 0CA48
    clr.b   $7b(a6)                                     ; 0CA4E vulnerabilidade
    clr.w   $0.w(a6)                                    ; 0CA52 flags
    jsr     libera_paleta.l                             ; 0CA56 Libera a linha de paleta do objeto.
    jsr     oculta_sprite.l                             ; 0CA5C Marca o registro de sprite como escondido.
loc_0CA62:
    move.w  #$1,ccr                                     ; 0CA62
    rts                                                 ; 0CA66
loc_0CA68:
    move.w  #$0,ccr                                     ; 0CA68
    rts                                                 ; 0CA6C

* Distancia ao quadrado ate cada jogador e escolha do alvo.
ia_distancias:
    movea.w $38(a6),a4                                  ; 0CA6E registro_de_ia
    clr.b   $1(a4)                                      ; 0CA72
    tst.b   $7b(a6)                                     ; 0CA76 vulnerabilidade
    bmi.b   loc_0CAAC                                   ; 0CA7A
    tst.w   $74(a6)                                     ; 0CA7C parametro_de_aparicao
    bne.b   loc_0CAAC                                   ; 0CA80
    lea.l   $c000.w,a5                                  ; 0CA82 objetos
    bsr.b   sub_0CAAE                                   ; 0CA86
    move.l  d0,$2(a4)                                   ; 0CA88
    bmi.b   loc_0CA94                                   ; 0CA8C
    move.b  #$1,$1(a4)                                  ; 0CA8E
loc_0CA94:
    lea.l   $c200.w,a5                                  ; 0CA94 objeto_jogador2
    bsr.b   sub_0CAAE                                   ; 0CA98
    move.l  d0,$6(a4)                                   ; 0CA9A
    bmi.b   loc_0CAAC                                   ; 0CA9E
    cmp.l   $2(a4),d0                                   ; 0CAA0
    bcc.b   loc_0CAAC                                   ; 0CAA4
    move.b  #$2,$1(a4)                                  ; 0CAA6
loc_0CAAC:
    rts                                                 ; 0CAAC

sub_0CAAE:
    moveq   #-$1,d0                                     ; 0CAAE
    tst.b   $0.w(a5)                                    ; 0CAB0
    beq.b   loc_0CADA                                   ; 0CAB4
    tst.b   $7b(a5)                                     ; 0CAB6
    bmi.b   loc_0CADA                                   ; 0CABA
    move.w  $2c(a5),d0                                  ; 0CABC
    sub.w   $2c(a6),d0                                  ; 0CAC0 x_base
    bcc.b   loc_0CAC8                                   ; 0CAC4
    neg.w   d0                                          ; 0CAC6
loc_0CAC8:
    move.w  $30(a5),d1                                  ; 0CAC8
    sub.w   $30(a6),d1                                  ; 0CACC z_base
    bcc.b   loc_0CAD4                                   ; 0CAD0
    neg.w   d1                                          ; 0CAD2
loc_0CAD4:
    mulu.w  d0,d0                                       ; 0CAD4
    mulu.w  d1,d1                                       ; 0CAD6
    add.l   d1,d0                                       ; 0CAD8
loc_0CADA:
    rts                                                 ; 0CADA

* Entrega as quatro vagas de ataque em $ED5C-$ED5F.
ia_distribui_vagas:
    move.w  $ed5c.w,d0                                  ; 0CADC vaga_p1_esquerda
    move.w  $ed5e.w,d1                                  ; 0CAE0 vaga_p2_esquerda
    movem.w d0-d1,-(a7)                                 ; 0CAE4
    bsr.b   ia_calcula_vagas                            ; 0CAE8 Dois inimigos mais proximos por jogador.
    movem.w (a7)+,d0-d1                                 ; 0CAEA
    tst.b   d0                                          ; 0CAEE
    beq.b   loc_0CB04                                   ; 0CAF0
    move.w  d0,d2                                       ; 0CAF2
    ror.w   #$8,d0                                      ; 0CAF4
    tst.b   d0                                          ; 0CAF6
    beq.b   loc_0CB04                                   ; 0CAF8
    cmp.w   $ed5c.w,d0                                  ; 0CAFA vaga_p1_esquerda
    bne.b   loc_0CB04                                   ; 0CAFE
    move.w  d2,$ed5c.w                                  ; 0CB00 vaga_p1_esquerda
loc_0CB04:
    tst.b   d1                                          ; 0CB04
    beq.b   loc_0CB1A                                   ; 0CB06
    move.w  d1,d3                                       ; 0CB08
    ror.w   #$8,d1                                      ; 0CB0A
    tst.b   d1                                          ; 0CB0C
    beq.b   loc_0CB1A                                   ; 0CB0E
    cmp.w   $ed5e.w,d1                                  ; 0CB10 vaga_p2_esquerda
    bne.b   loc_0CB1A                                   ; 0CB14
    move.w  d3,$ed5e.w                                  ; 0CB16 vaga_p2_esquerda
loc_0CB1A:
    rts                                                 ; 0CB1A

* Dois inimigos mais proximos por jogador.
ia_calcula_vagas:
    clr.l   $ed5c.w                                     ; 0CB1C vaga_p1_esquerda
    lea.l   $c000.w,a3                                  ; 0CB20 objetos
    moveq   #$1,d6                                      ; 0CB24
    move.w  #$2,d7                                      ; 0CB26
    bsr.b   ia_dois_mais_proximos                       ; 0CB2A Escolhe o lado de cada um pelo X.
    move.w  d2,$ed5c.w                                  ; 0CB2C vaga_p1_esquerda
    lea.l   $c200.w,a3                                  ; 0CB30 objeto_jogador2
    moveq   #$2,d6                                      ; 0CB34
    move.w  #$6,d7                                      ; 0CB36
    bsr.b   ia_dois_mais_proximos                       ; 0CB3A Escolhe o lado de cada um pelo X.
    move.w  d2,$ed5e.w                                  ; 0CB3C vaga_p2_esquerda
    rts                                                 ; 0CB40

* Escolhe o lado de cada um pelo X.
ia_dois_mais_proximos:
    lea.l   $ed60.w,a4                                  ; 0CB42 registros_de_ia
    moveq   #-$1,d0                                     ; 0CB46
    moveq   #-$1,d1                                     ; 0CB48
    moveq   #$0,d2                                      ; 0CB4A
    moveq   #$0,d3                                      ; 0CB4C
    moveq   #$f,d4                                      ; 0CB4E
    bsr.b   ia_varre_registros                          ; 0CB50 Varre os 16 registros de $ED60.
    lea.l   $c000.w,a0                                  ; 0CB52 objetos
    movea.l a0,a1                                       ; 0CB56
    moveq   #$0,d7                                      ; 0CB58
    tst.b   d2                                          ; 0CB5A
    beq.b   loc_0CB9C                                   ; 0CB5C
    move.w  d2,d0                                       ; 0CB5E
    lsl.w   #$7,d0                                      ; 0CB60
    adda.w  d0,a0                                       ; 0CB62
    move.w  $30(a0),d0                                  ; 0CB64
    sub.w   $30(a3),d0                                  ; 0CB68
    bpl.b   loc_0CB70                                   ; 0CB6C
    neg.w   d0                                          ; 0CB6E
loc_0CB70:
    move.w  d3,d1                                       ; 0CB70
    beq.b   loc_0CB8C                                   ; 0CB72
    lsl.w   #$7,d1                                      ; 0CB74
    adda.w  d1,a1                                       ; 0CB76
    move.w  $30(a1),d1                                  ; 0CB78
    sub.w   $30(a3),d1                                  ; 0CB7C
    bpl.b   loc_0CB84                                   ; 0CB80
    neg.w   d1                                          ; 0CB82
loc_0CB84:
    sub.w   d0,d1                                       ; 0CB84
    bcc.b   loc_0CB8C                                   ; 0CB86
    exg     a0,a1                                       ; 0CB88
    exg     d2,d3                                       ; 0CB8A
loc_0CB8C:
    rol.w   #$8,d2                                      ; 0CB8C
    move.w  $2c(a0),d0                                  ; 0CB8E
    sub.w   $2c(a3),d0                                  ; 0CB92
    bcs.b   loc_0CB9C                                   ; 0CB96
    rol.w   #$8,d2                                      ; 0CB98
    rol.w   #$8,d3                                      ; 0CB9A
loc_0CB9C:
    add.w   d3,d2                                       ; 0CB9C
    rts                                                 ; 0CB9E

* Varre os 16 registros de $ED60.
ia_varre_registros:
    cmp.b   $1(a4),d6                                   ; 0CBA0
    bne.b   loc_0CBC0                                   ; 0CBA4
    move.l  (a4,d7.w),d5                                ; 0CBA6
    cmp.l   d5,d0                                       ; 0CBAA
    bls.b   loc_0CBB8                                   ; 0CBAC
    move.l  d0,d1                                       ; 0CBAE
    move.b  d2,d3                                       ; 0CBB0
    move.l  d5,d0                                       ; 0CBB2
    move.b  (a4),d2                                     ; 0CBB4
    bra.b   loc_0CBC0                                   ; 0CBB6
loc_0CBB8:
    cmp.l   d5,d1                                       ; 0CBB8
    bls.b   loc_0CBC0                                   ; 0CBBA
    move.l  d5,d1                                       ; 0CBBC
    move.b  (a4),d3                                     ; 0CBBE
loc_0CBC0:
    adda.w  #$a,a4                                      ; 0CBC0
    dbra    d4,ia_varre_registros                       ; 0CBC4
    rts                                                 ; 0CBC8
    dc.w    $4E71,$4E71,$4E71,$4E71                     ; 0CBCA
