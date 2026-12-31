; ====================================================================================================
; Golden Axe (Sega System 16B) - Soldado de maca, todas as cores
; ROM do 68000: $1C846 a $21853
; A6 = objeto em execucao; campos e variaveis identificados aparecem nos comentarios.
; ====================================================================================================

; --------------------------------------------------------------------------------
cria_objeto_1C846:
    move.b  #$8, $70(a6)                            ; 1C846  1d7c00080070  energia
    move.b  #$79, $b(a6)                            ; 1C84C  1d7c0079000b  paleta
    bsr.b   sub_1C88A                               ; 1C852  6136
    move.b  #$20, $3f(a6)                           ; 1C854  1d7c0020003f  variante
    jsr     sub_0C174                               ; 1C85A  4eb90000c174
    moveq   #$7e, d0                                ; 1C860  707e
    jmp     cria_arma                               ; 1C862  4ef90000aeb0

; --------------------------------------------------------------------------------
cria_objeto_1C868:
    move.b  #$10, $70(a6)                           ; 1C868  1d7c00100070  energia
    move.b  #$78, $b(a6)                            ; 1C86E  1d7c0078000b  paleta
    bsr.b   sub_1C88A                               ; 1C874  6114
    move.b  #$21, $3f(a6)                           ; 1C876  1d7c0021003f  variante
    jsr     sub_0C174                               ; 1C87C  4eb90000c174
    moveq   #$7e, d0                                ; 1C882  707e
    jmp     cria_arma                               ; 1C884  4ef90000aeb0

; --------------------------------------------------------------------------------
sub_1C88A:
    lea.l   $1c8be(pc), a0                          ; 1C88A  41fa0032  soldado_de_maca_1
    move.l  a0, $2(a6)                              ; 1C88E  2d480002  manipulador
    lea.l   $1d522(pc), a0                          ; 1C892  41fa0c8e  script_1D522
    move.l  a0, $28(a6)                             ; 1C896  2d480028  script
    move.w  #$f808, $52(a6)                         ; 1C89A  3d7cf8080052
    move.b  #$1, $24(a6)                            ; 1C8A0  1d7c00010024  duracao_do_passo
    move.b  #$ff, $71(a6)                           ; 1C8A6  1d7c00ff0071
    move.b  #$13, $73(a6)                           ; 1C8AC  1d7c00130073  golpes_que_da
    move.b  #$7f, $72(a6)                           ; 1C8B2  1d7c007f0072  golpes_que_recebe
    jmp     aloca_paleta                            ; 1C8B8  4ef900003f6e

; --------------------------------------------------------------------------------
; Manipulador de objeto.
soldado_de_maca_1:
    tst.b   $ec9f.w                                 ; 1C8BE  4a38ec9f  magia_em_curso
    beq.b   loc_1C8E0                               ; 1C8C2  671c
    cmpi.b  #$e, $22(a6)                            ; 1C8C4  0c2e000e0022  estado
    beq.b   loc_1C8DA                               ; 1C8CA  670e
    cmpi.b  #$f, $22(a6)                            ; 1C8CC  0c2e000f0022  estado
    beq.b   loc_1C8DA                               ; 1C8D2  6706
    jmp     sub_0A8A0                               ; 1C8D4  4ef90000a8a0
loc_1C8DA:
    jmp     desenha_base_centro                     ; 1C8DA  4ef9000041fa
loc_1C8E0:
    tst.b   $64(a6)                                 ; 1C8E0  4a2e0064  espera
    beq.b   loc_1C902                               ; 1C8E4  671c
    subq.b  #$1, $64(a6)                            ; 1C8E6  532e0064  espera
    move.b  $58(a6), d0                             ; 1C8EA  102e0058  colisao
    andi.b  #$c0, d0                                ; 1C8EE  020000c0
    bne.b   loc_1C902                               ; 1C8F2  660e
    cmpi.b  #$8, $64(a6)                            ; 1C8F4  0c2e00080064  espera
    bcs.b   loc_1C902                               ; 1C8FA  6506
    move.b  #$7, $64(a6)                            ; 1C8FC  1d7c00070064  espera
loc_1C902:
    jsr     restaura_posicao                        ; 1C902  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    jsr     ia_sorteia_temperamento                 ; 1C908  4eb900018c76  A cada 128 quadros troca +$3D.
    bclr.b  #$7, $d(a6)                             ; 1C90E  08ae0007000d
    tst.b   $79(a6)                                 ; 1C914  4a2e0079  golpe_recebido
    beq.b   loc_1C930                               ; 1C918  6716
    lea.l   $1d4b6(pc), a0                          ; 1C91A  41fa0b9a  tabela_de_reacoes_maca_1
    moveq   #$0, d0                                 ; 1C91E  7000
    move.b  $79(a6), d0                             ; 1C920  102e0079  golpe_recebido
    subq.w  #$1, d0                                 ; 1C924  5340
    add.w   d0, d0                                  ; 1C926  d040
    add.w   d0, d0                                  ; 1C928  d040
    movea.l (a0, d0.w), a0                          ; 1C92A  20700000
    jsr     (a0)                                    ; 1C92E  4e90
loc_1C930:
    btst.b  #$3, $0(a6)                             ; 1C930  082e00030000  flags
    bne.b   loc_1C964                               ; 1C936  662c
    cmpi.b  #$e, $22(a6)                            ; 1C938  0c2e000e0022  estado
    beq.b   loc_1C964                               ; 1C93E  6724
    cmpi.b  #$f, $22(a6)                            ; 1C940  0c2e000f0022  estado
    beq.b   loc_1C964                               ; 1C946  671c
    cmpi.w  #$1500, $54(a6)                         ; 1C948  0c6e15000054  altura_do_chao
    bcs.b   loc_1C964                               ; 1C94E  6514
    cmpi.w  #$1400, $18(a6)                         ; 1C950  0c6e14000018  y
    bcs.b   loc_1C964                               ; 1C956  650c
    moveq   #$2, d1                                 ; 1C958  7202
    jsr     ia_perde_registro                       ; 1C95A  4eb9000195b2  Libera o registro e conta a derrota.
    bsr.w   sub_1D2AE                               ; 1C960  6100094c
loc_1C964:
    moveq   #$0, d6                                 ; 1C964  7c00
    moveq   #$0, d7                                 ; 1C966  7e00
    movea.w $38(a6), a4                             ; 1C968  386e0038  registro_de_ia
    lea.l   $1d44a(pc), a0                          ; 1C96C  41fa0adc  tabela_de_estados_maca_1
    moveq   #$0, d0                                 ; 1C970  7000
    move.b  $22(a6), d0                             ; 1C972  102e0022  estado
    add.w   d0, d0                                  ; 1C976  d040
    add.w   d0, d0                                  ; 1C978  d040
    movea.l (a0, d0.w), a0                          ; 1C97A  20700000
    jmp     (a0)                                    ; 1C97E  4ed0
loc_1C980:
    move.b  #$0, $22(a6)                            ; 1C980  1d7c00000022  estado
    lea.l   $1d522(pc), a0                          ; 1C986  41fa0b9a  script_1D522
    move.l  a0, $28(a6)                             ; 1C98A  2d480028  script
    andi.b  #$1, $23(a6)                            ; 1C98E  022e00010023  passo_do_script
    move.b  #$1, $24(a6)                            ; 1C994  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 1C99A  7000
    move.w  d0, $40(a6)                             ; 1C99C  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 1C9A0  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 1C9A4  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 1C9A8  3d40004a  alvo_vel_z

; --------------------------------------------------------------------------------
maca_1_estado_00_parado:
    tst.w   $74(a6)                                 ; 1C9AC  4a6e0074  parametro_de_aparicao
    beq.b   loc_1C9D8                               ; 1C9B0  6726
    cmpi.w  #$1000, $74(a6)                         ; 1C9B2  0c6e10000074  parametro_de_aparicao
    bcs.b   loc_1C9CC                               ; 1C9B8  6512
    move.w  $74(a6), d0                             ; 1C9BA  302e0074  parametro_de_aparicao
    andi.w  #$f, d0                                 ; 1C9BE  0240000f
    cmp.w   $ed5a.w, d0                             ; 1C9C2  b078ed5a  inimigos_vivos
    bcc.b   loc_1C9D4                               ; 1C9C6  640c
    bra.w   loc_1D392                               ; 1C9C8  600009c8
loc_1C9CC:
    subq.w  #$1, $74(a6)                            ; 1C9CC  536e0074  parametro_de_aparicao
    bra.w   loc_1D392                               ; 1C9D0  600009c0
loc_1C9D4:
    clr.w   $74(a6)                                 ; 1C9D4  426e0074  parametro_de_aparicao
loc_1C9D8:
    bsr.w   maca_1_estado_26_sem_uso                ; 1C9D8  610005bc
    tst.w   d3                                      ; 1C9DC  4a43
    bpl.w   loc_1CFB2                               ; 1C9DE  6a0005d2
    tst.b   $1(a4)                                  ; 1C9E2  4a2c0001
    bne.w   loc_1C9F4                               ; 1C9E6  6600000c
    jsr     ia_montaria_livre                       ; 1C9EA  4eb90000c924  Procura montaria sem dono mais proxima que o jogador.
    bcc.w   loc_1D392                               ; 1C9F0  640009a0
loc_1C9F4:
    move.b  #$1, $22(a6)                            ; 1C9F4  1d7c00010022  estado
    clr.b   $23(a6)                                 ; 1C9FA  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 1C9FE  1d7c00010024  duracao_do_passo
    moveq   #$20, d0                                ; 1CA04  7020
    move.w  d0, $42(a6)                             ; 1CA06  3d400042  acel_x
    move.w  d0, $48(a6)                             ; 1CA0A  3d400048  acel_z

; --------------------------------------------------------------------------------
maca_1_estado_01_perseguindo:
    bsr.w   maca_1_estado_26_sem_uso                ; 1CA0E  61000586
    tst.w   d3                                      ; 1CA12  4a43
    bpl.w   loc_1CFB2                               ; 1CA14  6a00059c
    tst.b   $1(a4)                                  ; 1CA18  4a2c0001
    bne.b   loc_1CA84                               ; 1CA1C  6666
    jsr     ia_montaria_livre                       ; 1CA1E  4eb90000c924  Procura montaria sem dono mais proxima que o jogador.
    bcc.w   loc_1C980                               ; 1CA24  6400ff5a
    movea.l a3, a5                                  ; 1CA28  2a4b
    moveq   #$0, d7                                 ; 1CA2A  7e00
    move.w  $2c(a5), d0                             ; 1CA2C  302d002c
    addq.w  #$4, d0                                 ; 1CA30  5840
    sub.w   $2c(a6), d0                             ; 1CA32  906e002c  x_base
    bcs.w   loc_1CB52                               ; 1CA36  6500011a
    cmpi.w  #$8, d0                                 ; 1CA3A  0c400008
    bcc.w   loc_1CB52                               ; 1CA3E  64000112
    move.w  $30(a5), d0                             ; 1CA42  302d0030
    addq.w  #$2, d0                                 ; 1CA46  5440
    sub.w   $30(a6), d0                             ; 1CA48  906e0030  z_base
    bcs.w   loc_1CB52                               ; 1CA4C  65000104
    cmpi.w  #$4, d0                                 ; 1CA50  0c400004
    bcc.w   loc_1CB52                               ; 1CA54  640000fc
    bset.b  #$2, $0(a5)                             ; 1CA58  08ed00020000
    move.b  $70(a6), $f0(a5)                        ; 1CA5E  1b6e007000f0  energia
    move.b  $3f(a6), $bf(a5)                        ; 1CA64  1b6e003f00bf  variante
    move.b  $b(a6), $8b(a5)                         ; 1CA6A  1b6e000b008b  paleta
    clr.b   $7b(a6)                                 ; 1CA70  422e007b  vulnerabilidade
    clr.w   $0(a6)                                  ; 1CA74  426e0000  flags
    jsr     libera_paleta                           ; 1CA78  4eb90000400e  Libera a linha de paleta do objeto.
    jmp     oculta_sprite                           ; 1CA7E  4ef900004400
loc_1CA84:
    cmpi.b  #$1, $24(a6)                            ; 1CA84  0c2e00010024  duracao_do_passo
    bne.w   loc_1D392                               ; 1CA8A  66000906
    move.b  $8(a6), d0                              ; 1CA8E  102e0008  numero_do_slot
    lea.l   $c000.w, a5                             ; 1CA92  4bf8c000  objetos
    move.w  #$ffd8, d7                              ; 1CA96  3e3cffd8
    cmp.b   $ed5c.w, d0                             ; 1CA9A  b038ed5c  vaga_p1_esquerda
    beq.w   loc_1CB52                               ; 1CA9E  670000b2
    move.w  #$28, d7                                ; 1CAA2  3e3c0028
    cmp.b   $ed5d.w, d0                             ; 1CAA6  b038ed5d  vaga_p1_direita
    beq.w   loc_1CB52                               ; 1CAAA  670000a6
    lea.l   $c200.w, a5                             ; 1CAAE  4bf8c200  objeto_jogador2
    move.w  #$ffd8, d7                              ; 1CAB2  3e3cffd8
    cmp.b   $ed5e.w, d0                             ; 1CAB6  b038ed5e  vaga_p2_esquerda
    beq.w   loc_1CB52                               ; 1CABA  67000096
    move.w  #$28, d7                                ; 1CABE  3e3c0028
    cmp.b   $ed5f.w, d0                             ; 1CAC2  b038ed5f  vaga_p2_direita
    beq.w   loc_1CB52                               ; 1CAC6  6700008a
    moveq   #$0, d7                                 ; 1CACA  7e00
    move.w  #$2, d0                                 ; 1CACC  303c0002
    move.w  #$6, d3                                 ; 1CAD0  363c0006
    lea.l   $ed5c.w, a0                             ; 1CAD4  41f8ed5c  vaga_p1_esquerda
    lea.l   $c200.w, a3                             ; 1CAD8  47f8c200  objeto_jogador2
    lea.l   $c000.w, a5                             ; 1CADC  4bf8c000  objetos
    cmpi.b  #$2, $1(a4)                             ; 1CAE0  0c2c00020001
    beq.b   loc_1CAFC                               ; 1CAE6  6714
    move.w  #$6, d0                                 ; 1CAE8  303c0006
    move.w  #$2, d3                                 ; 1CAEC  363c0002
    lea.l   $ed5e.w, a0                             ; 1CAF0  41f8ed5e  vaga_p2_esquerda
    lea.l   $c000.w, a3                             ; 1CAF4  47f8c000  objetos
    lea.l   $c200.w, a5                             ; 1CAF8  4bf8c200  objeto_jogador2
loc_1CAFC:
    tst.w   (a4, d0.w)                              ; 1CAFC  4a740000
    bmi.b   loc_1CB0A                               ; 1CB00  6b08
    tst.b   (a0)+                                   ; 1CB02  4a18
    beq.b   loc_1CB52                               ; 1CB04  674c
    tst.b   (a0)+                                   ; 1CB06  4a18
    beq.b   loc_1CB52                               ; 1CB08  6748
loc_1CB0A:
    movea.l a3, a5                                  ; 1CB0A  2a4b
    move.w  $2c(a5), d1                             ; 1CB0C  322d002c
    sub.w   $2c(a6), d1                             ; 1CB10  926e002c  x_base
    move.w  $30(a5), d2                             ; 1CB14  342d0030
    sub.w   $30(a6), d2                             ; 1CB18  946e0030  z_base
    move.l  (a4, d3.w), d0                          ; 1CB1C  20343000
    lea.l   $1d43a(pc), a1                          ; 1CB20  43fa0918
    moveq   #$0, d3                                 ; 1CB24  7600
    move.b  $3d(a6), d3                             ; 1CB26  162e003d  temperamento
    add.w   d3, d3                                  ; 1CB2A  d643
    add.b   $8(a6), d3                              ; 1CB2C  d62e0008  numero_do_slot
    andi.w  #$e, d3                                 ; 1CB30  0243000e
    move.w  (a1, d3.w), d3                          ; 1CB34  36313000
    sub.l   d0, d3                                  ; 1CB38  9680
    bcs.b   loc_1CBB0                               ; 1CB3A  6574
    neg.w   d1                                      ; 1CB3C  4441
    neg.w   d2                                      ; 1CB3E  4442
    cmpi.w  #$200, d3                               ; 1CB40  0c430200
    bcc.b   loc_1CBB0                               ; 1CB44  646a
    clr.w   $44(a6)                                 ; 1CB46  426e0044  alvo_vel_x
    clr.w   $4a(a6)                                 ; 1CB4A  426e004a  alvo_vel_z
    bra.w   loc_1CC6C                               ; 1CB4E  6000011c
loc_1CB52:
    move.w  $2c(a5), d1                             ; 1CB52  322d002c
    add.w   d7, d1                                  ; 1CB56  d247
    sub.w   $2c(a6), d1                             ; 1CB58  926e002c  x_base
    move.w  $30(a5), d2                             ; 1CB5C  342d0030
    tst.w   d7                                      ; 1CB60  4a47
    bne.b   loc_1CB6A                               ; 1CB62  6606
    bset.b  #$7, $d(a6)                             ; 1CB64  08ee0007000d
loc_1CB6A:
    sub.w   $30(a6), d2                             ; 1CB6A  946e0030  z_base
    move.w  d2, d3                                  ; 1CB6E  3602
    bpl.b   loc_1CB74                               ; 1CB70  6a02
    neg.w   d3                                      ; 1CB72  4443
loc_1CB74:
    cmpi.w  #$3, d3                                 ; 1CB74  0c430003
    bcc.b   loc_1CBB0                               ; 1CB78  6436
    tst.w   d7                                      ; 1CB7A  4a47
    beq.b   loc_1CBB0                               ; 1CB7C  6732
    bpl.b   loc_1CB86                               ; 1CB7E  6a06
    move.w  d1, d3                                  ; 1CB80  3601
    bmi.b   loc_1CBB0                               ; 1CB82  6b2c
    bra.b   loc_1CB8C                               ; 1CB84  6006
loc_1CB86:
    move.w  d1, d3                                  ; 1CB86  3601
    bpl.b   loc_1CBB0                               ; 1CB88  6a26
    neg.w   d3                                      ; 1CB8A  4443
loc_1CB8C:
    cmpi.w  #$60, d3                                ; 1CB8C  0c430060
    bcs.b   loc_1CBB0                               ; 1CB90  651e
    tst.b   $64(a6)                                 ; 1CB92  4a2e0064  espera
    bne.b   loc_1CBB0                               ; 1CB96  6618
    move.w  $ed32.w, d4                             ; 1CB98  3838ed32  camera_x
    addi.w  #$a0, d4                                ; 1CB9C  064400a0
    sub.w   $2c(a6), d4                             ; 1CBA0  986e002c  x_base
    bpl.b   loc_1CBA8                               ; 1CBA4  6a02
    neg.w   d4                                      ; 1CBA6  4444
loc_1CBA8:
    cmpi.w  #$80, d4                                ; 1CBA8  0c440080
    bcs.w   loc_1CD48                               ; 1CBAC  6500019a
loc_1CBB0:
    moveq   #$0, d6                                 ; 1CBB0  7c00
    tst.w   d7                                      ; 1CBB2  4a47
    bmi.b   loc_1CBBC                               ; 1CBB4  6b06
    bne.b   loc_1CBC8                               ; 1CBB6  6610
    tst.w   d1                                      ; 1CBB8  4a41
    bpl.b   loc_1CBC8                               ; 1CBBA  6a0c
loc_1CBBC:
    bsr.b   sub_1CBDA                               ; 1CBBC  611c
    tst.w   d0                                      ; 1CBBE  4a40
    bmi.w   loc_1CD32                               ; 1CBC0  6b000170
    bra.w   loc_1CC6C                               ; 1CBC4  600000a6
loc_1CBC8:
    neg.w   d1                                      ; 1CBC8  4441
    bsr.b   sub_1CBDA                               ; 1CBCA  610e
    tst.w   d0                                      ; 1CBCC  4a40
    bmi.w   loc_1CD32                               ; 1CBCE  6b000162
    neg.w   $44(a6)                                 ; 1CBD2  446e0044  alvo_vel_x
    bra.w   loc_1CC6C                               ; 1CBD6  60000094

; --------------------------------------------------------------------------------
sub_1CBDA:
    tst.w   d1                                      ; 1CBDA  4a41
    bpl.b   sub_1CC24                               ; 1CBDC  6a46
    tst.b   $64(a6)                                 ; 1CBDE  4a2e0064  espera
    beq.b   loc_1CBEE                               ; 1CBE2  670a
    bsr.w   sub_1CC24                               ; 1CBE4  6100003e
    neg.w   $44(a6)                                 ; 1CBE8  446e0044  alvo_vel_x
    rts                                             ; 1CBEC  4e75
loc_1CBEE:
    neg.w   d1                                      ; 1CBEE  4441
    cmpi.w  #$10, d1                                ; 1CBF0  0c410010
    bcc.b   loc_1CC04                               ; 1CBF4  640e
    tst.w   d7                                      ; 1CBF6  4a47
    beq.b   loc_1CC04                               ; 1CBF8  670a
    tst.w   d2                                      ; 1CBFA  4a42
    beq.b   sub_1CC24                               ; 1CBFC  6726
    bset.b  #$1, d6                                 ; 1CBFE  08c60001
    bra.b   loc_1CC28                               ; 1CC02  6024
loc_1CC04:
    bset.b  #$1, d6                                 ; 1CC04  08c60001
    move.w  d2, d3                                  ; 1CC08  3602
    bpl.b   loc_1CC0E                               ; 1CC0A  6a02
    neg.w   d3                                      ; 1CC0C  4443
loc_1CC0E:
    tst.b   d7                                      ; 1CC0E  4a07
    beq.b   loc_1CC28                               ; 1CC10  6716
    cmpi.w  #$10, d3                                ; 1CC12  0c430010
    bcs.b   loc_1CC20                               ; 1CC16  6508
    cmpi.w  #$80, d1                                ; 1CC18  0c410080
    bcc.b   loc_1CC68                               ; 1CC1C  644a
    bra.b   loc_1CC38                               ; 1CC1E  6018
loc_1CC20:
    neg.w   d2                                      ; 1CC20  4442
    bra.b   loc_1CC2C                               ; 1CC22  6008

; --------------------------------------------------------------------------------
sub_1CC24:
    bset.b  #$0, d6                                 ; 1CC24  08c60000
loc_1CC28:
    tst.w   d2                                      ; 1CC28  4a42
    beq.b   loc_1CC38                               ; 1CC2A  670c
loc_1CC2C:
    bpl.b   loc_1CC34                               ; 1CC2C  6a06
    bset.b  #$2, d6                                 ; 1CC2E  08c60002
    bra.b   loc_1CC38                               ; 1CC32  6004
loc_1CC34:
    bset.b  #$3, d6                                 ; 1CC34  08c60003
loc_1CC38:
    lea.l   $198a4.l, a0                            ; 1CC38  41f9000198a4
    andi.w  #$f, d6                                 ; 1CC3E  0246000f
    add.w   d6, d6                                  ; 1CC42  dc46
    add.w   d6, d6                                  ; 1CC44  dc46
    adda.w  d6, a0                                  ; 1CC46  d0c6
    move.w  (a0)+, d0                               ; 1CC48  3018
    move.w  (a0)+, d6                               ; 1CC4A  3c18
    btst.b  #$3, $0(a6)                             ; 1CC4C  082e00030000  flags
    bne.b   loc_1CC5C                               ; 1CC52  6608
    add.w   d0, d0                                  ; 1CC54  d040
    add.w   d0, d0                                  ; 1CC56  d040
    add.w   d6, d6                                  ; 1CC58  dc46
    add.w   d6, d6                                  ; 1CC5A  dc46
loc_1CC5C:
    move.w  d0, $44(a6)                             ; 1CC5C  3d400044  alvo_vel_x
    move.w  d6, $4a(a6)                             ; 1CC60  3d46004a  alvo_vel_z
    moveq   #$0, d0                                 ; 1CC64  7000
    rts                                             ; 1CC66  4e75
loc_1CC68:
    moveq   #$ff, d0                                ; 1CC68  70ff
    rts                                             ; 1CC6A  4e75
loc_1CC6C:
    move.b  $58(a6), d0                             ; 1CC6C  102e0058  colisao
    andi.w  #$c0, d0                                ; 1CC70  024000c0
    beq.b   loc_1CC90                               ; 1CC74  671a
    move.w  $40(a6), d1                             ; 1CC76  322e0040  vel_x
    btst.b  #$6, d0                                 ; 1CC7A  08000006
    bne.b   loc_1CC82                               ; 1CC7E  6602
    neg.w   d1                                      ; 1CC80  4441
loc_1CC82:
    tst.w   d1                                      ; 1CC82  4a41
    bmi.b   loc_1CC90                               ; 1CC84  6b0a
    cmpi.w  #$41, $66(a6)                           ; 1CC86  0c6e00410066  altura_do_degrau
    bcs.w   loc_1CE56                               ; 1CC8C  650001c8
loc_1CC90:
    moveq   #$0, d1                                 ; 1CC90  7200
    move.w  $2c(a5), d0                             ; 1CC92  302d002c
    sub.w   $2c(a6), d0                             ; 1CC96  906e002c  x_base
    beq.b   loc_1CCBE                               ; 1CC9A  6722
    tst.w   d0                                      ; 1CC9C  4a40
    bpl.b   loc_1CCB0                               ; 1CC9E  6a10
    bset.b  #$7, $c(a6)                             ; 1CCA0  08ee0007000c  direcao(b7)/costas(b4)
    tst.w   $44(a6)                                 ; 1CCA6  4a6e0044  alvo_vel_x
    bmi.b   loc_1CCBE                               ; 1CCAA  6b12
    moveq   #$1, d1                                 ; 1CCAC  7201
    bra.b   loc_1CCBE                               ; 1CCAE  600e
loc_1CCB0:
    bclr.b  #$7, $c(a6)                             ; 1CCB0  08ae0007000c  direcao(b7)/costas(b4)
    tst.w   $44(a6)                                 ; 1CCB6  4a6e0044  alvo_vel_x
    bpl.b   loc_1CCBE                               ; 1CCBA  6a02
    moveq   #$1, d1                                 ; 1CCBC  7201
loc_1CCBE:
    bset.b  #$4, $c(a6)                             ; 1CCBE  08ee0004000c  direcao(b7)/costas(b4)
    move.w  $30(a5), d0                             ; 1CCC4  302d0030
    addq.w  #$4, d0                                 ; 1CCC8  5840
    sub.w   $30(a6), d0                             ; 1CCCA  906e0030  z_base
    bpl.b   loc_1CCD6                               ; 1CCCE  6a06
    bclr.b  #$4, $c(a6)                             ; 1CCD0  08ae0004000c  direcao(b7)/costas(b4)
loc_1CCD6:
    btst.b  #$4, $c(a6)                             ; 1CCD6  082e0004000c  direcao(b7)/costas(b4)
    beq.b   loc_1CCF2                               ; 1CCDC  6714
    lea.l   $1d546(pc), a0                          ; 1CCDE  41fa0866  script_1D546
    tst.w   $4a(a6)                                 ; 1CCE2  4a6e004a  alvo_vel_z
    bmi.b   loc_1CCEC                               ; 1CCE6  6b04
    tst.w   d1                                      ; 1CCE8  4a41
    beq.b   loc_1CD04                               ; 1CCEA  6718
loc_1CCEC:
    lea.l   $1d59a(pc), a0                          ; 1CCEC  41fa08ac  script_1D59A
    bra.b   loc_1CD04                               ; 1CCF0  6012
loc_1CCF2:
    lea.l   $1d5ee(pc), a0                          ; 1CCF2  41fa08fa  script_1D5EE
    tst.w   $4a(a6)                                 ; 1CCF6  4a6e004a  alvo_vel_z
    bpl.b   loc_1CD00                               ; 1CCFA  6a04
    tst.w   d1                                      ; 1CCFC  4a41
    beq.b   loc_1CD04                               ; 1CCFE  6704
loc_1CD00:
    lea.l   $1d642(pc), a0                          ; 1CD00  41fa0940  script_1D642
loc_1CD04:
    cmp.b   $25(a6), d1                             ; 1CD04  b22e0025
    beq.b   loc_1CD12                               ; 1CD08  6708
    neg.b   $23(a6)                                 ; 1CD0A  442e0023  passo_do_script
    addq.b  #$5, $23(a6)                            ; 1CD0E  5a2e0023  passo_do_script
loc_1CD12:
    move.b  d1, $25(a6)                             ; 1CD12  1d410025
    move.l  a0, $28(a6)                             ; 1CD16  2d480028  script
    tst.w   $44(a6)                                 ; 1CD1A  4a6e0044  alvo_vel_x
    bne.w   loc_1D392                               ; 1CD1E  66000672
    tst.w   $4a(a6)                                 ; 1CD22  4a6e004a  alvo_vel_z
    bne.w   loc_1D392                               ; 1CD26  6600066a
    addq.b  #$1, $24(a6)                            ; 1CD2A  522e0024  duracao_do_passo
    bra.w   loc_1D392                               ; 1CD2E  60000662
loc_1CD32:
    clr.b   $3c(a6)                                 ; 1CD32  422e003c
    move.w  #$40, d0                                ; 1CD36  303c0040
    neg.w   d7                                      ; 1CD3A  4447
    move.w  #$300, $44(a6)                          ; 1CD3C  3d7c03000044  alvo_vel_x
    lea.l   $1d696(pc), a0                          ; 1CD42  41fa0952  script_1D696
    bra.b   loc_1CD5C                               ; 1CD46  6014
loc_1CD48:
    move.b  #$1, $3c(a6)                            ; 1CD48  1d7c0001003c
    move.w  #$ffa0, d0                              ; 1CD4E  303cffa0
    move.w  #$400, $44(a6)                          ; 1CD52  3d7c04000044  alvo_vel_x
    lea.l   $1d6ea(pc), a0                          ; 1CD58  41fa0990  script_1D6EA
loc_1CD5C:
    move.l  a0, $28(a6)                             ; 1CD5C  2d480028  script
    bclr.b  #$7, $c(a6)                             ; 1CD60  08ae0007000c  direcao(b7)/costas(b4)
    move.w  #$80, $42(a6)                           ; 1CD66  3d7c00800042  acel_x
    tst.w   d7                                      ; 1CD6C  4a47
    bmi.b   loc_1CD7C                               ; 1CD6E  6b0c
    bset.b  #$7, $c(a6)                             ; 1CD70  08ee0007000c  direcao(b7)/costas(b4)
    neg.w   $44(a6)                                 ; 1CD76  446e0044  alvo_vel_x
    neg.w   d0                                      ; 1CD7A  4440
loc_1CD7C:
    add.w   $2c(a5), d0                             ; 1CD7C  d06d002c
    move.w  d0, $3a(a6)                             ; 1CD80  3d40003a
    move.b  #$2, $22(a6)                            ; 1CD84  1d7c00020022  estado
    moveq   #$0, d0                                 ; 1CD8A  7000
    move.w  d0, $46(a6)                             ; 1CD8C  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 1CD90  3d40004a  alvo_vel_z
    move.b  d0, $23(a6)                             ; 1CD94  1d400023  passo_do_script
    move.b  #$1, $24(a6)                            ; 1CD98  1d7c00010024  duracao_do_passo

; --------------------------------------------------------------------------------
maca_1_estado_02_investida:
    move.w  $3a(a6), d0                             ; 1CD9E  302e003a
    sub.w   $2c(a6), d0                             ; 1CDA2  906e002c  x_base
    tst.w   $44(a6)                                 ; 1CDA6  4a6e0044  alvo_vel_x
    bmi.b   loc_1CDB2                               ; 1CDAA  6b06
    tst.w   d0                                      ; 1CDAC  4a40
    bpl.b   loc_1CDB6                               ; 1CDAE  6a06
    bra.b   loc_1CDD6                               ; 1CDB0  6024
loc_1CDB2:
    tst.w   d0                                      ; 1CDB2  4a40
    bpl.b   loc_1CDD6                               ; 1CDB4  6a20
loc_1CDB6:
    move.b  $58(a6), d0                             ; 1CDB6  102e0058  colisao
    andi.w  #$c0, d0                                ; 1CDBA  024000c0
    beq.w   loc_1D392                               ; 1CDBE  670005d2
    cmpi.w  #$41, $66(a6)                           ; 1CDC2  0c6e00410066  altura_do_degrau
    bcs.w   loc_1CE56                               ; 1CDC8  6500008c
    move.b  #$1e, $64(a6)                           ; 1CDCC  1d7c001e0064  espera
    bra.w   loc_1C9F4                               ; 1CDD2  6000fc20
loc_1CDD6:
    tst.b   $3c(a6)                                 ; 1CDD6  4a2e003c
    bne.b   loc_1CDE0                               ; 1CDDA  6604
    bra.w   loc_1C9F4                               ; 1CDDC  6000fc16
loc_1CDE0:
    move.b  #$3, $22(a6)                            ; 1CDE0  1d7c00030022  estado
    move.w  #$fd00, $4c(a6)                         ; 1CDE6  3d7cfd00004c  vel_y
    clr.b   $23(a6)                                 ; 1CDEC  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 1CDF0  1d7c00010024  duracao_do_passo
    lea.l   $1d9a6(pc), a0                          ; 1CDF6  41fa0bae  script_1D9A6
    move.l  a0, $28(a6)                             ; 1CDFA  2d480028  script
    bclr.b  #$4, $58(a6)                            ; 1CDFE  08ae00040058  colisao
    clr.b   $25(a6)                                 ; 1CE04  422e0025

; --------------------------------------------------------------------------------
maca_1_estado_03_salto_da_investida:
    btst.b  #$4, $58(a6)                            ; 1CE08  082e00040058  colisao
    bne.b   loc_1CE38                               ; 1CE0E  6628
    tst.b   $25(a6)                                 ; 1CE10  4a2e0025
    bne.b   loc_1CE30                               ; 1CE14  661a
    move.b  $58(a6), d0                             ; 1CE16  102e0058  colisao
    andi.w  #$c0, d0                                ; 1CE1A  024000c0
    bne.b   loc_1CE30                               ; 1CE1E  6610
    moveq   #$1, d5                                 ; 1CE20  7a01
    move.l  a5, -(a7)                               ; 1CE22  2f0d
    moveq   #$0, d0                                 ; 1CE24  7000
    movea.l (a7)+, a5                               ; 1CE26  2a5f
    tst.b   d0                                      ; 1CE28  4a00
    beq.w   loc_1D392                               ; 1CE2A  67000566
    bra.b   loc_1CE38                               ; 1CE2E  6008
loc_1CE30:
    clr.w   $40(a6)                                 ; 1CE30  426e0040  vel_x
    clr.w   $44(a6)                                 ; 1CE34  426e0044  alvo_vel_x
loc_1CE38:
    move.b  #$80, d6                                ; 1CE38  1c3c0080
    moveq   #$0, d7                                 ; 1CE3C  7e00
    tst.w   $44(a6)                                 ; 1CE3E  4a6e0044  alvo_vel_x
    bmi.w   loc_1C9F4                               ; 1CE42  6b00fbb0
    move.b  #$40, d6                                ; 1CE46  1c3c0040
    bra.w   loc_1C9F4                               ; 1CE4A  6000fba8

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_1CE4E:
    move.b  #$5, $22(a6)                            ; 1CE4E  1d7c00050022  estado
    bra.b   loc_1CE5C                               ; 1CE54  6006
loc_1CE56:
    move.b  #$4, $22(a6)                            ; 1CE56  1d7c00040022  estado
loc_1CE5C:
    lea.l   $1d9be(pc), a0                          ; 1CE5C  41fa0b60  script_1D9BE
    move.l  a0, $28(a6)                             ; 1CE60  2d480028  script
    move.b  #$7, $24(a6)                            ; 1CE64  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 1CE6A  7000
    move.b  d0, $23(a6)                             ; 1CE6C  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 1CE70  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 1CE74  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 1CE78  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 1CE7C  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 1CE80  3d40004a  alvo_vel_z
    move.w  #$10, $42(a6)                           ; 1CE84  3d7c00100042  acel_x
    bclr.b  #$4, $58(a6)                            ; 1CE8A  08ae00040058  colisao

; --------------------------------------------------------------------------------
maca_1_estado_04_salto_de_degrau:
    cmpi.b  #$1, $23(a6)                            ; 1CE90  0c2e00010023  passo_do_script
    bcs.w   loc_1D392                               ; 1CE96  650004fa
    bne.b   loc_1CEC0                               ; 1CE9A  6624
    cmpi.b  #$1, $24(a6)                            ; 1CE9C  0c2e00010024  duracao_do_passo
    bne.w   loc_1D392                               ; 1CEA2  660004ee
    move.w  #$fa00, d0                              ; 1CEA6  303cfa00
    cmpi.b  #$4, $22(a6)                            ; 1CEAA  0c2e00040022  estado
    beq.b   loc_1CEB6                               ; 1CEB0  6704
    move.w  #$f800, d0                              ; 1CEB2  303cf800
loc_1CEB6:
    move.w  d0, $4c(a6)                             ; 1CEB6  3d40004c  vel_y
    bclr.b  #$4, $58(a6)                            ; 1CEBA  08ae00040058  colisao
loc_1CEC0:
    btst.b  #$4, $58(a6)                            ; 1CEC0  082e00040058  colisao
    bne.b   loc_1CEF6                               ; 1CEC6  662e
    move.b  #$ff, $24(a6)                           ; 1CEC8  1d7c00ff0024  duracao_do_passo
    move.b  #$2, $23(a6)                            ; 1CECE  1d7c00020023  passo_do_script
    tst.b   $4c(a6)                                 ; 1CED4  4a2e004c  vel_y
    bmi.b   loc_1CEE0                               ; 1CED8  6b06
    move.b  #$3, $23(a6)                            ; 1CEDA  1d7c00030023  passo_do_script
loc_1CEE0:
    move.w  #$ff00, d1                              ; 1CEE0  323cff00
    btst.b  #$7, $c(a6)                             ; 1CEE4  082e0007000c  direcao(b7)/costas(b4)
    bne.b   loc_1CEEE                               ; 1CEEA  6602
    neg.w   d1                                      ; 1CEEC  4441
loc_1CEEE:
    move.w  d1, $44(a6)                             ; 1CEEE  3d410044  alvo_vel_x
    bra.w   loc_1D392                               ; 1CEF2  6000049e
loc_1CEF6:
    cmpi.b  #$4, $23(a6)                            ; 1CEF6  0c2e00040023  passo_do_script
    beq.b   loc_1CF26                               ; 1CEFC  6728
    move.b  #$4, $22(a6)                            ; 1CEFE  1d7c00040022  estado
    lea.l   $1d9be(pc), a0                          ; 1CF04  41fa0ab8  script_1D9BE
    move.l  a0, $28(a6)                             ; 1CF08  2d480028  script
    move.b  #$4, $23(a6)                            ; 1CF0C  1d7c00040023  passo_do_script
    move.b  #$7, $24(a6)                            ; 1CF12  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 1CF18  7000
    move.w  d0, $40(a6)                             ; 1CF1A  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 1CF1E  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 1CF22  3d400044  alvo_vel_x
loc_1CF26:
    cmpi.b  #$1, $24(a6)                            ; 1CF26  0c2e00010024  duracao_do_passo
    beq.w   loc_1C980                               ; 1CF2C  6700fa52
    bra.w   loc_1D392                               ; 1CF30  60000460
loc_1CF34:
    move.b  #$19, $22(a6)                           ; 1CF34  1d7c00190022  estado
    lea.l   $1da06(pc), a0                          ; 1CF3A  41fa0aca  script_1DA06
    move.l  a0, $28(a6)                             ; 1CF3E  2d480028  script
    move.b  #$1, $24(a6)                            ; 1CF42  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 1CF48  7000
    move.b  d0, $23(a6)                             ; 1CF4A  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 1CF4E  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 1CF52  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 1CF56  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 1CF5A  3d400046  vel_z
    move.w  d0, $48(a6)                             ; 1CF5E  3d400048  acel_z
    move.w  d0, $4a(a6)                             ; 1CF62  3d40004a  alvo_vel_z

; --------------------------------------------------------------------------------
maca_1_estado_25_pulo_contra_montado:
    cmpi.b  #$1, $23(a6)                            ; 1CF66  0c2e00010023  passo_do_script
    bcs.w   loc_1D392                               ; 1CF6C  65000424
    bne.b   loc_1CF88                               ; 1CF70  6616
    cmpi.b  #$1, $24(a6)                            ; 1CF72  0c2e00010024  duracao_do_passo
    bne.w   loc_1D392                               ; 1CF78  66000418
    move.w  #$fc00, $4c(a6)                         ; 1CF7C  3d7cfc00004c  vel_y
    bclr.b  #$4, $58(a6)                            ; 1CF82  08ae00040058  colisao
loc_1CF88:
    btst.b  #$4, $58(a6)                            ; 1CF88  082e00040058  colisao
    bne.w   loc_1C980                               ; 1CF8E  6600f9f0
    bra.w   loc_1D392                               ; 1CF92  600003fe

; --------------------------------------------------------------------------------
maca_1_estado_26_sem_uso:
    move.w  $ec2a.w, d0                             ; 1CF96  3038ec2a  contador_de_quadros
    andi.w  #$7, d0                                 ; 1CF9A  02400007
    cmp.b   $f(a6), d0                              ; 1CF9E  b02e000f  fase_de_decisao
    beq.b   loc_1CFA8                               ; 1CFA2  6704
    moveq   #$ff, d3                                ; 1CFA4  76ff
    rts                                             ; 1CFA6  4e75
loc_1CFA8:
    lea.l   $1d4e2(pc), a1                          ; 1CFA8  43fa0538  tabela_de_alcance_dos_golpes_maca_1
    jmp     ia_escolhe_ataque                       ; 1CFAC  4ef90000a95a
loc_1CFB2:
    move.b  $3d(a6), d0                             ; 1CFB2  102e003d  temperamento
    andi.b  #$3, d0                                 ; 1CFB6  02000003
    bne.b   loc_1CFC4                               ; 1CFBA  6608
    tst.b   $1(a5)                                  ; 1CFBC  4a2d0001
    bne.w   loc_1CF34                               ; 1CFC0  6600ff72
loc_1CFC4:
    lea.l   $1d4fe(pc), a0                          ; 1CFC4  41fa0538  tabela_de_golpes_maca_1
    add.w   d3, d3                                  ; 1CFC8  d643
    add.w   d3, d3                                  ; 1CFCA  d643
    movea.l (a0, d3.w), a0                          ; 1CFCC  20703000
    jmp     (a0)                                    ; 1CFD0  4ed0

; --------------------------------------------------------------------------------
maca_1_golpe_0:
    cmpi.b  #$11, $22(a6)                           ; 1CFD2  0c2e00110022  estado
    beq.b   maca_1_golpe_1                          ; 1CFD8  670c
    move.b  #$10, $22(a6)                           ; 1CFDA  1d7c00100022  estado
    lea.l   $1d73e(pc), a0                          ; 1CFE0  41fa075c  script_1D73E
    bra.b   loc_1D00E                               ; 1CFE4  6028

; --------------------------------------------------------------------------------
maca_1_golpe_1:
    move.b  #$12, $22(a6)                           ; 1CFE6  1d7c00120022  estado
    lea.l   $1d8a2(pc), a0                          ; 1CFEC  41fa08b4  script_1D8A2
    bra.b   loc_1D00E                               ; 1CFF0  601c

; --------------------------------------------------------------------------------
maca_1_golpe_2:
    move.b  #$15, $22(a6)                           ; 1CFF2  1d7c00150022  estado
    lea.l   $1d90c(pc), a0                          ; 1CFF8  41fa0912  script_1D90C
    bra.b   loc_1D00E                               ; 1CFFC  6010

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_1CFFE:
    move.b  #$18, $22(a6)                           ; 1CFFE  1d7c00180022  estado
    bchg.b  #$7, $c(a6)                             ; 1D004  086e0007000c  direcao(b7)/costas(b4)
    lea.l   $1d99e(pc), a0                          ; 1D00A  41fa0992
loc_1D00E:
    move.l  a0, $28(a6)                             ; 1D00E  2d480028  script
    move.b  #$1, $24(a6)                            ; 1D012  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 1D018  7000
    move.b  d0, $23(a6)                             ; 1D01A  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 1D01E  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 1D022  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 1D026  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 1D02A  3d400046  vel_z
    move.w  d0, $48(a6)                             ; 1D02E  3d400048  acel_z
    move.w  d0, $4a(a6)                             ; 1D032  3d40004a  alvo_vel_z
    move.b  #$98, $3e(a6)                           ; 1D036  1d7c0098003e  som_do_golpe

; --------------------------------------------------------------------------------
maca_1_estado_16_ataque_1:
    tst.b   $23(a6)                                 ; 1D03C  4a2e0023  passo_do_script
    bne.w   loc_1D392                               ; 1D040  66000350
    cmpi.b  #$2, $24(a6)                            ; 1D044  0c2e00020024  duracao_do_passo
    bcs.w   loc_1D392                               ; 1D04A  65000346
    beq.w   loc_1C980                               ; 1D04E  6700f930
    bsr.w   maca_1_estado_26_sem_uso                ; 1D052  6100ff42
    tst.w   d3                                      ; 1D056  4a43
    bpl.w   loc_1CFB2                               ; 1D058  6a00ff58
    bra.w   loc_1D392                               ; 1D05C  60000334

; --------------------------------------------------------------------------------
maca_1_reacao_00:
    cmpi.b  #$2, $7b(a6)                            ; 1D060  0c2e0002007b  vulnerabilidade
    bcc.w   maca_1_reacao_04                        ; 1D066  640000a0
    tst.b   $70(a6)                                 ; 1D06A  4a2e0070  energia
    beq.w   maca_1_reacao_04                        ; 1D06E  67000098
    moveq   #$93, d0                                ; 1D072  7093
    tst.b   $7b(a6)                                 ; 1D074  4a2e007b  vulnerabilidade
    bne.b   maca_1_reacao_01                        ; 1D078  660c
    move.b  #$6, $22(a6)                            ; 1D07A  1d7c00060022  estado
    lea.l   $1da80(pc), a0                          ; 1D080  41fa09fe  script_1DA80
    bra.b   loc_1D0B4                               ; 1D084  602e

; --------------------------------------------------------------------------------
maca_1_reacao_01:
    moveq   #$93, d0                                ; 1D086  7093
    move.b  #$2, $79(a6)                            ; 1D088  1d7c00020079  golpe_recebido
    move.b  #$7, $22(a6)                            ; 1D08E  1d7c00070022  estado
    lea.l   $1dab0(pc), a0                          ; 1D094  41fa0a1a  script_1DAB0
    bra.b   loc_1D0B4                               ; 1D098  601a

; --------------------------------------------------------------------------------
maca_1_reacao_02:
    moveq   #$94, d0                                ; 1D09A  7094
    move.b  #$8, $22(a6)                            ; 1D09C  1d7c00080022  estado
    lea.l   $1dae0(pc), a0                          ; 1D0A2  41fa0a3c  script_1DAE0
    bra.b   loc_1D0B4                               ; 1D0A6  600c

; --------------------------------------------------------------------------------
maca_1_reacao_03:
    moveq   #$94, d0                                ; 1D0A8  7094
    move.b  #$9, $22(a6)                            ; 1D0AA  1d7c00090022  estado
    lea.l   $1dae0(pc), a0                          ; 1D0B0  41fa0a2e  script_1DAE0
loc_1D0B4:
    move.b  $79(a6), $7b(a6)                        ; 1D0B4  1d6e0079007b  golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                 ; 1D0BA  422e0079  golpe_recebido
    move.l  a0, $28(a6)                             ; 1D0BE  2d480028  script
    jsr     toca_som                                ; 1D0C2  4eb900003616  Poe o comando D0 na fila $EC40.
    clr.b   $23(a6)                                 ; 1D0C8  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 1D0CC  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 1D0D2  7000
    move.w  d0, $40(a6)                             ; 1D0D4  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 1D0D8  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 1D0DC  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 1D0E0  3d40004a  alvo_vel_z
    move.b  $7a(a6), d0                             ; 1D0E4  102e007a
    jmp     desconta_energia                        ; 1D0E8  4ef90000c726

; --------------------------------------------------------------------------------
maca_1_estado_06_atingido_1:
    tst.b   $23(a6)                                 ; 1D0EE  4a2e0023  passo_do_script
    bne.w   loc_1D392                               ; 1D0F2  6600029e
    cmpi.b  #$2, $24(a6)                            ; 1D0F6  0c2e00020024  duracao_do_passo
    bne.w   loc_1D392                               ; 1D0FC  66000294
    clr.b   $7b(a6)                                 ; 1D100  422e007b  vulnerabilidade
    bra.w   loc_1C980                               ; 1D104  6000f87a

; --------------------------------------------------------------------------------
maca_1_reacao_04:
    move.b  #$ff, $79(a6)                           ; 1D108  1d7c00ff0079  golpe_recebido
    move.b  #$a, $22(a6)                            ; 1D10E  1d7c000a0022  estado
    lea.l   $1db04(pc), a0                          ; 1D114  41fa09ee  script_1DB04
    bra.b   loc_1D12A                               ; 1D118  6010

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_1D11A:
    move.b  #$ff, $79(a6)                           ; 1D11A  1d7c00ff0079  golpe_recebido
    move.b  #$b, $22(a6)                            ; 1D120  1d7c000b0022  estado
    lea.l   $1db04(pc), a0                          ; 1D126  41fa09dc  script_1DB04
loc_1D12A:
    move.b  $79(a6), $7b(a6)                        ; 1D12A  1d6e0079007b  golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                 ; 1D130  422e0079  golpe_recebido
    move.l  a0, $28(a6)                             ; 1D134  2d480028  script
    clr.b   $23(a6)                                 ; 1D138  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 1D13C  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 1D142  7000
    move.w  d0, $46(a6)                             ; 1D144  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 1D148  3d40004a  alvo_vel_z
    move.w  #$fd00, d1                              ; 1D14C  323cfd00
    btst.b  #$7, $c(a6)                             ; 1D150  082e0007000c  direcao(b7)/costas(b4)
    beq.b   loc_1D15A                               ; 1D156  6702
    neg.w   d1                                      ; 1D158  4441
loc_1D15A:
    move.w  #$fc00, $4c(a6)                         ; 1D15A  3d7cfc00004c  vel_y
    move.w  d1, $40(a6)                             ; 1D160  3d410040  vel_x
    move.w  d1, $44(a6)                             ; 1D164  3d410044  alvo_vel_x
    bclr.b  #$4, $58(a6)                            ; 1D168  08ae00040058  colisao
    move.b  $7a(a6), d0                             ; 1D16E  102e007a
    jsr     desconta_energia                        ; 1D172  4eb90000c726  Desconta D0 da energia +$70.
    moveq   #$95, d0                                ; 1D178  7095
    jsr     toca_som                                ; 1D17A  4eb900003616  Poe o comando D0 na fila $EC40.
    tst.b   $70(a6)                                 ; 1D180  4a2e0070  energia
    bne.b   loc_1D190                               ; 1D184  660a
    moveq   #$1, d1                                 ; 1D186  7201
    jsr     sub_195E2                               ; 1D188  4eb9000195e2
    moveq   #$53, d0                                ; 1D18E  7053
loc_1D190:
    jmp     toca_som                                ; 1D190  4ef900003616

; --------------------------------------------------------------------------------
maca_1_estado_10_derrubado_1:
    btst.b  #$4, $58(a6)                            ; 1D196  082e00040058  colisao
    bne.w   loc_1D24A                               ; 1D19C  660000ac
    bra.w   loc_1D392                               ; 1D1A0  600001f0

; --------------------------------------------------------------------------------
maca_1_reacao_06:
    move.b  #$ff, $7b(a6)                           ; 1D1A4  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 1D1AA  422e0079  golpe_recebido
    move.b  #$c, $22(a6)                            ; 1D1AE  1d7c000c0022  estado
    lea.l   $1db4c(pc), a0                          ; 1D1B4  41fa0996  script_1DB4C
    move.l  a0, $28(a6)                             ; 1D1B8  2d480028  script
    clr.b   $23(a6)                                 ; 1D1BC  422e0023  passo_do_script
    move.b  #$d, $24(a6)                            ; 1D1C0  1d7c000d0024  duracao_do_passo
    moveq   #$0, d0                                 ; 1D1C6  7000
    move.w  d0, $40(a6)                             ; 1D1C8  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 1D1CC  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 1D1D0  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 1D1D4  3d40004a  alvo_vel_z
    rts                                             ; 1D1D8  4e75

; --------------------------------------------------------------------------------
maca_1_estado_12_arremessado:
    cmpi.b  #$4, $23(a6)                            ; 1D1DA  0c2e00040023  passo_do_script
    beq.b   loc_1D21A                               ; 1D1E0  6738
    bcs.w   loc_1D392                               ; 1D1E2  650001ae
    btst.b  #$4, $58(a6)                            ; 1D1E6  082e00040058  colisao
    beq.w   loc_1D392                               ; 1D1EC  670001a4
    moveq   #$4, d0                                 ; 1D1F0  7004
    jsr     desconta_energia                        ; 1D1F2  4eb90000c726  Desconta D0 da energia +$70.
    bchg.b  #$7, $c(a6)                             ; 1D1F8  086e0007000c  direcao(b7)/costas(b4)
    tst.b   $70(a6)                                 ; 1D1FE  4a2e0070  energia
    bne.w   loc_1D24A                               ; 1D202  66000046
    moveq   #$1, d1                                 ; 1D206  7201
    jsr     sub_195E2                               ; 1D208  4eb9000195e2
    moveq   #$53, d0                                ; 1D20E  7053
    jsr     toca_som                                ; 1D210  4eb900003616  Poe o comando D0 na fila $EC40.
    bra.w   loc_1D24A                               ; 1D216  60000032
loc_1D21A:
    move.w  #$ffe0, d0                              ; 1D21A  303cffe0
    move.w  #$fd00, d1                              ; 1D21E  323cfd00
    btst.b  #$7, $c(a6)                             ; 1D222  082e0007000c  direcao(b7)/costas(b4)
    beq.b   loc_1D22E                               ; 1D228  6704
    neg.w   d0                                      ; 1D22A  4440
    neg.w   d1                                      ; 1D22C  4441
loc_1D22E:
    add.w   d0, $10(a6)                             ; 1D22E  d16e0010  x
    subi.w  #$30, $18(a6)                           ; 1D232  046e00300018  y
    move.w  #$fe00, $4c(a6)                         ; 1D238  3d7cfe00004c  vel_y
    move.w  d1, $40(a6)                             ; 1D23E  3d410040  vel_x
    move.w  d1, $44(a6)                             ; 1D242  3d410044  alvo_vel_x
    bra.w   loc_1D392                               ; 1D246  6000014a
loc_1D24A:
    move.b  #$1, $eca5.w                            ; 1D24A  11fc0001eca5
    tst.b   $70(a6)                                 ; 1D250  4a2e0070  energia
    beq.w   sub_1D2AE                               ; 1D254  67000058
    move.b  #$ff, $7b(a6)                           ; 1D258  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 1D25E  422e0079  golpe_recebido
    move.b  #$d, $22(a6)                            ; 1D262  1d7c000d0022  estado
    lea.l   $1dbac(pc), a0                          ; 1D268  41fa0942  script_1DBAC
    move.l  a0, $28(a6)                             ; 1D26C  2d480028  script
    clr.b   $23(a6)                                 ; 1D270  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 1D274  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 1D27A  7000
    move.w  d0, $40(a6)                             ; 1D27C  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 1D280  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 1D284  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 1D288  3d40004a  alvo_vel_z
    moveq   #$97, d0                                ; 1D28C  7097
    jmp     toca_som                                ; 1D28E  4ef900003616

; --------------------------------------------------------------------------------
maca_1_estado_13_levantando:
    tst.b   $23(a6)                                 ; 1D294  4a2e0023  passo_do_script
    bne.w   loc_1D392                               ; 1D298  660000f8
    cmpi.b  #$2, $24(a6)                            ; 1D29C  0c2e00020024  duracao_do_passo
    bne.w   loc_1D392                               ; 1D2A2  660000ee
    clr.b   $7b(a6)                                 ; 1D2A6  422e007b  vulnerabilidade
    bra.w   loc_1C980                               ; 1D2AA  6000f6d4

; --------------------------------------------------------------------------------
sub_1D2AE:
    move.b  #$ff, $7b(a6)                           ; 1D2AE  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 1D2B4  422e0079  golpe_recebido
    move.b  #$e, $22(a6)                            ; 1D2B8  1d7c000e0022  estado
    lea.l   $1dbf4(pc), a0                          ; 1D2BE  41fa0934  script_1DBF4
    move.l  a0, $28(a6)                             ; 1D2C2  2d480028  script
    clr.b   $23(a6)                                 ; 1D2C6  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 1D2CA  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 1D2D0  7000
    move.w  d0, $40(a6)                             ; 1D2D2  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 1D2D6  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 1D2DA  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 1D2DE  3d40004a  alvo_vel_z
    moveq   #$97, d0                                ; 1D2E2  7097
    jmp     toca_som                                ; 1D2E4  4ef900003616

; --------------------------------------------------------------------------------
maca_1_estado_14_morrendo:
    tst.b   $23(a6)                                 ; 1D2EA  4a2e0023  passo_do_script
    beq.w   loc_1D392                               ; 1D2EE  670000a2
    bsr.b   sub_1D2F6                               ; 1D2F2  6102
    bra.b   maca_1_estado_15_sumindo                ; 1D2F4  6046

; --------------------------------------------------------------------------------
sub_1D2F6:
    move.b  #$ff, $7b(a6)                           ; 1D2F6  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 1D2FC  422e0079  golpe_recebido
    move.b  #$f, $22(a6)                            ; 1D300  1d7c000f0022  estado
    lea.l   $1dc18(pc), a0                          ; 1D306  41fa0910  script_1DC18
    move.l  a0, $28(a6)                             ; 1D30A  2d480028  script
    clr.b   $23(a6)                                 ; 1D30E  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 1D312  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 1D318  7000
    move.w  d0, $40(a6)                             ; 1D31A  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 1D31E  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 1D322  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 1D326  3d40004a  alvo_vel_z
    subq.w  #$1, $ed5a.w                            ; 1D32A  5378ed5a  inimigos_vivos
    move.b  $b(a6), $3f(a6)                         ; 1D32E  1d6e000b003f  paleta; variante
    move.b  #$1e, $26(a6)                           ; 1D334  1d7c001e0026  temporizador
    rts                                             ; 1D33A  4e75

; --------------------------------------------------------------------------------
maca_1_estado_15_sumindo:
    btst.b  #$3, $0(a6)                             ; 1D33C  082e00030000  flags
    beq.b   loc_1D37E                               ; 1D342  673a
    tst.b   $26(a6)                                 ; 1D344  4a2e0026  temporizador
    beq.w   loc_1D392                               ; 1D348  67000048
    subq.b  #$1, $26(a6)                            ; 1D34C  532e0026  temporizador
    bne.b   loc_1D35A                               ; 1D350  6608
    move.b  #$97, $b(a6)                            ; 1D352  1d7c0097000b  paleta
    bra.b   loc_1D36E                               ; 1D358  6014
loc_1D35A:
    move.b  $3f(a6), $b(a6)                         ; 1D35A  1d6e003f000b  variante; paleta
    btst.b  #$0, $26(a6)                            ; 1D360  082e00000026  temporizador
    bne.b   loc_1D36E                               ; 1D366  6606
    move.b  #$0, $b(a6)                             ; 1D368  1d7c0000000b  paleta
loc_1D36E:
    jsr     libera_paleta                           ; 1D36E  4eb90000400e  Libera a linha de paleta do objeto.
    jsr     aloca_paleta                            ; 1D374  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    bra.w   loc_1D392                               ; 1D37A  60000016
loc_1D37E:
    clr.b   $7b(a6)                                 ; 1D37E  422e007b  vulnerabilidade
    clr.w   $0(a6)                                  ; 1D382  426e0000  flags
    jsr     libera_paleta                           ; 1D386  4eb90000400e  Libera a linha de paleta do objeto.
    jmp     oculta_sprite                           ; 1D38C  4ef900004400
loc_1D392:
    jsr     acelera_x                               ; 1D392  4eb9000045c4  Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z                               ; 1D398  4eb9000045d8  Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade                               ; 1D39E  4eb900004626  Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao                         ; 1D3A4  4eb90000458e  Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     colisao_cenario                         ; 1D3AA  4eb90000c42c  Compara com o mapa de alturas.
    jsr     ia_distancias                           ; 1D3B0  4eb90000ca6e  Distancia ao quadrado ate cada jogador e escolha do alvo.
    jsr     ia_montaria_livre                       ; 1D3B6  4eb90000c924  Procura montaria sem dono mais proxima que o jogador.
    jsr     script_com_caixa_salvando               ; 1D3BC  4eb90000bd54  Salva a posicao base e cai em $BD66.
    jsr     toca_som_do_golpe                       ; 1D3C2  4eb90000a938  Toca +$3E no segundo passo do script.
    cmpi.b  #$17, $22(a6)                           ; 1D3C8  0c2e00170022  estado
    beq.b   loc_1D3F2                               ; 1D3CE  6722
    jsr     sub_0ADB2                               ; 1D3D0  4eb90000adb2
    tst.b   d0                                      ; 1D3D6  4a00
    beq.b   loc_1D400                               ; 1D3D8  6726
    cmpi.b  #$10, $22(a6)                           ; 1D3DA  0c2e00100022  estado
    bne.b   loc_1D3F2                               ; 1D3E0  6610
    move.b  #$11, $22(a6)                           ; 1D3E2  1d7c00110022  estado
    lea.l   $1d808(pc), a0                          ; 1D3E8  41fa041e  script_1D808
    move.l  a0, $28(a6)                             ; 1D3EC  2d480028  script
    bra.b   loc_1D400                               ; 1D3F0  600e
loc_1D3F2:
    cmpi.b  #$3, $22(a6)                            ; 1D3F2  0c2e00030022  estado
    bne.b   loc_1D400                               ; 1D3F8  6606
    move.b  #$1, $25(a6)                            ; 1D3FA  1d7c00010025
loc_1D400:
    jmp     desenha_base_centro                     ; 1D400  4ef9000041fa

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_1D406:
    cmpi.b  #$e, $22(a6)                            ; 1D406  0c2e000e0022  estado
    bne.b   loc_1D41C                               ; 1D40C  660e
    btst.b  #$0, $24(a6)                            ; 1D40E  082e00000024  duracao_do_passo
    beq.b   loc_1D41C                               ; 1D414  6706
    jmp     oculta_sprite                           ; 1D416  4ef900004400
loc_1D41C:
    jmp     desenha_base_centro                     ; 1D41C  4ef9000041fa
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 1D422
    dc.w    $4E71,$4E71,$4E71,$4E71,$5100,$3100,$4100,$2100; 1D432
    dc.w    $0400,$3900,$2900,$4900                     ; 1D442

tabela_de_estados_maca_1:            ; 1D44A
    dc.l    maca_1_estado_00_parado                     ; [00] $1C9AC
    dc.l    maca_1_estado_01_perseguindo                ; [01] $1CA0E
    dc.l    maca_1_estado_02_investida                  ; [02] $1CD9E
    dc.l    maca_1_estado_03_salto_da_investida         ; [03] $1CE08
    dc.l    maca_1_estado_04_salto_de_degrau            ; [04] $1CE90
    dc.l    maca_1_estado_04_salto_de_degrau            ; [05] $1CE90
    dc.l    maca_1_estado_06_atingido_1                 ; [06] $1D0EE
    dc.l    maca_1_estado_06_atingido_1                 ; [07] $1D0EE
    dc.l    maca_1_estado_06_atingido_1                 ; [08] $1D0EE
    dc.l    maca_1_estado_06_atingido_1                 ; [09] $1D0EE
    dc.l    maca_1_estado_10_derrubado_1                ; [10] $1D196
    dc.l    maca_1_estado_10_derrubado_1                ; [11] $1D196
    dc.l    maca_1_estado_12_arremessado                ; [12] $1D1DA
    dc.l    maca_1_estado_13_levantando                 ; [13] $1D294
    dc.l    maca_1_estado_14_morrendo                   ; [14] $1D2EA
    dc.l    maca_1_estado_15_sumindo                    ; [15] $1D33C
    dc.l    maca_1_estado_16_ataque_1                   ; [16] $1D03C
    dc.l    maca_1_estado_16_ataque_1                   ; [17] $1D03C
    dc.l    maca_1_estado_16_ataque_1                   ; [18] $1D03C
    dc.l    maca_1_estado_16_ataque_1                   ; [19] $1D03C
    dc.l    maca_1_estado_16_ataque_1                   ; [20] $1D03C
    dc.l    maca_1_estado_16_ataque_1                   ; [21] $1D03C
    dc.l    maca_1_estado_16_ataque_1                   ; [22] $1D03C
    dc.l    maca_1_estado_16_ataque_1                   ; [23] $1D03C
    dc.l    maca_1_estado_16_ataque_1                   ; [24] $1D03C
    dc.l    maca_1_estado_25_pulo_contra_montado        ; [25] $1CF66
    dc.l    maca_1_estado_26_sem_uso                    ; [26] $1CF96

tabela_de_reacoes_maca_1:            ; 1D4B6
    dc.l    maca_1_reacao_00                            ; [00] $1D060
    dc.l    maca_1_reacao_01                            ; [01] $1D086
    dc.l    maca_1_reacao_02                            ; [02] $1D09A
    dc.l    maca_1_reacao_03                            ; [03] $1D0A8
    dc.l    maca_1_reacao_04                            ; [04] $1D108
    dc.l    maca_1_reacao_04                            ; [05] $1D108
    dc.l    maca_1_reacao_06                            ; [06] $1D1A4
    dc.l    maca_1_reacao_06                            ; [07] $1D1A4
    dc.l    maca_1_reacao_06                            ; [08] $1D1A4
    dc.l    maca_1_reacao_06                            ; [09] $1D1A4
    dc.l    maca_1_reacao_06                            ; [10] $1D1A4
tabela_de_alcance_dos_golpes_maca_1:            ; 1D4E2
    dc.l    script_1D73E                                ; [00] $1D73E
    dc.l    script_1D8A2                                ; [01] $1D8A2
    dc.l    script_1D90C                                ; [02] $1D90C
    dc.l    script_1D90C                                ; [03] $1D90C
    dc.l    script_1D90C                                ; [04] $1D90C
    dc.l    script_1D90C                                ; [05] $1D90C
    dc.l    script_1D90C                                ; [06] $1D90C
tabela_de_golpes_maca_1:            ; 1D4FE
    dc.l    maca_1_golpe_0                              ; [00] $1CFD2
    dc.l    maca_1_golpe_1                              ; [01] $1CFE6
    dc.l    maca_1_golpe_2                              ; [02] $1CFF2
    dc.l    maca_1_golpe_2                              ; [03] $1CFF2
    dc.l    maca_1_golpe_2                              ; [04] $1CFF2
    dc.l    maca_1_golpe_2                              ; [05] $1CFF2
    dc.l    maca_1_golpe_2                              ; [06] $1CFF2
    dc.w    $0000,$00FF,$0000,$0000                     ; 1D51A

script_1D522:                    ; 1D522  script de 12 bytes por passo, 2 passos
    dc.w    2
    ; dur  16  flags 1  dx    2  dy    2  quadro  985   caixa [-15, 3, -58, -4]
    ; dur  32  flags 1  dx    4  dy    2  quadro  986   caixa [-19, -1, -58, -4]
    dc.b    $10,$01,$00,$02,$00,$02,$F1,$03,$C6,$FC,$03,$D9
    dc.b    $20,$01,$00,$04,$00,$02,$ED,$FF,$C6,$FC,$03,$DA
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1D53C

script_1D546:                    ; 1D546  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   8  flags 1  dx    7  dy   11  quadro  960   caixa [-25, -7, -76, -22]
    ; dur   8  flags 1  dx    7  dy   11  quadro  961   caixa [-25, -7, -76, -22]
    ; dur   8  flags 1  dx    7  dy   11  quadro  962   caixa [-25, -7, -76, -22]
    ; dur   8  flags 1  dx    7  dy   11  quadro  963   caixa [-25, -7, -76, -22]
    ; dur   8  flags 1  dx    7  dy   11  quadro  964   caixa [-25, -7, -76, -22]
    ; dur   8  flags 1  dx    7  dy   11  quadro  965   caixa [-25, -7, -76, -22]
    dc.b    $08,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C0
    dc.b    $08,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C1
    dc.b    $08,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C2
    dc.b    $08,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C3
    dc.b    $08,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C4
    dc.b    $08,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C5
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1D590

script_1D59A:                    ; 1D59A  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   8  flags 1  dx    7  dy   11  quadro  965   caixa [-25, -7, -76, -22]
    ; dur   8  flags 1  dx    7  dy   11  quadro  964   caixa [-25, -7, -76, -22]
    ; dur   8  flags 1  dx    7  dy   11  quadro  963   caixa [-25, -7, -76, -22]
    ; dur   8  flags 1  dx    7  dy   11  quadro  962   caixa [-25, -7, -76, -22]
    ; dur   8  flags 1  dx    7  dy   11  quadro  961   caixa [-25, -7, -76, -22]
    ; dur   8  flags 1  dx    7  dy   11  quadro  960   caixa [-25, -7, -76, -22]
    dc.b    $08,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C5
    dc.b    $08,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C4
    dc.b    $08,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C3
    dc.b    $08,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C2
    dc.b    $08,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C1
    dc.b    $08,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C0
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1D5E4

script_1D5EE:                    ; 1D5EE  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   8  flags 1  dx    2  dy    9  quadro  966   caixa [-15, 3, -72, -18]
    ; dur   8  flags 1  dx    2  dy    9  quadro  967   caixa [-15, 3, -72, -18]
    ; dur   8  flags 1  dx    2  dy    9  quadro  968   caixa [-15, 3, -72, -18]
    ; dur   8  flags 1  dx    2  dy    9  quadro  969   caixa [-15, 3, -72, -18]
    ; dur   8  flags 1  dx    2  dy    9  quadro  970   caixa [-15, 3, -72, -18]
    ; dur   8  flags 1  dx    2  dy    9  quadro  971   caixa [-15, 3, -72, -18]
    dc.b    $08,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$C6
    dc.b    $08,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$C7
    dc.b    $08,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$C8
    dc.b    $08,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$C9
    dc.b    $08,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$CA
    dc.b    $08,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$CB
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1D638

script_1D642:                    ; 1D642  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   8  flags 1  dx    2  dy    9  quadro  971   caixa [-15, 3, -72, -18]
    ; dur   8  flags 1  dx    2  dy    9  quadro  970   caixa [-15, 3, -72, -18]
    ; dur   8  flags 1  dx    2  dy    9  quadro  969   caixa [-15, 3, -72, -18]
    ; dur   8  flags 1  dx    2  dy    9  quadro  968   caixa [-15, 3, -72, -18]
    ; dur   8  flags 1  dx    2  dy    9  quadro  967   caixa [-15, 3, -72, -18]
    ; dur   8  flags 1  dx    2  dy    9  quadro  966   caixa [-15, 3, -72, -18]
    dc.b    $08,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$CB
    dc.b    $08,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$CA
    dc.b    $08,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$C9
    dc.b    $08,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$C8
    dc.b    $08,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$C7
    dc.b    $08,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$C6
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1D68C

script_1D696:                    ; 1D696  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   6  flags 1  dx    2  dy    0  quadro  978   caixa [-15, 3, -54, 0]
    ; dur   6  flags 1  dx    2  dy    0  quadro  979   caixa [-15, 3, -54, 0]
    ; dur   6  flags 1  dx    2  dy    0  quadro  980   caixa [-15, 3, -54, 0]
    ; dur   6  flags 1  dx    2  dy    0  quadro  981   caixa [-15, 3, -54, 0]
    ; dur   6  flags 1  dx    2  dy    0  quadro  982   caixa [-15, 3, -54, 0]
    ; dur   6  flags 1  dx    2  dy    0  quadro  983   caixa [-15, 3, -54, 0]
    dc.b    $06,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D2
    dc.b    $06,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D3
    dc.b    $06,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D4
    dc.b    $06,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D5
    dc.b    $06,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D6
    dc.b    $06,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D7
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1D6E0

script_1D6EA:                    ; 1D6EA  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   4  flags 1  dx    2  dy    0  quadro  978   caixa [-15, 3, -54, 0]
    ; dur   4  flags 1  dx    2  dy    0  quadro  979   caixa [-15, 3, -54, 0]
    ; dur   4  flags 1  dx    2  dy    0  quadro  980   caixa [-15, 3, -54, 0]
    ; dur   4  flags 1  dx    2  dy    0  quadro  981   caixa [-15, 3, -54, 0]
    ; dur   4  flags 1  dx    2  dy    0  quadro  982   caixa [-15, 3, -54, 0]
    ; dur   4  flags 1  dx    2  dy    0  quadro  983   caixa [-15, 3, -54, 0]
    dc.b    $04,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D2
    dc.b    $04,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D3
    dc.b    $04,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D4
    dc.b    $04,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D5
    dc.b    $04,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D6
    dc.b    $04,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D7
    dc.w    $FFFF,$0102,$0005,$FA1C,$CCF0               ; 1D734

script_1D73E:                    ; 1D73E  script de 12 bytes por passo, 12 passos
    dc.w    12
    ; dur  10  flags 1  dx   -9  dy    2  quadro 1009   caixa [7, 25, -58, -4]
    ; dur   2  flags 1  dx    2  dy    2  quadro  985   caixa [-15, 3, -58, -4]
    ; dur   2  flags 1  dx   -8  dy    2  quadro 1009   caixa [5, 23, -58, -4]
    ; dur  20  flags 1  dx   -8  dy    2  quadro 1009   caixa [5, 23, -58, -4]
    ; dur   6  flags 1  dx    3  dy    2  quadro 1010   caixa [-17, 1, -58, -4]
    ; dur   1  flags 1  dx    8  dy    2  quadro 1011   caixa [-27, -9, -58, -4]
    ; dur   3  flags 1  dx    8  dy    2  quadro 1011   caixa [-27, -9, -58, -4]
    ; dur   4  flags 1  dx   -6  dy    2  quadro 1012   caixa [1, 19, -58, -4]
    ; dur   4  flags 1  dx   -6  dy    2  quadro 1012   caixa [1, 19, -58, -4]
    ; dur   4  flags 1  dx    8  dy    2  quadro 1011   caixa [-27, -9, -58, -4]
    ; dur   4  flags 1  dx    3  dy    2  quadro 1010   caixa [-17, 1, -58, -4]
    ; dur   3  flags 1  dx   -9  dy    2  quadro 1009   caixa [7, 25, -58, -4]
    dc.b    $0A,$01,$FF,$F7,$00,$02,$07,$19,$C6,$FC,$03,$F1
    dc.b    $02,$01,$00,$02,$00,$02,$F1,$03,$C6,$FC,$03,$D9
    dc.b    $02,$01,$FF,$F8,$00,$02,$05,$17,$C6,$FC,$03,$F1
    dc.b    $14,$01,$FF,$F8,$00,$02,$05,$17,$C6,$FC,$03,$F1
    dc.b    $06,$01,$00,$03,$00,$02,$EF,$01,$C6,$FC,$03,$F2
    dc.b    $01,$01,$00,$08,$00,$02,$E5,$F7,$C6,$FC,$03,$F3
    dc.b    $03,$01,$00,$08,$00,$02,$E5,$F7,$C6,$FC,$03,$F3
    dc.b    $04,$01,$FF,$FA,$00,$02,$01,$13,$C6,$FC,$03,$F4
    dc.b    $04,$01,$FF,$FA,$00,$02,$01,$13,$C6,$FC,$03,$F4
    dc.b    $04,$01,$00,$08,$00,$02,$E5,$F7,$C6,$FC,$03,$F3
    dc.b    $04,$01,$00,$03,$00,$02,$EF,$01,$C6,$FC,$03,$F2
    dc.b    $03,$01,$FF,$F7,$00,$02,$07,$19,$C6,$FC,$03,$F1
    dc.w    $8000,$0000,$83FF,$14EF,$8400,$F2D3,$8000,$0000; 1D7D0
    dc.w    $8401,$04C7,$8402,$13E6,$8402,$13E6,$8404,$01F0; 1D7E0
    dc.w    $8404,$01F0,$8000,$0000,$8000,$0000,$8000,$0000; 1D7F0
    dc.w    $0102,$0005,$FA1C,$CCF0                     ; 1D800

script_1D808:                    ; 1D808  script de 12 bytes por passo, 9 passos
    dc.w    9
    ; dur  30  flags 1  dx   -8  dy    2  quadro 1013   caixa [5, 23, -58, -4]
    ; dur   2  flags 1  dx    2  dy    2  quadro  985   caixa [-15, 3, -58, -4]
    ; dur   2  flags 1  dx   -8  dy    2  quadro 1009   caixa [5, 23, -58, -4]
    ; dur  26  flags 1  dx   -8  dy    2  quadro 1009   caixa [5, 23, -58, -4]
    ; dur   6  flags 1  dx    3  dy    2  quadro 1010   caixa [-17, 1, -58, -4]
    ; dur   1  flags 1  dx    8  dy    2  quadro 1011   caixa [-27, -9, -58, -4]
    ; dur   3  flags 1  dx    8  dy    2  quadro 1011   caixa [-27, -9, -58, -4]
    ; dur   6  flags 1  dx   -6  dy    2  quadro 1012   caixa [1, 19, -58, -4]
    ; dur   6  flags 1  dx   -8  dy    2  quadro 1013   caixa [5, 23, -58, -4]
    dc.b    $1E,$01,$FF,$F8,$00,$02,$05,$17,$C6,$FC,$03,$F5
    dc.b    $02,$01,$00,$02,$00,$02,$F1,$03,$C6,$FC,$03,$D9
    dc.b    $02,$01,$FF,$F8,$00,$02,$05,$17,$C6,$FC,$03,$F1
    dc.b    $1A,$01,$FF,$F8,$00,$02,$05,$17,$C6,$FC,$03,$F1
    dc.b    $06,$01,$00,$03,$00,$02,$EF,$01,$C6,$FC,$03,$F2
    dc.b    $01,$01,$00,$08,$00,$02,$E5,$F7,$C6,$FC,$03,$F3
    dc.b    $03,$01,$00,$08,$00,$02,$E5,$F7,$C6,$FC,$03,$F3
    dc.b    $06,$01,$FF,$FA,$00,$02,$01,$13,$C6,$FC,$03,$F4
    dc.b    $06,$01,$FF,$F8,$00,$02,$05,$17,$C6,$FC,$03,$F5
    dc.w    $8000,$0000,$83FF,$14EF,$8400,$F2D3,$8000,$0000; 1D876
    dc.w    $8401,$04C7,$8402,$13E6,$8402,$13E6,$8404,$01F0; 1D886
    dc.w    $8405,$F4ED,$0202,$0003,$FA1C,$CFEF         ; 1D896

script_1D8A2:                    ; 1D8A2  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur  30  flags 1  dx    2  dy    2  quadro  985   caixa [-15, 3, -58, -4]
    ; dur  10  flags 1  dx   -6  dy    2  quadro 1014   caixa [1, 19, -58, -4]
    ; dur   6  flags 1  dx   -1  dy    2  quadro 1015   caixa [-9, 9, -58, -4]
    ; dur   1  flags 1  dx   10  dy    2  quadro 1016   caixa [-31, -13, -58, -4]
    ; dur   3  flags 1  dx   10  dy    2  quadro 1016   caixa [-31, -13, -58, -4]
    ; dur   6  flags 1  dx    2  dy    2  quadro  985   caixa [-15, 3, -58, -4]
    dc.b    $1E,$01,$00,$02,$00,$02,$F1,$03,$C6,$FC,$03,$D9
    dc.b    $0A,$01,$FF,$FA,$00,$02,$01,$13,$C6,$FC,$03,$F6
    dc.b    $06,$01,$FF,$FF,$00,$02,$F7,$09,$C6,$FC,$03,$F7
    dc.b    $01,$01,$00,$0A,$00,$02,$E1,$F3,$C6,$FC,$03,$F8
    dc.b    $03,$01,$00,$0A,$00,$02,$E1,$F3,$C6,$FC,$03,$F8
    dc.b    $06,$01,$00,$02,$00,$02,$F1,$03,$C6,$FC,$03,$D9
    dc.w    $8000,$0000,$8406,$F0D4,$8407,$05D4,$8408,$0EE7; 1D8EC
    dc.w    $8408,$0EE7,$8000,$0000,$0504,$0004,$FA1C,$D1E2; 1D8FC

script_1D90C:                    ; 1D90C  script de 12 bytes por passo, 9 passos
    dc.w    9
    ; dur   4  flags 1  dx    2  dy    2  quadro  985   caixa [-15, 3, -58, -4]
    ; dur   2  flags 1  dx    2  dy    2  quadro  985   caixa [-15, 3, -58, -4]
    ; dur   6  flags 1  dx    0  dy    2  quadro 1017   caixa [-11, 7, -58, -4]
    ; dur   4  flags 1  dx  -10  dy    2  quadro 1018   caixa [9, 27, -58, -4]
    ; dur   1  flags 1  dx   10  dy    2  quadro 1019   caixa [-31, -13, -58, -4]
    ; dur   3  flags 1  dx   10  dy    2  quadro 1019   caixa [-31, -13, -58, -4]
    ; dur   5  flags 1  dx   -4  dy    2  quadro 1020   caixa [-3, 15, -58, -4]
    ; dur   5  flags 1  dx   -6  dy    2  quadro 1021   caixa [1, 19, -58, -4]
    ; dur   6  flags 1  dx   -4  dy    2  quadro 1022   caixa [-3, 15, -58, -4]
    dc.b    $04,$01,$00,$02,$00,$02,$F1,$03,$C6,$FC,$03,$D9
    dc.b    $02,$01,$00,$02,$00,$02,$F1,$03,$C6,$FC,$03,$D9
    dc.b    $06,$01,$00,$00,$00,$02,$F5,$07,$C6,$FC,$03,$F9
    dc.b    $04,$01,$FF,$F6,$00,$02,$09,$1B,$C6,$FC,$03,$FA
    dc.b    $01,$01,$00,$0A,$00,$02,$E1,$F3,$C6,$FC,$03,$FB
    dc.b    $03,$01,$00,$0A,$00,$02,$E1,$F3,$C6,$FC,$03,$FB
    dc.b    $05,$01,$FF,$FC,$00,$02,$FD,$0F,$C6,$FC,$03,$FC
    dc.b    $05,$01,$FF,$FA,$00,$02,$01,$13,$C6,$FC,$03,$FD
    dc.b    $06,$01,$FF,$FC,$00,$02,$FD,$0F,$C6,$FC,$03,$FE
    dc.w    $8000,$0000,$8000,$0000,$8000,$0000,$8409,$F2E0; 1D97A
    dc.w    $840A,$0DDA,$840A,$0DDA,$840B,$16E5,$840C,$FEDF; 1D98A
    dc.w    $840D,$EFD7,$0504,$0000,$0015,$E4F2         ; 1D99A

script_1D9A6:                    ; 1D9A6  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur   8  flags 1  dx    0  dy    0  quadro  984   caixa [-11, 7, -54, 0]
    dc.b    $08,$01,$00,$00,$00,$00,$F5,$07,$CA,$00,$03,$D8
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1D9B4

script_1D9BE:                    ; 1D9BE  script de 12 bytes por passo, 5 passos
    dc.w    5
    ; dur   8  flags 1  dx    6  dy    2  quadro  989   caixa [-17, 1, -56, -2]
    ; dur   4  flags 1  dx    6  dy    2  quadro  990   caixa [-17, 1, -56, -2]
    ; dur  60  flags 1  dx   -3  dy    2  quadro  991   caixa [-8, 10, -56, -2]
    ; dur  60  flags 1  dx    9  dy    0  quadro  992   caixa [-20, -2, -54, 0]
    ; dur   8  flags 1  dx    6  dy    2  quadro  989   caixa [-17, 1, -56, -2]
    dc.b    $08,$01,$00,$06,$00,$02,$EF,$01,$C8,$FE,$03,$DD
    dc.b    $04,$01,$00,$06,$00,$02,$EF,$01,$C8,$FE,$03,$DE
    dc.b    $3C,$01,$FF,$FD,$00,$02,$F8,$0A,$C8,$FE,$03,$DF
    dc.b    $3C,$01,$00,$09,$00,$00,$EC,$FE,$CA,$00,$03,$E0
    dc.b    $08,$01,$00,$06,$00,$02,$EF,$01,$C8,$FE,$03,$DD
    dc.w    $FFFF,$0504,$0004,$001C,$BD00               ; 1D9FC

script_1DA06:                    ; 1DA06  script de 12 bytes por passo, 7 passos
    dc.w    7
    ; dur   8  flags 1  dx    6  dy    2  quadro  989   caixa [-17, 1, -56, -2]
    ; dur   4  flags 1  dx    6  dy    2  quadro  990   caixa [-17, 1, -56, -2]
    ; dur  16  flags 1  dx   -3  dy    2  quadro  991   caixa [-8, 10, -56, -2]
    ; dur   4  flags 1  dx    9  dy    0  quadro  992   caixa [-20, -2, -54, 0]
    ; dur   4  flags 1  dx    8  dy    0  quadro  993   caixa [-19, -1, -54, 0]
    ; dur 255  flags 1  dx    8  dy    0  quadro  993   caixa [-19, -1, -54, 0]
    ; dur 255  flags 1  dx    8  dy    0  quadro  993   caixa [-19, -1, -54, 0]
    dc.b    $08,$01,$00,$06,$00,$02,$EF,$01,$C8,$FE,$03,$DD
    dc.b    $04,$01,$00,$06,$00,$02,$EF,$01,$C8,$FE,$03,$DE
    dc.b    $10,$01,$FF,$FD,$00,$02,$F8,$0A,$C8,$FE,$03,$DF
    dc.b    $04,$01,$00,$09,$00,$00,$EC,$FE,$CA,$00,$03,$E0
    dc.b    $04,$01,$00,$08,$00,$00,$ED,$FF,$CA,$00,$03,$E1
    dc.b    $FF,$01,$00,$08,$00,$00,$ED,$FF,$CA,$00,$03,$E1
    dc.b    $FF,$01,$00,$08,$00,$00,$ED,$FF,$CA,$00,$03,$E1
    dc.w    $8000,$0000,$8000,$0000,$8000,$0000,$841E,$FFC4; 1DA5C
    dc.w    $841F,$16F8,$8000,$0000,$8000,$0000,$0000,$00FF; 1DA6C
    dc.w    $0000,$0000                                 ; 1DA7C

script_1DA80:                    ; 1DA80  script de 12 bytes por passo, 3 passos
    dc.w    3
    ; dur  60  flags 1  dx    6  dy    2  quadro  996   caixa [-17, 1, -56, -2]
    ; dur   6  flags 1  dx   -8  dy    2  quadro  997   caixa [-3, 15, -56, -2]
    ; dur  16  flags 1  dx   -8  dy    2  quadro  997   caixa [-3, 15, -56, -2]
    dc.b    $3C,$01,$00,$06,$00,$02,$EF,$01,$C8,$FE,$03,$E4
    dc.b    $06,$01,$FF,$F8,$00,$02,$FD,$0F,$C8,$FE,$03,$E5
    dc.b    $10,$01,$FF,$F8,$00,$02,$FD,$0F,$C8,$FE,$03,$E5
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1DAA6

script_1DAB0:                    ; 1DAB0  script de 12 bytes por passo, 3 passos
    dc.w    3
    ; dur  60  flags 1  dx    0  dy    0  quadro  994   caixa [-10, 10, -40, 0]
    ; dur  16  flags 1  dx   -8  dy    2  quadro  997   caixa [-3, 15, -56, -2]
    ; dur   6  flags 1  dx   -8  dy    2  quadro  996   caixa [-3, 15, -56, -2]
    dc.b    $3C,$01,$00,$00,$00,$00,$F6,$0A,$D8,$00,$03,$E2
    dc.b    $10,$01,$FF,$F8,$00,$02,$FD,$0F,$C8,$FE,$03,$E5
    dc.b    $06,$01,$FF,$F8,$00,$02,$FD,$0F,$C8,$FE,$03,$E4
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1DAD6

script_1DAE0:                    ; 1DAE0  script de 12 bytes por passo, 2 passos
    dc.w    2
    ; dur  60  flags 1  dx    0  dy    0  quadro  994   caixa [-10, 10, -40, 0]
    ; dur  16  flags 1  dx    0  dy    0  quadro  995   caixa [-10, 10, -40, 0]
    dc.b    $3C,$01,$00,$00,$00,$00,$F6,$0A,$D8,$00,$03,$E2
    dc.b    $10,$01,$00,$00,$00,$00,$F6,$0A,$D8,$00,$03,$E3
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1DAFA

script_1DB04:                    ; 1DB04  script de 12 bytes por passo, 5 passos
    dc.w    5
    ; dur  12  flags 1  dx   -1  dy    8  quadro 1000   caixa [1, 1, -8, -8]
    ; dur   8  flags 1  dx   -8  dy    2  quadro  997   caixa [8, 8, -2, -2]
    ; dur  16  flags 1  dx   -3  dy    0  quadro  998   caixa [3, 3, 0, 0]
    ; dur 255  flags 1  dx    2  dy   19  quadro  999   caixa [-2, -2, -19, -19]
    ; dur 255  flags 1  dx    2  dy   19  quadro  999   caixa [-2, -2, -19, -19]
    dc.b    $0C,$01,$FF,$FF,$00,$08,$01,$01,$F8,$F8,$03,$E8
    dc.b    $08,$01,$FF,$F8,$00,$02,$08,$08,$FE,$FE,$03,$E5
    dc.b    $10,$01,$FF,$FD,$00,$00,$03,$03,$00,$00,$03,$E6
    dc.b    $FF,$01,$00,$02,$00,$13,$FE,$FE,$ED,$ED,$03,$E7
    dc.b    $FF,$01,$00,$02,$00,$13,$FE,$FE,$ED,$ED,$03,$E7
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1DB42

script_1DB4C:                    ; 1DB4C  script de 12 bytes por passo, 7 passos
    dc.w    7
    ; dur  12  flags 1  dx  -28  dy    0  quadro  994   caixa [18, 38, -40, 0]
    ; dur  12  flags 0  dx    1  dy  -18  quadro 1001   caixa [-1, -1, 18, 18]
    ; dur  24  flags 0  dx    7  dy  -18  quadro 1002   caixa [-7, -7, 18, 18]
    ; dur   8  flags 0  dx  -13  dy  -37  quadro 1003   caixa [13, 13, 37, 37]
    ; dur   1  flags 0  dx  -24  dy  -52  quadro 1004   caixa [24, 24, 52, 52]
    ; dur 255  flags 0  dx    0  dy    0  quadro 1004   caixa [0, 0, 0, 0]
    ; dur 255  flags 0  dx    0  dy    0  quadro 1004   caixa [0, 0, 0, 0]
    dc.b    $0C,$01,$FF,$E4,$00,$00,$12,$26,$D8,$00,$03,$E2
    dc.b    $0C,$00,$00,$01,$FF,$EE,$FF,$FF,$12,$12,$03,$E9
    dc.b    $18,$00,$00,$07,$FF,$EE,$F9,$F9,$12,$12,$03,$EA
    dc.b    $08,$00,$FF,$F3,$FF,$DB,$0D,$0D,$25,$25,$03,$EB
    dc.b    $01,$00,$FF,$E8,$FF,$CC,$18,$18,$34,$34,$03,$EC
    dc.b    $FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$03,$EC
    dc.b    $FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$03,$EC
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1DBA2

script_1DBAC:                    ; 1DBAC  script de 12 bytes por passo, 5 passos
    dc.w    5
    ; dur   8  flags 1  dx    0  dy    0  quadro  994   caixa [-10, 10, -40, 0]
    ; dur  60  flags 1  dx   -1  dy    8  quadro 1000   caixa [1, 1, -8, -8]
    ; dur   8  flags 1  dx   -4  dy    4  quadro 1005   caixa [4, 4, -4, -4]
    ; dur   8  flags 1  dx   -3  dy    4  quadro 1006   caixa [3, 3, -4, -4]
    ; dur   8  flags 1  dx  -10  dy    4  quadro 1007   caixa [10, 10, -4, -4]
    dc.b    $08,$01,$00,$00,$00,$00,$F6,$0A,$D8,$00,$03,$E2
    dc.b    $3C,$01,$FF,$FF,$00,$08,$01,$01,$F8,$F8,$03,$E8
    dc.b    $08,$01,$FF,$FC,$00,$04,$04,$04,$FC,$FC,$03,$ED
    dc.b    $08,$01,$FF,$FD,$00,$04,$03,$03,$FC,$FC,$03,$EE
    dc.b    $08,$01,$FF,$F6,$00,$04,$0A,$0A,$FC,$FC,$03,$EF
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1DBEA

script_1DBF4:                    ; 1DBF4  script de 12 bytes por passo, 2 passos
    dc.w    2
    ; dur   1  flags 1  dx   -1  dy    8  quadro 1000   caixa [1, 1, -8, -8]
    ; dur   1  flags 1  dx   -1  dy    8  quadro 1000   caixa [1, 1, -8, -8]
    dc.b    $01,$01,$FF,$FF,$00,$08,$01,$01,$F8,$F8,$03,$E8
    dc.b    $01,$01,$FF,$FF,$00,$08,$01,$01,$F8,$F8,$03,$E8
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1DC0E

script_1DC18:                    ; 1DC18  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur  60  flags 1  dx   -1  dy    8  quadro 1000   caixa [1, 1, -8, -8]
    dc.b    $3C,$01,$FF,$FF,$00,$08,$01,$01,$F8,$F8,$03,$E8
    dc.w    $FFFF,$4E71,$4E71                           ; 1DC26

; --------------------------------------------------------------------------------
sub_1DC2C:
    bsr.w   sub_1DC54                               ; 1DC2C  61000026
    move.b  #$5, $79(a6)                            ; 1DC30  1d7c00050079  golpe_recebido
    moveq   #$7e, d0                                ; 1DC36  707e
    jmp     cria_arma                               ; 1DC38  4ef90000aeb0

; --------------------------------------------------------------------------------
cria_objeto_1DC3E:
    move.b  #$10, $70(a6)                           ; 1DC3E  1d7c00100070  energia
    bsr.b   sub_1DC54                               ; 1DC44  610e
    jsr     sub_0C174                               ; 1DC46  4eb90000c174
    moveq   #$7e, d0                                ; 1DC4C  707e
    jmp     cria_arma                               ; 1DC4E  4ef90000aeb0

; --------------------------------------------------------------------------------
sub_1DC54:
    move.b  #$77, $b(a6)                            ; 1DC54  1d7c0077000b  paleta
    move.b  #$22, $3f(a6)                           ; 1DC5A  1d7c0022003f  variante
    lea.l   $1dc94(pc), a0                          ; 1DC60  41fa0032  soldado_de_maca_2
    move.l  a0, $2(a6)                              ; 1DC64  2d480002  manipulador
    lea.l   $1e8fc(pc), a0                          ; 1DC68  41fa0c92  script_1E8FC
    move.l  a0, $28(a6)                             ; 1DC6C  2d480028  script
    move.w  #$f808, $52(a6)                         ; 1DC70  3d7cf8080052
    move.b  #$1, $24(a6)                            ; 1DC76  1d7c00010024  duracao_do_passo
    move.b  #$ff, $71(a6)                           ; 1DC7C  1d7c00ff0071
    move.b  #$13, $73(a6)                           ; 1DC82  1d7c00130073  golpes_que_da
    move.b  #$7f, $72(a6)                           ; 1DC88  1d7c007f0072  golpes_que_recebe
    jmp     aloca_paleta                            ; 1DC8E  4ef900003f6e

; --------------------------------------------------------------------------------
; Manipulador de objeto.
soldado_de_maca_2:
    tst.b   $ec9f.w                                 ; 1DC94  4a38ec9f  magia_em_curso
    beq.b   loc_1DCB6                               ; 1DC98  671c
    cmpi.b  #$e, $22(a6)                            ; 1DC9A  0c2e000e0022  estado
    beq.b   loc_1DCB0                               ; 1DCA0  670e
    cmpi.b  #$f, $22(a6)                            ; 1DCA2  0c2e000f0022  estado
    beq.b   loc_1DCB0                               ; 1DCA8  6706
    jmp     sub_0A8A0                               ; 1DCAA  4ef90000a8a0
loc_1DCB0:
    jmp     desenha_base_centro                     ; 1DCB0  4ef9000041fa
loc_1DCB6:
    tst.b   $64(a6)                                 ; 1DCB6  4a2e0064  espera
    beq.b   loc_1DCD8                               ; 1DCBA  671c
    subq.b  #$1, $64(a6)                            ; 1DCBC  532e0064  espera
    move.b  $58(a6), d0                             ; 1DCC0  102e0058  colisao
    andi.b  #$c0, d0                                ; 1DCC4  020000c0
    bne.b   loc_1DCD8                               ; 1DCC8  660e
    cmpi.b  #$8, $64(a6)                            ; 1DCCA  0c2e00080064  espera
    bcs.b   loc_1DCD8                               ; 1DCD0  6506
    move.b  #$7, $64(a6)                            ; 1DCD2  1d7c00070064  espera
loc_1DCD8:
    jsr     restaura_posicao                        ; 1DCD8  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    jsr     ia_sorteia_temperamento                 ; 1DCDE  4eb900018c76  A cada 128 quadros troca +$3D.
    bclr.b  #$7, $d(a6)                             ; 1DCE4  08ae0007000d
    tst.b   $79(a6)                                 ; 1DCEA  4a2e0079  golpe_recebido
    beq.b   loc_1DD06                               ; 1DCEE  6716
    lea.l   $1e890(pc), a0                          ; 1DCF0  41fa0b9e  tabela_de_reacoes_maca_2
    moveq   #$0, d0                                 ; 1DCF4  7000
    move.b  $79(a6), d0                             ; 1DCF6  102e0079  golpe_recebido
    subq.w  #$1, d0                                 ; 1DCFA  5340
    add.w   d0, d0                                  ; 1DCFC  d040
    add.w   d0, d0                                  ; 1DCFE  d040
    movea.l (a0, d0.w), a0                          ; 1DD00  20700000
    jsr     (a0)                                    ; 1DD04  4e90
loc_1DD06:
    btst.b  #$3, $0(a6)                             ; 1DD06  082e00030000  flags
    bne.b   loc_1DD3A                               ; 1DD0C  662c
    cmpi.b  #$e, $22(a6)                            ; 1DD0E  0c2e000e0022  estado
    beq.b   loc_1DD3A                               ; 1DD14  6724
    cmpi.b  #$f, $22(a6)                            ; 1DD16  0c2e000f0022  estado
    beq.b   loc_1DD3A                               ; 1DD1C  671c
    cmpi.w  #$1500, $54(a6)                         ; 1DD1E  0c6e15000054  altura_do_chao
    bcs.b   loc_1DD3A                               ; 1DD24  6514
    cmpi.w  #$1400, $18(a6)                         ; 1DD26  0c6e14000018  y
    bcs.b   loc_1DD3A                               ; 1DD2C  650c
    moveq   #$2, d1                                 ; 1DD2E  7202
    jsr     ia_perde_registro                       ; 1DD30  4eb9000195b2  Libera o registro e conta a derrota.
    bsr.w   sub_1E688                               ; 1DD36  61000950
loc_1DD3A:
    moveq   #$0, d6                                 ; 1DD3A  7c00
    moveq   #$0, d7                                 ; 1DD3C  7e00
    movea.w $38(a6), a4                             ; 1DD3E  386e0038  registro_de_ia
    lea.l   $1e824(pc), a0                          ; 1DD42  41fa0ae0  tabela_de_estados_maca_2
    moveq   #$0, d0                                 ; 1DD46  7000
    move.b  $22(a6), d0                             ; 1DD48  102e0022  estado
    add.w   d0, d0                                  ; 1DD4C  d040
    add.w   d0, d0                                  ; 1DD4E  d040
    movea.l (a0, d0.w), a0                          ; 1DD50  20700000
    jmp     (a0)                                    ; 1DD54  4ed0
loc_1DD56:
    move.b  #$0, $22(a6)                            ; 1DD56  1d7c00000022  estado
    lea.l   $1e8fc(pc), a0                          ; 1DD5C  41fa0b9e  script_1E8FC
    move.l  a0, $28(a6)                             ; 1DD60  2d480028  script
    andi.b  #$1, $23(a6)                            ; 1DD64  022e00010023  passo_do_script
    move.b  #$1, $24(a6)                            ; 1DD6A  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 1DD70  7000
    move.w  d0, $40(a6)                             ; 1DD72  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 1DD76  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 1DD7A  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 1DD7E  3d40004a  alvo_vel_z

; --------------------------------------------------------------------------------
maca_2_estado_00_parado:
    tst.w   $74(a6)                                 ; 1DD82  4a6e0074  parametro_de_aparicao
    beq.b   loc_1DDAE                               ; 1DD86  6726
    cmpi.w  #$1000, $74(a6)                         ; 1DD88  0c6e10000074  parametro_de_aparicao
    bcs.b   loc_1DDA2                               ; 1DD8E  6512
    move.w  $74(a6), d0                             ; 1DD90  302e0074  parametro_de_aparicao
    andi.w  #$f, d0                                 ; 1DD94  0240000f
    cmp.w   $ed5a.w, d0                             ; 1DD98  b078ed5a  inimigos_vivos
    bcc.b   loc_1DDAA                               ; 1DD9C  640c
    bra.w   loc_1E76C                               ; 1DD9E  600009cc
loc_1DDA2:
    subq.w  #$1, $74(a6)                            ; 1DDA2  536e0074  parametro_de_aparicao
    bra.w   loc_1E76C                               ; 1DDA6  600009c4
loc_1DDAA:
    clr.w   $74(a6)                                 ; 1DDAA  426e0074  parametro_de_aparicao
loc_1DDAE:
    bsr.w   maca_2_estado_26_sem_uso                ; 1DDAE  610005c0
    tst.w   d3                                      ; 1DDB2  4a43
    bpl.w   loc_1E38C                               ; 1DDB4  6a0005d6
    tst.b   $1(a4)                                  ; 1DDB8  4a2c0001
    bne.w   loc_1DDCA                               ; 1DDBC  6600000c
    jsr     ia_montaria_livre                       ; 1DDC0  4eb90000c924  Procura montaria sem dono mais proxima que o jogador.
    bcc.w   loc_1E76C                               ; 1DDC6  640009a4
loc_1DDCA:
    move.b  #$1, $22(a6)                            ; 1DDCA  1d7c00010022  estado
    clr.b   $23(a6)                                 ; 1DDD0  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 1DDD4  1d7c00010024  duracao_do_passo
    moveq   #$20, d0                                ; 1DDDA  7020
    move.w  d0, $42(a6)                             ; 1DDDC  3d400042  acel_x
    move.w  d0, $48(a6)                             ; 1DDE0  3d400048  acel_z

; --------------------------------------------------------------------------------
maca_2_estado_01_perseguindo:
    bsr.w   maca_2_estado_26_sem_uso                ; 1DDE4  6100058a
    tst.w   d3                                      ; 1DDE8  4a43
    bpl.w   loc_1E38C                               ; 1DDEA  6a0005a0
    tst.b   $1(a4)                                  ; 1DDEE  4a2c0001
    bne.b   loc_1DE5A                               ; 1DDF2  6666
    jsr     ia_montaria_livre                       ; 1DDF4  4eb90000c924  Procura montaria sem dono mais proxima que o jogador.
    bcc.w   loc_1DD56                               ; 1DDFA  6400ff5a
    movea.l a3, a5                                  ; 1DDFE  2a4b
    moveq   #$0, d7                                 ; 1DE00  7e00
    move.w  $2c(a5), d0                             ; 1DE02  302d002c
    addq.w  #$4, d0                                 ; 1DE06  5840
    sub.w   $2c(a6), d0                             ; 1DE08  906e002c  x_base
    bcs.w   loc_1DF28                               ; 1DE0C  6500011a
    cmpi.w  #$8, d0                                 ; 1DE10  0c400008
    bcc.w   loc_1DF28                               ; 1DE14  64000112
    move.w  $30(a5), d0                             ; 1DE18  302d0030
    addq.w  #$2, d0                                 ; 1DE1C  5440
    sub.w   $30(a6), d0                             ; 1DE1E  906e0030  z_base
    bcs.w   loc_1DF28                               ; 1DE22  65000104
    cmpi.w  #$4, d0                                 ; 1DE26  0c400004
    bcc.w   loc_1DF28                               ; 1DE2A  640000fc
    bset.b  #$2, $0(a5)                             ; 1DE2E  08ed00020000
    move.b  $70(a6), $f0(a5)                        ; 1DE34  1b6e007000f0  energia
    move.b  $3f(a6), $bf(a5)                        ; 1DE3A  1b6e003f00bf  variante
    move.b  $b(a6), $8b(a5)                         ; 1DE40  1b6e000b008b  paleta
    clr.b   $7b(a6)                                 ; 1DE46  422e007b  vulnerabilidade
    clr.w   $0(a6)                                  ; 1DE4A  426e0000  flags
    jsr     libera_paleta                           ; 1DE4E  4eb90000400e  Libera a linha de paleta do objeto.
    jmp     oculta_sprite                           ; 1DE54  4ef900004400
loc_1DE5A:
    cmpi.b  #$1, $24(a6)                            ; 1DE5A  0c2e00010024  duracao_do_passo
    bne.w   loc_1E76C                               ; 1DE60  6600090a
    move.b  $8(a6), d0                              ; 1DE64  102e0008  numero_do_slot
    lea.l   $c000.w, a5                             ; 1DE68  4bf8c000  objetos
    move.w  #$ffd8, d7                              ; 1DE6C  3e3cffd8
    cmp.b   $ed5c.w, d0                             ; 1DE70  b038ed5c  vaga_p1_esquerda
    beq.w   loc_1DF28                               ; 1DE74  670000b2
    move.w  #$28, d7                                ; 1DE78  3e3c0028
    cmp.b   $ed5d.w, d0                             ; 1DE7C  b038ed5d  vaga_p1_direita
    beq.w   loc_1DF28                               ; 1DE80  670000a6
    lea.l   $c200.w, a5                             ; 1DE84  4bf8c200  objeto_jogador2
    move.w  #$ffd8, d7                              ; 1DE88  3e3cffd8
    cmp.b   $ed5e.w, d0                             ; 1DE8C  b038ed5e  vaga_p2_esquerda
    beq.w   loc_1DF28                               ; 1DE90  67000096
    move.w  #$28, d7                                ; 1DE94  3e3c0028
    cmp.b   $ed5f.w, d0                             ; 1DE98  b038ed5f  vaga_p2_direita
    beq.w   loc_1DF28                               ; 1DE9C  6700008a
    moveq   #$0, d7                                 ; 1DEA0  7e00
    move.w  #$2, d0                                 ; 1DEA2  303c0002
    move.w  #$6, d3                                 ; 1DEA6  363c0006
    lea.l   $ed5c.w, a0                             ; 1DEAA  41f8ed5c  vaga_p1_esquerda
    lea.l   $c200.w, a3                             ; 1DEAE  47f8c200  objeto_jogador2
    lea.l   $c000.w, a5                             ; 1DEB2  4bf8c000  objetos
    cmpi.b  #$2, $1(a4)                             ; 1DEB6  0c2c00020001
    beq.b   loc_1DED2                               ; 1DEBC  6714
    move.w  #$6, d0                                 ; 1DEBE  303c0006
    move.w  #$2, d3                                 ; 1DEC2  363c0002
    lea.l   $ed5e.w, a0                             ; 1DEC6  41f8ed5e  vaga_p2_esquerda
    lea.l   $c000.w, a3                             ; 1DECA  47f8c000  objetos
    lea.l   $c200.w, a5                             ; 1DECE  4bf8c200  objeto_jogador2
loc_1DED2:
    tst.w   (a4, d0.w)                              ; 1DED2  4a740000
    bmi.b   loc_1DEE0                               ; 1DED6  6b08
    tst.b   (a0)+                                   ; 1DED8  4a18
    beq.b   loc_1DF28                               ; 1DEDA  674c
    tst.b   (a0)+                                   ; 1DEDC  4a18
    beq.b   loc_1DF28                               ; 1DEDE  6748
loc_1DEE0:
    movea.l a3, a5                                  ; 1DEE0  2a4b
    move.w  $2c(a5), d1                             ; 1DEE2  322d002c
    sub.w   $2c(a6), d1                             ; 1DEE6  926e002c  x_base
    move.w  $30(a5), d2                             ; 1DEEA  342d0030
    sub.w   $30(a6), d2                             ; 1DEEE  946e0030  z_base
    move.l  (a4, d3.w), d0                          ; 1DEF2  20343000
    lea.l   $1e814(pc), a1                          ; 1DEF6  43fa091c
    moveq   #$0, d3                                 ; 1DEFA  7600
    move.b  $3d(a6), d3                             ; 1DEFC  162e003d  temperamento
    add.w   d3, d3                                  ; 1DF00  d643
    add.b   $8(a6), d3                              ; 1DF02  d62e0008  numero_do_slot
    andi.w  #$e, d3                                 ; 1DF06  0243000e
    move.w  (a1, d3.w), d3                          ; 1DF0A  36313000
    sub.l   d0, d3                                  ; 1DF0E  9680
    bcs.b   loc_1DF86                               ; 1DF10  6574
    neg.w   d1                                      ; 1DF12  4441
    neg.w   d2                                      ; 1DF14  4442
    cmpi.w  #$200, d3                               ; 1DF16  0c430200
    bcc.b   loc_1DF86                               ; 1DF1A  646a
    clr.w   $44(a6)                                 ; 1DF1C  426e0044  alvo_vel_x
    clr.w   $4a(a6)                                 ; 1DF20  426e004a  alvo_vel_z
    bra.w   loc_1E046                               ; 1DF24  60000120
loc_1DF28:
    move.w  $2c(a5), d1                             ; 1DF28  322d002c
    add.w   d7, d1                                  ; 1DF2C  d247
    sub.w   $2c(a6), d1                             ; 1DF2E  926e002c  x_base
    move.w  $30(a5), d2                             ; 1DF32  342d0030
    tst.w   d7                                      ; 1DF36  4a47
    bne.b   loc_1DF40                               ; 1DF38  6606
    bset.b  #$7, $d(a6)                             ; 1DF3A  08ee0007000d
loc_1DF40:
    sub.w   $30(a6), d2                             ; 1DF40  946e0030  z_base
    move.w  d2, d3                                  ; 1DF44  3602
    bpl.b   loc_1DF4A                               ; 1DF46  6a02
    neg.w   d3                                      ; 1DF48  4443
loc_1DF4A:
    cmpi.w  #$3, d3                                 ; 1DF4A  0c430003
    bcc.b   loc_1DF86                               ; 1DF4E  6436
    tst.w   d7                                      ; 1DF50  4a47
    beq.b   loc_1DF86                               ; 1DF52  6732
    bpl.b   loc_1DF5C                               ; 1DF54  6a06
    move.w  d1, d3                                  ; 1DF56  3601
    bmi.b   loc_1DF86                               ; 1DF58  6b2c
    bra.b   loc_1DF62                               ; 1DF5A  6006
loc_1DF5C:
    move.w  d1, d3                                  ; 1DF5C  3601
    bpl.b   loc_1DF86                               ; 1DF5E  6a26
    neg.w   d3                                      ; 1DF60  4443
loc_1DF62:
    cmpi.w  #$60, d3                                ; 1DF62  0c430060
    bcs.b   loc_1DF86                               ; 1DF66  651e
    tst.b   $64(a6)                                 ; 1DF68  4a2e0064  espera
    bne.b   loc_1DF86                               ; 1DF6C  6618
    move.w  $ed32.w, d4                             ; 1DF6E  3838ed32  camera_x
    addi.w  #$a0, d4                                ; 1DF72  064400a0
    sub.w   $2c(a6), d4                             ; 1DF76  986e002c  x_base
    bpl.b   loc_1DF7E                               ; 1DF7A  6a02
    neg.w   d4                                      ; 1DF7C  4444
loc_1DF7E:
    cmpi.w  #$80, d4                                ; 1DF7E  0c440080
    bcs.w   loc_1E122                               ; 1DF82  6500019e
loc_1DF86:
    moveq   #$0, d6                                 ; 1DF86  7c00
    tst.w   d7                                      ; 1DF88  4a47
    bmi.b   loc_1DF92                               ; 1DF8A  6b06
    bne.b   loc_1DF9E                               ; 1DF8C  6610
    tst.w   d1                                      ; 1DF8E  4a41
    bpl.b   loc_1DF9E                               ; 1DF90  6a0c
loc_1DF92:
    bsr.b   sub_1DFB0                               ; 1DF92  611c
    tst.w   d0                                      ; 1DF94  4a40
    bmi.w   loc_1E10C                               ; 1DF96  6b000174
    bra.w   loc_1E046                               ; 1DF9A  600000aa
loc_1DF9E:
    neg.w   d1                                      ; 1DF9E  4441
    bsr.b   sub_1DFB0                               ; 1DFA0  610e
    tst.w   d0                                      ; 1DFA2  4a40
    bmi.w   loc_1E10C                               ; 1DFA4  6b000166
    neg.w   $44(a6)                                 ; 1DFA8  446e0044  alvo_vel_x
    bra.w   loc_1E046                               ; 1DFAC  60000098

; --------------------------------------------------------------------------------
sub_1DFB0:
    tst.w   d1                                      ; 1DFB0  4a41
    bpl.b   sub_1DFFA                               ; 1DFB2  6a46
    tst.b   $64(a6)                                 ; 1DFB4  4a2e0064  espera
    beq.b   loc_1DFC4                               ; 1DFB8  670a
    bsr.w   sub_1DFFA                               ; 1DFBA  6100003e
    neg.w   $44(a6)                                 ; 1DFBE  446e0044  alvo_vel_x
    rts                                             ; 1DFC2  4e75
loc_1DFC4:
    neg.w   d1                                      ; 1DFC4  4441
    cmpi.w  #$10, d1                                ; 1DFC6  0c410010
    bcc.b   loc_1DFDA                               ; 1DFCA  640e
    tst.w   d7                                      ; 1DFCC  4a47
    beq.b   loc_1DFDA                               ; 1DFCE  670a
    tst.w   d2                                      ; 1DFD0  4a42
    beq.b   sub_1DFFA                               ; 1DFD2  6726
    bset.b  #$1, d6                                 ; 1DFD4  08c60001
    bra.b   loc_1DFFE                               ; 1DFD8  6024
loc_1DFDA:
    bset.b  #$1, d6                                 ; 1DFDA  08c60001
    move.w  d2, d3                                  ; 1DFDE  3602
    bpl.b   loc_1DFE4                               ; 1DFE0  6a02
    neg.w   d3                                      ; 1DFE2  4443
loc_1DFE4:
    tst.b   d7                                      ; 1DFE4  4a07
    beq.b   loc_1DFFE                               ; 1DFE6  6716
    cmpi.w  #$10, d3                                ; 1DFE8  0c430010
    bcs.b   loc_1DFF6                               ; 1DFEC  6508
    cmpi.w  #$80, d1                                ; 1DFEE  0c410080
    bcc.b   loc_1E042                               ; 1DFF2  644e
    bra.b   loc_1E00E                               ; 1DFF4  6018
loc_1DFF6:
    neg.w   d2                                      ; 1DFF6  4442
    bra.b   loc_1E002                               ; 1DFF8  6008

; --------------------------------------------------------------------------------
sub_1DFFA:
    bset.b  #$0, d6                                 ; 1DFFA  08c60000
loc_1DFFE:
    tst.w   d2                                      ; 1DFFE  4a42
    beq.b   loc_1E00E                               ; 1E000  670c
loc_1E002:
    bpl.b   loc_1E00A                               ; 1E002  6a06
    bset.b  #$2, d6                                 ; 1E004  08c60002
    bra.b   loc_1E00E                               ; 1E008  6004
loc_1E00A:
    bset.b  #$3, d6                                 ; 1E00A  08c60003
loc_1E00E:
    lea.l   $198a4.l, a0                            ; 1E00E  41f9000198a4
    andi.w  #$f, d6                                 ; 1E014  0246000f
    add.w   d6, d6                                  ; 1E018  dc46
    add.w   d6, d6                                  ; 1E01A  dc46
    adda.w  d6, a0                                  ; 1E01C  d0c6
    move.w  (a0)+, d0                               ; 1E01E  3018
    move.w  (a0)+, d6                               ; 1E020  3c18
    btst.b  #$3, $0(a6)                             ; 1E022  082e00030000  flags
    bne.b   loc_1E032                               ; 1E028  6608
    add.w   d0, d0                                  ; 1E02A  d040
    add.w   d0, d0                                  ; 1E02C  d040
    add.w   d6, d6                                  ; 1E02E  dc46
    add.w   d6, d6                                  ; 1E030  dc46
loc_1E032:
    add.w   d0, d0                                  ; 1E032  d040
    add.w   d6, d6                                  ; 1E034  dc46
    move.w  d0, $44(a6)                             ; 1E036  3d400044  alvo_vel_x
    move.w  d6, $4a(a6)                             ; 1E03A  3d46004a  alvo_vel_z
    moveq   #$0, d0                                 ; 1E03E  7000
    rts                                             ; 1E040  4e75
loc_1E042:
    moveq   #$ff, d0                                ; 1E042  70ff
    rts                                             ; 1E044  4e75
loc_1E046:
    move.b  $58(a6), d0                             ; 1E046  102e0058  colisao
    andi.w  #$c0, d0                                ; 1E04A  024000c0
    beq.b   loc_1E06A                               ; 1E04E  671a
    move.w  $40(a6), d1                             ; 1E050  322e0040  vel_x
    btst.b  #$6, d0                                 ; 1E054  08000006
    bne.b   loc_1E05C                               ; 1E058  6602
    neg.w   d1                                      ; 1E05A  4441
loc_1E05C:
    tst.w   d1                                      ; 1E05C  4a41
    bmi.b   loc_1E06A                               ; 1E05E  6b0a
    cmpi.w  #$41, $66(a6)                           ; 1E060  0c6e00410066  altura_do_degrau
    bcs.w   loc_1E230                               ; 1E066  650001c8
loc_1E06A:
    moveq   #$0, d1                                 ; 1E06A  7200
    move.w  $2c(a5), d0                             ; 1E06C  302d002c
    sub.w   $2c(a6), d0                             ; 1E070  906e002c  x_base
    beq.b   loc_1E098                               ; 1E074  6722
    tst.w   d0                                      ; 1E076  4a40
    bpl.b   loc_1E08A                               ; 1E078  6a10
    bset.b  #$7, $c(a6)                             ; 1E07A  08ee0007000c  direcao(b7)/costas(b4)
    tst.w   $44(a6)                                 ; 1E080  4a6e0044  alvo_vel_x
    bmi.b   loc_1E098                               ; 1E084  6b12
    moveq   #$1, d1                                 ; 1E086  7201
    bra.b   loc_1E098                               ; 1E088  600e
loc_1E08A:
    bclr.b  #$7, $c(a6)                             ; 1E08A  08ae0007000c  direcao(b7)/costas(b4)
    tst.w   $44(a6)                                 ; 1E090  4a6e0044  alvo_vel_x
    bpl.b   loc_1E098                               ; 1E094  6a02
    moveq   #$1, d1                                 ; 1E096  7201
loc_1E098:
    bset.b  #$4, $c(a6)                             ; 1E098  08ee0004000c  direcao(b7)/costas(b4)
    move.w  $30(a5), d0                             ; 1E09E  302d0030
    addq.w  #$4, d0                                 ; 1E0A2  5840
    sub.w   $30(a6), d0                             ; 1E0A4  906e0030  z_base
    bpl.b   loc_1E0B0                               ; 1E0A8  6a06
    bclr.b  #$4, $c(a6)                             ; 1E0AA  08ae0004000c  direcao(b7)/costas(b4)
loc_1E0B0:
    btst.b  #$4, $c(a6)                             ; 1E0B0  082e0004000c  direcao(b7)/costas(b4)
    beq.b   loc_1E0CC                               ; 1E0B6  6714
    lea.l   $1e920(pc), a0                          ; 1E0B8  41fa0866  script_1E920
    tst.w   $4a(a6)                                 ; 1E0BC  4a6e004a  alvo_vel_z
    bmi.b   loc_1E0C6                               ; 1E0C0  6b04
    tst.w   d1                                      ; 1E0C2  4a41
    beq.b   loc_1E0DE                               ; 1E0C4  6718
loc_1E0C6:
    lea.l   $1e974(pc), a0                          ; 1E0C6  41fa08ac  script_1E974
    bra.b   loc_1E0DE                               ; 1E0CA  6012
loc_1E0CC:
    lea.l   $1e9c8(pc), a0                          ; 1E0CC  41fa08fa  script_1E9C8
    tst.w   $4a(a6)                                 ; 1E0D0  4a6e004a  alvo_vel_z
    bpl.b   loc_1E0DA                               ; 1E0D4  6a04
    tst.w   d1                                      ; 1E0D6  4a41
    beq.b   loc_1E0DE                               ; 1E0D8  6704
loc_1E0DA:
    lea.l   $1ea1c(pc), a0                          ; 1E0DA  41fa0940  script_1EA1C
loc_1E0DE:
    cmp.b   $25(a6), d1                             ; 1E0DE  b22e0025
    beq.b   loc_1E0EC                               ; 1E0E2  6708
    neg.b   $23(a6)                                 ; 1E0E4  442e0023  passo_do_script
    addq.b  #$5, $23(a6)                            ; 1E0E8  5a2e0023  passo_do_script
loc_1E0EC:
    move.b  d1, $25(a6)                             ; 1E0EC  1d410025
    move.l  a0, $28(a6)                             ; 1E0F0  2d480028  script
    tst.w   $44(a6)                                 ; 1E0F4  4a6e0044  alvo_vel_x
    bne.w   loc_1E76C                               ; 1E0F8  66000672
    tst.w   $4a(a6)                                 ; 1E0FC  4a6e004a  alvo_vel_z
    bne.w   loc_1E76C                               ; 1E100  6600066a
    addq.b  #$1, $24(a6)                            ; 1E104  522e0024  duracao_do_passo
    bra.w   loc_1E76C                               ; 1E108  60000662
loc_1E10C:
    clr.b   $3c(a6)                                 ; 1E10C  422e003c
    move.w  #$40, d0                                ; 1E110  303c0040
    neg.w   d7                                      ; 1E114  4447
    move.w  #$300, $44(a6)                          ; 1E116  3d7c03000044  alvo_vel_x
    lea.l   $1ea70(pc), a0                          ; 1E11C  41fa0952  script_1EA70
    bra.b   loc_1E136                               ; 1E120  6014
loc_1E122:
    move.b  #$1, $3c(a6)                            ; 1E122  1d7c0001003c
    move.w  #$ffa0, d0                              ; 1E128  303cffa0
    move.w  #$400, $44(a6)                          ; 1E12C  3d7c04000044  alvo_vel_x
    lea.l   $1eac4(pc), a0                          ; 1E132  41fa0990  script_1EAC4
loc_1E136:
    move.l  a0, $28(a6)                             ; 1E136  2d480028  script
    bclr.b  #$7, $c(a6)                             ; 1E13A  08ae0007000c  direcao(b7)/costas(b4)
    move.w  #$80, $42(a6)                           ; 1E140  3d7c00800042  acel_x
    tst.w   d7                                      ; 1E146  4a47
    bmi.b   loc_1E156                               ; 1E148  6b0c
    bset.b  #$7, $c(a6)                             ; 1E14A  08ee0007000c  direcao(b7)/costas(b4)
    neg.w   $44(a6)                                 ; 1E150  446e0044  alvo_vel_x
    neg.w   d0                                      ; 1E154  4440
loc_1E156:
    add.w   $2c(a5), d0                             ; 1E156  d06d002c
    move.w  d0, $3a(a6)                             ; 1E15A  3d40003a
    move.b  #$2, $22(a6)                            ; 1E15E  1d7c00020022  estado
    moveq   #$0, d0                                 ; 1E164  7000
    move.w  d0, $46(a6)                             ; 1E166  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 1E16A  3d40004a  alvo_vel_z
    move.b  d0, $23(a6)                             ; 1E16E  1d400023  passo_do_script
    move.b  #$1, $24(a6)                            ; 1E172  1d7c00010024  duracao_do_passo

; --------------------------------------------------------------------------------
maca_2_estado_02_investida:
    move.w  $3a(a6), d0                             ; 1E178  302e003a
    sub.w   $2c(a6), d0                             ; 1E17C  906e002c  x_base
    tst.w   $44(a6)                                 ; 1E180  4a6e0044  alvo_vel_x
    bmi.b   loc_1E18C                               ; 1E184  6b06
    tst.w   d0                                      ; 1E186  4a40
    bpl.b   loc_1E190                               ; 1E188  6a06
    bra.b   loc_1E1B0                               ; 1E18A  6024
loc_1E18C:
    tst.w   d0                                      ; 1E18C  4a40
    bpl.b   loc_1E1B0                               ; 1E18E  6a20
loc_1E190:
    move.b  $58(a6), d0                             ; 1E190  102e0058  colisao
    andi.w  #$c0, d0                                ; 1E194  024000c0
    beq.w   loc_1E76C                               ; 1E198  670005d2
    cmpi.w  #$41, $66(a6)                           ; 1E19C  0c6e00410066  altura_do_degrau
    bcs.w   loc_1E230                               ; 1E1A2  6500008c
    move.b  #$1e, $64(a6)                           ; 1E1A6  1d7c001e0064  espera
    bra.w   loc_1DDCA                               ; 1E1AC  6000fc1c
loc_1E1B0:
    tst.b   $3c(a6)                                 ; 1E1B0  4a2e003c
    bne.b   loc_1E1BA                               ; 1E1B4  6604
    bra.w   loc_1DDCA                               ; 1E1B6  6000fc12
loc_1E1BA:
    move.b  #$3, $22(a6)                            ; 1E1BA  1d7c00030022  estado
    move.w  #$fd00, $4c(a6)                         ; 1E1C0  3d7cfd00004c  vel_y
    clr.b   $23(a6)                                 ; 1E1C6  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 1E1CA  1d7c00010024  duracao_do_passo
    lea.l   $1ed80(pc), a0                          ; 1E1D0  41fa0bae  script_1ED80
    move.l  a0, $28(a6)                             ; 1E1D4  2d480028  script
    bclr.b  #$4, $58(a6)                            ; 1E1D8  08ae00040058  colisao
    clr.b   $25(a6)                                 ; 1E1DE  422e0025

; --------------------------------------------------------------------------------
maca_2_estado_03_salto_da_investida:
    btst.b  #$4, $58(a6)                            ; 1E1E2  082e00040058  colisao
    bne.b   loc_1E212                               ; 1E1E8  6628
    tst.b   $25(a6)                                 ; 1E1EA  4a2e0025
    bne.b   loc_1E20A                               ; 1E1EE  661a
    move.b  $58(a6), d0                             ; 1E1F0  102e0058  colisao
    andi.w  #$c0, d0                                ; 1E1F4  024000c0
    bne.b   loc_1E20A                               ; 1E1F8  6610
    moveq   #$1, d5                                 ; 1E1FA  7a01
    move.l  a5, -(a7)                               ; 1E1FC  2f0d
    moveq   #$0, d0                                 ; 1E1FE  7000
    movea.l (a7)+, a5                               ; 1E200  2a5f
    tst.b   d0                                      ; 1E202  4a00
    beq.w   loc_1E76C                               ; 1E204  67000566
    bra.b   loc_1E212                               ; 1E208  6008
loc_1E20A:
    clr.w   $40(a6)                                 ; 1E20A  426e0040  vel_x
    clr.w   $44(a6)                                 ; 1E20E  426e0044  alvo_vel_x
loc_1E212:
    move.b  #$80, d6                                ; 1E212  1c3c0080
    moveq   #$0, d7                                 ; 1E216  7e00
    tst.w   $44(a6)                                 ; 1E218  4a6e0044  alvo_vel_x
    bmi.w   loc_1DDCA                               ; 1E21C  6b00fbac
    move.b  #$40, d6                                ; 1E220  1c3c0040
    bra.w   loc_1DDCA                               ; 1E224  6000fba4

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_1E228:
    move.b  #$5, $22(a6)                            ; 1E228  1d7c00050022  estado
    bra.b   loc_1E236                               ; 1E22E  6006
loc_1E230:
    move.b  #$4, $22(a6)                            ; 1E230  1d7c00040022  estado
loc_1E236:
    lea.l   $1ed98(pc), a0                          ; 1E236  41fa0b60  script_1ED98
    move.l  a0, $28(a6)                             ; 1E23A  2d480028  script
    move.b  #$7, $24(a6)                            ; 1E23E  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 1E244  7000
    move.b  d0, $23(a6)                             ; 1E246  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 1E24A  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 1E24E  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 1E252  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 1E256  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 1E25A  3d40004a  alvo_vel_z
    move.w  #$10, $42(a6)                           ; 1E25E  3d7c00100042  acel_x
    bclr.b  #$4, $58(a6)                            ; 1E264  08ae00040058  colisao

; --------------------------------------------------------------------------------
maca_2_estado_04_salto_de_degrau:
    cmpi.b  #$1, $23(a6)                            ; 1E26A  0c2e00010023  passo_do_script
    bcs.w   loc_1E76C                               ; 1E270  650004fa
    bne.b   loc_1E29A                               ; 1E274  6624
    cmpi.b  #$1, $24(a6)                            ; 1E276  0c2e00010024  duracao_do_passo
    bne.w   loc_1E76C                               ; 1E27C  660004ee
    move.w  #$fa00, d0                              ; 1E280  303cfa00
    cmpi.b  #$4, $22(a6)                            ; 1E284  0c2e00040022  estado
    beq.b   loc_1E290                               ; 1E28A  6704
    move.w  #$f800, d0                              ; 1E28C  303cf800
loc_1E290:
    move.w  d0, $4c(a6)                             ; 1E290  3d40004c  vel_y
    bclr.b  #$4, $58(a6)                            ; 1E294  08ae00040058  colisao
loc_1E29A:
    btst.b  #$4, $58(a6)                            ; 1E29A  082e00040058  colisao
    bne.b   loc_1E2D0                               ; 1E2A0  662e
    move.b  #$ff, $24(a6)                           ; 1E2A2  1d7c00ff0024  duracao_do_passo
    move.b  #$2, $23(a6)                            ; 1E2A8  1d7c00020023  passo_do_script
    tst.b   $4c(a6)                                 ; 1E2AE  4a2e004c  vel_y
    bmi.b   loc_1E2BA                               ; 1E2B2  6b06
    move.b  #$3, $23(a6)                            ; 1E2B4  1d7c00030023  passo_do_script
loc_1E2BA:
    move.w  #$ff00, d1                              ; 1E2BA  323cff00
    btst.b  #$7, $c(a6)                             ; 1E2BE  082e0007000c  direcao(b7)/costas(b4)
    bne.b   loc_1E2C8                               ; 1E2C4  6602
    neg.w   d1                                      ; 1E2C6  4441
loc_1E2C8:
    move.w  d1, $44(a6)                             ; 1E2C8  3d410044  alvo_vel_x
    bra.w   loc_1E76C                               ; 1E2CC  6000049e
loc_1E2D0:
    cmpi.b  #$4, $23(a6)                            ; 1E2D0  0c2e00040023  passo_do_script
    beq.b   loc_1E300                               ; 1E2D6  6728
    move.b  #$4, $22(a6)                            ; 1E2D8  1d7c00040022  estado
    lea.l   $1ed98(pc), a0                          ; 1E2DE  41fa0ab8  script_1ED98
    move.l  a0, $28(a6)                             ; 1E2E2  2d480028  script
    move.b  #$4, $23(a6)                            ; 1E2E6  1d7c00040023  passo_do_script
    move.b  #$7, $24(a6)                            ; 1E2EC  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 1E2F2  7000
    move.w  d0, $40(a6)                             ; 1E2F4  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 1E2F8  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 1E2FC  3d400044  alvo_vel_x
loc_1E300:
    cmpi.b  #$1, $24(a6)                            ; 1E300  0c2e00010024  duracao_do_passo
    beq.w   loc_1DD56                               ; 1E306  6700fa4e
    bra.w   loc_1E76C                               ; 1E30A  60000460
loc_1E30E:
    move.b  #$19, $22(a6)                           ; 1E30E  1d7c00190022  estado
    lea.l   $1ede0(pc), a0                          ; 1E314  41fa0aca  script_1EDE0
    move.l  a0, $28(a6)                             ; 1E318  2d480028  script
    move.b  #$1, $24(a6)                            ; 1E31C  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 1E322  7000
    move.b  d0, $23(a6)                             ; 1E324  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 1E328  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 1E32C  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 1E330  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 1E334  3d400046  vel_z
    move.w  d0, $48(a6)                             ; 1E338  3d400048  acel_z
    move.w  d0, $4a(a6)                             ; 1E33C  3d40004a  alvo_vel_z

; --------------------------------------------------------------------------------
maca_2_estado_25_pulo_contra_montado:
    cmpi.b  #$1, $23(a6)                            ; 1E340  0c2e00010023  passo_do_script
    bcs.w   loc_1E76C                               ; 1E346  65000424
    bne.b   loc_1E362                               ; 1E34A  6616
    cmpi.b  #$1, $24(a6)                            ; 1E34C  0c2e00010024  duracao_do_passo
    bne.w   loc_1E76C                               ; 1E352  66000418
    move.w  #$fc00, $4c(a6)                         ; 1E356  3d7cfc00004c  vel_y
    bclr.b  #$4, $58(a6)                            ; 1E35C  08ae00040058  colisao
loc_1E362:
    btst.b  #$4, $58(a6)                            ; 1E362  082e00040058  colisao
    bne.w   loc_1DD56                               ; 1E368  6600f9ec
    bra.w   loc_1E76C                               ; 1E36C  600003fe

; --------------------------------------------------------------------------------
maca_2_estado_26_sem_uso:
    move.w  $ec2a.w, d0                             ; 1E370  3038ec2a  contador_de_quadros
    andi.w  #$7, d0                                 ; 1E374  02400007
    cmp.b   $f(a6), d0                              ; 1E378  b02e000f  fase_de_decisao
    beq.b   loc_1E382                               ; 1E37C  6704
    moveq   #$ff, d3                                ; 1E37E  76ff
    rts                                             ; 1E380  4e75
loc_1E382:
    lea.l   $1e8bc(pc), a1                          ; 1E382  43fa0538  tabela_de_alcance_dos_golpes_maca_2
    jmp     ia_escolhe_ataque                       ; 1E386  4ef90000a95a
loc_1E38C:
    move.b  $3d(a6), d0                             ; 1E38C  102e003d  temperamento
    andi.b  #$3, d0                                 ; 1E390  02000003
    bne.b   loc_1E39E                               ; 1E394  6608
    tst.b   $1(a5)                                  ; 1E396  4a2d0001
    bne.w   loc_1E30E                               ; 1E39A  6600ff72
loc_1E39E:
    lea.l   $1e8d8(pc), a0                          ; 1E39E  41fa0538  tabela_de_golpes_maca_2
    add.w   d3, d3                                  ; 1E3A2  d643
    add.w   d3, d3                                  ; 1E3A4  d643
    movea.l (a0, d3.w), a0                          ; 1E3A6  20703000
    jmp     (a0)                                    ; 1E3AA  4ed0

; --------------------------------------------------------------------------------
maca_2_golpe_0:
    cmpi.b  #$11, $22(a6)                           ; 1E3AC  0c2e00110022  estado
    beq.b   maca_2_golpe_1                          ; 1E3B2  670c
    move.b  #$10, $22(a6)                           ; 1E3B4  1d7c00100022  estado
    lea.l   $1eb18(pc), a0                          ; 1E3BA  41fa075c  script_1EB18
    bra.b   loc_1E3E8                               ; 1E3BE  6028

; --------------------------------------------------------------------------------
maca_2_golpe_1:
    move.b  #$12, $22(a6)                           ; 1E3C0  1d7c00120022  estado
    lea.l   $1ec7c(pc), a0                          ; 1E3C6  41fa08b4  script_1EC7C
    bra.b   loc_1E3E8                               ; 1E3CA  601c

; --------------------------------------------------------------------------------
maca_2_golpe_2:
    move.b  #$15, $22(a6)                           ; 1E3CC  1d7c00150022  estado
    lea.l   $1ece6(pc), a0                          ; 1E3D2  41fa0912  script_1ECE6
    bra.b   loc_1E3E8                               ; 1E3D6  6010

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_1E3D8:
    move.b  #$18, $22(a6)                           ; 1E3D8  1d7c00180022  estado
    bchg.b  #$7, $c(a6)                             ; 1E3DE  086e0007000c  direcao(b7)/costas(b4)
    lea.l   $1ed78(pc), a0                          ; 1E3E4  41fa0992
loc_1E3E8:
    move.l  a0, $28(a6)                             ; 1E3E8  2d480028  script
    move.b  #$1, $24(a6)                            ; 1E3EC  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 1E3F2  7000
    move.b  d0, $23(a6)                             ; 1E3F4  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 1E3F8  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 1E3FC  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 1E400  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 1E404  3d400046  vel_z
    move.w  d0, $48(a6)                             ; 1E408  3d400048  acel_z
    move.w  d0, $4a(a6)                             ; 1E40C  3d40004a  alvo_vel_z
    move.b  #$98, $3e(a6)                           ; 1E410  1d7c0098003e  som_do_golpe

; --------------------------------------------------------------------------------
maca_2_estado_16_ataque_1:
    tst.b   $23(a6)                                 ; 1E416  4a2e0023  passo_do_script
    bne.w   loc_1E76C                               ; 1E41A  66000350
    cmpi.b  #$2, $24(a6)                            ; 1E41E  0c2e00020024  duracao_do_passo
    bcs.w   loc_1E76C                               ; 1E424  65000346
    beq.w   loc_1DD56                               ; 1E428  6700f92c
    bsr.w   maca_2_estado_26_sem_uso                ; 1E42C  6100ff42
    tst.w   d3                                      ; 1E430  4a43
    bpl.w   loc_1E38C                               ; 1E432  6a00ff58
    bra.w   loc_1E76C                               ; 1E436  60000334

; --------------------------------------------------------------------------------
maca_2_reacao_00:
    cmpi.b  #$2, $7b(a6)                            ; 1E43A  0c2e0002007b  vulnerabilidade
    bcc.w   maca_2_reacao_04                        ; 1E440  640000a0
    tst.b   $70(a6)                                 ; 1E444  4a2e0070  energia
    beq.w   maca_2_reacao_04                        ; 1E448  67000098
    moveq   #$93, d0                                ; 1E44C  7093
    tst.b   $7b(a6)                                 ; 1E44E  4a2e007b  vulnerabilidade
    bne.b   maca_2_reacao_01                        ; 1E452  660c
    move.b  #$6, $22(a6)                            ; 1E454  1d7c00060022  estado
    lea.l   $1ee5a(pc), a0                          ; 1E45A  41fa09fe  script_1EE5A
    bra.b   loc_1E48E                               ; 1E45E  602e

; --------------------------------------------------------------------------------
maca_2_reacao_01:
    moveq   #$93, d0                                ; 1E460  7093
    move.b  #$2, $79(a6)                            ; 1E462  1d7c00020079  golpe_recebido
    move.b  #$7, $22(a6)                            ; 1E468  1d7c00070022  estado
    lea.l   $1ee8a(pc), a0                          ; 1E46E  41fa0a1a  script_1EE8A
    bra.b   loc_1E48E                               ; 1E472  601a

; --------------------------------------------------------------------------------
maca_2_reacao_02:
    moveq   #$94, d0                                ; 1E474  7094
    move.b  #$8, $22(a6)                            ; 1E476  1d7c00080022  estado
    lea.l   $1eeba(pc), a0                          ; 1E47C  41fa0a3c  script_1EEBA
    bra.b   loc_1E48E                               ; 1E480  600c

; --------------------------------------------------------------------------------
maca_2_reacao_03:
    moveq   #$94, d0                                ; 1E482  7094
    move.b  #$9, $22(a6)                            ; 1E484  1d7c00090022  estado
    lea.l   $1eeba(pc), a0                          ; 1E48A  41fa0a2e  script_1EEBA
loc_1E48E:
    move.b  $79(a6), $7b(a6)                        ; 1E48E  1d6e0079007b  golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                 ; 1E494  422e0079  golpe_recebido
    move.l  a0, $28(a6)                             ; 1E498  2d480028  script
    jsr     toca_som                                ; 1E49C  4eb900003616  Poe o comando D0 na fila $EC40.
    clr.b   $23(a6)                                 ; 1E4A2  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 1E4A6  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 1E4AC  7000
    move.w  d0, $40(a6)                             ; 1E4AE  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 1E4B2  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 1E4B6  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 1E4BA  3d40004a  alvo_vel_z
    move.b  $7a(a6), d0                             ; 1E4BE  102e007a
    jmp     desconta_energia                        ; 1E4C2  4ef90000c726

; --------------------------------------------------------------------------------
maca_2_estado_06_atingido_1:
    tst.b   $23(a6)                                 ; 1E4C8  4a2e0023  passo_do_script
    bne.w   loc_1E76C                               ; 1E4CC  6600029e
    cmpi.b  #$2, $24(a6)                            ; 1E4D0  0c2e00020024  duracao_do_passo
    bne.w   loc_1E76C                               ; 1E4D6  66000294
    clr.b   $7b(a6)                                 ; 1E4DA  422e007b  vulnerabilidade
    bra.w   loc_1DD56                               ; 1E4DE  6000f876

; --------------------------------------------------------------------------------
maca_2_reacao_04:
    move.b  #$ff, $79(a6)                           ; 1E4E2  1d7c00ff0079  golpe_recebido
    move.b  #$a, $22(a6)                            ; 1E4E8  1d7c000a0022  estado
    lea.l   $1eede(pc), a0                          ; 1E4EE  41fa09ee  script_1EEDE
    bra.b   loc_1E504                               ; 1E4F2  6010

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_1E4F4:
    move.b  #$ff, $79(a6)                           ; 1E4F4  1d7c00ff0079  golpe_recebido
    move.b  #$b, $22(a6)                            ; 1E4FA  1d7c000b0022  estado
    lea.l   $1eede(pc), a0                          ; 1E500  41fa09dc  script_1EEDE
loc_1E504:
    move.b  $79(a6), $7b(a6)                        ; 1E504  1d6e0079007b  golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                 ; 1E50A  422e0079  golpe_recebido
    move.l  a0, $28(a6)                             ; 1E50E  2d480028  script
    clr.b   $23(a6)                                 ; 1E512  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 1E516  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 1E51C  7000
    move.w  d0, $46(a6)                             ; 1E51E  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 1E522  3d40004a  alvo_vel_z
    move.w  #$fd00, d1                              ; 1E526  323cfd00
    btst.b  #$7, $c(a6)                             ; 1E52A  082e0007000c  direcao(b7)/costas(b4)
    beq.b   loc_1E534                               ; 1E530  6702
    neg.w   d1                                      ; 1E532  4441
loc_1E534:
    move.w  #$fc00, $4c(a6)                         ; 1E534  3d7cfc00004c  vel_y
    move.w  d1, $40(a6)                             ; 1E53A  3d410040  vel_x
    move.w  d1, $44(a6)                             ; 1E53E  3d410044  alvo_vel_x
    bclr.b  #$4, $58(a6)                            ; 1E542  08ae00040058  colisao
    move.b  $7a(a6), d0                             ; 1E548  102e007a
    jsr     desconta_energia                        ; 1E54C  4eb90000c726  Desconta D0 da energia +$70.
    moveq   #$95, d0                                ; 1E552  7095
    jsr     toca_som                                ; 1E554  4eb900003616  Poe o comando D0 na fila $EC40.
    tst.b   $70(a6)                                 ; 1E55A  4a2e0070  energia
    bne.b   loc_1E56A                               ; 1E55E  660a
    moveq   #$1, d1                                 ; 1E560  7201
    jsr     sub_195E2                               ; 1E562  4eb9000195e2
    moveq   #$53, d0                                ; 1E568  7053
loc_1E56A:
    jmp     toca_som                                ; 1E56A  4ef900003616

; --------------------------------------------------------------------------------
maca_2_estado_10_derrubado_1:
    btst.b  #$4, $58(a6)                            ; 1E570  082e00040058  colisao
    bne.w   loc_1E624                               ; 1E576  660000ac
    bra.w   loc_1E76C                               ; 1E57A  600001f0

; --------------------------------------------------------------------------------
maca_2_reacao_06:
    move.b  #$ff, $7b(a6)                           ; 1E57E  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 1E584  422e0079  golpe_recebido
    move.b  #$c, $22(a6)                            ; 1E588  1d7c000c0022  estado
    lea.l   $1ef26(pc), a0                          ; 1E58E  41fa0996  script_1EF26
    move.l  a0, $28(a6)                             ; 1E592  2d480028  script
    clr.b   $23(a6)                                 ; 1E596  422e0023  passo_do_script
    move.b  #$d, $24(a6)                            ; 1E59A  1d7c000d0024  duracao_do_passo
    moveq   #$0, d0                                 ; 1E5A0  7000
    move.w  d0, $40(a6)                             ; 1E5A2  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 1E5A6  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 1E5AA  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 1E5AE  3d40004a  alvo_vel_z
    rts                                             ; 1E5B2  4e75

; --------------------------------------------------------------------------------
maca_2_estado_12_arremessado:
    cmpi.b  #$4, $23(a6)                            ; 1E5B4  0c2e00040023  passo_do_script
    beq.b   loc_1E5F4                               ; 1E5BA  6738
    bcs.w   loc_1E76C                               ; 1E5BC  650001ae
    btst.b  #$4, $58(a6)                            ; 1E5C0  082e00040058  colisao
    beq.w   loc_1E76C                               ; 1E5C6  670001a4
    moveq   #$4, d0                                 ; 1E5CA  7004
    jsr     desconta_energia                        ; 1E5CC  4eb90000c726  Desconta D0 da energia +$70.
    bchg.b  #$7, $c(a6)                             ; 1E5D2  086e0007000c  direcao(b7)/costas(b4)
    tst.b   $70(a6)                                 ; 1E5D8  4a2e0070  energia
    bne.w   loc_1E624                               ; 1E5DC  66000046
    moveq   #$1, d1                                 ; 1E5E0  7201
    jsr     sub_195E2                               ; 1E5E2  4eb9000195e2
    moveq   #$53, d0                                ; 1E5E8  7053
    jsr     toca_som                                ; 1E5EA  4eb900003616  Poe o comando D0 na fila $EC40.
    bra.w   loc_1E624                               ; 1E5F0  60000032
loc_1E5F4:
    move.w  #$ffe0, d0                              ; 1E5F4  303cffe0
    move.w  #$fd00, d1                              ; 1E5F8  323cfd00
    btst.b  #$7, $c(a6)                             ; 1E5FC  082e0007000c  direcao(b7)/costas(b4)
    beq.b   loc_1E608                               ; 1E602  6704
    neg.w   d0                                      ; 1E604  4440
    neg.w   d1                                      ; 1E606  4441
loc_1E608:
    add.w   d0, $10(a6)                             ; 1E608  d16e0010  x
    subi.w  #$30, $18(a6)                           ; 1E60C  046e00300018  y
    move.w  #$fe00, $4c(a6)                         ; 1E612  3d7cfe00004c  vel_y
    move.w  d1, $40(a6)                             ; 1E618  3d410040  vel_x
    move.w  d1, $44(a6)                             ; 1E61C  3d410044  alvo_vel_x
    bra.w   loc_1E76C                               ; 1E620  6000014a
loc_1E624:
    move.b  #$1, $eca5.w                            ; 1E624  11fc0001eca5
    tst.b   $70(a6)                                 ; 1E62A  4a2e0070  energia
    beq.w   sub_1E688                               ; 1E62E  67000058
    move.b  #$ff, $7b(a6)                           ; 1E632  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 1E638  422e0079  golpe_recebido
    move.b  #$d, $22(a6)                            ; 1E63C  1d7c000d0022  estado
    lea.l   $1ef86(pc), a0                          ; 1E642  41fa0942  script_1EF86
    move.l  a0, $28(a6)                             ; 1E646  2d480028  script
    clr.b   $23(a6)                                 ; 1E64A  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 1E64E  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 1E654  7000
    move.w  d0, $40(a6)                             ; 1E656  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 1E65A  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 1E65E  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 1E662  3d40004a  alvo_vel_z
    moveq   #$97, d0                                ; 1E666  7097
    jmp     toca_som                                ; 1E668  4ef900003616

; --------------------------------------------------------------------------------
maca_2_estado_13_levantando:
    tst.b   $23(a6)                                 ; 1E66E  4a2e0023  passo_do_script
    bne.w   loc_1E76C                               ; 1E672  660000f8
    cmpi.b  #$2, $24(a6)                            ; 1E676  0c2e00020024  duracao_do_passo
    bne.w   loc_1E76C                               ; 1E67C  660000ee
    clr.b   $7b(a6)                                 ; 1E680  422e007b  vulnerabilidade
    bra.w   loc_1DD56                               ; 1E684  6000f6d0

; --------------------------------------------------------------------------------
sub_1E688:
    move.b  #$ff, $7b(a6)                           ; 1E688  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 1E68E  422e0079  golpe_recebido
    move.b  #$e, $22(a6)                            ; 1E692  1d7c000e0022  estado
    lea.l   $1efce(pc), a0                          ; 1E698  41fa0934  script_1EFCE
    move.l  a0, $28(a6)                             ; 1E69C  2d480028  script
    clr.b   $23(a6)                                 ; 1E6A0  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 1E6A4  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 1E6AA  7000
    move.w  d0, $40(a6)                             ; 1E6AC  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 1E6B0  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 1E6B4  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 1E6B8  3d40004a  alvo_vel_z
    moveq   #$97, d0                                ; 1E6BC  7097
    jmp     toca_som                                ; 1E6BE  4ef900003616

; --------------------------------------------------------------------------------
maca_2_estado_14_morrendo:
    tst.b   $23(a6)                                 ; 1E6C4  4a2e0023  passo_do_script
    beq.w   loc_1E76C                               ; 1E6C8  670000a2
    bsr.b   sub_1E6D0                               ; 1E6CC  6102
    bra.b   maca_2_estado_15_sumindo                ; 1E6CE  6046

; --------------------------------------------------------------------------------
sub_1E6D0:
    move.b  #$ff, $7b(a6)                           ; 1E6D0  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 1E6D6  422e0079  golpe_recebido
    move.b  #$f, $22(a6)                            ; 1E6DA  1d7c000f0022  estado
    lea.l   $1eff2(pc), a0                          ; 1E6E0  41fa0910  script_1EFF2
    move.l  a0, $28(a6)                             ; 1E6E4  2d480028  script
    clr.b   $23(a6)                                 ; 1E6E8  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 1E6EC  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 1E6F2  7000
    move.w  d0, $40(a6)                             ; 1E6F4  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 1E6F8  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 1E6FC  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 1E700  3d40004a  alvo_vel_z
    subq.w  #$1, $ed5a.w                            ; 1E704  5378ed5a  inimigos_vivos
    move.b  $b(a6), $3f(a6)                         ; 1E708  1d6e000b003f  paleta; variante
    move.b  #$1e, $26(a6)                           ; 1E70E  1d7c001e0026  temporizador
    rts                                             ; 1E714  4e75

; --------------------------------------------------------------------------------
maca_2_estado_15_sumindo:
    btst.b  #$3, $0(a6)                             ; 1E716  082e00030000  flags
    beq.b   loc_1E758                               ; 1E71C  673a
    tst.b   $26(a6)                                 ; 1E71E  4a2e0026  temporizador
    beq.w   loc_1E76C                               ; 1E722  67000048
    subq.b  #$1, $26(a6)                            ; 1E726  532e0026  temporizador
    bne.b   loc_1E734                               ; 1E72A  6608
    move.b  #$97, $b(a6)                            ; 1E72C  1d7c0097000b  paleta
    bra.b   loc_1E748                               ; 1E732  6014
loc_1E734:
    move.b  $3f(a6), $b(a6)                         ; 1E734  1d6e003f000b  variante; paleta
    btst.b  #$0, $26(a6)                            ; 1E73A  082e00000026  temporizador
    bne.b   loc_1E748                               ; 1E740  6606
    move.b  #$0, $b(a6)                             ; 1E742  1d7c0000000b  paleta
loc_1E748:
    jsr     libera_paleta                           ; 1E748  4eb90000400e  Libera a linha de paleta do objeto.
    jsr     aloca_paleta                            ; 1E74E  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    bra.w   loc_1E76C                               ; 1E754  60000016
loc_1E758:
    clr.b   $7b(a6)                                 ; 1E758  422e007b  vulnerabilidade
    clr.w   $0(a6)                                  ; 1E75C  426e0000  flags
    jsr     libera_paleta                           ; 1E760  4eb90000400e  Libera a linha de paleta do objeto.
    jmp     oculta_sprite                           ; 1E766  4ef900004400
loc_1E76C:
    jsr     acelera_x                               ; 1E76C  4eb9000045c4  Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z                               ; 1E772  4eb9000045d8  Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade                               ; 1E778  4eb900004626  Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao                         ; 1E77E  4eb90000458e  Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     colisao_cenario                         ; 1E784  4eb90000c42c  Compara com o mapa de alturas.
    jsr     ia_distancias                           ; 1E78A  4eb90000ca6e  Distancia ao quadrado ate cada jogador e escolha do alvo.
    jsr     ia_montaria_livre                       ; 1E790  4eb90000c924  Procura montaria sem dono mais proxima que o jogador.
    jsr     script_com_caixa_salvando               ; 1E796  4eb90000bd54  Salva a posicao base e cai em $BD66.
    jsr     toca_som_do_golpe                       ; 1E79C  4eb90000a938  Toca +$3E no segundo passo do script.
    cmpi.b  #$17, $22(a6)                           ; 1E7A2  0c2e00170022  estado
    beq.b   loc_1E7CC                               ; 1E7A8  6722
    jsr     sub_0ADB2                               ; 1E7AA  4eb90000adb2
    tst.b   d0                                      ; 1E7B0  4a00
    beq.b   loc_1E7DA                               ; 1E7B2  6726
    cmpi.b  #$10, $22(a6)                           ; 1E7B4  0c2e00100022  estado
    bne.b   loc_1E7CC                               ; 1E7BA  6610
    move.b  #$11, $22(a6)                           ; 1E7BC  1d7c00110022  estado
    lea.l   $1ebe2(pc), a0                          ; 1E7C2  41fa041e  script_1EBE2
    move.l  a0, $28(a6)                             ; 1E7C6  2d480028  script
    bra.b   loc_1E7DA                               ; 1E7CA  600e
loc_1E7CC:
    cmpi.b  #$3, $22(a6)                            ; 1E7CC  0c2e00030022  estado
    bne.b   loc_1E7DA                               ; 1E7D2  6606
    move.b  #$1, $25(a6)                            ; 1E7D4  1d7c00010025
loc_1E7DA:
    jmp     desenha_base_centro                     ; 1E7DA  4ef9000041fa

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_1E7E0:
    cmpi.b  #$e, $22(a6)                            ; 1E7E0  0c2e000e0022  estado
    bne.b   loc_1E7F6                               ; 1E7E6  660e
    btst.b  #$0, $24(a6)                            ; 1E7E8  082e00000024  duracao_do_passo
    beq.b   loc_1E7F6                               ; 1E7EE  6706
    jmp     oculta_sprite                           ; 1E7F0  4ef900004400
loc_1E7F6:
    jmp     desenha_base_centro                     ; 1E7F6  4ef9000041fa
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 1E7FC
    dc.w    $4E71,$4E71,$4E71,$4E71,$5100,$3100,$4100,$2100; 1E80C
    dc.w    $0400,$3900,$2900,$4900                     ; 1E81C

tabela_de_estados_maca_2:            ; 1E824
    dc.l    maca_2_estado_00_parado                     ; [00] $1DD82
    dc.l    maca_2_estado_01_perseguindo                ; [01] $1DDE4
    dc.l    maca_2_estado_02_investida                  ; [02] $1E178
    dc.l    maca_2_estado_03_salto_da_investida         ; [03] $1E1E2
    dc.l    maca_2_estado_04_salto_de_degrau            ; [04] $1E26A
    dc.l    maca_2_estado_04_salto_de_degrau            ; [05] $1E26A
    dc.l    maca_2_estado_06_atingido_1                 ; [06] $1E4C8
    dc.l    maca_2_estado_06_atingido_1                 ; [07] $1E4C8
    dc.l    maca_2_estado_06_atingido_1                 ; [08] $1E4C8
    dc.l    maca_2_estado_06_atingido_1                 ; [09] $1E4C8
    dc.l    maca_2_estado_10_derrubado_1                ; [10] $1E570
    dc.l    maca_2_estado_10_derrubado_1                ; [11] $1E570
    dc.l    maca_2_estado_12_arremessado                ; [12] $1E5B4
    dc.l    maca_2_estado_13_levantando                 ; [13] $1E66E
    dc.l    maca_2_estado_14_morrendo                   ; [14] $1E6C4
    dc.l    maca_2_estado_15_sumindo                    ; [15] $1E716
    dc.l    maca_2_estado_16_ataque_1                   ; [16] $1E416
    dc.l    maca_2_estado_16_ataque_1                   ; [17] $1E416
    dc.l    maca_2_estado_16_ataque_1                   ; [18] $1E416
    dc.l    maca_2_estado_16_ataque_1                   ; [19] $1E416
    dc.l    maca_2_estado_16_ataque_1                   ; [20] $1E416
    dc.l    maca_2_estado_16_ataque_1                   ; [21] $1E416
    dc.l    maca_2_estado_16_ataque_1                   ; [22] $1E416
    dc.l    maca_2_estado_16_ataque_1                   ; [23] $1E416
    dc.l    maca_2_estado_16_ataque_1                   ; [24] $1E416
    dc.l    maca_2_estado_25_pulo_contra_montado        ; [25] $1E340
    dc.l    maca_2_estado_26_sem_uso                    ; [26] $1E370

tabela_de_reacoes_maca_2:            ; 1E890
    dc.l    maca_2_reacao_00                            ; [00] $1E43A
    dc.l    maca_2_reacao_01                            ; [01] $1E460
    dc.l    maca_2_reacao_02                            ; [02] $1E474
    dc.l    maca_2_reacao_03                            ; [03] $1E482
    dc.l    maca_2_reacao_04                            ; [04] $1E4E2
    dc.l    maca_2_reacao_04                            ; [05] $1E4E2
    dc.l    maca_2_reacao_06                            ; [06] $1E57E
    dc.l    maca_2_reacao_06                            ; [07] $1E57E
    dc.l    maca_2_reacao_06                            ; [08] $1E57E
    dc.l    maca_2_reacao_06                            ; [09] $1E57E
    dc.l    maca_2_reacao_06                            ; [10] $1E57E
tabela_de_alcance_dos_golpes_maca_2:            ; 1E8BC
    dc.l    script_1EB18                                ; [00] $1EB18
    dc.l    script_1EC7C                                ; [01] $1EC7C
    dc.l    script_1ECE6                                ; [02] $1ECE6
    dc.l    script_1ECE6                                ; [03] $1ECE6
    dc.l    script_1ECE6                                ; [04] $1ECE6
    dc.l    script_1ECE6                                ; [05] $1ECE6
    dc.l    script_1ECE6                                ; [06] $1ECE6
tabela_de_golpes_maca_2:            ; 1E8D8
    dc.l    maca_2_golpe_0                              ; [00] $1E3AC
    dc.l    maca_2_golpe_1                              ; [01] $1E3C0
    dc.l    maca_2_golpe_2                              ; [02] $1E3CC
    dc.l    maca_2_golpe_2                              ; [03] $1E3CC
    dc.l    maca_2_golpe_2                              ; [04] $1E3CC
    dc.l    maca_2_golpe_2                              ; [05] $1E3CC
    dc.l    maca_2_golpe_2                              ; [06] $1E3CC
    dc.w    $0000,$00FF,$0000,$0000                     ; 1E8F4

script_1E8FC:                    ; 1E8FC  script de 12 bytes por passo, 2 passos
    dc.w    2
    ; dur  16  flags 1  dx    2  dy    2  quadro  985   caixa [-15, 3, -58, -4]
    ; dur  32  flags 1  dx    4  dy    2  quadro  986   caixa [-19, -1, -58, -4]
    dc.b    $10,$01,$00,$02,$00,$02,$F1,$03,$C6,$FC,$03,$D9
    dc.b    $20,$01,$00,$04,$00,$02,$ED,$FF,$C6,$FC,$03,$DA
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1E916

script_1E920:                    ; 1E920  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   7  flags 1  dx    7  dy   11  quadro  960   caixa [-25, -7, -76, -22]
    ; dur   7  flags 1  dx    7  dy   11  quadro  961   caixa [-25, -7, -76, -22]
    ; dur   7  flags 1  dx    7  dy   11  quadro  962   caixa [-25, -7, -76, -22]
    ; dur   7  flags 1  dx    7  dy   11  quadro  963   caixa [-25, -7, -76, -22]
    ; dur   7  flags 1  dx    7  dy   11  quadro  964   caixa [-25, -7, -76, -22]
    ; dur   7  flags 1  dx    7  dy   11  quadro  965   caixa [-25, -7, -76, -22]
    dc.b    $07,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C0
    dc.b    $07,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C1
    dc.b    $07,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C2
    dc.b    $07,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C3
    dc.b    $07,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C4
    dc.b    $07,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C5
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1E96A

script_1E974:                    ; 1E974  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   7  flags 1  dx    7  dy   11  quadro  965   caixa [-25, -7, -76, -22]
    ; dur   7  flags 1  dx    7  dy   11  quadro  964   caixa [-25, -7, -76, -22]
    ; dur   7  flags 1  dx    7  dy   11  quadro  963   caixa [-25, -7, -76, -22]
    ; dur   7  flags 1  dx    7  dy   11  quadro  962   caixa [-25, -7, -76, -22]
    ; dur   7  flags 1  dx    7  dy   11  quadro  961   caixa [-25, -7, -76, -22]
    ; dur   7  flags 1  dx    7  dy   11  quadro  960   caixa [-25, -7, -76, -22]
    dc.b    $07,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C5
    dc.b    $07,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C4
    dc.b    $07,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C3
    dc.b    $07,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C2
    dc.b    $07,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C1
    dc.b    $07,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C0
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1E9BE

script_1E9C8:                    ; 1E9C8  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   7  flags 1  dx    2  dy    9  quadro  966   caixa [-15, 3, -72, -18]
    ; dur   7  flags 1  dx    2  dy    9  quadro  967   caixa [-15, 3, -72, -18]
    ; dur   7  flags 1  dx    2  dy    9  quadro  968   caixa [-15, 3, -72, -18]
    ; dur   7  flags 1  dx    2  dy    9  quadro  969   caixa [-15, 3, -72, -18]
    ; dur   7  flags 1  dx    2  dy    9  quadro  970   caixa [-15, 3, -72, -18]
    ; dur   7  flags 1  dx    2  dy    9  quadro  971   caixa [-15, 3, -72, -18]
    dc.b    $07,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$C6
    dc.b    $07,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$C7
    dc.b    $07,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$C8
    dc.b    $07,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$C9
    dc.b    $07,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$CA
    dc.b    $07,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$CB
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1EA12

script_1EA1C:                    ; 1EA1C  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   7  flags 1  dx    2  dy    9  quadro  971   caixa [-15, 3, -72, -18]
    ; dur   7  flags 1  dx    2  dy    9  quadro  970   caixa [-15, 3, -72, -18]
    ; dur   7  flags 1  dx    2  dy    9  quadro  969   caixa [-15, 3, -72, -18]
    ; dur   7  flags 1  dx    2  dy    9  quadro  968   caixa [-15, 3, -72, -18]
    ; dur   7  flags 1  dx    2  dy    9  quadro  967   caixa [-15, 3, -72, -18]
    ; dur   7  flags 1  dx    2  dy    9  quadro  966   caixa [-15, 3, -72, -18]
    dc.b    $07,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$CB
    dc.b    $07,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$CA
    dc.b    $07,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$C9
    dc.b    $07,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$C8
    dc.b    $07,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$C7
    dc.b    $07,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$C6
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1EA66

script_1EA70:                    ; 1EA70  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   6  flags 1  dx    2  dy    0  quadro  978   caixa [-15, 3, -54, 0]
    ; dur   6  flags 1  dx    2  dy    0  quadro  979   caixa [-15, 3, -54, 0]
    ; dur   6  flags 1  dx    2  dy    0  quadro  980   caixa [-15, 3, -54, 0]
    ; dur   6  flags 1  dx    2  dy    0  quadro  981   caixa [-15, 3, -54, 0]
    ; dur   6  flags 1  dx    2  dy    0  quadro  982   caixa [-15, 3, -54, 0]
    ; dur   6  flags 1  dx    2  dy    0  quadro  983   caixa [-15, 3, -54, 0]
    dc.b    $06,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D2
    dc.b    $06,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D3
    dc.b    $06,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D4
    dc.b    $06,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D5
    dc.b    $06,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D6
    dc.b    $06,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D7
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1EABA

script_1EAC4:                    ; 1EAC4  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   4  flags 1  dx    2  dy    0  quadro  978   caixa [-15, 3, -54, 0]
    ; dur   4  flags 1  dx    2  dy    0  quadro  979   caixa [-15, 3, -54, 0]
    ; dur   4  flags 1  dx    2  dy    0  quadro  980   caixa [-15, 3, -54, 0]
    ; dur   4  flags 1  dx    2  dy    0  quadro  981   caixa [-15, 3, -54, 0]
    ; dur   4  flags 1  dx    2  dy    0  quadro  982   caixa [-15, 3, -54, 0]
    ; dur   4  flags 1  dx    2  dy    0  quadro  983   caixa [-15, 3, -54, 0]
    dc.b    $04,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D2
    dc.b    $04,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D3
    dc.b    $04,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D4
    dc.b    $04,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D5
    dc.b    $04,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D6
    dc.b    $04,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D7
    dc.w    $FFFF,$0102,$0005,$FA1C,$CCF0               ; 1EB0E

script_1EB18:                    ; 1EB18  script de 12 bytes por passo, 12 passos
    dc.w    12
    ; dur  10  flags 1  dx   -9  dy    2  quadro 1009   caixa [7, 25, -58, -4]
    ; dur   2  flags 1  dx    2  dy    2  quadro  985   caixa [-15, 3, -58, -4]
    ; dur   2  flags 1  dx   -8  dy    2  quadro 1009   caixa [5, 23, -58, -4]
    ; dur  12  flags 1  dx   -8  dy    2  quadro 1009   caixa [5, 23, -58, -4]
    ; dur   4  flags 1  dx    3  dy    2  quadro 1010   caixa [-17, 1, -58, -4]
    ; dur   1  flags 1  dx    8  dy    2  quadro 1011   caixa [-27, -9, -58, -4]
    ; dur   3  flags 1  dx    8  dy    2  quadro 1011   caixa [-27, -9, -58, -4]
    ; dur   3  flags 1  dx   -6  dy    2  quadro 1012   caixa [1, 19, -58, -4]
    ; dur   3  flags 1  dx   -6  dy    2  quadro 1012   caixa [1, 19, -58, -4]
    ; dur   3  flags 1  dx    8  dy    2  quadro 1011   caixa [-27, -9, -58, -4]
    ; dur   4  flags 1  dx    3  dy    2  quadro 1010   caixa [-17, 1, -58, -4]
    ; dur   4  flags 1  dx   -9  dy    2  quadro 1009   caixa [7, 25, -58, -4]
    dc.b    $0A,$01,$FF,$F7,$00,$02,$07,$19,$C6,$FC,$03,$F1
    dc.b    $02,$01,$00,$02,$00,$02,$F1,$03,$C6,$FC,$03,$D9
    dc.b    $02,$01,$FF,$F8,$00,$02,$05,$17,$C6,$FC,$03,$F1
    dc.b    $0C,$01,$FF,$F8,$00,$02,$05,$17,$C6,$FC,$03,$F1
    dc.b    $04,$01,$00,$03,$00,$02,$EF,$01,$C6,$FC,$03,$F2
    dc.b    $01,$01,$00,$08,$00,$02,$E5,$F7,$C6,$FC,$03,$F3
    dc.b    $03,$01,$00,$08,$00,$02,$E5,$F7,$C6,$FC,$03,$F3
    dc.b    $03,$01,$FF,$FA,$00,$02,$01,$13,$C6,$FC,$03,$F4
    dc.b    $03,$01,$FF,$FA,$00,$02,$01,$13,$C6,$FC,$03,$F4
    dc.b    $03,$01,$00,$08,$00,$02,$E5,$F7,$C6,$FC,$03,$F3
    dc.b    $04,$01,$00,$03,$00,$02,$EF,$01,$C6,$FC,$03,$F2
    dc.b    $04,$01,$FF,$F7,$00,$02,$07,$19,$C6,$FC,$03,$F1
    dc.w    $8000,$0000,$83FF,$14EF,$8400,$F2D3,$8000,$0000; 1EBAA
    dc.w    $8401,$04C7,$8402,$13E6,$8402,$13E6,$8404,$01F0; 1EBBA
    dc.w    $8404,$01F0,$8000,$0000,$8000,$0000,$8000,$0000; 1EBCA
    dc.w    $0102,$0005,$FA1C,$CCF0                     ; 1EBDA

script_1EBE2:                    ; 1EBE2  script de 12 bytes por passo, 9 passos
    dc.w    9
    ; dur  30  flags 1  dx   -8  dy    2  quadro 1013   caixa [5, 23, -58, -4]
    ; dur   2  flags 1  dx    2  dy    2  quadro  985   caixa [-15, 3, -58, -4]
    ; dur   2  flags 1  dx   -8  dy    2  quadro 1009   caixa [5, 23, -58, -4]
    ; dur  12  flags 1  dx   -8  dy    2  quadro 1009   caixa [5, 23, -58, -4]
    ; dur   4  flags 1  dx    3  dy    2  quadro 1010   caixa [-17, 1, -58, -4]
    ; dur   1  flags 1  dx    8  dy    2  quadro 1011   caixa [-27, -9, -58, -4]
    ; dur   3  flags 1  dx    8  dy    2  quadro 1011   caixa [-27, -9, -58, -4]
    ; dur   4  flags 1  dx   -6  dy    2  quadro 1012   caixa [1, 19, -58, -4]
    ; dur   4  flags 1  dx   -8  dy    2  quadro 1013   caixa [5, 23, -58, -4]
    dc.b    $1E,$01,$FF,$F8,$00,$02,$05,$17,$C6,$FC,$03,$F5
    dc.b    $02,$01,$00,$02,$00,$02,$F1,$03,$C6,$FC,$03,$D9
    dc.b    $02,$01,$FF,$F8,$00,$02,$05,$17,$C6,$FC,$03,$F1
    dc.b    $0C,$01,$FF,$F8,$00,$02,$05,$17,$C6,$FC,$03,$F1
    dc.b    $04,$01,$00,$03,$00,$02,$EF,$01,$C6,$FC,$03,$F2
    dc.b    $01,$01,$00,$08,$00,$02,$E5,$F7,$C6,$FC,$03,$F3
    dc.b    $03,$01,$00,$08,$00,$02,$E5,$F7,$C6,$FC,$03,$F3
    dc.b    $04,$01,$FF,$FA,$00,$02,$01,$13,$C6,$FC,$03,$F4
    dc.b    $04,$01,$FF,$F8,$00,$02,$05,$17,$C6,$FC,$03,$F5
    dc.w    $8000,$0000,$83FF,$14EF,$8400,$F2D3,$8000,$0000; 1EC50
    dc.w    $8401,$04C7,$8402,$13E6,$8402,$13E6,$8404,$01F0; 1EC60
    dc.w    $8405,$F4ED,$0202,$0003,$FA1C,$CFEF         ; 1EC70

script_1EC7C:                    ; 1EC7C  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur  30  flags 1  dx    2  dy    2  quadro  985   caixa [-15, 3, -58, -4]
    ; dur   8  flags 1  dx   -6  dy    2  quadro 1014   caixa [1, 19, -58, -4]
    ; dur   4  flags 1  dx   -1  dy    2  quadro 1015   caixa [-9, 9, -58, -4]
    ; dur   1  flags 1  dx   10  dy    2  quadro 1016   caixa [-31, -13, -58, -4]
    ; dur   3  flags 1  dx   10  dy    2  quadro 1016   caixa [-31, -13, -58, -4]
    ; dur   4  flags 1  dx    2  dy    2  quadro  985   caixa [-15, 3, -58, -4]
    dc.b    $1E,$01,$00,$02,$00,$02,$F1,$03,$C6,$FC,$03,$D9
    dc.b    $08,$01,$FF,$FA,$00,$02,$01,$13,$C6,$FC,$03,$F6
    dc.b    $04,$01,$FF,$FF,$00,$02,$F7,$09,$C6,$FC,$03,$F7
    dc.b    $01,$01,$00,$0A,$00,$02,$E1,$F3,$C6,$FC,$03,$F8
    dc.b    $03,$01,$00,$0A,$00,$02,$E1,$F3,$C6,$FC,$03,$F8
    dc.b    $04,$01,$00,$02,$00,$02,$F1,$03,$C6,$FC,$03,$D9
    dc.w    $8000,$0000,$8406,$F0D4,$8407,$05D4,$8408,$0EE7; 1ECC6
    dc.w    $8408,$0EE7,$8000,$0000,$0504,$0004,$FA1C,$D1E2; 1ECD6

script_1ECE6:                    ; 1ECE6  script de 12 bytes por passo, 9 passos
    dc.w    9
    ; dur   4  flags 1  dx    2  dy    2  quadro  985   caixa [-15, 3, -58, -4]
    ; dur   2  flags 1  dx    2  dy    2  quadro  985   caixa [-15, 3, -58, -4]
    ; dur   4  flags 1  dx    0  dy    2  quadro 1017   caixa [-11, 7, -58, -4]
    ; dur   3  flags 1  dx  -10  dy    2  quadro 1018   caixa [9, 27, -58, -4]
    ; dur   1  flags 1  dx   10  dy    2  quadro 1019   caixa [-31, -13, -58, -4]
    ; dur   3  flags 1  dx   10  dy    2  quadro 1019   caixa [-31, -13, -58, -4]
    ; dur   4  flags 1  dx   -4  dy    2  quadro 1020   caixa [-3, 15, -58, -4]
    ; dur   4  flags 1  dx   -6  dy    2  quadro 1021   caixa [1, 19, -58, -4]
    ; dur   5  flags 1  dx   -4  dy    2  quadro 1022   caixa [-3, 15, -58, -4]
    dc.b    $04,$01,$00,$02,$00,$02,$F1,$03,$C6,$FC,$03,$D9
    dc.b    $02,$01,$00,$02,$00,$02,$F1,$03,$C6,$FC,$03,$D9
    dc.b    $04,$01,$00,$00,$00,$02,$F5,$07,$C6,$FC,$03,$F9
    dc.b    $03,$01,$FF,$F6,$00,$02,$09,$1B,$C6,$FC,$03,$FA
    dc.b    $01,$01,$00,$0A,$00,$02,$E1,$F3,$C6,$FC,$03,$FB
    dc.b    $03,$01,$00,$0A,$00,$02,$E1,$F3,$C6,$FC,$03,$FB
    dc.b    $04,$01,$FF,$FC,$00,$02,$FD,$0F,$C6,$FC,$03,$FC
    dc.b    $04,$01,$FF,$FA,$00,$02,$01,$13,$C6,$FC,$03,$FD
    dc.b    $05,$01,$FF,$FC,$00,$02,$FD,$0F,$C6,$FC,$03,$FE
    dc.w    $8000,$0000,$8000,$0000,$8000,$0000,$8409,$F2E0; 1ED54
    dc.w    $840A,$0DDA,$840A,$0DDA,$840B,$16E5,$840C,$FEDF; 1ED64
    dc.w    $840D,$EFD7,$0504,$0000,$0015,$E4F2         ; 1ED74

script_1ED80:                    ; 1ED80  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur   8  flags 1  dx    0  dy    0  quadro  984   caixa [-11, 7, -54, 0]
    dc.b    $08,$01,$00,$00,$00,$00,$F5,$07,$CA,$00,$03,$D8
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1ED8E

script_1ED98:                    ; 1ED98  script de 12 bytes por passo, 5 passos
    dc.w    5
    ; dur   8  flags 1  dx    6  dy    2  quadro  989   caixa [-17, 1, -56, -2]
    ; dur   4  flags 1  dx    6  dy    2  quadro  990   caixa [-17, 1, -56, -2]
    ; dur  60  flags 1  dx   -3  dy    2  quadro  991   caixa [-8, 10, -56, -2]
    ; dur  60  flags 1  dx    9  dy    0  quadro  992   caixa [-20, -2, -54, 0]
    ; dur   8  flags 1  dx    6  dy    2  quadro  989   caixa [-17, 1, -56, -2]
    dc.b    $08,$01,$00,$06,$00,$02,$EF,$01,$C8,$FE,$03,$DD
    dc.b    $04,$01,$00,$06,$00,$02,$EF,$01,$C8,$FE,$03,$DE
    dc.b    $3C,$01,$FF,$FD,$00,$02,$F8,$0A,$C8,$FE,$03,$DF
    dc.b    $3C,$01,$00,$09,$00,$00,$EC,$FE,$CA,$00,$03,$E0
    dc.b    $08,$01,$00,$06,$00,$02,$EF,$01,$C8,$FE,$03,$DD
    dc.w    $FFFF,$0504,$0004,$001C,$BD00               ; 1EDD6

script_1EDE0:                    ; 1EDE0  script de 12 bytes por passo, 7 passos
    dc.w    7
    ; dur   8  flags 1  dx    6  dy    2  quadro  989   caixa [-17, 1, -56, -2]
    ; dur   4  flags 1  dx    6  dy    2  quadro  990   caixa [-17, 1, -56, -2]
    ; dur  16  flags 1  dx   -3  dy    2  quadro  991   caixa [-8, 10, -56, -2]
    ; dur   4  flags 1  dx    9  dy    0  quadro  992   caixa [-20, -2, -54, 0]
    ; dur   4  flags 1  dx    8  dy    0  quadro  993   caixa [-19, -1, -54, 0]
    ; dur 255  flags 1  dx    8  dy    0  quadro  993   caixa [-19, -1, -54, 0]
    ; dur 255  flags 1  dx    8  dy    0  quadro  993   caixa [-19, -1, -54, 0]
    dc.b    $08,$01,$00,$06,$00,$02,$EF,$01,$C8,$FE,$03,$DD
    dc.b    $04,$01,$00,$06,$00,$02,$EF,$01,$C8,$FE,$03,$DE
    dc.b    $10,$01,$FF,$FD,$00,$02,$F8,$0A,$C8,$FE,$03,$DF
    dc.b    $04,$01,$00,$09,$00,$00,$EC,$FE,$CA,$00,$03,$E0
    dc.b    $04,$01,$00,$08,$00,$00,$ED,$FF,$CA,$00,$03,$E1
    dc.b    $FF,$01,$00,$08,$00,$00,$ED,$FF,$CA,$00,$03,$E1
    dc.b    $FF,$01,$00,$08,$00,$00,$ED,$FF,$CA,$00,$03,$E1
    dc.w    $8000,$0000,$8000,$0000,$8000,$0000,$841E,$FFC4; 1EE36
    dc.w    $841F,$16F8,$8000,$0000,$8000,$0000,$0000,$00FF; 1EE46
    dc.w    $0000,$0000                                 ; 1EE56

script_1EE5A:                    ; 1EE5A  script de 12 bytes por passo, 3 passos
    dc.w    3
    ; dur  60  flags 1  dx    6  dy    2  quadro  996   caixa [-17, 1, -56, -2]
    ; dur   6  flags 1  dx   -8  dy    2  quadro  997   caixa [-3, 15, -56, -2]
    ; dur  16  flags 1  dx   -8  dy    2  quadro  997   caixa [-3, 15, -56, -2]
    dc.b    $3C,$01,$00,$06,$00,$02,$EF,$01,$C8,$FE,$03,$E4
    dc.b    $06,$01,$FF,$F8,$00,$02,$FD,$0F,$C8,$FE,$03,$E5
    dc.b    $10,$01,$FF,$F8,$00,$02,$FD,$0F,$C8,$FE,$03,$E5
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1EE80

script_1EE8A:                    ; 1EE8A  script de 12 bytes por passo, 3 passos
    dc.w    3
    ; dur  60  flags 1  dx    0  dy    0  quadro  994   caixa [-10, 10, -40, 0]
    ; dur  16  flags 1  dx   -8  dy    2  quadro  997   caixa [-3, 15, -56, -2]
    ; dur   6  flags 1  dx   -8  dy    2  quadro  996   caixa [-3, 15, -56, -2]
    dc.b    $3C,$01,$00,$00,$00,$00,$F6,$0A,$D8,$00,$03,$E2
    dc.b    $10,$01,$FF,$F8,$00,$02,$FD,$0F,$C8,$FE,$03,$E5
    dc.b    $06,$01,$FF,$F8,$00,$02,$FD,$0F,$C8,$FE,$03,$E4
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1EEB0

script_1EEBA:                    ; 1EEBA  script de 12 bytes por passo, 2 passos
    dc.w    2
    ; dur  60  flags 1  dx    0  dy    0  quadro  994   caixa [-10, 10, -40, 0]
    ; dur  16  flags 1  dx    0  dy    0  quadro  995   caixa [-10, 10, -40, 0]
    dc.b    $3C,$01,$00,$00,$00,$00,$F6,$0A,$D8,$00,$03,$E2
    dc.b    $10,$01,$00,$00,$00,$00,$F6,$0A,$D8,$00,$03,$E3
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1EED4

script_1EEDE:                    ; 1EEDE  script de 12 bytes por passo, 5 passos
    dc.w    5
    ; dur  12  flags 1  dx   -1  dy    8  quadro 1000   caixa [1, 1, -8, -8]
    ; dur   8  flags 1  dx   -8  dy    2  quadro  997   caixa [8, 8, -2, -2]
    ; dur  16  flags 1  dx   -3  dy    0  quadro  998   caixa [3, 3, 0, 0]
    ; dur 255  flags 1  dx    2  dy   19  quadro  999   caixa [-2, -2, -19, -19]
    ; dur 255  flags 1  dx    2  dy   19  quadro  999   caixa [-2, -2, -19, -19]
    dc.b    $0C,$01,$FF,$FF,$00,$08,$01,$01,$F8,$F8,$03,$E8
    dc.b    $08,$01,$FF,$F8,$00,$02,$08,$08,$FE,$FE,$03,$E5
    dc.b    $10,$01,$FF,$FD,$00,$00,$03,$03,$00,$00,$03,$E6
    dc.b    $FF,$01,$00,$02,$00,$13,$FE,$FE,$ED,$ED,$03,$E7
    dc.b    $FF,$01,$00,$02,$00,$13,$FE,$FE,$ED,$ED,$03,$E7
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1EF1C

script_1EF26:                    ; 1EF26  script de 12 bytes por passo, 7 passos
    dc.w    7
    ; dur  12  flags 1  dx  -28  dy    0  quadro  994   caixa [18, 38, -40, 0]
    ; dur  12  flags 0  dx    1  dy  -18  quadro 1001   caixa [-1, -1, 18, 18]
    ; dur  24  flags 0  dx    7  dy  -18  quadro 1002   caixa [-7, -7, 18, 18]
    ; dur   8  flags 0  dx  -13  dy  -37  quadro 1003   caixa [13, 13, 37, 37]
    ; dur   1  flags 0  dx  -24  dy  -52  quadro 1004   caixa [24, 24, 52, 52]
    ; dur 255  flags 0  dx    0  dy    0  quadro 1004   caixa [0, 0, 0, 0]
    ; dur 255  flags 0  dx    0  dy    0  quadro 1004   caixa [0, 0, 0, 0]
    dc.b    $0C,$01,$FF,$E4,$00,$00,$12,$26,$D8,$00,$03,$E2
    dc.b    $0C,$00,$00,$01,$FF,$EE,$FF,$FF,$12,$12,$03,$E9
    dc.b    $18,$00,$00,$07,$FF,$EE,$F9,$F9,$12,$12,$03,$EA
    dc.b    $08,$00,$FF,$F3,$FF,$DB,$0D,$0D,$25,$25,$03,$EB
    dc.b    $01,$00,$FF,$E8,$FF,$CC,$18,$18,$34,$34,$03,$EC
    dc.b    $FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$03,$EC
    dc.b    $FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$03,$EC
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1EF7C

script_1EF86:                    ; 1EF86  script de 12 bytes por passo, 5 passos
    dc.w    5
    ; dur   8  flags 1  dx    0  dy    0  quadro  994   caixa [-10, 10, -40, 0]
    ; dur  60  flags 1  dx   -1  dy    8  quadro 1000   caixa [1, 1, -8, -8]
    ; dur   8  flags 1  dx   -4  dy    4  quadro 1005   caixa [4, 4, -4, -4]
    ; dur   8  flags 1  dx   -3  dy    4  quadro 1006   caixa [3, 3, -4, -4]
    ; dur   8  flags 1  dx  -10  dy    4  quadro 1007   caixa [10, 10, -4, -4]
    dc.b    $08,$01,$00,$00,$00,$00,$F6,$0A,$D8,$00,$03,$E2
    dc.b    $3C,$01,$FF,$FF,$00,$08,$01,$01,$F8,$F8,$03,$E8
    dc.b    $08,$01,$FF,$FC,$00,$04,$04,$04,$FC,$FC,$03,$ED
    dc.b    $08,$01,$FF,$FD,$00,$04,$03,$03,$FC,$FC,$03,$EE
    dc.b    $08,$01,$FF,$F6,$00,$04,$0A,$0A,$FC,$FC,$03,$EF
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1EFC4

script_1EFCE:                    ; 1EFCE  script de 12 bytes por passo, 2 passos
    dc.w    2
    ; dur   1  flags 1  dx   -1  dy    8  quadro 1000   caixa [1, 1, -8, -8]
    ; dur   1  flags 1  dx   -1  dy    8  quadro 1000   caixa [1, 1, -8, -8]
    dc.b    $01,$01,$FF,$FF,$00,$08,$01,$01,$F8,$F8,$03,$E8
    dc.b    $01,$01,$FF,$FF,$00,$08,$01,$01,$F8,$F8,$03,$E8
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1EFE8

script_1EFF2:                    ; 1EFF2  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur  60  flags 1  dx   -1  dy    8  quadro 1000   caixa [1, 1, -8, -8]
    dc.b    $3C,$01,$FF,$FF,$00,$08,$01,$01,$F8,$F8,$03,$E8
    dc.w    $FFFF,$4E71,$4E71                           ; 1F000

; --------------------------------------------------------------------------------
sub_1F006:
    bsr.b   sub_1F02C                               ; 1F006  6124
    move.b  #$5, $79(a6)                            ; 1F008  1d7c00050079  golpe_recebido
    moveq   #$7e, d0                                ; 1F00E  707e
    jmp     cria_arma                               ; 1F010  4ef90000aeb0

; --------------------------------------------------------------------------------
cria_objeto_1F016:
    move.b  #$10, $70(a6)                           ; 1F016  1d7c00100070  energia
    bsr.b   sub_1F02C                               ; 1F01C  610e
    jsr     sub_0C174                               ; 1F01E  4eb90000c174
    moveq   #$7e, d0                                ; 1F024  707e
    jmp     cria_arma                               ; 1F026  4ef90000aeb0

; --------------------------------------------------------------------------------
sub_1F02C:
    move.b  #$7b, $b(a6)                            ; 1F02C  1d7c007b000b  paleta
    move.b  #$23, $3f(a6)                           ; 1F032  1d7c0023003f  variante
    lea.l   $1f06c(pc), a0                          ; 1F038  41fa0032  soldado_de_maca_3
    move.l  a0, $2(a6)                              ; 1F03C  2d480002  manipulador
    lea.l   $1fcf0(pc), a0                          ; 1F040  41fa0cae  script_1FCF0
    move.l  a0, $28(a6)                             ; 1F044  2d480028  script
    move.w  #$f808, $52(a6)                         ; 1F048  3d7cf8080052
    move.b  #$1, $24(a6)                            ; 1F04E  1d7c00010024  duracao_do_passo
    move.b  #$ff, $71(a6)                           ; 1F054  1d7c00ff0071
    move.b  #$13, $73(a6)                           ; 1F05A  1d7c00130073  golpes_que_da
    move.b  #$7f, $72(a6)                           ; 1F060  1d7c007f0072  golpes_que_recebe
    jmp     aloca_paleta                            ; 1F066  4ef900003f6e

; --------------------------------------------------------------------------------
; Manipulador de objeto.
soldado_de_maca_3:
    tst.b   $eccc.w                                 ; 1F06C  4a38eccc
    beq.b   loc_1F088                               ; 1F070  6716
    cmpi.b  #$e, $22(a6)                            ; 1F072  0c2e000e0022  estado
    beq.b   loc_1F088                               ; 1F078  670e
    cmpi.b  #$f, $22(a6)                            ; 1F07A  0c2e000f0022  estado
    beq.b   loc_1F088                               ; 1F080  6706
    jmp     sub_0A83A                               ; 1F082  4ef90000a83a
loc_1F088:
    tst.b   $ec9f.w                                 ; 1F088  4a38ec9f  magia_em_curso
    beq.b   loc_1F0AA                               ; 1F08C  671c
    cmpi.b  #$e, $22(a6)                            ; 1F08E  0c2e000e0022  estado
    beq.b   loc_1F0A4                               ; 1F094  670e
    cmpi.b  #$f, $22(a6)                            ; 1F096  0c2e000f0022  estado
    beq.b   loc_1F0A4                               ; 1F09C  6706
    jmp     sub_0A8A0                               ; 1F09E  4ef90000a8a0
loc_1F0A4:
    jmp     desenha_base_centro                     ; 1F0A4  4ef9000041fa
loc_1F0AA:
    tst.b   $64(a6)                                 ; 1F0AA  4a2e0064  espera
    beq.b   loc_1F0CC                               ; 1F0AE  671c
    subq.b  #$1, $64(a6)                            ; 1F0B0  532e0064  espera
    move.b  $58(a6), d0                             ; 1F0B4  102e0058  colisao
    andi.b  #$c0, d0                                ; 1F0B8  020000c0
    bne.b   loc_1F0CC                               ; 1F0BC  660e
    cmpi.b  #$8, $64(a6)                            ; 1F0BE  0c2e00080064  espera
    bcs.b   loc_1F0CC                               ; 1F0C4  6506
    move.b  #$7, $64(a6)                            ; 1F0C6  1d7c00070064  espera
loc_1F0CC:
    jsr     restaura_posicao                        ; 1F0CC  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    jsr     ia_sorteia_temperamento                 ; 1F0D2  4eb900018c76  A cada 128 quadros troca +$3D.
    bclr.b  #$7, $d(a6)                             ; 1F0D8  08ae0007000d
    tst.b   $79(a6)                                 ; 1F0DE  4a2e0079  golpe_recebido
    beq.b   loc_1F0FA                               ; 1F0E2  6716
    lea.l   $1fc84(pc), a0                          ; 1F0E4  41fa0b9e  tabela_de_reacoes_maca_3
    moveq   #$0, d0                                 ; 1F0E8  7000
    move.b  $79(a6), d0                             ; 1F0EA  102e0079  golpe_recebido
    subq.w  #$1, d0                                 ; 1F0EE  5340
    add.w   d0, d0                                  ; 1F0F0  d040
    add.w   d0, d0                                  ; 1F0F2  d040
    movea.l (a0, d0.w), a0                          ; 1F0F4  20700000
    jsr     (a0)                                    ; 1F0F8  4e90
loc_1F0FA:
    btst.b  #$3, $0(a6)                             ; 1F0FA  082e00030000  flags
    bne.b   loc_1F12E                               ; 1F100  662c
    cmpi.b  #$e, $22(a6)                            ; 1F102  0c2e000e0022  estado
    beq.b   loc_1F12E                               ; 1F108  6724
    cmpi.b  #$f, $22(a6)                            ; 1F10A  0c2e000f0022  estado
    beq.b   loc_1F12E                               ; 1F110  671c
    cmpi.w  #$1500, $54(a6)                         ; 1F112  0c6e15000054  altura_do_chao
    bcs.b   loc_1F12E                               ; 1F118  6514
    cmpi.w  #$1400, $18(a6)                         ; 1F11A  0c6e14000018  y
    bcs.b   loc_1F12E                               ; 1F120  650c
    moveq   #$2, d1                                 ; 1F122  7202
    jsr     ia_perde_registro                       ; 1F124  4eb9000195b2  Libera o registro e conta a derrota.
    bsr.w   sub_1FA7C                               ; 1F12A  61000950
loc_1F12E:
    moveq   #$0, d6                                 ; 1F12E  7c00
    moveq   #$0, d7                                 ; 1F130  7e00
    movea.w $38(a6), a4                             ; 1F132  386e0038  registro_de_ia
    lea.l   $1fc18(pc), a0                          ; 1F136  41fa0ae0  tabela_de_estados_maca_3
    moveq   #$0, d0                                 ; 1F13A  7000
    move.b  $22(a6), d0                             ; 1F13C  102e0022  estado
    add.w   d0, d0                                  ; 1F140  d040
    add.w   d0, d0                                  ; 1F142  d040
    movea.l (a0, d0.w), a0                          ; 1F144  20700000
    jmp     (a0)                                    ; 1F148  4ed0
loc_1F14A:
    move.b  #$0, $22(a6)                            ; 1F14A  1d7c00000022  estado
    lea.l   $1fcf0(pc), a0                          ; 1F150  41fa0b9e  script_1FCF0
    move.l  a0, $28(a6)                             ; 1F154  2d480028  script
    andi.b  #$1, $23(a6)                            ; 1F158  022e00010023  passo_do_script
    move.b  #$1, $24(a6)                            ; 1F15E  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 1F164  7000
    move.w  d0, $40(a6)                             ; 1F166  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 1F16A  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 1F16E  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 1F172  3d40004a  alvo_vel_z

; --------------------------------------------------------------------------------
maca_3_estado_00_parado:
    tst.w   $74(a6)                                 ; 1F176  4a6e0074  parametro_de_aparicao
    beq.b   loc_1F1A2                               ; 1F17A  6726
    cmpi.w  #$1000, $74(a6)                         ; 1F17C  0c6e10000074  parametro_de_aparicao
    bcs.b   loc_1F196                               ; 1F182  6512
    move.w  $74(a6), d0                             ; 1F184  302e0074  parametro_de_aparicao
    andi.w  #$f, d0                                 ; 1F188  0240000f
    cmp.w   $ed5a.w, d0                             ; 1F18C  b078ed5a  inimigos_vivos
    bcc.b   loc_1F19E                               ; 1F190  640c
    bra.w   loc_1FB60                               ; 1F192  600009cc
loc_1F196:
    subq.w  #$1, $74(a6)                            ; 1F196  536e0074  parametro_de_aparicao
    bra.w   loc_1FB60                               ; 1F19A  600009c4
loc_1F19E:
    clr.w   $74(a6)                                 ; 1F19E  426e0074  parametro_de_aparicao
loc_1F1A2:
    bsr.w   maca_3_estado_26_sem_uso                ; 1F1A2  610005c0
    tst.w   d3                                      ; 1F1A6  4a43
    bpl.w   loc_1F780                               ; 1F1A8  6a0005d6
    tst.b   $1(a4)                                  ; 1F1AC  4a2c0001
    bne.w   loc_1F1BE                               ; 1F1B0  6600000c
    jsr     ia_montaria_livre                       ; 1F1B4  4eb90000c924  Procura montaria sem dono mais proxima que o jogador.
    bcc.w   loc_1FB60                               ; 1F1BA  640009a4
loc_1F1BE:
    move.b  #$1, $22(a6)                            ; 1F1BE  1d7c00010022  estado
    clr.b   $23(a6)                                 ; 1F1C4  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 1F1C8  1d7c00010024  duracao_do_passo
    moveq   #$20, d0                                ; 1F1CE  7020
    move.w  d0, $42(a6)                             ; 1F1D0  3d400042  acel_x
    move.w  d0, $48(a6)                             ; 1F1D4  3d400048  acel_z

; --------------------------------------------------------------------------------
maca_3_estado_01_perseguindo:
    bsr.w   maca_3_estado_26_sem_uso                ; 1F1D8  6100058a
    tst.w   d3                                      ; 1F1DC  4a43
    bpl.w   loc_1F780                               ; 1F1DE  6a0005a0
    tst.b   $1(a4)                                  ; 1F1E2  4a2c0001
    bne.b   loc_1F24E                               ; 1F1E6  6666
    jsr     ia_montaria_livre                       ; 1F1E8  4eb90000c924  Procura montaria sem dono mais proxima que o jogador.
    bcc.w   loc_1F14A                               ; 1F1EE  6400ff5a
    movea.l a3, a5                                  ; 1F1F2  2a4b
    moveq   #$0, d7                                 ; 1F1F4  7e00
    move.w  $2c(a5), d0                             ; 1F1F6  302d002c
    addq.w  #$4, d0                                 ; 1F1FA  5840
    sub.w   $2c(a6), d0                             ; 1F1FC  906e002c  x_base
    bcs.w   loc_1F31C                               ; 1F200  6500011a
    cmpi.w  #$8, d0                                 ; 1F204  0c400008
    bcc.w   loc_1F31C                               ; 1F208  64000112
    move.w  $30(a5), d0                             ; 1F20C  302d0030
    addq.w  #$2, d0                                 ; 1F210  5440
    sub.w   $30(a6), d0                             ; 1F212  906e0030  z_base
    bcs.w   loc_1F31C                               ; 1F216  65000104
    cmpi.w  #$4, d0                                 ; 1F21A  0c400004
    bcc.w   loc_1F31C                               ; 1F21E  640000fc
    bset.b  #$2, $0(a5)                             ; 1F222  08ed00020000
    move.b  $70(a6), $f0(a5)                        ; 1F228  1b6e007000f0  energia
    move.b  $3f(a6), $bf(a5)                        ; 1F22E  1b6e003f00bf  variante
    move.b  $b(a6), $8b(a5)                         ; 1F234  1b6e000b008b  paleta
    clr.b   $7b(a6)                                 ; 1F23A  422e007b  vulnerabilidade
    clr.w   $0(a6)                                  ; 1F23E  426e0000  flags
    jsr     libera_paleta                           ; 1F242  4eb90000400e  Libera a linha de paleta do objeto.
    jmp     oculta_sprite                           ; 1F248  4ef900004400
loc_1F24E:
    cmpi.b  #$1, $24(a6)                            ; 1F24E  0c2e00010024  duracao_do_passo
    bne.w   loc_1FB60                               ; 1F254  6600090a
    move.b  $8(a6), d0                              ; 1F258  102e0008  numero_do_slot
    lea.l   $c000.w, a5                             ; 1F25C  4bf8c000  objetos
    move.w  #$ffd8, d7                              ; 1F260  3e3cffd8
    cmp.b   $ed5c.w, d0                             ; 1F264  b038ed5c  vaga_p1_esquerda
    beq.w   loc_1F31C                               ; 1F268  670000b2
    move.w  #$28, d7                                ; 1F26C  3e3c0028
    cmp.b   $ed5d.w, d0                             ; 1F270  b038ed5d  vaga_p1_direita
    beq.w   loc_1F31C                               ; 1F274  670000a6
    lea.l   $c200.w, a5                             ; 1F278  4bf8c200  objeto_jogador2
    move.w  #$ffd8, d7                              ; 1F27C  3e3cffd8
    cmp.b   $ed5e.w, d0                             ; 1F280  b038ed5e  vaga_p2_esquerda
    beq.w   loc_1F31C                               ; 1F284  67000096
    move.w  #$28, d7                                ; 1F288  3e3c0028
    cmp.b   $ed5f.w, d0                             ; 1F28C  b038ed5f  vaga_p2_direita
    beq.w   loc_1F31C                               ; 1F290  6700008a
    moveq   #$0, d7                                 ; 1F294  7e00
    move.w  #$2, d0                                 ; 1F296  303c0002
    move.w  #$6, d3                                 ; 1F29A  363c0006
    lea.l   $ed5c.w, a0                             ; 1F29E  41f8ed5c  vaga_p1_esquerda
    lea.l   $c200.w, a3                             ; 1F2A2  47f8c200  objeto_jogador2
    lea.l   $c000.w, a5                             ; 1F2A6  4bf8c000  objetos
    cmpi.b  #$2, $1(a4)                             ; 1F2AA  0c2c00020001
    beq.b   loc_1F2C6                               ; 1F2B0  6714
    move.w  #$6, d0                                 ; 1F2B2  303c0006
    move.w  #$2, d3                                 ; 1F2B6  363c0002
    lea.l   $ed5e.w, a0                             ; 1F2BA  41f8ed5e  vaga_p2_esquerda
    lea.l   $c000.w, a3                             ; 1F2BE  47f8c000  objetos
    lea.l   $c200.w, a5                             ; 1F2C2  4bf8c200  objeto_jogador2
loc_1F2C6:
    tst.w   (a4, d0.w)                              ; 1F2C6  4a740000
    bmi.b   loc_1F2D4                               ; 1F2CA  6b08
    tst.b   (a0)+                                   ; 1F2CC  4a18
    beq.b   loc_1F31C                               ; 1F2CE  674c
    tst.b   (a0)+                                   ; 1F2D0  4a18
    beq.b   loc_1F31C                               ; 1F2D2  6748
loc_1F2D4:
    movea.l a3, a5                                  ; 1F2D4  2a4b
    move.w  $2c(a5), d1                             ; 1F2D6  322d002c
    sub.w   $2c(a6), d1                             ; 1F2DA  926e002c  x_base
    move.w  $30(a5), d2                             ; 1F2DE  342d0030
    sub.w   $30(a6), d2                             ; 1F2E2  946e0030  z_base
    move.l  (a4, d3.w), d0                          ; 1F2E6  20343000
    lea.l   $1fc08(pc), a1                          ; 1F2EA  43fa091c
    moveq   #$0, d3                                 ; 1F2EE  7600
    move.b  $3d(a6), d3                             ; 1F2F0  162e003d  temperamento
    add.w   d3, d3                                  ; 1F2F4  d643
    add.b   $8(a6), d3                              ; 1F2F6  d62e0008  numero_do_slot
    andi.w  #$e, d3                                 ; 1F2FA  0243000e
    move.w  (a1, d3.w), d3                          ; 1F2FE  36313000
    sub.l   d0, d3                                  ; 1F302  9680
    bcs.b   loc_1F37A                               ; 1F304  6574
    neg.w   d1                                      ; 1F306  4441
    neg.w   d2                                      ; 1F308  4442
    cmpi.w  #$200, d3                               ; 1F30A  0c430200
    bcc.b   loc_1F37A                               ; 1F30E  646a
    clr.w   $44(a6)                                 ; 1F310  426e0044  alvo_vel_x
    clr.w   $4a(a6)                                 ; 1F314  426e004a  alvo_vel_z
    bra.w   loc_1F43A                               ; 1F318  60000120
loc_1F31C:
    move.w  $2c(a5), d1                             ; 1F31C  322d002c
    add.w   d7, d1                                  ; 1F320  d247
    sub.w   $2c(a6), d1                             ; 1F322  926e002c  x_base
    move.w  $30(a5), d2                             ; 1F326  342d0030
    tst.w   d7                                      ; 1F32A  4a47
    bne.b   loc_1F334                               ; 1F32C  6606
    bset.b  #$7, $d(a6)                             ; 1F32E  08ee0007000d
loc_1F334:
    sub.w   $30(a6), d2                             ; 1F334  946e0030  z_base
    move.w  d2, d3                                  ; 1F338  3602
    bpl.b   loc_1F33E                               ; 1F33A  6a02
    neg.w   d3                                      ; 1F33C  4443
loc_1F33E:
    cmpi.w  #$3, d3                                 ; 1F33E  0c430003
    bcc.b   loc_1F37A                               ; 1F342  6436
    tst.w   d7                                      ; 1F344  4a47
    beq.b   loc_1F37A                               ; 1F346  6732
    bpl.b   loc_1F350                               ; 1F348  6a06
    move.w  d1, d3                                  ; 1F34A  3601
    bmi.b   loc_1F37A                               ; 1F34C  6b2c
    bra.b   loc_1F356                               ; 1F34E  6006
loc_1F350:
    move.w  d1, d3                                  ; 1F350  3601
    bpl.b   loc_1F37A                               ; 1F352  6a26
    neg.w   d3                                      ; 1F354  4443
loc_1F356:
    cmpi.w  #$60, d3                                ; 1F356  0c430060
    bcs.b   loc_1F37A                               ; 1F35A  651e
    tst.b   $64(a6)                                 ; 1F35C  4a2e0064  espera
    bne.b   loc_1F37A                               ; 1F360  6618
    move.w  $ed32.w, d4                             ; 1F362  3838ed32  camera_x
    addi.w  #$a0, d4                                ; 1F366  064400a0
    sub.w   $2c(a6), d4                             ; 1F36A  986e002c  x_base
    bpl.b   loc_1F372                               ; 1F36E  6a02
    neg.w   d4                                      ; 1F370  4444
loc_1F372:
    cmpi.w  #$80, d4                                ; 1F372  0c440080
    bcs.w   loc_1F516                               ; 1F376  6500019e
loc_1F37A:
    moveq   #$0, d6                                 ; 1F37A  7c00
    tst.w   d7                                      ; 1F37C  4a47
    bmi.b   loc_1F386                               ; 1F37E  6b06
    bne.b   loc_1F392                               ; 1F380  6610
    tst.w   d1                                      ; 1F382  4a41
    bpl.b   loc_1F392                               ; 1F384  6a0c
loc_1F386:
    bsr.b   sub_1F3A4                               ; 1F386  611c
    tst.w   d0                                      ; 1F388  4a40
    bmi.w   loc_1F500                               ; 1F38A  6b000174
    bra.w   loc_1F43A                               ; 1F38E  600000aa
loc_1F392:
    neg.w   d1                                      ; 1F392  4441
    bsr.b   sub_1F3A4                               ; 1F394  610e
    tst.w   d0                                      ; 1F396  4a40
    bmi.w   loc_1F500                               ; 1F398  6b000166
    neg.w   $44(a6)                                 ; 1F39C  446e0044  alvo_vel_x
    bra.w   loc_1F43A                               ; 1F3A0  60000098

; --------------------------------------------------------------------------------
sub_1F3A4:
    tst.w   d1                                      ; 1F3A4  4a41
    bpl.b   sub_1F3EE                               ; 1F3A6  6a46
    tst.b   $64(a6)                                 ; 1F3A8  4a2e0064  espera
    beq.b   loc_1F3B8                               ; 1F3AC  670a
    bsr.w   sub_1F3EE                               ; 1F3AE  6100003e
    neg.w   $44(a6)                                 ; 1F3B2  446e0044  alvo_vel_x
    rts                                             ; 1F3B6  4e75
loc_1F3B8:
    neg.w   d1                                      ; 1F3B8  4441
    cmpi.w  #$10, d1                                ; 1F3BA  0c410010
    bcc.b   loc_1F3CE                               ; 1F3BE  640e
    tst.w   d7                                      ; 1F3C0  4a47
    beq.b   loc_1F3CE                               ; 1F3C2  670a
    tst.w   d2                                      ; 1F3C4  4a42
    beq.b   sub_1F3EE                               ; 1F3C6  6726
    bset.b  #$1, d6                                 ; 1F3C8  08c60001
    bra.b   loc_1F3F2                               ; 1F3CC  6024
loc_1F3CE:
    bset.b  #$1, d6                                 ; 1F3CE  08c60001
    move.w  d2, d3                                  ; 1F3D2  3602
    bpl.b   loc_1F3D8                               ; 1F3D4  6a02
    neg.w   d3                                      ; 1F3D6  4443
loc_1F3D8:
    tst.b   d7                                      ; 1F3D8  4a07
    beq.b   loc_1F3F2                               ; 1F3DA  6716
    cmpi.w  #$10, d3                                ; 1F3DC  0c430010
    bcs.b   loc_1F3EA                               ; 1F3E0  6508
    cmpi.w  #$80, d1                                ; 1F3E2  0c410080
    bcc.b   loc_1F436                               ; 1F3E6  644e
    bra.b   loc_1F402                               ; 1F3E8  6018
loc_1F3EA:
    neg.w   d2                                      ; 1F3EA  4442
    bra.b   loc_1F3F6                               ; 1F3EC  6008

; --------------------------------------------------------------------------------
sub_1F3EE:
    bset.b  #$0, d6                                 ; 1F3EE  08c60000
loc_1F3F2:
    tst.w   d2                                      ; 1F3F2  4a42
    beq.b   loc_1F402                               ; 1F3F4  670c
loc_1F3F6:
    bpl.b   loc_1F3FE                               ; 1F3F6  6a06
    bset.b  #$2, d6                                 ; 1F3F8  08c60002
    bra.b   loc_1F402                               ; 1F3FC  6004
loc_1F3FE:
    bset.b  #$3, d6                                 ; 1F3FE  08c60003
loc_1F402:
    lea.l   $198a4.l, a0                            ; 1F402  41f9000198a4
    andi.w  #$f, d6                                 ; 1F408  0246000f
    add.w   d6, d6                                  ; 1F40C  dc46
    add.w   d6, d6                                  ; 1F40E  dc46
    adda.w  d6, a0                                  ; 1F410  d0c6
    move.w  (a0)+, d0                               ; 1F412  3018
    move.w  (a0)+, d6                               ; 1F414  3c18
    btst.b  #$3, $0(a6)                             ; 1F416  082e00030000  flags
    bne.b   loc_1F426                               ; 1F41C  6608
    add.w   d0, d0                                  ; 1F41E  d040
    add.w   d0, d0                                  ; 1F420  d040
    add.w   d6, d6                                  ; 1F422  dc46
    add.w   d6, d6                                  ; 1F424  dc46
loc_1F426:
    add.w   d0, d0                                  ; 1F426  d040
    add.w   d6, d6                                  ; 1F428  dc46
    move.w  d0, $44(a6)                             ; 1F42A  3d400044  alvo_vel_x
    move.w  d6, $4a(a6)                             ; 1F42E  3d46004a  alvo_vel_z
    moveq   #$0, d0                                 ; 1F432  7000
    rts                                             ; 1F434  4e75
loc_1F436:
    moveq   #$ff, d0                                ; 1F436  70ff
    rts                                             ; 1F438  4e75
loc_1F43A:
    move.b  $58(a6), d0                             ; 1F43A  102e0058  colisao
    andi.w  #$c0, d0                                ; 1F43E  024000c0
    beq.b   loc_1F45E                               ; 1F442  671a
    move.w  $40(a6), d1                             ; 1F444  322e0040  vel_x
    btst.b  #$6, d0                                 ; 1F448  08000006
    bne.b   loc_1F450                               ; 1F44C  6602
    neg.w   d1                                      ; 1F44E  4441
loc_1F450:
    tst.w   d1                                      ; 1F450  4a41
    bmi.b   loc_1F45E                               ; 1F452  6b0a
    cmpi.w  #$41, $66(a6)                           ; 1F454  0c6e00410066  altura_do_degrau
    bcs.w   loc_1F624                               ; 1F45A  650001c8
loc_1F45E:
    moveq   #$0, d1                                 ; 1F45E  7200
    move.w  $2c(a5), d0                             ; 1F460  302d002c
    sub.w   $2c(a6), d0                             ; 1F464  906e002c  x_base
    beq.b   loc_1F48C                               ; 1F468  6722
    tst.w   d0                                      ; 1F46A  4a40
    bpl.b   loc_1F47E                               ; 1F46C  6a10
    bset.b  #$7, $c(a6)                             ; 1F46E  08ee0007000c  direcao(b7)/costas(b4)
    tst.w   $44(a6)                                 ; 1F474  4a6e0044  alvo_vel_x
    bmi.b   loc_1F48C                               ; 1F478  6b12
    moveq   #$1, d1                                 ; 1F47A  7201
    bra.b   loc_1F48C                               ; 1F47C  600e
loc_1F47E:
    bclr.b  #$7, $c(a6)                             ; 1F47E  08ae0007000c  direcao(b7)/costas(b4)
    tst.w   $44(a6)                                 ; 1F484  4a6e0044  alvo_vel_x
    bpl.b   loc_1F48C                               ; 1F488  6a02
    moveq   #$1, d1                                 ; 1F48A  7201
loc_1F48C:
    bset.b  #$4, $c(a6)                             ; 1F48C  08ee0004000c  direcao(b7)/costas(b4)
    move.w  $30(a5), d0                             ; 1F492  302d0030
    addq.w  #$4, d0                                 ; 1F496  5840
    sub.w   $30(a6), d0                             ; 1F498  906e0030  z_base
    bpl.b   loc_1F4A4                               ; 1F49C  6a06
    bclr.b  #$4, $c(a6)                             ; 1F49E  08ae0004000c  direcao(b7)/costas(b4)
loc_1F4A4:
    btst.b  #$4, $c(a6)                             ; 1F4A4  082e0004000c  direcao(b7)/costas(b4)
    beq.b   loc_1F4C0                               ; 1F4AA  6714
    lea.l   $1fd14(pc), a0                          ; 1F4AC  41fa0866  script_1FD14
    tst.w   $4a(a6)                                 ; 1F4B0  4a6e004a  alvo_vel_z
    bmi.b   loc_1F4BA                               ; 1F4B4  6b04
    tst.w   d1                                      ; 1F4B6  4a41
    beq.b   loc_1F4D2                               ; 1F4B8  6718
loc_1F4BA:
    lea.l   $1fd68(pc), a0                          ; 1F4BA  41fa08ac  script_1FD68
    bra.b   loc_1F4D2                               ; 1F4BE  6012
loc_1F4C0:
    lea.l   $1fdbc(pc), a0                          ; 1F4C0  41fa08fa  script_1FDBC
    tst.w   $4a(a6)                                 ; 1F4C4  4a6e004a  alvo_vel_z
    bpl.b   loc_1F4CE                               ; 1F4C8  6a04
    tst.w   d1                                      ; 1F4CA  4a41
    beq.b   loc_1F4D2                               ; 1F4CC  6704
loc_1F4CE:
    lea.l   $1fe10(pc), a0                          ; 1F4CE  41fa0940  script_1FE10
loc_1F4D2:
    cmp.b   $25(a6), d1                             ; 1F4D2  b22e0025
    beq.b   loc_1F4E0                               ; 1F4D6  6708
    neg.b   $23(a6)                                 ; 1F4D8  442e0023  passo_do_script
    addq.b  #$5, $23(a6)                            ; 1F4DC  5a2e0023  passo_do_script
loc_1F4E0:
    move.b  d1, $25(a6)                             ; 1F4E0  1d410025
    move.l  a0, $28(a6)                             ; 1F4E4  2d480028  script
    tst.w   $44(a6)                                 ; 1F4E8  4a6e0044  alvo_vel_x
    bne.w   loc_1FB60                               ; 1F4EC  66000672
    tst.w   $4a(a6)                                 ; 1F4F0  4a6e004a  alvo_vel_z
    bne.w   loc_1FB60                               ; 1F4F4  6600066a
    addq.b  #$1, $24(a6)                            ; 1F4F8  522e0024  duracao_do_passo
    bra.w   loc_1FB60                               ; 1F4FC  60000662
loc_1F500:
    clr.b   $3c(a6)                                 ; 1F500  422e003c
    move.w  #$40, d0                                ; 1F504  303c0040
    neg.w   d7                                      ; 1F508  4447
    move.w  #$300, $44(a6)                          ; 1F50A  3d7c03000044  alvo_vel_x
    lea.l   $1fe64(pc), a0                          ; 1F510  41fa0952  script_1FE64
    bra.b   loc_1F52A                               ; 1F514  6014
loc_1F516:
    move.b  #$1, $3c(a6)                            ; 1F516  1d7c0001003c
    move.w  #$ffa0, d0                              ; 1F51C  303cffa0
    move.w  #$400, $44(a6)                          ; 1F520  3d7c04000044  alvo_vel_x
    lea.l   $1feb8(pc), a0                          ; 1F526  41fa0990  script_1FEB8
loc_1F52A:
    move.l  a0, $28(a6)                             ; 1F52A  2d480028  script
    bclr.b  #$7, $c(a6)                             ; 1F52E  08ae0007000c  direcao(b7)/costas(b4)
    move.w  #$80, $42(a6)                           ; 1F534  3d7c00800042  acel_x
    tst.w   d7                                      ; 1F53A  4a47
    bmi.b   loc_1F54A                               ; 1F53C  6b0c
    bset.b  #$7, $c(a6)                             ; 1F53E  08ee0007000c  direcao(b7)/costas(b4)
    neg.w   $44(a6)                                 ; 1F544  446e0044  alvo_vel_x
    neg.w   d0                                      ; 1F548  4440
loc_1F54A:
    add.w   $2c(a5), d0                             ; 1F54A  d06d002c
    move.w  d0, $3a(a6)                             ; 1F54E  3d40003a
    move.b  #$2, $22(a6)                            ; 1F552  1d7c00020022  estado
    moveq   #$0, d0                                 ; 1F558  7000
    move.w  d0, $46(a6)                             ; 1F55A  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 1F55E  3d40004a  alvo_vel_z
    move.b  d0, $23(a6)                             ; 1F562  1d400023  passo_do_script
    move.b  #$1, $24(a6)                            ; 1F566  1d7c00010024  duracao_do_passo

; --------------------------------------------------------------------------------
maca_3_estado_02_investida:
    move.w  $3a(a6), d0                             ; 1F56C  302e003a
    sub.w   $2c(a6), d0                             ; 1F570  906e002c  x_base
    tst.w   $44(a6)                                 ; 1F574  4a6e0044  alvo_vel_x
    bmi.b   loc_1F580                               ; 1F578  6b06
    tst.w   d0                                      ; 1F57A  4a40
    bpl.b   loc_1F584                               ; 1F57C  6a06
    bra.b   loc_1F5A4                               ; 1F57E  6024
loc_1F580:
    tst.w   d0                                      ; 1F580  4a40
    bpl.b   loc_1F5A4                               ; 1F582  6a20
loc_1F584:
    move.b  $58(a6), d0                             ; 1F584  102e0058  colisao
    andi.w  #$c0, d0                                ; 1F588  024000c0
    beq.w   loc_1FB60                               ; 1F58C  670005d2
    cmpi.w  #$41, $66(a6)                           ; 1F590  0c6e00410066  altura_do_degrau
    bcs.w   loc_1F624                               ; 1F596  6500008c
    move.b  #$1e, $64(a6)                           ; 1F59A  1d7c001e0064  espera
    bra.w   loc_1F1BE                               ; 1F5A0  6000fc1c
loc_1F5A4:
    tst.b   $3c(a6)                                 ; 1F5A4  4a2e003c
    bne.b   loc_1F5AE                               ; 1F5A8  6604
    bra.w   loc_1F1BE                               ; 1F5AA  6000fc12
loc_1F5AE:
    move.b  #$3, $22(a6)                            ; 1F5AE  1d7c00030022  estado
    move.w  #$fd00, $4c(a6)                         ; 1F5B4  3d7cfd00004c  vel_y
    clr.b   $23(a6)                                 ; 1F5BA  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 1F5BE  1d7c00010024  duracao_do_passo
    lea.l   $20174(pc), a0                          ; 1F5C4  41fa0bae  script_20174
    move.l  a0, $28(a6)                             ; 1F5C8  2d480028  script
    bclr.b  #$4, $58(a6)                            ; 1F5CC  08ae00040058  colisao
    clr.b   $25(a6)                                 ; 1F5D2  422e0025

; --------------------------------------------------------------------------------
maca_3_estado_03_salto_da_investida:
    btst.b  #$4, $58(a6)                            ; 1F5D6  082e00040058  colisao
    bne.b   loc_1F606                               ; 1F5DC  6628
    tst.b   $25(a6)                                 ; 1F5DE  4a2e0025
    bne.b   loc_1F5FE                               ; 1F5E2  661a
    move.b  $58(a6), d0                             ; 1F5E4  102e0058  colisao
    andi.w  #$c0, d0                                ; 1F5E8  024000c0
    bne.b   loc_1F5FE                               ; 1F5EC  6610
    moveq   #$1, d5                                 ; 1F5EE  7a01
    move.l  a5, -(a7)                               ; 1F5F0  2f0d
    moveq   #$0, d0                                 ; 1F5F2  7000
    movea.l (a7)+, a5                               ; 1F5F4  2a5f
    tst.b   d0                                      ; 1F5F6  4a00
    beq.w   loc_1FB60                               ; 1F5F8  67000566
    bra.b   loc_1F606                               ; 1F5FC  6008
loc_1F5FE:
    clr.w   $40(a6)                                 ; 1F5FE  426e0040  vel_x
    clr.w   $44(a6)                                 ; 1F602  426e0044  alvo_vel_x
loc_1F606:
    move.b  #$80, d6                                ; 1F606  1c3c0080
    moveq   #$0, d7                                 ; 1F60A  7e00
    tst.w   $44(a6)                                 ; 1F60C  4a6e0044  alvo_vel_x
    bmi.w   loc_1F1BE                               ; 1F610  6b00fbac
    move.b  #$40, d6                                ; 1F614  1c3c0040
    bra.w   loc_1F1BE                               ; 1F618  6000fba4

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_1F61C:
    move.b  #$5, $22(a6)                            ; 1F61C  1d7c00050022  estado
    bra.b   loc_1F62A                               ; 1F622  6006
loc_1F624:
    move.b  #$4, $22(a6)                            ; 1F624  1d7c00040022  estado
loc_1F62A:
    lea.l   $2018c(pc), a0                          ; 1F62A  41fa0b60  script_2018C
    move.l  a0, $28(a6)                             ; 1F62E  2d480028  script
    move.b  #$7, $24(a6)                            ; 1F632  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 1F638  7000
    move.b  d0, $23(a6)                             ; 1F63A  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 1F63E  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 1F642  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 1F646  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 1F64A  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 1F64E  3d40004a  alvo_vel_z
    move.w  #$10, $42(a6)                           ; 1F652  3d7c00100042  acel_x
    bclr.b  #$4, $58(a6)                            ; 1F658  08ae00040058  colisao

; --------------------------------------------------------------------------------
maca_3_estado_04_salto_de_degrau:
    cmpi.b  #$1, $23(a6)                            ; 1F65E  0c2e00010023  passo_do_script
    bcs.w   loc_1FB60                               ; 1F664  650004fa
    bne.b   loc_1F68E                               ; 1F668  6624
    cmpi.b  #$1, $24(a6)                            ; 1F66A  0c2e00010024  duracao_do_passo
    bne.w   loc_1FB60                               ; 1F670  660004ee
    move.w  #$fa00, d0                              ; 1F674  303cfa00
    cmpi.b  #$4, $22(a6)                            ; 1F678  0c2e00040022  estado
    beq.b   loc_1F684                               ; 1F67E  6704
    move.w  #$f800, d0                              ; 1F680  303cf800
loc_1F684:
    move.w  d0, $4c(a6)                             ; 1F684  3d40004c  vel_y
    bclr.b  #$4, $58(a6)                            ; 1F688  08ae00040058  colisao
loc_1F68E:
    btst.b  #$4, $58(a6)                            ; 1F68E  082e00040058  colisao
    bne.b   loc_1F6C4                               ; 1F694  662e
    move.b  #$ff, $24(a6)                           ; 1F696  1d7c00ff0024  duracao_do_passo
    move.b  #$2, $23(a6)                            ; 1F69C  1d7c00020023  passo_do_script
    tst.b   $4c(a6)                                 ; 1F6A2  4a2e004c  vel_y
    bmi.b   loc_1F6AE                               ; 1F6A6  6b06
    move.b  #$3, $23(a6)                            ; 1F6A8  1d7c00030023  passo_do_script
loc_1F6AE:
    move.w  #$ff00, d1                              ; 1F6AE  323cff00
    btst.b  #$7, $c(a6)                             ; 1F6B2  082e0007000c  direcao(b7)/costas(b4)
    bne.b   loc_1F6BC                               ; 1F6B8  6602
    neg.w   d1                                      ; 1F6BA  4441
loc_1F6BC:
    move.w  d1, $44(a6)                             ; 1F6BC  3d410044  alvo_vel_x
    bra.w   loc_1FB60                               ; 1F6C0  6000049e
loc_1F6C4:
    cmpi.b  #$4, $23(a6)                            ; 1F6C4  0c2e00040023  passo_do_script
    beq.b   loc_1F6F4                               ; 1F6CA  6728
    move.b  #$4, $22(a6)                            ; 1F6CC  1d7c00040022  estado
    lea.l   $2018c(pc), a0                          ; 1F6D2  41fa0ab8  script_2018C
    move.l  a0, $28(a6)                             ; 1F6D6  2d480028  script
    move.b  #$4, $23(a6)                            ; 1F6DA  1d7c00040023  passo_do_script
    move.b  #$7, $24(a6)                            ; 1F6E0  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 1F6E6  7000
    move.w  d0, $40(a6)                             ; 1F6E8  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 1F6EC  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 1F6F0  3d400044  alvo_vel_x
loc_1F6F4:
    cmpi.b  #$1, $24(a6)                            ; 1F6F4  0c2e00010024  duracao_do_passo
    beq.w   loc_1F14A                               ; 1F6FA  6700fa4e
    bra.w   loc_1FB60                               ; 1F6FE  60000460
loc_1F702:
    move.b  #$19, $22(a6)                           ; 1F702  1d7c00190022  estado
    lea.l   $201d4(pc), a0                          ; 1F708  41fa0aca  script_201D4
    move.l  a0, $28(a6)                             ; 1F70C  2d480028  script
    move.b  #$1, $24(a6)                            ; 1F710  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 1F716  7000
    move.b  d0, $23(a6)                             ; 1F718  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 1F71C  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 1F720  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 1F724  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 1F728  3d400046  vel_z
    move.w  d0, $48(a6)                             ; 1F72C  3d400048  acel_z
    move.w  d0, $4a(a6)                             ; 1F730  3d40004a  alvo_vel_z

; --------------------------------------------------------------------------------
maca_3_estado_25_pulo_contra_montado:
    cmpi.b  #$1, $23(a6)                            ; 1F734  0c2e00010023  passo_do_script
    bcs.w   loc_1FB60                               ; 1F73A  65000424
    bne.b   loc_1F756                               ; 1F73E  6616
    cmpi.b  #$1, $24(a6)                            ; 1F740  0c2e00010024  duracao_do_passo
    bne.w   loc_1FB60                               ; 1F746  66000418
    move.w  #$fc00, $4c(a6)                         ; 1F74A  3d7cfc00004c  vel_y
    bclr.b  #$4, $58(a6)                            ; 1F750  08ae00040058  colisao
loc_1F756:
    btst.b  #$4, $58(a6)                            ; 1F756  082e00040058  colisao
    bne.w   loc_1F14A                               ; 1F75C  6600f9ec
    bra.w   loc_1FB60                               ; 1F760  600003fe

; --------------------------------------------------------------------------------
maca_3_estado_26_sem_uso:
    move.w  $ec2a.w, d0                             ; 1F764  3038ec2a  contador_de_quadros
    andi.w  #$7, d0                                 ; 1F768  02400007
    cmp.b   $f(a6), d0                              ; 1F76C  b02e000f  fase_de_decisao
    beq.b   loc_1F776                               ; 1F770  6704
    moveq   #$ff, d3                                ; 1F772  76ff
    rts                                             ; 1F774  4e75
loc_1F776:
    lea.l   $1fcb0(pc), a1                          ; 1F776  43fa0538  tabela_de_alcance_dos_golpes_maca_3
    jmp     ia_escolhe_ataque                       ; 1F77A  4ef90000a95a
loc_1F780:
    move.b  $3d(a6), d0                             ; 1F780  102e003d  temperamento
    andi.b  #$3, d0                                 ; 1F784  02000003
    bne.b   loc_1F792                               ; 1F788  6608
    tst.b   $1(a5)                                  ; 1F78A  4a2d0001
    bne.w   loc_1F702                               ; 1F78E  6600ff72
loc_1F792:
    lea.l   $1fccc(pc), a0                          ; 1F792  41fa0538  tabela_de_golpes_maca_3
    add.w   d3, d3                                  ; 1F796  d643
    add.w   d3, d3                                  ; 1F798  d643
    movea.l (a0, d3.w), a0                          ; 1F79A  20703000
    jmp     (a0)                                    ; 1F79E  4ed0

; --------------------------------------------------------------------------------
maca_3_golpe_0:
    cmpi.b  #$11, $22(a6)                           ; 1F7A0  0c2e00110022  estado
    beq.b   maca_3_golpe_1                          ; 1F7A6  670c
    move.b  #$10, $22(a6)                           ; 1F7A8  1d7c00100022  estado
    lea.l   $1ff0c(pc), a0                          ; 1F7AE  41fa075c  script_1FF0C
    bra.b   loc_1F7DC                               ; 1F7B2  6028

; --------------------------------------------------------------------------------
maca_3_golpe_1:
    move.b  #$12, $22(a6)                           ; 1F7B4  1d7c00120022  estado
    lea.l   $20070(pc), a0                          ; 1F7BA  41fa08b4  script_20070
    bra.b   loc_1F7DC                               ; 1F7BE  601c

; --------------------------------------------------------------------------------
maca_3_golpe_2:
    move.b  #$15, $22(a6)                           ; 1F7C0  1d7c00150022  estado
    lea.l   $200da(pc), a0                          ; 1F7C6  41fa0912  script_200DA
    bra.b   loc_1F7DC                               ; 1F7CA  6010

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_1F7CC:
    move.b  #$18, $22(a6)                           ; 1F7CC  1d7c00180022  estado
    bchg.b  #$7, $c(a6)                             ; 1F7D2  086e0007000c  direcao(b7)/costas(b4)
    lea.l   $2016c(pc), a0                          ; 1F7D8  41fa0992
loc_1F7DC:
    move.l  a0, $28(a6)                             ; 1F7DC  2d480028  script
    move.b  #$1, $24(a6)                            ; 1F7E0  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 1F7E6  7000
    move.b  d0, $23(a6)                             ; 1F7E8  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 1F7EC  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 1F7F0  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 1F7F4  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 1F7F8  3d400046  vel_z
    move.w  d0, $48(a6)                             ; 1F7FC  3d400048  acel_z
    move.w  d0, $4a(a6)                             ; 1F800  3d40004a  alvo_vel_z
    move.b  #$98, $3e(a6)                           ; 1F804  1d7c0098003e  som_do_golpe

; --------------------------------------------------------------------------------
maca_3_estado_16_ataque_1:
    tst.b   $23(a6)                                 ; 1F80A  4a2e0023  passo_do_script
    bne.w   loc_1FB60                               ; 1F80E  66000350
    cmpi.b  #$2, $24(a6)                            ; 1F812  0c2e00020024  duracao_do_passo
    bcs.w   loc_1FB60                               ; 1F818  65000346
    beq.w   loc_1F14A                               ; 1F81C  6700f92c
    bsr.w   maca_3_estado_26_sem_uso                ; 1F820  6100ff42
    tst.w   d3                                      ; 1F824  4a43
    bpl.w   loc_1F780                               ; 1F826  6a00ff58
    bra.w   loc_1FB60                               ; 1F82A  60000334

; --------------------------------------------------------------------------------
maca_3_reacao_00:
    cmpi.b  #$2, $7b(a6)                            ; 1F82E  0c2e0002007b  vulnerabilidade
    bcc.w   maca_3_reacao_04                        ; 1F834  640000a0
    tst.b   $70(a6)                                 ; 1F838  4a2e0070  energia
    beq.w   maca_3_reacao_04                        ; 1F83C  67000098
    moveq   #$93, d0                                ; 1F840  7093
    tst.b   $7b(a6)                                 ; 1F842  4a2e007b  vulnerabilidade
    bne.b   maca_3_reacao_01                        ; 1F846  660c
    move.b  #$6, $22(a6)                            ; 1F848  1d7c00060022  estado
    lea.l   $2024e(pc), a0                          ; 1F84E  41fa09fe  script_2024E
    bra.b   loc_1F882                               ; 1F852  602e

; --------------------------------------------------------------------------------
maca_3_reacao_01:
    moveq   #$93, d0                                ; 1F854  7093
    move.b  #$2, $79(a6)                            ; 1F856  1d7c00020079  golpe_recebido
    move.b  #$7, $22(a6)                            ; 1F85C  1d7c00070022  estado
    lea.l   $2027e(pc), a0                          ; 1F862  41fa0a1a  script_2027E
    bra.b   loc_1F882                               ; 1F866  601a

; --------------------------------------------------------------------------------
maca_3_reacao_02:
    moveq   #$94, d0                                ; 1F868  7094
    move.b  #$8, $22(a6)                            ; 1F86A  1d7c00080022  estado
    lea.l   $202ae(pc), a0                          ; 1F870  41fa0a3c  script_202AE
    bra.b   loc_1F882                               ; 1F874  600c

; --------------------------------------------------------------------------------
maca_3_reacao_03:
    moveq   #$94, d0                                ; 1F876  7094
    move.b  #$9, $22(a6)                            ; 1F878  1d7c00090022  estado
    lea.l   $202ae(pc), a0                          ; 1F87E  41fa0a2e  script_202AE
loc_1F882:
    move.b  $79(a6), $7b(a6)                        ; 1F882  1d6e0079007b  golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                 ; 1F888  422e0079  golpe_recebido
    move.l  a0, $28(a6)                             ; 1F88C  2d480028  script
    jsr     toca_som                                ; 1F890  4eb900003616  Poe o comando D0 na fila $EC40.
    clr.b   $23(a6)                                 ; 1F896  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 1F89A  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 1F8A0  7000
    move.w  d0, $40(a6)                             ; 1F8A2  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 1F8A6  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 1F8AA  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 1F8AE  3d40004a  alvo_vel_z
    move.b  $7a(a6), d0                             ; 1F8B2  102e007a
    jmp     desconta_energia                        ; 1F8B6  4ef90000c726

; --------------------------------------------------------------------------------
maca_3_estado_06_atingido_1:
    tst.b   $23(a6)                                 ; 1F8BC  4a2e0023  passo_do_script
    bne.w   loc_1FB60                               ; 1F8C0  6600029e
    cmpi.b  #$2, $24(a6)                            ; 1F8C4  0c2e00020024  duracao_do_passo
    bne.w   loc_1FB60                               ; 1F8CA  66000294
    clr.b   $7b(a6)                                 ; 1F8CE  422e007b  vulnerabilidade
    bra.w   loc_1F14A                               ; 1F8D2  6000f876

; --------------------------------------------------------------------------------
maca_3_reacao_04:
    move.b  #$ff, $79(a6)                           ; 1F8D6  1d7c00ff0079  golpe_recebido
    move.b  #$a, $22(a6)                            ; 1F8DC  1d7c000a0022  estado
    lea.l   $202d2(pc), a0                          ; 1F8E2  41fa09ee  script_202D2
    bra.b   loc_1F8F8                               ; 1F8E6  6010

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_1F8E8:
    move.b  #$ff, $79(a6)                           ; 1F8E8  1d7c00ff0079  golpe_recebido
    move.b  #$b, $22(a6)                            ; 1F8EE  1d7c000b0022  estado
    lea.l   $202d2(pc), a0                          ; 1F8F4  41fa09dc  script_202D2
loc_1F8F8:
    move.b  $79(a6), $7b(a6)                        ; 1F8F8  1d6e0079007b  golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                 ; 1F8FE  422e0079  golpe_recebido
    move.l  a0, $28(a6)                             ; 1F902  2d480028  script
    clr.b   $23(a6)                                 ; 1F906  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 1F90A  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 1F910  7000
    move.w  d0, $46(a6)                             ; 1F912  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 1F916  3d40004a  alvo_vel_z
    move.w  #$fd00, d1                              ; 1F91A  323cfd00
    btst.b  #$7, $c(a6)                             ; 1F91E  082e0007000c  direcao(b7)/costas(b4)
    beq.b   loc_1F928                               ; 1F924  6702
    neg.w   d1                                      ; 1F926  4441
loc_1F928:
    move.w  #$fc00, $4c(a6)                         ; 1F928  3d7cfc00004c  vel_y
    move.w  d1, $40(a6)                             ; 1F92E  3d410040  vel_x
    move.w  d1, $44(a6)                             ; 1F932  3d410044  alvo_vel_x
    bclr.b  #$4, $58(a6)                            ; 1F936  08ae00040058  colisao
    move.b  $7a(a6), d0                             ; 1F93C  102e007a
    jsr     desconta_energia                        ; 1F940  4eb90000c726  Desconta D0 da energia +$70.
    moveq   #$95, d0                                ; 1F946  7095
    jsr     toca_som                                ; 1F948  4eb900003616  Poe o comando D0 na fila $EC40.
    tst.b   $70(a6)                                 ; 1F94E  4a2e0070  energia
    bne.b   loc_1F95E                               ; 1F952  660a
    moveq   #$1, d1                                 ; 1F954  7201
    jsr     sub_195E2                               ; 1F956  4eb9000195e2
    moveq   #$53, d0                                ; 1F95C  7053
loc_1F95E:
    jmp     toca_som                                ; 1F95E  4ef900003616

; --------------------------------------------------------------------------------
maca_3_estado_10_derrubado_1:
    btst.b  #$4, $58(a6)                            ; 1F964  082e00040058  colisao
    bne.w   loc_1FA18                               ; 1F96A  660000ac
    bra.w   loc_1FB60                               ; 1F96E  600001f0

; --------------------------------------------------------------------------------
maca_3_reacao_06:
    move.b  #$ff, $7b(a6)                           ; 1F972  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 1F978  422e0079  golpe_recebido
    move.b  #$c, $22(a6)                            ; 1F97C  1d7c000c0022  estado
    lea.l   $2031a(pc), a0                          ; 1F982  41fa0996  script_2031A
    move.l  a0, $28(a6)                             ; 1F986  2d480028  script
    clr.b   $23(a6)                                 ; 1F98A  422e0023  passo_do_script
    move.b  #$d, $24(a6)                            ; 1F98E  1d7c000d0024  duracao_do_passo
    moveq   #$0, d0                                 ; 1F994  7000
    move.w  d0, $40(a6)                             ; 1F996  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 1F99A  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 1F99E  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 1F9A2  3d40004a  alvo_vel_z
    rts                                             ; 1F9A6  4e75

; --------------------------------------------------------------------------------
maca_3_estado_12_arremessado:
    cmpi.b  #$4, $23(a6)                            ; 1F9A8  0c2e00040023  passo_do_script
    beq.b   loc_1F9E8                               ; 1F9AE  6738
    bcs.w   loc_1FB60                               ; 1F9B0  650001ae
    btst.b  #$4, $58(a6)                            ; 1F9B4  082e00040058  colisao
    beq.w   loc_1FB60                               ; 1F9BA  670001a4
    moveq   #$4, d0                                 ; 1F9BE  7004
    jsr     desconta_energia                        ; 1F9C0  4eb90000c726  Desconta D0 da energia +$70.
    bchg.b  #$7, $c(a6)                             ; 1F9C6  086e0007000c  direcao(b7)/costas(b4)
    tst.b   $70(a6)                                 ; 1F9CC  4a2e0070  energia
    bne.w   loc_1FA18                               ; 1F9D0  66000046
    moveq   #$1, d1                                 ; 1F9D4  7201
    jsr     sub_195E2                               ; 1F9D6  4eb9000195e2
    moveq   #$53, d0                                ; 1F9DC  7053
    jsr     toca_som                                ; 1F9DE  4eb900003616  Poe o comando D0 na fila $EC40.
    bra.w   loc_1FA18                               ; 1F9E4  60000032
loc_1F9E8:
    move.w  #$ffe0, d0                              ; 1F9E8  303cffe0
    move.w  #$fd00, d1                              ; 1F9EC  323cfd00
    btst.b  #$7, $c(a6)                             ; 1F9F0  082e0007000c  direcao(b7)/costas(b4)
    beq.b   loc_1F9FC                               ; 1F9F6  6704
    neg.w   d0                                      ; 1F9F8  4440
    neg.w   d1                                      ; 1F9FA  4441
loc_1F9FC:
    add.w   d0, $10(a6)                             ; 1F9FC  d16e0010  x
    subi.w  #$30, $18(a6)                           ; 1FA00  046e00300018  y
    move.w  #$fe00, $4c(a6)                         ; 1FA06  3d7cfe00004c  vel_y
    move.w  d1, $40(a6)                             ; 1FA0C  3d410040  vel_x
    move.w  d1, $44(a6)                             ; 1FA10  3d410044  alvo_vel_x
    bra.w   loc_1FB60                               ; 1FA14  6000014a
loc_1FA18:
    move.b  #$1, $eca5.w                            ; 1FA18  11fc0001eca5
    tst.b   $70(a6)                                 ; 1FA1E  4a2e0070  energia
    beq.w   sub_1FA7C                               ; 1FA22  67000058
    move.b  #$ff, $7b(a6)                           ; 1FA26  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 1FA2C  422e0079  golpe_recebido
    move.b  #$d, $22(a6)                            ; 1FA30  1d7c000d0022  estado
    lea.l   $2037a(pc), a0                          ; 1FA36  41fa0942  script_2037A
    move.l  a0, $28(a6)                             ; 1FA3A  2d480028  script
    clr.b   $23(a6)                                 ; 1FA3E  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 1FA42  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 1FA48  7000
    move.w  d0, $40(a6)                             ; 1FA4A  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 1FA4E  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 1FA52  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 1FA56  3d40004a  alvo_vel_z
    moveq   #$97, d0                                ; 1FA5A  7097
    jmp     toca_som                                ; 1FA5C  4ef900003616

; --------------------------------------------------------------------------------
maca_3_estado_13_levantando:
    tst.b   $23(a6)                                 ; 1FA62  4a2e0023  passo_do_script
    bne.w   loc_1FB60                               ; 1FA66  660000f8
    cmpi.b  #$2, $24(a6)                            ; 1FA6A  0c2e00020024  duracao_do_passo
    bne.w   loc_1FB60                               ; 1FA70  660000ee
    clr.b   $7b(a6)                                 ; 1FA74  422e007b  vulnerabilidade
    bra.w   loc_1F14A                               ; 1FA78  6000f6d0

; --------------------------------------------------------------------------------
sub_1FA7C:
    move.b  #$ff, $7b(a6)                           ; 1FA7C  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 1FA82  422e0079  golpe_recebido
    move.b  #$e, $22(a6)                            ; 1FA86  1d7c000e0022  estado
    lea.l   $203c2(pc), a0                          ; 1FA8C  41fa0934  script_203C2
    move.l  a0, $28(a6)                             ; 1FA90  2d480028  script
    clr.b   $23(a6)                                 ; 1FA94  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 1FA98  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 1FA9E  7000
    move.w  d0, $40(a6)                             ; 1FAA0  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 1FAA4  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 1FAA8  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 1FAAC  3d40004a  alvo_vel_z
    moveq   #$97, d0                                ; 1FAB0  7097
    jmp     toca_som                                ; 1FAB2  4ef900003616

; --------------------------------------------------------------------------------
maca_3_estado_14_morrendo:
    tst.b   $23(a6)                                 ; 1FAB8  4a2e0023  passo_do_script
    beq.w   loc_1FB60                               ; 1FABC  670000a2
    bsr.b   sub_1FAC4                               ; 1FAC0  6102
    bra.b   maca_3_estado_15_sumindo                ; 1FAC2  6046

; --------------------------------------------------------------------------------
sub_1FAC4:
    move.b  #$ff, $7b(a6)                           ; 1FAC4  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 1FACA  422e0079  golpe_recebido
    move.b  #$f, $22(a6)                            ; 1FACE  1d7c000f0022  estado
    lea.l   $203e6(pc), a0                          ; 1FAD4  41fa0910  script_203E6
    move.l  a0, $28(a6)                             ; 1FAD8  2d480028  script
    clr.b   $23(a6)                                 ; 1FADC  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 1FAE0  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 1FAE6  7000
    move.w  d0, $40(a6)                             ; 1FAE8  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 1FAEC  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 1FAF0  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 1FAF4  3d40004a  alvo_vel_z
    subq.w  #$1, $ed5a.w                            ; 1FAF8  5378ed5a  inimigos_vivos
    move.b  $b(a6), $3f(a6)                         ; 1FAFC  1d6e000b003f  paleta; variante
    move.b  #$1e, $26(a6)                           ; 1FB02  1d7c001e0026  temporizador
    rts                                             ; 1FB08  4e75

; --------------------------------------------------------------------------------
maca_3_estado_15_sumindo:
    btst.b  #$3, $0(a6)                             ; 1FB0A  082e00030000  flags
    beq.b   loc_1FB4C                               ; 1FB10  673a
    tst.b   $26(a6)                                 ; 1FB12  4a2e0026  temporizador
    beq.w   loc_1FB60                               ; 1FB16  67000048
    subq.b  #$1, $26(a6)                            ; 1FB1A  532e0026  temporizador
    bne.b   loc_1FB28                               ; 1FB1E  6608
    move.b  #$97, $b(a6)                            ; 1FB20  1d7c0097000b  paleta
    bra.b   loc_1FB3C                               ; 1FB26  6014
loc_1FB28:
    move.b  $3f(a6), $b(a6)                         ; 1FB28  1d6e003f000b  variante; paleta
    btst.b  #$0, $26(a6)                            ; 1FB2E  082e00000026  temporizador
    bne.b   loc_1FB3C                               ; 1FB34  6606
    move.b  #$0, $b(a6)                             ; 1FB36  1d7c0000000b  paleta
loc_1FB3C:
    jsr     libera_paleta                           ; 1FB3C  4eb90000400e  Libera a linha de paleta do objeto.
    jsr     aloca_paleta                            ; 1FB42  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    bra.w   loc_1FB60                               ; 1FB48  60000016
loc_1FB4C:
    clr.b   $7b(a6)                                 ; 1FB4C  422e007b  vulnerabilidade
    clr.w   $0(a6)                                  ; 1FB50  426e0000  flags
    jsr     libera_paleta                           ; 1FB54  4eb90000400e  Libera a linha de paleta do objeto.
    jmp     oculta_sprite                           ; 1FB5A  4ef900004400
loc_1FB60:
    jsr     acelera_x                               ; 1FB60  4eb9000045c4  Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z                               ; 1FB66  4eb9000045d8  Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade                               ; 1FB6C  4eb900004626  Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao                         ; 1FB72  4eb90000458e  Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     colisao_cenario                         ; 1FB78  4eb90000c42c  Compara com o mapa de alturas.
    jsr     ia_distancias                           ; 1FB7E  4eb90000ca6e  Distancia ao quadrado ate cada jogador e escolha do alvo.
    jsr     ia_montaria_livre                       ; 1FB84  4eb90000c924  Procura montaria sem dono mais proxima que o jogador.
    jsr     script_com_caixa_salvando               ; 1FB8A  4eb90000bd54  Salva a posicao base e cai em $BD66.
    jsr     toca_som_do_golpe                       ; 1FB90  4eb90000a938  Toca +$3E no segundo passo do script.
    cmpi.b  #$17, $22(a6)                           ; 1FB96  0c2e00170022  estado
    beq.b   loc_1FBC0                               ; 1FB9C  6722
    jsr     sub_0ADB2                               ; 1FB9E  4eb90000adb2
    tst.b   d0                                      ; 1FBA4  4a00
    beq.b   loc_1FBCE                               ; 1FBA6  6726
    cmpi.b  #$10, $22(a6)                           ; 1FBA8  0c2e00100022  estado
    bne.b   loc_1FBC0                               ; 1FBAE  6610
    move.b  #$11, $22(a6)                           ; 1FBB0  1d7c00110022  estado
    lea.l   $1ffd6(pc), a0                          ; 1FBB6  41fa041e  script_1FFD6
    move.l  a0, $28(a6)                             ; 1FBBA  2d480028  script
    bra.b   loc_1FBCE                               ; 1FBBE  600e
loc_1FBC0:
    cmpi.b  #$3, $22(a6)                            ; 1FBC0  0c2e00030022  estado
    bne.b   loc_1FBCE                               ; 1FBC6  6606
    move.b  #$1, $25(a6)                            ; 1FBC8  1d7c00010025
loc_1FBCE:
    jmp     desenha_base_centro                     ; 1FBCE  4ef9000041fa

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_1FBD4:
    cmpi.b  #$e, $22(a6)                            ; 1FBD4  0c2e000e0022  estado
    bne.b   loc_1FBEA                               ; 1FBDA  660e
    btst.b  #$0, $24(a6)                            ; 1FBDC  082e00000024  duracao_do_passo
    beq.b   loc_1FBEA                               ; 1FBE2  6706
    jmp     oculta_sprite                           ; 1FBE4  4ef900004400
loc_1FBEA:
    jmp     desenha_base_centro                     ; 1FBEA  4ef9000041fa
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 1FBF0
    dc.w    $4E71,$4E71,$4E71,$4E71,$5100,$3100,$4100,$2100; 1FC00
    dc.w    $0400,$3900,$2900,$4900                     ; 1FC10

tabela_de_estados_maca_3:            ; 1FC18
    dc.l    maca_3_estado_00_parado                     ; [00] $1F176
    dc.l    maca_3_estado_01_perseguindo                ; [01] $1F1D8
    dc.l    maca_3_estado_02_investida                  ; [02] $1F56C
    dc.l    maca_3_estado_03_salto_da_investida         ; [03] $1F5D6
    dc.l    maca_3_estado_04_salto_de_degrau            ; [04] $1F65E
    dc.l    maca_3_estado_04_salto_de_degrau            ; [05] $1F65E
    dc.l    maca_3_estado_06_atingido_1                 ; [06] $1F8BC
    dc.l    maca_3_estado_06_atingido_1                 ; [07] $1F8BC
    dc.l    maca_3_estado_06_atingido_1                 ; [08] $1F8BC
    dc.l    maca_3_estado_06_atingido_1                 ; [09] $1F8BC
    dc.l    maca_3_estado_10_derrubado_1                ; [10] $1F964
    dc.l    maca_3_estado_10_derrubado_1                ; [11] $1F964
    dc.l    maca_3_estado_12_arremessado                ; [12] $1F9A8
    dc.l    maca_3_estado_13_levantando                 ; [13] $1FA62
    dc.l    maca_3_estado_14_morrendo                   ; [14] $1FAB8
    dc.l    maca_3_estado_15_sumindo                    ; [15] $1FB0A
    dc.l    maca_3_estado_16_ataque_1                   ; [16] $1F80A
    dc.l    maca_3_estado_16_ataque_1                   ; [17] $1F80A
    dc.l    maca_3_estado_16_ataque_1                   ; [18] $1F80A
    dc.l    maca_3_estado_16_ataque_1                   ; [19] $1F80A
    dc.l    maca_3_estado_16_ataque_1                   ; [20] $1F80A
    dc.l    maca_3_estado_16_ataque_1                   ; [21] $1F80A
    dc.l    maca_3_estado_16_ataque_1                   ; [22] $1F80A
    dc.l    maca_3_estado_16_ataque_1                   ; [23] $1F80A
    dc.l    maca_3_estado_16_ataque_1                   ; [24] $1F80A
    dc.l    maca_3_estado_25_pulo_contra_montado        ; [25] $1F734
    dc.l    maca_3_estado_26_sem_uso                    ; [26] $1F764

tabela_de_reacoes_maca_3:            ; 1FC84
    dc.l    maca_3_reacao_00                            ; [00] $1F82E
    dc.l    maca_3_reacao_01                            ; [01] $1F854
    dc.l    maca_3_reacao_02                            ; [02] $1F868
    dc.l    maca_3_reacao_03                            ; [03] $1F876
    dc.l    maca_3_reacao_04                            ; [04] $1F8D6
    dc.l    maca_3_reacao_04                            ; [05] $1F8D6
    dc.l    maca_3_reacao_06                            ; [06] $1F972
    dc.l    maca_3_reacao_06                            ; [07] $1F972
    dc.l    maca_3_reacao_06                            ; [08] $1F972
    dc.l    maca_3_reacao_06                            ; [09] $1F972
    dc.l    maca_3_reacao_06                            ; [10] $1F972
tabela_de_alcance_dos_golpes_maca_3:            ; 1FCB0
    dc.l    script_1FF0C                                ; [00] $1FF0C
    dc.l    script_20070                                ; [01] $20070
    dc.l    script_200DA                                ; [02] $200DA
    dc.l    script_200DA                                ; [03] $200DA
    dc.l    script_200DA                                ; [04] $200DA
    dc.l    script_200DA                                ; [05] $200DA
    dc.l    script_200DA                                ; [06] $200DA
tabela_de_golpes_maca_3:            ; 1FCCC
    dc.l    maca_3_golpe_0                              ; [00] $1F7A0
    dc.l    maca_3_golpe_1                              ; [01] $1F7B4
    dc.l    maca_3_golpe_2                              ; [02] $1F7C0
    dc.l    maca_3_golpe_2                              ; [03] $1F7C0
    dc.l    maca_3_golpe_2                              ; [04] $1F7C0
    dc.l    maca_3_golpe_2                              ; [05] $1F7C0
    dc.l    maca_3_golpe_2                              ; [06] $1F7C0
    dc.w    $0000,$00FF,$0000,$0000                     ; 1FCE8

script_1FCF0:                    ; 1FCF0  script de 12 bytes por passo, 2 passos
    dc.w    2
    ; dur  16  flags 1  dx    2  dy    2  quadro  985   caixa [-15, 3, -58, -4]
    ; dur  32  flags 1  dx    4  dy    2  quadro  986   caixa [-19, -1, -58, -4]
    dc.b    $10,$01,$00,$02,$00,$02,$F1,$03,$C6,$FC,$03,$D9
    dc.b    $20,$01,$00,$04,$00,$02,$ED,$FF,$C6,$FC,$03,$DA
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1FD0A

script_1FD14:                    ; 1FD14  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   6  flags 1  dx    7  dy   11  quadro  960   caixa [-25, -7, -76, -22]
    ; dur   6  flags 1  dx    7  dy   11  quadro  961   caixa [-25, -7, -76, -22]
    ; dur   6  flags 1  dx    7  dy   11  quadro  962   caixa [-25, -7, -76, -22]
    ; dur   6  flags 1  dx    7  dy   11  quadro  963   caixa [-25, -7, -76, -22]
    ; dur   6  flags 1  dx    7  dy   11  quadro  964   caixa [-25, -7, -76, -22]
    ; dur   6  flags 1  dx    7  dy   11  quadro  965   caixa [-25, -7, -76, -22]
    dc.b    $06,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C0
    dc.b    $06,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C1
    dc.b    $06,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C2
    dc.b    $06,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C3
    dc.b    $06,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C4
    dc.b    $06,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C5
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1FD5E

script_1FD68:                    ; 1FD68  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   6  flags 1  dx    7  dy   11  quadro  965   caixa [-25, -7, -76, -22]
    ; dur   6  flags 1  dx    7  dy   11  quadro  964   caixa [-25, -7, -76, -22]
    ; dur   6  flags 1  dx    7  dy   11  quadro  963   caixa [-25, -7, -76, -22]
    ; dur   6  flags 1  dx    7  dy   11  quadro  962   caixa [-25, -7, -76, -22]
    ; dur   6  flags 1  dx    7  dy   11  quadro  961   caixa [-25, -7, -76, -22]
    ; dur   6  flags 1  dx    7  dy   11  quadro  960   caixa [-25, -7, -76, -22]
    dc.b    $06,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C5
    dc.b    $06,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C4
    dc.b    $06,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C3
    dc.b    $06,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C2
    dc.b    $06,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C1
    dc.b    $06,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C0
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1FDB2

script_1FDBC:                    ; 1FDBC  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   6  flags 1  dx    2  dy    9  quadro  966   caixa [-15, 3, -72, -18]
    ; dur   6  flags 1  dx    2  dy    9  quadro  967   caixa [-15, 3, -72, -18]
    ; dur   6  flags 1  dx    2  dy    9  quadro  968   caixa [-15, 3, -72, -18]
    ; dur   6  flags 1  dx    2  dy    9  quadro  969   caixa [-15, 3, -72, -18]
    ; dur   6  flags 1  dx    2  dy    9  quadro  970   caixa [-15, 3, -72, -18]
    ; dur   6  flags 1  dx    2  dy    9  quadro  971   caixa [-15, 3, -72, -18]
    dc.b    $06,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$C6
    dc.b    $06,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$C7
    dc.b    $06,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$C8
    dc.b    $06,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$C9
    dc.b    $06,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$CA
    dc.b    $06,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$CB
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1FE06

script_1FE10:                    ; 1FE10  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   6  flags 1  dx    2  dy    9  quadro  971   caixa [-15, 3, -72, -18]
    ; dur   6  flags 1  dx    2  dy    9  quadro  970   caixa [-15, 3, -72, -18]
    ; dur   6  flags 1  dx    2  dy    9  quadro  969   caixa [-15, 3, -72, -18]
    ; dur   6  flags 1  dx    2  dy    9  quadro  968   caixa [-15, 3, -72, -18]
    ; dur   6  flags 1  dx    2  dy    9  quadro  967   caixa [-15, 3, -72, -18]
    ; dur   6  flags 1  dx    2  dy    9  quadro  966   caixa [-15, 3, -72, -18]
    dc.b    $06,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$CB
    dc.b    $06,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$CA
    dc.b    $06,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$C9
    dc.b    $06,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$C8
    dc.b    $06,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$C7
    dc.b    $06,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$C6
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1FE5A

script_1FE64:                    ; 1FE64  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   6  flags 1  dx    2  dy    0  quadro  978   caixa [-15, 3, -54, 0]
    ; dur   6  flags 1  dx    2  dy    0  quadro  979   caixa [-15, 3, -54, 0]
    ; dur   6  flags 1  dx    2  dy    0  quadro  980   caixa [-15, 3, -54, 0]
    ; dur   6  flags 1  dx    2  dy    0  quadro  981   caixa [-15, 3, -54, 0]
    ; dur   6  flags 1  dx    2  dy    0  quadro  982   caixa [-15, 3, -54, 0]
    ; dur   6  flags 1  dx    2  dy    0  quadro  983   caixa [-15, 3, -54, 0]
    dc.b    $06,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D2
    dc.b    $06,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D3
    dc.b    $06,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D4
    dc.b    $06,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D5
    dc.b    $06,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D6
    dc.b    $06,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D7
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1FEAE

script_1FEB8:                    ; 1FEB8  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   4  flags 1  dx    2  dy    0  quadro  978   caixa [-15, 3, -54, 0]
    ; dur   4  flags 1  dx    2  dy    0  quadro  979   caixa [-15, 3, -54, 0]
    ; dur   4  flags 1  dx    2  dy    0  quadro  980   caixa [-15, 3, -54, 0]
    ; dur   4  flags 1  dx    2  dy    0  quadro  981   caixa [-15, 3, -54, 0]
    ; dur   4  flags 1  dx    2  dy    0  quadro  982   caixa [-15, 3, -54, 0]
    ; dur   4  flags 1  dx    2  dy    0  quadro  983   caixa [-15, 3, -54, 0]
    dc.b    $04,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D2
    dc.b    $04,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D3
    dc.b    $04,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D4
    dc.b    $04,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D5
    dc.b    $04,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D6
    dc.b    $04,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D7
    dc.w    $FFFF,$0102,$0005,$FA1C,$CCF0               ; 1FF02

script_1FF0C:                    ; 1FF0C  script de 12 bytes por passo, 12 passos
    dc.w    12
    ; dur  10  flags 1  dx   -9  dy    2  quadro 1009   caixa [7, 25, -58, -4]
    ; dur   2  flags 1  dx    2  dy    2  quadro  985   caixa [-15, 3, -58, -4]
    ; dur   3  flags 1  dx   -8  dy    2  quadro 1009   caixa [5, 23, -58, -4]
    ; dur   8  flags 1  dx   -8  dy    2  quadro 1009   caixa [5, 23, -58, -4]
    ; dur   4  flags 1  dx    3  dy    2  quadro 1010   caixa [-17, 1, -58, -4]
    ; dur   1  flags 1  dx    8  dy    2  quadro 1011   caixa [-27, -9, -58, -4]
    ; dur   2  flags 1  dx    8  dy    2  quadro 1011   caixa [-27, -9, -58, -4]
    ; dur   3  flags 1  dx   -6  dy    2  quadro 1012   caixa [1, 19, -58, -4]
    ; dur   3  flags 1  dx   -6  dy    2  quadro 1012   caixa [1, 19, -58, -4]
    ; dur   3  flags 1  dx    8  dy    2  quadro 1011   caixa [-27, -9, -58, -4]
    ; dur   3  flags 1  dx    3  dy    2  quadro 1010   caixa [-17, 1, -58, -4]
    ; dur   4  flags 1  dx   -9  dy    2  quadro 1009   caixa [7, 25, -58, -4]
    dc.b    $0A,$01,$FF,$F7,$00,$02,$07,$19,$C6,$FC,$03,$F1
    dc.b    $02,$01,$00,$02,$00,$02,$F1,$03,$C6,$FC,$03,$D9
    dc.b    $03,$01,$FF,$F8,$00,$02,$05,$17,$C6,$FC,$03,$F1
    dc.b    $08,$01,$FF,$F8,$00,$02,$05,$17,$C6,$FC,$03,$F1
    dc.b    $04,$01,$00,$03,$00,$02,$EF,$01,$C6,$FC,$03,$F2
    dc.b    $01,$01,$00,$08,$00,$02,$E5,$F7,$C6,$FC,$03,$F3
    dc.b    $02,$01,$00,$08,$00,$02,$E5,$F7,$C6,$FC,$03,$F3
    dc.b    $03,$01,$FF,$FA,$00,$02,$01,$13,$C6,$FC,$03,$F4
    dc.b    $03,$01,$FF,$FA,$00,$02,$01,$13,$C6,$FC,$03,$F4
    dc.b    $03,$01,$00,$08,$00,$02,$E5,$F7,$C6,$FC,$03,$F3
    dc.b    $03,$01,$00,$03,$00,$02,$EF,$01,$C6,$FC,$03,$F2
    dc.b    $04,$01,$FF,$F7,$00,$02,$07,$19,$C6,$FC,$03,$F1
    dc.w    $8000,$0000,$83FF,$14EF,$8400,$F2D3,$8000,$0000; 1FF9E
    dc.w    $8401,$04C7,$8402,$13E6,$8402,$13E6,$8404,$01F0; 1FFAE
    dc.w    $8404,$01F0,$8000,$0000,$8000,$0000,$8000,$0000; 1FFBE
    dc.w    $0102,$0005,$FA1C,$CCF0                     ; 1FFCE

script_1FFD6:                    ; 1FFD6  script de 12 bytes por passo, 9 passos
    dc.w    9
    ; dur  30  flags 1  dx   -8  dy    2  quadro 1013   caixa [5, 23, -58, -4]
    ; dur   2  flags 1  dx    2  dy    2  quadro  985   caixa [-15, 3, -58, -4]
    ; dur   3  flags 1  dx   -8  dy    2  quadro 1009   caixa [5, 23, -58, -4]
    ; dur   4  flags 1  dx   -8  dy    2  quadro 1009   caixa [5, 23, -58, -4]
    ; dur   4  flags 1  dx    3  dy    2  quadro 1010   caixa [-17, 1, -58, -4]
    ; dur   1  flags 1  dx    8  dy    2  quadro 1011   caixa [-27, -9, -58, -4]
    ; dur   2  flags 1  dx    8  dy    2  quadro 1011   caixa [-27, -9, -58, -4]
    ; dur   3  flags 1  dx   -6  dy    2  quadro 1012   caixa [1, 19, -58, -4]
    ; dur   3  flags 1  dx   -8  dy    2  quadro 1013   caixa [5, 23, -58, -4]
    dc.b    $1E,$01,$FF,$F8,$00,$02,$05,$17,$C6,$FC,$03,$F5
    dc.b    $02,$01,$00,$02,$00,$02,$F1,$03,$C6,$FC,$03,$D9
    dc.b    $03,$01,$FF,$F8,$00,$02,$05,$17,$C6,$FC,$03,$F1
    dc.b    $04,$01,$FF,$F8,$00,$02,$05,$17,$C6,$FC,$03,$F1
    dc.b    $04,$01,$00,$03,$00,$02,$EF,$01,$C6,$FC,$03,$F2
    dc.b    $01,$01,$00,$08,$00,$02,$E5,$F7,$C6,$FC,$03,$F3
    dc.b    $02,$01,$00,$08,$00,$02,$E5,$F7,$C6,$FC,$03,$F3
    dc.b    $03,$01,$FF,$FA,$00,$02,$01,$13,$C6,$FC,$03,$F4
    dc.b    $03,$01,$FF,$F8,$00,$02,$05,$17,$C6,$FC,$03,$F5
    dc.w    $8000,$0000,$83FF,$14EF,$8400,$F2D3,$8000,$0000; 20044
    dc.w    $8401,$04C7,$8402,$13E6,$8402,$13E6,$8404,$01F0; 20054
    dc.w    $8405,$F4ED,$0202,$0003,$FA1C,$CFEF         ; 20064

script_20070:                    ; 20070  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur  30  flags 1  dx    2  dy    2  quadro  985   caixa [-15, 3, -58, -4]
    ; dur   3  flags 1  dx   -6  dy    2  quadro 1014   caixa [1, 19, -58, -4]
    ; dur   3  flags 1  dx   -1  dy    2  quadro 1015   caixa [-9, 9, -58, -4]
    ; dur   1  flags 1  dx   10  dy    2  quadro 1016   caixa [-31, -13, -58, -4]
    ; dur   2  flags 1  dx   10  dy    2  quadro 1016   caixa [-31, -13, -58, -4]
    ; dur   3  flags 1  dx    2  dy    2  quadro  985   caixa [-15, 3, -58, -4]
    dc.b    $1E,$01,$00,$02,$00,$02,$F1,$03,$C6,$FC,$03,$D9
    dc.b    $03,$01,$FF,$FA,$00,$02,$01,$13,$C6,$FC,$03,$F6
    dc.b    $03,$01,$FF,$FF,$00,$02,$F7,$09,$C6,$FC,$03,$F7
    dc.b    $01,$01,$00,$0A,$00,$02,$E1,$F3,$C6,$FC,$03,$F8
    dc.b    $02,$01,$00,$0A,$00,$02,$E1,$F3,$C6,$FC,$03,$F8
    dc.b    $03,$01,$00,$02,$00,$02,$F1,$03,$C6,$FC,$03,$D9
    dc.w    $8000,$0000,$8406,$F0D4,$8407,$05D4,$8408,$0EE7; 200BA
    dc.w    $8408,$0EE7,$8000,$0000,$0504,$0004,$FA1C,$D1E2; 200CA

script_200DA:                    ; 200DA  script de 12 bytes por passo, 9 passos
    dc.w    9
    ; dur   4  flags 1  dx    2  dy    2  quadro  985   caixa [-15, 3, -58, -4]
    ; dur   3  flags 1  dx    2  dy    2  quadro  985   caixa [-15, 3, -58, -4]
    ; dur   3  flags 1  dx    0  dy    2  quadro 1017   caixa [-11, 7, -58, -4]
    ; dur   4  flags 1  dx  -10  dy    2  quadro 1018   caixa [9, 27, -58, -4]
    ; dur   1  flags 1  dx   10  dy    2  quadro 1019   caixa [-31, -13, -58, -4]
    ; dur   1  flags 1  dx   10  dy    2  quadro 1019   caixa [-31, -13, -58, -4]
    ; dur   2  flags 1  dx   -4  dy    2  quadro 1020   caixa [-3, 15, -58, -4]
    ; dur   3  flags 1  dx   -6  dy    2  quadro 1021   caixa [1, 19, -58, -4]
    ; dur   3  flags 1  dx   -4  dy    2  quadro 1022   caixa [-3, 15, -58, -4]
    dc.b    $04,$01,$00,$02,$00,$02,$F1,$03,$C6,$FC,$03,$D9
    dc.b    $03,$01,$00,$02,$00,$02,$F1,$03,$C6,$FC,$03,$D9
    dc.b    $03,$01,$00,$00,$00,$02,$F5,$07,$C6,$FC,$03,$F9
    dc.b    $04,$01,$FF,$F6,$00,$02,$09,$1B,$C6,$FC,$03,$FA
    dc.b    $01,$01,$00,$0A,$00,$02,$E1,$F3,$C6,$FC,$03,$FB
    dc.b    $01,$01,$00,$0A,$00,$02,$E1,$F3,$C6,$FC,$03,$FB
    dc.b    $02,$01,$FF,$FC,$00,$02,$FD,$0F,$C6,$FC,$03,$FC
    dc.b    $03,$01,$FF,$FA,$00,$02,$01,$13,$C6,$FC,$03,$FD
    dc.b    $03,$01,$FF,$FC,$00,$02,$FD,$0F,$C6,$FC,$03,$FE
    dc.w    $8000,$0000,$8000,$0000,$8000,$0000,$8409,$F2E0; 20148
    dc.w    $840A,$0DDA,$840A,$0DDA,$840B,$16E5,$840C,$FEDF; 20158
    dc.w    $840D,$EFD7,$0504,$0000,$0015,$E4F2         ; 20168

script_20174:                    ; 20174  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur   8  flags 1  dx    0  dy    0  quadro  984   caixa [-11, 7, -54, 0]
    dc.b    $08,$01,$00,$00,$00,$00,$F5,$07,$CA,$00,$03,$D8
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 20182

script_2018C:                    ; 2018C  script de 12 bytes por passo, 5 passos
    dc.w    5
    ; dur   8  flags 1  dx    6  dy    2  quadro  989   caixa [-17, 1, -56, -2]
    ; dur   4  flags 1  dx    6  dy    2  quadro  990   caixa [-17, 1, -56, -2]
    ; dur  60  flags 1  dx   -3  dy    2  quadro  991   caixa [-8, 10, -56, -2]
    ; dur  60  flags 1  dx    9  dy    0  quadro  992   caixa [-20, -2, -54, 0]
    ; dur   8  flags 1  dx    6  dy    2  quadro  989   caixa [-17, 1, -56, -2]
    dc.b    $08,$01,$00,$06,$00,$02,$EF,$01,$C8,$FE,$03,$DD
    dc.b    $04,$01,$00,$06,$00,$02,$EF,$01,$C8,$FE,$03,$DE
    dc.b    $3C,$01,$FF,$FD,$00,$02,$F8,$0A,$C8,$FE,$03,$DF
    dc.b    $3C,$01,$00,$09,$00,$00,$EC,$FE,$CA,$00,$03,$E0
    dc.b    $08,$01,$00,$06,$00,$02,$EF,$01,$C8,$FE,$03,$DD
    dc.w    $FFFF,$0504,$0004,$001C,$BD00               ; 201CA

script_201D4:                    ; 201D4  script de 12 bytes por passo, 7 passos
    dc.w    7
    ; dur   8  flags 1  dx    6  dy    2  quadro  989   caixa [-17, 1, -56, -2]
    ; dur   4  flags 1  dx    6  dy    2  quadro  990   caixa [-17, 1, -56, -2]
    ; dur  16  flags 1  dx   -3  dy    2  quadro  991   caixa [-8, 10, -56, -2]
    ; dur   4  flags 1  dx    9  dy    0  quadro  992   caixa [-20, -2, -54, 0]
    ; dur   4  flags 1  dx    8  dy    0  quadro  993   caixa [-19, -1, -54, 0]
    ; dur 255  flags 1  dx    8  dy    0  quadro  993   caixa [-19, -1, -54, 0]
    ; dur 255  flags 1  dx    8  dy    0  quadro  993   caixa [-19, -1, -54, 0]
    dc.b    $08,$01,$00,$06,$00,$02,$EF,$01,$C8,$FE,$03,$DD
    dc.b    $04,$01,$00,$06,$00,$02,$EF,$01,$C8,$FE,$03,$DE
    dc.b    $10,$01,$FF,$FD,$00,$02,$F8,$0A,$C8,$FE,$03,$DF
    dc.b    $04,$01,$00,$09,$00,$00,$EC,$FE,$CA,$00,$03,$E0
    dc.b    $04,$01,$00,$08,$00,$00,$ED,$FF,$CA,$00,$03,$E1
    dc.b    $FF,$01,$00,$08,$00,$00,$ED,$FF,$CA,$00,$03,$E1
    dc.b    $FF,$01,$00,$08,$00,$00,$ED,$FF,$CA,$00,$03,$E1
    dc.w    $8000,$0000,$8000,$0000,$8000,$0000,$841E,$FFC4; 2022A
    dc.w    $841F,$16F8,$8000,$0000,$8000,$0000,$0000,$00FF; 2023A
    dc.w    $0000,$0000                                 ; 2024A

script_2024E:                    ; 2024E  script de 12 bytes por passo, 3 passos
    dc.w    3
    ; dur  60  flags 1  dx    6  dy    2  quadro  996   caixa [-17, 1, -56, -2]
    ; dur   6  flags 1  dx   -8  dy    2  quadro  997   caixa [-3, 15, -56, -2]
    ; dur  16  flags 1  dx   -8  dy    2  quadro  997   caixa [-3, 15, -56, -2]
    dc.b    $3C,$01,$00,$06,$00,$02,$EF,$01,$C8,$FE,$03,$E4
    dc.b    $06,$01,$FF,$F8,$00,$02,$FD,$0F,$C8,$FE,$03,$E5
    dc.b    $10,$01,$FF,$F8,$00,$02,$FD,$0F,$C8,$FE,$03,$E5
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 20274

script_2027E:                    ; 2027E  script de 12 bytes por passo, 3 passos
    dc.w    3
    ; dur  60  flags 1  dx    0  dy    0  quadro  994   caixa [-10, 10, -40, 0]
    ; dur  16  flags 1  dx   -8  dy    2  quadro  997   caixa [-3, 15, -56, -2]
    ; dur   6  flags 1  dx   -8  dy    2  quadro  996   caixa [-3, 15, -56, -2]
    dc.b    $3C,$01,$00,$00,$00,$00,$F6,$0A,$D8,$00,$03,$E2
    dc.b    $10,$01,$FF,$F8,$00,$02,$FD,$0F,$C8,$FE,$03,$E5
    dc.b    $06,$01,$FF,$F8,$00,$02,$FD,$0F,$C8,$FE,$03,$E4
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 202A4

script_202AE:                    ; 202AE  script de 12 bytes por passo, 2 passos
    dc.w    2
    ; dur  60  flags 1  dx    0  dy    0  quadro  994   caixa [-10, 10, -40, 0]
    ; dur  16  flags 1  dx    0  dy    0  quadro  995   caixa [-10, 10, -40, 0]
    dc.b    $3C,$01,$00,$00,$00,$00,$F6,$0A,$D8,$00,$03,$E2
    dc.b    $10,$01,$00,$00,$00,$00,$F6,$0A,$D8,$00,$03,$E3
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 202C8

script_202D2:                    ; 202D2  script de 12 bytes por passo, 5 passos
    dc.w    5
    ; dur  12  flags 1  dx   -1  dy    8  quadro 1000   caixa [1, 1, -8, -8]
    ; dur   8  flags 1  dx   -8  dy    2  quadro  997   caixa [8, 8, -2, -2]
    ; dur  16  flags 1  dx   -3  dy    0  quadro  998   caixa [3, 3, 0, 0]
    ; dur 255  flags 1  dx    2  dy   19  quadro  999   caixa [-2, -2, -19, -19]
    ; dur 255  flags 1  dx    2  dy   19  quadro  999   caixa [-2, -2, -19, -19]
    dc.b    $0C,$01,$FF,$FF,$00,$08,$01,$01,$F8,$F8,$03,$E8
    dc.b    $08,$01,$FF,$F8,$00,$02,$08,$08,$FE,$FE,$03,$E5
    dc.b    $10,$01,$FF,$FD,$00,$00,$03,$03,$00,$00,$03,$E6
    dc.b    $FF,$01,$00,$02,$00,$13,$FE,$FE,$ED,$ED,$03,$E7
    dc.b    $FF,$01,$00,$02,$00,$13,$FE,$FE,$ED,$ED,$03,$E7
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 20310

script_2031A:                    ; 2031A  script de 12 bytes por passo, 7 passos
    dc.w    7
    ; dur  12  flags 1  dx  -28  dy    0  quadro  994   caixa [18, 38, -40, 0]
    ; dur  12  flags 0  dx    1  dy  -18  quadro 1001   caixa [-1, -1, 18, 18]
    ; dur  24  flags 0  dx    7  dy  -18  quadro 1002   caixa [-7, -7, 18, 18]
    ; dur   8  flags 0  dx  -13  dy  -37  quadro 1003   caixa [13, 13, 37, 37]
    ; dur   1  flags 0  dx  -24  dy  -52  quadro 1004   caixa [24, 24, 52, 52]
    ; dur 255  flags 0  dx    0  dy    0  quadro 1004   caixa [0, 0, 0, 0]
    ; dur 255  flags 0  dx    0  dy    0  quadro 1004   caixa [0, 0, 0, 0]
    dc.b    $0C,$01,$FF,$E4,$00,$00,$12,$26,$D8,$00,$03,$E2
    dc.b    $0C,$00,$00,$01,$FF,$EE,$FF,$FF,$12,$12,$03,$E9
    dc.b    $18,$00,$00,$07,$FF,$EE,$F9,$F9,$12,$12,$03,$EA
    dc.b    $08,$00,$FF,$F3,$FF,$DB,$0D,$0D,$25,$25,$03,$EB
    dc.b    $01,$00,$FF,$E8,$FF,$CC,$18,$18,$34,$34,$03,$EC
    dc.b    $FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$03,$EC
    dc.b    $FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$03,$EC
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 20370

script_2037A:                    ; 2037A  script de 12 bytes por passo, 5 passos
    dc.w    5
    ; dur   8  flags 1  dx    0  dy    0  quadro  994   caixa [-10, 10, -40, 0]
    ; dur  60  flags 1  dx   -1  dy    8  quadro 1000   caixa [1, 1, -8, -8]
    ; dur   8  flags 1  dx   -4  dy    4  quadro 1005   caixa [4, 4, -4, -4]
    ; dur   8  flags 1  dx   -3  dy    4  quadro 1006   caixa [3, 3, -4, -4]
    ; dur   8  flags 1  dx  -10  dy    4  quadro 1007   caixa [10, 10, -4, -4]
    dc.b    $08,$01,$00,$00,$00,$00,$F6,$0A,$D8,$00,$03,$E2
    dc.b    $3C,$01,$FF,$FF,$00,$08,$01,$01,$F8,$F8,$03,$E8
    dc.b    $08,$01,$FF,$FC,$00,$04,$04,$04,$FC,$FC,$03,$ED
    dc.b    $08,$01,$FF,$FD,$00,$04,$03,$03,$FC,$FC,$03,$EE
    dc.b    $08,$01,$FF,$F6,$00,$04,$0A,$0A,$FC,$FC,$03,$EF
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 203B8

script_203C2:                    ; 203C2  script de 12 bytes por passo, 2 passos
    dc.w    2
    ; dur   1  flags 1  dx   -1  dy    8  quadro 1000   caixa [1, 1, -8, -8]
    ; dur   1  flags 1  dx   -1  dy    8  quadro 1000   caixa [1, 1, -8, -8]
    dc.b    $01,$01,$FF,$FF,$00,$08,$01,$01,$F8,$F8,$03,$E8
    dc.b    $01,$01,$FF,$FF,$00,$08,$01,$01,$F8,$F8,$03,$E8
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 203DC

script_203E6:                    ; 203E6  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur  60  flags 1  dx   -1  dy    8  quadro 1000   caixa [1, 1, -8, -8]
    dc.b    $3C,$01,$FF,$FF,$00,$08,$01,$01,$F8,$F8,$03,$E8
    dc.w    $FFFF,$4E71,$4E71                           ; 203F4

; --------------------------------------------------------------------------------
sub_203FA:
    bsr.b   sub_20436                               ; 203FA  613a
    clr.b   $5c(a6)                                 ; 203FC  422e005c
    move.b  $a(a6), $5d(a6)                         ; 20400  1d6e000a005d
    move.b  #$5, $79(a6)                            ; 20406  1d7c00050079  golpe_recebido
    moveq   #$7e, d0                                ; 2040C  707e
    jmp     cria_arma                               ; 2040E  4ef90000aeb0

; --------------------------------------------------------------------------------
cria_objeto_20414:
    move.b  #$18, $70(a6)                           ; 20414  1d7c00180070  energia
    bsr.b   sub_20436                               ; 2041A  611a
    move.b  #$3c, $5c(a6)                           ; 2041C  1d7c003c005c
    move.b  $a(a6), $5d(a6)                         ; 20422  1d6e000a005d
    jsr     sub_0C174                               ; 20428  4eb90000c174
    moveq   #$7e, d0                                ; 2042E  707e
    jmp     cria_arma                               ; 20430  4ef90000aeb0

; --------------------------------------------------------------------------------
sub_20436:
    move.b  #$7d, $b(a6)                            ; 20436  1d7c007d000b  paleta
    move.b  #$24, $3f(a6)                           ; 2043C  1d7c0024003f  variante
    lea.l   $20476(pc), a0                          ; 20442  41fa0032  soldado_de_maca_4
    move.l  a0, $2(a6)                              ; 20446  2d480002  manipulador
    lea.l   $2111e(pc), a0                          ; 2044A  41fa0cd2  script_2111E
    move.l  a0, $28(a6)                             ; 2044E  2d480028  script
    move.w  #$f808, $52(a6)                         ; 20452  3d7cf8080052
    move.b  #$1, $24(a6)                            ; 20458  1d7c00010024  duracao_do_passo
    move.b  #$ff, $71(a6)                           ; 2045E  1d7c00ff0071
    move.b  #$13, $73(a6)                           ; 20464  1d7c00130073  golpes_que_da
    move.b  #$7f, $72(a6)                           ; 2046A  1d7c007f0072  golpes_que_recebe
    jmp     aloca_paleta                            ; 20470  4ef900003f6e

; --------------------------------------------------------------------------------
; Manipulador de objeto.
soldado_de_maca_4:
    tst.b   $ec9f.w                                 ; 20476  4a38ec9f  magia_em_curso
    beq.b   loc_20498                               ; 2047A  671c
    cmpi.b  #$e, $22(a6)                            ; 2047C  0c2e000e0022  estado
    beq.b   loc_20492                               ; 20482  670e
    cmpi.b  #$f, $22(a6)                            ; 20484  0c2e000f0022  estado
    beq.b   loc_20492                               ; 2048A  6706
    jmp     sub_0A8A0                               ; 2048C  4ef90000a8a0
loc_20492:
    jmp     desenha_base_centro                     ; 20492  4ef9000041fa
loc_20498:
    move.b  $5d(a6), $a(a6)                         ; 20498  1d6e005d000a
    tst.b   $64(a6)                                 ; 2049E  4a2e0064  espera
    beq.b   loc_204C0                               ; 204A2  671c
    subq.b  #$1, $64(a6)                            ; 204A4  532e0064  espera
    move.b  $58(a6), d0                             ; 204A8  102e0058  colisao
    andi.b  #$c0, d0                                ; 204AC  020000c0
    bne.b   loc_204C0                               ; 204B0  660e
    cmpi.b  #$8, $64(a6)                            ; 204B2  0c2e00080064  espera
    bcs.b   loc_204C0                               ; 204B8  6506
    move.b  #$7, $64(a6)                            ; 204BA  1d7c00070064  espera
loc_204C0:
    jsr     restaura_posicao                        ; 204C0  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    jsr     ia_sorteia_temperamento                 ; 204C6  4eb900018c76  A cada 128 quadros troca +$3D.
    bclr.b  #$7, $d(a6)                             ; 204CC  08ae0007000d
    tst.b   $79(a6)                                 ; 204D2  4a2e0079  golpe_recebido
    beq.b   loc_204EE                               ; 204D6  6716
    lea.l   $2108e(pc), a0                          ; 204D8  41fa0bb4  tabela_de_reacoes_maca_4
    moveq   #$0, d0                                 ; 204DC  7000
    move.b  $79(a6), d0                             ; 204DE  102e0079  golpe_recebido
    subq.w  #$1, d0                                 ; 204E2  5340
    add.w   d0, d0                                  ; 204E4  d040
    add.w   d0, d0                                  ; 204E6  d040
    movea.l (a0, d0.w), a0                          ; 204E8  20700000
    jsr     (a0)                                    ; 204EC  4e90
loc_204EE:
    btst.b  #$3, $0(a6)                             ; 204EE  082e00030000  flags
    bne.b   loc_20522                               ; 204F4  662c
    cmpi.b  #$e, $22(a6)                            ; 204F6  0c2e000e0022  estado
    beq.b   loc_20522                               ; 204FC  6724
    cmpi.b  #$f, $22(a6)                            ; 204FE  0c2e000f0022  estado
    beq.b   loc_20522                               ; 20504  671c
    cmpi.w  #$1500, $54(a6)                         ; 20506  0c6e15000054  altura_do_chao
    bcs.b   loc_20522                               ; 2050C  6514
    cmpi.w  #$1400, $18(a6)                         ; 2050E  0c6e14000018  y
    bcs.b   loc_20522                               ; 20514  650c
    moveq   #$2, d1                                 ; 20516  7202
    jsr     ia_perde_registro                       ; 20518  4eb9000195b2  Libera o registro e conta a derrota.
    bsr.w   sub_20E8E                               ; 2051E  6100096e
loc_20522:
    moveq   #$0, d6                                 ; 20522  7c00
    moveq   #$0, d7                                 ; 20524  7e00
    movea.w $38(a6), a4                             ; 20526  386e0038  registro_de_ia
    lea.l   $21022(pc), a0                          ; 2052A  41fa0af6  tabela_de_estados_maca_4
    moveq   #$0, d0                                 ; 2052E  7000
    move.b  $22(a6), d0                             ; 20530  102e0022  estado
    add.w   d0, d0                                  ; 20534  d040
    add.w   d0, d0                                  ; 20536  d040
    movea.l (a0, d0.w), a0                          ; 20538  20700000
    jmp     (a0)                                    ; 2053C  4ed0
loc_2053E:
    move.b  #$0, $22(a6)                            ; 2053E  1d7c00000022  estado
    lea.l   $210fa(pc), a0                          ; 20544  41fa0bb4  script_210FA
    move.l  a0, $28(a6)                             ; 20548  2d480028  script
    andi.b  #$1, $23(a6)                            ; 2054C  022e00010023  passo_do_script
    move.b  #$1, $24(a6)                            ; 20552  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 20558  7000
    move.w  d0, $40(a6)                             ; 2055A  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 2055E  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 20562  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 20566  3d40004a  alvo_vel_z

; --------------------------------------------------------------------------------
maca_4_estado_00_parado:
    tst.w   $74(a6)                                 ; 2056A  4a6e0074  parametro_de_aparicao
    beq.b   loc_20596                               ; 2056E  6726
    cmpi.w  #$1000, $74(a6)                         ; 20570  0c6e10000074  parametro_de_aparicao
    bcs.b   loc_2058A                               ; 20576  6512
    move.w  $74(a6), d0                             ; 20578  302e0074  parametro_de_aparicao
    andi.w  #$f, d0                                 ; 2057C  0240000f
    cmp.w   $ed5a.w, d0                             ; 20580  b078ed5a  inimigos_vivos
    bcc.b   loc_20592                               ; 20584  640c
    bra.w   loc_20F7A                               ; 20586  600009f2
loc_2058A:
    subq.w  #$1, $74(a6)                            ; 2058A  536e0074  parametro_de_aparicao
    bra.w   loc_20F7A                               ; 2058E  600009ea
loc_20592:
    clr.w   $74(a6)                                 ; 20592  426e0074  parametro_de_aparicao
loc_20596:
    tst.b   $5c(a6)                                 ; 20596  4a2e005c
    beq.b   loc_205B4                               ; 2059A  6718
    subq.b  #$1, $5c(a6)                            ; 2059C  532e005c
    btst.b  #$0, $5c(a6)                            ; 205A0  082e0000005c
    bne.w   loc_20F7A                               ; 205A6  660009d2
    move.b  #$3f, $a(a6)                            ; 205AA  1d7c003f000a
    bra.w   loc_20F7A                               ; 205B0  600009c8
loc_205B4:
    bsr.w   maca_4_estado_26_sem_uso                ; 205B4  610005c0
    tst.w   d3                                      ; 205B8  4a43
    bpl.w   loc_20B92                               ; 205BA  6a0005d6
    tst.b   $1(a4)                                  ; 205BE  4a2c0001
    bne.w   loc_205D0                               ; 205C2  6600000c
    jsr     ia_montaria_livre                       ; 205C6  4eb90000c924  Procura montaria sem dono mais proxima que o jogador.
    bcc.w   loc_20F7A                               ; 205CC  640009ac
loc_205D0:
    move.b  #$1, $22(a6)                            ; 205D0  1d7c00010022  estado
    clr.b   $23(a6)                                 ; 205D6  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 205DA  1d7c00010024  duracao_do_passo
    moveq   #$20, d0                                ; 205E0  7020
    move.w  d0, $42(a6)                             ; 205E2  3d400042  acel_x
    move.w  d0, $48(a6)                             ; 205E6  3d400048  acel_z

; --------------------------------------------------------------------------------
maca_4_estado_01_perseguindo:
    bsr.w   maca_4_estado_26_sem_uso                ; 205EA  6100058a
    tst.w   d3                                      ; 205EE  4a43
    bpl.w   loc_20B92                               ; 205F0  6a0005a0
    tst.b   $1(a4)                                  ; 205F4  4a2c0001
    bne.b   loc_20660                               ; 205F8  6666
    jsr     ia_montaria_livre                       ; 205FA  4eb90000c924  Procura montaria sem dono mais proxima que o jogador.
    bcc.w   loc_2053E                               ; 20600  6400ff3c
    movea.l a3, a5                                  ; 20604  2a4b
    moveq   #$0, d7                                 ; 20606  7e00
    move.w  $2c(a5), d0                             ; 20608  302d002c
    addq.w  #$4, d0                                 ; 2060C  5840
    sub.w   $2c(a6), d0                             ; 2060E  906e002c  x_base
    bcs.w   loc_2072E                               ; 20612  6500011a
    cmpi.w  #$8, d0                                 ; 20616  0c400008
    bcc.w   loc_2072E                               ; 2061A  64000112
    move.w  $30(a5), d0                             ; 2061E  302d0030
    addq.w  #$2, d0                                 ; 20622  5440
    sub.w   $30(a6), d0                             ; 20624  906e0030  z_base
    bcs.w   loc_2072E                               ; 20628  65000104
    cmpi.w  #$4, d0                                 ; 2062C  0c400004
    bcc.w   loc_2072E                               ; 20630  640000fc
    bset.b  #$2, $0(a5)                             ; 20634  08ed00020000
    move.b  $70(a6), $f0(a5)                        ; 2063A  1b6e007000f0  energia
    move.b  $3f(a6), $bf(a5)                        ; 20640  1b6e003f00bf  variante
    move.b  $b(a6), $8b(a5)                         ; 20646  1b6e000b008b  paleta
    clr.b   $7b(a6)                                 ; 2064C  422e007b  vulnerabilidade
    clr.w   $0(a6)                                  ; 20650  426e0000  flags
    jsr     libera_paleta                           ; 20654  4eb90000400e  Libera a linha de paleta do objeto.
    jmp     oculta_sprite                           ; 2065A  4ef900004400
loc_20660:
    cmpi.b  #$1, $24(a6)                            ; 20660  0c2e00010024  duracao_do_passo
    bne.w   loc_20F7A                               ; 20666  66000912
    move.b  $8(a6), d0                              ; 2066A  102e0008  numero_do_slot
    lea.l   $c000.w, a5                             ; 2066E  4bf8c000  objetos
    move.w  #$ffd8, d7                              ; 20672  3e3cffd8
    cmp.b   $ed5c.w, d0                             ; 20676  b038ed5c  vaga_p1_esquerda
    beq.w   loc_2072E                               ; 2067A  670000b2
    move.w  #$28, d7                                ; 2067E  3e3c0028
    cmp.b   $ed5d.w, d0                             ; 20682  b038ed5d  vaga_p1_direita
    beq.w   loc_2072E                               ; 20686  670000a6
    lea.l   $c200.w, a5                             ; 2068A  4bf8c200  objeto_jogador2
    move.w  #$ffd8, d7                              ; 2068E  3e3cffd8
    cmp.b   $ed5e.w, d0                             ; 20692  b038ed5e  vaga_p2_esquerda
    beq.w   loc_2072E                               ; 20696  67000096
    move.w  #$28, d7                                ; 2069A  3e3c0028
    cmp.b   $ed5f.w, d0                             ; 2069E  b038ed5f  vaga_p2_direita
    beq.w   loc_2072E                               ; 206A2  6700008a
    moveq   #$0, d7                                 ; 206A6  7e00
    move.w  #$2, d0                                 ; 206A8  303c0002
    move.w  #$6, d3                                 ; 206AC  363c0006
    lea.l   $ed5c.w, a0                             ; 206B0  41f8ed5c  vaga_p1_esquerda
    lea.l   $c200.w, a3                             ; 206B4  47f8c200  objeto_jogador2
    lea.l   $c000.w, a5                             ; 206B8  4bf8c000  objetos
    cmpi.b  #$2, $1(a4)                             ; 206BC  0c2c00020001
    beq.b   loc_206D8                               ; 206C2  6714
    move.w  #$6, d0                                 ; 206C4  303c0006
    move.w  #$2, d3                                 ; 206C8  363c0002
    lea.l   $ed5e.w, a0                             ; 206CC  41f8ed5e  vaga_p2_esquerda
    lea.l   $c000.w, a3                             ; 206D0  47f8c000  objetos
    lea.l   $c200.w, a5                             ; 206D4  4bf8c200  objeto_jogador2
loc_206D8:
    tst.w   (a4, d0.w)                              ; 206D8  4a740000
    bmi.b   loc_206E6                               ; 206DC  6b08
    tst.b   (a0)+                                   ; 206DE  4a18
    beq.b   loc_2072E                               ; 206E0  674c
    tst.b   (a0)+                                   ; 206E2  4a18
    beq.b   loc_2072E                               ; 206E4  6748
loc_206E6:
    movea.l a3, a5                                  ; 206E6  2a4b
    move.w  $2c(a5), d1                             ; 206E8  322d002c
    sub.w   $2c(a6), d1                             ; 206EC  926e002c  x_base
    move.w  $30(a5), d2                             ; 206F0  342d0030
    sub.w   $30(a6), d2                             ; 206F4  946e0030  z_base
    move.l  (a4, d3.w), d0                          ; 206F8  20343000
    lea.l   $21012(pc), a1                          ; 206FC  43fa0914
    moveq   #$0, d3                                 ; 20700  7600
    move.b  $3d(a6), d3                             ; 20702  162e003d  temperamento
    add.w   d3, d3                                  ; 20706  d643
    add.b   $8(a6), d3                              ; 20708  d62e0008  numero_do_slot
    andi.w  #$e, d3                                 ; 2070C  0243000e
    move.w  (a1, d3.w), d3                          ; 20710  36313000
    sub.l   d0, d3                                  ; 20714  9680
    bcs.b   loc_2078C                               ; 20716  6574
    neg.w   d1                                      ; 20718  4441
    neg.w   d2                                      ; 2071A  4442
    cmpi.w  #$200, d3                               ; 2071C  0c430200
    bcc.b   loc_2078C                               ; 20720  646a
    clr.w   $44(a6)                                 ; 20722  426e0044  alvo_vel_x
    clr.w   $4a(a6)                                 ; 20726  426e004a  alvo_vel_z
    bra.w   loc_2084C                               ; 2072A  60000120
loc_2072E:
    move.w  $2c(a5), d1                             ; 2072E  322d002c
    add.w   d7, d1                                  ; 20732  d247
    sub.w   $2c(a6), d1                             ; 20734  926e002c  x_base
    move.w  $30(a5), d2                             ; 20738  342d0030
    tst.w   d7                                      ; 2073C  4a47
    bne.b   loc_20746                               ; 2073E  6606
    bset.b  #$7, $d(a6)                             ; 20740  08ee0007000d
loc_20746:
    sub.w   $30(a6), d2                             ; 20746  946e0030  z_base
    move.w  d2, d3                                  ; 2074A  3602
    bpl.b   loc_20750                               ; 2074C  6a02
    neg.w   d3                                      ; 2074E  4443
loc_20750:
    cmpi.w  #$3, d3                                 ; 20750  0c430003
    bcc.b   loc_2078C                               ; 20754  6436
    tst.w   d7                                      ; 20756  4a47
    beq.b   loc_2078C                               ; 20758  6732
    bpl.b   loc_20762                               ; 2075A  6a06
    move.w  d1, d3                                  ; 2075C  3601
    bmi.b   loc_2078C                               ; 2075E  6b2c
    bra.b   loc_20768                               ; 20760  6006
loc_20762:
    move.w  d1, d3                                  ; 20762  3601
    bpl.b   loc_2078C                               ; 20764  6a26
    neg.w   d3                                      ; 20766  4443
loc_20768:
    cmpi.w  #$60, d3                                ; 20768  0c430060
    bcs.b   loc_2078C                               ; 2076C  651e
    tst.b   $64(a6)                                 ; 2076E  4a2e0064  espera
    bne.b   loc_2078C                               ; 20772  6618
    move.w  $ed32.w, d4                             ; 20774  3838ed32  camera_x
    addi.w  #$a0, d4                                ; 20778  064400a0
    sub.w   $2c(a6), d4                             ; 2077C  986e002c  x_base
    bpl.b   loc_20784                               ; 20780  6a02
    neg.w   d4                                      ; 20782  4444
loc_20784:
    cmpi.w  #$80, d4                                ; 20784  0c440080
    bcs.w   loc_20928                               ; 20788  6500019e
loc_2078C:
    moveq   #$0, d6                                 ; 2078C  7c00
    tst.w   d7                                      ; 2078E  4a47
    bmi.b   loc_20798                               ; 20790  6b06
    bne.b   loc_207A4                               ; 20792  6610
    tst.w   d1                                      ; 20794  4a41
    bpl.b   loc_207A4                               ; 20796  6a0c
loc_20798:
    bsr.b   sub_207B6                               ; 20798  611c
    tst.w   d0                                      ; 2079A  4a40
    bmi.w   loc_20912                               ; 2079C  6b000174
    bra.w   loc_2084C                               ; 207A0  600000aa
loc_207A4:
    neg.w   d1                                      ; 207A4  4441
    bsr.b   sub_207B6                               ; 207A6  610e
    tst.w   d0                                      ; 207A8  4a40
    bmi.w   loc_20912                               ; 207AA  6b000166
    neg.w   $44(a6)                                 ; 207AE  446e0044  alvo_vel_x
    bra.w   loc_2084C                               ; 207B2  60000098

; --------------------------------------------------------------------------------
sub_207B6:
    tst.w   d1                                      ; 207B6  4a41
    bpl.b   sub_20800                               ; 207B8  6a46
    tst.b   $64(a6)                                 ; 207BA  4a2e0064  espera
    beq.b   loc_207CA                               ; 207BE  670a
    bsr.w   sub_20800                               ; 207C0  6100003e
    neg.w   $44(a6)                                 ; 207C4  446e0044  alvo_vel_x
    rts                                             ; 207C8  4e75
loc_207CA:
    neg.w   d1                                      ; 207CA  4441
    cmpi.w  #$10, d1                                ; 207CC  0c410010
    bcc.b   loc_207E0                               ; 207D0  640e
    tst.w   d7                                      ; 207D2  4a47
    beq.b   loc_207E0                               ; 207D4  670a
    tst.w   d2                                      ; 207D6  4a42
    beq.b   sub_20800                               ; 207D8  6726
    bset.b  #$1, d6                                 ; 207DA  08c60001
    bra.b   loc_20804                               ; 207DE  6024
loc_207E0:
    bset.b  #$1, d6                                 ; 207E0  08c60001
    move.w  d2, d3                                  ; 207E4  3602
    bpl.b   loc_207EA                               ; 207E6  6a02
    neg.w   d3                                      ; 207E8  4443
loc_207EA:
    tst.b   d7                                      ; 207EA  4a07
    beq.b   loc_20804                               ; 207EC  6716
    cmpi.w  #$10, d3                                ; 207EE  0c430010
    bcs.b   loc_207FC                               ; 207F2  6508
    cmpi.w  #$80, d1                                ; 207F4  0c410080
    bcc.b   loc_20848                               ; 207F8  644e
    bra.b   loc_20814                               ; 207FA  6018
loc_207FC:
    neg.w   d2                                      ; 207FC  4442
    bra.b   loc_20808                               ; 207FE  6008

; --------------------------------------------------------------------------------
sub_20800:
    bset.b  #$0, d6                                 ; 20800  08c60000
loc_20804:
    tst.w   d2                                      ; 20804  4a42
    beq.b   loc_20814                               ; 20806  670c
loc_20808:
    bpl.b   loc_20810                               ; 20808  6a06
    bset.b  #$2, d6                                 ; 2080A  08c60002
    bra.b   loc_20814                               ; 2080E  6004
loc_20810:
    bset.b  #$3, d6                                 ; 20810  08c60003
loc_20814:
    lea.l   $198a4.l, a0                            ; 20814  41f9000198a4
    andi.w  #$f, d6                                 ; 2081A  0246000f
    add.w   d6, d6                                  ; 2081E  dc46
    add.w   d6, d6                                  ; 20820  dc46
    adda.w  d6, a0                                  ; 20822  d0c6
    move.w  (a0)+, d0                               ; 20824  3018
    move.w  (a0)+, d6                               ; 20826  3c18
    btst.b  #$3, $0(a6)                             ; 20828  082e00030000  flags
    bne.b   loc_20838                               ; 2082E  6608
    add.w   d0, d0                                  ; 20830  d040
    add.w   d0, d0                                  ; 20832  d040
    add.w   d6, d6                                  ; 20834  dc46
    add.w   d6, d6                                  ; 20836  dc46
loc_20838:
    add.w   d0, d0                                  ; 20838  d040
    add.w   d6, d6                                  ; 2083A  dc46
    move.w  d0, $44(a6)                             ; 2083C  3d400044  alvo_vel_x
    move.w  d6, $4a(a6)                             ; 20840  3d46004a  alvo_vel_z
    moveq   #$0, d0                                 ; 20844  7000
    rts                                             ; 20846  4e75
loc_20848:
    moveq   #$ff, d0                                ; 20848  70ff
    rts                                             ; 2084A  4e75
loc_2084C:
    move.b  $58(a6), d0                             ; 2084C  102e0058  colisao
    andi.w  #$c0, d0                                ; 20850  024000c0
    beq.b   loc_20870                               ; 20854  671a
    move.w  $40(a6), d1                             ; 20856  322e0040  vel_x
    btst.b  #$6, d0                                 ; 2085A  08000006
    bne.b   loc_20862                               ; 2085E  6602
    neg.w   d1                                      ; 20860  4441
loc_20862:
    tst.w   d1                                      ; 20862  4a41
    bmi.b   loc_20870                               ; 20864  6b0a
    cmpi.w  #$41, $66(a6)                           ; 20866  0c6e00410066  altura_do_degrau
    bcs.w   loc_20A36                               ; 2086C  650001c8
loc_20870:
    moveq   #$0, d1                                 ; 20870  7200
    move.w  $2c(a5), d0                             ; 20872  302d002c
    sub.w   $2c(a6), d0                             ; 20876  906e002c  x_base
    beq.b   loc_2089E                               ; 2087A  6722
    tst.w   d0                                      ; 2087C  4a40
    bpl.b   loc_20890                               ; 2087E  6a10
    bset.b  #$7, $c(a6)                             ; 20880  08ee0007000c  direcao(b7)/costas(b4)
    tst.w   $44(a6)                                 ; 20886  4a6e0044  alvo_vel_x
    bmi.b   loc_2089E                               ; 2088A  6b12
    moveq   #$1, d1                                 ; 2088C  7201
    bra.b   loc_2089E                               ; 2088E  600e
loc_20890:
    bclr.b  #$7, $c(a6)                             ; 20890  08ae0007000c  direcao(b7)/costas(b4)
    tst.w   $44(a6)                                 ; 20896  4a6e0044  alvo_vel_x
    bpl.b   loc_2089E                               ; 2089A  6a02
    moveq   #$1, d1                                 ; 2089C  7201
loc_2089E:
    bset.b  #$4, $c(a6)                             ; 2089E  08ee0004000c  direcao(b7)/costas(b4)
    move.w  $30(a5), d0                             ; 208A4  302d0030
    addq.w  #$4, d0                                 ; 208A8  5840
    sub.w   $30(a6), d0                             ; 208AA  906e0030  z_base
    bpl.b   loc_208B6                               ; 208AE  6a06
    bclr.b  #$4, $c(a6)                             ; 208B0  08ae0004000c  direcao(b7)/costas(b4)
loc_208B6:
    btst.b  #$4, $c(a6)                             ; 208B6  082e0004000c  direcao(b7)/costas(b4)
    beq.b   loc_208D2                               ; 208BC  6714
    lea.l   $21136(pc), a0                          ; 208BE  41fa0876  script_21136
    tst.w   $4a(a6)                                 ; 208C2  4a6e004a  alvo_vel_z
    bmi.b   loc_208CC                               ; 208C6  6b04
    tst.w   d1                                      ; 208C8  4a41
    beq.b   loc_208E4                               ; 208CA  6718
loc_208CC:
    lea.l   $2118a(pc), a0                          ; 208CC  41fa08bc  script_2118A
    bra.b   loc_208E4                               ; 208D0  6012
loc_208D2:
    lea.l   $211de(pc), a0                          ; 208D2  41fa090a  script_211DE
    tst.w   $4a(a6)                                 ; 208D6  4a6e004a  alvo_vel_z
    bpl.b   loc_208E0                               ; 208DA  6a04
    tst.w   d1                                      ; 208DC  4a41
    beq.b   loc_208E4                               ; 208DE  6704
loc_208E0:
    lea.l   $21232(pc), a0                          ; 208E0  41fa0950  script_21232
loc_208E4:
    cmp.b   $25(a6), d1                             ; 208E4  b22e0025
    beq.b   loc_208F2                               ; 208E8  6708
    neg.b   $23(a6)                                 ; 208EA  442e0023  passo_do_script
    addq.b  #$5, $23(a6)                            ; 208EE  5a2e0023  passo_do_script
loc_208F2:
    move.b  d1, $25(a6)                             ; 208F2  1d410025
    move.l  a0, $28(a6)                             ; 208F6  2d480028  script
    tst.w   $44(a6)                                 ; 208FA  4a6e0044  alvo_vel_x
    bne.w   loc_20F7A                               ; 208FE  6600067a
    tst.w   $4a(a6)                                 ; 20902  4a6e004a  alvo_vel_z
    bne.w   loc_20F7A                               ; 20906  66000672
    addq.b  #$1, $24(a6)                            ; 2090A  522e0024  duracao_do_passo
    bra.w   loc_20F7A                               ; 2090E  6000066a
loc_20912:
    clr.b   $3c(a6)                                 ; 20912  422e003c
    move.w  #$20, d0                                ; 20916  303c0020
    neg.w   d7                                      ; 2091A  4447
    move.w  #$300, $44(a6)                          ; 2091C  3d7c03000044  alvo_vel_x
    lea.l   $21286(pc), a0                          ; 20922  41fa0962  script_21286
    bra.b   loc_2093C                               ; 20926  6014
loc_20928:
    move.b  #$1, $3c(a6)                            ; 20928  1d7c0001003c
    move.w  #$ffa0, d0                              ; 2092E  303cffa0
    move.w  #$400, $44(a6)                          ; 20932  3d7c04000044  alvo_vel_x
    lea.l   $212da(pc), a0                          ; 20938  41fa09a0  script_212DA
loc_2093C:
    move.l  a0, $28(a6)                             ; 2093C  2d480028  script
    bclr.b  #$7, $c(a6)                             ; 20940  08ae0007000c  direcao(b7)/costas(b4)
    move.w  #$80, $42(a6)                           ; 20946  3d7c00800042  acel_x
    tst.w   d7                                      ; 2094C  4a47
    bmi.b   loc_2095C                               ; 2094E  6b0c
    bset.b  #$7, $c(a6)                             ; 20950  08ee0007000c  direcao(b7)/costas(b4)
    neg.w   $44(a6)                                 ; 20956  446e0044  alvo_vel_x
    neg.w   d0                                      ; 2095A  4440
loc_2095C:
    add.w   $2c(a5), d0                             ; 2095C  d06d002c
    move.w  d0, $3a(a6)                             ; 20960  3d40003a
    move.b  #$2, $22(a6)                            ; 20964  1d7c00020022  estado
    moveq   #$0, d0                                 ; 2096A  7000
    move.w  d0, $46(a6)                             ; 2096C  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 20970  3d40004a  alvo_vel_z
    move.b  d0, $23(a6)                             ; 20974  1d400023  passo_do_script
    move.b  #$1, $24(a6)                            ; 20978  1d7c00010024  duracao_do_passo

; --------------------------------------------------------------------------------
maca_4_estado_02_investida:
    move.w  $3a(a6), d0                             ; 2097E  302e003a
    sub.w   $2c(a6), d0                             ; 20982  906e002c  x_base
    tst.w   $44(a6)                                 ; 20986  4a6e0044  alvo_vel_x
    bmi.b   loc_20992                               ; 2098A  6b06
    tst.w   d0                                      ; 2098C  4a40
    bpl.b   loc_20996                               ; 2098E  6a06
    bra.b   loc_209B6                               ; 20990  6024
loc_20992:
    tst.w   d0                                      ; 20992  4a40
    bpl.b   loc_209B6                               ; 20994  6a20
loc_20996:
    move.b  $58(a6), d0                             ; 20996  102e0058  colisao
    andi.w  #$c0, d0                                ; 2099A  024000c0
    beq.w   loc_20F7A                               ; 2099E  670005da
    cmpi.w  #$41, $66(a6)                           ; 209A2  0c6e00410066  altura_do_degrau
    bcs.w   loc_20A36                               ; 209A8  6500008c
    move.b  #$1e, $64(a6)                           ; 209AC  1d7c001e0064  espera
    bra.w   loc_205D0                               ; 209B2  6000fc1c
loc_209B6:
    tst.b   $3c(a6)                                 ; 209B6  4a2e003c
    bne.b   loc_209C0                               ; 209BA  6604
    bra.w   loc_205D0                               ; 209BC  6000fc12
loc_209C0:
    move.b  #$3, $22(a6)                            ; 209C0  1d7c00030022  estado
    move.w  #$fd00, $4c(a6)                         ; 209C6  3d7cfd00004c  vel_y
    clr.b   $23(a6)                                 ; 209CC  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 209D0  1d7c00010024  duracao_do_passo
    lea.l   $21596(pc), a0                          ; 209D6  41fa0bbe  script_21596
    move.l  a0, $28(a6)                             ; 209DA  2d480028  script
    bclr.b  #$4, $58(a6)                            ; 209DE  08ae00040058  colisao
    clr.b   $25(a6)                                 ; 209E4  422e0025

; --------------------------------------------------------------------------------
maca_4_estado_03_salto_da_investida:
    btst.b  #$4, $58(a6)                            ; 209E8  082e00040058  colisao
    bne.b   loc_20A18                               ; 209EE  6628
    tst.b   $25(a6)                                 ; 209F0  4a2e0025
    bne.b   loc_20A10                               ; 209F4  661a
    move.b  $58(a6), d0                             ; 209F6  102e0058  colisao
    andi.w  #$c0, d0                                ; 209FA  024000c0
    bne.b   loc_20A10                               ; 209FE  6610
    moveq   #$1, d5                                 ; 20A00  7a01
    move.l  a5, -(a7)                               ; 20A02  2f0d
    moveq   #$0, d0                                 ; 20A04  7000
    movea.l (a7)+, a5                               ; 20A06  2a5f
    tst.b   d0                                      ; 20A08  4a00
    beq.w   loc_20F7A                               ; 20A0A  6700056e
    bra.b   loc_20A18                               ; 20A0E  6008
loc_20A10:
    clr.w   $40(a6)                                 ; 20A10  426e0040  vel_x
    clr.w   $44(a6)                                 ; 20A14  426e0044  alvo_vel_x
loc_20A18:
    move.b  #$80, d6                                ; 20A18  1c3c0080
    moveq   #$0, d7                                 ; 20A1C  7e00
    tst.w   $44(a6)                                 ; 20A1E  4a6e0044  alvo_vel_x
    bmi.w   loc_205D0                               ; 20A22  6b00fbac
    move.b  #$40, d6                                ; 20A26  1c3c0040
    bra.w   loc_205D0                               ; 20A2A  6000fba4

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_20A2E:
    move.b  #$5, $22(a6)                            ; 20A2E  1d7c00050022  estado
    bra.b   loc_20A3C                               ; 20A34  6006
loc_20A36:
    move.b  #$4, $22(a6)                            ; 20A36  1d7c00040022  estado
loc_20A3C:
    lea.l   $215ae(pc), a0                          ; 20A3C  41fa0b70  script_215AE
    move.l  a0, $28(a6)                             ; 20A40  2d480028  script
    move.b  #$7, $24(a6)                            ; 20A44  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 20A4A  7000
    move.b  d0, $23(a6)                             ; 20A4C  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 20A50  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 20A54  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 20A58  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 20A5C  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 20A60  3d40004a  alvo_vel_z
    move.w  #$10, $42(a6)                           ; 20A64  3d7c00100042  acel_x
    bclr.b  #$4, $58(a6)                            ; 20A6A  08ae00040058  colisao

; --------------------------------------------------------------------------------
maca_4_estado_04_salto_de_degrau:
    cmpi.b  #$1, $23(a6)                            ; 20A70  0c2e00010023  passo_do_script
    bcs.w   loc_20F7A                               ; 20A76  65000502
    bne.b   loc_20AA0                               ; 20A7A  6624
    cmpi.b  #$1, $24(a6)                            ; 20A7C  0c2e00010024  duracao_do_passo
    bne.w   loc_20F7A                               ; 20A82  660004f6
    move.w  #$fa00, d0                              ; 20A86  303cfa00
    cmpi.b  #$4, $22(a6)                            ; 20A8A  0c2e00040022  estado
    beq.b   loc_20A96                               ; 20A90  6704
    move.w  #$f800, d0                              ; 20A92  303cf800
loc_20A96:
    move.w  d0, $4c(a6)                             ; 20A96  3d40004c  vel_y
    bclr.b  #$4, $58(a6)                            ; 20A9A  08ae00040058  colisao
loc_20AA0:
    btst.b  #$4, $58(a6)                            ; 20AA0  082e00040058  colisao
    bne.b   loc_20AD6                               ; 20AA6  662e
    move.b  #$ff, $24(a6)                           ; 20AA8  1d7c00ff0024  duracao_do_passo
    move.b  #$2, $23(a6)                            ; 20AAE  1d7c00020023  passo_do_script
    tst.b   $4c(a6)                                 ; 20AB4  4a2e004c  vel_y
    bmi.b   loc_20AC0                               ; 20AB8  6b06
    move.b  #$3, $23(a6)                            ; 20ABA  1d7c00030023  passo_do_script
loc_20AC0:
    move.w  #$ff00, d1                              ; 20AC0  323cff00
    btst.b  #$7, $c(a6)                             ; 20AC4  082e0007000c  direcao(b7)/costas(b4)
    bne.b   loc_20ACE                               ; 20ACA  6602
    neg.w   d1                                      ; 20ACC  4441
loc_20ACE:
    move.w  d1, $44(a6)                             ; 20ACE  3d410044  alvo_vel_x
    bra.w   loc_20F7A                               ; 20AD2  600004a6
loc_20AD6:
    cmpi.b  #$4, $23(a6)                            ; 20AD6  0c2e00040023  passo_do_script
    beq.b   loc_20B06                               ; 20ADC  6728
    move.b  #$4, $22(a6)                            ; 20ADE  1d7c00040022  estado
    lea.l   $215ae(pc), a0                          ; 20AE4  41fa0ac8  script_215AE
    move.l  a0, $28(a6)                             ; 20AE8  2d480028  script
    move.b  #$4, $23(a6)                            ; 20AEC  1d7c00040023  passo_do_script
    move.b  #$7, $24(a6)                            ; 20AF2  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 20AF8  7000
    move.w  d0, $40(a6)                             ; 20AFA  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 20AFE  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 20B02  3d400044  alvo_vel_x
loc_20B06:
    cmpi.b  #$1, $24(a6)                            ; 20B06  0c2e00010024  duracao_do_passo
    beq.w   loc_2053E                               ; 20B0C  6700fa30
    bra.w   loc_20F7A                               ; 20B10  60000468
loc_20B14:
    move.b  #$19, $22(a6)                           ; 20B14  1d7c00190022  estado
    lea.l   $215f6(pc), a0                          ; 20B1A  41fa0ada  script_215F6
    move.l  a0, $28(a6)                             ; 20B1E  2d480028  script
    move.b  #$1, $24(a6)                            ; 20B22  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 20B28  7000
    move.b  d0, $23(a6)                             ; 20B2A  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 20B2E  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 20B32  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 20B36  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 20B3A  3d400046  vel_z
    move.w  d0, $48(a6)                             ; 20B3E  3d400048  acel_z
    move.w  d0, $4a(a6)                             ; 20B42  3d40004a  alvo_vel_z

; --------------------------------------------------------------------------------
maca_4_estado_25_pulo_contra_montado:
    cmpi.b  #$1, $23(a6)                            ; 20B46  0c2e00010023  passo_do_script
    bcs.w   loc_20F7A                               ; 20B4C  6500042c
    bne.b   loc_20B68                               ; 20B50  6616
    cmpi.b  #$1, $24(a6)                            ; 20B52  0c2e00010024  duracao_do_passo
    bne.w   loc_20F7A                               ; 20B58  66000420
    move.w  #$fc00, $4c(a6)                         ; 20B5C  3d7cfc00004c  vel_y
    bclr.b  #$4, $58(a6)                            ; 20B62  08ae00040058  colisao
loc_20B68:
    btst.b  #$4, $58(a6)                            ; 20B68  082e00040058  colisao
    bne.w   loc_2053E                               ; 20B6E  6600f9ce
    bra.w   loc_20F7A                               ; 20B72  60000406

; --------------------------------------------------------------------------------
maca_4_estado_26_sem_uso:
    move.w  $ec2a.w, d0                             ; 20B76  3038ec2a  contador_de_quadros
    andi.w  #$7, d0                                 ; 20B7A  02400007
    cmp.b   $f(a6), d0                              ; 20B7E  b02e000f  fase_de_decisao
    beq.b   loc_20B88                               ; 20B82  6704
    moveq   #$ff, d3                                ; 20B84  76ff
    rts                                             ; 20B86  4e75
loc_20B88:
    lea.l   $210ba(pc), a1                          ; 20B88  43fa0530  tabela_de_alcance_dos_golpes_maca_4
    jmp     ia_escolhe_ataque                       ; 20B8C  4ef90000a95a
loc_20B92:
    move.b  $3d(a6), d0                             ; 20B92  102e003d  temperamento
    andi.b  #$3, d0                                 ; 20B96  02000003
    bne.b   loc_20BA4                               ; 20B9A  6608
    tst.b   $1(a5)                                  ; 20B9C  4a2d0001
    bne.w   loc_20B14                               ; 20BA0  6600ff72
loc_20BA4:
    lea.l   $210d6(pc), a0                          ; 20BA4  41fa0530  tabela_de_golpes_maca_4
    add.w   d3, d3                                  ; 20BA8  d643
    add.w   d3, d3                                  ; 20BAA  d643
    movea.l (a0, d3.w), a0                          ; 20BAC  20703000
    jmp     (a0)                                    ; 20BB0  4ed0

; --------------------------------------------------------------------------------
maca_4_golpe_0:
    cmpi.b  #$11, $22(a6)                           ; 20BB2  0c2e00110022  estado
    beq.b   maca_4_golpe_1                          ; 20BB8  670c
    move.b  #$10, $22(a6)                           ; 20BBA  1d7c00100022  estado
    lea.l   $2132e(pc), a0                          ; 20BC0  41fa076c  script_2132E
    bra.b   loc_20BEE                               ; 20BC4  6028

; --------------------------------------------------------------------------------
maca_4_golpe_1:
    move.b  #$12, $22(a6)                           ; 20BC6  1d7c00120022  estado
    lea.l   $21492(pc), a0                          ; 20BCC  41fa08c4  script_21492
    bra.b   loc_20BEE                               ; 20BD0  601c

; --------------------------------------------------------------------------------
maca_4_golpe_2:
    move.b  #$15, $22(a6)                           ; 20BD2  1d7c00150022  estado
    lea.l   $214fc(pc), a0                          ; 20BD8  41fa0922  script_214FC
    bra.b   loc_20BEE                               ; 20BDC  6010

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_20BDE:
    move.b  #$18, $22(a6)                           ; 20BDE  1d7c00180022  estado
    bchg.b  #$7, $c(a6)                             ; 20BE4  086e0007000c  direcao(b7)/costas(b4)
    lea.l   $2158e(pc), a0                          ; 20BEA  41fa09a2
loc_20BEE:
    move.l  a0, $28(a6)                             ; 20BEE  2d480028  script
    move.b  #$1, $24(a6)                            ; 20BF2  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 20BF8  7000
    move.b  d0, $23(a6)                             ; 20BFA  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 20BFE  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 20C02  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 20C06  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 20C0A  3d400046  vel_z
    move.w  d0, $48(a6)                             ; 20C0E  3d400048  acel_z
    move.w  d0, $4a(a6)                             ; 20C12  3d40004a  alvo_vel_z
    move.b  #$98, $3e(a6)                           ; 20C16  1d7c0098003e  som_do_golpe

; --------------------------------------------------------------------------------
maca_4_estado_16_ataque_1:
    tst.b   $23(a6)                                 ; 20C1C  4a2e0023  passo_do_script
    bne.w   loc_20F7A                               ; 20C20  66000358
    cmpi.b  #$2, $24(a6)                            ; 20C24  0c2e00020024  duracao_do_passo
    bcs.w   loc_20F7A                               ; 20C2A  6500034e
    beq.w   loc_2053E                               ; 20C2E  6700f90e
    bsr.w   maca_4_estado_26_sem_uso                ; 20C32  6100ff42
    tst.w   d3                                      ; 20C36  4a43
    bpl.w   loc_20B92                               ; 20C38  6a00ff58
    bra.w   loc_20F7A                               ; 20C3C  6000033c

; --------------------------------------------------------------------------------
maca_4_reacao_00:
    cmpi.b  #$2, $7b(a6)                            ; 20C40  0c2e0002007b  vulnerabilidade
    bcc.w   maca_4_reacao_04                        ; 20C46  640000a0
    tst.b   $70(a6)                                 ; 20C4A  4a2e0070  energia
    beq.w   maca_4_reacao_04                        ; 20C4E  67000098
    moveq   #$93, d0                                ; 20C52  7093
    tst.b   $7b(a6)                                 ; 20C54  4a2e007b  vulnerabilidade
    bne.b   maca_4_reacao_01                        ; 20C58  660c
    move.b  #$6, $22(a6)                            ; 20C5A  1d7c00060022  estado
    lea.l   $21670(pc), a0                          ; 20C60  41fa0a0e  script_21670
    bra.b   loc_20C94                               ; 20C64  602e

; --------------------------------------------------------------------------------
maca_4_reacao_01:
    moveq   #$93, d0                                ; 20C66  7093
    move.b  #$2, $79(a6)                            ; 20C68  1d7c00020079  golpe_recebido
    move.b  #$7, $22(a6)                            ; 20C6E  1d7c00070022  estado
    lea.l   $216a0(pc), a0                          ; 20C74  41fa0a2a  script_216A0
    bra.b   loc_20C94                               ; 20C78  601a

; --------------------------------------------------------------------------------
maca_4_reacao_02:
    moveq   #$94, d0                                ; 20C7A  7094
    move.b  #$8, $22(a6)                            ; 20C7C  1d7c00080022  estado
    lea.l   $216d0(pc), a0                          ; 20C82  41fa0a4c  script_216D0
    bra.b   loc_20C94                               ; 20C86  600c

; --------------------------------------------------------------------------------
maca_4_reacao_03:
    moveq   #$94, d0                                ; 20C88  7094
    move.b  #$9, $22(a6)                            ; 20C8A  1d7c00090022  estado
    lea.l   $216d0(pc), a0                          ; 20C90  41fa0a3e  script_216D0
loc_20C94:
    move.b  $79(a6), $7b(a6)                        ; 20C94  1d6e0079007b  golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                 ; 20C9A  422e0079  golpe_recebido
    move.l  a0, $28(a6)                             ; 20C9E  2d480028  script
    jsr     toca_som                                ; 20CA2  4eb900003616  Poe o comando D0 na fila $EC40.
    clr.b   $23(a6)                                 ; 20CA8  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 20CAC  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 20CB2  7000
    move.w  d0, $40(a6)                             ; 20CB4  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 20CB8  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 20CBC  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 20CC0  3d40004a  alvo_vel_z
    move.b  $7a(a6), d0                             ; 20CC4  102e007a
    jmp     desconta_energia                        ; 20CC8  4ef90000c726

; --------------------------------------------------------------------------------
maca_4_estado_06_atingido_1:
    tst.b   $23(a6)                                 ; 20CCE  4a2e0023  passo_do_script
    bne.w   loc_20F7A                               ; 20CD2  660002a6
    cmpi.b  #$2, $24(a6)                            ; 20CD6  0c2e00020024  duracao_do_passo
    bne.w   loc_20F7A                               ; 20CDC  6600029c
    clr.b   $7b(a6)                                 ; 20CE0  422e007b  vulnerabilidade
    bra.w   loc_2053E                               ; 20CE4  6000f858

; --------------------------------------------------------------------------------
maca_4_reacao_04:
    move.b  #$ff, $79(a6)                           ; 20CE8  1d7c00ff0079  golpe_recebido
    move.b  #$a, $22(a6)                            ; 20CEE  1d7c000a0022  estado
    lea.l   $216f4(pc), a0                          ; 20CF4  41fa09fe  script_216F4
    bra.b   loc_20D0A                               ; 20CF8  6010

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_20CFA:
    move.b  #$ff, $79(a6)                           ; 20CFA  1d7c00ff0079  golpe_recebido
    move.b  #$b, $22(a6)                            ; 20D00  1d7c000b0022  estado
    lea.l   $216f4(pc), a0                          ; 20D06  41fa09ec  script_216F4
loc_20D0A:
    move.b  $79(a6), $7b(a6)                        ; 20D0A  1d6e0079007b  golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                 ; 20D10  422e0079  golpe_recebido
    move.l  a0, $28(a6)                             ; 20D14  2d480028  script
    clr.b   $23(a6)                                 ; 20D18  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 20D1C  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 20D22  7000
    move.w  d0, $46(a6)                             ; 20D24  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 20D28  3d40004a  alvo_vel_z
    move.w  #$fd00, d1                              ; 20D2C  323cfd00
    btst.b  #$7, $c(a6)                             ; 20D30  082e0007000c  direcao(b7)/costas(b4)
    beq.b   loc_20D3A                               ; 20D36  6702
    neg.w   d1                                      ; 20D38  4441
loc_20D3A:
    move.w  #$fc00, $4c(a6)                         ; 20D3A  3d7cfc00004c  vel_y
    move.w  d1, $40(a6)                             ; 20D40  3d410040  vel_x
    move.w  d1, $44(a6)                             ; 20D44  3d410044  alvo_vel_x
    bclr.b  #$4, $58(a6)                            ; 20D48  08ae00040058  colisao
    move.b  $7a(a6), d0                             ; 20D4E  102e007a
    jsr     desconta_energia                        ; 20D52  4eb90000c726  Desconta D0 da energia +$70.
    moveq   #$95, d0                                ; 20D58  7095
    jsr     toca_som                                ; 20D5A  4eb900003616  Poe o comando D0 na fila $EC40.
    tst.b   $70(a6)                                 ; 20D60  4a2e0070  energia
    bne.b   loc_20D70                               ; 20D64  660a
    moveq   #$1, d1                                 ; 20D66  7201
    jsr     sub_195E2                               ; 20D68  4eb9000195e2
    moveq   #$53, d0                                ; 20D6E  7053
loc_20D70:
    jmp     toca_som                                ; 20D70  4ef900003616

; --------------------------------------------------------------------------------
maca_4_estado_10_derrubado_1:
    btst.b  #$4, $58(a6)                            ; 20D76  082e00040058  colisao
    bne.w   loc_20E2A                               ; 20D7C  660000ac
    bra.w   loc_20F7A                               ; 20D80  600001f8

; --------------------------------------------------------------------------------
maca_4_reacao_06:
    move.b  #$ff, $7b(a6)                           ; 20D84  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 20D8A  422e0079  golpe_recebido
    move.b  #$c, $22(a6)                            ; 20D8E  1d7c000c0022  estado
    lea.l   $2173c(pc), a0                          ; 20D94  41fa09a6  script_2173C
    move.l  a0, $28(a6)                             ; 20D98  2d480028  script
    clr.b   $23(a6)                                 ; 20D9C  422e0023  passo_do_script
    move.b  #$d, $24(a6)                            ; 20DA0  1d7c000d0024  duracao_do_passo
    moveq   #$0, d0                                 ; 20DA6  7000
    move.w  d0, $40(a6)                             ; 20DA8  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 20DAC  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 20DB0  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 20DB4  3d40004a  alvo_vel_z
    rts                                             ; 20DB8  4e75

; --------------------------------------------------------------------------------
maca_4_estado_12_arremessado:
    cmpi.b  #$4, $23(a6)                            ; 20DBA  0c2e00040023  passo_do_script
    beq.b   loc_20DFA                               ; 20DC0  6738
    bcs.w   loc_20F7A                               ; 20DC2  650001b6
    btst.b  #$4, $58(a6)                            ; 20DC6  082e00040058  colisao
    beq.w   loc_20F7A                               ; 20DCC  670001ac
    moveq   #$4, d0                                 ; 20DD0  7004
    jsr     desconta_energia                        ; 20DD2  4eb90000c726  Desconta D0 da energia +$70.
    bchg.b  #$7, $c(a6)                             ; 20DD8  086e0007000c  direcao(b7)/costas(b4)
    tst.b   $70(a6)                                 ; 20DDE  4a2e0070  energia
    bne.w   loc_20E2A                               ; 20DE2  66000046
    moveq   #$1, d1                                 ; 20DE6  7201
    jsr     sub_195E2                               ; 20DE8  4eb9000195e2
    moveq   #$53, d0                                ; 20DEE  7053
    jsr     toca_som                                ; 20DF0  4eb900003616  Poe o comando D0 na fila $EC40.
    bra.w   loc_20E2A                               ; 20DF6  60000032
loc_20DFA:
    move.w  #$ffe0, d0                              ; 20DFA  303cffe0
    move.w  #$fd00, d1                              ; 20DFE  323cfd00
    btst.b  #$7, $c(a6)                             ; 20E02  082e0007000c  direcao(b7)/costas(b4)
    beq.b   loc_20E0E                               ; 20E08  6704
    neg.w   d0                                      ; 20E0A  4440
    neg.w   d1                                      ; 20E0C  4441
loc_20E0E:
    add.w   d0, $10(a6)                             ; 20E0E  d16e0010  x
    subi.w  #$30, $18(a6)                           ; 20E12  046e00300018  y
    move.w  #$fe00, $4c(a6)                         ; 20E18  3d7cfe00004c  vel_y
    move.w  d1, $40(a6)                             ; 20E1E  3d410040  vel_x
    move.w  d1, $44(a6)                             ; 20E22  3d410044  alvo_vel_x
    bra.w   loc_20F7A                               ; 20E26  60000152
loc_20E2A:
    move.b  #$1, $eca5.w                            ; 20E2A  11fc0001eca5
    tst.b   $70(a6)                                 ; 20E30  4a2e0070  energia
    beq.w   sub_20E8E                               ; 20E34  67000058
    move.b  #$ff, $7b(a6)                           ; 20E38  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 20E3E  422e0079  golpe_recebido
    move.b  #$d, $22(a6)                            ; 20E42  1d7c000d0022  estado
    lea.l   $2179c(pc), a0                          ; 20E48  41fa0952  script_2179C
    move.l  a0, $28(a6)                             ; 20E4C  2d480028  script
    clr.b   $23(a6)                                 ; 20E50  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 20E54  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 20E5A  7000
    move.w  d0, $40(a6)                             ; 20E5C  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 20E60  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 20E64  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 20E68  3d40004a  alvo_vel_z
    moveq   #$97, d0                                ; 20E6C  7097
    jmp     toca_som                                ; 20E6E  4ef900003616

; --------------------------------------------------------------------------------
maca_4_estado_13_levantando:
    tst.b   $23(a6)                                 ; 20E74  4a2e0023  passo_do_script
    bne.w   loc_20F7A                               ; 20E78  66000100
    cmpi.b  #$2, $24(a6)                            ; 20E7C  0c2e00020024  duracao_do_passo
    bne.w   loc_20F7A                               ; 20E82  660000f6
    clr.b   $7b(a6)                                 ; 20E86  422e007b  vulnerabilidade
    bra.w   loc_2053E                               ; 20E8A  6000f6b2

; --------------------------------------------------------------------------------
sub_20E8E:
    move.b  #$ff, $7b(a6)                           ; 20E8E  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 20E94  422e0079  golpe_recebido
    move.b  #$e, $22(a6)                            ; 20E98  1d7c000e0022  estado
    lea.l   $217e4(pc), a0                          ; 20E9E  41fa0944  script_217E4
    move.l  a0, $28(a6)                             ; 20EA2  2d480028  script
    clr.b   $23(a6)                                 ; 20EA6  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 20EAA  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 20EB0  7000
    move.w  d0, $40(a6)                             ; 20EB2  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 20EB6  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 20EBA  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 20EBE  3d40004a  alvo_vel_z
    moveq   #$97, d0                                ; 20EC2  7097
    jmp     toca_som                                ; 20EC4  4ef900003616

; --------------------------------------------------------------------------------
maca_4_estado_14_morrendo:
    tst.b   $23(a6)                                 ; 20ECA  4a2e0023  passo_do_script
    beq.w   loc_20F7A                               ; 20ECE  670000aa
    bsr.b   sub_20ED6                               ; 20ED2  6102
    bra.b   maca_4_estado_15_sumindo                ; 20ED4  6046

; --------------------------------------------------------------------------------
sub_20ED6:
    move.b  #$ff, $7b(a6)                           ; 20ED6  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 20EDC  422e0079  golpe_recebido
    move.b  #$f, $22(a6)                            ; 20EE0  1d7c000f0022  estado
    lea.l   $21808(pc), a0                          ; 20EE6  41fa0920  script_21808
    move.l  a0, $28(a6)                             ; 20EEA  2d480028  script
    clr.b   $23(a6)                                 ; 20EEE  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 20EF2  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 20EF8  7000
    move.w  d0, $40(a6)                             ; 20EFA  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 20EFE  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 20F02  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 20F06  3d40004a  alvo_vel_z
    subq.w  #$1, $ed5a.w                            ; 20F0A  5378ed5a  inimigos_vivos
    move.b  $b(a6), $3f(a6)                         ; 20F0E  1d6e000b003f  paleta; variante
    move.b  #$1e, $26(a6)                           ; 20F14  1d7c001e0026  temporizador
    rts                                             ; 20F1A  4e75

; --------------------------------------------------------------------------------
maca_4_estado_15_sumindo:
    btst.b  #$3, $0(a6)                             ; 20F1C  082e00030000  flags
    beq.b   loc_20F66                               ; 20F22  6742
    tst.b   $26(a6)                                 ; 20F24  4a2e0026  temporizador
    beq.w   loc_20F7A                               ; 20F28  67000050
    subq.b  #$1, $26(a6)                            ; 20F2C  532e0026  temporizador
    bne.b   loc_20F42                               ; 20F30  6610
    move.b  #$97, $b(a6)                            ; 20F32  1d7c0097000b  paleta
    bsr.b   sub_20F56                               ; 20F38  611c
    move.b  $a(a6), $5d(a6)                         ; 20F3A  1d6e000a005d
    rts                                             ; 20F40  4e75
loc_20F42:
    move.b  $3f(a6), $b(a6)                         ; 20F42  1d6e003f000b  variante; paleta
    btst.b  #$0, $26(a6)                            ; 20F48  082e00000026  temporizador
    bne.b   sub_20F56                               ; 20F4E  6606
    move.b  #$0, $b(a6)                             ; 20F50  1d7c0000000b  paleta

; --------------------------------------------------------------------------------
sub_20F56:
    jsr     libera_paleta                           ; 20F56  4eb90000400e  Libera a linha de paleta do objeto.
    jsr     aloca_paleta                            ; 20F5C  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    bra.w   loc_20F7A                               ; 20F62  60000016
loc_20F66:
    clr.b   $7b(a6)                                 ; 20F66  422e007b  vulnerabilidade
    clr.w   $0(a6)                                  ; 20F6A  426e0000  flags
    jsr     libera_paleta                           ; 20F6E  4eb90000400e  Libera a linha de paleta do objeto.
    jmp     oculta_sprite                           ; 20F74  4ef900004400
loc_20F7A:
    jsr     acelera_x                               ; 20F7A  4eb9000045c4  Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z                               ; 20F80  4eb9000045d8  Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade                               ; 20F86  4eb900004626  Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao                         ; 20F8C  4eb90000458e  Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     colisao_cenario                         ; 20F92  4eb90000c42c  Compara com o mapa de alturas.
    jsr     ia_distancias                           ; 20F98  4eb90000ca6e  Distancia ao quadrado ate cada jogador e escolha do alvo.
    jsr     ia_montaria_livre                       ; 20F9E  4eb90000c924  Procura montaria sem dono mais proxima que o jogador.
    jsr     script_com_caixa_salvando               ; 20FA4  4eb90000bd54  Salva a posicao base e cai em $BD66.
    jsr     toca_som_do_golpe                       ; 20FAA  4eb90000a938  Toca +$3E no segundo passo do script.
    cmpi.b  #$17, $22(a6)                           ; 20FB0  0c2e00170022  estado
    beq.b   loc_20FDA                               ; 20FB6  6722
    jsr     sub_0ADB2                               ; 20FB8  4eb90000adb2
    tst.b   d0                                      ; 20FBE  4a00
    beq.b   loc_20FE8                               ; 20FC0  6726
    cmpi.b  #$10, $22(a6)                           ; 20FC2  0c2e00100022  estado
    bne.b   loc_20FDA                               ; 20FC8  6610
    move.b  #$11, $22(a6)                           ; 20FCA  1d7c00110022  estado
    lea.l   $213f8(pc), a0                          ; 20FD0  41fa0426  script_213F8
    move.l  a0, $28(a6)                             ; 20FD4  2d480028  script
    bra.b   loc_20FE8                               ; 20FD8  600e
loc_20FDA:
    cmpi.b  #$3, $22(a6)                            ; 20FDA  0c2e00030022  estado
    bne.b   loc_20FE8                               ; 20FE0  6606
    move.b  #$1, $25(a6)                            ; 20FE2  1d7c00010025
loc_20FE8:
    tst.w   $74(a6)                                 ; 20FE8  4a6e0074  parametro_de_aparicao
    beq.b   loc_20FF4                               ; 20FEC  6706
    jmp     oculta_sprite                           ; 20FEE  4ef900004400
loc_20FF4:
    jmp     desenha_base_centro                     ; 20FF4  4ef9000041fa
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 20FFA
    dc.w    $4E71,$4E71,$4E71,$4E71,$5100,$3100,$4100,$2100; 2100A
    dc.w    $0400,$3900,$2900,$4900                     ; 2101A

tabela_de_estados_maca_4:            ; 21022
    dc.l    maca_4_estado_00_parado                     ; [00] $2056A
    dc.l    maca_4_estado_01_perseguindo                ; [01] $205EA
    dc.l    maca_4_estado_02_investida                  ; [02] $2097E
    dc.l    maca_4_estado_03_salto_da_investida         ; [03] $209E8
    dc.l    maca_4_estado_04_salto_de_degrau            ; [04] $20A70
    dc.l    maca_4_estado_04_salto_de_degrau            ; [05] $20A70
    dc.l    maca_4_estado_06_atingido_1                 ; [06] $20CCE
    dc.l    maca_4_estado_06_atingido_1                 ; [07] $20CCE
    dc.l    maca_4_estado_06_atingido_1                 ; [08] $20CCE
    dc.l    maca_4_estado_06_atingido_1                 ; [09] $20CCE
    dc.l    maca_4_estado_10_derrubado_1                ; [10] $20D76
    dc.l    maca_4_estado_10_derrubado_1                ; [11] $20D76
    dc.l    maca_4_estado_12_arremessado                ; [12] $20DBA
    dc.l    maca_4_estado_13_levantando                 ; [13] $20E74
    dc.l    maca_4_estado_14_morrendo                   ; [14] $20ECA
    dc.l    maca_4_estado_15_sumindo                    ; [15] $20F1C
    dc.l    maca_4_estado_16_ataque_1                   ; [16] $20C1C
    dc.l    maca_4_estado_16_ataque_1                   ; [17] $20C1C
    dc.l    maca_4_estado_16_ataque_1                   ; [18] $20C1C
    dc.l    maca_4_estado_16_ataque_1                   ; [19] $20C1C
    dc.l    maca_4_estado_16_ataque_1                   ; [20] $20C1C
    dc.l    maca_4_estado_16_ataque_1                   ; [21] $20C1C
    dc.l    maca_4_estado_16_ataque_1                   ; [22] $20C1C
    dc.l    maca_4_estado_16_ataque_1                   ; [23] $20C1C
    dc.l    maca_4_estado_16_ataque_1                   ; [24] $20C1C
    dc.l    maca_4_estado_25_pulo_contra_montado        ; [25] $20B46
    dc.l    maca_4_estado_26_sem_uso                    ; [26] $20B76

tabela_de_reacoes_maca_4:            ; 2108E
    dc.l    maca_4_reacao_00                            ; [00] $20C40
    dc.l    maca_4_reacao_01                            ; [01] $20C66
    dc.l    maca_4_reacao_02                            ; [02] $20C7A
    dc.l    maca_4_reacao_03                            ; [03] $20C88
    dc.l    maca_4_reacao_04                            ; [04] $20CE8
    dc.l    maca_4_reacao_04                            ; [05] $20CE8
    dc.l    maca_4_reacao_06                            ; [06] $20D84
    dc.l    maca_4_reacao_06                            ; [07] $20D84
    dc.l    maca_4_reacao_06                            ; [08] $20D84
    dc.l    maca_4_reacao_06                            ; [09] $20D84
    dc.l    maca_4_reacao_06                            ; [10] $20D84
tabela_de_alcance_dos_golpes_maca_4:            ; 210BA
    dc.l    script_2132E                                ; [00] $2132E
    dc.l    script_21492                                ; [01] $21492
    dc.l    script_214FC                                ; [02] $214FC
    dc.l    script_214FC                                ; [03] $214FC
    dc.l    script_214FC                                ; [04] $214FC
    dc.l    script_214FC                                ; [05] $214FC
    dc.l    script_214FC                                ; [06] $214FC
tabela_de_golpes_maca_4:            ; 210D6
    dc.l    maca_4_golpe_0                              ; [00] $20BB2
    dc.l    maca_4_golpe_1                              ; [01] $20BC6
    dc.l    maca_4_golpe_2                              ; [02] $20BD2
    dc.l    maca_4_golpe_2                              ; [03] $20BD2
    dc.l    maca_4_golpe_2                              ; [04] $20BD2
    dc.l    maca_4_golpe_2                              ; [05] $20BD2
    dc.l    maca_4_golpe_2                              ; [06] $20BD2
    dc.w    $0000,$00FF,$0000,$0000                     ; 210F2

script_210FA:                    ; 210FA  script de 12 bytes por passo, 2 passos
    dc.w    2
    ; dur  16  flags 1  dx    2  dy    2  quadro  985   caixa [-15, 3, -58, -4]
    ; dur  32  flags 1  dx    4  dy    2  quadro  986   caixa [-19, -1, -58, -4]
    dc.b    $10,$01,$00,$02,$00,$02,$F1,$03,$C6,$FC,$03,$D9
    dc.b    $20,$01,$00,$04,$00,$02,$ED,$FF,$C6,$FC,$03,$DA
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 21114

script_2111E:                    ; 2111E  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur  16  flags 1  dx    2  dy    2  quadro  985   caixa [-2, -2, -4, -4]
    dc.b    $10,$01,$00,$02,$00,$02,$FE,$FE,$FC,$FC,$03,$D9
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2112C

script_21136:                    ; 21136  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   6  flags 1  dx    7  dy   11  quadro  960   caixa [-25, -7, -76, -22]
    ; dur   6  flags 1  dx    7  dy   11  quadro  961   caixa [-25, -7, -76, -22]
    ; dur   6  flags 1  dx    7  dy   11  quadro  962   caixa [-25, -7, -76, -22]
    ; dur   6  flags 1  dx    7  dy   11  quadro  963   caixa [-25, -7, -76, -22]
    ; dur   6  flags 1  dx    7  dy   11  quadro  964   caixa [-25, -7, -76, -22]
    ; dur   6  flags 1  dx    7  dy   11  quadro  965   caixa [-25, -7, -76, -22]
    dc.b    $06,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C0
    dc.b    $06,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C1
    dc.b    $06,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C2
    dc.b    $06,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C3
    dc.b    $06,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C4
    dc.b    $06,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C5
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 21180

script_2118A:                    ; 2118A  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   6  flags 1  dx    7  dy   11  quadro  965   caixa [-25, -7, -76, -22]
    ; dur   6  flags 1  dx    7  dy   11  quadro  964   caixa [-25, -7, -76, -22]
    ; dur   6  flags 1  dx    7  dy   11  quadro  963   caixa [-25, -7, -76, -22]
    ; dur   6  flags 1  dx    7  dy   11  quadro  962   caixa [-25, -7, -76, -22]
    ; dur   6  flags 1  dx    7  dy   11  quadro  961   caixa [-25, -7, -76, -22]
    ; dur   6  flags 1  dx    7  dy   11  quadro  960   caixa [-25, -7, -76, -22]
    dc.b    $06,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C5
    dc.b    $06,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C4
    dc.b    $06,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C3
    dc.b    $06,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C2
    dc.b    $06,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C1
    dc.b    $06,$01,$00,$07,$00,$0B,$E7,$F9,$B4,$EA,$03,$C0
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 211D4

script_211DE:                    ; 211DE  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   6  flags 1  dx    2  dy    9  quadro  966   caixa [-15, 3, -72, -18]
    ; dur   6  flags 1  dx    2  dy    9  quadro  967   caixa [-15, 3, -72, -18]
    ; dur   6  flags 1  dx    2  dy    9  quadro  968   caixa [-15, 3, -72, -18]
    ; dur   6  flags 1  dx    2  dy    9  quadro  969   caixa [-15, 3, -72, -18]
    ; dur   6  flags 1  dx    2  dy    9  quadro  970   caixa [-15, 3, -72, -18]
    ; dur   6  flags 1  dx    2  dy    9  quadro  971   caixa [-15, 3, -72, -18]
    dc.b    $06,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$C6
    dc.b    $06,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$C7
    dc.b    $06,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$C8
    dc.b    $06,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$C9
    dc.b    $06,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$CA
    dc.b    $06,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$CB
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 21228

script_21232:                    ; 21232  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   6  flags 1  dx    2  dy    9  quadro  971   caixa [-15, 3, -72, -18]
    ; dur   6  flags 1  dx    2  dy    9  quadro  970   caixa [-15, 3, -72, -18]
    ; dur   6  flags 1  dx    2  dy    9  quadro  969   caixa [-15, 3, -72, -18]
    ; dur   6  flags 1  dx    2  dy    9  quadro  968   caixa [-15, 3, -72, -18]
    ; dur   6  flags 1  dx    2  dy    9  quadro  967   caixa [-15, 3, -72, -18]
    ; dur   6  flags 1  dx    2  dy    9  quadro  966   caixa [-15, 3, -72, -18]
    dc.b    $06,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$CB
    dc.b    $06,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$CA
    dc.b    $06,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$C9
    dc.b    $06,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$C8
    dc.b    $06,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$C7
    dc.b    $06,$01,$00,$02,$00,$09,$F1,$03,$B8,$EE,$03,$C6
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2127C

script_21286:                    ; 21286  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   6  flags 1  dx    2  dy    0  quadro  978   caixa [-15, 3, -54, 0]
    ; dur   6  flags 1  dx    2  dy    0  quadro  979   caixa [-15, 3, -54, 0]
    ; dur   6  flags 1  dx    2  dy    0  quadro  980   caixa [-15, 3, -54, 0]
    ; dur   6  flags 1  dx    2  dy    0  quadro  981   caixa [-15, 3, -54, 0]
    ; dur   6  flags 1  dx    2  dy    0  quadro  982   caixa [-15, 3, -54, 0]
    ; dur   6  flags 1  dx    2  dy    0  quadro  983   caixa [-15, 3, -54, 0]
    dc.b    $06,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D2
    dc.b    $06,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D3
    dc.b    $06,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D4
    dc.b    $06,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D5
    dc.b    $06,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D6
    dc.b    $06,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D7
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 212D0

script_212DA:                    ; 212DA  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   4  flags 1  dx    2  dy    0  quadro  978   caixa [-15, 3, -54, 0]
    ; dur   4  flags 1  dx    2  dy    0  quadro  979   caixa [-15, 3, -54, 0]
    ; dur   4  flags 1  dx    2  dy    0  quadro  980   caixa [-15, 3, -54, 0]
    ; dur   4  flags 1  dx    2  dy    0  quadro  981   caixa [-15, 3, -54, 0]
    ; dur   4  flags 1  dx    2  dy    0  quadro  982   caixa [-15, 3, -54, 0]
    ; dur   4  flags 1  dx    2  dy    0  quadro  983   caixa [-15, 3, -54, 0]
    dc.b    $04,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D2
    dc.b    $04,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D3
    dc.b    $04,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D4
    dc.b    $04,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D5
    dc.b    $04,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D6
    dc.b    $04,$01,$00,$02,$00,$00,$F1,$03,$CA,$00,$03,$D7
    dc.w    $FFFF,$0103,$0005,$FA1C,$CCF0               ; 21324

script_2132E:                    ; 2132E  script de 12 bytes por passo, 12 passos
    dc.w    12
    ; dur  10  flags 1  dx   -9  dy    2  quadro 1009   caixa [7, 25, -58, -4]
    ; dur   2  flags 1  dx    2  dy    2  quadro  985   caixa [-15, 3, -58, -4]
    ; dur   3  flags 1  dx   -8  dy    2  quadro 1009   caixa [5, 23, -58, -4]
    ; dur   8  flags 1  dx   -8  dy    2  quadro 1009   caixa [5, 23, -58, -4]
    ; dur   4  flags 1  dx    3  dy    2  quadro 1010   caixa [-17, 1, -58, -4]
    ; dur   1  flags 1  dx    8  dy    2  quadro 1011   caixa [-27, -9, -58, -4]
    ; dur   2  flags 1  dx    8  dy    2  quadro 1011   caixa [-27, -9, -58, -4]
    ; dur   3  flags 1  dx   -6  dy    2  quadro 1012   caixa [1, 19, -58, -4]
    ; dur   3  flags 1  dx   -6  dy    2  quadro 1012   caixa [1, 19, -58, -4]
    ; dur   3  flags 1  dx    8  dy    2  quadro 1011   caixa [-27, -9, -58, -4]
    ; dur   3  flags 1  dx    3  dy    2  quadro 1010   caixa [-17, 1, -58, -4]
    ; dur   4  flags 1  dx   -9  dy    2  quadro 1009   caixa [7, 25, -58, -4]
    dc.b    $0A,$01,$FF,$F7,$00,$02,$07,$19,$C6,$FC,$03,$F1
    dc.b    $02,$01,$00,$02,$00,$02,$F1,$03,$C6,$FC,$03,$D9
    dc.b    $03,$01,$FF,$F8,$00,$02,$05,$17,$C6,$FC,$03,$F1
    dc.b    $08,$01,$FF,$F8,$00,$02,$05,$17,$C6,$FC,$03,$F1
    dc.b    $04,$01,$00,$03,$00,$02,$EF,$01,$C6,$FC,$03,$F2
    dc.b    $01,$01,$00,$08,$00,$02,$E5,$F7,$C6,$FC,$03,$F3
    dc.b    $02,$01,$00,$08,$00,$02,$E5,$F7,$C6,$FC,$03,$F3
    dc.b    $03,$01,$FF,$FA,$00,$02,$01,$13,$C6,$FC,$03,$F4
    dc.b    $03,$01,$FF,$FA,$00,$02,$01,$13,$C6,$FC,$03,$F4
    dc.b    $03,$01,$00,$08,$00,$02,$E5,$F7,$C6,$FC,$03,$F3
    dc.b    $03,$01,$00,$03,$00,$02,$EF,$01,$C6,$FC,$03,$F2
    dc.b    $04,$01,$FF,$F7,$00,$02,$07,$19,$C6,$FC,$03,$F1
    dc.w    $8000,$0000,$83FF,$14EF,$8400,$F2D3,$8000,$0000; 213C0
    dc.w    $8401,$04C7,$8402,$13E6,$8402,$13E6,$8404,$01F0; 213D0
    dc.w    $8404,$01F0,$8000,$0000,$8000,$0000,$8000,$0000; 213E0
    dc.w    $0103,$0005,$FA1C,$CCF0                     ; 213F0

script_213F8:                    ; 213F8  script de 12 bytes por passo, 9 passos
    dc.w    9
    ; dur  30  flags 1  dx   -8  dy    2  quadro 1013   caixa [5, 23, -58, -4]
    ; dur   2  flags 1  dx    2  dy    2  quadro  985   caixa [-15, 3, -58, -4]
    ; dur   3  flags 1  dx   -8  dy    2  quadro 1009   caixa [5, 23, -58, -4]
    ; dur   4  flags 1  dx   -8  dy    2  quadro 1009   caixa [5, 23, -58, -4]
    ; dur   4  flags 1  dx    3  dy    2  quadro 1010   caixa [-17, 1, -58, -4]
    ; dur   1  flags 1  dx    8  dy    2  quadro 1011   caixa [-27, -9, -58, -4]
    ; dur   2  flags 1  dx    8  dy    2  quadro 1011   caixa [-27, -9, -58, -4]
    ; dur   3  flags 1  dx   -6  dy    2  quadro 1012   caixa [1, 19, -58, -4]
    ; dur   3  flags 1  dx   -8  dy    2  quadro 1013   caixa [5, 23, -58, -4]
    dc.b    $1E,$01,$FF,$F8,$00,$02,$05,$17,$C6,$FC,$03,$F5
    dc.b    $02,$01,$00,$02,$00,$02,$F1,$03,$C6,$FC,$03,$D9
    dc.b    $03,$01,$FF,$F8,$00,$02,$05,$17,$C6,$FC,$03,$F1
    dc.b    $04,$01,$FF,$F8,$00,$02,$05,$17,$C6,$FC,$03,$F1
    dc.b    $04,$01,$00,$03,$00,$02,$EF,$01,$C6,$FC,$03,$F2
    dc.b    $01,$01,$00,$08,$00,$02,$E5,$F7,$C6,$FC,$03,$F3
    dc.b    $02,$01,$00,$08,$00,$02,$E5,$F7,$C6,$FC,$03,$F3
    dc.b    $03,$01,$FF,$FA,$00,$02,$01,$13,$C6,$FC,$03,$F4
    dc.b    $03,$01,$FF,$F8,$00,$02,$05,$17,$C6,$FC,$03,$F5
    dc.w    $8000,$0000,$83FF,$14EF,$8400,$F2D3,$8000,$0000; 21466
    dc.w    $8401,$04C7,$8402,$13E6,$8402,$13E6,$8404,$01F0; 21476
    dc.w    $8405,$F4ED,$0203,$0003,$FA1C,$CFEF         ; 21486

script_21492:                    ; 21492  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur  30  flags 1  dx    2  dy    2  quadro  985   caixa [-15, 3, -58, -4]
    ; dur   3  flags 1  dx   -6  dy    2  quadro 1014   caixa [1, 19, -58, -4]
    ; dur   3  flags 1  dx   -1  dy    2  quadro 1015   caixa [-9, 9, -58, -4]
    ; dur   1  flags 1  dx   10  dy    2  quadro 1016   caixa [-31, -13, -58, -4]
    ; dur   2  flags 1  dx   10  dy    2  quadro 1016   caixa [-31, -13, -58, -4]
    ; dur   3  flags 1  dx    2  dy    2  quadro  985   caixa [-15, 3, -58, -4]
    dc.b    $1E,$01,$00,$02,$00,$02,$F1,$03,$C6,$FC,$03,$D9
    dc.b    $03,$01,$FF,$FA,$00,$02,$01,$13,$C6,$FC,$03,$F6
    dc.b    $03,$01,$FF,$FF,$00,$02,$F7,$09,$C6,$FC,$03,$F7
    dc.b    $01,$01,$00,$0A,$00,$02,$E1,$F3,$C6,$FC,$03,$F8
    dc.b    $02,$01,$00,$0A,$00,$02,$E1,$F3,$C6,$FC,$03,$F8
    dc.b    $03,$01,$00,$02,$00,$02,$F1,$03,$C6,$FC,$03,$D9
    dc.w    $8000,$0000,$8406,$F0D4,$8407,$05D4,$8408,$0EE7; 214DC
    dc.w    $8408,$0EE7,$8000,$0000,$0506,$0004,$FA1C,$D1E2; 214EC

script_214FC:                    ; 214FC  script de 12 bytes por passo, 9 passos
    dc.w    9
    ; dur   4  flags 1  dx    2  dy    2  quadro  985   caixa [-15, 3, -58, -4]
    ; dur   3  flags 1  dx    2  dy    2  quadro  985   caixa [-15, 3, -58, -4]
    ; dur   3  flags 1  dx    0  dy    2  quadro 1017   caixa [-11, 7, -58, -4]
    ; dur   4  flags 1  dx  -10  dy    2  quadro 1018   caixa [9, 27, -58, -4]
    ; dur   1  flags 1  dx   10  dy    2  quadro 1019   caixa [-31, -13, -58, -4]
    ; dur   1  flags 1  dx   10  dy    2  quadro 1019   caixa [-31, -13, -58, -4]
    ; dur   2  flags 1  dx   -4  dy    2  quadro 1020   caixa [-3, 15, -58, -4]
    ; dur   3  flags 1  dx   -6  dy    2  quadro 1021   caixa [1, 19, -58, -4]
    ; dur   3  flags 1  dx   -4  dy    2  quadro 1022   caixa [-3, 15, -58, -4]
    dc.b    $04,$01,$00,$02,$00,$02,$F1,$03,$C6,$FC,$03,$D9
    dc.b    $03,$01,$00,$02,$00,$02,$F1,$03,$C6,$FC,$03,$D9
    dc.b    $03,$01,$00,$00,$00,$02,$F5,$07,$C6,$FC,$03,$F9
    dc.b    $04,$01,$FF,$F6,$00,$02,$09,$1B,$C6,$FC,$03,$FA
    dc.b    $01,$01,$00,$0A,$00,$02,$E1,$F3,$C6,$FC,$03,$FB
    dc.b    $01,$01,$00,$0A,$00,$02,$E1,$F3,$C6,$FC,$03,$FB
    dc.b    $02,$01,$FF,$FC,$00,$02,$FD,$0F,$C6,$FC,$03,$FC
    dc.b    $03,$01,$FF,$FA,$00,$02,$01,$13,$C6,$FC,$03,$FD
    dc.b    $03,$01,$FF,$FC,$00,$02,$FD,$0F,$C6,$FC,$03,$FE
    dc.w    $8000,$0000,$8000,$0000,$8000,$0000,$8409,$F2E0; 2156A
    dc.w    $840A,$0DDA,$840A,$0DDA,$840B,$16E5,$840C,$FEDF; 2157A
    dc.w    $840D,$EFD7,$0506,$0000,$0015,$E4F2         ; 2158A

script_21596:                    ; 21596  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur   8  flags 1  dx    0  dy    0  quadro  984   caixa [-11, 7, -54, 0]
    dc.b    $08,$01,$00,$00,$00,$00,$F5,$07,$CA,$00,$03,$D8
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 215A4

script_215AE:                    ; 215AE  script de 12 bytes por passo, 5 passos
    dc.w    5
    ; dur   8  flags 1  dx    6  dy    2  quadro  989   caixa [-17, 1, -56, -2]
    ; dur   4  flags 1  dx    6  dy    2  quadro  990   caixa [-17, 1, -56, -2]
    ; dur  60  flags 1  dx   -3  dy    2  quadro  991   caixa [-8, 10, -56, -2]
    ; dur  60  flags 1  dx    9  dy    0  quadro  992   caixa [-20, -2, -54, 0]
    ; dur   8  flags 1  dx    6  dy    2  quadro  989   caixa [-17, 1, -56, -2]
    dc.b    $08,$01,$00,$06,$00,$02,$EF,$01,$C8,$FE,$03,$DD
    dc.b    $04,$01,$00,$06,$00,$02,$EF,$01,$C8,$FE,$03,$DE
    dc.b    $3C,$01,$FF,$FD,$00,$02,$F8,$0A,$C8,$FE,$03,$DF
    dc.b    $3C,$01,$00,$09,$00,$00,$EC,$FE,$CA,$00,$03,$E0
    dc.b    $08,$01,$00,$06,$00,$02,$EF,$01,$C8,$FE,$03,$DD
    dc.w    $FFFF,$0506,$0004,$001C,$BD00               ; 215EC

script_215F6:                    ; 215F6  script de 12 bytes por passo, 7 passos
    dc.w    7
    ; dur   8  flags 1  dx    6  dy    2  quadro  989   caixa [-17, 1, -56, -2]
    ; dur   4  flags 1  dx    6  dy    2  quadro  990   caixa [-17, 1, -56, -2]
    ; dur  16  flags 1  dx   -3  dy    2  quadro  991   caixa [-8, 10, -56, -2]
    ; dur   4  flags 1  dx    9  dy    0  quadro  992   caixa [-20, -2, -54, 0]
    ; dur   4  flags 1  dx    8  dy    0  quadro  993   caixa [-19, -1, -54, 0]
    ; dur 255  flags 1  dx    8  dy    0  quadro  993   caixa [-19, -1, -54, 0]
    ; dur 255  flags 1  dx    8  dy    0  quadro  993   caixa [-19, -1, -54, 0]
    dc.b    $08,$01,$00,$06,$00,$02,$EF,$01,$C8,$FE,$03,$DD
    dc.b    $04,$01,$00,$06,$00,$02,$EF,$01,$C8,$FE,$03,$DE
    dc.b    $10,$01,$FF,$FD,$00,$02,$F8,$0A,$C8,$FE,$03,$DF
    dc.b    $04,$01,$00,$09,$00,$00,$EC,$FE,$CA,$00,$03,$E0
    dc.b    $04,$01,$00,$08,$00,$00,$ED,$FF,$CA,$00,$03,$E1
    dc.b    $FF,$01,$00,$08,$00,$00,$ED,$FF,$CA,$00,$03,$E1
    dc.b    $FF,$01,$00,$08,$00,$00,$ED,$FF,$CA,$00,$03,$E1
    dc.w    $8000,$0000,$8000,$0000,$8000,$0000,$841E,$FFC4; 2164C
    dc.w    $841F,$16F8,$8000,$0000,$8000,$0000,$0000,$00FF; 2165C
    dc.w    $0000,$0000                                 ; 2166C

script_21670:                    ; 21670  script de 12 bytes por passo, 3 passos
    dc.w    3
    ; dur  60  flags 1  dx    6  dy    2  quadro  996   caixa [-17, 1, -56, -2]
    ; dur   6  flags 1  dx   -8  dy    2  quadro  997   caixa [-3, 15, -56, -2]
    ; dur  16  flags 1  dx   -8  dy    2  quadro  997   caixa [-3, 15, -56, -2]
    dc.b    $3C,$01,$00,$06,$00,$02,$EF,$01,$C8,$FE,$03,$E4
    dc.b    $06,$01,$FF,$F8,$00,$02,$FD,$0F,$C8,$FE,$03,$E5
    dc.b    $10,$01,$FF,$F8,$00,$02,$FD,$0F,$C8,$FE,$03,$E5
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 21696

script_216A0:                    ; 216A0  script de 12 bytes por passo, 3 passos
    dc.w    3
    ; dur  60  flags 1  dx    0  dy    0  quadro  994   caixa [-10, 10, -40, 0]
    ; dur  16  flags 1  dx   -8  dy    2  quadro  997   caixa [-3, 15, -56, -2]
    ; dur   6  flags 1  dx   -8  dy    2  quadro  996   caixa [-3, 15, -56, -2]
    dc.b    $3C,$01,$00,$00,$00,$00,$F6,$0A,$D8,$00,$03,$E2
    dc.b    $10,$01,$FF,$F8,$00,$02,$FD,$0F,$C8,$FE,$03,$E5
    dc.b    $06,$01,$FF,$F8,$00,$02,$FD,$0F,$C8,$FE,$03,$E4
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 216C6

script_216D0:                    ; 216D0  script de 12 bytes por passo, 2 passos
    dc.w    2
    ; dur  60  flags 1  dx    0  dy    0  quadro  994   caixa [-10, 10, -40, 0]
    ; dur  16  flags 1  dx    0  dy    0  quadro  995   caixa [-10, 10, -40, 0]
    dc.b    $3C,$01,$00,$00,$00,$00,$F6,$0A,$D8,$00,$03,$E2
    dc.b    $10,$01,$00,$00,$00,$00,$F6,$0A,$D8,$00,$03,$E3
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 216EA

script_216F4:                    ; 216F4  script de 12 bytes por passo, 5 passos
    dc.w    5
    ; dur  12  flags 1  dx   -1  dy    8  quadro 1000   caixa [1, 1, -8, -8]
    ; dur   8  flags 1  dx   -8  dy    2  quadro  997   caixa [8, 8, -2, -2]
    ; dur  16  flags 1  dx   -3  dy    0  quadro  998   caixa [3, 3, 0, 0]
    ; dur 255  flags 1  dx    2  dy   19  quadro  999   caixa [-2, -2, -19, -19]
    ; dur 255  flags 1  dx    2  dy   19  quadro  999   caixa [-2, -2, -19, -19]
    dc.b    $0C,$01,$FF,$FF,$00,$08,$01,$01,$F8,$F8,$03,$E8
    dc.b    $08,$01,$FF,$F8,$00,$02,$08,$08,$FE,$FE,$03,$E5
    dc.b    $10,$01,$FF,$FD,$00,$00,$03,$03,$00,$00,$03,$E6
    dc.b    $FF,$01,$00,$02,$00,$13,$FE,$FE,$ED,$ED,$03,$E7
    dc.b    $FF,$01,$00,$02,$00,$13,$FE,$FE,$ED,$ED,$03,$E7
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 21732

script_2173C:                    ; 2173C  script de 12 bytes por passo, 7 passos
    dc.w    7
    ; dur  12  flags 1  dx  -28  dy    0  quadro  994   caixa [18, 38, -40, 0]
    ; dur  12  flags 0  dx    1  dy  -18  quadro 1001   caixa [-1, -1, 18, 18]
    ; dur  24  flags 0  dx    7  dy  -18  quadro 1002   caixa [-7, -7, 18, 18]
    ; dur   8  flags 0  dx  -13  dy  -37  quadro 1003   caixa [13, 13, 37, 37]
    ; dur   1  flags 0  dx  -24  dy  -52  quadro 1004   caixa [24, 24, 52, 52]
    ; dur 255  flags 0  dx    0  dy    0  quadro 1004   caixa [0, 0, 0, 0]
    ; dur 255  flags 0  dx    0  dy    0  quadro 1004   caixa [0, 0, 0, 0]
    dc.b    $0C,$01,$FF,$E4,$00,$00,$12,$26,$D8,$00,$03,$E2
    dc.b    $0C,$00,$00,$01,$FF,$EE,$FF,$FF,$12,$12,$03,$E9
    dc.b    $18,$00,$00,$07,$FF,$EE,$F9,$F9,$12,$12,$03,$EA
    dc.b    $08,$00,$FF,$F3,$FF,$DB,$0D,$0D,$25,$25,$03,$EB
    dc.b    $01,$00,$FF,$E8,$FF,$CC,$18,$18,$34,$34,$03,$EC
    dc.b    $FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$03,$EC
    dc.b    $FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$03,$EC
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 21792

script_2179C:                    ; 2179C  script de 12 bytes por passo, 5 passos
    dc.w    5
    ; dur   8  flags 1  dx    0  dy    0  quadro  994   caixa [-10, 10, -40, 0]
    ; dur  60  flags 1  dx   -1  dy    8  quadro 1000   caixa [1, 1, -8, -8]
    ; dur   8  flags 1  dx   -4  dy    4  quadro 1005   caixa [4, 4, -4, -4]
    ; dur   8  flags 1  dx   -3  dy    4  quadro 1006   caixa [3, 3, -4, -4]
    ; dur   8  flags 1  dx  -10  dy    4  quadro 1007   caixa [10, 10, -4, -4]
    dc.b    $08,$01,$00,$00,$00,$00,$F6,$0A,$D8,$00,$03,$E2
    dc.b    $3C,$01,$FF,$FF,$00,$08,$01,$01,$F8,$F8,$03,$E8
    dc.b    $08,$01,$FF,$FC,$00,$04,$04,$04,$FC,$FC,$03,$ED
    dc.b    $08,$01,$FF,$FD,$00,$04,$03,$03,$FC,$FC,$03,$EE
    dc.b    $08,$01,$FF,$F6,$00,$04,$0A,$0A,$FC,$FC,$03,$EF
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 217DA

script_217E4:                    ; 217E4  script de 12 bytes por passo, 2 passos
    dc.w    2
    ; dur   1  flags 1  dx   -1  dy    8  quadro 1000   caixa [1, 1, -8, -8]
    ; dur   1  flags 1  dx   -1  dy    8  quadro 1000   caixa [1, 1, -8, -8]
    dc.b    $01,$01,$FF,$FF,$00,$08,$01,$01,$F8,$F8,$03,$E8
    dc.b    $01,$01,$FF,$FF,$00,$08,$01,$01,$F8,$F8,$03,$E8
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 217FE

script_21808:                    ; 21808  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur  60  flags 1  dx   -1  dy    8  quadro 1000   caixa [1, 1, -8, -8]
    dc.b    $3C,$01,$FF,$FF,$00,$08,$01,$01,$F8,$F8,$03,$E8
    dc.w    $FFFF,$4E71,$4E71                           ; 21816

; --------------------------------------------------------------------------------
sub_2181C:
    move.b  #$63, $b(a6)                            ; 2181C  1d7c0063000b  paleta
    bsr.b   sub_21898                               ; 21822  6174
    move.b  #$10, $3f(a6)                           ; 21824  1d7c0010003f  variante
    move.b  #$5, $79(a6)                            ; 2182A  1d7c00050079  golpe_recebido
    moveq   #$67, d0                                ; 21830  7067
    jmp     cria_arma                               ; 21832  4ef90000aeb0

; --------------------------------------------------------------------------------
sub_21838:
    move.b  #$64, $b(a6)                            ; 21838  1d7c0064000b  paleta
    bsr.b   sub_21898                               ; 2183E  6158
    move.b  #$11, $3f(a6)                           ; 21840  1d7c0011003f  variante
    move.b  #$5, $79(a6)                            ; 21846  1d7c00050079  golpe_recebido
    moveq   #$67, d0                                ; 2184C  7067
    jmp     cria_arma                               ; 2184E  4ef90000aeb0
