; ====================================================================================================
; Golden Axe (Sega System 16B) - Amazona, todas as cores
; ROM do 68000: $21854 a $23B01
; A6 = objeto em execucao; campos e variaveis identificados aparecem nos comentarios.
; ====================================================================================================

; --------------------------------------------------------------------------------
cria_objeto_21854:
    move.b  #$10, $70(a6)                           ; 21854  1d7c00100070  energia
    move.b  #$63, $b(a6)                            ; 2185A  1d7c0063000b  paleta
    bsr.b   sub_21898                               ; 21860  6136
    move.b  #$10, $3f(a6)                           ; 21862  1d7c0010003f  variante
    jsr     sub_0C174                               ; 21868  4eb90000c174
    moveq   #$67, d0                                ; 2186E  7067
    jmp     cria_arma                               ; 21870  4ef90000aeb0

; --------------------------------------------------------------------------------
cria_objeto_21876:
    move.b  #$10, $70(a6)                           ; 21876  1d7c00100070  energia
    move.b  #$64, $b(a6)                            ; 2187C  1d7c0064000b  paleta
    bsr.b   sub_21898                               ; 21882  6114
    move.b  #$11, $3f(a6)                           ; 21884  1d7c0011003f  variante
    jsr     sub_0C174                               ; 2188A  4eb90000c174
    moveq   #$67, d0                                ; 21890  7067
    jmp     cria_arma                               ; 21892  4ef90000aeb0

; --------------------------------------------------------------------------------
sub_21898:
    lea.l   $218cc(pc), a0                          ; 21898  41fa0032  amazona_1
    move.l  a0, $2(a6)                              ; 2189C  2d480002  manipulador
    lea.l   $224ba(pc), a0                          ; 218A0  41fa0c18  script_224BA
    move.l  a0, $28(a6)                             ; 218A4  2d480028  script
    move.w  #$f808, $52(a6)                         ; 218A8  3d7cf8080052
    move.b  #$1, $24(a6)                            ; 218AE  1d7c00010024  duracao_do_passo
    move.b  #$ff, $71(a6)                           ; 218B4  1d7c00ff0071
    move.b  #$13, $73(a6)                           ; 218BA  1d7c00130073  golpes_que_da
    move.b  #$7f, $72(a6)                           ; 218C0  1d7c007f0072  golpes_que_recebe
    jmp     aloca_paleta                            ; 218C6  4ef900003f6e

; --------------------------------------------------------------------------------
; Manipulador de objeto.
amazona_1:
    tst.b   $ec9f.w                                 ; 218CC  4a38ec9f  magia_em_curso
    beq.b   loc_218EE                               ; 218D0  671c
    cmpi.b  #$e, $22(a6)                            ; 218D2  0c2e000e0022  estado
    beq.b   loc_218E8                               ; 218D8  670e
    cmpi.b  #$f, $22(a6)                            ; 218DA  0c2e000f0022  estado
    beq.b   loc_218E8                               ; 218E0  6706
    jmp     sub_0A8A0                               ; 218E2  4ef90000a8a0
loc_218E8:
    jmp     desenha_base_centro                     ; 218E8  4ef9000041fa
loc_218EE:
    tst.b   $64(a6)                                 ; 218EE  4a2e0064  espera
    beq.b   loc_21910                               ; 218F2  671c
    subq.b  #$1, $64(a6)                            ; 218F4  532e0064  espera
    move.b  $58(a6), d0                             ; 218F8  102e0058  colisao
    andi.b  #$c0, d0                                ; 218FC  020000c0
    bne.b   loc_21910                               ; 21900  660e
    cmpi.b  #$8, $64(a6)                            ; 21902  0c2e00080064  espera
    bcs.b   loc_21910                               ; 21908  6506
    move.b  #$7, $64(a6)                            ; 2190A  1d7c00070064  espera
loc_21910:
    jsr     restaura_posicao                        ; 21910  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    jsr     ia_sorteia_temperamento                 ; 21916  4eb900018c76  A cada 128 quadros troca +$3D.
    bclr.b  #$7, $d(a6)                             ; 2191C  08ae0007000d
    tst.b   $79(a6)                                 ; 21922  4a2e0079  golpe_recebido
    beq.b   loc_21942                               ; 21926  671a
    clr.w   $74(a6)                                 ; 21928  426e0074  parametro_de_aparicao
    lea.l   $2244e(pc), a0                          ; 2192C  41fa0b20  tabela_de_reacoes_amazona_1
    moveq   #$0, d0                                 ; 21930  7000
    move.b  $79(a6), d0                             ; 21932  102e0079  golpe_recebido
    subq.w  #$1, d0                                 ; 21936  5340
    add.w   d0, d0                                  ; 21938  d040
    add.w   d0, d0                                  ; 2193A  d040
    movea.l (a0, d0.w), a0                          ; 2193C  20700000
    jsr     (a0)                                    ; 21940  4e90
loc_21942:
    btst.b  #$3, $0(a6)                             ; 21942  082e00030000  flags
    bne.b   loc_21976                               ; 21948  662c
    cmpi.b  #$e, $22(a6)                            ; 2194A  0c2e000e0022  estado
    beq.b   loc_21976                               ; 21950  6724
    cmpi.b  #$f, $22(a6)                            ; 21952  0c2e000f0022  estado
    beq.b   loc_21976                               ; 21958  671c
    cmpi.w  #$1500, $54(a6)                         ; 2195A  0c6e15000054  altura_do_chao
    bcs.b   loc_21976                               ; 21960  6514
    cmpi.w  #$1400, $18(a6)                         ; 21962  0c6e14000018  y
    bcs.b   loc_21976                               ; 21968  650c
    moveq   #$2, d1                                 ; 2196A  7202
    jsr     ia_perde_registro                       ; 2196C  4eb9000195b2  Libera o registro e conta a derrota.
    bsr.w   sub_22246                               ; 21972  610008d2
loc_21976:
    moveq   #$0, d6                                 ; 21976  7c00
    moveq   #$0, d7                                 ; 21978  7e00
    movea.w $38(a6), a4                             ; 2197A  386e0038  registro_de_ia
    lea.l   $223e2(pc), a0                          ; 2197E  41fa0a62  tabela_de_estados_amazona_1
    moveq   #$0, d0                                 ; 21982  7000
    move.b  $22(a6), d0                             ; 21984  102e0022  estado
    add.w   d0, d0                                  ; 21988  d040
    add.w   d0, d0                                  ; 2198A  d040
    movea.l (a0, d0.w), a0                          ; 2198C  20700000
    jmp     (a0)                                    ; 21990  4ed0
loc_21992:
    move.b  #$0, $22(a6)                            ; 21992  1d7c00000022  estado
    lea.l   $224ba(pc), a0                          ; 21998  41fa0b20  script_224BA
    move.l  a0, $28(a6)                             ; 2199C  2d480028  script
    andi.b  #$1, $23(a6)                            ; 219A0  022e00010023  passo_do_script
    move.b  #$1, $24(a6)                            ; 219A6  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 219AC  7000
    move.w  d0, $40(a6)                             ; 219AE  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 219B2  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 219B6  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 219BA  3d40004a  alvo_vel_z

; --------------------------------------------------------------------------------
amazona_1_estado_00_parado:
    tst.w   $74(a6)                                 ; 219BE  4a6e0074  parametro_de_aparicao
    beq.b   loc_219EA                               ; 219C2  6726
    cmpi.w  #$1000, $74(a6)                         ; 219C4  0c6e10000074  parametro_de_aparicao
    bcs.b   loc_219DE                               ; 219CA  6512
    move.w  $74(a6), d0                             ; 219CC  302e0074  parametro_de_aparicao
    andi.w  #$f, d0                                 ; 219D0  0240000f
    cmp.w   $ed5a.w, d0                             ; 219D4  b078ed5a  inimigos_vivos
    bcc.b   loc_219E6                               ; 219D8  640c
    bra.w   loc_2232A                               ; 219DA  6000094e
loc_219DE:
    subq.w  #$1, $74(a6)                            ; 219DE  536e0074  parametro_de_aparicao
    bra.w   loc_2232A                               ; 219E2  60000946
loc_219E6:
    clr.w   $74(a6)                                 ; 219E6  426e0074  parametro_de_aparicao
loc_219EA:
    bsr.w   amazona_1_estado_25_pulo_contra_montado ; 219EA  6100055a
    tst.w   d3                                      ; 219EE  4a43
    bpl.w   loc_21F68                               ; 219F0  6a000576
    tst.b   $1(a4)                                  ; 219F4  4a2c0001
    bne.w   loc_21A06                               ; 219F8  6600000c
    jsr     ia_montaria_livre                       ; 219FC  4eb90000c924  Procura montaria sem dono mais proxima que o jogador.
    bcc.w   loc_2232A                               ; 21A02  64000926
loc_21A06:
    move.b  #$1, $22(a6)                            ; 21A06  1d7c00010022  estado
    clr.b   $23(a6)                                 ; 21A0C  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 21A10  1d7c00010024  duracao_do_passo
    moveq   #$20, d0                                ; 21A16  7020
    move.w  d0, $42(a6)                             ; 21A18  3d400042  acel_x
    move.w  d0, $48(a6)                             ; 21A1C  3d400048  acel_z

; --------------------------------------------------------------------------------
amazona_1_estado_01_perseguindo:
    bsr.w   amazona_1_estado_25_pulo_contra_montado ; 21A20  61000524
    tst.w   d3                                      ; 21A24  4a43
    bpl.w   loc_21F68                               ; 21A26  6a000540
    tst.b   $1(a4)                                  ; 21A2A  4a2c0001
    bne.b   loc_21A96                               ; 21A2E  6666
    jsr     ia_montaria_livre                       ; 21A30  4eb90000c924  Procura montaria sem dono mais proxima que o jogador.
    bcc.w   loc_21992                               ; 21A36  6400ff5a
    movea.l a3, a5                                  ; 21A3A  2a4b
    moveq   #$0, d7                                 ; 21A3C  7e00
    move.w  $2c(a5), d0                             ; 21A3E  302d002c
    addq.w  #$4, d0                                 ; 21A42  5840
    sub.w   $2c(a6), d0                             ; 21A44  906e002c  x_base
    bcs.w   loc_21B64                               ; 21A48  6500011a
    cmpi.w  #$8, d0                                 ; 21A4C  0c400008
    bcc.w   loc_21B64                               ; 21A50  64000112
    move.w  $30(a5), d0                             ; 21A54  302d0030
    addq.w  #$2, d0                                 ; 21A58  5440
    sub.w   $30(a6), d0                             ; 21A5A  906e0030  z_base
    bcs.w   loc_21B64                               ; 21A5E  65000104
    cmpi.w  #$4, d0                                 ; 21A62  0c400004
    bcc.w   loc_21B64                               ; 21A66  640000fc
    bset.b  #$2, $0(a5)                             ; 21A6A  08ed00020000
    move.b  $70(a6), $f0(a5)                        ; 21A70  1b6e007000f0  energia
    move.b  $3f(a6), $bf(a5)                        ; 21A76  1b6e003f00bf  variante
    move.b  $b(a6), $8b(a5)                         ; 21A7C  1b6e000b008b  paleta
    clr.b   $7b(a6)                                 ; 21A82  422e007b  vulnerabilidade
    clr.w   $0(a6)                                  ; 21A86  426e0000  flags
    jsr     libera_paleta                           ; 21A8A  4eb90000400e  Libera a linha de paleta do objeto.
    jmp     oculta_sprite                           ; 21A90  4ef900004400
loc_21A96:
    cmpi.b  #$1, $24(a6)                            ; 21A96  0c2e00010024  duracao_do_passo
    bne.w   loc_2232A                               ; 21A9C  6600088c
    move.b  $8(a6), d0                              ; 21AA0  102e0008  numero_do_slot
    lea.l   $c000.w, a5                             ; 21AA4  4bf8c000  objetos
    move.w  #$ffd0, d7                              ; 21AA8  3e3cffd0
    cmp.b   $ed5c.w, d0                             ; 21AAC  b038ed5c  vaga_p1_esquerda
    beq.w   loc_21B64                               ; 21AB0  670000b2
    move.w  #$30, d7                                ; 21AB4  3e3c0030
    cmp.b   $ed5d.w, d0                             ; 21AB8  b038ed5d  vaga_p1_direita
    beq.w   loc_21B64                               ; 21ABC  670000a6
    lea.l   $c200.w, a5                             ; 21AC0  4bf8c200  objeto_jogador2
    move.w  #$ffd0, d7                              ; 21AC4  3e3cffd0
    cmp.b   $ed5e.w, d0                             ; 21AC8  b038ed5e  vaga_p2_esquerda
    beq.w   loc_21B64                               ; 21ACC  67000096
    move.w  #$30, d7                                ; 21AD0  3e3c0030
    cmp.b   $ed5f.w, d0                             ; 21AD4  b038ed5f  vaga_p2_direita
    beq.w   loc_21B64                               ; 21AD8  6700008a
    moveq   #$0, d7                                 ; 21ADC  7e00
    move.w  #$2, d0                                 ; 21ADE  303c0002
    move.w  #$6, d3                                 ; 21AE2  363c0006
    lea.l   $ed5c.w, a0                             ; 21AE6  41f8ed5c  vaga_p1_esquerda
    lea.l   $c200.w, a3                             ; 21AEA  47f8c200  objeto_jogador2
    lea.l   $c000.w, a5                             ; 21AEE  4bf8c000  objetos
    cmpi.b  #$2, $1(a4)                             ; 21AF2  0c2c00020001
    beq.b   loc_21B0E                               ; 21AF8  6714
    move.w  #$6, d0                                 ; 21AFA  303c0006
    move.w  #$2, d3                                 ; 21AFE  363c0002
    lea.l   $ed5e.w, a0                             ; 21B02  41f8ed5e  vaga_p2_esquerda
    lea.l   $c000.w, a3                             ; 21B06  47f8c000  objetos
    lea.l   $c200.w, a5                             ; 21B0A  4bf8c200  objeto_jogador2
loc_21B0E:
    tst.w   (a4, d0.w)                              ; 21B0E  4a740000
    bmi.b   loc_21B1C                               ; 21B12  6b08
    tst.b   (a0)+                                   ; 21B14  4a18
    beq.b   loc_21B64                               ; 21B16  674c
    tst.b   (a0)+                                   ; 21B18  4a18
    beq.b   loc_21B64                               ; 21B1A  6748
loc_21B1C:
    movea.l a3, a5                                  ; 21B1C  2a4b
    move.w  $2c(a5), d1                             ; 21B1E  322d002c
    sub.w   $2c(a6), d1                             ; 21B22  926e002c  x_base
    move.w  $30(a5), d2                             ; 21B26  342d0030
    sub.w   $30(a6), d2                             ; 21B2A  946e0030  z_base
    move.l  (a4, d3.w), d0                          ; 21B2E  20343000
    lea.l   $223d2(pc), a1                          ; 21B32  43fa089e
    moveq   #$0, d3                                 ; 21B36  7600
    move.b  $3d(a6), d3                             ; 21B38  162e003d  temperamento
    add.w   d3, d3                                  ; 21B3C  d643
    add.b   $8(a6), d3                              ; 21B3E  d62e0008  numero_do_slot
    andi.w  #$e, d3                                 ; 21B42  0243000e
    move.w  (a1, d3.w), d3                          ; 21B46  36313000
    sub.l   d0, d3                                  ; 21B4A  9680
    bcs.b   loc_21BC2                               ; 21B4C  6574
    neg.w   d1                                      ; 21B4E  4441
    neg.w   d2                                      ; 21B50  4442
    cmpi.w  #$200, d3                               ; 21B52  0c430200
    bcc.b   loc_21BC2                               ; 21B56  646a
    clr.w   $44(a6)                                 ; 21B58  426e0044  alvo_vel_x
    clr.w   $4a(a6)                                 ; 21B5C  426e004a  alvo_vel_z
    bra.w   loc_21C7E                               ; 21B60  6000011c
loc_21B64:
    move.w  $2c(a5), d1                             ; 21B64  322d002c
    add.w   d7, d1                                  ; 21B68  d247
    sub.w   $2c(a6), d1                             ; 21B6A  926e002c  x_base
    move.w  $30(a5), d2                             ; 21B6E  342d0030
    tst.w   d7                                      ; 21B72  4a47
    bne.b   loc_21B7C                               ; 21B74  6606
    bset.b  #$7, $d(a6)                             ; 21B76  08ee0007000d
loc_21B7C:
    sub.w   $30(a6), d2                             ; 21B7C  946e0030  z_base
    move.w  d2, d3                                  ; 21B80  3602
    bpl.b   loc_21B86                               ; 21B82  6a02
    neg.w   d3                                      ; 21B84  4443
loc_21B86:
    cmpi.w  #$3, d3                                 ; 21B86  0c430003
    bcc.b   loc_21BC2                               ; 21B8A  6436
    tst.w   d7                                      ; 21B8C  4a47
    beq.b   loc_21BC2                               ; 21B8E  6732
    bpl.b   loc_21B98                               ; 21B90  6a06
    move.w  d1, d3                                  ; 21B92  3601
    bmi.b   loc_21BC2                               ; 21B94  6b2c
    bra.b   loc_21B9E                               ; 21B96  6006
loc_21B98:
    move.w  d1, d3                                  ; 21B98  3601
    bpl.b   loc_21BC2                               ; 21B9A  6a26
    neg.w   d3                                      ; 21B9C  4443
loc_21B9E:
    cmpi.w  #$50, d3                                ; 21B9E  0c430050
    bcs.b   loc_21BC2                               ; 21BA2  651e
    tst.b   $64(a6)                                 ; 21BA4  4a2e0064  espera
    bne.b   loc_21BC2                               ; 21BA8  6618
    move.w  $ed32.w, d4                             ; 21BAA  3838ed32  camera_x
    addi.w  #$a0, d4                                ; 21BAE  064400a0
    sub.w   $2c(a6), d4                             ; 21BB2  986e002c  x_base
    bpl.b   loc_21BBA                               ; 21BB6  6a02
    neg.w   d4                                      ; 21BB8  4444
loc_21BBA:
    cmpi.w  #$80, d4                                ; 21BBA  0c440080
    bcs.w   loc_21D5A                               ; 21BBE  6500019a
loc_21BC2:
    moveq   #$0, d6                                 ; 21BC2  7c00
    tst.w   d7                                      ; 21BC4  4a47
    bmi.b   loc_21BCE                               ; 21BC6  6b06
    bne.b   loc_21BDA                               ; 21BC8  6610
    tst.w   d1                                      ; 21BCA  4a41
    bpl.b   loc_21BDA                               ; 21BCC  6a0c
loc_21BCE:
    bsr.b   sub_21BEC                               ; 21BCE  611c
    tst.w   d0                                      ; 21BD0  4a40
    bmi.w   loc_21D44                               ; 21BD2  6b000170
    bra.w   loc_21C7E                               ; 21BD6  600000a6
loc_21BDA:
    neg.w   d1                                      ; 21BDA  4441
    bsr.b   sub_21BEC                               ; 21BDC  610e
    tst.w   d0                                      ; 21BDE  4a40
    bmi.w   loc_21D44                               ; 21BE0  6b000162
    neg.w   $44(a6)                                 ; 21BE4  446e0044  alvo_vel_x
    bra.w   loc_21C7E                               ; 21BE8  60000094

; --------------------------------------------------------------------------------
sub_21BEC:
    tst.w   d1                                      ; 21BEC  4a41
    bpl.b   sub_21C36                               ; 21BEE  6a46
    tst.b   $64(a6)                                 ; 21BF0  4a2e0064  espera
    beq.b   loc_21C00                               ; 21BF4  670a
    bsr.w   sub_21C36                               ; 21BF6  6100003e
    neg.w   $44(a6)                                 ; 21BFA  446e0044  alvo_vel_x
    rts                                             ; 21BFE  4e75
loc_21C00:
    neg.w   d1                                      ; 21C00  4441
    cmpi.w  #$10, d1                                ; 21C02  0c410010
    bcc.b   loc_21C16                               ; 21C06  640e
    tst.w   d7                                      ; 21C08  4a47
    beq.b   loc_21C16                               ; 21C0A  670a
    tst.w   d2                                      ; 21C0C  4a42
    beq.b   sub_21C36                               ; 21C0E  6726
    bset.b  #$1, d6                                 ; 21C10  08c60001
    bra.b   loc_21C3A                               ; 21C14  6024
loc_21C16:
    bset.b  #$1, d6                                 ; 21C16  08c60001
    move.w  d2, d3                                  ; 21C1A  3602
    bpl.b   loc_21C20                               ; 21C1C  6a02
    neg.w   d3                                      ; 21C1E  4443
loc_21C20:
    tst.b   d7                                      ; 21C20  4a07
    beq.b   loc_21C3A                               ; 21C22  6716
    cmpi.w  #$10, d3                                ; 21C24  0c430010
    bcs.b   loc_21C32                               ; 21C28  6508
    cmpi.w  #$80, d1                                ; 21C2A  0c410080
    bcc.b   loc_21C7A                               ; 21C2E  644a
    bra.b   loc_21C4A                               ; 21C30  6018
loc_21C32:
    neg.w   d2                                      ; 21C32  4442
    bra.b   loc_21C3E                               ; 21C34  6008

; --------------------------------------------------------------------------------
sub_21C36:
    bset.b  #$0, d6                                 ; 21C36  08c60000
loc_21C3A:
    tst.w   d2                                      ; 21C3A  4a42
    beq.b   loc_21C4A                               ; 21C3C  670c
loc_21C3E:
    bpl.b   loc_21C46                               ; 21C3E  6a06
    bset.b  #$2, d6                                 ; 21C40  08c60002
    bra.b   loc_21C4A                               ; 21C44  6004
loc_21C46:
    bset.b  #$3, d6                                 ; 21C46  08c60003
loc_21C4A:
    lea.l   $198a4.l, a0                            ; 21C4A  41f9000198a4
    andi.w  #$f, d6                                 ; 21C50  0246000f
    add.w   d6, d6                                  ; 21C54  dc46
    add.w   d6, d6                                  ; 21C56  dc46
    adda.w  d6, a0                                  ; 21C58  d0c6
    move.w  (a0)+, d0                               ; 21C5A  3018
    move.w  (a0)+, d6                               ; 21C5C  3c18
    btst.b  #$3, $0(a6)                             ; 21C5E  082e00030000  flags
    bne.b   loc_21C6A                               ; 21C64  6604
    add.w   d0, d0                                  ; 21C66  d040
    add.w   d6, d6                                  ; 21C68  dc46
loc_21C6A:
    add.w   d0, d0                                  ; 21C6A  d040
    add.w   d6, d6                                  ; 21C6C  dc46
    move.w  d0, $44(a6)                             ; 21C6E  3d400044  alvo_vel_x
    move.w  d6, $4a(a6)                             ; 21C72  3d46004a  alvo_vel_z
    moveq   #$0, d0                                 ; 21C76  7000
    rts                                             ; 21C78  4e75
loc_21C7A:
    moveq   #$ff, d0                                ; 21C7A  70ff
    rts                                             ; 21C7C  4e75
loc_21C7E:
    move.b  $58(a6), d0                             ; 21C7E  102e0058  colisao
    andi.w  #$c0, d0                                ; 21C82  024000c0
    beq.b   loc_21CA2                               ; 21C86  671a
    move.w  $40(a6), d1                             ; 21C88  322e0040  vel_x
    btst.b  #$6, d0                                 ; 21C8C  08000006
    bne.b   loc_21C94                               ; 21C90  6602
    neg.w   d1                                      ; 21C92  4441
loc_21C94:
    tst.w   d1                                      ; 21C94  4a41
    bmi.b   loc_21CA2                               ; 21C96  6b0a
    cmpi.w  #$41, $66(a6)                           ; 21C98  0c6e00410066  altura_do_degrau
    bcs.w   loc_21E68                               ; 21C9E  650001c8
loc_21CA2:
    moveq   #$0, d1                                 ; 21CA2  7200
    move.w  $2c(a5), d0                             ; 21CA4  302d002c
    sub.w   $2c(a6), d0                             ; 21CA8  906e002c  x_base
    beq.b   loc_21CD0                               ; 21CAC  6722
    tst.w   d0                                      ; 21CAE  4a40
    bpl.b   loc_21CC2                               ; 21CB0  6a10
    bset.b  #$7, $c(a6)                             ; 21CB2  08ee0007000c  direcao(b7)/costas(b4)
    tst.w   $44(a6)                                 ; 21CB8  4a6e0044  alvo_vel_x
    bmi.b   loc_21CD0                               ; 21CBC  6b12
    moveq   #$1, d1                                 ; 21CBE  7201
    bra.b   loc_21CD0                               ; 21CC0  600e
loc_21CC2:
    bclr.b  #$7, $c(a6)                             ; 21CC2  08ae0007000c  direcao(b7)/costas(b4)
    tst.w   $44(a6)                                 ; 21CC8  4a6e0044  alvo_vel_x
    bpl.b   loc_21CD0                               ; 21CCC  6a02
    moveq   #$1, d1                                 ; 21CCE  7201
loc_21CD0:
    bset.b  #$4, $c(a6)                             ; 21CD0  08ee0004000c  direcao(b7)/costas(b4)
    move.w  $30(a5), d0                             ; 21CD6  302d0030
    addq.w  #$4, d0                                 ; 21CDA  5840
    sub.w   $30(a6), d0                             ; 21CDC  906e0030  z_base
    bpl.b   loc_21CE8                               ; 21CE0  6a06
    bclr.b  #$4, $c(a6)                             ; 21CE2  08ae0004000c  direcao(b7)/costas(b4)
loc_21CE8:
    btst.b  #$4, $c(a6)                             ; 21CE8  082e0004000c  direcao(b7)/costas(b4)
    beq.b   loc_21D04                               ; 21CEE  6714
    lea.l   $224de(pc), a0                          ; 21CF0  41fa07ec  script_224DE
    tst.w   $4a(a6)                                 ; 21CF4  4a6e004a  alvo_vel_z
    bmi.b   loc_21CFE                               ; 21CF8  6b04
    tst.w   d1                                      ; 21CFA  4a41
    beq.b   loc_21D16                               ; 21CFC  6718
loc_21CFE:
    lea.l   $22532(pc), a0                          ; 21CFE  41fa0832  script_22532
    bra.b   loc_21D16                               ; 21D02  6012
loc_21D04:
    lea.l   $22586(pc), a0                          ; 21D04  41fa0880  script_22586
    tst.w   $4a(a6)                                 ; 21D08  4a6e004a  alvo_vel_z
    bpl.b   loc_21D12                               ; 21D0C  6a04
    tst.w   d1                                      ; 21D0E  4a41
    beq.b   loc_21D16                               ; 21D10  6704
loc_21D12:
    lea.l   $225da(pc), a0                          ; 21D12  41fa08c6  script_225DA
loc_21D16:
    cmp.b   $25(a6), d1                             ; 21D16  b22e0025
    beq.b   loc_21D24                               ; 21D1A  6708
    neg.b   $23(a6)                                 ; 21D1C  442e0023  passo_do_script
    addq.b  #$5, $23(a6)                            ; 21D20  5a2e0023  passo_do_script
loc_21D24:
    move.b  d1, $25(a6)                             ; 21D24  1d410025
    move.l  a0, $28(a6)                             ; 21D28  2d480028  script
    tst.w   $44(a6)                                 ; 21D2C  4a6e0044  alvo_vel_x
    bne.w   loc_2232A                               ; 21D30  660005f8
    tst.w   $4a(a6)                                 ; 21D34  4a6e004a  alvo_vel_z
    bne.w   loc_2232A                               ; 21D38  660005f0
    addq.b  #$1, $24(a6)                            ; 21D3C  522e0024  duracao_do_passo
    bra.w   loc_2232A                               ; 21D40  600005e8
loc_21D44:
    clr.b   $3c(a6)                                 ; 21D44  422e003c
    move.w  #$20, d0                                ; 21D48  303c0020
    neg.w   d7                                      ; 21D4C  4447
    move.w  #$300, $44(a6)                          ; 21D4E  3d7c03000044  alvo_vel_x
    lea.l   $2262e(pc), a0                          ; 21D54  41fa08d8  script_2262E
    bra.b   loc_21D6E                               ; 21D58  6014
loc_21D5A:
    move.b  #$1, $3c(a6)                            ; 21D5A  1d7c0001003c
    move.w  #$ffa0, d0                              ; 21D60  303cffa0
    move.w  #$400, $44(a6)                          ; 21D64  3d7c04000044  alvo_vel_x
    lea.l   $22682(pc), a0                          ; 21D6A  41fa0916  script_22682
loc_21D6E:
    move.l  a0, $28(a6)                             ; 21D6E  2d480028  script
    bclr.b  #$7, $c(a6)                             ; 21D72  08ae0007000c  direcao(b7)/costas(b4)
    move.w  #$80, $42(a6)                           ; 21D78  3d7c00800042  acel_x
    tst.w   d7                                      ; 21D7E  4a47
    bmi.b   loc_21D8E                               ; 21D80  6b0c
    bset.b  #$7, $c(a6)                             ; 21D82  08ee0007000c  direcao(b7)/costas(b4)
    neg.w   $44(a6)                                 ; 21D88  446e0044  alvo_vel_x
    neg.w   d0                                      ; 21D8C  4440
loc_21D8E:
    add.w   $2c(a5), d0                             ; 21D8E  d06d002c
    move.w  d0, $3a(a6)                             ; 21D92  3d40003a
    move.b  #$2, $22(a6)                            ; 21D96  1d7c00020022  estado
    moveq   #$0, d0                                 ; 21D9C  7000
    move.w  d0, $46(a6)                             ; 21D9E  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 21DA2  3d40004a  alvo_vel_z
    move.b  d0, $23(a6)                             ; 21DA6  1d400023  passo_do_script
    move.b  #$1, $24(a6)                            ; 21DAA  1d7c00010024  duracao_do_passo

; --------------------------------------------------------------------------------
amazona_1_estado_02_investida:
    move.w  $3a(a6), d0                             ; 21DB0  302e003a
    sub.w   $2c(a6), d0                             ; 21DB4  906e002c  x_base
    tst.w   $44(a6)                                 ; 21DB8  4a6e0044  alvo_vel_x
    bmi.b   loc_21DC4                               ; 21DBC  6b06
    tst.w   d0                                      ; 21DBE  4a40
    bpl.b   loc_21DC8                               ; 21DC0  6a06
    bra.b   loc_21DE8                               ; 21DC2  6024
loc_21DC4:
    tst.w   d0                                      ; 21DC4  4a40
    bpl.b   loc_21DE8                               ; 21DC6  6a20
loc_21DC8:
    move.b  $58(a6), d0                             ; 21DC8  102e0058  colisao
    andi.w  #$c0, d0                                ; 21DCC  024000c0
    beq.w   loc_2232A                               ; 21DD0  67000558
    cmpi.w  #$41, $66(a6)                           ; 21DD4  0c6e00410066  altura_do_degrau
    bcs.w   loc_21E68                               ; 21DDA  6500008c
    move.b  #$1e, $64(a6)                           ; 21DDE  1d7c001e0064  espera
    bra.w   loc_21A06                               ; 21DE4  6000fc20
loc_21DE8:
    tst.b   $3c(a6)                                 ; 21DE8  4a2e003c
    bne.b   loc_21DF2                               ; 21DEC  6604
    bra.w   loc_21A06                               ; 21DEE  6000fc16
loc_21DF2:
    move.b  #$3, $22(a6)                            ; 21DF2  1d7c00030022  estado
    move.w  #$fd00, $4c(a6)                         ; 21DF8  3d7cfd00004c  vel_y
    clr.b   $23(a6)                                 ; 21DFE  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 21E02  1d7c00010024  duracao_do_passo
    lea.l   $227ca(pc), a0                          ; 21E08  41fa09c0  script_227CA
    move.l  a0, $28(a6)                             ; 21E0C  2d480028  script
    bclr.b  #$4, $58(a6)                            ; 21E10  08ae00040058  colisao
    clr.b   $25(a6)                                 ; 21E16  422e0025

; --------------------------------------------------------------------------------
amazona_1_estado_03_salto_da_investida:
    btst.b  #$4, $58(a6)                            ; 21E1A  082e00040058  colisao
    bne.b   loc_21E4A                               ; 21E20  6628
    tst.b   $25(a6)                                 ; 21E22  4a2e0025
    bne.b   loc_21E42                               ; 21E26  661a
    move.b  $58(a6), d0                             ; 21E28  102e0058  colisao
    andi.w  #$c0, d0                                ; 21E2C  024000c0
    bne.b   loc_21E42                               ; 21E30  6610
    moveq   #$1, d5                                 ; 21E32  7a01
    move.l  a5, -(a7)                               ; 21E34  2f0d
    moveq   #$0, d0                                 ; 21E36  7000
    movea.l (a7)+, a5                               ; 21E38  2a5f
    tst.b   d0                                      ; 21E3A  4a00
    beq.w   loc_2232A                               ; 21E3C  670004ec
    bra.b   loc_21E4A                               ; 21E40  6008
loc_21E42:
    clr.w   $40(a6)                                 ; 21E42  426e0040  vel_x
    clr.w   $44(a6)                                 ; 21E46  426e0044  alvo_vel_x
loc_21E4A:
    move.b  #$80, d6                                ; 21E4A  1c3c0080
    moveq   #$0, d7                                 ; 21E4E  7e00
    tst.w   $44(a6)                                 ; 21E50  4a6e0044  alvo_vel_x
    bmi.w   loc_21A06                               ; 21E54  6b00fbb0
    move.b  #$40, d6                                ; 21E58  1c3c0040
    bra.w   loc_21A06                               ; 21E5C  6000fba8

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_21E60:
    move.b  #$5, $22(a6)                            ; 21E60  1d7c00050022  estado
    bra.b   loc_21E6E                               ; 21E66  6006
loc_21E68:
    move.b  #$4, $22(a6)                            ; 21E68  1d7c00040022  estado
loc_21E6E:
    lea.l   $227e2(pc), a0                          ; 21E6E  41fa0972  script_227E2
    move.l  a0, $28(a6)                             ; 21E72  2d480028  script
    move.b  #$7, $24(a6)                            ; 21E76  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 21E7C  7000
    move.b  d0, $23(a6)                             ; 21E7E  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 21E82  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 21E86  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 21E8A  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 21E8E  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 21E92  3d40004a  alvo_vel_z
    move.w  #$10, $42(a6)                           ; 21E96  3d7c00100042  acel_x
    bclr.b  #$4, $58(a6)                            ; 21E9C  08ae00040058  colisao

; --------------------------------------------------------------------------------
amazona_1_estado_04_salto_de_degrau:
    cmpi.b  #$1, $23(a6)                            ; 21EA2  0c2e00010023  passo_do_script
    bcs.w   loc_2232A                               ; 21EA8  65000480
    bne.b   loc_21ED2                               ; 21EAC  6624
    cmpi.b  #$1, $24(a6)                            ; 21EAE  0c2e00010024  duracao_do_passo
    bne.w   loc_2232A                               ; 21EB4  66000474
    move.w  #$fa00, d0                              ; 21EB8  303cfa00
    cmpi.b  #$4, $22(a6)                            ; 21EBC  0c2e00040022  estado
    beq.b   loc_21EC8                               ; 21EC2  6704
    move.w  #$f800, d0                              ; 21EC4  303cf800
loc_21EC8:
    move.w  d0, $4c(a6)                             ; 21EC8  3d40004c  vel_y
    bclr.b  #$4, $58(a6)                            ; 21ECC  08ae00040058  colisao
loc_21ED2:
    btst.b  #$4, $58(a6)                            ; 21ED2  082e00040058  colisao
    bne.b   loc_21F08                               ; 21ED8  662e
    move.b  #$ff, $24(a6)                           ; 21EDA  1d7c00ff0024  duracao_do_passo
    move.b  #$2, $23(a6)                            ; 21EE0  1d7c00020023  passo_do_script
    tst.b   $4c(a6)                                 ; 21EE6  4a2e004c  vel_y
    bmi.b   loc_21EF2                               ; 21EEA  6b06
    move.b  #$3, $23(a6)                            ; 21EEC  1d7c00030023  passo_do_script
loc_21EF2:
    move.w  #$ff00, d1                              ; 21EF2  323cff00
    btst.b  #$7, $c(a6)                             ; 21EF6  082e0007000c  direcao(b7)/costas(b4)
    bne.b   loc_21F00                               ; 21EFC  6602
    neg.w   d1                                      ; 21EFE  4441
loc_21F00:
    move.w  d1, $44(a6)                             ; 21F00  3d410044  alvo_vel_x
    bra.w   loc_2232A                               ; 21F04  60000424
loc_21F08:
    cmpi.b  #$4, $23(a6)                            ; 21F08  0c2e00040023  passo_do_script
    beq.b   loc_21F38                               ; 21F0E  6728
    move.b  #$4, $22(a6)                            ; 21F10  1d7c00040022  estado
    lea.l   $227e2(pc), a0                          ; 21F16  41fa08ca  script_227E2
    move.l  a0, $28(a6)                             ; 21F1A  2d480028  script
    move.b  #$4, $23(a6)                            ; 21F1E  1d7c00040023  passo_do_script
    move.b  #$7, $24(a6)                            ; 21F24  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 21F2A  7000
    move.w  d0, $40(a6)                             ; 21F2C  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 21F30  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 21F34  3d400044  alvo_vel_x
loc_21F38:
    cmpi.b  #$1, $24(a6)                            ; 21F38  0c2e00010024  duracao_do_passo
    beq.w   loc_21992                               ; 21F3E  6700fa52
    bra.w   loc_2232A                               ; 21F42  600003e6

; --------------------------------------------------------------------------------
amazona_1_estado_25_pulo_contra_montado:
    move.w  $ec2a.w, d0                             ; 21F46  3038ec2a  contador_de_quadros
    andi.w  #$3, d0                                 ; 21F4A  02400003
    move.b  $f(a6), d1                              ; 21F4E  122e000f  fase_de_decisao
    andi.w  #$3, d1                                 ; 21F52  02410003
    cmp.b   d0, d1                                  ; 21F56  b200
    beq.b   loc_21F5E                               ; 21F58  6704
    moveq   #$ff, d3                                ; 21F5A  76ff
    rts                                             ; 21F5C  4e75
loc_21F5E:
    lea.l   $2247a(pc), a1                          ; 21F5E  43fa051a  tabela_de_alcance_dos_golpes_amazona_1
    jmp     ia_escolhe_ataque                       ; 21F62  4ef90000a95a
loc_21F68:
    lea.l   $22496(pc), a0                          ; 21F68  41fa052c  tabela_de_golpes_amazona_1
    add.w   d3, d3                                  ; 21F6C  d643
    add.w   d3, d3                                  ; 21F6E  d643
    movea.l (a0, d3.w), a0                          ; 21F70  20703000
    jmp     (a0)                                    ; 21F74  4ed0

; --------------------------------------------------------------------------------
amazona_1_golpe_0:
    cmpi.b  #$11, $22(a6)                           ; 21F76  0c2e00110022  estado
    beq.b   amazona_1_golpe_1                       ; 21F7C  670c
    move.b  #$10, $22(a6)                           ; 21F7E  1d7c00100022  estado
    lea.l   $226d6(pc), a0                          ; 21F84  41fa0750  script_226D6
    bra.b   loc_21FA6                               ; 21F88  601c

; --------------------------------------------------------------------------------
amazona_1_golpe_1:
    move.b  #$15, $22(a6)                           ; 21F8A  1d7c00150022  estado
    lea.l   $22760(pc), a0                          ; 21F90  41fa07ce  script_22760
    bra.b   loc_21FA6                               ; 21F94  6010

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_21F96:
    move.b  #$18, $22(a6)                           ; 21F96  1d7c00180022  estado
    bchg.b  #$7, $c(a6)                             ; 21F9C  086e0007000c  direcao(b7)/costas(b4)
    lea.l   $227c2(pc), a0                          ; 21FA2  41fa081e
loc_21FA6:
    move.l  a0, $28(a6)                             ; 21FA6  2d480028  script
    move.b  #$1, $24(a6)                            ; 21FAA  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 21FB0  7000
    move.b  d0, $23(a6)                             ; 21FB2  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 21FB6  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 21FBA  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 21FBE  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 21FC2  3d400046  vel_z
    move.w  d0, $48(a6)                             ; 21FC6  3d400048  acel_z
    move.w  d0, $4a(a6)                             ; 21FCA  3d40004a  alvo_vel_z
    move.b  #$98, $3e(a6)                           ; 21FCE  1d7c0098003e  som_do_golpe

; --------------------------------------------------------------------------------
amazona_1_estado_16_ataque_1:
    tst.b   $23(a6)                                 ; 21FD4  4a2e0023  passo_do_script
    bne.w   loc_2232A                               ; 21FD8  66000350
    cmpi.b  #$2, $24(a6)                            ; 21FDC  0c2e00020024  duracao_do_passo
    bcs.w   loc_2232A                               ; 21FE2  65000346
    beq.w   loc_21992                               ; 21FE6  6700f9aa
    bsr.w   amazona_1_estado_25_pulo_contra_montado ; 21FEA  6100ff5a
    tst.w   d3                                      ; 21FEE  4a43
    bpl.w   loc_21F68                               ; 21FF0  6a00ff76
    bra.w   loc_2232A                               ; 21FF4  60000334

; --------------------------------------------------------------------------------
amazona_1_reacao_00:
    cmpi.b  #$2, $7b(a6)                            ; 21FF8  0c2e0002007b  vulnerabilidade
    bcc.w   amazona_1_reacao_04                     ; 21FFE  640000a0
    tst.b   $70(a6)                                 ; 22002  4a2e0070  energia
    beq.w   amazona_1_reacao_04                     ; 22006  67000098
    moveq   #$93, d0                                ; 2200A  7093
    tst.b   $7b(a6)                                 ; 2200C  4a2e007b  vulnerabilidade
    bne.b   amazona_1_reacao_01                     ; 22010  660c
    move.b  #$6, $22(a6)                            ; 22012  1d7c00060022  estado
    lea.l   $2282a(pc), a0                          ; 22018  41fa0810  script_2282A
    bra.b   loc_2204C                               ; 2201C  602e

; --------------------------------------------------------------------------------
amazona_1_reacao_01:
    moveq   #$93, d0                                ; 2201E  7093
    move.b  #$2, $79(a6)                            ; 22020  1d7c00020079  golpe_recebido
    move.b  #$7, $22(a6)                            ; 22026  1d7c00070022  estado
    lea.l   $2284e(pc), a0                          ; 2202C  41fa0820  script_2284E
    bra.b   loc_2204C                               ; 22030  601a

; --------------------------------------------------------------------------------
amazona_1_reacao_02:
    moveq   #$94, d0                                ; 22032  7094
    move.b  #$8, $22(a6)                            ; 22034  1d7c00080022  estado
    lea.l   $2287e(pc), a0                          ; 2203A  41fa0842  script_2287E
    bra.b   loc_2204C                               ; 2203E  600c

; --------------------------------------------------------------------------------
amazona_1_reacao_03:
    moveq   #$94, d0                                ; 22040  7094
    move.b  #$9, $22(a6)                            ; 22042  1d7c00090022  estado
    lea.l   $2287e(pc), a0                          ; 22048  41fa0834  script_2287E
loc_2204C:
    move.b  $79(a6), $7b(a6)                        ; 2204C  1d6e0079007b  golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                 ; 22052  422e0079  golpe_recebido
    move.l  a0, $28(a6)                             ; 22056  2d480028  script
    jsr     toca_som                                ; 2205A  4eb900003616  Poe o comando D0 na fila $EC40.
    clr.b   $23(a6)                                 ; 22060  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 22064  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 2206A  7000
    move.w  d0, $40(a6)                             ; 2206C  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 22070  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 22074  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 22078  3d40004a  alvo_vel_z
    move.b  $7a(a6), d0                             ; 2207C  102e007a
    jmp     desconta_energia                        ; 22080  4ef90000c726

; --------------------------------------------------------------------------------
amazona_1_estado_06_atingido_1:
    tst.b   $23(a6)                                 ; 22086  4a2e0023  passo_do_script
    bne.w   loc_2232A                               ; 2208A  6600029e
    cmpi.b  #$2, $24(a6)                            ; 2208E  0c2e00020024  duracao_do_passo
    bne.w   loc_2232A                               ; 22094  66000294
    clr.b   $7b(a6)                                 ; 22098  422e007b  vulnerabilidade
    bra.w   loc_21992                               ; 2209C  6000f8f4

; --------------------------------------------------------------------------------
amazona_1_reacao_04:
    move.b  #$ff, $79(a6)                           ; 220A0  1d7c00ff0079  golpe_recebido
    move.b  #$a, $22(a6)                            ; 220A6  1d7c000a0022  estado
    lea.l   $228a2(pc), a0                          ; 220AC  41fa07f4  script_228A2
    bra.b   loc_220C2                               ; 220B0  6010

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_220B2:
    move.b  #$ff, $79(a6)                           ; 220B2  1d7c00ff0079  golpe_recebido
    move.b  #$b, $22(a6)                            ; 220B8  1d7c000b0022  estado
    lea.l   $228a2(pc), a0                          ; 220BE  41fa07e2  script_228A2
loc_220C2:
    move.b  $79(a6), $7b(a6)                        ; 220C2  1d6e0079007b  golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                 ; 220C8  422e0079  golpe_recebido
    move.l  a0, $28(a6)                             ; 220CC  2d480028  script
    clr.b   $23(a6)                                 ; 220D0  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 220D4  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 220DA  7000
    move.w  d0, $46(a6)                             ; 220DC  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 220E0  3d40004a  alvo_vel_z
    move.w  #$fd00, d1                              ; 220E4  323cfd00
    btst.b  #$7, $c(a6)                             ; 220E8  082e0007000c  direcao(b7)/costas(b4)
    beq.b   loc_220F2                               ; 220EE  6702
    neg.w   d1                                      ; 220F0  4441
loc_220F2:
    move.w  #$fc00, $4c(a6)                         ; 220F2  3d7cfc00004c  vel_y
    move.w  d1, $40(a6)                             ; 220F8  3d410040  vel_x
    move.w  d1, $44(a6)                             ; 220FC  3d410044  alvo_vel_x
    bclr.b  #$4, $58(a6)                            ; 22100  08ae00040058  colisao
    move.b  $7a(a6), d0                             ; 22106  102e007a
    jsr     desconta_energia                        ; 2210A  4eb90000c726  Desconta D0 da energia +$70.
    moveq   #$95, d0                                ; 22110  7095
    jsr     toca_som                                ; 22112  4eb900003616  Poe o comando D0 na fila $EC40.
    tst.b   $70(a6)                                 ; 22118  4a2e0070  energia
    bne.b   loc_22128                               ; 2211C  660a
    moveq   #$1, d1                                 ; 2211E  7201
    jsr     sub_195E2                               ; 22120  4eb9000195e2
    moveq   #$49, d0                                ; 22126  7049
loc_22128:
    jmp     toca_som                                ; 22128  4ef900003616

; --------------------------------------------------------------------------------
amazona_1_estado_10_derrubado_1:
    btst.b  #$4, $58(a6)                            ; 2212E  082e00040058  colisao
    bne.w   loc_221E2                               ; 22134  660000ac
    bra.w   loc_2232A                               ; 22138  600001f0

; --------------------------------------------------------------------------------
amazona_1_reacao_06:
    move.b  #$ff, $7b(a6)                           ; 2213C  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 22142  422e0079  golpe_recebido
    move.b  #$c, $22(a6)                            ; 22146  1d7c000c0022  estado
    lea.l   $228ea(pc), a0                          ; 2214C  41fa079c  script_228EA
    move.l  a0, $28(a6)                             ; 22150  2d480028  script
    clr.b   $23(a6)                                 ; 22154  422e0023  passo_do_script
    move.b  #$d, $24(a6)                            ; 22158  1d7c000d0024  duracao_do_passo
    moveq   #$0, d0                                 ; 2215E  7000
    move.w  d0, $40(a6)                             ; 22160  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 22164  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 22168  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 2216C  3d40004a  alvo_vel_z
    rts                                             ; 22170  4e75

; --------------------------------------------------------------------------------
amazona_1_estado_12_arremessado:
    cmpi.b  #$4, $23(a6)                            ; 22172  0c2e00040023  passo_do_script
    beq.b   loc_221B2                               ; 22178  6738
    bcs.w   loc_2232A                               ; 2217A  650001ae
    btst.b  #$4, $58(a6)                            ; 2217E  082e00040058  colisao
    beq.w   loc_2232A                               ; 22184  670001a4
    moveq   #$4, d0                                 ; 22188  7004
    jsr     desconta_energia                        ; 2218A  4eb90000c726  Desconta D0 da energia +$70.
    bchg.b  #$7, $c(a6)                             ; 22190  086e0007000c  direcao(b7)/costas(b4)
    tst.b   $70(a6)                                 ; 22196  4a2e0070  energia
    bne.w   loc_221E2                               ; 2219A  66000046
    moveq   #$1, d1                                 ; 2219E  7201
    jsr     sub_195E2                               ; 221A0  4eb9000195e2
    moveq   #$49, d0                                ; 221A6  7049
    jsr     toca_som                                ; 221A8  4eb900003616  Poe o comando D0 na fila $EC40.
    bra.w   loc_221E2                               ; 221AE  60000032
loc_221B2:
    move.w  #$ffd0, d0                              ; 221B2  303cffd0
    move.w  #$fd00, d1                              ; 221B6  323cfd00
    btst.b  #$7, $c(a6)                             ; 221BA  082e0007000c  direcao(b7)/costas(b4)
    beq.b   loc_221C6                               ; 221C0  6704
    neg.w   d0                                      ; 221C2  4440
    neg.w   d1                                      ; 221C4  4441
loc_221C6:
    add.w   d0, $10(a6)                             ; 221C6  d16e0010  x
    subi.w  #$30, $18(a6)                           ; 221CA  046e00300018  y
    move.w  #$fe00, $4c(a6)                         ; 221D0  3d7cfe00004c  vel_y
    move.w  d1, $40(a6)                             ; 221D6  3d410040  vel_x
    move.w  d1, $44(a6)                             ; 221DA  3d410044  alvo_vel_x
    bra.w   loc_2232A                               ; 221DE  6000014a
loc_221E2:
    move.b  #$1, $eca5.w                            ; 221E2  11fc0001eca5
    tst.b   $70(a6)                                 ; 221E8  4a2e0070  energia
    beq.w   sub_22246                               ; 221EC  67000058
    move.b  #$ff, $7b(a6)                           ; 221F0  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 221F6  422e0079  golpe_recebido
    move.b  #$d, $22(a6)                            ; 221FA  1d7c000d0022  estado
    lea.l   $2294a(pc), a0                          ; 22200  41fa0748  script_2294A
    move.l  a0, $28(a6)                             ; 22204  2d480028  script
    clr.b   $23(a6)                                 ; 22208  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 2220C  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 22212  7000
    move.w  d0, $40(a6)                             ; 22214  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 22218  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 2221C  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 22220  3d40004a  alvo_vel_z
    moveq   #$97, d0                                ; 22224  7097
    jmp     toca_som                                ; 22226  4ef900003616

; --------------------------------------------------------------------------------
amazona_1_estado_13_levantando:
    tst.b   $23(a6)                                 ; 2222C  4a2e0023  passo_do_script
    bne.w   loc_2232A                               ; 22230  660000f8
    cmpi.b  #$2, $24(a6)                            ; 22234  0c2e00020024  duracao_do_passo
    bne.w   loc_2232A                               ; 2223A  660000ee
    clr.b   $7b(a6)                                 ; 2223E  422e007b  vulnerabilidade
    bra.w   loc_21992                               ; 22242  6000f74e

; --------------------------------------------------------------------------------
sub_22246:
    move.b  #$ff, $7b(a6)                           ; 22246  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 2224C  422e0079  golpe_recebido
    move.b  #$e, $22(a6)                            ; 22250  1d7c000e0022  estado
    lea.l   $2297a(pc), a0                          ; 22256  41fa0722  script_2297A
    move.l  a0, $28(a6)                             ; 2225A  2d480028  script
    clr.b   $23(a6)                                 ; 2225E  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 22262  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 22268  7000
    move.w  d0, $40(a6)                             ; 2226A  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 2226E  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 22272  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 22276  3d40004a  alvo_vel_z
    moveq   #$97, d0                                ; 2227A  7097
    jmp     toca_som                                ; 2227C  4ef900003616

; --------------------------------------------------------------------------------
amazona_1_estado_14_morrendo:
    tst.b   $23(a6)                                 ; 22282  4a2e0023  passo_do_script
    beq.w   loc_2232A                               ; 22286  670000a2
    bsr.b   sub_2228E                               ; 2228A  6102
    bra.b   amazona_1_estado_15_sumindo             ; 2228C  6046

; --------------------------------------------------------------------------------
sub_2228E:
    move.b  #$ff, $7b(a6)                           ; 2228E  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 22294  422e0079  golpe_recebido
    move.b  #$f, $22(a6)                            ; 22298  1d7c000f0022  estado
    lea.l   $2299e(pc), a0                          ; 2229E  41fa06fe  script_2299E
    move.l  a0, $28(a6)                             ; 222A2  2d480028  script
    clr.b   $23(a6)                                 ; 222A6  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 222AA  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 222B0  7000
    move.w  d0, $40(a6)                             ; 222B2  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 222B6  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 222BA  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 222BE  3d40004a  alvo_vel_z
    subq.w  #$1, $ed5a.w                            ; 222C2  5378ed5a  inimigos_vivos
    move.b  $b(a6), $3f(a6)                         ; 222C6  1d6e000b003f  paleta; variante
    move.b  #$1e, $26(a6)                           ; 222CC  1d7c001e0026  temporizador
    rts                                             ; 222D2  4e75

; --------------------------------------------------------------------------------
amazona_1_estado_15_sumindo:
    btst.b  #$3, $0(a6)                             ; 222D4  082e00030000  flags
    beq.b   loc_22316                               ; 222DA  673a
    tst.b   $26(a6)                                 ; 222DC  4a2e0026  temporizador
    beq.w   loc_2232A                               ; 222E0  67000048
    subq.b  #$1, $26(a6)                            ; 222E4  532e0026  temporizador
    bne.b   loc_222F2                               ; 222E8  6608
    move.b  #$66, $b(a6)                            ; 222EA  1d7c0066000b  paleta
    bra.b   loc_22306                               ; 222F0  6014
loc_222F2:
    move.b  $3f(a6), $b(a6)                         ; 222F2  1d6e003f000b  variante; paleta
    btst.b  #$0, $26(a6)                            ; 222F8  082e00000026  temporizador
    bne.b   loc_22306                               ; 222FE  6606
    move.b  #$0, $b(a6)                             ; 22300  1d7c0000000b  paleta
loc_22306:
    jsr     libera_paleta                           ; 22306  4eb90000400e  Libera a linha de paleta do objeto.
    jsr     aloca_paleta                            ; 2230C  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    bra.w   loc_2232A                               ; 22312  60000016
loc_22316:
    clr.b   $7b(a6)                                 ; 22316  422e007b  vulnerabilidade
    clr.w   $0(a6)                                  ; 2231A  426e0000  flags
    jsr     libera_paleta                           ; 2231E  4eb90000400e  Libera a linha de paleta do objeto.
    jmp     oculta_sprite                           ; 22324  4ef900004400
loc_2232A:
    jsr     acelera_x                               ; 2232A  4eb9000045c4  Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z                               ; 22330  4eb9000045d8  Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade                               ; 22336  4eb900004626  Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao                         ; 2233C  4eb90000458e  Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     colisao_cenario                         ; 22342  4eb90000c42c  Compara com o mapa de alturas.
    jsr     ia_distancias                           ; 22348  4eb90000ca6e  Distancia ao quadrado ate cada jogador e escolha do alvo.
    jsr     ia_montaria_livre                       ; 2234E  4eb90000c924  Procura montaria sem dono mais proxima que o jogador.
    jsr     script_com_caixa_salvando               ; 22354  4eb90000bd54  Salva a posicao base e cai em $BD66.
    jsr     toca_som_do_golpe                       ; 2235A  4eb90000a938  Toca +$3E no segundo passo do script.
    cmpi.b  #$17, $22(a6)                           ; 22360  0c2e00170022  estado
    beq.b   loc_2238A                               ; 22366  6722
    jsr     sub_0ADB2                               ; 22368  4eb90000adb2
    tst.b   d0                                      ; 2236E  4a00
    beq.b   loc_22398                               ; 22370  6726
    cmpi.b  #$10, $22(a6)                           ; 22372  0c2e00100022  estado
    bne.b   loc_2238A                               ; 22378  6610
    move.b  #$11, $22(a6)                           ; 2237A  1d7c00110022  estado
    lea.l   $226d6(pc), a0                          ; 22380  41fa0354  script_226D6
    move.l  a0, $28(a6)                             ; 22384  2d480028  script
    bra.b   loc_22398                               ; 22388  600e
loc_2238A:
    cmpi.b  #$3, $22(a6)                            ; 2238A  0c2e00030022  estado
    bne.b   loc_22398                               ; 22390  6606
    move.b  #$1, $25(a6)                            ; 22392  1d7c00010025
loc_22398:
    jmp     desenha_base_centro                     ; 22398  4ef9000041fa

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_2239E:
    cmpi.b  #$e, $22(a6)                            ; 2239E  0c2e000e0022  estado
    bne.b   loc_223B4                               ; 223A4  660e
    btst.b  #$0, $24(a6)                            ; 223A6  082e00000024  duracao_do_passo
    beq.b   loc_223B4                               ; 223AC  6706
    jmp     oculta_sprite                           ; 223AE  4ef900004400
loc_223B4:
    jmp     desenha_base_centro                     ; 223B4  4ef9000041fa
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 223BA
    dc.w    $4E71,$4E71,$4E71,$4E71,$5100,$3100,$4100,$2100; 223CA
    dc.w    $0400,$3900,$2900,$4900                     ; 223DA

tabela_de_estados_amazona_1:            ; 223E2
    dc.l    amazona_1_estado_00_parado                  ; [00] $219BE
    dc.l    amazona_1_estado_01_perseguindo             ; [01] $21A20
    dc.l    amazona_1_estado_02_investida               ; [02] $21DB0
    dc.l    amazona_1_estado_03_salto_da_investida      ; [03] $21E1A
    dc.l    amazona_1_estado_04_salto_de_degrau         ; [04] $21EA2
    dc.l    amazona_1_estado_04_salto_de_degrau         ; [05] $21EA2
    dc.l    amazona_1_estado_06_atingido_1              ; [06] $22086
    dc.l    amazona_1_estado_06_atingido_1              ; [07] $22086
    dc.l    amazona_1_estado_06_atingido_1              ; [08] $22086
    dc.l    amazona_1_estado_06_atingido_1              ; [09] $22086
    dc.l    amazona_1_estado_10_derrubado_1             ; [10] $2212E
    dc.l    amazona_1_estado_10_derrubado_1             ; [11] $2212E
    dc.l    amazona_1_estado_12_arremessado             ; [12] $22172
    dc.l    amazona_1_estado_13_levantando              ; [13] $2222C
    dc.l    amazona_1_estado_14_morrendo                ; [14] $22282
    dc.l    amazona_1_estado_15_sumindo                 ; [15] $222D4
    dc.l    amazona_1_estado_16_ataque_1                ; [16] $21FD4
    dc.l    amazona_1_estado_16_ataque_1                ; [17] $21FD4
    dc.l    amazona_1_estado_16_ataque_1                ; [18] $21FD4
    dc.l    amazona_1_estado_16_ataque_1                ; [19] $21FD4
    dc.l    amazona_1_estado_16_ataque_1                ; [20] $21FD4
    dc.l    amazona_1_estado_16_ataque_1                ; [21] $21FD4
    dc.l    amazona_1_estado_16_ataque_1                ; [22] $21FD4
    dc.l    amazona_1_estado_16_ataque_1                ; [23] $21FD4
    dc.l    amazona_1_estado_16_ataque_1                ; [24] $21FD4
    dc.l    amazona_1_estado_25_pulo_contra_montado     ; [25] $21F46
    dc.l    amazona_1_estado_25_pulo_contra_montado     ; [26] $21F46

tabela_de_reacoes_amazona_1:            ; 2244E
    dc.l    amazona_1_reacao_00                         ; [00] $21FF8
    dc.l    amazona_1_reacao_01                         ; [01] $2201E
    dc.l    amazona_1_reacao_02                         ; [02] $22032
    dc.l    amazona_1_reacao_03                         ; [03] $22040
    dc.l    amazona_1_reacao_04                         ; [04] $220A0
    dc.l    amazona_1_reacao_04                         ; [05] $220A0
    dc.l    amazona_1_reacao_06                         ; [06] $2213C
    dc.l    amazona_1_reacao_06                         ; [07] $2213C
    dc.l    amazona_1_reacao_06                         ; [08] $2213C
    dc.l    amazona_1_reacao_06                         ; [09] $2213C
    dc.l    amazona_1_reacao_06                         ; [10] $2213C
tabela_de_alcance_dos_golpes_amazona_1:            ; 2247A
    dc.l    script_226D6                                ; [00] $226D6
    dc.l    script_22760                                ; [01] $22760
    dc.l    script_22760                                ; [02] $22760
    dc.l    script_22760                                ; [03] $22760
    dc.l    script_22760                                ; [04] $22760
    dc.l    script_22760                                ; [05] $22760
    dc.l    script_22760                                ; [06] $22760
tabela_de_golpes_amazona_1:            ; 22496
    dc.l    amazona_1_golpe_0                           ; [00] $21F76
    dc.l    amazona_1_golpe_1                           ; [01] $21F8A
    dc.l    amazona_1_golpe_1                           ; [02] $21F8A
    dc.l    amazona_1_golpe_1                           ; [03] $21F8A
    dc.l    amazona_1_golpe_1                           ; [04] $21F8A
    dc.l    amazona_1_golpe_1                           ; [05] $21F8A
    dc.l    amazona_1_golpe_1                           ; [06] $21F8A
    dc.w    $0000,$00FF,$0000,$0000                     ; 224B2

script_224BA:                    ; 224BA  script de 12 bytes por passo, 2 passos
    dc.w    2
    ; dur   6  flags 1  dx    0  dy    0  quadro  764   caixa [-10, 10, -50, 0]
    ; dur  12  flags 1  dx    0  dy    0  quadro  763   caixa [-10, 10, -50, 0]
    dc.b    $06,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$02,$FC
    dc.b    $0C,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$02,$FB
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 224D4

script_224DE:                    ; 224DE  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   4  flags 1  dx    8  dy    4  quadro  700   caixa [-18, 2, -54, -4]
    ; dur   4  flags 1  dx    7  dy    3  quadro  701   caixa [-17, 3, -53, -3]
    ; dur   4  flags 1  dx    8  dy    6  quadro  702   caixa [-18, 2, -56, -6]
    ; dur   4  flags 1  dx    7  dy    5  quadro  703   caixa [-17, 3, -55, -5]
    ; dur   4  flags 1  dx    8  dy    4  quadro  704   caixa [-18, 2, -54, -4]
    ; dur   4  flags 1  dx    8  dy    5  quadro  705   caixa [-18, 2, -55, -5]
    dc.b    $04,$01,$00,$08,$00,$04,$EE,$02,$CA,$FC,$02,$BC
    dc.b    $04,$01,$00,$07,$00,$03,$EF,$03,$CB,$FD,$02,$BD
    dc.b    $04,$01,$00,$08,$00,$06,$EE,$02,$C8,$FA,$02,$BE
    dc.b    $04,$01,$00,$07,$00,$05,$EF,$03,$C9,$FB,$02,$BF
    dc.b    $04,$01,$00,$08,$00,$04,$EE,$02,$CA,$FC,$02,$C0
    dc.b    $04,$01,$00,$08,$00,$05,$EE,$02,$C9,$FB,$02,$C1
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 22528

script_22532:                    ; 22532  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   4  flags 1  dx    8  dy    5  quadro  705   caixa [-18, 2, -55, -5]
    ; dur   4  flags 1  dx    8  dy    4  quadro  704   caixa [-18, 2, -54, -4]
    ; dur   4  flags 1  dx    7  dy    5  quadro  703   caixa [-17, 3, -55, -5]
    ; dur   4  flags 1  dx    8  dy    6  quadro  702   caixa [-18, 2, -56, -6]
    ; dur   4  flags 1  dx    7  dy    3  quadro  701   caixa [-17, 3, -53, -3]
    ; dur   4  flags 1  dx    8  dy    4  quadro  700   caixa [-18, 2, -54, -4]
    dc.b    $04,$01,$00,$08,$00,$05,$EE,$02,$C9,$FB,$02,$C1
    dc.b    $04,$01,$00,$08,$00,$04,$EE,$02,$CA,$FC,$02,$C0
    dc.b    $04,$01,$00,$07,$00,$05,$EF,$03,$C9,$FB,$02,$BF
    dc.b    $04,$01,$00,$08,$00,$06,$EE,$02,$C8,$FA,$02,$BE
    dc.b    $04,$01,$00,$07,$00,$03,$EF,$03,$CB,$FD,$02,$BD
    dc.b    $04,$01,$00,$08,$00,$04,$EE,$02,$CA,$FC,$02,$BC
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2257C

script_22586:                    ; 22586  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   4  flags 1  dx   -5  dy    0  quadro  706   caixa [-5, 15, -50, 0]
    ; dur   4  flags 1  dx   -5  dy    4  quadro  707   caixa [-5, 15, -54, -4]
    ; dur   4  flags 1  dx   -3  dy    3  quadro  708   caixa [-7, 13, -53, -3]
    ; dur   4  flags 1  dx   -4  dy    2  quadro  709   caixa [-6, 14, -52, -2]
    ; dur   4  flags 1  dx   -5  dy    3  quadro  710   caixa [-5, 15, -53, -3]
    ; dur   4  flags 1  dx   -5  dy    5  quadro  711   caixa [-5, 15, -55, -5]
    dc.b    $04,$01,$FF,$FB,$00,$00,$FB,$0F,$CE,$00,$02,$C2
    dc.b    $04,$01,$FF,$FB,$00,$04,$FB,$0F,$CA,$FC,$02,$C3
    dc.b    $04,$01,$FF,$FD,$00,$03,$F9,$0D,$CB,$FD,$02,$C4
    dc.b    $04,$01,$FF,$FC,$00,$02,$FA,$0E,$CC,$FE,$02,$C5
    dc.b    $04,$01,$FF,$FB,$00,$03,$FB,$0F,$CB,$FD,$02,$C6
    dc.b    $04,$01,$FF,$FB,$00,$05,$FB,$0F,$C9,$FB,$02,$C7
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 225D0

script_225DA:                    ; 225DA  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   4  flags 1  dx   -5  dy    5  quadro  711   caixa [-5, 15, -55, -5]
    ; dur   4  flags 1  dx   -5  dy    3  quadro  710   caixa [-5, 15, -53, -3]
    ; dur   4  flags 1  dx   -4  dy    2  quadro  709   caixa [-6, 14, -52, -2]
    ; dur   4  flags 1  dx   -3  dy    3  quadro  708   caixa [-7, 13, -53, -3]
    ; dur   4  flags 1  dx   -5  dy    4  quadro  707   caixa [-5, 15, -54, -4]
    ; dur   4  flags 1  dx   -5  dy    0  quadro  706   caixa [-5, 15, -50, 0]
    dc.b    $04,$01,$FF,$FB,$00,$05,$FB,$0F,$C9,$FB,$02,$C7
    dc.b    $04,$01,$FF,$FB,$00,$03,$FB,$0F,$CB,$FD,$02,$C6
    dc.b    $04,$01,$FF,$FC,$00,$02,$FA,$0E,$CC,$FE,$02,$C5
    dc.b    $04,$01,$FF,$FD,$00,$03,$F9,$0D,$CB,$FD,$02,$C4
    dc.b    $04,$01,$FF,$FB,$00,$04,$FB,$0F,$CA,$FC,$02,$C3
    dc.b    $04,$01,$FF,$FB,$00,$00,$FB,$0F,$CE,$00,$02,$C2
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 22624

script_2262E:                    ; 2262E  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   6  flags 1  dx    0  dy    0  quadro  712   caixa [-10, 10, -50, 0]
    ; dur   6  flags 1  dx    1  dy    0  quadro  713   caixa [-11, 9, -50, 0]
    ; dur   6  flags 1  dx    6  dy    0  quadro  714   caixa [-16, 4, -50, 0]
    ; dur   6  flags 1  dx    1  dy    0  quadro  715   caixa [-11, 9, -50, 0]
    ; dur   6  flags 1  dx    0  dy    0  quadro  716   caixa [-10, 10, -50, 0]
    ; dur   6  flags 1  dx    5  dy    0  quadro  717   caixa [-15, 5, -50, 0]
    dc.b    $06,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$02,$C8
    dc.b    $06,$01,$00,$01,$00,$00,$F5,$09,$CE,$00,$02,$C9
    dc.b    $06,$01,$00,$06,$00,$00,$F0,$04,$CE,$00,$02,$CA
    dc.b    $06,$01,$00,$01,$00,$00,$F5,$09,$CE,$00,$02,$CB
    dc.b    $06,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$02,$CC
    dc.b    $06,$01,$00,$05,$00,$00,$F1,$05,$CE,$00,$02,$CD
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 22678

script_22682:                    ; 22682  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   4  flags 1  dx    0  dy    0  quadro  712   caixa [-10, 10, -50, 0]
    ; dur   4  flags 1  dx    1  dy    0  quadro  713   caixa [-11, 9, -50, 0]
    ; dur   4  flags 1  dx    6  dy    0  quadro  714   caixa [-16, 4, -50, 0]
    ; dur   4  flags 1  dx    1  dy    0  quadro  715   caixa [-11, 9, -50, 0]
    ; dur   4  flags 1  dx    0  dy    0  quadro  716   caixa [-10, 10, -50, 0]
    ; dur   4  flags 1  dx    5  dy    0  quadro  717   caixa [-15, 5, -50, 0]
    dc.b    $04,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$02,$C8
    dc.b    $04,$01,$00,$01,$00,$00,$F5,$09,$CE,$00,$02,$C9
    dc.b    $04,$01,$00,$06,$00,$00,$F0,$04,$CE,$00,$02,$CA
    dc.b    $04,$01,$00,$01,$00,$00,$F5,$09,$CE,$00,$02,$CB
    dc.b    $04,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$02,$CC
    dc.b    $04,$01,$00,$05,$00,$00,$F1,$05,$CE,$00,$02,$CD
    dc.w    $FFFF,$0104,$0005,$0032,$C4E0               ; 226CC

script_226D6:                    ; 226D6  script de 12 bytes por passo, 8 passos
    dc.w    8
    ; dur  10  flags 1  dx   -4  dy    1  quadro  723   caixa [-6, 14, -51, -1]
    ; dur  12  flags 1  dx   -8  dy    0  quadro  718   caixa [-2, 18, -50, 0]
    ; dur   6  flags 1  dx  -10  dy    0  quadro  719   caixa [0, 20, -50, 0]
    ; dur   4  flags 1  dx  -10  dy    0  quadro  720   caixa [0, 20, -50, 0]
    ; dur   4  flags 1  dx   16  dy    0  quadro  721   caixa [-26, -6, -50, 0]
    ; dur   1  flags 1  dx   -2  dy    1  quadro  722   caixa [-8, 12, -51, -1]
    ; dur   3  flags 1  dx   -2  dy    1  quadro  722   caixa [-8, 12, -51, -1]
    ; dur   4  flags 1  dx   -4  dy    1  quadro  723   caixa [-6, 14, -51, -1]
    dc.b    $0A,$01,$FF,$FC,$00,$01,$FA,$0E,$CD,$FF,$02,$D3
    dc.b    $0C,$01,$FF,$F8,$00,$00,$FE,$12,$CE,$00,$02,$CE
    dc.b    $06,$01,$FF,$F6,$00,$00,$00,$14,$CE,$00,$02,$CF
    dc.b    $04,$01,$FF,$F6,$00,$00,$00,$14,$CE,$00,$02,$D0
    dc.b    $04,$01,$00,$10,$00,$00,$E6,$FA,$CE,$00,$02,$D1
    dc.b    $01,$01,$FF,$FE,$00,$01,$F8,$0C,$CD,$FF,$02,$D2
    dc.b    $03,$01,$FF,$FE,$00,$01,$F8,$0C,$CD,$FF,$02,$D2
    dc.b    $04,$01,$FF,$FC,$00,$01,$FA,$0E,$CD,$FF,$02,$D3
    dc.w    $8000,$0000,$8000,$0000,$8000,$0000,$8000,$0000; 22738
    dc.w    $82FD,$FDCF,$82FE,$1600,$82FE,$1600,$8000,$0000; 22748
    dc.w    $0504,$0002,$0032,$C4D8                     ; 22758

script_22760:                    ; 22760  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur  10  flags 1  dx  -10  dy    0  quadro  727   caixa [0, 20, -50, 0]
    ; dur  12  flags 1  dx   -8  dy    0  quadro  724   caixa [-2, 18, -50, 0]
    ; dur   1  flags 1  dx    7  dy    0  quadro  725   caixa [-17, 3, -50, 0]
    ; dur   3  flags 1  dx    7  dy    0  quadro  725   caixa [-17, 3, -50, 0]
    ; dur   4  flags 1  dx   -2  dy    0  quadro  726   caixa [-8, 12, -50, 0]
    ; dur   4  flags 1  dx  -10  dy    0  quadro  727   caixa [0, 20, -50, 0]
    dc.b    $0A,$01,$FF,$F6,$00,$00,$00,$14,$CE,$00,$02,$D7
    dc.b    $0C,$01,$FF,$F8,$00,$00,$FE,$12,$CE,$00,$02,$D4
    dc.b    $01,$01,$00,$07,$00,$00,$EF,$03,$CE,$00,$02,$D5
    dc.b    $03,$01,$00,$07,$00,$00,$EF,$03,$CE,$00,$02,$D5
    dc.b    $04,$01,$FF,$FE,$00,$00,$F8,$0C,$CE,$00,$02,$D6
    dc.b    $04,$01,$FF,$F6,$00,$00,$00,$14,$CE,$00,$02,$D7
    dc.w    $8000,$0000,$8000,$0000,$82FF,$0BE4,$82FF,$0BE4; 227AA
    dc.w    $8300,$1DC7,$8301,$00D1,$0504,$0000,$0020,$D0F0; 227BA

script_227CA:                    ; 227CA  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur   8  flags 1  dx    0  dy    0  quadro  755   caixa [-10, 10, -50, 0]
    dc.b    $08,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$02,$F3
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 227D8

script_227E2:                    ; 227E2  script de 12 bytes por passo, 5 passos
    dc.w    5
    ; dur   8  flags 1  dx    0  dy    0  quadro  739   caixa [-10, 10, -50, 0]
    ; dur   4  flags 1  dx    0  dy    0  quadro  739   caixa [-10, 10, -50, 0]
    ; dur  60  flags 1  dx    4  dy    0  quadro  740   caixa [-14, 6, -50, 0]
    ; dur  60  flags 1  dx    4  dy    0  quadro  741   caixa [-14, 6, -50, 0]
    ; dur   8  flags 1  dx    6  dy    0  quadro  742   caixa [-16, 4, -50, 0]
    dc.b    $08,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$02,$E3
    dc.b    $04,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$02,$E3
    dc.b    $3C,$01,$00,$04,$00,$00,$F2,$06,$CE,$00,$02,$E4
    dc.b    $3C,$01,$00,$04,$00,$00,$F2,$06,$CE,$00,$02,$E5
    dc.b    $08,$01,$00,$06,$00,$00,$F0,$04,$CE,$00,$02,$E6
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 22820

script_2282A:                    ; 2282A  script de 12 bytes por passo, 2 passos
    dc.w    2
    ; dur  60  flags 1  dx    0  dy    0  quadro  753   caixa [-10, 10, -50, 0]
    ; dur  16  flags 1  dx   -2  dy    0  quadro  754   caixa [-8, 12, -50, 0]
    dc.b    $3C,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$02,$F1
    dc.b    $10,$01,$FF,$FE,$00,$00,$F8,$0C,$CE,$00,$02,$F2
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 22844

script_2284E:                    ; 2284E  script de 12 bytes por passo, 3 passos
    dc.w    3
    ; dur  60  flags 1  dx    4  dy    0  quadro  762   caixa [-14, 6, -40, 0]
    ; dur  16  flags 1  dx   -2  dy    0  quadro  754   caixa [-8, 12, -50, 0]
    ; dur   6  flags 1  dx    0  dy    0  quadro  753   caixa [-10, 10, -50, 0]
    dc.b    $3C,$01,$00,$04,$00,$00,$F2,$06,$D8,$00,$02,$FA
    dc.b    $10,$01,$FF,$FE,$00,$00,$F8,$0C,$CE,$00,$02,$F2
    dc.b    $06,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$02,$F1
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 22874

script_2287E:                    ; 2287E  script de 12 bytes por passo, 2 passos
    dc.w    2
    ; dur  60  flags 1  dx    4  dy    0  quadro  762   caixa [-14, 6, -40, 0]
    ; dur  16  flags 1  dx    6  dy    0  quadro  761   caixa [-16, 4, -50, 0]
    dc.b    $3C,$01,$00,$04,$00,$00,$F2,$06,$D8,$00,$02,$FA
    dc.b    $10,$01,$00,$06,$00,$00,$F0,$04,$CE,$00,$02,$F9
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 22898

script_228A2:                    ; 228A2  script de 12 bytes por passo, 5 passos
    dc.w    5
    ; dur  12  flags 1  dx    8  dy    8  quadro  758   caixa [-18, 2, -48, -8]
    ; dur   8  flags 1  dx   -2  dy    0  quadro  754   caixa [-8, 12, -50, 0]
    ; dur  16  flags 1  dx    0  dy    0  quadro  756   caixa [-10, 10, -40, 0]
    ; dur 255  flags 1  dx    8  dy    0  quadro  757   caixa [-18, 2, -40, 0]
    ; dur 255  flags 1  dx    8  dy    0  quadro  757   caixa [-18, 2, -40, 0]
    dc.b    $0C,$01,$00,$08,$00,$08,$EE,$02,$D0,$F8,$02,$F6
    dc.b    $08,$01,$FF,$FE,$00,$00,$F8,$0C,$CE,$00,$02,$F2
    dc.b    $10,$01,$00,$00,$00,$00,$F6,$0A,$D8,$00,$02,$F4
    dc.b    $FF,$01,$00,$08,$00,$00,$EE,$02,$D8,$00,$02,$F5
    dc.b    $FF,$01,$00,$08,$00,$00,$EE,$02,$D8,$00,$02,$F5
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 228E0

script_228EA:                    ; 228EA  script de 12 bytes por passo, 7 passos
    dc.w    7
    ; dur  12  flags 1  dx  -24  dy    0  quadro  761   caixa [24, 24, 0, 0]
    ; dur  12  flags 0  dx   -4  dy   -2  quadro  749   caixa [4, 4, 2, 2]
    ; dur  24  flags 0  dx    4  dy  -16  quadro  750   caixa [-4, -4, 16, 16]
    ; dur   8  flags 0  dx  -16  dy  -24  quadro  751   caixa [16, 16, 24, 24]
    ; dur   1  flags 0  dx  -48  dy  -48  quadro  752   caixa [48, 48, 48, 48]
    ; dur 255  flags 0  dx    0  dy    0  quadro  752   caixa [0, 0, 0, 0]
    ; dur 255  flags 0  dx    0  dy    0  quadro  752   caixa [0, 0, 0, 0]
    dc.b    $0C,$01,$FF,$E8,$00,$00,$18,$18,$00,$00,$02,$F9
    dc.b    $0C,$00,$FF,$FC,$FF,$FE,$04,$04,$02,$02,$02,$ED
    dc.b    $18,$00,$00,$04,$FF,$F0,$FC,$FC,$10,$10,$02,$EE
    dc.b    $08,$00,$FF,$F0,$FF,$E8,$10,$10,$18,$18,$02,$EF
    dc.b    $01,$00,$FF,$D0,$FF,$D0,$30,$30,$30,$30,$02,$F0
    dc.b    $FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$02,$F0
    dc.b    $FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$02,$F0
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 22940

script_2294A:                    ; 2294A  script de 12 bytes por passo, 3 passos
    dc.w    3
    ; dur   8  flags 1  dx    0  dy    0  quadro  760   caixa [-10, 10, -40, 0]
    ; dur  60  flags 1  dx    8  dy    8  quadro  758   caixa [-18, 2, -48, -8]
    ; dur   8  flags 1  dx    0  dy    4  quadro  759   caixa [-10, 10, -44, -4]
    dc.b    $08,$01,$00,$00,$00,$00,$F6,$0A,$D8,$00,$02,$F8
    dc.b    $3C,$01,$00,$08,$00,$08,$EE,$02,$D0,$F8,$02,$F6
    dc.b    $08,$01,$00,$00,$00,$04,$F6,$0A,$D4,$FC,$02,$F7
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 22970

script_2297A:                    ; 2297A  script de 12 bytes por passo, 2 passos
    dc.w    2
    ; dur   1  flags 1  dx    8  dy    8  quadro  758   caixa [-18, 2, -48, -8]
    ; dur   1  flags 1  dx    8  dy    8  quadro  758   caixa [-18, 2, -48, -8]
    dc.b    $01,$01,$00,$08,$00,$08,$EE,$02,$D0,$F8,$02,$F6
    dc.b    $01,$01,$00,$08,$00,$08,$EE,$02,$D0,$F8,$02,$F6
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 22994

script_2299E:                    ; 2299E  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur  60  flags 1  dx    8  dy    8  quadro  758   caixa [-18, 2, -48, -8]
    dc.b    $3C,$01,$00,$08,$00,$08,$EE,$02,$D0,$F8,$02,$F6
    dc.w    $FFFF,$4E71,$4E71                           ; 229AC

; --------------------------------------------------------------------------------
sub_229B2:
    move.b  #$65, $b(a6)                            ; 229B2  1d7c0065000b  paleta
    bsr.b   sub_229E4                               ; 229B8  612a
    move.b  #$5, $79(a6)                            ; 229BA  1d7c00050079  golpe_recebido
    moveq   #$67, d0                                ; 229C0  7067
    jmp     cria_arma                               ; 229C2  4ef90000aeb0

; --------------------------------------------------------------------------------
cria_objeto_229C8:
    move.b  #$10, $70(a6)                           ; 229C8  1d7c00100070  energia
    move.b  #$65, $b(a6)                            ; 229CE  1d7c0065000b  paleta
    bsr.b   sub_229E4                               ; 229D4  610e
    jsr     sub_0C174                               ; 229D6  4eb90000c174
    moveq   #$67, d0                                ; 229DC  7067
    jmp     cria_arma                               ; 229DE  4ef90000aeb0

; --------------------------------------------------------------------------------
sub_229E4:
    move.b  #$12, $3f(a6)                           ; 229E4  1d7c0012003f  variante
    lea.l   $22a1e(pc), a0                          ; 229EA  41fa0032  amazona_2
    move.l  a0, $2(a6)                              ; 229EE  2d480002  manipulador
    lea.l   $2360a(pc), a0                          ; 229F2  41fa0c16  script_2360A
    move.l  a0, $28(a6)                             ; 229F6  2d480028  script
    move.w  #$f808, $52(a6)                         ; 229FA  3d7cf8080052
    move.b  #$1, $24(a6)                            ; 22A00  1d7c00010024  duracao_do_passo
    move.b  #$ff, $71(a6)                           ; 22A06  1d7c00ff0071
    move.b  #$13, $73(a6)                           ; 22A0C  1d7c00130073  golpes_que_da
    move.b  #$7f, $72(a6)                           ; 22A12  1d7c007f0072  golpes_que_recebe
    jmp     aloca_paleta                            ; 22A18  4ef900003f6e

; --------------------------------------------------------------------------------
; Manipulador de objeto.
amazona_2:
    tst.b   $ec9f.w                                 ; 22A1E  4a38ec9f  magia_em_curso
    beq.b   loc_22A40                               ; 22A22  671c
    cmpi.b  #$e, $22(a6)                            ; 22A24  0c2e000e0022  estado
    beq.b   loc_22A3A                               ; 22A2A  670e
    cmpi.b  #$f, $22(a6)                            ; 22A2C  0c2e000f0022  estado
    beq.b   loc_22A3A                               ; 22A32  6706
    jmp     sub_0A8A0                               ; 22A34  4ef90000a8a0
loc_22A3A:
    jmp     desenha_base_centro                     ; 22A3A  4ef9000041fa
loc_22A40:
    tst.b   $64(a6)                                 ; 22A40  4a2e0064  espera
    beq.b   loc_22A62                               ; 22A44  671c
    subq.b  #$1, $64(a6)                            ; 22A46  532e0064  espera
    move.b  $58(a6), d0                             ; 22A4A  102e0058  colisao
    andi.b  #$c0, d0                                ; 22A4E  020000c0
    bne.b   loc_22A62                               ; 22A52  660e
    cmpi.b  #$8, $64(a6)                            ; 22A54  0c2e00080064  espera
    bcs.b   loc_22A62                               ; 22A5A  6506
    move.b  #$7, $64(a6)                            ; 22A5C  1d7c00070064  espera
loc_22A62:
    jsr     restaura_posicao                        ; 22A62  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    jsr     ia_sorteia_temperamento                 ; 22A68  4eb900018c76  A cada 128 quadros troca +$3D.
    bclr.b  #$7, $d(a6)                             ; 22A6E  08ae0007000d
    tst.b   $79(a6)                                 ; 22A74  4a2e0079  golpe_recebido
    beq.b   loc_22A94                               ; 22A78  671a
    clr.w   $74(a6)                                 ; 22A7A  426e0074  parametro_de_aparicao
    lea.l   $2359e(pc), a0                          ; 22A7E  41fa0b1e  tabela_de_reacoes_amazona_2
    moveq   #$0, d0                                 ; 22A82  7000
    move.b  $79(a6), d0                             ; 22A84  102e0079  golpe_recebido
    subq.w  #$1, d0                                 ; 22A88  5340
    add.w   d0, d0                                  ; 22A8A  d040
    add.w   d0, d0                                  ; 22A8C  d040
    movea.l (a0, d0.w), a0                          ; 22A8E  20700000
    jsr     (a0)                                    ; 22A92  4e90
loc_22A94:
    btst.b  #$3, $0(a6)                             ; 22A94  082e00030000  flags
    bne.b   loc_22AC8                               ; 22A9A  662c
    cmpi.b  #$e, $22(a6)                            ; 22A9C  0c2e000e0022  estado
    beq.b   loc_22AC8                               ; 22AA2  6724
    cmpi.b  #$f, $22(a6)                            ; 22AA4  0c2e000f0022  estado
    beq.b   loc_22AC8                               ; 22AAA  671c
    cmpi.w  #$1500, $54(a6)                         ; 22AAC  0c6e15000054  altura_do_chao
    bcs.b   loc_22AC8                               ; 22AB2  6514
    cmpi.w  #$1400, $18(a6)                         ; 22AB4  0c6e14000018  y
    bcs.b   loc_22AC8                               ; 22ABA  650c
    moveq   #$2, d1                                 ; 22ABC  7202
    jsr     ia_perde_registro                       ; 22ABE  4eb9000195b2  Libera o registro e conta a derrota.
    bsr.w   sub_23396                               ; 22AC4  610008d0
loc_22AC8:
    moveq   #$0, d6                                 ; 22AC8  7c00
    moveq   #$0, d7                                 ; 22ACA  7e00
    movea.w $38(a6), a4                             ; 22ACC  386e0038  registro_de_ia
    lea.l   $23532(pc), a0                          ; 22AD0  41fa0a60  tabela_de_estados_amazona_2
    moveq   #$0, d0                                 ; 22AD4  7000
    move.b  $22(a6), d0                             ; 22AD6  102e0022  estado
    add.w   d0, d0                                  ; 22ADA  d040
    add.w   d0, d0                                  ; 22ADC  d040
    movea.l (a0, d0.w), a0                          ; 22ADE  20700000
    jmp     (a0)                                    ; 22AE2  4ed0
loc_22AE4:
    move.b  #$0, $22(a6)                            ; 22AE4  1d7c00000022  estado
    lea.l   $2360a(pc), a0                          ; 22AEA  41fa0b1e  script_2360A
    move.l  a0, $28(a6)                             ; 22AEE  2d480028  script
    andi.b  #$1, $23(a6)                            ; 22AF2  022e00010023  passo_do_script
    move.b  #$1, $24(a6)                            ; 22AF8  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 22AFE  7000
    move.w  d0, $40(a6)                             ; 22B00  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 22B04  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 22B08  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 22B0C  3d40004a  alvo_vel_z

; --------------------------------------------------------------------------------
amazona_2_estado_00_parado:
    tst.w   $74(a6)                                 ; 22B10  4a6e0074  parametro_de_aparicao
    beq.b   loc_22B3C                               ; 22B14  6726
    cmpi.w  #$1000, $74(a6)                         ; 22B16  0c6e10000074  parametro_de_aparicao
    bcs.b   loc_22B30                               ; 22B1C  6512
    move.w  $74(a6), d0                             ; 22B1E  302e0074  parametro_de_aparicao
    andi.w  #$f, d0                                 ; 22B22  0240000f
    cmp.w   $ed5a.w, d0                             ; 22B26  b078ed5a  inimigos_vivos
    bcc.b   loc_22B38                               ; 22B2A  640c
    bra.w   loc_2347A                               ; 22B2C  6000094c
loc_22B30:
    subq.w  #$1, $74(a6)                            ; 22B30  536e0074  parametro_de_aparicao
    bra.w   loc_2347A                               ; 22B34  60000944
loc_22B38:
    clr.w   $74(a6)                                 ; 22B38  426e0074  parametro_de_aparicao
loc_22B3C:
    bsr.w   amazona_2_estado_25_pulo_contra_montado ; 22B3C  61000558
    tst.w   d3                                      ; 22B40  4a43
    bpl.w   loc_230B8                               ; 22B42  6a000574
    tst.b   $1(a4)                                  ; 22B46  4a2c0001
    bne.w   loc_22B58                               ; 22B4A  6600000c
    jsr     ia_montaria_livre                       ; 22B4E  4eb90000c924  Procura montaria sem dono mais proxima que o jogador.
    bcc.w   loc_2347A                               ; 22B54  64000924
loc_22B58:
    move.b  #$1, $22(a6)                            ; 22B58  1d7c00010022  estado
    clr.b   $23(a6)                                 ; 22B5E  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 22B62  1d7c00010024  duracao_do_passo
    moveq   #$20, d0                                ; 22B68  7020
    move.w  d0, $42(a6)                             ; 22B6A  3d400042  acel_x
    move.w  d0, $48(a6)                             ; 22B6E  3d400048  acel_z

; --------------------------------------------------------------------------------
amazona_2_estado_01_perseguindo:
    bsr.w   amazona_2_estado_25_pulo_contra_montado ; 22B72  61000522
    tst.w   d3                                      ; 22B76  4a43
    bpl.w   loc_230B8                               ; 22B78  6a00053e
    tst.b   $1(a4)                                  ; 22B7C  4a2c0001
    bne.b   loc_22BE8                               ; 22B80  6666
    jsr     ia_montaria_livre                       ; 22B82  4eb90000c924  Procura montaria sem dono mais proxima que o jogador.
    bcc.w   loc_22AE4                               ; 22B88  6400ff5a
    movea.l a3, a5                                  ; 22B8C  2a4b
    moveq   #$0, d7                                 ; 22B8E  7e00
    move.w  $2c(a5), d0                             ; 22B90  302d002c
    addq.w  #$4, d0                                 ; 22B94  5840
    sub.w   $2c(a6), d0                             ; 22B96  906e002c  x_base
    bcs.w   loc_22CB6                               ; 22B9A  6500011a
    cmpi.w  #$8, d0                                 ; 22B9E  0c400008
    bcc.w   loc_22CB6                               ; 22BA2  64000112
    move.w  $30(a5), d0                             ; 22BA6  302d0030
    addq.w  #$2, d0                                 ; 22BAA  5440
    sub.w   $30(a6), d0                             ; 22BAC  906e0030  z_base
    bcs.w   loc_22CB6                               ; 22BB0  65000104
    cmpi.w  #$4, d0                                 ; 22BB4  0c400004
    bcc.w   loc_22CB6                               ; 22BB8  640000fc
    bset.b  #$2, $0(a5)                             ; 22BBC  08ed00020000
    move.b  $70(a6), $f0(a5)                        ; 22BC2  1b6e007000f0  energia
    move.b  $3f(a6), $bf(a5)                        ; 22BC8  1b6e003f00bf  variante
    move.b  $b(a6), $8b(a5)                         ; 22BCE  1b6e000b008b  paleta
    clr.b   $7b(a6)                                 ; 22BD4  422e007b  vulnerabilidade
    clr.w   $0(a6)                                  ; 22BD8  426e0000  flags
    jsr     libera_paleta                           ; 22BDC  4eb90000400e  Libera a linha de paleta do objeto.
    jmp     oculta_sprite                           ; 22BE2  4ef900004400
loc_22BE8:
    cmpi.b  #$1, $24(a6)                            ; 22BE8  0c2e00010024  duracao_do_passo
    bne.w   loc_2347A                               ; 22BEE  6600088a
    move.b  $8(a6), d0                              ; 22BF2  102e0008  numero_do_slot
    lea.l   $c000.w, a5                             ; 22BF6  4bf8c000  objetos
    move.w  #$ffd0, d7                              ; 22BFA  3e3cffd0
    cmp.b   $ed5c.w, d0                             ; 22BFE  b038ed5c  vaga_p1_esquerda
    beq.w   loc_22CB6                               ; 22C02  670000b2
    move.w  #$30, d7                                ; 22C06  3e3c0030
    cmp.b   $ed5d.w, d0                             ; 22C0A  b038ed5d  vaga_p1_direita
    beq.w   loc_22CB6                               ; 22C0E  670000a6
    lea.l   $c200.w, a5                             ; 22C12  4bf8c200  objeto_jogador2
    move.w  #$ffd0, d7                              ; 22C16  3e3cffd0
    cmp.b   $ed5e.w, d0                             ; 22C1A  b038ed5e  vaga_p2_esquerda
    beq.w   loc_22CB6                               ; 22C1E  67000096
    move.w  #$30, d7                                ; 22C22  3e3c0030
    cmp.b   $ed5f.w, d0                             ; 22C26  b038ed5f  vaga_p2_direita
    beq.w   loc_22CB6                               ; 22C2A  6700008a
    moveq   #$0, d7                                 ; 22C2E  7e00
    move.w  #$2, d0                                 ; 22C30  303c0002
    move.w  #$6, d3                                 ; 22C34  363c0006
    lea.l   $ed5c.w, a0                             ; 22C38  41f8ed5c  vaga_p1_esquerda
    lea.l   $c200.w, a3                             ; 22C3C  47f8c200  objeto_jogador2
    lea.l   $c000.w, a5                             ; 22C40  4bf8c000  objetos
    cmpi.b  #$2, $1(a4)                             ; 22C44  0c2c00020001
    beq.b   loc_22C60                               ; 22C4A  6714
    move.w  #$6, d0                                 ; 22C4C  303c0006
    move.w  #$2, d3                                 ; 22C50  363c0002
    lea.l   $ed5e.w, a0                             ; 22C54  41f8ed5e  vaga_p2_esquerda
    lea.l   $c000.w, a3                             ; 22C58  47f8c000  objetos
    lea.l   $c200.w, a5                             ; 22C5C  4bf8c200  objeto_jogador2
loc_22C60:
    tst.w   (a4, d0.w)                              ; 22C60  4a740000
    bmi.b   loc_22C6E                               ; 22C64  6b08
    tst.b   (a0)+                                   ; 22C66  4a18
    beq.b   loc_22CB6                               ; 22C68  674c
    tst.b   (a0)+                                   ; 22C6A  4a18
    beq.b   loc_22CB6                               ; 22C6C  6748
loc_22C6E:
    movea.l a3, a5                                  ; 22C6E  2a4b
    move.w  $2c(a5), d1                             ; 22C70  322d002c
    sub.w   $2c(a6), d1                             ; 22C74  926e002c  x_base
    move.w  $30(a5), d2                             ; 22C78  342d0030
    sub.w   $30(a6), d2                             ; 22C7C  946e0030  z_base
    move.l  (a4, d3.w), d0                          ; 22C80  20343000
    lea.l   $23522(pc), a1                          ; 22C84  43fa089c
    moveq   #$0, d3                                 ; 22C88  7600
    move.b  $3d(a6), d3                             ; 22C8A  162e003d  temperamento
    add.w   d3, d3                                  ; 22C8E  d643
    add.b   $8(a6), d3                              ; 22C90  d62e0008  numero_do_slot
    andi.w  #$e, d3                                 ; 22C94  0243000e
    move.w  (a1, d3.w), d3                          ; 22C98  36313000
    sub.l   d0, d3                                  ; 22C9C  9680
    bcs.b   loc_22D14                               ; 22C9E  6574
    neg.w   d1                                      ; 22CA0  4441
    neg.w   d2                                      ; 22CA2  4442
    cmpi.w  #$200, d3                               ; 22CA4  0c430200
    bcc.b   loc_22D14                               ; 22CA8  646a
    clr.w   $44(a6)                                 ; 22CAA  426e0044  alvo_vel_x
    clr.w   $4a(a6)                                 ; 22CAE  426e004a  alvo_vel_z
    bra.w   loc_22DCE                               ; 22CB2  6000011a
loc_22CB6:
    move.w  $2c(a5), d1                             ; 22CB6  322d002c
    add.w   d7, d1                                  ; 22CBA  d247
    sub.w   $2c(a6), d1                             ; 22CBC  926e002c  x_base
    move.w  $30(a5), d2                             ; 22CC0  342d0030
    tst.w   d7                                      ; 22CC4  4a47
    bne.b   loc_22CCE                               ; 22CC6  6606
    bset.b  #$7, $d(a6)                             ; 22CC8  08ee0007000d
loc_22CCE:
    sub.w   $30(a6), d2                             ; 22CCE  946e0030  z_base
    move.w  d2, d3                                  ; 22CD2  3602
    bpl.b   loc_22CD8                               ; 22CD4  6a02
    neg.w   d3                                      ; 22CD6  4443
loc_22CD8:
    cmpi.w  #$3, d3                                 ; 22CD8  0c430003
    bcc.b   loc_22D14                               ; 22CDC  6436
    tst.w   d7                                      ; 22CDE  4a47
    beq.b   loc_22D14                               ; 22CE0  6732
    bpl.b   loc_22CEA                               ; 22CE2  6a06
    move.w  d1, d3                                  ; 22CE4  3601
    bmi.b   loc_22D14                               ; 22CE6  6b2c
    bra.b   loc_22CF0                               ; 22CE8  6006
loc_22CEA:
    move.w  d1, d3                                  ; 22CEA  3601
    bpl.b   loc_22D14                               ; 22CEC  6a26
    neg.w   d3                                      ; 22CEE  4443
loc_22CF0:
    cmpi.w  #$50, d3                                ; 22CF0  0c430050
    bcs.b   loc_22D14                               ; 22CF4  651e
    tst.b   $64(a6)                                 ; 22CF6  4a2e0064  espera
    bne.b   loc_22D14                               ; 22CFA  6618
    move.w  $ed32.w, d4                             ; 22CFC  3838ed32  camera_x
    addi.w  #$a0, d4                                ; 22D00  064400a0
    sub.w   $2c(a6), d4                             ; 22D04  986e002c  x_base
    bpl.b   loc_22D0C                               ; 22D08  6a02
    neg.w   d4                                      ; 22D0A  4444
loc_22D0C:
    cmpi.w  #$80, d4                                ; 22D0C  0c440080
    bcs.w   loc_22EAA                               ; 22D10  65000198
loc_22D14:
    moveq   #$0, d6                                 ; 22D14  7c00
    tst.w   d7                                      ; 22D16  4a47
    bmi.b   loc_22D20                               ; 22D18  6b06
    bne.b   loc_22D2C                               ; 22D1A  6610
    tst.w   d1                                      ; 22D1C  4a41
    bpl.b   loc_22D2C                               ; 22D1E  6a0c
loc_22D20:
    bsr.b   sub_22D3E                               ; 22D20  611c
    tst.w   d0                                      ; 22D22  4a40
    bmi.w   loc_22E94                               ; 22D24  6b00016e
    bra.w   loc_22DCE                               ; 22D28  600000a4
loc_22D2C:
    neg.w   d1                                      ; 22D2C  4441
    bsr.b   sub_22D3E                               ; 22D2E  610e
    tst.w   d0                                      ; 22D30  4a40
    bmi.w   loc_22E94                               ; 22D32  6b000160
    neg.w   $44(a6)                                 ; 22D36  446e0044  alvo_vel_x
    bra.w   loc_22DCE                               ; 22D3A  60000092

; --------------------------------------------------------------------------------
sub_22D3E:
    tst.w   d1                                      ; 22D3E  4a41
    bpl.b   sub_22D88                               ; 22D40  6a46
    tst.b   $64(a6)                                 ; 22D42  4a2e0064  espera
    beq.b   loc_22D52                               ; 22D46  670a
    bsr.w   sub_22D88                               ; 22D48  6100003e
    neg.w   $44(a6)                                 ; 22D4C  446e0044  alvo_vel_x
    rts                                             ; 22D50  4e75
loc_22D52:
    neg.w   d1                                      ; 22D52  4441
    cmpi.w  #$10, d1                                ; 22D54  0c410010
    bcc.b   loc_22D68                               ; 22D58  640e
    tst.w   d7                                      ; 22D5A  4a47
    beq.b   loc_22D68                               ; 22D5C  670a
    tst.w   d2                                      ; 22D5E  4a42
    beq.b   sub_22D88                               ; 22D60  6726
    bset.b  #$1, d6                                 ; 22D62  08c60001
    bra.b   loc_22D8C                               ; 22D66  6024
loc_22D68:
    bset.b  #$1, d6                                 ; 22D68  08c60001
    move.w  d2, d3                                  ; 22D6C  3602
    bpl.b   loc_22D72                               ; 22D6E  6a02
    neg.w   d3                                      ; 22D70  4443
loc_22D72:
    tst.b   d7                                      ; 22D72  4a07
    beq.b   loc_22D8C                               ; 22D74  6716
    cmpi.w  #$10, d3                                ; 22D76  0c430010
    bcs.b   loc_22D84                               ; 22D7A  6508
    cmpi.w  #$80, d1                                ; 22D7C  0c410080
    bcc.b   loc_22DCA                               ; 22D80  6448
    bra.b   loc_22D9C                               ; 22D82  6018
loc_22D84:
    neg.w   d2                                      ; 22D84  4442
    bra.b   loc_22D90                               ; 22D86  6008

; --------------------------------------------------------------------------------
sub_22D88:
    bset.b  #$0, d6                                 ; 22D88  08c60000
loc_22D8C:
    tst.w   d2                                      ; 22D8C  4a42
    beq.b   loc_22D9C                               ; 22D8E  670c
loc_22D90:
    bpl.b   loc_22D98                               ; 22D90  6a06
    bset.b  #$2, d6                                 ; 22D92  08c60002
    bra.b   loc_22D9C                               ; 22D96  6004
loc_22D98:
    bset.b  #$3, d6                                 ; 22D98  08c60003
loc_22D9C:
    lea.l   $198a4.l, a0                            ; 22D9C  41f9000198a4
    andi.w  #$f, d6                                 ; 22DA2  0246000f
    add.w   d6, d6                                  ; 22DA6  dc46
    add.w   d6, d6                                  ; 22DA8  dc46
    adda.w  d6, a0                                  ; 22DAA  d0c6
    move.w  (a0)+, d0                               ; 22DAC  3018
    move.w  (a0)+, d6                               ; 22DAE  3c18
    btst.b  #$3, $0(a6)                             ; 22DB0  082e00030000  flags
    add.w   d0, d0                                  ; 22DB6  d040
    add.w   d0, d0                                  ; 22DB8  d040
    add.w   d6, d6                                  ; 22DBA  dc46
    add.w   d6, d6                                  ; 22DBC  dc46
    move.w  d0, $44(a6)                             ; 22DBE  3d400044  alvo_vel_x
    move.w  d6, $4a(a6)                             ; 22DC2  3d46004a  alvo_vel_z
    moveq   #$0, d0                                 ; 22DC6  7000
    rts                                             ; 22DC8  4e75
loc_22DCA:
    moveq   #$ff, d0                                ; 22DCA  70ff
    rts                                             ; 22DCC  4e75
loc_22DCE:
    move.b  $58(a6), d0                             ; 22DCE  102e0058  colisao
    andi.w  #$c0, d0                                ; 22DD2  024000c0
    beq.b   loc_22DF2                               ; 22DD6  671a
    move.w  $40(a6), d1                             ; 22DD8  322e0040  vel_x
    btst.b  #$6, d0                                 ; 22DDC  08000006
    bne.b   loc_22DE4                               ; 22DE0  6602
    neg.w   d1                                      ; 22DE2  4441
loc_22DE4:
    tst.w   d1                                      ; 22DE4  4a41
    bmi.b   loc_22DF2                               ; 22DE6  6b0a
    cmpi.w  #$41, $66(a6)                           ; 22DE8  0c6e00410066  altura_do_degrau
    bcs.w   loc_22FB8                               ; 22DEE  650001c8
loc_22DF2:
    moveq   #$0, d1                                 ; 22DF2  7200
    move.w  $2c(a5), d0                             ; 22DF4  302d002c
    sub.w   $2c(a6), d0                             ; 22DF8  906e002c  x_base
    beq.b   loc_22E20                               ; 22DFC  6722
    tst.w   d0                                      ; 22DFE  4a40
    bpl.b   loc_22E12                               ; 22E00  6a10
    bset.b  #$7, $c(a6)                             ; 22E02  08ee0007000c  direcao(b7)/costas(b4)
    tst.w   $44(a6)                                 ; 22E08  4a6e0044  alvo_vel_x
    bmi.b   loc_22E20                               ; 22E0C  6b12
    moveq   #$1, d1                                 ; 22E0E  7201
    bra.b   loc_22E20                               ; 22E10  600e
loc_22E12:
    bclr.b  #$7, $c(a6)                             ; 22E12  08ae0007000c  direcao(b7)/costas(b4)
    tst.w   $44(a6)                                 ; 22E18  4a6e0044  alvo_vel_x
    bpl.b   loc_22E20                               ; 22E1C  6a02
    moveq   #$1, d1                                 ; 22E1E  7201
loc_22E20:
    bset.b  #$4, $c(a6)                             ; 22E20  08ee0004000c  direcao(b7)/costas(b4)
    move.w  $30(a5), d0                             ; 22E26  302d0030
    addq.w  #$4, d0                                 ; 22E2A  5840
    sub.w   $30(a6), d0                             ; 22E2C  906e0030  z_base
    bpl.b   loc_22E38                               ; 22E30  6a06
    bclr.b  #$4, $c(a6)                             ; 22E32  08ae0004000c  direcao(b7)/costas(b4)
loc_22E38:
    btst.b  #$4, $c(a6)                             ; 22E38  082e0004000c  direcao(b7)/costas(b4)
    beq.b   loc_22E54                               ; 22E3E  6714
    lea.l   $2362e(pc), a0                          ; 22E40  41fa07ec  script_2362E
    tst.w   $4a(a6)                                 ; 22E44  4a6e004a  alvo_vel_z
    bmi.b   loc_22E4E                               ; 22E48  6b04
    tst.w   d1                                      ; 22E4A  4a41
    beq.b   loc_22E66                               ; 22E4C  6718
loc_22E4E:
    lea.l   $23682(pc), a0                          ; 22E4E  41fa0832  script_23682
    bra.b   loc_22E66                               ; 22E52  6012
loc_22E54:
    lea.l   $236d6(pc), a0                          ; 22E54  41fa0880  script_236D6
    tst.w   $4a(a6)                                 ; 22E58  4a6e004a  alvo_vel_z
    bpl.b   loc_22E62                               ; 22E5C  6a04
    tst.w   d1                                      ; 22E5E  4a41
    beq.b   loc_22E66                               ; 22E60  6704
loc_22E62:
    lea.l   $2372a(pc), a0                          ; 22E62  41fa08c6  script_2372A
loc_22E66:
    cmp.b   $25(a6), d1                             ; 22E66  b22e0025
    beq.b   loc_22E74                               ; 22E6A  6708
    neg.b   $23(a6)                                 ; 22E6C  442e0023  passo_do_script
    addq.b  #$5, $23(a6)                            ; 22E70  5a2e0023  passo_do_script
loc_22E74:
    move.b  d1, $25(a6)                             ; 22E74  1d410025
    move.l  a0, $28(a6)                             ; 22E78  2d480028  script
    tst.w   $44(a6)                                 ; 22E7C  4a6e0044  alvo_vel_x
    bne.w   loc_2347A                               ; 22E80  660005f8
    tst.w   $4a(a6)                                 ; 22E84  4a6e004a  alvo_vel_z
    bne.w   loc_2347A                               ; 22E88  660005f0
    addq.b  #$1, $24(a6)                            ; 22E8C  522e0024  duracao_do_passo
    bra.w   loc_2347A                               ; 22E90  600005e8
loc_22E94:
    clr.b   $3c(a6)                                 ; 22E94  422e003c
    move.w  #$20, d0                                ; 22E98  303c0020
    neg.w   d7                                      ; 22E9C  4447
    move.w  #$300, $44(a6)                          ; 22E9E  3d7c03000044  alvo_vel_x
    lea.l   $2377e(pc), a0                          ; 22EA4  41fa08d8  script_2377E
    bra.b   loc_22EBE                               ; 22EA8  6014
loc_22EAA:
    move.b  #$1, $3c(a6)                            ; 22EAA  1d7c0001003c
    move.w  #$ffa0, d0                              ; 22EB0  303cffa0
    move.w  #$400, $44(a6)                          ; 22EB4  3d7c04000044  alvo_vel_x
    lea.l   $237d2(pc), a0                          ; 22EBA  41fa0916  script_237D2
loc_22EBE:
    move.l  a0, $28(a6)                             ; 22EBE  2d480028  script
    bclr.b  #$7, $c(a6)                             ; 22EC2  08ae0007000c  direcao(b7)/costas(b4)
    move.w  #$80, $42(a6)                           ; 22EC8  3d7c00800042  acel_x
    tst.w   d7                                      ; 22ECE  4a47
    bmi.b   loc_22EDE                               ; 22ED0  6b0c
    bset.b  #$7, $c(a6)                             ; 22ED2  08ee0007000c  direcao(b7)/costas(b4)
    neg.w   $44(a6)                                 ; 22ED8  446e0044  alvo_vel_x
    neg.w   d0                                      ; 22EDC  4440
loc_22EDE:
    add.w   $2c(a5), d0                             ; 22EDE  d06d002c
    move.w  d0, $3a(a6)                             ; 22EE2  3d40003a
    move.b  #$2, $22(a6)                            ; 22EE6  1d7c00020022  estado
    moveq   #$0, d0                                 ; 22EEC  7000
    move.w  d0, $46(a6)                             ; 22EEE  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 22EF2  3d40004a  alvo_vel_z
    move.b  d0, $23(a6)                             ; 22EF6  1d400023  passo_do_script
    move.b  #$1, $24(a6)                            ; 22EFA  1d7c00010024  duracao_do_passo

; --------------------------------------------------------------------------------
amazona_2_estado_02_investida:
    move.w  $3a(a6), d0                             ; 22F00  302e003a
    sub.w   $2c(a6), d0                             ; 22F04  906e002c  x_base
    tst.w   $44(a6)                                 ; 22F08  4a6e0044  alvo_vel_x
    bmi.b   loc_22F14                               ; 22F0C  6b06
    tst.w   d0                                      ; 22F0E  4a40
    bpl.b   loc_22F18                               ; 22F10  6a06
    bra.b   loc_22F38                               ; 22F12  6024
loc_22F14:
    tst.w   d0                                      ; 22F14  4a40
    bpl.b   loc_22F38                               ; 22F16  6a20
loc_22F18:
    move.b  $58(a6), d0                             ; 22F18  102e0058  colisao
    andi.w  #$c0, d0                                ; 22F1C  024000c0
    beq.w   loc_2347A                               ; 22F20  67000558
    cmpi.w  #$41, $66(a6)                           ; 22F24  0c6e00410066  altura_do_degrau
    bcs.w   loc_22FB8                               ; 22F2A  6500008c
    move.b  #$1e, $64(a6)                           ; 22F2E  1d7c001e0064  espera
    bra.w   loc_22B58                               ; 22F34  6000fc22
loc_22F38:
    tst.b   $3c(a6)                                 ; 22F38  4a2e003c
    bne.b   loc_22F42                               ; 22F3C  6604
    bra.w   loc_22B58                               ; 22F3E  6000fc18
loc_22F42:
    move.b  #$3, $22(a6)                            ; 22F42  1d7c00030022  estado
    move.w  #$fd00, $4c(a6)                         ; 22F48  3d7cfd00004c  vel_y
    clr.b   $23(a6)                                 ; 22F4E  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 22F52  1d7c00010024  duracao_do_passo
    lea.l   $2391a(pc), a0                          ; 22F58  41fa09c0  script_2391A
    move.l  a0, $28(a6)                             ; 22F5C  2d480028  script
    bclr.b  #$4, $58(a6)                            ; 22F60  08ae00040058  colisao
    clr.b   $25(a6)                                 ; 22F66  422e0025

; --------------------------------------------------------------------------------
amazona_2_estado_03_salto_da_investida:
    btst.b  #$4, $58(a6)                            ; 22F6A  082e00040058  colisao
    bne.b   loc_22F9A                               ; 22F70  6628
    tst.b   $25(a6)                                 ; 22F72  4a2e0025
    bne.b   loc_22F92                               ; 22F76  661a
    move.b  $58(a6), d0                             ; 22F78  102e0058  colisao
    andi.w  #$c0, d0                                ; 22F7C  024000c0
    bne.b   loc_22F92                               ; 22F80  6610
    moveq   #$1, d5                                 ; 22F82  7a01
    move.l  a5, -(a7)                               ; 22F84  2f0d
    moveq   #$0, d0                                 ; 22F86  7000
    movea.l (a7)+, a5                               ; 22F88  2a5f
    tst.b   d0                                      ; 22F8A  4a00
    beq.w   loc_2347A                               ; 22F8C  670004ec
    bra.b   loc_22F9A                               ; 22F90  6008
loc_22F92:
    clr.w   $40(a6)                                 ; 22F92  426e0040  vel_x
    clr.w   $44(a6)                                 ; 22F96  426e0044  alvo_vel_x
loc_22F9A:
    move.b  #$80, d6                                ; 22F9A  1c3c0080
    moveq   #$0, d7                                 ; 22F9E  7e00
    tst.w   $44(a6)                                 ; 22FA0  4a6e0044  alvo_vel_x
    bmi.w   loc_22B58                               ; 22FA4  6b00fbb2
    move.b  #$40, d6                                ; 22FA8  1c3c0040
    bra.w   loc_22B58                               ; 22FAC  6000fbaa

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_22FB0:
    move.b  #$5, $22(a6)                            ; 22FB0  1d7c00050022  estado
    bra.b   loc_22FBE                               ; 22FB6  6006
loc_22FB8:
    move.b  #$4, $22(a6)                            ; 22FB8  1d7c00040022  estado
loc_22FBE:
    lea.l   $23932(pc), a0                          ; 22FBE  41fa0972  script_23932
    move.l  a0, $28(a6)                             ; 22FC2  2d480028  script
    move.b  #$7, $24(a6)                            ; 22FC6  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 22FCC  7000
    move.b  d0, $23(a6)                             ; 22FCE  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 22FD2  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 22FD6  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 22FDA  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 22FDE  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 22FE2  3d40004a  alvo_vel_z
    move.w  #$10, $42(a6)                           ; 22FE6  3d7c00100042  acel_x
    bclr.b  #$4, $58(a6)                            ; 22FEC  08ae00040058  colisao

; --------------------------------------------------------------------------------
amazona_2_estado_04_salto_de_degrau:
    cmpi.b  #$1, $23(a6)                            ; 22FF2  0c2e00010023  passo_do_script
    bcs.w   loc_2347A                               ; 22FF8  65000480
    bne.b   loc_23022                               ; 22FFC  6624
    cmpi.b  #$1, $24(a6)                            ; 22FFE  0c2e00010024  duracao_do_passo
    bne.w   loc_2347A                               ; 23004  66000474
    move.w  #$fa00, d0                              ; 23008  303cfa00
    cmpi.b  #$4, $22(a6)                            ; 2300C  0c2e00040022  estado
    beq.b   loc_23018                               ; 23012  6704
    move.w  #$f800, d0                              ; 23014  303cf800
loc_23018:
    move.w  d0, $4c(a6)                             ; 23018  3d40004c  vel_y
    bclr.b  #$4, $58(a6)                            ; 2301C  08ae00040058  colisao
loc_23022:
    btst.b  #$4, $58(a6)                            ; 23022  082e00040058  colisao
    bne.b   loc_23058                               ; 23028  662e
    move.b  #$ff, $24(a6)                           ; 2302A  1d7c00ff0024  duracao_do_passo
    move.b  #$2, $23(a6)                            ; 23030  1d7c00020023  passo_do_script
    tst.b   $4c(a6)                                 ; 23036  4a2e004c  vel_y
    bmi.b   loc_23042                               ; 2303A  6b06
    move.b  #$3, $23(a6)                            ; 2303C  1d7c00030023  passo_do_script
loc_23042:
    move.w  #$ff00, d1                              ; 23042  323cff00
    btst.b  #$7, $c(a6)                             ; 23046  082e0007000c  direcao(b7)/costas(b4)
    bne.b   loc_23050                               ; 2304C  6602
    neg.w   d1                                      ; 2304E  4441
loc_23050:
    move.w  d1, $44(a6)                             ; 23050  3d410044  alvo_vel_x
    bra.w   loc_2347A                               ; 23054  60000424
loc_23058:
    cmpi.b  #$4, $23(a6)                            ; 23058  0c2e00040023  passo_do_script
    beq.b   loc_23088                               ; 2305E  6728
    move.b  #$4, $22(a6)                            ; 23060  1d7c00040022  estado
    lea.l   $23932(pc), a0                          ; 23066  41fa08ca  script_23932
    move.l  a0, $28(a6)                             ; 2306A  2d480028  script
    move.b  #$4, $23(a6)                            ; 2306E  1d7c00040023  passo_do_script
    move.b  #$7, $24(a6)                            ; 23074  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 2307A  7000
    move.w  d0, $40(a6)                             ; 2307C  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 23080  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 23084  3d400044  alvo_vel_x
loc_23088:
    cmpi.b  #$1, $24(a6)                            ; 23088  0c2e00010024  duracao_do_passo
    beq.w   loc_22AE4                               ; 2308E  6700fa54
    bra.w   loc_2347A                               ; 23092  600003e6

; --------------------------------------------------------------------------------
amazona_2_estado_25_pulo_contra_montado:
    move.w  $ec2a.w, d0                             ; 23096  3038ec2a  contador_de_quadros
    andi.w  #$3, d0                                 ; 2309A  02400003
    move.b  $f(a6), d1                              ; 2309E  122e000f  fase_de_decisao
    andi.w  #$3, d1                                 ; 230A2  02410003
    cmp.b   d0, d1                                  ; 230A6  b200
    beq.b   loc_230AE                               ; 230A8  6704
    moveq   #$ff, d3                                ; 230AA  76ff
    rts                                             ; 230AC  4e75
loc_230AE:
    lea.l   $235ca(pc), a1                          ; 230AE  43fa051a  tabela_de_alcance_dos_golpes_amazona_2
    jmp     ia_escolhe_ataque                       ; 230B2  4ef90000a95a
loc_230B8:
    lea.l   $235e6(pc), a0                          ; 230B8  41fa052c  tabela_de_golpes_amazona_2
    add.w   d3, d3                                  ; 230BC  d643
    add.w   d3, d3                                  ; 230BE  d643
    movea.l (a0, d3.w), a0                          ; 230C0  20703000
    jmp     (a0)                                    ; 230C4  4ed0

; --------------------------------------------------------------------------------
amazona_2_golpe_0:
    cmpi.b  #$11, $22(a6)                           ; 230C6  0c2e00110022  estado
    beq.b   amazona_2_golpe_1                       ; 230CC  670c
    move.b  #$10, $22(a6)                           ; 230CE  1d7c00100022  estado
    lea.l   $23826(pc), a0                          ; 230D4  41fa0750  script_23826
    bra.b   loc_230F6                               ; 230D8  601c

; --------------------------------------------------------------------------------
amazona_2_golpe_1:
    move.b  #$15, $22(a6)                           ; 230DA  1d7c00150022  estado
    lea.l   $238b0(pc), a0                          ; 230E0  41fa07ce  script_238B0
    bra.b   loc_230F6                               ; 230E4  6010

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_230E6:
    move.b  #$18, $22(a6)                           ; 230E6  1d7c00180022  estado
    bchg.b  #$7, $c(a6)                             ; 230EC  086e0007000c  direcao(b7)/costas(b4)
    lea.l   $23912(pc), a0                          ; 230F2  41fa081e
loc_230F6:
    move.l  a0, $28(a6)                             ; 230F6  2d480028  script
    move.b  #$1, $24(a6)                            ; 230FA  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 23100  7000
    move.b  d0, $23(a6)                             ; 23102  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 23106  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 2310A  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 2310E  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 23112  3d400046  vel_z
    move.w  d0, $48(a6)                             ; 23116  3d400048  acel_z
    move.w  d0, $4a(a6)                             ; 2311A  3d40004a  alvo_vel_z
    move.b  #$98, $3e(a6)                           ; 2311E  1d7c0098003e  som_do_golpe

; --------------------------------------------------------------------------------
amazona_2_estado_16_ataque_1:
    tst.b   $23(a6)                                 ; 23124  4a2e0023  passo_do_script
    bne.w   loc_2347A                               ; 23128  66000350
    cmpi.b  #$2, $24(a6)                            ; 2312C  0c2e00020024  duracao_do_passo
    bcs.w   loc_2347A                               ; 23132  65000346
    beq.w   loc_22AE4                               ; 23136  6700f9ac
    bsr.w   amazona_2_estado_25_pulo_contra_montado ; 2313A  6100ff5a
    tst.w   d3                                      ; 2313E  4a43
    bpl.w   loc_230B8                               ; 23140  6a00ff76
    bra.w   loc_2347A                               ; 23144  60000334

; --------------------------------------------------------------------------------
amazona_2_reacao_00:
    cmpi.b  #$2, $7b(a6)                            ; 23148  0c2e0002007b  vulnerabilidade
    bcc.w   amazona_2_reacao_04                     ; 2314E  640000a0
    tst.b   $70(a6)                                 ; 23152  4a2e0070  energia
    beq.w   amazona_2_reacao_04                     ; 23156  67000098
    moveq   #$93, d0                                ; 2315A  7093
    tst.b   $7b(a6)                                 ; 2315C  4a2e007b  vulnerabilidade
    bne.b   amazona_2_reacao_01                     ; 23160  660c
    move.b  #$6, $22(a6)                            ; 23162  1d7c00060022  estado
    lea.l   $2397a(pc), a0                          ; 23168  41fa0810  script_2397A
    bra.b   loc_2319C                               ; 2316C  602e

; --------------------------------------------------------------------------------
amazona_2_reacao_01:
    moveq   #$93, d0                                ; 2316E  7093
    move.b  #$2, $79(a6)                            ; 23170  1d7c00020079  golpe_recebido
    move.b  #$7, $22(a6)                            ; 23176  1d7c00070022  estado
    lea.l   $2399e(pc), a0                          ; 2317C  41fa0820  script_2399E
    bra.b   loc_2319C                               ; 23180  601a

; --------------------------------------------------------------------------------
amazona_2_reacao_02:
    moveq   #$94, d0                                ; 23182  7094
    move.b  #$8, $22(a6)                            ; 23184  1d7c00080022  estado
    lea.l   $239ce(pc), a0                          ; 2318A  41fa0842  script_239CE
    bra.b   loc_2319C                               ; 2318E  600c

; --------------------------------------------------------------------------------
amazona_2_reacao_03:
    moveq   #$94, d0                                ; 23190  7094
    move.b  #$9, $22(a6)                            ; 23192  1d7c00090022  estado
    lea.l   $239ce(pc), a0                          ; 23198  41fa0834  script_239CE
loc_2319C:
    move.b  $79(a6), $7b(a6)                        ; 2319C  1d6e0079007b  golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                 ; 231A2  422e0079  golpe_recebido
    move.l  a0, $28(a6)                             ; 231A6  2d480028  script
    jsr     toca_som                                ; 231AA  4eb900003616  Poe o comando D0 na fila $EC40.
    clr.b   $23(a6)                                 ; 231B0  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 231B4  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 231BA  7000
    move.w  d0, $40(a6)                             ; 231BC  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 231C0  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 231C4  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 231C8  3d40004a  alvo_vel_z
    move.b  $7a(a6), d0                             ; 231CC  102e007a
    jmp     desconta_energia                        ; 231D0  4ef90000c726

; --------------------------------------------------------------------------------
amazona_2_estado_06_atingido_1:
    tst.b   $23(a6)                                 ; 231D6  4a2e0023  passo_do_script
    bne.w   loc_2347A                               ; 231DA  6600029e
    cmpi.b  #$2, $24(a6)                            ; 231DE  0c2e00020024  duracao_do_passo
    bne.w   loc_2347A                               ; 231E4  66000294
    clr.b   $7b(a6)                                 ; 231E8  422e007b  vulnerabilidade
    bra.w   loc_22AE4                               ; 231EC  6000f8f6

; --------------------------------------------------------------------------------
amazona_2_reacao_04:
    move.b  #$ff, $79(a6)                           ; 231F0  1d7c00ff0079  golpe_recebido
    move.b  #$a, $22(a6)                            ; 231F6  1d7c000a0022  estado
    lea.l   $239f2(pc), a0                          ; 231FC  41fa07f4  script_239F2
    bra.b   loc_23212                               ; 23200  6010

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_23202:
    move.b  #$ff, $79(a6)                           ; 23202  1d7c00ff0079  golpe_recebido
    move.b  #$b, $22(a6)                            ; 23208  1d7c000b0022  estado
    lea.l   $239f2(pc), a0                          ; 2320E  41fa07e2  script_239F2
loc_23212:
    move.b  $79(a6), $7b(a6)                        ; 23212  1d6e0079007b  golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                 ; 23218  422e0079  golpe_recebido
    move.l  a0, $28(a6)                             ; 2321C  2d480028  script
    clr.b   $23(a6)                                 ; 23220  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 23224  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 2322A  7000
    move.w  d0, $46(a6)                             ; 2322C  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 23230  3d40004a  alvo_vel_z
    move.w  #$fd00, d1                              ; 23234  323cfd00
    btst.b  #$7, $c(a6)                             ; 23238  082e0007000c  direcao(b7)/costas(b4)
    beq.b   loc_23242                               ; 2323E  6702
    neg.w   d1                                      ; 23240  4441
loc_23242:
    move.w  #$fc00, $4c(a6)                         ; 23242  3d7cfc00004c  vel_y
    move.w  d1, $40(a6)                             ; 23248  3d410040  vel_x
    move.w  d1, $44(a6)                             ; 2324C  3d410044  alvo_vel_x
    bclr.b  #$4, $58(a6)                            ; 23250  08ae00040058  colisao
    move.b  $7a(a6), d0                             ; 23256  102e007a
    jsr     desconta_energia                        ; 2325A  4eb90000c726  Desconta D0 da energia +$70.
    moveq   #$95, d0                                ; 23260  7095
    jsr     toca_som                                ; 23262  4eb900003616  Poe o comando D0 na fila $EC40.
    tst.b   $70(a6)                                 ; 23268  4a2e0070  energia
    bne.b   loc_23278                               ; 2326C  660a
    moveq   #$1, d1                                 ; 2326E  7201
    jsr     sub_195E2                               ; 23270  4eb9000195e2
    moveq   #$49, d0                                ; 23276  7049
loc_23278:
    jmp     toca_som                                ; 23278  4ef900003616

; --------------------------------------------------------------------------------
amazona_2_estado_10_derrubado_1:
    btst.b  #$4, $58(a6)                            ; 2327E  082e00040058  colisao
    bne.w   loc_23332                               ; 23284  660000ac
    bra.w   loc_2347A                               ; 23288  600001f0

; --------------------------------------------------------------------------------
amazona_2_reacao_06:
    move.b  #$ff, $7b(a6)                           ; 2328C  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 23292  422e0079  golpe_recebido
    move.b  #$c, $22(a6)                            ; 23296  1d7c000c0022  estado
    lea.l   $23a3a(pc), a0                          ; 2329C  41fa079c  script_23A3A
    move.l  a0, $28(a6)                             ; 232A0  2d480028  script
    clr.b   $23(a6)                                 ; 232A4  422e0023  passo_do_script
    move.b  #$d, $24(a6)                            ; 232A8  1d7c000d0024  duracao_do_passo
    moveq   #$0, d0                                 ; 232AE  7000
    move.w  d0, $40(a6)                             ; 232B0  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 232B4  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 232B8  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 232BC  3d40004a  alvo_vel_z
    rts                                             ; 232C0  4e75

; --------------------------------------------------------------------------------
amazona_2_estado_12_arremessado:
    cmpi.b  #$4, $23(a6)                            ; 232C2  0c2e00040023  passo_do_script
    beq.b   loc_23302                               ; 232C8  6738
    bcs.w   loc_2347A                               ; 232CA  650001ae
    btst.b  #$4, $58(a6)                            ; 232CE  082e00040058  colisao
    beq.w   loc_2347A                               ; 232D4  670001a4
    moveq   #$4, d0                                 ; 232D8  7004
    jsr     desconta_energia                        ; 232DA  4eb90000c726  Desconta D0 da energia +$70.
    bchg.b  #$7, $c(a6)                             ; 232E0  086e0007000c  direcao(b7)/costas(b4)
    tst.b   $70(a6)                                 ; 232E6  4a2e0070  energia
    bne.w   loc_23332                               ; 232EA  66000046
    moveq   #$1, d1                                 ; 232EE  7201
    jsr     sub_195E2                               ; 232F0  4eb9000195e2
    moveq   #$49, d0                                ; 232F6  7049
    jsr     toca_som                                ; 232F8  4eb900003616  Poe o comando D0 na fila $EC40.
    bra.w   loc_23332                               ; 232FE  60000032
loc_23302:
    move.w  #$ffd0, d0                              ; 23302  303cffd0
    move.w  #$fd00, d1                              ; 23306  323cfd00
    btst.b  #$7, $c(a6)                             ; 2330A  082e0007000c  direcao(b7)/costas(b4)
    beq.b   loc_23316                               ; 23310  6704
    neg.w   d0                                      ; 23312  4440
    neg.w   d1                                      ; 23314  4441
loc_23316:
    add.w   d0, $10(a6)                             ; 23316  d16e0010  x
    subi.w  #$30, $18(a6)                           ; 2331A  046e00300018  y
    move.w  #$fe00, $4c(a6)                         ; 23320  3d7cfe00004c  vel_y
    move.w  d1, $40(a6)                             ; 23326  3d410040  vel_x
    move.w  d1, $44(a6)                             ; 2332A  3d410044  alvo_vel_x
    bra.w   loc_2347A                               ; 2332E  6000014a
loc_23332:
    move.b  #$1, $eca5.w                            ; 23332  11fc0001eca5
    tst.b   $70(a6)                                 ; 23338  4a2e0070  energia
    beq.w   sub_23396                               ; 2333C  67000058
    move.b  #$ff, $7b(a6)                           ; 23340  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 23346  422e0079  golpe_recebido
    move.b  #$d, $22(a6)                            ; 2334A  1d7c000d0022  estado
    lea.l   $23a9a(pc), a0                          ; 23350  41fa0748  script_23A9A
    move.l  a0, $28(a6)                             ; 23354  2d480028  script
    clr.b   $23(a6)                                 ; 23358  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 2335C  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 23362  7000
    move.w  d0, $40(a6)                             ; 23364  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 23368  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 2336C  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 23370  3d40004a  alvo_vel_z
    moveq   #$97, d0                                ; 23374  7097
    jmp     toca_som                                ; 23376  4ef900003616

; --------------------------------------------------------------------------------
amazona_2_estado_13_levantando:
    tst.b   $23(a6)                                 ; 2337C  4a2e0023  passo_do_script
    bne.w   loc_2347A                               ; 23380  660000f8
    cmpi.b  #$2, $24(a6)                            ; 23384  0c2e00020024  duracao_do_passo
    bne.w   loc_2347A                               ; 2338A  660000ee
    clr.b   $7b(a6)                                 ; 2338E  422e007b  vulnerabilidade
    bra.w   loc_22AE4                               ; 23392  6000f750

; --------------------------------------------------------------------------------
sub_23396:
    move.b  #$ff, $7b(a6)                           ; 23396  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 2339C  422e0079  golpe_recebido
    move.b  #$e, $22(a6)                            ; 233A0  1d7c000e0022  estado
    lea.l   $23aca(pc), a0                          ; 233A6  41fa0722  script_23ACA
    move.l  a0, $28(a6)                             ; 233AA  2d480028  script
    clr.b   $23(a6)                                 ; 233AE  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 233B2  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 233B8  7000
    move.w  d0, $40(a6)                             ; 233BA  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 233BE  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 233C2  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 233C6  3d40004a  alvo_vel_z
    moveq   #$97, d0                                ; 233CA  7097
    jmp     toca_som                                ; 233CC  4ef900003616

; --------------------------------------------------------------------------------
amazona_2_estado_14_morrendo:
    tst.b   $23(a6)                                 ; 233D2  4a2e0023  passo_do_script
    beq.w   loc_2347A                               ; 233D6  670000a2
    bsr.b   sub_233DE                               ; 233DA  6102
    bra.b   amazona_2_estado_15_sumindo             ; 233DC  6046

; --------------------------------------------------------------------------------
sub_233DE:
    move.b  #$ff, $7b(a6)                           ; 233DE  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 233E4  422e0079  golpe_recebido
    move.b  #$f, $22(a6)                            ; 233E8  1d7c000f0022  estado
    lea.l   $23aee(pc), a0                          ; 233EE  41fa06fe  script_23AEE
    move.l  a0, $28(a6)                             ; 233F2  2d480028  script
    clr.b   $23(a6)                                 ; 233F6  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 233FA  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 23400  7000
    move.w  d0, $40(a6)                             ; 23402  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 23406  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 2340A  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 2340E  3d40004a  alvo_vel_z
    subq.w  #$1, $ed5a.w                            ; 23412  5378ed5a  inimigos_vivos
    move.b  $b(a6), $3f(a6)                         ; 23416  1d6e000b003f  paleta; variante
    move.b  #$1e, $26(a6)                           ; 2341C  1d7c001e0026  temporizador
    rts                                             ; 23422  4e75

; --------------------------------------------------------------------------------
amazona_2_estado_15_sumindo:
    btst.b  #$3, $0(a6)                             ; 23424  082e00030000  flags
    beq.b   loc_23466                               ; 2342A  673a
    tst.b   $26(a6)                                 ; 2342C  4a2e0026  temporizador
    beq.w   loc_2347A                               ; 23430  67000048
    subq.b  #$1, $26(a6)                            ; 23434  532e0026  temporizador
    bne.b   loc_23442                               ; 23438  6608
    move.b  #$66, $b(a6)                            ; 2343A  1d7c0066000b  paleta
    bra.b   loc_23456                               ; 23440  6014
loc_23442:
    move.b  $3f(a6), $b(a6)                         ; 23442  1d6e003f000b  variante; paleta
    btst.b  #$0, $26(a6)                            ; 23448  082e00000026  temporizador
    bne.b   loc_23456                               ; 2344E  6606
    move.b  #$0, $b(a6)                             ; 23450  1d7c0000000b  paleta
loc_23456:
    jsr     libera_paleta                           ; 23456  4eb90000400e  Libera a linha de paleta do objeto.
    jsr     aloca_paleta                            ; 2345C  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    bra.w   loc_2347A                               ; 23462  60000016
loc_23466:
    clr.b   $7b(a6)                                 ; 23466  422e007b  vulnerabilidade
    clr.w   $0(a6)                                  ; 2346A  426e0000  flags
    jsr     libera_paleta                           ; 2346E  4eb90000400e  Libera a linha de paleta do objeto.
    jmp     oculta_sprite                           ; 23474  4ef900004400
loc_2347A:
    jsr     acelera_x                               ; 2347A  4eb9000045c4  Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z                               ; 23480  4eb9000045d8  Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade                               ; 23486  4eb900004626  Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao                         ; 2348C  4eb90000458e  Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     colisao_cenario                         ; 23492  4eb90000c42c  Compara com o mapa de alturas.
    jsr     ia_distancias                           ; 23498  4eb90000ca6e  Distancia ao quadrado ate cada jogador e escolha do alvo.
    jsr     ia_montaria_livre                       ; 2349E  4eb90000c924  Procura montaria sem dono mais proxima que o jogador.
    jsr     script_com_caixa_salvando               ; 234A4  4eb90000bd54  Salva a posicao base e cai em $BD66.
    jsr     toca_som_do_golpe                       ; 234AA  4eb90000a938  Toca +$3E no segundo passo do script.
    cmpi.b  #$17, $22(a6)                           ; 234B0  0c2e00170022  estado
    beq.b   loc_234DA                               ; 234B6  6722
    jsr     sub_0ADB2                               ; 234B8  4eb90000adb2
    tst.b   d0                                      ; 234BE  4a00
    beq.b   loc_234E8                               ; 234C0  6726
    cmpi.b  #$10, $22(a6)                           ; 234C2  0c2e00100022  estado
    bne.b   loc_234DA                               ; 234C8  6610
    move.b  #$11, $22(a6)                           ; 234CA  1d7c00110022  estado
    lea.l   $23826(pc), a0                          ; 234D0  41fa0354  script_23826
    move.l  a0, $28(a6)                             ; 234D4  2d480028  script
    bra.b   loc_234E8                               ; 234D8  600e
loc_234DA:
    cmpi.b  #$3, $22(a6)                            ; 234DA  0c2e00030022  estado
    bne.b   loc_234E8                               ; 234E0  6606
    move.b  #$1, $25(a6)                            ; 234E2  1d7c00010025
loc_234E8:
    jmp     desenha_base_centro                     ; 234E8  4ef9000041fa

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_234EE:
    cmpi.b  #$e, $22(a6)                            ; 234EE  0c2e000e0022  estado
    bne.b   loc_23504                               ; 234F4  660e
    btst.b  #$0, $24(a6)                            ; 234F6  082e00000024  duracao_do_passo
    beq.b   loc_23504                               ; 234FC  6706
    jmp     oculta_sprite                           ; 234FE  4ef900004400
loc_23504:
    jmp     desenha_base_centro                     ; 23504  4ef9000041fa
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 2350A
    dc.w    $4E71,$4E71,$4E71,$4E71,$5100,$3100,$4100,$2100; 2351A
    dc.w    $0400,$3900,$2900,$4900                     ; 2352A

tabela_de_estados_amazona_2:            ; 23532
    dc.l    amazona_2_estado_00_parado                  ; [00] $22B10
    dc.l    amazona_2_estado_01_perseguindo             ; [01] $22B72
    dc.l    amazona_2_estado_02_investida               ; [02] $22F00
    dc.l    amazona_2_estado_03_salto_da_investida      ; [03] $22F6A
    dc.l    amazona_2_estado_04_salto_de_degrau         ; [04] $22FF2
    dc.l    amazona_2_estado_04_salto_de_degrau         ; [05] $22FF2
    dc.l    amazona_2_estado_06_atingido_1              ; [06] $231D6
    dc.l    amazona_2_estado_06_atingido_1              ; [07] $231D6
    dc.l    amazona_2_estado_06_atingido_1              ; [08] $231D6
    dc.l    amazona_2_estado_06_atingido_1              ; [09] $231D6
    dc.l    amazona_2_estado_10_derrubado_1             ; [10] $2327E
    dc.l    amazona_2_estado_10_derrubado_1             ; [11] $2327E
    dc.l    amazona_2_estado_12_arremessado             ; [12] $232C2
    dc.l    amazona_2_estado_13_levantando              ; [13] $2337C
    dc.l    amazona_2_estado_14_morrendo                ; [14] $233D2
    dc.l    amazona_2_estado_15_sumindo                 ; [15] $23424
    dc.l    amazona_2_estado_16_ataque_1                ; [16] $23124
    dc.l    amazona_2_estado_16_ataque_1                ; [17] $23124
    dc.l    amazona_2_estado_16_ataque_1                ; [18] $23124
    dc.l    amazona_2_estado_16_ataque_1                ; [19] $23124
    dc.l    amazona_2_estado_16_ataque_1                ; [20] $23124
    dc.l    amazona_2_estado_16_ataque_1                ; [21] $23124
    dc.l    amazona_2_estado_16_ataque_1                ; [22] $23124
    dc.l    amazona_2_estado_16_ataque_1                ; [23] $23124
    dc.l    amazona_2_estado_16_ataque_1                ; [24] $23124
    dc.l    amazona_2_estado_25_pulo_contra_montado     ; [25] $23096
    dc.l    amazona_2_estado_25_pulo_contra_montado     ; [26] $23096

tabela_de_reacoes_amazona_2:            ; 2359E
    dc.l    amazona_2_reacao_00                         ; [00] $23148
    dc.l    amazona_2_reacao_01                         ; [01] $2316E
    dc.l    amazona_2_reacao_02                         ; [02] $23182
    dc.l    amazona_2_reacao_03                         ; [03] $23190
    dc.l    amazona_2_reacao_04                         ; [04] $231F0
    dc.l    amazona_2_reacao_04                         ; [05] $231F0
    dc.l    amazona_2_reacao_06                         ; [06] $2328C
    dc.l    amazona_2_reacao_06                         ; [07] $2328C
    dc.l    amazona_2_reacao_06                         ; [08] $2328C
    dc.l    amazona_2_reacao_06                         ; [09] $2328C
    dc.l    amazona_2_reacao_06                         ; [10] $2328C
tabela_de_alcance_dos_golpes_amazona_2:            ; 235CA
    dc.l    script_23826                                ; [00] $23826
    dc.l    script_238B0                                ; [01] $238B0
    dc.l    script_238B0                                ; [02] $238B0
    dc.l    script_238B0                                ; [03] $238B0
    dc.l    script_238B0                                ; [04] $238B0
    dc.l    script_238B0                                ; [05] $238B0
    dc.l    script_238B0                                ; [06] $238B0
tabela_de_golpes_amazona_2:            ; 235E6
    dc.l    amazona_2_golpe_0                           ; [00] $230C6
    dc.l    amazona_2_golpe_1                           ; [01] $230DA
    dc.l    amazona_2_golpe_1                           ; [02] $230DA
    dc.l    amazona_2_golpe_1                           ; [03] $230DA
    dc.l    amazona_2_golpe_1                           ; [04] $230DA
    dc.l    amazona_2_golpe_1                           ; [05] $230DA
    dc.l    amazona_2_golpe_1                           ; [06] $230DA
    dc.w    $0000,$00FF,$0000,$0000                     ; 23602

script_2360A:                    ; 2360A  script de 12 bytes por passo, 2 passos
    dc.w    2
    ; dur   6  flags 1  dx    0  dy    0  quadro  764   caixa [-10, 10, -50, 0]
    ; dur  12  flags 1  dx    0  dy    0  quadro  763   caixa [-10, 10, -50, 0]
    dc.b    $06,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$02,$FC
    dc.b    $0C,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$02,$FB
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 23624

script_2362E:                    ; 2362E  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   4  flags 1  dx    8  dy    4  quadro  700   caixa [-18, 2, -54, -4]
    ; dur   4  flags 1  dx    7  dy    3  quadro  701   caixa [-17, 3, -53, -3]
    ; dur   4  flags 1  dx    8  dy    6  quadro  702   caixa [-18, 2, -56, -6]
    ; dur   4  flags 1  dx    7  dy    5  quadro  703   caixa [-17, 3, -55, -5]
    ; dur   4  flags 1  dx    8  dy    4  quadro  704   caixa [-18, 2, -54, -4]
    ; dur   4  flags 1  dx    8  dy    5  quadro  705   caixa [-18, 2, -55, -5]
    dc.b    $04,$01,$00,$08,$00,$04,$EE,$02,$CA,$FC,$02,$BC
    dc.b    $04,$01,$00,$07,$00,$03,$EF,$03,$CB,$FD,$02,$BD
    dc.b    $04,$01,$00,$08,$00,$06,$EE,$02,$C8,$FA,$02,$BE
    dc.b    $04,$01,$00,$07,$00,$05,$EF,$03,$C9,$FB,$02,$BF
    dc.b    $04,$01,$00,$08,$00,$04,$EE,$02,$CA,$FC,$02,$C0
    dc.b    $04,$01,$00,$08,$00,$05,$EE,$02,$C9,$FB,$02,$C1
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 23678

script_23682:                    ; 23682  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   4  flags 1  dx    8  dy    5  quadro  705   caixa [-18, 2, -55, -5]
    ; dur   4  flags 1  dx    8  dy    4  quadro  704   caixa [-18, 2, -54, -4]
    ; dur   4  flags 1  dx    7  dy    5  quadro  703   caixa [-17, 3, -55, -5]
    ; dur   4  flags 1  dx    8  dy    6  quadro  702   caixa [-18, 2, -56, -6]
    ; dur   4  flags 1  dx    7  dy    3  quadro  701   caixa [-17, 3, -53, -3]
    ; dur   4  flags 1  dx    8  dy    4  quadro  700   caixa [-18, 2, -54, -4]
    dc.b    $04,$01,$00,$08,$00,$05,$EE,$02,$C9,$FB,$02,$C1
    dc.b    $04,$01,$00,$08,$00,$04,$EE,$02,$CA,$FC,$02,$C0
    dc.b    $04,$01,$00,$07,$00,$05,$EF,$03,$C9,$FB,$02,$BF
    dc.b    $04,$01,$00,$08,$00,$06,$EE,$02,$C8,$FA,$02,$BE
    dc.b    $04,$01,$00,$07,$00,$03,$EF,$03,$CB,$FD,$02,$BD
    dc.b    $04,$01,$00,$08,$00,$04,$EE,$02,$CA,$FC,$02,$BC
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 236CC

script_236D6:                    ; 236D6  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   4  flags 1  dx   -5  dy    0  quadro  706   caixa [-5, 15, -50, 0]
    ; dur   4  flags 1  dx   -5  dy    4  quadro  707   caixa [-5, 15, -54, -4]
    ; dur   4  flags 1  dx   -3  dy    3  quadro  708   caixa [-7, 13, -53, -3]
    ; dur   4  flags 1  dx   -4  dy    2  quadro  709   caixa [-6, 14, -52, -2]
    ; dur   4  flags 1  dx   -5  dy    3  quadro  710   caixa [-5, 15, -53, -3]
    ; dur   4  flags 1  dx   -5  dy    5  quadro  711   caixa [-5, 15, -55, -5]
    dc.b    $04,$01,$FF,$FB,$00,$00,$FB,$0F,$CE,$00,$02,$C2
    dc.b    $04,$01,$FF,$FB,$00,$04,$FB,$0F,$CA,$FC,$02,$C3
    dc.b    $04,$01,$FF,$FD,$00,$03,$F9,$0D,$CB,$FD,$02,$C4
    dc.b    $04,$01,$FF,$FC,$00,$02,$FA,$0E,$CC,$FE,$02,$C5
    dc.b    $04,$01,$FF,$FB,$00,$03,$FB,$0F,$CB,$FD,$02,$C6
    dc.b    $04,$01,$FF,$FB,$00,$05,$FB,$0F,$C9,$FB,$02,$C7
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 23720

script_2372A:                    ; 2372A  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   4  flags 1  dx   -5  dy    5  quadro  711   caixa [-5, 15, -55, -5]
    ; dur   4  flags 1  dx   -5  dy    3  quadro  710   caixa [-5, 15, -53, -3]
    ; dur   4  flags 1  dx   -4  dy    2  quadro  709   caixa [-6, 14, -52, -2]
    ; dur   4  flags 1  dx   -3  dy    3  quadro  708   caixa [-7, 13, -53, -3]
    ; dur   4  flags 1  dx   -5  dy    4  quadro  707   caixa [-5, 15, -54, -4]
    ; dur   4  flags 1  dx   -5  dy    0  quadro  706   caixa [-5, 15, -50, 0]
    dc.b    $04,$01,$FF,$FB,$00,$05,$FB,$0F,$C9,$FB,$02,$C7
    dc.b    $04,$01,$FF,$FB,$00,$03,$FB,$0F,$CB,$FD,$02,$C6
    dc.b    $04,$01,$FF,$FC,$00,$02,$FA,$0E,$CC,$FE,$02,$C5
    dc.b    $04,$01,$FF,$FD,$00,$03,$F9,$0D,$CB,$FD,$02,$C4
    dc.b    $04,$01,$FF,$FB,$00,$04,$FB,$0F,$CA,$FC,$02,$C3
    dc.b    $04,$01,$FF,$FB,$00,$00,$FB,$0F,$CE,$00,$02,$C2
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 23774

script_2377E:                    ; 2377E  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   6  flags 1  dx    0  dy    0  quadro  712   caixa [-10, 10, -50, 0]
    ; dur   6  flags 1  dx    1  dy    0  quadro  713   caixa [-11, 9, -50, 0]
    ; dur   6  flags 1  dx    6  dy    0  quadro  714   caixa [-16, 4, -50, 0]
    ; dur   6  flags 1  dx    1  dy    0  quadro  715   caixa [-11, 9, -50, 0]
    ; dur   6  flags 1  dx    0  dy    0  quadro  716   caixa [-10, 10, -50, 0]
    ; dur   6  flags 1  dx    5  dy    0  quadro  717   caixa [-15, 5, -50, 0]
    dc.b    $06,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$02,$C8
    dc.b    $06,$01,$00,$01,$00,$00,$F5,$09,$CE,$00,$02,$C9
    dc.b    $06,$01,$00,$06,$00,$00,$F0,$04,$CE,$00,$02,$CA
    dc.b    $06,$01,$00,$01,$00,$00,$F5,$09,$CE,$00,$02,$CB
    dc.b    $06,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$02,$CC
    dc.b    $06,$01,$00,$05,$00,$00,$F1,$05,$CE,$00,$02,$CD
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 237C8

script_237D2:                    ; 237D2  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   4  flags 1  dx    0  dy    0  quadro  712   caixa [-10, 10, -50, 0]
    ; dur   4  flags 1  dx    1  dy    0  quadro  713   caixa [-11, 9, -50, 0]
    ; dur   4  flags 1  dx    6  dy    0  quadro  714   caixa [-16, 4, -50, 0]
    ; dur   4  flags 1  dx    1  dy    0  quadro  715   caixa [-11, 9, -50, 0]
    ; dur   4  flags 1  dx    0  dy    0  quadro  716   caixa [-10, 10, -50, 0]
    ; dur   4  flags 1  dx    5  dy    0  quadro  717   caixa [-15, 5, -50, 0]
    dc.b    $04,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$02,$C8
    dc.b    $04,$01,$00,$01,$00,$00,$F5,$09,$CE,$00,$02,$C9
    dc.b    $04,$01,$00,$06,$00,$00,$F0,$04,$CE,$00,$02,$CA
    dc.b    $04,$01,$00,$01,$00,$00,$F5,$09,$CE,$00,$02,$CB
    dc.b    $04,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$02,$CC
    dc.b    $04,$01,$00,$05,$00,$00,$F1,$05,$CE,$00,$02,$CD
    dc.w    $FFFF,$0104,$0005,$0032,$C4E0               ; 2381C

script_23826:                    ; 23826  script de 12 bytes por passo, 8 passos
    dc.w    8
    ; dur  10  flags 1  dx   -4  dy    1  quadro  723   caixa [-6, 14, -51, -1]
    ; dur   4  flags 1  dx   -8  dy    0  quadro  718   caixa [-2, 18, -50, 0]
    ; dur   6  flags 1  dx  -10  dy    0  quadro  719   caixa [0, 20, -50, 0]
    ; dur   4  flags 1  dx  -10  dy    0  quadro  720   caixa [0, 20, -50, 0]
    ; dur   4  flags 1  dx   16  dy    0  quadro  721   caixa [-26, -6, -50, 0]
    ; dur   1  flags 1  dx   -2  dy    1  quadro  722   caixa [-8, 12, -51, -1]
    ; dur   3  flags 1  dx   -2  dy    1  quadro  722   caixa [-8, 12, -51, -1]
    ; dur   4  flags 1  dx   -4  dy    1  quadro  723   caixa [-6, 14, -51, -1]
    dc.b    $0A,$01,$FF,$FC,$00,$01,$FA,$0E,$CD,$FF,$02,$D3
    dc.b    $04,$01,$FF,$F8,$00,$00,$FE,$12,$CE,$00,$02,$CE
    dc.b    $06,$01,$FF,$F6,$00,$00,$00,$14,$CE,$00,$02,$CF
    dc.b    $04,$01,$FF,$F6,$00,$00,$00,$14,$CE,$00,$02,$D0
    dc.b    $04,$01,$00,$10,$00,$00,$E6,$FA,$CE,$00,$02,$D1
    dc.b    $01,$01,$FF,$FE,$00,$01,$F8,$0C,$CD,$FF,$02,$D2
    dc.b    $03,$01,$FF,$FE,$00,$01,$F8,$0C,$CD,$FF,$02,$D2
    dc.b    $04,$01,$FF,$FC,$00,$01,$FA,$0E,$CD,$FF,$02,$D3
    dc.w    $8000,$0000,$8000,$0000,$8000,$0000,$8000,$0000; 23888
    dc.w    $82FD,$FDCF,$82FE,$1600,$82FE,$1600,$8000,$0000; 23898
    dc.w    $0504,$0002,$0032,$C4D8                     ; 238A8

script_238B0:                    ; 238B0  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur  10  flags 1  dx  -10  dy    0  quadro  727   caixa [0, 20, -50, 0]
    ; dur   8  flags 1  dx   -8  dy    0  quadro  724   caixa [-2, 18, -50, 0]
    ; dur   1  flags 1  dx    7  dy    0  quadro  725   caixa [-17, 3, -50, 0]
    ; dur   3  flags 1  dx    7  dy    0  quadro  725   caixa [-17, 3, -50, 0]
    ; dur   4  flags 1  dx   -2  dy    0  quadro  726   caixa [-8, 12, -50, 0]
    ; dur   4  flags 1  dx  -10  dy    0  quadro  727   caixa [0, 20, -50, 0]
    dc.b    $0A,$01,$FF,$F6,$00,$00,$00,$14,$CE,$00,$02,$D7
    dc.b    $08,$01,$FF,$F8,$00,$00,$FE,$12,$CE,$00,$02,$D4
    dc.b    $01,$01,$00,$07,$00,$00,$EF,$03,$CE,$00,$02,$D5
    dc.b    $03,$01,$00,$07,$00,$00,$EF,$03,$CE,$00,$02,$D5
    dc.b    $04,$01,$FF,$FE,$00,$00,$F8,$0C,$CE,$00,$02,$D6
    dc.b    $04,$01,$FF,$F6,$00,$00,$00,$14,$CE,$00,$02,$D7
    dc.w    $8000,$0000,$8000,$0000,$82FF,$0BE4,$82FF,$0BE4; 238FA
    dc.w    $8300,$1DC7,$8301,$00D1,$0504,$0000,$0020,$D0F0; 2390A

script_2391A:                    ; 2391A  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur   8  flags 1  dx    0  dy    0  quadro  755   caixa [-10, 10, -50, 0]
    dc.b    $08,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$02,$F3
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 23928

script_23932:                    ; 23932  script de 12 bytes por passo, 5 passos
    dc.w    5
    ; dur   8  flags 1  dx    0  dy    0  quadro  739   caixa [-10, 10, -50, 0]
    ; dur   4  flags 1  dx    0  dy    0  quadro  739   caixa [-10, 10, -50, 0]
    ; dur  60  flags 1  dx    4  dy    0  quadro  740   caixa [-14, 6, -50, 0]
    ; dur  60  flags 1  dx    4  dy    0  quadro  741   caixa [-14, 6, -50, 0]
    ; dur   8  flags 1  dx    6  dy    0  quadro  742   caixa [-16, 4, -50, 0]
    dc.b    $08,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$02,$E3
    dc.b    $04,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$02,$E3
    dc.b    $3C,$01,$00,$04,$00,$00,$F2,$06,$CE,$00,$02,$E4
    dc.b    $3C,$01,$00,$04,$00,$00,$F2,$06,$CE,$00,$02,$E5
    dc.b    $08,$01,$00,$06,$00,$00,$F0,$04,$CE,$00,$02,$E6
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 23970

script_2397A:                    ; 2397A  script de 12 bytes por passo, 2 passos
    dc.w    2
    ; dur  60  flags 1  dx    0  dy    0  quadro  753   caixa [-10, 10, -50, 0]
    ; dur  16  flags 1  dx   -2  dy    0  quadro  754   caixa [-8, 12, -50, 0]
    dc.b    $3C,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$02,$F1
    dc.b    $10,$01,$FF,$FE,$00,$00,$F8,$0C,$CE,$00,$02,$F2
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 23994

script_2399E:                    ; 2399E  script de 12 bytes por passo, 3 passos
    dc.w    3
    ; dur  60  flags 1  dx    4  dy    0  quadro  762   caixa [-14, 6, -40, 0]
    ; dur  16  flags 1  dx   -2  dy    0  quadro  754   caixa [-8, 12, -50, 0]
    ; dur   6  flags 1  dx    0  dy    0  quadro  753   caixa [-10, 10, -50, 0]
    dc.b    $3C,$01,$00,$04,$00,$00,$F2,$06,$D8,$00,$02,$FA
    dc.b    $10,$01,$FF,$FE,$00,$00,$F8,$0C,$CE,$00,$02,$F2
    dc.b    $06,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$02,$F1
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 239C4

script_239CE:                    ; 239CE  script de 12 bytes por passo, 2 passos
    dc.w    2
    ; dur  60  flags 1  dx    4  dy    0  quadro  762   caixa [-14, 6, -40, 0]
    ; dur  16  flags 1  dx    6  dy    0  quadro  761   caixa [-16, 4, -50, 0]
    dc.b    $3C,$01,$00,$04,$00,$00,$F2,$06,$D8,$00,$02,$FA
    dc.b    $10,$01,$00,$06,$00,$00,$F0,$04,$CE,$00,$02,$F9
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 239E8

script_239F2:                    ; 239F2  script de 12 bytes por passo, 5 passos
    dc.w    5
    ; dur  12  flags 1  dx    8  dy    8  quadro  758   caixa [-18, 2, -48, -8]
    ; dur   8  flags 1  dx   -2  dy    0  quadro  754   caixa [-8, 12, -50, 0]
    ; dur  16  flags 1  dx    0  dy    0  quadro  756   caixa [-10, 10, -40, 0]
    ; dur 255  flags 1  dx    8  dy    0  quadro  757   caixa [-18, 2, -40, 0]
    ; dur 255  flags 1  dx    8  dy    0  quadro  757   caixa [-18, 2, -40, 0]
    dc.b    $0C,$01,$00,$08,$00,$08,$EE,$02,$D0,$F8,$02,$F6
    dc.b    $08,$01,$FF,$FE,$00,$00,$F8,$0C,$CE,$00,$02,$F2
    dc.b    $10,$01,$00,$00,$00,$00,$F6,$0A,$D8,$00,$02,$F4
    dc.b    $FF,$01,$00,$08,$00,$00,$EE,$02,$D8,$00,$02,$F5
    dc.b    $FF,$01,$00,$08,$00,$00,$EE,$02,$D8,$00,$02,$F5
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 23A30

script_23A3A:                    ; 23A3A  script de 12 bytes por passo, 7 passos
    dc.w    7
    ; dur  12  flags 1  dx  -24  dy    0  quadro  761   caixa [24, 24, 0, 0]
    ; dur  12  flags 0  dx   -4  dy   -2  quadro  749   caixa [4, 4, 2, 2]
    ; dur  24  flags 0  dx    4  dy  -16  quadro  750   caixa [-4, -4, 16, 16]
    ; dur   8  flags 0  dx  -16  dy  -24  quadro  751   caixa [16, 16, 24, 24]
    ; dur   1  flags 0  dx  -48  dy  -48  quadro  752   caixa [48, 48, 48, 48]
    ; dur 255  flags 0  dx    0  dy    0  quadro  752   caixa [0, 0, 0, 0]
    ; dur 255  flags 0  dx    0  dy    0  quadro  752   caixa [0, 0, 0, 0]
    dc.b    $0C,$01,$FF,$E8,$00,$00,$18,$18,$00,$00,$02,$F9
    dc.b    $0C,$00,$FF,$FC,$FF,$FE,$04,$04,$02,$02,$02,$ED
    dc.b    $18,$00,$00,$04,$FF,$F0,$FC,$FC,$10,$10,$02,$EE
    dc.b    $08,$00,$FF,$F0,$FF,$E8,$10,$10,$18,$18,$02,$EF
    dc.b    $01,$00,$FF,$D0,$FF,$D0,$30,$30,$30,$30,$02,$F0
    dc.b    $FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$02,$F0
    dc.b    $FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$02,$F0
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 23A90

script_23A9A:                    ; 23A9A  script de 12 bytes por passo, 3 passos
    dc.w    3
    ; dur   8  flags 1  dx    0  dy    0  quadro  760   caixa [-10, 10, -40, 0]
    ; dur  60  flags 1  dx    8  dy    8  quadro  758   caixa [-18, 2, -48, -8]
    ; dur   8  flags 1  dx    0  dy    4  quadro  759   caixa [-10, 10, -44, -4]
    dc.b    $08,$01,$00,$00,$00,$00,$F6,$0A,$D8,$00,$02,$F8
    dc.b    $3C,$01,$00,$08,$00,$08,$EE,$02,$D0,$F8,$02,$F6
    dc.b    $08,$01,$00,$00,$00,$04,$F6,$0A,$D4,$FC,$02,$F7
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 23AC0

script_23ACA:                    ; 23ACA  script de 12 bytes por passo, 2 passos
    dc.w    2
    ; dur   1  flags 1  dx    8  dy    8  quadro  758   caixa [-18, 2, -48, -8]
    ; dur   1  flags 1  dx    8  dy    8  quadro  758   caixa [-18, 2, -48, -8]
    dc.b    $01,$01,$00,$08,$00,$08,$EE,$02,$D0,$F8,$02,$F6
    dc.b    $01,$01,$00,$08,$00,$08,$EE,$02,$D0,$F8,$02,$F6
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 23AE4

script_23AEE:                    ; 23AEE  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur  60  flags 1  dx    8  dy    8  quadro  758   caixa [-18, 2, -48, -8]
    dc.b    $3C,$01,$00,$08,$00,$08,$EE,$02,$D0,$F8,$02,$F6
    dc.w    $FFFF,$4E71,$4E71                           ; 23AFC
