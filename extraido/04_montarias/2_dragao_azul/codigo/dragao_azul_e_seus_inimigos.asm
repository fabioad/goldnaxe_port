; ====================================================================================================
; Golden Axe (Sega System 16B) - Dragao azul (sopro): livre e com cada inimigo montado
; ROM do 68000: $2E3C4 a $31787
; A6 = objeto em execucao; campos e variaveis identificados aparecem nos comentarios.
; ====================================================================================================

; --------------------------------------------------------------------------------
sub_2E3C4:
    bsr.w   sub_2E3F4                               ; 2E3C4  6100002e
    move.b  #$ff, $5c(a6)                           ; 2E3C8  1d7c00ff005c
    move.b  #$c, $22(a6)                            ; 2E3CE  1d7c000c0022  estado
    move.w  #$708, d0                               ; 2E3D4  303c0708
    sub.w   $74(a6), d0                             ; 2E3D8  906e0074  parametro_de_aparicao
    move.w  d0, $26(a6)                             ; 2E3DC  3d400026  temporizador
    clr.w   $74(a6)                                 ; 2E3E0  426e0074  parametro_de_aparicao
    bset.b  #$2, $80(a6)                            ; 2E3E4  08ee00020080  objeto_acoplado
    lea.l   $2f5e4(pc), a0                          ; 2E3EA  41fa11f8  script_2F5E4
    move.l  a0, $28(a6)                             ; 2E3EE  2d480028  script
    rts                                             ; 2E3F2  4e75

; --------------------------------------------------------------------------------
sub_2E3F4:
    moveq   #$1b, d0                                ; 2E3F4  701b
    move.b  #$8, $f0(a6)                            ; 2E3F6  1d7c000800f0  acoplado.energia
    bsr.b   sub_2E44E                               ; 2E3FC  6150
    move.b  #$0, $bf(a6)                            ; 2E3FE  1d7c000000bf  acoplado.variante
    rts                                             ; 2E404  4e75

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_2E406:
    moveq   #$18, d0                                ; 2E406  7018
    move.b  #$10, $f0(a6)                           ; 2E408  1d7c001000f0  acoplado.energia
    bsr.b   sub_2E44E                               ; 2E40E  613e
    move.b  #$1, $bf(a6)                            ; 2E410  1d7c000100bf  acoplado.variante
    rts                                             ; 2E416  4e75

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_2E418:
    moveq   #$1d, d0                                ; 2E418  701d
    move.b  #$10, $f0(a6)                           ; 2E41A  1d7c001000f0  acoplado.energia
    bsr.b   sub_2E44E                               ; 2E420  612c
    move.b  #$2, $bf(a6)                            ; 2E422  1d7c000200bf  acoplado.variante
    rts                                             ; 2E428  4e75

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_2E42A:
    moveq   #$1a, d0                                ; 2E42A  701a
    move.b  #$10, $f0(a6)                           ; 2E42C  1d7c001000f0  acoplado.energia
    bsr.b   sub_2E44E                               ; 2E432  611a
    move.b  #$3, $bf(a6)                            ; 2E434  1d7c000300bf  acoplado.variante
    rts                                             ; 2E43A  4e75

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_2E43C:
    moveq   #$0, d0                                 ; 2E43C  7000
    move.b  #$18, $f0(a6)                           ; 2E43E  1d7c001800f0  acoplado.energia
    bsr.b   sub_2E44E                               ; 2E444  6108
    move.b  #$4, $bf(a6)                            ; 2E446  1d7c000400bf  acoplado.variante
    rts                                             ; 2E44C  4e75

; --------------------------------------------------------------------------------
sub_2E44E:
    move.w  d0, -(a7)                               ; 2E44E  3f00
    lea.l   $2e516(pc), a0                          ; 2E450  41fa00c4  dragao_azul_a
    move.l  a0, $2(a6)                              ; 2E454  2d480002  manipulador
    lea.l   $2f11e(pc), a0                          ; 2E458  41fa0cc4  script_2F11E
    move.l  a0, $28(a6)                             ; 2E45C  2d480028  script
    move.w  #$f40c, $52(a6)                         ; 2E460  3d7cf40c0052
    move.b  #$43, $b(a6)                            ; 2E466  1d7c0043000b  paleta
    move.b  #$1, $24(a6)                            ; 2E46C  1d7c00010024  duracao_do_passo
    move.b  #$20, $70(a6)                           ; 2E472  1d7c00200070  energia
    move.b  #$10, $73(a6)                           ; 2E478  1d7c00100073  golpes_que_da
    move.b  #$30, $72(a6)                           ; 2E47E  1d7c00300072  golpes_que_recebe
    jsr     aloca_paleta                            ; 2E484  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    jsr     sub_0C174                               ; 2E48A  4eb90000c174
    move.w  (a7)+, d0                               ; 2E490  301f
    jmp     monta_cavaleiro                         ; 2E492  4ef90000af12

; --------------------------------------------------------------------------------
sub_2E498:
    move.l  a6, -(a7)                               ; 2E498  2f0e
    jsr     sub_0C18E                               ; 2E49A  4eb90000c18e
    bcc.b   loc_2E512                               ; 2E4A0  6470
    movea.l (a7), a5                                ; 2E4A2  2a57
    lea.l   $2e516(pc), a0                          ; 2E4A4  41fa0070  dragao_azul_a
    move.l  a0, $2(a6)                              ; 2E4A8  2d480002  manipulador
    lea.l   $2f11e(pc), a0                          ; 2E4AC  41fa0c70  script_2F11E
    move.l  a0, $28(a6)                             ; 2E4B0  2d480028  script
    move.w  #$f40c, $52(a6)                         ; 2E4B4  3d7cf40c0052
    move.b  #$43, $b(a6)                            ; 2E4BA  1d7c0043000b  paleta
    move.b  #$1, $24(a6)                            ; 2E4C0  1d7c00010024  duracao_do_passo
    move.b  #$20, $70(a6)                           ; 2E4C6  1d7c00200070  energia
    move.b  #$10, $73(a6)                           ; 2E4CC  1d7c00100073  golpes_que_da
    move.b  #$30, $72(a6)                           ; 2E4D2  1d7c00300072  golpes_que_recebe
    move.w  $10(a5), $2c(a6)                        ; 2E4D8  3d6d0010002c  x_base
    move.w  $14(a5), $30(a6)                        ; 2E4DE  3d6d00140030  z_base
    move.w  $18(a5), $34(a6)                        ; 2E4E4  3d6d00180034  y_base
    move.b  $c(a5), $c(a6)                          ; 2E4EA  1d6d000c000c  direcao(b7)/costas(b4)
    move.b  $65(a5), $65(a6)                        ; 2E4F0  1d6d00650065
    addq.b  #$1, $65(a6)                            ; 2E4F6  522e0065
    move.w  #$690, $26(a6)                          ; 2E4FA  3d7c06900026  temporizador
    bsr.w   sub_2ED96                               ; 2E500  61000894
    jsr     aloca_paleta                            ; 2E504  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    moveq   #$18, d0                                ; 2E50A  7018
    jsr     monta_cavaleiro                         ; 2E50C  4eb90000af12  Mostra o cavaleiro sobre a montaria.
loc_2E512:
    movea.l (a7)+, a6                               ; 2E512  2c5f
    rts                                             ; 2E514  4e75

; --------------------------------------------------------------------------------
; Manipulador de objeto.
dragao_azul_a:
    tst.b   $ec9f.w                                 ; 2E516  4a38ec9f  magia_em_curso
    beq.b   loc_2E522                               ; 2E51A  6706
    jmp     sub_0A8A0                               ; 2E51C  4ef90000a8a0
loc_2E522:
    tst.b   $64(a6)                                 ; 2E522  4a2e0064  espera
    beq.b   loc_2E544                               ; 2E526  671c
    subq.b  #$1, $64(a6)                            ; 2E528  532e0064  espera
    move.b  $58(a6), d0                             ; 2E52C  102e0058  colisao
    andi.b  #$c0, d0                                ; 2E530  020000c0
    bne.b   loc_2E544                               ; 2E534  660e
    cmpi.b  #$8, $64(a6)                            ; 2E536  0c2e00080064  espera
    bcs.b   loc_2E544                               ; 2E53C  6506
    move.b  #$7, $64(a6)                            ; 2E53E  1d7c00070064  espera
loc_2E544:
    bclr.b  #$2, $0(a6)                             ; 2E544  08ae00020000  flags
    beq.b   loc_2E560                               ; 2E54A  6714
    jmp     sub_0CBD8                               ; 2E54C  4ef90000cbd8

; --------------------------------------------------------------------------------
sub_2E552:
    bsr.w   sub_2ED30                               ; 2E552  610007dc
    move.b  $8b(a6), d0                             ; 2E556  102e008b  acoplado.paleta
    jsr     monta_cavaleiro                         ; 2E55A  4eb90000af12  Mostra o cavaleiro sobre a montaria.
loc_2E560:
    jsr     restaura_posicao                        ; 2E560  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    jsr     ia_sorteia_temperamento                 ; 2E566  4eb900018c76  A cada 128 quadros troca +$3D.
    addq.w  #$1, $26(a6)                            ; 2E56C  526e0026  temporizador
    bclr.b  #$7, $d(a6)                             ; 2E570  08ae0007000d
    tst.b   $79(a6)                                 ; 2E576  4a2e0079  golpe_recebido
    beq.b   loc_2E5A2                               ; 2E57A  6726
    tst.b   $7b(a6)                                 ; 2E57C  4a2e007b  vulnerabilidade
    bpl.b   loc_2E58C                               ; 2E580  6a0a
    clr.b   $79(a6)                                 ; 2E582  422e0079  golpe_recebido
    clr.b   $7a(a6)                                 ; 2E586  422e007a
    bra.b   loc_2E5A2                               ; 2E58A  6016
loc_2E58C:
    lea.l   $2f0c2(pc), a0                          ; 2E58C  41fa0b34  tabela_de_reacoes_azul_a
    moveq   #$0, d0                                 ; 2E590  7000
    move.b  $79(a6), d0                             ; 2E592  102e0079  golpe_recebido
    subq.w  #$1, d0                                 ; 2E596  5340
    add.w   d0, d0                                  ; 2E598  d040
    add.w   d0, d0                                  ; 2E59A  d040
    movea.l (a0, d0.w), a0                          ; 2E59C  20700000
    jsr     (a0)                                    ; 2E5A0  4e90
loc_2E5A2:
    btst.b  #$3, $0(a6)                             ; 2E5A2  082e00030000  flags
    bne.b   loc_2E5E6                               ; 2E5A8  663c
    cmpi.b  #$c, $22(a6)                            ; 2E5AA  0c2e000c0022  estado
    bne.b   loc_2E5B6                               ; 2E5B0  6604
    addq.w  #$8, $26(a6)                            ; 2E5B2  506e0026  temporizador
loc_2E5B6:
    cmpi.b  #$d, $22(a6)                            ; 2E5B6  0c2e000d0022  estado
    beq.b   loc_2E5E2                               ; 2E5BC  6724
    cmpi.b  #$e, $22(a6)                            ; 2E5BE  0c2e000e0022  estado
    beq.b   loc_2E5E6                               ; 2E5C4  6720
    cmpi.w  #$1500, $54(a6)                         ; 2E5C6  0c6e15000054  altura_do_chao
    bcs.b   loc_2E5E6                               ; 2E5CC  6518
    cmpi.w  #$1400, $18(a6)                         ; 2E5CE  0c6e14000018  y
    bcs.b   loc_2E5E6                               ; 2E5D4  6510
    subq.w  #$1, $ed5a.w                            ; 2E5D6  5378ed5a  inimigos_vivos
    moveq   #$2, d1                                 ; 2E5DA  7202
    jsr     ia_perde_registro                       ; 2E5DC  4eb9000195b2  Libera o registro e conta a derrota.
loc_2E5E2:
    bsr.w   sub_2EF7A                               ; 2E5E2  61000996
loc_2E5E6:
    moveq   #$0, d6                                 ; 2E5E6  7c00
    moveq   #$0, d7                                 ; 2E5E8  7e00
    movea.w $38(a6), a4                             ; 2E5EA  386e0038  registro_de_ia
    lea.l   $2f05a(pc), a0                          ; 2E5EE  41fa0a6a  tabela_de_estados_azul_a
    moveq   #$0, d0                                 ; 2E5F2  7000
    move.b  $22(a6), d0                             ; 2E5F4  102e0022  estado
    add.w   d0, d0                                  ; 2E5F8  d040
    add.w   d0, d0                                  ; 2E5FA  d040
    movea.l (a0, d0.w), a0                          ; 2E5FC  20700000
    jmp     (a0)                                    ; 2E600  4ed0
loc_2E602:
    move.b  #$0, $22(a6)                            ; 2E602  1d7c00000022  estado
    lea.l   $2f11e(pc), a0                          ; 2E608  41fa0b14  script_2F11E
    move.l  a0, $28(a6)                             ; 2E60C  2d480028  script
    clr.b   $23(a6)                                 ; 2E610  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 2E614  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 2E61A  7000
    move.w  d0, $40(a6)                             ; 2E61C  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 2E620  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 2E624  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 2E628  3d40004a  alvo_vel_z

; --------------------------------------------------------------------------------
azul_a_estado_00:
    tst.w   $74(a6)                                 ; 2E62C  4a6e0074  parametro_de_aparicao
    beq.b   loc_2E658                               ; 2E630  6726
    cmpi.w  #$1000, $74(a6)                         ; 2E632  0c6e10000074  parametro_de_aparicao
    bcs.b   loc_2E64C                               ; 2E638  6512
    move.w  $74(a6), d0                             ; 2E63A  302e0074  parametro_de_aparicao
    andi.w  #$f, d0                                 ; 2E63E  0240000f
    cmp.w   $ed5a.w, d0                             ; 2E642  b078ed5a  inimigos_vivos
    bcc.b   loc_2E654                               ; 2E646  640c
    bra.w   loc_2EF96                               ; 2E648  6000094c
loc_2E64C:
    subq.w  #$1, $74(a6)                            ; 2E64C  536e0074  parametro_de_aparicao
    bra.w   loc_2EF96                               ; 2E650  60000944
loc_2E654:
    clr.w   $74(a6)                                 ; 2E654  426e0074  parametro_de_aparicao
loc_2E658:
    bsr.w   azul_a_estado_25                        ; 2E658  61000588
    tst.w   d3                                      ; 2E65C  4a43
    bpl.w   loc_2EBFE                               ; 2E65E  6a00059e
    tst.b   $1(a4)                                  ; 2E662  4a2c0001
    beq.w   loc_2EF96                               ; 2E666  6700092e
loc_2E66A:
    move.b  #$1, $22(a6)                            ; 2E66A  1d7c00010022  estado
    clr.b   $23(a6)                                 ; 2E670  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 2E674  1d7c00010024  duracao_do_passo
    moveq   #$20, d0                                ; 2E67A  7020
    move.w  d0, $42(a6)                             ; 2E67C  3d400042  acel_x
    move.w  d0, $48(a6)                             ; 2E680  3d400048  acel_z

; --------------------------------------------------------------------------------
azul_a_estado_01:
    bsr.w   azul_a_estado_25                        ; 2E684  6100055c
    tst.w   d3                                      ; 2E688  4a43
    bpl.w   loc_2EBFE                               ; 2E68A  6a000572
    cmpi.b  #$1, $24(a6)                            ; 2E68E  0c2e00010024  duracao_do_passo
    bne.w   loc_2EF96                               ; 2E694  66000900
    tst.b   $1(a4)                                  ; 2E698  4a2c0001
    beq.w   loc_2E602                               ; 2E69C  6700ff64
    move.b  $8(a6), d0                              ; 2E6A0  102e0008  numero_do_slot
    lea.l   $c000.w, a5                             ; 2E6A4  4bf8c000  objetos
    move.w  #$ffc0, d7                              ; 2E6A8  3e3cffc0
    cmp.b   $ed5c.w, d0                             ; 2E6AC  b038ed5c  vaga_p1_esquerda
    beq.w   loc_2E764                               ; 2E6B0  670000b2
    move.w  #$40, d7                                ; 2E6B4  3e3c0040
    cmp.b   $ed5d.w, d0                             ; 2E6B8  b038ed5d  vaga_p1_direita
    beq.w   loc_2E764                               ; 2E6BC  670000a6
    lea.l   $c200.w, a5                             ; 2E6C0  4bf8c200  objeto_jogador2
    move.w  #$ffc0, d7                              ; 2E6C4  3e3cffc0
    cmp.b   $ed5e.w, d0                             ; 2E6C8  b038ed5e  vaga_p2_esquerda
    beq.w   loc_2E764                               ; 2E6CC  67000096
    move.w  #$40, d7                                ; 2E6D0  3e3c0040
    cmp.b   $ed5f.w, d0                             ; 2E6D4  b038ed5f  vaga_p2_direita
    beq.w   loc_2E764                               ; 2E6D8  6700008a
    moveq   #$0, d7                                 ; 2E6DC  7e00
    move.w  #$2, d0                                 ; 2E6DE  303c0002
    move.w  #$6, d3                                 ; 2E6E2  363c0006
    lea.l   $ed5c.w, a0                             ; 2E6E6  41f8ed5c  vaga_p1_esquerda
    lea.l   $c200.w, a3                             ; 2E6EA  47f8c200  objeto_jogador2
    lea.l   $c000.w, a5                             ; 2E6EE  4bf8c000  objetos
    cmpi.b  #$2, $1(a4)                             ; 2E6F2  0c2c00020001
    beq.b   loc_2E70E                               ; 2E6F8  6714
    move.w  #$6, d0                                 ; 2E6FA  303c0006
    move.w  #$2, d3                                 ; 2E6FE  363c0002
    lea.l   $ed5e.w, a0                             ; 2E702  41f8ed5e  vaga_p2_esquerda
    lea.l   $c000.w, a3                             ; 2E706  47f8c000  objetos
    lea.l   $c200.w, a5                             ; 2E70A  4bf8c200  objeto_jogador2
loc_2E70E:
    tst.w   (a4, d0.w)                              ; 2E70E  4a740000
    bmi.b   loc_2E71C                               ; 2E712  6b08
    tst.b   (a0)+                                   ; 2E714  4a18
    beq.b   loc_2E764                               ; 2E716  674c
    tst.b   (a0)+                                   ; 2E718  4a18
    beq.b   loc_2E764                               ; 2E71A  6748
loc_2E71C:
    movea.l a3, a5                                  ; 2E71C  2a4b
    move.w  $2c(a5), d1                             ; 2E71E  322d002c
    sub.w   $2c(a6), d1                             ; 2E722  926e002c  x_base
    move.w  $30(a5), d2                             ; 2E726  342d0030
    sub.w   $30(a6), d2                             ; 2E72A  946e0030  z_base
    move.l  (a4, d3.w), d0                          ; 2E72E  20343000
    lea.l   $2eff6(pc), a1                          ; 2E732  43fa08c2
    moveq   #$0, d3                                 ; 2E736  7600
    move.b  $3d(a6), d3                             ; 2E738  162e003d  temperamento
    add.w   d3, d3                                  ; 2E73C  d643
    add.b   $8(a6), d3                              ; 2E73E  d62e0008  numero_do_slot
    andi.w  #$e, d3                                 ; 2E742  0243000e
    move.w  (a1, d3.w), d3                          ; 2E746  36313000
    sub.l   d0, d3                                  ; 2E74A  9680
    bcs.b   loc_2E7B8                               ; 2E74C  656a
    neg.w   d1                                      ; 2E74E  4441
    neg.w   d2                                      ; 2E750  4442
    cmpi.w  #$200, d3                               ; 2E752  0c430200
    bcc.b   loc_2E7B8                               ; 2E756  6460
    clr.w   $44(a6)                                 ; 2E758  426e0044  alvo_vel_x
    clr.w   $4a(a6)                                 ; 2E75C  426e004a  alvo_vel_z
    bra.w   loc_2E858                               ; 2E760  600000f6
loc_2E764:
    move.w  $2c(a5), d1                             ; 2E764  322d002c
    add.w   d7, d1                                  ; 2E768  d247
    sub.w   $2c(a6), d1                             ; 2E76A  926e002c  x_base
    move.w  $30(a5), d2                             ; 2E76E  342d0030
    sub.w   $30(a6), d2                             ; 2E772  946e0030  z_base
    move.w  d2, d3                                  ; 2E776  3602
    bpl.b   loc_2E77C                               ; 2E778  6a02
    neg.w   d3                                      ; 2E77A  4443
loc_2E77C:
    cmpi.w  #$3, d3                                 ; 2E77C  0c430003
    bcc.b   loc_2E7B8                               ; 2E780  6436
    tst.w   d7                                      ; 2E782  4a47
    beq.b   loc_2E7B8                               ; 2E784  6732
    bpl.b   loc_2E78E                               ; 2E786  6a06
    move.w  d1, d3                                  ; 2E788  3601
    bmi.b   loc_2E7B8                               ; 2E78A  6b2c
    bra.b   loc_2E794                               ; 2E78C  6006
loc_2E78E:
    move.w  d1, d3                                  ; 2E78E  3601
    bpl.b   loc_2E7B8                               ; 2E790  6a26
    neg.w   d3                                      ; 2E792  4443
loc_2E794:
    cmpi.w  #$50, d3                                ; 2E794  0c430050
    bcs.b   loc_2E7B8                               ; 2E798  651e
    tst.b   $64(a6)                                 ; 2E79A  4a2e0064  espera
    bne.b   loc_2E7B8                               ; 2E79E  6618
    move.w  $ed32.w, d4                             ; 2E7A0  3838ed32  camera_x
    addi.w  #$a0, d4                                ; 2E7A4  064400a0
    sub.w   $2c(a6), d4                             ; 2E7A8  986e002c  x_base
    bpl.b   loc_2E7B0                               ; 2E7AC  6a02
    neg.w   d4                                      ; 2E7AE  4444
loc_2E7B0:
    cmpi.w  #$80, d4                                ; 2E7B0  0c440080
    bcs.w   loc_2E934                               ; 2E7B4  6500017e
loc_2E7B8:
    moveq   #$0, d6                                 ; 2E7B8  7c00
    tst.w   d7                                      ; 2E7BA  4a47
    bmi.b   loc_2E7C4                               ; 2E7BC  6b06
    bne.b   loc_2E7D0                               ; 2E7BE  6610
    tst.w   d1                                      ; 2E7C0  4a41
    bpl.b   loc_2E7D0                               ; 2E7C2  6a0c
loc_2E7C4:
    bsr.b   sub_2E7E0                               ; 2E7C4  611a
    tst.w   d0                                      ; 2E7C6  4a40
    bmi.w   loc_2E91E                               ; 2E7C8  6b000154
    bra.w   loc_2E858                               ; 2E7CC  6000008a
loc_2E7D0:
    neg.w   d1                                      ; 2E7D0  4441
    bsr.b   sub_2E7E0                               ; 2E7D2  610c
    tst.w   d0                                      ; 2E7D4  4a40
    bmi.w   loc_2E91E                               ; 2E7D6  6b000146
    neg.w   $44(a6)                                 ; 2E7DA  446e0044  alvo_vel_x
    bra.b   loc_2E858                               ; 2E7DE  6078

; --------------------------------------------------------------------------------
sub_2E7E0:
    tst.w   d1                                      ; 2E7E0  4a41
    bpl.b   sub_2E826                               ; 2E7E2  6a42
    tst.b   $64(a6)                                 ; 2E7E4  4a2e0064  espera
    beq.b   loc_2E7F4                               ; 2E7E8  670a
    bsr.w   sub_2E826                               ; 2E7EA  6100003a
    neg.w   $44(a6)                                 ; 2E7EE  446e0044  alvo_vel_x
    rts                                             ; 2E7F2  4e75
loc_2E7F4:
    neg.w   d1                                      ; 2E7F4  4441
    cmpi.w  #$10, d1                                ; 2E7F6  0c410010
    bcc.b   loc_2E806                               ; 2E7FA  640a
    tst.w   d2                                      ; 2E7FC  4a42
    beq.b   sub_2E826                               ; 2E7FE  6726
    bset.b  #$1, d6                                 ; 2E800  08c60001
    bra.b   loc_2E82A                               ; 2E804  6024
loc_2E806:
    bset.b  #$1, d6                                 ; 2E806  08c60001
    move.w  d2, d3                                  ; 2E80A  3602
    bpl.b   loc_2E810                               ; 2E80C  6a02
    neg.w   d3                                      ; 2E80E  4443
loc_2E810:
    cmpi.w  #$10, d3                                ; 2E810  0c430010
    bcs.b   loc_2E822                               ; 2E814  650c
    tst.b   d7                                      ; 2E816  4a07
    beq.b   loc_2E83A                               ; 2E818  6720
    cmpi.w  #$50, d1                                ; 2E81A  0c410050
    bcc.b   loc_2E854                               ; 2E81E  6434
    bra.b   loc_2E83A                               ; 2E820  6018
loc_2E822:
    neg.w   d2                                      ; 2E822  4442
    bra.b   loc_2E82E                               ; 2E824  6008

; --------------------------------------------------------------------------------
sub_2E826:
    bset.b  #$0, d6                                 ; 2E826  08c60000
loc_2E82A:
    tst.w   d2                                      ; 2E82A  4a42
    beq.b   loc_2E83A                               ; 2E82C  670c
loc_2E82E:
    bpl.b   loc_2E836                               ; 2E82E  6a06
    bset.b  #$2, d6                                 ; 2E830  08c60002
    bra.b   loc_2E83A                               ; 2E834  6004
loc_2E836:
    bset.b  #$3, d6                                 ; 2E836  08c60003
loc_2E83A:
    lea.l   $2f01a(pc), a0                          ; 2E83A  41fa07de
    andi.w  #$f, d6                                 ; 2E83E  0246000f
    add.w   d6, d6                                  ; 2E842  dc46
    add.w   d6, d6                                  ; 2E844  dc46
    adda.w  d6, a0                                  ; 2E846  d0c6
    move.w  (a0)+, $44(a6)                          ; 2E848  3d580044  alvo_vel_x
    move.w  (a0)+, $4a(a6)                          ; 2E84C  3d58004a  alvo_vel_z
    moveq   #$0, d0                                 ; 2E850  7000
    rts                                             ; 2E852  4e75
loc_2E854:
    moveq   #$ff, d0                                ; 2E854  70ff
    rts                                             ; 2E856  4e75
loc_2E858:
    move.b  $58(a6), d0                             ; 2E858  102e0058  colisao
    andi.w  #$c0, d0                                ; 2E85C  024000c0
    beq.b   loc_2E87C                               ; 2E860  671a
    move.w  $40(a6), d1                             ; 2E862  322e0040  vel_x
    btst.b  #$6, d0                                 ; 2E866  08000006
    bne.b   loc_2E86E                               ; 2E86A  6602
    neg.w   d1                                      ; 2E86C  4441
loc_2E86E:
    tst.w   d1                                      ; 2E86E  4a41
    bmi.b   loc_2E87C                               ; 2E870  6b0a
    cmpi.w  #$41, $66(a6)                           ; 2E872  0c6e00410066  altura_do_degrau
    bcs.w   loc_2EA42                               ; 2E878  650001c8
loc_2E87C:
    moveq   #$0, d1                                 ; 2E87C  7200
    move.w  $2c(a5), d0                             ; 2E87E  302d002c
    sub.w   $2c(a6), d0                             ; 2E882  906e002c  x_base
    beq.b   loc_2E8AA                               ; 2E886  6722
    tst.w   d0                                      ; 2E888  4a40
    bpl.b   loc_2E89C                               ; 2E88A  6a10
    bset.b  #$7, $c(a6)                             ; 2E88C  08ee0007000c  direcao(b7)/costas(b4)
    tst.w   $44(a6)                                 ; 2E892  4a6e0044  alvo_vel_x
    bmi.b   loc_2E8AA                               ; 2E896  6b12
    moveq   #$1, d1                                 ; 2E898  7201
    bra.b   loc_2E8AA                               ; 2E89A  600e
loc_2E89C:
    bclr.b  #$7, $c(a6)                             ; 2E89C  08ae0007000c  direcao(b7)/costas(b4)
    tst.w   $44(a6)                                 ; 2E8A2  4a6e0044  alvo_vel_x
    bpl.b   loc_2E8AA                               ; 2E8A6  6a02
    moveq   #$1, d1                                 ; 2E8A8  7201
loc_2E8AA:
    bset.b  #$4, $c(a6)                             ; 2E8AA  08ee0004000c  direcao(b7)/costas(b4)
    move.w  $30(a5), d0                             ; 2E8B0  302d0030
    addq.w  #$4, d0                                 ; 2E8B4  5840
    sub.w   $30(a6), d0                             ; 2E8B6  906e0030  z_base
    bpl.b   loc_2E8C2                               ; 2E8BA  6a06
    bclr.b  #$4, $c(a6)                             ; 2E8BC  08ae0004000c  direcao(b7)/costas(b4)
loc_2E8C2:
    btst.b  #$4, $c(a6)                             ; 2E8C2  082e0004000c  direcao(b7)/costas(b4)
    beq.b   loc_2E8DE                               ; 2E8C8  6714
    lea.l   $2f138(pc), a0                          ; 2E8CA  41fa086c  script_2F138
    tst.w   $4a(a6)                                 ; 2E8CE  4a6e004a  alvo_vel_z
    bmi.b   loc_2E8D8                               ; 2E8D2  6b04
    tst.w   d1                                      ; 2E8D4  4a41
    beq.b   loc_2E8F0                               ; 2E8D6  6718
loc_2E8D8:
    lea.l   $2f182(pc), a0                          ; 2E8D8  41fa08a8  script_2F182
    bra.b   loc_2E8F0                               ; 2E8DC  6012
loc_2E8DE:
    lea.l   $2f208(pc), a0                          ; 2E8DE  41fa0928  script_2F208
    tst.w   $4a(a6)                                 ; 2E8E2  4a6e004a  alvo_vel_z
    bpl.b   loc_2E8EC                               ; 2E8E6  6a04
    tst.w   d1                                      ; 2E8E8  4a41
    beq.b   loc_2E8F0                               ; 2E8EA  6704
loc_2E8EC:
    lea.l   $2f252(pc), a0                          ; 2E8EC  41fa0964  script_2F252
loc_2E8F0:
    cmp.b   $25(a6), d1                             ; 2E8F0  b22e0025
    beq.b   loc_2E8FE                               ; 2E8F4  6708
    neg.b   $23(a6)                                 ; 2E8F6  442e0023  passo_do_script
    addq.b  #$3, $23(a6)                            ; 2E8FA  562e0023  passo_do_script
loc_2E8FE:
    move.b  d1, $25(a6)                             ; 2E8FE  1d410025
    move.l  a0, $28(a6)                             ; 2E902  2d480028  script
    tst.w   $44(a6)                                 ; 2E906  4a6e0044  alvo_vel_x
    bne.w   loc_2EF96                               ; 2E90A  6600068a
    tst.w   $4a(a6)                                 ; 2E90E  4a6e004a  alvo_vel_z
    bne.w   loc_2EF96                               ; 2E912  66000682
    addq.b  #$1, $24(a6)                            ; 2E916  522e0024  duracao_do_passo
    bra.w   loc_2EF96                               ; 2E91A  6000067a
loc_2E91E:
    clr.b   $3c(a6)                                 ; 2E91E  422e003c
    move.w  #$20, d0                                ; 2E922  303c0020
    neg.w   d7                                      ; 2E926  4447
    move.w  #$300, $44(a6)                          ; 2E928  3d7c03000044  alvo_vel_x
    lea.l   $2f2d8(pc), a0                          ; 2E92E  41fa09a8  script_2F2D8
    bra.b   loc_2E948                               ; 2E932  6014
loc_2E934:
    move.b  #$1, $3c(a6)                            ; 2E934  1d7c0001003c
    move.w  #$ffa0, d0                              ; 2E93A  303cffa0
    move.w  #$400, $44(a6)                          ; 2E93E  3d7c04000044  alvo_vel_x
    lea.l   $2f322(pc), a0                          ; 2E944  41fa09dc  script_2F322
loc_2E948:
    move.l  a0, $28(a6)                             ; 2E948  2d480028  script
    bclr.b  #$7, $c(a6)                             ; 2E94C  08ae0007000c  direcao(b7)/costas(b4)
    move.w  #$80, $42(a6)                           ; 2E952  3d7c00800042  acel_x
    tst.w   d7                                      ; 2E958  4a47
    bmi.b   loc_2E968                               ; 2E95A  6b0c
    bset.b  #$7, $c(a6)                             ; 2E95C  08ee0007000c  direcao(b7)/costas(b4)
    neg.w   $44(a6)                                 ; 2E962  446e0044  alvo_vel_x
    neg.w   d0                                      ; 2E966  4440
loc_2E968:
    add.w   $2c(a5), d0                             ; 2E968  d06d002c
    move.w  d0, $3a(a6)                             ; 2E96C  3d40003a
    move.b  #$2, $22(a6)                            ; 2E970  1d7c00020022  estado
    moveq   #$0, d0                                 ; 2E976  7000
    move.w  d0, $46(a6)                             ; 2E978  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 2E97C  3d40004a  alvo_vel_z
    move.b  d0, $23(a6)                             ; 2E980  1d400023  passo_do_script
    move.b  #$1, $24(a6)                            ; 2E984  1d7c00010024  duracao_do_passo

; --------------------------------------------------------------------------------
azul_a_estado_02:
    move.w  $3a(a6), d0                             ; 2E98A  302e003a
    sub.w   $2c(a6), d0                             ; 2E98E  906e002c  x_base
    tst.w   $44(a6)                                 ; 2E992  4a6e0044  alvo_vel_x
    bmi.b   loc_2E99E                               ; 2E996  6b06
    tst.w   d0                                      ; 2E998  4a40
    bpl.b   loc_2E9A2                               ; 2E99A  6a06
    bra.b   loc_2E9C2                               ; 2E99C  6024
loc_2E99E:
    tst.w   d0                                      ; 2E99E  4a40
    bpl.b   loc_2E9C2                               ; 2E9A0  6a20
loc_2E9A2:
    move.b  $58(a6), d0                             ; 2E9A2  102e0058  colisao
    andi.w  #$c0, d0                                ; 2E9A6  024000c0
    beq.w   loc_2EF96                               ; 2E9AA  670005ea
    cmpi.w  #$41, $66(a6)                           ; 2E9AE  0c6e00410066  altura_do_degrau
    bcs.w   loc_2EA42                               ; 2E9B4  6500008c
    move.b  #$1e, $64(a6)                           ; 2E9B8  1d7c001e0064  espera
    bra.w   loc_2E66A                               ; 2E9BE  6000fcaa
loc_2E9C2:
    tst.b   $3c(a6)                                 ; 2E9C2  4a2e003c
    bne.b   loc_2E9CC                               ; 2E9C6  6604
    bra.w   loc_2E66A                               ; 2E9C8  6000fca0
loc_2E9CC:
    move.b  #$3, $22(a6)                            ; 2E9CC  1d7c00030022  estado
    move.w  #$fd00, $4c(a6)                         ; 2E9D2  3d7cfd00004c  vel_y
    clr.b   $23(a6)                                 ; 2E9D8  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 2E9DC  1d7c00010024  duracao_do_passo
    lea.l   $2f49a(pc), a0                          ; 2E9E2  41fa0ab6  script_2F49A
    move.l  a0, $28(a6)                             ; 2E9E6  2d480028  script
    bclr.b  #$4, $58(a6)                            ; 2E9EA  08ae00040058  colisao
    clr.b   $25(a6)                                 ; 2E9F0  422e0025

; --------------------------------------------------------------------------------
azul_a_estado_03:
    btst.b  #$4, $58(a6)                            ; 2E9F4  082e00040058  colisao
    bne.b   loc_2EA24                               ; 2E9FA  6628
    tst.b   $25(a6)                                 ; 2E9FC  4a2e0025
    bne.b   loc_2EA1C                               ; 2EA00  661a
    move.b  $58(a6), d0                             ; 2EA02  102e0058  colisao
    andi.w  #$c0, d0                                ; 2EA06  024000c0
    bne.b   loc_2EA1C                               ; 2EA0A  6610
    moveq   #$1, d5                                 ; 2EA0C  7a01
    move.l  a5, -(a7)                               ; 2EA0E  2f0d
    moveq   #$0, d0                                 ; 2EA10  7000
    movea.l (a7)+, a5                               ; 2EA12  2a5f
    tst.b   d0                                      ; 2EA14  4a00
    beq.w   loc_2EF96                               ; 2EA16  6700057e
    bra.b   loc_2EA24                               ; 2EA1A  6008
loc_2EA1C:
    clr.w   $40(a6)                                 ; 2EA1C  426e0040  vel_x
    clr.w   $44(a6)                                 ; 2EA20  426e0044  alvo_vel_x
loc_2EA24:
    move.b  #$80, d6                                ; 2EA24  1c3c0080
    moveq   #$0, d7                                 ; 2EA28  7e00
    tst.w   $44(a6)                                 ; 2EA2A  4a6e0044  alvo_vel_x
    bmi.w   loc_2E66A                               ; 2EA2E  6b00fc3a
    move.b  #$40, d6                                ; 2EA32  1c3c0040
    bra.w   loc_2E66A                               ; 2EA36  6000fc32

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_2EA3A:
    move.b  #$5, $22(a6)                            ; 2EA3A  1d7c00050022  estado
    bra.b   loc_2EA48                               ; 2EA40  6006
loc_2EA42:
    move.b  #$4, $22(a6)                            ; 2EA42  1d7c00040022  estado
loc_2EA48:
    lea.l   $2f4b4(pc), a0                          ; 2EA48  41fa0a6a  script_2F4B4
    move.l  a0, $28(a6)                             ; 2EA4C  2d480028  script
    move.b  #$7, $24(a6)                            ; 2EA50  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 2EA56  7000
    move.b  d0, $23(a6)                             ; 2EA58  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 2EA5C  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 2EA60  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 2EA64  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 2EA68  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 2EA6C  3d40004a  alvo_vel_z
    move.w  #$10, $42(a6)                           ; 2EA70  3d7c00100042  acel_x
    bclr.b  #$4, $58(a6)                            ; 2EA76  08ae00040058  colisao

; --------------------------------------------------------------------------------
azul_a_estado_04:
    cmpi.b  #$1, $23(a6)                            ; 2EA7C  0c2e00010023  passo_do_script
    bcs.w   loc_2EF96                               ; 2EA82  65000512
    bne.b   loc_2EAAC                               ; 2EA86  6624
    cmpi.b  #$1, $24(a6)                            ; 2EA88  0c2e00010024  duracao_do_passo
    bne.w   loc_2EF96                               ; 2EA8E  66000506
    move.w  #$fa00, d0                              ; 2EA92  303cfa00
    cmpi.b  #$4, $22(a6)                            ; 2EA96  0c2e00040022  estado
    beq.b   loc_2EAA2                               ; 2EA9C  6704
    move.w  #$f800, d0                              ; 2EA9E  303cf800
loc_2EAA2:
    move.w  d0, $4c(a6)                             ; 2EAA2  3d40004c  vel_y
    bclr.b  #$4, $58(a6)                            ; 2EAA6  08ae00040058  colisao
loc_2EAAC:
    btst.b  #$4, $58(a6)                            ; 2EAAC  082e00040058  colisao
    bne.b   loc_2EAE2                               ; 2EAB2  662e
    move.b  #$ff, $24(a6)                           ; 2EAB4  1d7c00ff0024  duracao_do_passo
    move.b  #$2, $23(a6)                            ; 2EABA  1d7c00020023  passo_do_script
    tst.b   $4c(a6)                                 ; 2EAC0  4a2e004c  vel_y
    bmi.b   loc_2EACC                               ; 2EAC4  6b06
    move.b  #$3, $23(a6)                            ; 2EAC6  1d7c00030023  passo_do_script
loc_2EACC:
    move.w  #$ff00, d1                              ; 2EACC  323cff00
    btst.b  #$7, $c(a6)                             ; 2EAD0  082e0007000c  direcao(b7)/costas(b4)
    bne.b   loc_2EADA                               ; 2EAD6  6602
    neg.w   d1                                      ; 2EAD8  4441
loc_2EADA:
    move.w  d1, $44(a6)                             ; 2EADA  3d410044  alvo_vel_x
    bra.w   loc_2EF96                               ; 2EADE  600004b6
loc_2EAE2:
    cmpi.b  #$4, $23(a6)                            ; 2EAE2  0c2e00040023  passo_do_script
    beq.b   loc_2EB12                               ; 2EAE8  6728
    move.b  #$4, $22(a6)                            ; 2EAEA  1d7c00040022  estado
    lea.l   $2f4b4(pc), a0                          ; 2EAF0  41fa09c2  script_2F4B4
    move.l  a0, $28(a6)                             ; 2EAF4  2d480028  script
    move.b  #$4, $23(a6)                            ; 2EAF8  1d7c00040023  passo_do_script
    move.b  #$7, $24(a6)                            ; 2EAFE  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 2EB04  7000
    move.w  d0, $40(a6)                             ; 2EB06  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 2EB0A  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 2EB0E  3d400044  alvo_vel_x
loc_2EB12:
    cmpi.b  #$1, $24(a6)                            ; 2EB12  0c2e00010024  duracao_do_passo
    beq.w   loc_2E602                               ; 2EB18  6700fae8
    bra.w   loc_2EF96                               ; 2EB1C  60000478
loc_2EB20:
    move.b  #$18, $22(a6)                           ; 2EB20  1d7c00180022  estado
    lea.l   $2f50e(pc), a0                          ; 2EB26  41fa09e6  script_2F50E
    move.l  a0, $28(a6)                             ; 2EB2A  2d480028  script
    move.b  #$7, $24(a6)                            ; 2EB2E  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 2EB34  7000
    move.b  d0, $23(a6)                             ; 2EB36  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 2EB3A  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 2EB3E  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 2EB42  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 2EB46  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 2EB4A  3d40004a  alvo_vel_z
    move.w  #$10, $42(a6)                           ; 2EB4E  3d7c00100042  acel_x
    bclr.b  #$4, $58(a6)                            ; 2EB54  08ae00040058  colisao

; --------------------------------------------------------------------------------
azul_a_estado_24:
    cmpi.b  #$1, $23(a6)                            ; 2EB5A  0c2e00010023  passo_do_script
    bcs.w   loc_2EF96                               ; 2EB60  65000434
    bne.b   loc_2EB7C                               ; 2EB64  6616
    cmpi.b  #$1, $24(a6)                            ; 2EB66  0c2e00010024  duracao_do_passo
    bne.w   loc_2EF96                               ; 2EB6C  66000428
    move.w  #$fa00, $4c(a6)                         ; 2EB70  3d7cfa00004c  vel_y
    bclr.b  #$4, $58(a6)                            ; 2EB76  08ae00040058  colisao
loc_2EB7C:
    btst.b  #$4, $58(a6)                            ; 2EB7C  082e00040058  colisao
    bne.b   loc_2EBB2                               ; 2EB82  662e
    move.b  #$ff, $24(a6)                           ; 2EB84  1d7c00ff0024  duracao_do_passo
    move.b  #$2, $23(a6)                            ; 2EB8A  1d7c00020023  passo_do_script
    tst.b   $4c(a6)                                 ; 2EB90  4a2e004c  vel_y
    bmi.b   loc_2EB9C                               ; 2EB94  6b06
    move.b  #$3, $23(a6)                            ; 2EB96  1d7c00030023  passo_do_script
loc_2EB9C:
    move.w  #$ff00, d1                              ; 2EB9C  323cff00
    btst.b  #$7, $c(a6)                             ; 2EBA0  082e0007000c  direcao(b7)/costas(b4)
    bne.b   loc_2EBAA                               ; 2EBA6  6602
    neg.w   d1                                      ; 2EBA8  4441
loc_2EBAA:
    move.w  d1, $44(a6)                             ; 2EBAA  3d410044  alvo_vel_x
    bra.w   loc_2EF96                               ; 2EBAE  600003e6
loc_2EBB2:
    cmpi.b  #$4, $23(a6)                            ; 2EBB2  0c2e00040023  passo_do_script
    beq.b   loc_2EBD4                               ; 2EBB8  671a
    move.b  #$4, $23(a6)                            ; 2EBBA  1d7c00040023  passo_do_script
    move.b  #$7, $24(a6)                            ; 2EBC0  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 2EBC6  7000
    move.w  d0, $40(a6)                             ; 2EBC8  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 2EBCC  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 2EBD0  3d400044  alvo_vel_x
loc_2EBD4:
    cmpi.b  #$1, $24(a6)                            ; 2EBD4  0c2e00010024  duracao_do_passo
    beq.w   loc_2EEA8                               ; 2EBDA  670002cc
    bra.w   loc_2EF96                               ; 2EBDE  600003b6

; --------------------------------------------------------------------------------
azul_a_estado_25:
    move.w  $ec2a.w, d0                             ; 2EBE2  3038ec2a  contador_de_quadros
    andi.w  #$7, d0                                 ; 2EBE6  02400007
    cmp.b   $f(a6), d0                              ; 2EBEA  b02e000f  fase_de_decisao
    beq.b   loc_2EBF4                               ; 2EBEE  6704
    moveq   #$ff, d3                                ; 2EBF0  76ff
    rts                                             ; 2EBF2  4e75
loc_2EBF4:
    lea.l   $2f0de(pc), a1                          ; 2EBF4  43fa04e8  tabela_de_alcance_dos_golpes_azul_a
    jmp     ia_escolhe_ataque                       ; 2EBF8  4ef90000a95a
loc_2EBFE:
    lea.l   $2f0fa(pc), a0                          ; 2EBFE  41fa04fa  tabela_de_golpes_azul_a
    add.w   d3, d3                                  ; 2EC02  d643
    add.w   d3, d3                                  ; 2EC04  d643
    movea.l (a0, d3.w), a0                          ; 2EC06  20703000
    jmp     (a0)                                    ; 2EC0A  4ed0

; --------------------------------------------------------------------------------
azul_a_estado_40:
    move.b  #$f, $22(a6)                            ; 2EC0C  1d7c000f0022  estado
    lea.l   $2f3a8(pc), a0                          ; 2EC12  41fa0794  script_2F3A8
    move.l  a0, $28(a6)                             ; 2EC16  2d480028  script
    move.b  #$1, $24(a6)                            ; 2EC1A  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 2EC20  7000
    move.b  d0, $23(a6)                             ; 2EC22  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 2EC26  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 2EC2A  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 2EC2E  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 2EC32  3d400046  vel_z
    move.w  d0, $48(a6)                             ; 2EC36  3d400048  acel_z
    move.w  d0, $4a(a6)                             ; 2EC3A  3d40004a  alvo_vel_z

; --------------------------------------------------------------------------------
azul_a_estado_15:
    tst.b   $23(a6)                                 ; 2EC3E  4a2e0023  passo_do_script
    bne.b   loc_2EC60                               ; 2EC42  661c
    cmpi.b  #$2, $24(a6)                            ; 2EC44  0c2e00020024  duracao_do_passo
    bcs.w   loc_2EF96                               ; 2EC4A  6500034a
    beq.w   loc_2E602                               ; 2EC4E  6700f9b2
    bsr.w   azul_a_estado_25                        ; 2EC52  6100ff8e
    tst.w   d3                                      ; 2EC56  4a43
    bpl.w   loc_2EBFE                               ; 2EC58  6a00ffa4
    bra.w   loc_2EF96                               ; 2EC5C  60000338
loc_2EC60:
    cmpi.b  #$3, $23(a6)                            ; 2EC60  0c2e00030023  passo_do_script
    bne.w   loc_2EF96                               ; 2EC66  6600032e
    cmpi.b  #$1, $24(a6)                            ; 2EC6A  0c2e00010024  duracao_do_passo
    bne.w   loc_2EF96                               ; 2EC70  66000324
    move.l  a6, -(a7)                               ; 2EC74  2f0e
    jsr     sub_0C18E                               ; 2EC76  4eb90000c18e
    bcc.b   loc_2EC8A                               ; 2EC7C  640c
    subq.w  #$1, $ed5a.w                            ; 2EC7E  5378ed5a  inimigos_vivos
    movea.l (a7), a5                                ; 2EC82  2a57
    jsr     sub_2ECA8                               ; 2EC84  4eb90002eca8
loc_2EC8A:
    movea.l (a7)+, a6                               ; 2EC8A  2c5f
    bra.w   loc_2EF96                               ; 2EC8C  60000308

; --------------------------------------------------------------------------------
sub_2EC90:
    move.l  a6, -(a7)                               ; 2EC90  2f0e
    movea.l a6, a5                                  ; 2EC92  2a4e
    lea.l   $100(a6), a6                            ; 2EC94  4dee0100  acoplado.objeto_acoplado
    tst.w   $0(a6)                                  ; 2EC98  4a6e0000  flags
    bne.b   loc_2ECA4                               ; 2EC9C  6606
    jsr     sub_2ECA8                               ; 2EC9E  4eb90002eca8
loc_2ECA4:
    movea.l (a7)+, a6                               ; 2ECA4  2c5f
    rts                                             ; 2ECA6  4e75

; --------------------------------------------------------------------------------
sub_2ECA8:
    move.w  #$8000, $0(a6)                          ; 2ECA8  3d7c80000000  flags
    lea.l   $2ed02(pc), a0                          ; 2ECAE  41fa0052  sopro_do_dragao_azul
    move.l  a0, $2(a6)                              ; 2ECB2  2d480002  manipulador
    move.b  $c(a5), $c(a6)                          ; 2ECB6  1d6d000c000c  direcao(b7)/costas(b4)
    move.w  a5, $38(a6)                             ; 2ECBC  3d4d0038  registro_de_ia
    move.w  $10(a5), $2c(a6)                        ; 2ECC0  3d6d0010002c  x_base
    move.w  $14(a5), $30(a6)                        ; 2ECC6  3d6d00140030  z_base
    move.w  $18(a5), $34(a6)                        ; 2ECCC  3d6d00180034  y_base
    clr.b   $e(a6)                                  ; 2ECD2  422e000e
    clr.b   $23(a6)                                 ; 2ECD6  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 2ECDA  1d7c00010024  duracao_do_passo
    move.b  #$81, $d(a6)                            ; 2ECE0  1d7c0081000d
    lea.l   $2f422(pc), a0                          ; 2ECE6  41fa073a  script_2F422
    move.l  a0, $28(a6)                             ; 2ECEA  2d480028  script
    move.b  #$45, $b(a6)                            ; 2ECEE  1d7c0045000b  paleta
    jsr     aloca_paleta                            ; 2ECF4  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    moveq   #$a9, d0                                ; 2ECFA  70a9
    jmp     toca_som                                ; 2ECFC  4ef900003616

; --------------------------------------------------------------------------------
; Manipulador de objeto.
sopro_do_dragao_azul:
    jsr     restaura_posicao                        ; 2ED02  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    movea.w $38(a6), a5                             ; 2ED08  3a6e0038  registro_de_ia
    tst.b   $7b(a5)                                 ; 2ED0C  4a2d007b
    bmi.w   azul_a_estado_14                        ; 2ED10  6b000270
    tst.b   $23(a6)                                 ; 2ED14  4a2e0023  passo_do_script
    bne.b   loc_2ED24                               ; 2ED18  660a
    cmpi.b  #$2, $24(a6)                            ; 2ED1A  0c2e00020024  duracao_do_passo
    beq.w   azul_a_estado_14                        ; 2ED20  67000260
loc_2ED24:
    jsr     script_com_caixa_salvando               ; 2ED24  4eb90000bd54  Salva a posicao base e cai em $BD66.
    jmp     desenha_base_centro                     ; 2ED2A  4ef9000041fa

; --------------------------------------------------------------------------------
sub_2ED30:
    move.b  #$b, $22(a6)                            ; 2ED30  1d7c000b0022  estado
    lea.l   $2f5aa(pc), a0                          ; 2ED36  41fa0872  script_2F5AA
    clr.b   $79(a6)                                 ; 2ED3A  422e0079  golpe_recebido
    move.l  a0, $28(a6)                             ; 2ED3E  2d480028  script
    clr.b   $23(a6)                                 ; 2ED42  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 2ED46  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 2ED4C  7000
    move.b  d0, $7b(a6)                             ; 2ED4E  1d40007b  vulnerabilidade
    move.w  d0, $40(a6)                             ; 2ED52  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 2ED56  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 2ED5A  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 2ED5E  3d40004a  alvo_vel_z
    bra.b   sub_2ED7A                               ; 2ED62  6016

; --------------------------------------------------------------------------------
azul_a_estado_11:
    tst.b   $23(a6)                                 ; 2ED64  4a2e0023  passo_do_script
    bne.w   loc_2EF96                               ; 2ED68  6600022c
    cmpi.b  #$2, $24(a6)                            ; 2ED6C  0c2e00020024  duracao_do_passo
    bne.w   loc_2EF96                               ; 2ED72  66000222
    bra.w   loc_2E602                               ; 2ED76  6000f88a

; --------------------------------------------------------------------------------
sub_2ED7A:
    lea.l   $e500.w, a0                             ; 2ED7A  41f8e500  montarias_livres
    moveq   #$f, d0                                 ; 2ED7E  700f
    move.b  $8(a6), d1                              ; 2ED80  122e0008  numero_do_slot
loc_2ED84:
    cmp.b   (a0), d1                                ; 2ED84  b210
    beq.b   loc_2ED92                               ; 2ED86  670a
    addq.l  #$2, a0                                 ; 2ED88  5488
    dbra    d0, loc_2ED84                           ; 2ED8A  51c8fff8
    bra.w   azul_a_estado_13                        ; 2ED8E  60000134
loc_2ED92:
    clr.w   (a0)                                    ; 2ED92  4250
    rts                                             ; 2ED94  4e75

; --------------------------------------------------------------------------------
sub_2ED96:
    moveq   #$95, d0                                ; 2ED96  7095
    move.b  #$6, $22(a6)                            ; 2ED98  1d7c00060022  estado
    lea.l   $2f556(pc), a0                          ; 2ED9E  41fa07b6  script_2F556
    move.b  #$ff, $7b(a6)                           ; 2EDA2  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 2EDA8  422e0079  golpe_recebido
    move.l  a0, $28(a6)                             ; 2EDAC  2d480028  script
    jsr     toca_som                                ; 2EDB0  4eb900003616  Poe o comando D0 na fila $EC40.
    clr.b   $23(a6)                                 ; 2EDB6  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 2EDBA  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 2EDC0  7000
    move.w  d0, $40(a6)                             ; 2EDC2  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 2EDC6  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 2EDCA  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 2EDCE  3d40004a  alvo_vel_z
    rts                                             ; 2EDD2  4e75

; --------------------------------------------------------------------------------
azul_a_estado_26:
    bsr.b   sub_2ED96                               ; 2EDD4  61c0
    move.l  a6, -(a7)                               ; 2EDD6  2f0e
    jsr     sub_0C18E                               ; 2EDD8  4eb90000c18e
    bcc.b   loc_2EE24                               ; 2EDDE  6444
    movea.l (a7), a5                                ; 2EDE0  2a57
    move.w  $10(a5), $2c(a6)                        ; 2EDE2  3d6d0010002c  x_base
    move.w  $14(a5), $30(a6)                        ; 2EDE8  3d6d00140030  z_base
    move.w  $18(a5), $34(a6)                        ; 2EDEE  3d6d00180034  y_base
    move.b  $c(a5), $c(a6)                          ; 2EDF4  1d6d000c000c  direcao(b7)/costas(b4)
    move.b  $f0(a5), $70(a6)                        ; 2EDFA  1d6d00f00070  energia
    move.b  $7a(a5), $7a(a6)                        ; 2EE00  1d6d007a007a
    move.b  $5b(a5), $5b(a6)                        ; 2EE06  1d6d005b005b
    moveq   #$0, d0                                 ; 2EE0C  7000
    move.b  $bf(a5), d0                             ; 2EE0E  102d00bf
    move.b  d0, $3f(a6)                             ; 2EE12  1d40003f  variante
    add.w   d0, d0                                  ; 2EE16  d040
    add.w   d0, d0                                  ; 2EE18  d040
    lea.l   $2f006(pc), a0                          ; 2EE1A  41fa01ea  tabela_2F006
    movea.l (a0, d0.w), a0                          ; 2EE1E  20700000
    jsr     (a0)                                    ; 2EE22  4e90
loc_2EE24:
    movea.l (a7)+, a6                               ; 2EE24  2c5f
    rts                                             ; 2EE26  4e75

; --------------------------------------------------------------------------------
azul_a_estado_06:
    tst.b   $23(a6)                                 ; 2EE28  4a2e0023  passo_do_script
    bne.w   loc_2EF96                               ; 2EE2C  66000168
    cmpi.b  #$2, $24(a6)                            ; 2EE30  0c2e00020024  duracao_do_passo
    bne.w   loc_2EF96                               ; 2EE36  6600015e

; --------------------------------------------------------------------------------
azul_a_estado_32:
    cmpi.w  #$654, $26(a6)                          ; 2EE3A  0c6e06540026  temporizador
    bcs.b   loc_2EE48                               ; 2EE40  6506
    move.w  #$654, $26(a6)                          ; 2EE42  3d7c06540026  temporizador
loc_2EE48:
    bset.b  #$2, $80(a6)                            ; 2EE48  08ee00020080  objeto_acoplado
    move.b  #$c, $22(a6)                            ; 2EE4E  1d7c000c0022  estado
    lea.l   $2f5e4(pc), a0                          ; 2EE54  41fa078e  script_2F5E4
    move.l  a0, $28(a6)                             ; 2EE58  2d480028  script
    clr.b   $23(a6)                                 ; 2EE5C  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 2EE60  1d7c00010024  duracao_do_passo
    subq.w  #$1, $ed5a.w                            ; 2EE66  5378ed5a  inimigos_vivos
    lea.l   $e500.w, a0                             ; 2EE6A  41f8e500  montarias_livres
    moveq   #$f, d0                                 ; 2EE6E  700f
loc_2EE70:
    tst.b   (a0)                                    ; 2EE70  4a10
    beq.b   loc_2EE7E                               ; 2EE72  670a
    addq.l  #$2, a0                                 ; 2EE74  5488
    dbra    d0, loc_2EE70                           ; 2EE76  51c8fff8
    bra.w   azul_a_estado_12                        ; 2EE7A  60000008
loc_2EE7E:
    move.b  $8(a6), (a0)+                           ; 2EE7E  10ee0008  numero_do_slot
    clr.b   (a0)                                    ; 2EE82  4210

; --------------------------------------------------------------------------------
azul_a_estado_12:
    cmpi.b  #$3, $65(a6)                            ; 2EE84  0c2e00030065
    bcc.b   loc_2EEA4                               ; 2EE8A  6418
    cmpi.w  #$708, $26(a6)                          ; 2EE8C  0c6e07080026  temporizador
    bcc.b   loc_2EEA4                               ; 2EE92  6410
    moveq   #$2, d7                                 ; 2EE94  7e02
    jsr     sub_0C9BC                               ; 2EE96  4eb90000c9bc
    bcs.w   sub_2ED7A                               ; 2EE9C  6500fedc
    bra.w   loc_2EF96                               ; 2EEA0  600000f4
loc_2EEA4:
    bsr.w   sub_2ED7A                               ; 2EEA4  6100fed4
loc_2EEA8:
    move.b  #$d, $22(a6)                            ; 2EEA8  1d7c000d0022  estado
    clr.b   $23(a6)                                 ; 2EEAE  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 2EEB2  1d7c00010024  duracao_do_passo
    move.w  #$80, $42(a6)                           ; 2EEB8  3d7c00800042  acel_x
    move.w  #$80, $48(a6)                           ; 2EEBE  3d7c00800048  acel_z

; --------------------------------------------------------------------------------
azul_a_estado_13:
    move.w  $14(a6), d6                             ; 2EEC4  3c2e0014  z
    tst.b   $5c(a6)                                 ; 2EEC8  4a2e005c
    bmi.b   loc_2EED4                               ; 2EECC  6b06
    jsr     sub_0C0DA                               ; 2EECE  4eb90000c0da
loc_2EED4:
    moveq   #$8, d0                                 ; 2EED4  7008
    sub.w   $14(a6), d6                             ; 2EED6  9c6e0014  z
    bcc.b   loc_2EEE0                               ; 2EEDA  6404
    neg.w   d6                                      ; 2EEDC  4446
    moveq   #$4, d0                                 ; 2EEDE  7004
loc_2EEE0:
    cmpi.w  #$8, d6                                 ; 2EEE0  0c460008
    bcc.b   loc_2EEE8                               ; 2EEE4  6402
    moveq   #$0, d0                                 ; 2EEE6  7000
loc_2EEE8:
    bset.b  #$1, d0                                 ; 2EEE8  08c00001
    move.w  $ed32.w, d6                             ; 2EEEC  3c38ed32  camera_x
    cmpi.w  #$1200, d6                              ; 2EEF0  0c461200
    bcs.b   loc_2EF06                               ; 2EEF4  6510
    cmpi.w  #$12c0, d6                              ; 2EEF6  0c4612c0
    bcc.b   loc_2EF0E                               ; 2EEFA  6412
    addi.w  #$a0, d6                                ; 2EEFC  064600a0
    sub.w   $10(a6), d6                             ; 2EF00  9c6e0010  x
    bcc.b   loc_2EF0E                               ; 2EF04  6408
loc_2EF06:
    bset.b  #$0, d0                                 ; 2EF06  08c00000
    bclr.b  #$1, d0                                 ; 2EF0A  08800001
loc_2EF0E:
    move.w  d0, d6                                  ; 2EF0E  3c00
    lea.l   $2f01a(pc), a0                          ; 2EF10  41fa0108
    andi.w  #$f, d6                                 ; 2EF14  0246000f
    add.w   d6, d6                                  ; 2EF18  dc46
    add.w   d6, d6                                  ; 2EF1A  dc46
    adda.w  d6, a0                                  ; 2EF1C  d0c6
    move.w  (a0)+, d1                               ; 2EF1E  3218
    add.w   d1, d1                                  ; 2EF20  d241
    add.w   d1, d1                                  ; 2EF22  d241
    move.w  d1, $44(a6)                             ; 2EF24  3d410044  alvo_vel_x
    move.w  (a0)+, d1                               ; 2EF28  3218
    add.w   d1, d1                                  ; 2EF2A  d241
    add.w   d1, d1                                  ; 2EF2C  d241
    move.w  d1, $4a(a6)                             ; 2EF2E  3d41004a  alvo_vel_z
    lea.l   $2f29c(pc), a0                          ; 2EF32  41fa0368  script_2F29C
    btst.b  #$2, d0                                 ; 2EF36  08000002
    bne.b   loc_2EF4A                               ; 2EF3A  660e
    lea.l   $2f1cc(pc), a0                          ; 2EF3C  41fa028e  script_2F1CC
    btst.b  #$3, d0                                 ; 2EF40  08000003
    bne.b   loc_2EF4A                               ; 2EF44  6604
    lea.l   $2f36c(pc), a0                          ; 2EF46  41fa0424  script_2F36C
loc_2EF4A:
    move.l  a0, $28(a6)                             ; 2EF4A  2d480028  script
    bset.b  #$7, $c(a6)                             ; 2EF4E  08ee0007000c  direcao(b7)/costas(b4)
    btst.b  #$1, d0                                 ; 2EF54  08000001
    bne.b   loc_2EF60                               ; 2EF58  6606
    bclr.b  #$7, $c(a6)                             ; 2EF5A  08ae0007000c  direcao(b7)/costas(b4)
loc_2EF60:
    move.b  $58(a6), d0                             ; 2EF60  102e0058  colisao
    andi.b  #$c0, d0                                ; 2EF64  020000c0
    beq.w   loc_2EF96                               ; 2EF68  6700002c
    cmpi.w  #$41, $66(a6)                           ; 2EF6C  0c6e00410066  altura_do_degrau
    bcs.w   loc_2EB20                               ; 2EF72  6500fbac
    bra.w   loc_2EF96                               ; 2EF76  6000001e

; --------------------------------------------------------------------------------
sub_2EF7A:
    move.b  #$e, $22(a6)                            ; 2EF7A  1d7c000e0022  estado
    rts                                             ; 2EF80  4e75

; --------------------------------------------------------------------------------
azul_a_estado_14:
    clr.b   $7b(a6)                                 ; 2EF82  422e007b  vulnerabilidade
    clr.w   $0(a6)                                  ; 2EF86  426e0000  flags
    jsr     libera_paleta                           ; 2EF8A  4eb90000400e  Libera a linha de paleta do objeto.
    jmp     oculta_sprite                           ; 2EF90  4ef900004400
loc_2EF96:
    jsr     acelera_x                               ; 2EF96  4eb9000045c4  Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z                               ; 2EF9C  4eb9000045d8  Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade                               ; 2EFA2  4eb900004626  Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao                         ; 2EFA8  4eb90000458e  Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     colisao_cenario                         ; 2EFAE  4eb90000c42c  Compara com o mapa de alturas.
    jsr     ia_distancias                           ; 2EFB4  4eb90000ca6e  Distancia ao quadrado ate cada jogador e escolha do alvo.
    jsr     script_com_caixa_salvando               ; 2EFBA  4eb90000bd54  Salva a posicao base e cai em $BD66.
    jsr     sub_0ADB2                               ; 2EFC0  4eb90000adb2
    tst.b   d0                                      ; 2EFC6  4a00
    beq.b   loc_2EFD8                               ; 2EFC8  670e
    cmpi.b  #$3, $22(a6)                            ; 2EFCA  0c2e00030022  estado
    bne.b   loc_2EFD8                               ; 2EFD0  6606
    move.b  #$1, $25(a6)                            ; 2EFD2  1d7c00010025
loc_2EFD8:
    jmp     desenha_base_centro                     ; 2EFD8  4ef9000041fa
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 2EFDE
    dc.w    $4E71,$4E71,$4E71,$4E71,$2900,$1900,$2100,$1100; 2EFEE
    dc.w    $0D00,$1D00,$1500,$2500                     ; 2EFFE

tabela_2F006:            ; 2F006
    dc.l    sub_18AD2                                   ; [00] $18AD2
    dc.l    sub_18AF0                                   ; [01] $18AF0
    dc.l    sub_18B0C                                   ; [02] $18B0C
    dc.l    sub_1A092                                   ; [03] $1A092
    dc.l    sub_1B434                                   ; [04] $1B434
    dc.w    $0000,$0000,$0180,$0000,$FE80,$0000,$0000,$0000; 2F01A
    dc.w    $0000,$FE80,$0110,$FEF0,$FEF0,$FEF0,$0000,$0000; 2F02A
    dc.w    $0000,$0180,$0110,$0110,$FEF0,$0110,$0000,$0000; 2F03A
    dc.w    $0000,$0000,$0000,$0000,$0000,$0000,$0000,$0000; 2F04A

tabela_de_estados_azul_a:            ; 2F05A
    dc.l    azul_a_estado_00                            ; [00] $2E62C
    dc.l    azul_a_estado_01                            ; [01] $2E684
    dc.l    azul_a_estado_02                            ; [02] $2E98A
    dc.l    azul_a_estado_03                            ; [03] $2E9F4
    dc.l    azul_a_estado_04                            ; [04] $2EA7C
    dc.l    azul_a_estado_04                            ; [05] $2EA7C
    dc.l    azul_a_estado_06                            ; [06] $2EE28
    dc.l    azul_a_estado_06                            ; [07] $2EE28
    dc.l    azul_a_estado_06                            ; [08] $2EE28
    dc.l    azul_a_estado_06                            ; [09] $2EE28
    dc.l    azul_a_estado_06                            ; [10] $2EE28
    dc.l    azul_a_estado_11                            ; [11] $2ED64
    dc.l    azul_a_estado_12                            ; [12] $2EE84
    dc.l    azul_a_estado_13                            ; [13] $2EEC4
    dc.l    azul_a_estado_14                            ; [14] $2EF82
    dc.l    azul_a_estado_15                            ; [15] $2EC3E
    dc.l    azul_a_estado_15                            ; [16] $2EC3E
    dc.l    azul_a_estado_15                            ; [17] $2EC3E
    dc.l    azul_a_estado_15                            ; [18] $2EC3E
    dc.l    azul_a_estado_15                            ; [19] $2EC3E
    dc.l    azul_a_estado_15                            ; [20] $2EC3E
    dc.l    azul_a_estado_15                            ; [21] $2EC3E
    dc.l    azul_a_estado_15                            ; [22] $2EC3E
    dc.l    azul_a_estado_15                            ; [23] $2EC3E
    dc.l    azul_a_estado_24                            ; [24] $2EB5A
    dc.l    azul_a_estado_25                            ; [25] $2EBE2
tabela_de_reacoes_azul_a:            ; 2F0C2
    dc.l    azul_a_estado_26                            ; [00] $2EDD4
    dc.l    azul_a_estado_26                            ; [01] $2EDD4
    dc.l    azul_a_estado_26                            ; [02] $2EDD4
    dc.l    azul_a_estado_26                            ; [03] $2EDD4
    dc.l    azul_a_estado_26                            ; [04] $2EDD4
    dc.l    azul_a_estado_26                            ; [05] $2EDD4
    dc.l    azul_a_estado_32                            ; [06] $2EE3A
tabela_de_alcance_dos_golpes_azul_a:            ; 2F0DE
    dc.l    azul_a_estado_33                            ; [00] $2F3A8
    dc.l    azul_a_estado_33                            ; [01] $2F3A8
    dc.l    azul_a_estado_33                            ; [02] $2F3A8
    dc.l    azul_a_estado_33                            ; [03] $2F3A8
    dc.l    azul_a_estado_33                            ; [04] $2F3A8
    dc.l    azul_a_estado_33                            ; [05] $2F3A8
    dc.l    azul_a_estado_33                            ; [06] $2F3A8
tabela_de_golpes_azul_a:            ; 2F0FA
    dc.l    azul_a_estado_40                            ; [00] $2EC0C
    dc.l    azul_a_estado_40                            ; [01] $2EC0C
    dc.l    azul_a_estado_40                            ; [02] $2EC0C
    dc.l    azul_a_estado_40                            ; [03] $2EC0C
    dc.l    azul_a_estado_40                            ; [04] $2EC0C
    dc.l    azul_a_estado_40                            ; [05] $2EC0C
    dc.l    azul_a_estado_40                            ; [06] $2EC0C
    dc.w    $0000,$00FF,$0000,$0000                     ; 2F116

script_2F11E:                    ; 2F11E  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur  30  flags 1  dx   -6  dy    0  quadro  625   caixa [-6, 18, -60, 0]
    dc.b    $1E,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71
    dc.w    $8126,$0EE8,$0000,$00FF,$0000,$0000         ; 2F12C

script_2F138:                    ; 2F138  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   6  flags 1  dx   10  dy   11  quadro  613   caixa [-22, 2, -71, -11]
    ; dur   6  flags 1  dx    9  dy   12  quadro  614   caixa [-21, 3, -72, -12]
    ; dur   6  flags 1  dx    6  dy    2  quadro  615   caixa [-18, 6, -62, -2]
    ; dur   6  flags 1  dx    7  dy    3  quadro  616   caixa [-19, 5, -63, -3]
    dc.b    $06,$01,$00,$0A,$00,$0B,$EA,$02,$B9,$F5,$02,$65
    dc.b    $06,$01,$00,$09,$00,$0C,$EB,$03,$B8,$F4,$02,$66
    dc.b    $06,$01,$00,$06,$00,$02,$EE,$06,$C2,$FE,$02,$67
    dc.b    $06,$01,$00,$07,$00,$03,$ED,$05,$C1,$FD,$02,$68
    dc.w    $8121,$FEE8,$8121,$FFE8,$8121,$02F1,$8121,$01F1; 2F16A
    dc.w    $0000,$00FF,$0000,$0000                     ; 2F17A

script_2F182:                    ; 2F182  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   6  flags 1  dx    7  dy    3  quadro  616   caixa [-19, 5, -63, -3]
    ; dur   6  flags 1  dx    6  dy    2  quadro  615   caixa [-18, 6, -62, -2]
    ; dur   6  flags 1  dx    9  dy   12  quadro  614   caixa [-21, 3, -72, -12]
    ; dur   6  flags 1  dx   10  dy   11  quadro  613   caixa [-22, 2, -71, -11]
    dc.b    $06,$01,$00,$07,$00,$03,$ED,$05,$C1,$FD,$02,$68
    dc.b    $06,$01,$00,$06,$00,$02,$EE,$06,$C2,$FE,$02,$67
    dc.b    $06,$01,$00,$09,$00,$0C,$EB,$03,$B8,$F4,$02,$66
    dc.b    $06,$01,$00,$0A,$00,$0B,$EA,$02,$B9,$F5,$02,$65
    dc.w    $8121,$01F1,$8121,$02F1,$8121,$FFE8,$8121,$FEE8; 2F1B4
    dc.w    $0000,$00FF,$0000,$0000                     ; 2F1C4

script_2F1CC:                    ; 2F1CC  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   4  flags 1  dx   10  dy   11  quadro  613   caixa [-22, 2, -71, -11]
    ; dur   4  flags 1  dx    9  dy   12  quadro  614   caixa [-21, 3, -72, -12]
    ; dur   4  flags 1  dx    6  dy    2  quadro  615   caixa [-18, 6, -62, -2]
    ; dur   4  flags 1  dx    7  dy    3  quadro  616   caixa [-19, 5, -63, -3]
    dc.b    $04,$01,$00,$0A,$00,$0B,$EA,$02,$B9,$F5,$02,$65
    dc.b    $04,$01,$00,$09,$00,$0C,$EB,$03,$B8,$F4,$02,$66
    dc.b    $04,$01,$00,$06,$00,$02,$EE,$06,$C2,$FE,$02,$67
    dc.b    $04,$01,$00,$07,$00,$03,$ED,$05,$C1,$FD,$02,$68
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2F1FE

script_2F208:                    ; 2F208  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   6  flags 1  dx   -5  dy    0  quadro  617   caixa [-7, 17, -60, 0]
    ; dur   6  flags 1  dx   -6  dy    5  quadro  618   caixa [-6, 18, -65, -5]
    ; dur   6  flags 1  dx    4  dy    3  quadro  619   caixa [-16, 8, -63, -3]
    ; dur   6  flags 1  dx   -4  dy    3  quadro  620   caixa [-8, 16, -63, -3]
    dc.b    $06,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$69
    dc.b    $06,$01,$FF,$FA,$00,$05,$FA,$12,$BF,$FB,$02,$6A
    dc.b    $06,$01,$00,$04,$00,$03,$F0,$08,$C1,$FD,$02,$6B
    dc.b    $06,$01,$FF,$FC,$00,$03,$F8,$10,$C1,$FD,$02,$6C
    dc.w    $8122,$0BEE,$8122,$0CEA,$8122,$02EB,$8122,$0AEC; 2F23A
    dc.w    $0000,$00FF,$0000,$0000                     ; 2F24A

script_2F252:                    ; 2F252  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   6  flags 1  dx   -4  dy    3  quadro  620   caixa [-8, 16, -63, -3]
    ; dur   6  flags 1  dx    4  dy    3  quadro  619   caixa [-16, 8, -63, -3]
    ; dur   6  flags 1  dx   -6  dy    5  quadro  618   caixa [-6, 18, -65, -5]
    ; dur   6  flags 1  dx   -5  dy    0  quadro  617   caixa [-7, 17, -60, 0]
    dc.b    $06,$01,$FF,$FC,$00,$03,$F8,$10,$C1,$FD,$02,$6C
    dc.b    $06,$01,$00,$04,$00,$03,$F0,$08,$C1,$FD,$02,$6B
    dc.b    $06,$01,$FF,$FA,$00,$05,$FA,$12,$BF,$FB,$02,$6A
    dc.b    $06,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$69
    dc.w    $8122,$0AEC,$8122,$02EB,$8122,$0CEA,$8122,$0BEE; 2F284
    dc.w    $0000,$00FF,$0000,$0000                     ; 2F294

script_2F29C:                    ; 2F29C  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   4  flags 1  dx   -5  dy    0  quadro  617   caixa [-7, 17, -60, 0]
    ; dur   4  flags 1  dx   -6  dy    5  quadro  618   caixa [-6, 18, -65, -5]
    ; dur   4  flags 1  dx    4  dy    3  quadro  619   caixa [-16, 8, -63, -3]
    ; dur   4  flags 1  dx   -4  dy    3  quadro  620   caixa [-8, 16, -63, -3]
    dc.b    $04,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$69
    dc.b    $04,$01,$FF,$FA,$00,$05,$FA,$12,$BF,$FB,$02,$6A
    dc.b    $04,$01,$00,$04,$00,$03,$F0,$08,$C1,$FD,$02,$6B
    dc.b    $04,$01,$FF,$FC,$00,$03,$F8,$10,$C1,$FD,$02,$6C
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2F2CE

script_2F2D8:                    ; 2F2D8  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   6  flags 1  dx    2  dy    0  quadro  621   caixa [-14, 10, -60, 0]
    ; dur   6  flags 1  dx   -5  dy    0  quadro  622   caixa [-7, 17, -60, 0]
    ; dur   6  flags 1  dx   -2  dy   -2  quadro  623   caixa [-10, 14, -58, 2]
    ; dur   6  flags 1  dx   -5  dy   -2  quadro  624   caixa [-7, 17, -58, 2]
    dc.b    $06,$01,$00,$02,$00,$00,$F2,$0A,$C4,$00,$02,$6D
    dc.b    $06,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$6E
    dc.b    $06,$01,$FF,$FE,$FF,$FE,$F6,$0E,$C6,$02,$02,$6F
    dc.b    $06,$01,$FF,$FB,$FF,$FE,$F9,$11,$C6,$02,$02,$70
    dc.w    $8123,$07EC,$8123,$0EEA,$8123,$0BEE,$8123,$0EEC; 2F30A
    dc.w    $0000,$00FF,$0000,$0000                     ; 2F31A

script_2F322:                    ; 2F322  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   4  flags 1  dx    2  dy    0  quadro  621   caixa [-14, 10, -60, 0]
    ; dur   4  flags 1  dx   -5  dy    0  quadro  622   caixa [-7, 17, -60, 0]
    ; dur   4  flags 1  dx   -2  dy   -2  quadro  623   caixa [-10, 14, -58, 2]
    ; dur   4  flags 1  dx   -5  dy   -2  quadro  624   caixa [-7, 17, -58, 2]
    dc.b    $04,$01,$00,$02,$00,$00,$F2,$0A,$C4,$00,$02,$6D
    dc.b    $04,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$6E
    dc.b    $04,$01,$FF,$FE,$FF,$FE,$F6,$0E,$C6,$02,$02,$6F
    dc.b    $04,$01,$FF,$FB,$FF,$FE,$F9,$11,$C6,$02,$02,$70
    dc.w    $8123,$07EC,$8123,$0EEA,$8123,$0BEE,$8123,$0EEC; 2F354
    dc.w    $0000,$00FF,$0000,$0000                     ; 2F364

script_2F36C:                    ; 2F36C  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   4  flags 1  dx    2  dy    0  quadro  621   caixa [-14, 10, -60, 0]
    ; dur   4  flags 1  dx   -5  dy    0  quadro  622   caixa [-7, 17, -60, 0]
    ; dur   4  flags 1  dx   -2  dy   -2  quadro  623   caixa [-10, 14, -58, 2]
    ; dur   4  flags 1  dx   -5  dy   -2  quadro  624   caixa [-7, 17, -58, 2]
    dc.b    $04,$01,$00,$02,$00,$00,$F2,$0A,$C4,$00,$02,$6D
    dc.b    $04,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$6E
    dc.b    $04,$01,$FF,$FE,$FF,$FE,$F6,$0E,$C6,$02,$02,$6F
    dc.b    $04,$01,$FF,$FB,$FF,$FE,$F9,$11,$C6,$02,$02,$70
    dc.w    $FFFF,$0508,$0005,$3060,$E8FE               ; 2F39E

azul_a_estado_33:                    ; 2F3A8  script de 12 bytes por passo, 7 passos
    dc.w    7
    ; dur   8  flags 1  dx   -6  dy    0  quadro  625   caixa [-6, 18, -60, 0]
    ; dur   8  flags 1  dx   -6  dy    0  quadro  625   caixa [-6, 18, -60, 0]
    ; dur   8  flags 1  dx   -4  dy    0  quadro  629   caixa [-8, 16, -60, 0]
    ; dur  16  flags 1  dx   -4  dy    0  quadro  630   caixa [-8, 16, -60, 0]
    ; dur   4  flags 1  dx   -2  dy    0  quadro  631   caixa [-10, 14, -60, 0]
    ; dur  26  flags 1  dx   -2  dy    0  quadro  631   caixa [-10, 14, -60, 0]
    ; dur   2  flags 1  dx   -6  dy    0  quadro  625   caixa [-6, 18, -60, 0]
    dc.b    $08,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71
    dc.b    $08,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71
    dc.b    $08,$01,$FF,$FC,$00,$00,$F8,$10,$C4,$00,$02,$75
    dc.b    $10,$01,$FF,$FC,$00,$00,$F8,$10,$C4,$00,$02,$76
    dc.b    $04,$01,$FF,$FE,$00,$00,$F6,$0E,$C4,$00,$02,$77
    dc.b    $1A,$01,$FF,$FE,$00,$00,$F6,$0E,$C4,$00,$02,$77
    dc.b    $02,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71
    dc.w    $8126,$0EE8,$8126,$0EE8,$8126,$0BE8,$8126,$0BE7; 2F3FE
    dc.w    $8126,$0BE9,$8126,$0BE9,$8126,$0EE8,$0000,$00FF; 2F40E
    dc.w    $0000,$0000                                 ; 2F41E

script_2F422:                    ; 2F422  script de 12 bytes por passo, 9 passos
    dc.w    9
    ; dur   4  flags 1  dx   59  dy  -24  quadro  639   caixa [-59, -59, 24, 24]
    ; dur   2  flags 1  dx   52  dy  -38  quadro  638   caixa [-52, -52, 38, 38]
    ; dur   2  flags 1  dx   59  dy  -24  quadro  639   caixa [-59, -59, 24, 24]
    ; dur   4  flags 1  dx   75  dy   -2  quadro  640   caixa [-75, -75, 2, 2]
    ; dur   4  flags 1  dx   75  dy   -3  quadro  641   caixa [-75, -75, 3, 3]
    ; dur   4  flags 1  dx   75  dy   -4  quadro  642   caixa [-75, -75, 4, 4]
    ; dur   4  flags 1  dx   75  dy   -2  quadro  640   caixa [-75, -75, 2, 2]
    ; dur   4  flags 1  dx   75  dy   -3  quadro  641   caixa [-75, -75, 3, 3]
    ; dur   4  flags 1  dx   75  dy   -4  quadro  642   caixa [-75, -75, 4, 4]
    dc.b    $04,$01,$00,$3B,$FF,$E8,$C5,$C5,$18,$18,$02,$7F
    dc.b    $02,$01,$00,$34,$FF,$DA,$CC,$CC,$26,$26,$02,$7E
    dc.b    $02,$01,$00,$3B,$FF,$E8,$C5,$C5,$18,$18,$02,$7F
    dc.b    $04,$01,$00,$4B,$FF,$FE,$B5,$B5,$02,$02,$02,$80
    dc.b    $04,$01,$00,$4B,$FF,$FD,$B5,$B5,$03,$03,$02,$81
    dc.b    $04,$01,$00,$4B,$FF,$FC,$B5,$B5,$04,$04,$02,$82
    dc.b    $04,$01,$00,$4B,$FF,$FE,$B5,$B5,$02,$02,$02,$80
    dc.b    $04,$01,$00,$4B,$FF,$FD,$B5,$B5,$03,$03,$02,$81
    dc.b    $04,$01,$00,$4B,$FF,$FC,$B5,$B5,$04,$04,$02,$82
    dc.w    $FFFF,$0504,$0000,$0034,$D0F0               ; 2F490

script_2F49A:                    ; 2F49A  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur 255  flags 1  dx    0  dy   -4  quadro  636   caixa [-12, 12, -56, 4]
    dc.b    $FF,$01,$00,$00,$FF,$FC,$F4,$0C,$C8,$04,$02,$7C
    dc.w    $8126,$09EC,$0000,$00FF,$0000,$0000         ; 2F4A8

script_2F4B4:                    ; 2F4B4  script de 12 bytes por passo, 5 passos
    dc.w    5
    ; dur   4  flags 1  dx   13  dy    0  quadro  634   caixa [-25, -1, -60, 0]
    ; dur   2  flags 1  dx   13  dy    0  quadro  634   caixa [-25, -1, -60, 0]
    ; dur  60  flags 1  dx   13  dy    0  quadro  634   caixa [-25, -1, -60, 0]
    ; dur  60  flags 1  dx    2  dy    0  quadro  635   caixa [-14, 10, -60, 0]
    ; dur   2  flags 1  dx   13  dy    0  quadro  634   caixa [-25, -1, -60, 0]
    dc.b    $04,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A
    dc.b    $02,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A
    dc.b    $3C,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A
    dc.b    $3C,$01,$00,$02,$00,$00,$F2,$0A,$C4,$00,$02,$7B
    dc.b    $02,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A
    dc.w    $8124,$F9E4,$8124,$F9E4,$8124,$F9E4,$8124,$03E2; 2F4F2
    dc.w    $8124,$F9E4,$0000,$00FF,$0000,$0000         ; 2F502

script_2F50E:                    ; 2F50E  script de 12 bytes por passo, 5 passos
    dc.w    5
    ; dur   4  flags 1  dx   13  dy    0  quadro  634   caixa [-25, -1, -60, 0]
    ; dur   2  flags 1  dx   13  dy    0  quadro  634   caixa [-25, -1, -60, 0]
    ; dur  60  flags 1  dx   13  dy    0  quadro  634   caixa [-25, -1, -60, 0]
    ; dur  60  flags 1  dx    2  dy    0  quadro  635   caixa [-14, 10, -60, 0]
    ; dur   2  flags 1  dx   13  dy    0  quadro  634   caixa [-25, -1, -60, 0]
    dc.b    $04,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A
    dc.b    $02,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A
    dc.b    $3C,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A
    dc.b    $3C,$01,$00,$02,$00,$00,$F2,$0A,$C4,$00,$02,$7B
    dc.b    $02,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2F54C

script_2F556:                    ; 2F556  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur  30  flags 1  dx   -6  dy    0  quadro  625   caixa [-6, 18, -60, 0]
    ; dur   4  flags 1  dx   -6  dy    0  quadro  625   caixa [-6, 18, -60, 0]
    ; dur   4  flags 1  dx   -4  dy    0  quadro  632   caixa [-8, 16, -60, 0]
    ; dur   4  flags 1  dx   -6  dy    0  quadro  633   caixa [-6, 18, -60, 0]
    ; dur   8  flags 1  dx   -6  dy    0  quadro  633   caixa [-6, 18, -60, 0]
    ; dur  12  flags 1  dx   -4  dy    0  quadro  632   caixa [-8, 16, -60, 0]
    dc.b    $1E,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71
    dc.b    $04,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71
    dc.b    $04,$01,$FF,$FC,$00,$00,$F8,$10,$C4,$00,$02,$78
    dc.b    $04,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$79
    dc.b    $08,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$79
    dc.b    $0C,$01,$FF,$FC,$00,$00,$F8,$10,$C4,$00,$02,$78
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2F5A0

script_2F5AA:                    ; 2F5AA  script de 12 bytes por passo, 3 passos
    dc.w    3
    ; dur  10  flags 1  dx   -6  dy    0  quadro  625   caixa [-6, 18, -60, 0]
    ; dur   8  flags 1  dx    5  dy    0  quadro  637   caixa [-5, -5, 40, 40]
    ; dur   8  flags 1  dx    5  dy    0  quadro  637   caixa [-5, -5, 40, 40]
    dc.b    $0A,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71
    dc.b    $08,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D
    dc.b    $08,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D
    dc.w    $8126,$0EE8,$8129,$F400,$812A,$0200,$0000,$00FF; 2F5D0
    dc.w    $0000,$0000                                 ; 2F5E0

script_2F5E4:                    ; 2F5E4  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur   8  flags 1  dx    5  dy    0  quadro  637   caixa [-5, -5, 40, 40]
    dc.b    $08,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D
    dc.w    $FFFF,$4E71,$4E71,$7063,$1D7C,$0010,$00F0,$612C; 2F5F2
    dc.w    $1D7C,$0010,$00BF,$4E75                     ; 2F602

; --------------------------------------------------------------------------------
cria_objeto_2F60A:
    moveq   #$64, d0                                ; 2F60A  7064
    move.b  #$10, $f0(a6)                           ; 2F60C  1d7c001000f0  acoplado.energia
    bsr.b   sub_2F62E                               ; 2F612  611a
    move.b  #$11, $bf(a6)                           ; 2F614  1d7c001100bf  acoplado.variante
    rts                                             ; 2F61A  4e75

; --------------------------------------------------------------------------------
cria_objeto_2F61C:
    moveq   #$65, d0                                ; 2F61C  7065
    move.b  #$10, $f0(a6)                           ; 2F61E  1d7c001000f0  acoplado.energia
    bsr.b   sub_2F62E                               ; 2F624  6108
    move.b  #$12, $bf(a6)                           ; 2F626  1d7c001200bf  acoplado.variante
    rts                                             ; 2F62C  4e75

; --------------------------------------------------------------------------------
sub_2F62E:
    move.w  d0, -(a7)                               ; 2F62E  3f00
    lea.l   $2f678(pc), a0                          ; 2F630  41fa0046  dragao_azul_b
    move.l  a0, $2(a6)                              ; 2F634  2d480002  manipulador
    lea.l   $301d0(pc), a0                          ; 2F638  41fa0b96  script_301D0
    move.l  a0, $28(a6)                             ; 2F63C  2d480028  script
    move.w  #$f40c, $52(a6)                         ; 2F640  3d7cf40c0052
    move.b  #$43, $b(a6)                            ; 2F646  1d7c0043000b  paleta
    move.b  #$1, $24(a6)                            ; 2F64C  1d7c00010024  duracao_do_passo
    move.b  #$20, $70(a6)                           ; 2F652  1d7c00200070  energia
    move.b  #$10, $73(a6)                           ; 2F658  1d7c00100073  golpes_que_da
    move.b  #$30, $72(a6)                           ; 2F65E  1d7c00300072  golpes_que_recebe
    jsr     aloca_paleta                            ; 2F664  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    jsr     sub_0C174                               ; 2F66A  4eb90000c174
    move.w  (a7)+, d0                               ; 2F670  301f
    jmp     monta_cavaleiro                         ; 2F672  4ef90000af12

; --------------------------------------------------------------------------------
; Manipulador de objeto.
dragao_azul_b:
    tst.b   $ec9f.w                                 ; 2F678  4a38ec9f  magia_em_curso
    beq.b   loc_2F684                               ; 2F67C  6706
    jmp     sub_0A8A0                               ; 2F67E  4ef90000a8a0
loc_2F684:
    tst.b   $64(a6)                                 ; 2F684  4a2e0064  espera
    beq.b   loc_2F6A6                               ; 2F688  671c
    subq.b  #$1, $64(a6)                            ; 2F68A  532e0064  espera
    move.b  $58(a6), d0                             ; 2F68E  102e0058  colisao
    andi.b  #$c0, d0                                ; 2F692  020000c0
    bne.b   loc_2F6A6                               ; 2F696  660e
    cmpi.b  #$8, $64(a6)                            ; 2F698  0c2e00080064  espera
    bcs.b   loc_2F6A6                               ; 2F69E  6506
    move.b  #$7, $64(a6)                            ; 2F6A0  1d7c00070064  espera
loc_2F6A6:
    bclr.b  #$2, $0(a6)                             ; 2F6A6  08ae00020000  flags
    beq.b   loc_2F6C2                               ; 2F6AC  6714
    jmp     sub_0CBD8                               ; 2F6AE  4ef90000cbd8

; --------------------------------------------------------------------------------
sub_2F6B4:
    bsr.w   sub_2FDF2                               ; 2F6B4  6100073c
    move.b  $8b(a6), d0                             ; 2F6B8  102e008b  acoplado.paleta
    jsr     monta_cavaleiro                         ; 2F6BC  4eb90000af12  Mostra o cavaleiro sobre a montaria.
loc_2F6C2:
    jsr     restaura_posicao                        ; 2F6C2  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    jsr     ia_sorteia_temperamento                 ; 2F6C8  4eb900018c76  A cada 128 quadros troca +$3D.
    addq.w  #$1, $26(a6)                            ; 2F6CE  526e0026  temporizador
    bclr.b  #$7, $d(a6)                             ; 2F6D2  08ae0007000d
    tst.b   $79(a6)                                 ; 2F6D8  4a2e0079  golpe_recebido
    beq.b   loc_2F704                               ; 2F6DC  6726
    tst.b   $7b(a6)                                 ; 2F6DE  4a2e007b  vulnerabilidade
    bpl.b   loc_2F6EE                               ; 2F6E2  6a0a
    clr.b   $79(a6)                                 ; 2F6E4  422e0079  golpe_recebido
    clr.b   $7a(a6)                                 ; 2F6E8  422e007a
    bra.b   loc_2F704                               ; 2F6EC  6016
loc_2F6EE:
    lea.l   $30174(pc), a0                          ; 2F6EE  41fa0a84  tabela_de_reacoes_azul_b
    moveq   #$0, d0                                 ; 2F6F2  7000
    move.b  $79(a6), d0                             ; 2F6F4  102e0079  golpe_recebido
    subq.w  #$1, d0                                 ; 2F6F8  5340
    add.w   d0, d0                                  ; 2F6FA  d040
    add.w   d0, d0                                  ; 2F6FC  d040
    movea.l (a0, d0.w), a0                          ; 2F6FE  20700000
    jsr     (a0)                                    ; 2F702  4e90
loc_2F704:
    btst.b  #$3, $0(a6)                             ; 2F704  082e00030000  flags
    bne.b   loc_2F748                               ; 2F70A  663c
    cmpi.b  #$c, $22(a6)                            ; 2F70C  0c2e000c0022  estado
    bne.b   loc_2F718                               ; 2F712  6604
    addq.w  #$8, $26(a6)                            ; 2F714  506e0026  temporizador
loc_2F718:
    cmpi.b  #$d, $22(a6)                            ; 2F718  0c2e000d0022  estado
    beq.b   loc_2F744                               ; 2F71E  6724
    cmpi.b  #$e, $22(a6)                            ; 2F720  0c2e000e0022  estado
    beq.b   loc_2F748                               ; 2F726  6720
    cmpi.w  #$1500, $54(a6)                         ; 2F728  0c6e15000054  altura_do_chao
    bcs.b   loc_2F748                               ; 2F72E  6518
    cmpi.w  #$1400, $18(a6)                         ; 2F730  0c6e14000018  y
    bcs.b   loc_2F748                               ; 2F736  6510
    subq.w  #$1, $ed5a.w                            ; 2F738  5378ed5a  inimigos_vivos
    moveq   #$2, d1                                 ; 2F73C  7202
    jsr     ia_perde_registro                       ; 2F73E  4eb9000195b2  Libera o registro e conta a derrota.
loc_2F744:
    bsr.w   sub_30034                               ; 2F744  610008ee
loc_2F748:
    moveq   #$0, d6                                 ; 2F748  7c00
    moveq   #$0, d7                                 ; 2F74A  7e00
    movea.w $38(a6), a4                             ; 2F74C  386e0038  registro_de_ia
    lea.l   $3010c(pc), a0                          ; 2F750  41fa09ba  tabela_de_estados_azul_b
    moveq   #$0, d0                                 ; 2F754  7000
    move.b  $22(a6), d0                             ; 2F756  102e0022  estado
    add.w   d0, d0                                  ; 2F75A  d040
    add.w   d0, d0                                  ; 2F75C  d040
    movea.l (a0, d0.w), a0                          ; 2F75E  20700000
    jmp     (a0)                                    ; 2F762  4ed0
loc_2F764:
    move.b  #$0, $22(a6)                            ; 2F764  1d7c00000022  estado
    lea.l   $301d0(pc), a0                          ; 2F76A  41fa0a64  script_301D0
    move.l  a0, $28(a6)                             ; 2F76E  2d480028  script
    clr.b   $23(a6)                                 ; 2F772  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 2F776  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 2F77C  7000
    move.w  d0, $40(a6)                             ; 2F77E  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 2F782  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 2F786  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 2F78A  3d40004a  alvo_vel_z

; --------------------------------------------------------------------------------
azul_b_estado_00:
    tst.w   $74(a6)                                 ; 2F78E  4a6e0074  parametro_de_aparicao
    beq.b   loc_2F7BA                               ; 2F792  6726
    cmpi.w  #$1000, $74(a6)                         ; 2F794  0c6e10000074  parametro_de_aparicao
    bcs.b   loc_2F7AE                               ; 2F79A  6512
    move.w  $74(a6), d0                             ; 2F79C  302e0074  parametro_de_aparicao
    andi.w  #$f, d0                                 ; 2F7A0  0240000f
    cmp.w   $ed5a.w, d0                             ; 2F7A4  b078ed5a  inimigos_vivos
    bcc.b   loc_2F7B6                               ; 2F7A8  640c
    bra.w   loc_30050                               ; 2F7AA  600008a4
loc_2F7AE:
    subq.w  #$1, $74(a6)                            ; 2F7AE  536e0074  parametro_de_aparicao
    bra.w   loc_30050                               ; 2F7B2  6000089c
loc_2F7B6:
    clr.w   $74(a6)                                 ; 2F7B6  426e0074  parametro_de_aparicao
loc_2F7BA:
    bsr.w   azul_b_estado_25                        ; 2F7BA  61000588
    tst.w   d3                                      ; 2F7BE  4a43
    bpl.w   loc_2FD60                               ; 2F7C0  6a00059e
    tst.b   $1(a4)                                  ; 2F7C4  4a2c0001
    beq.w   loc_30050                               ; 2F7C8  67000886
loc_2F7CC:
    move.b  #$1, $22(a6)                            ; 2F7CC  1d7c00010022  estado
    clr.b   $23(a6)                                 ; 2F7D2  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 2F7D6  1d7c00010024  duracao_do_passo
    moveq   #$20, d0                                ; 2F7DC  7020
    move.w  d0, $42(a6)                             ; 2F7DE  3d400042  acel_x
    move.w  d0, $48(a6)                             ; 2F7E2  3d400048  acel_z

; --------------------------------------------------------------------------------
azul_b_estado_01:
    bsr.w   azul_b_estado_25                        ; 2F7E6  6100055c
    tst.w   d3                                      ; 2F7EA  4a43
    bpl.w   loc_2FD60                               ; 2F7EC  6a000572
    cmpi.b  #$1, $24(a6)                            ; 2F7F0  0c2e00010024  duracao_do_passo
    bne.w   loc_30050                               ; 2F7F6  66000858
    tst.b   $1(a4)                                  ; 2F7FA  4a2c0001
    beq.w   loc_2F764                               ; 2F7FE  6700ff64
    move.b  $8(a6), d0                              ; 2F802  102e0008  numero_do_slot
    lea.l   $c000.w, a5                             ; 2F806  4bf8c000  objetos
    move.w  #$ffc0, d7                              ; 2F80A  3e3cffc0
    cmp.b   $ed5c.w, d0                             ; 2F80E  b038ed5c  vaga_p1_esquerda
    beq.w   loc_2F8C6                               ; 2F812  670000b2
    move.w  #$40, d7                                ; 2F816  3e3c0040
    cmp.b   $ed5d.w, d0                             ; 2F81A  b038ed5d  vaga_p1_direita
    beq.w   loc_2F8C6                               ; 2F81E  670000a6
    lea.l   $c200.w, a5                             ; 2F822  4bf8c200  objeto_jogador2
    move.w  #$ffc0, d7                              ; 2F826  3e3cffc0
    cmp.b   $ed5e.w, d0                             ; 2F82A  b038ed5e  vaga_p2_esquerda
    beq.w   loc_2F8C6                               ; 2F82E  67000096
    move.w  #$40, d7                                ; 2F832  3e3c0040
    cmp.b   $ed5f.w, d0                             ; 2F836  b038ed5f  vaga_p2_direita
    beq.w   loc_2F8C6                               ; 2F83A  6700008a
    moveq   #$0, d7                                 ; 2F83E  7e00
    move.w  #$2, d0                                 ; 2F840  303c0002
    move.w  #$6, d3                                 ; 2F844  363c0006
    lea.l   $ed5c.w, a0                             ; 2F848  41f8ed5c  vaga_p1_esquerda
    lea.l   $c200.w, a3                             ; 2F84C  47f8c200  objeto_jogador2
    lea.l   $c000.w, a5                             ; 2F850  4bf8c000  objetos
    cmpi.b  #$2, $1(a4)                             ; 2F854  0c2c00020001
    beq.b   loc_2F870                               ; 2F85A  6714
    move.w  #$6, d0                                 ; 2F85C  303c0006
    move.w  #$2, d3                                 ; 2F860  363c0002
    lea.l   $ed5e.w, a0                             ; 2F864  41f8ed5e  vaga_p2_esquerda
    lea.l   $c000.w, a3                             ; 2F868  47f8c000  objetos
    lea.l   $c200.w, a5                             ; 2F86C  4bf8c200  objeto_jogador2
loc_2F870:
    tst.w   (a4, d0.w)                              ; 2F870  4a740000
    bmi.b   loc_2F87E                               ; 2F874  6b08
    tst.b   (a0)+                                   ; 2F876  4a18
    beq.b   loc_2F8C6                               ; 2F878  674c
    tst.b   (a0)+                                   ; 2F87A  4a18
    beq.b   loc_2F8C6                               ; 2F87C  6748
loc_2F87E:
    movea.l a3, a5                                  ; 2F87E  2a4b
    move.w  $2c(a5), d1                             ; 2F880  322d002c
    sub.w   $2c(a6), d1                             ; 2F884  926e002c  x_base
    move.w  $30(a5), d2                             ; 2F888  342d0030
    sub.w   $30(a6), d2                             ; 2F88C  946e0030  z_base
    move.l  (a4, d3.w), d0                          ; 2F890  20343000
    lea.l   $300b0(pc), a1                          ; 2F894  43fa081a
    moveq   #$0, d3                                 ; 2F898  7600
    move.b  $3d(a6), d3                             ; 2F89A  162e003d  temperamento
    add.w   d3, d3                                  ; 2F89E  d643
    add.b   $8(a6), d3                              ; 2F8A0  d62e0008  numero_do_slot
    andi.w  #$e, d3                                 ; 2F8A4  0243000e
    move.w  (a1, d3.w), d3                          ; 2F8A8  36313000
    sub.l   d0, d3                                  ; 2F8AC  9680
    bcs.b   loc_2F91A                               ; 2F8AE  656a
    neg.w   d1                                      ; 2F8B0  4441
    neg.w   d2                                      ; 2F8B2  4442
    cmpi.w  #$200, d3                               ; 2F8B4  0c430200
    bcc.b   loc_2F91A                               ; 2F8B8  6460
    clr.w   $44(a6)                                 ; 2F8BA  426e0044  alvo_vel_x
    clr.w   $4a(a6)                                 ; 2F8BE  426e004a  alvo_vel_z
    bra.w   loc_2F9BA                               ; 2F8C2  600000f6
loc_2F8C6:
    move.w  $2c(a5), d1                             ; 2F8C6  322d002c
    add.w   d7, d1                                  ; 2F8CA  d247
    sub.w   $2c(a6), d1                             ; 2F8CC  926e002c  x_base
    move.w  $30(a5), d2                             ; 2F8D0  342d0030
    sub.w   $30(a6), d2                             ; 2F8D4  946e0030  z_base
    move.w  d2, d3                                  ; 2F8D8  3602
    bpl.b   loc_2F8DE                               ; 2F8DA  6a02
    neg.w   d3                                      ; 2F8DC  4443
loc_2F8DE:
    cmpi.w  #$3, d3                                 ; 2F8DE  0c430003
    bcc.b   loc_2F91A                               ; 2F8E2  6436
    tst.w   d7                                      ; 2F8E4  4a47
    beq.b   loc_2F91A                               ; 2F8E6  6732
    bpl.b   loc_2F8F0                               ; 2F8E8  6a06
    move.w  d1, d3                                  ; 2F8EA  3601
    bmi.b   loc_2F91A                               ; 2F8EC  6b2c
    bra.b   loc_2F8F6                               ; 2F8EE  6006
loc_2F8F0:
    move.w  d1, d3                                  ; 2F8F0  3601
    bpl.b   loc_2F91A                               ; 2F8F2  6a26
    neg.w   d3                                      ; 2F8F4  4443
loc_2F8F6:
    cmpi.w  #$50, d3                                ; 2F8F6  0c430050
    bcs.b   loc_2F91A                               ; 2F8FA  651e
    tst.b   $64(a6)                                 ; 2F8FC  4a2e0064  espera
    bne.b   loc_2F91A                               ; 2F900  6618
    move.w  $ed32.w, d4                             ; 2F902  3838ed32  camera_x
    addi.w  #$a0, d4                                ; 2F906  064400a0
    sub.w   $2c(a6), d4                             ; 2F90A  986e002c  x_base
    bpl.b   loc_2F912                               ; 2F90E  6a02
    neg.w   d4                                      ; 2F910  4444
loc_2F912:
    cmpi.w  #$80, d4                                ; 2F912  0c440080
    bcs.w   loc_2FA96                               ; 2F916  6500017e
loc_2F91A:
    moveq   #$0, d6                                 ; 2F91A  7c00
    tst.w   d7                                      ; 2F91C  4a47
    bmi.b   loc_2F926                               ; 2F91E  6b06
    bne.b   loc_2F932                               ; 2F920  6610
    tst.w   d1                                      ; 2F922  4a41
    bpl.b   loc_2F932                               ; 2F924  6a0c
loc_2F926:
    bsr.b   sub_2F942                               ; 2F926  611a
    tst.w   d0                                      ; 2F928  4a40
    bmi.w   loc_2FA80                               ; 2F92A  6b000154
    bra.w   loc_2F9BA                               ; 2F92E  6000008a
loc_2F932:
    neg.w   d1                                      ; 2F932  4441
    bsr.b   sub_2F942                               ; 2F934  610c
    tst.w   d0                                      ; 2F936  4a40
    bmi.w   loc_2FA80                               ; 2F938  6b000146
    neg.w   $44(a6)                                 ; 2F93C  446e0044  alvo_vel_x
    bra.b   loc_2F9BA                               ; 2F940  6078

; --------------------------------------------------------------------------------
sub_2F942:
    tst.w   d1                                      ; 2F942  4a41
    bpl.b   sub_2F988                               ; 2F944  6a42
    tst.b   $64(a6)                                 ; 2F946  4a2e0064  espera
    beq.b   loc_2F956                               ; 2F94A  670a
    bsr.w   sub_2F988                               ; 2F94C  6100003a
    neg.w   $44(a6)                                 ; 2F950  446e0044  alvo_vel_x
    rts                                             ; 2F954  4e75
loc_2F956:
    neg.w   d1                                      ; 2F956  4441
    cmpi.w  #$10, d1                                ; 2F958  0c410010
    bcc.b   loc_2F968                               ; 2F95C  640a
    tst.w   d2                                      ; 2F95E  4a42
    beq.b   sub_2F988                               ; 2F960  6726
    bset.b  #$1, d6                                 ; 2F962  08c60001
    bra.b   loc_2F98C                               ; 2F966  6024
loc_2F968:
    bset.b  #$1, d6                                 ; 2F968  08c60001
    move.w  d2, d3                                  ; 2F96C  3602
    bpl.b   loc_2F972                               ; 2F96E  6a02
    neg.w   d3                                      ; 2F970  4443
loc_2F972:
    cmpi.w  #$10, d3                                ; 2F972  0c430010
    bcs.b   loc_2F984                               ; 2F976  650c
    tst.b   d7                                      ; 2F978  4a07
    beq.b   loc_2F99C                               ; 2F97A  6720
    cmpi.w  #$50, d1                                ; 2F97C  0c410050
    bcc.b   loc_2F9B6                               ; 2F980  6434
    bra.b   loc_2F99C                               ; 2F982  6018
loc_2F984:
    neg.w   d2                                      ; 2F984  4442
    bra.b   loc_2F990                               ; 2F986  6008

; --------------------------------------------------------------------------------
sub_2F988:
    bset.b  #$0, d6                                 ; 2F988  08c60000
loc_2F98C:
    tst.w   d2                                      ; 2F98C  4a42
    beq.b   loc_2F99C                               ; 2F98E  670c
loc_2F990:
    bpl.b   loc_2F998                               ; 2F990  6a06
    bset.b  #$2, d6                                 ; 2F992  08c60002
    bra.b   loc_2F99C                               ; 2F996  6004
loc_2F998:
    bset.b  #$3, d6                                 ; 2F998  08c60003
loc_2F99C:
    lea.l   $300cc(pc), a0                          ; 2F99C  41fa072e
    andi.w  #$f, d6                                 ; 2F9A0  0246000f
    add.w   d6, d6                                  ; 2F9A4  dc46
    add.w   d6, d6                                  ; 2F9A6  dc46
    adda.w  d6, a0                                  ; 2F9A8  d0c6
    move.w  (a0)+, $44(a6)                          ; 2F9AA  3d580044  alvo_vel_x
    move.w  (a0)+, $4a(a6)                          ; 2F9AE  3d58004a  alvo_vel_z
    moveq   #$0, d0                                 ; 2F9B2  7000
    rts                                             ; 2F9B4  4e75
loc_2F9B6:
    moveq   #$ff, d0                                ; 2F9B6  70ff
    rts                                             ; 2F9B8  4e75
loc_2F9BA:
    move.b  $58(a6), d0                             ; 2F9BA  102e0058  colisao
    andi.w  #$c0, d0                                ; 2F9BE  024000c0
    beq.b   loc_2F9DE                               ; 2F9C2  671a
    move.w  $40(a6), d1                             ; 2F9C4  322e0040  vel_x
    btst.b  #$6, d0                                 ; 2F9C8  08000006
    bne.b   loc_2F9D0                               ; 2F9CC  6602
    neg.w   d1                                      ; 2F9CE  4441
loc_2F9D0:
    tst.w   d1                                      ; 2F9D0  4a41
    bmi.b   loc_2F9DE                               ; 2F9D2  6b0a
    cmpi.w  #$41, $66(a6)                           ; 2F9D4  0c6e00410066  altura_do_degrau
    bcs.w   loc_2FBA4                               ; 2F9DA  650001c8
loc_2F9DE:
    moveq   #$0, d1                                 ; 2F9DE  7200
    move.w  $2c(a5), d0                             ; 2F9E0  302d002c
    sub.w   $2c(a6), d0                             ; 2F9E4  906e002c  x_base
    beq.b   loc_2FA0C                               ; 2F9E8  6722
    tst.w   d0                                      ; 2F9EA  4a40
    bpl.b   loc_2F9FE                               ; 2F9EC  6a10
    bset.b  #$7, $c(a6)                             ; 2F9EE  08ee0007000c  direcao(b7)/costas(b4)
    tst.w   $44(a6)                                 ; 2F9F4  4a6e0044  alvo_vel_x
    bmi.b   loc_2FA0C                               ; 2F9F8  6b12
    moveq   #$1, d1                                 ; 2F9FA  7201
    bra.b   loc_2FA0C                               ; 2F9FC  600e
loc_2F9FE:
    bclr.b  #$7, $c(a6)                             ; 2F9FE  08ae0007000c  direcao(b7)/costas(b4)
    tst.w   $44(a6)                                 ; 2FA04  4a6e0044  alvo_vel_x
    bpl.b   loc_2FA0C                               ; 2FA08  6a02
    moveq   #$1, d1                                 ; 2FA0A  7201
loc_2FA0C:
    bset.b  #$4, $c(a6)                             ; 2FA0C  08ee0004000c  direcao(b7)/costas(b4)
    move.w  $30(a5), d0                             ; 2FA12  302d0030
    addq.w  #$4, d0                                 ; 2FA16  5840
    sub.w   $30(a6), d0                             ; 2FA18  906e0030  z_base
    bpl.b   loc_2FA24                               ; 2FA1C  6a06
    bclr.b  #$4, $c(a6)                             ; 2FA1E  08ae0004000c  direcao(b7)/costas(b4)
loc_2FA24:
    btst.b  #$4, $c(a6)                             ; 2FA24  082e0004000c  direcao(b7)/costas(b4)
    beq.b   loc_2FA40                               ; 2FA2A  6714
    lea.l   $301ea(pc), a0                          ; 2FA2C  41fa07bc  script_301EA
    tst.w   $4a(a6)                                 ; 2FA30  4a6e004a  alvo_vel_z
    bmi.b   loc_2FA3A                               ; 2FA34  6b04
    tst.w   d1                                      ; 2FA36  4a41
    beq.b   loc_2FA52                               ; 2FA38  6718
loc_2FA3A:
    lea.l   $30234(pc), a0                          ; 2FA3A  41fa07f8  script_30234
    bra.b   loc_2FA52                               ; 2FA3E  6012
loc_2FA40:
    lea.l   $302ba(pc), a0                          ; 2FA40  41fa0878  script_302BA
    tst.w   $4a(a6)                                 ; 2FA44  4a6e004a  alvo_vel_z
    bpl.b   loc_2FA4E                               ; 2FA48  6a04
    tst.w   d1                                      ; 2FA4A  4a41
    beq.b   loc_2FA52                               ; 2FA4C  6704
loc_2FA4E:
    lea.l   $30304(pc), a0                          ; 2FA4E  41fa08b4  script_30304
loc_2FA52:
    cmp.b   $25(a6), d1                             ; 2FA52  b22e0025
    beq.b   loc_2FA60                               ; 2FA56  6708
    neg.b   $23(a6)                                 ; 2FA58  442e0023  passo_do_script
    addq.b  #$3, $23(a6)                            ; 2FA5C  562e0023  passo_do_script
loc_2FA60:
    move.b  d1, $25(a6)                             ; 2FA60  1d410025
    move.l  a0, $28(a6)                             ; 2FA64  2d480028  script
    tst.w   $44(a6)                                 ; 2FA68  4a6e0044  alvo_vel_x
    bne.w   loc_30050                               ; 2FA6C  660005e2
    tst.w   $4a(a6)                                 ; 2FA70  4a6e004a  alvo_vel_z
    bne.w   loc_30050                               ; 2FA74  660005da
    addq.b  #$1, $24(a6)                            ; 2FA78  522e0024  duracao_do_passo
    bra.w   loc_30050                               ; 2FA7C  600005d2
loc_2FA80:
    clr.b   $3c(a6)                                 ; 2FA80  422e003c
    move.w  #$20, d0                                ; 2FA84  303c0020
    neg.w   d7                                      ; 2FA88  4447
    move.w  #$300, $44(a6)                          ; 2FA8A  3d7c03000044  alvo_vel_x
    lea.l   $3038a(pc), a0                          ; 2FA90  41fa08f8  script_3038A
    bra.b   loc_2FAAA                               ; 2FA94  6014
loc_2FA96:
    move.b  #$1, $3c(a6)                            ; 2FA96  1d7c0001003c
    move.w  #$ffa0, d0                              ; 2FA9C  303cffa0
    move.w  #$400, $44(a6)                          ; 2FAA0  3d7c04000044  alvo_vel_x
    lea.l   $303d4(pc), a0                          ; 2FAA6  41fa092c  script_303D4
loc_2FAAA:
    move.l  a0, $28(a6)                             ; 2FAAA  2d480028  script
    bclr.b  #$7, $c(a6)                             ; 2FAAE  08ae0007000c  direcao(b7)/costas(b4)
    move.w  #$80, $42(a6)                           ; 2FAB4  3d7c00800042  acel_x
    tst.w   d7                                      ; 2FABA  4a47
    bmi.b   loc_2FACA                               ; 2FABC  6b0c
    bset.b  #$7, $c(a6)                             ; 2FABE  08ee0007000c  direcao(b7)/costas(b4)
    neg.w   $44(a6)                                 ; 2FAC4  446e0044  alvo_vel_x
    neg.w   d0                                      ; 2FAC8  4440
loc_2FACA:
    add.w   $2c(a5), d0                             ; 2FACA  d06d002c
    move.w  d0, $3a(a6)                             ; 2FACE  3d40003a
    move.b  #$2, $22(a6)                            ; 2FAD2  1d7c00020022  estado
    moveq   #$0, d0                                 ; 2FAD8  7000
    move.w  d0, $46(a6)                             ; 2FADA  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 2FADE  3d40004a  alvo_vel_z
    move.b  d0, $23(a6)                             ; 2FAE2  1d400023  passo_do_script
    move.b  #$1, $24(a6)                            ; 2FAE6  1d7c00010024  duracao_do_passo

; --------------------------------------------------------------------------------
azul_b_estado_02:
    move.w  $3a(a6), d0                             ; 2FAEC  302e003a
    sub.w   $2c(a6), d0                             ; 2FAF0  906e002c  x_base
    tst.w   $44(a6)                                 ; 2FAF4  4a6e0044  alvo_vel_x
    bmi.b   loc_2FB00                               ; 2FAF8  6b06
    tst.w   d0                                      ; 2FAFA  4a40
    bpl.b   loc_2FB04                               ; 2FAFC  6a06
    bra.b   loc_2FB24                               ; 2FAFE  6024
loc_2FB00:
    tst.w   d0                                      ; 2FB00  4a40
    bpl.b   loc_2FB24                               ; 2FB02  6a20
loc_2FB04:
    move.b  $58(a6), d0                             ; 2FB04  102e0058  colisao
    andi.w  #$c0, d0                                ; 2FB08  024000c0
    beq.w   loc_30050                               ; 2FB0C  67000542
    cmpi.w  #$41, $66(a6)                           ; 2FB10  0c6e00410066  altura_do_degrau
    bcs.w   loc_2FBA4                               ; 2FB16  6500008c
    move.b  #$1e, $64(a6)                           ; 2FB1A  1d7c001e0064  espera
    bra.w   loc_2F7CC                               ; 2FB20  6000fcaa
loc_2FB24:
    tst.b   $3c(a6)                                 ; 2FB24  4a2e003c
    bne.b   loc_2FB2E                               ; 2FB28  6604
    bra.w   loc_2F7CC                               ; 2FB2A  6000fca0
loc_2FB2E:
    move.b  #$3, $22(a6)                            ; 2FB2E  1d7c00030022  estado
    move.w  #$fd00, $4c(a6)                         ; 2FB34  3d7cfd00004c  vel_y
    clr.b   $23(a6)                                 ; 2FB3A  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 2FB3E  1d7c00010024  duracao_do_passo
    lea.l   $3054c(pc), a0                          ; 2FB44  41fa0a06  script_3054C
    move.l  a0, $28(a6)                             ; 2FB48  2d480028  script
    bclr.b  #$4, $58(a6)                            ; 2FB4C  08ae00040058  colisao
    clr.b   $25(a6)                                 ; 2FB52  422e0025

; --------------------------------------------------------------------------------
azul_b_estado_03:
    btst.b  #$4, $58(a6)                            ; 2FB56  082e00040058  colisao
    bne.b   loc_2FB86                               ; 2FB5C  6628
    tst.b   $25(a6)                                 ; 2FB5E  4a2e0025
    bne.b   loc_2FB7E                               ; 2FB62  661a
    move.b  $58(a6), d0                             ; 2FB64  102e0058  colisao
    andi.w  #$c0, d0                                ; 2FB68  024000c0
    bne.b   loc_2FB7E                               ; 2FB6C  6610
    moveq   #$1, d5                                 ; 2FB6E  7a01
    move.l  a5, -(a7)                               ; 2FB70  2f0d
    moveq   #$0, d0                                 ; 2FB72  7000
    movea.l (a7)+, a5                               ; 2FB74  2a5f
    tst.b   d0                                      ; 2FB76  4a00
    beq.w   loc_30050                               ; 2FB78  670004d6
    bra.b   loc_2FB86                               ; 2FB7C  6008
loc_2FB7E:
    clr.w   $40(a6)                                 ; 2FB7E  426e0040  vel_x
    clr.w   $44(a6)                                 ; 2FB82  426e0044  alvo_vel_x
loc_2FB86:
    move.b  #$80, d6                                ; 2FB86  1c3c0080
    moveq   #$0, d7                                 ; 2FB8A  7e00
    tst.w   $44(a6)                                 ; 2FB8C  4a6e0044  alvo_vel_x
    bmi.w   loc_2F7CC                               ; 2FB90  6b00fc3a
    move.b  #$40, d6                                ; 2FB94  1c3c0040
    bra.w   loc_2F7CC                               ; 2FB98  6000fc32

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_2FB9C:
    move.b  #$5, $22(a6)                            ; 2FB9C  1d7c00050022  estado
    bra.b   loc_2FBAA                               ; 2FBA2  6006
loc_2FBA4:
    move.b  #$4, $22(a6)                            ; 2FBA4  1d7c00040022  estado
loc_2FBAA:
    lea.l   $30566(pc), a0                          ; 2FBAA  41fa09ba  script_30566
    move.l  a0, $28(a6)                             ; 2FBAE  2d480028  script
    move.b  #$7, $24(a6)                            ; 2FBB2  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 2FBB8  7000
    move.b  d0, $23(a6)                             ; 2FBBA  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 2FBBE  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 2FBC2  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 2FBC6  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 2FBCA  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 2FBCE  3d40004a  alvo_vel_z
    move.w  #$10, $42(a6)                           ; 2FBD2  3d7c00100042  acel_x
    bclr.b  #$4, $58(a6)                            ; 2FBD8  08ae00040058  colisao

; --------------------------------------------------------------------------------
azul_b_estado_04:
    cmpi.b  #$1, $23(a6)                            ; 2FBDE  0c2e00010023  passo_do_script
    bcs.w   loc_30050                               ; 2FBE4  6500046a
    bne.b   loc_2FC0E                               ; 2FBE8  6624
    cmpi.b  #$1, $24(a6)                            ; 2FBEA  0c2e00010024  duracao_do_passo
    bne.w   loc_30050                               ; 2FBF0  6600045e
    move.w  #$fa00, d0                              ; 2FBF4  303cfa00
    cmpi.b  #$4, $22(a6)                            ; 2FBF8  0c2e00040022  estado
    beq.b   loc_2FC04                               ; 2FBFE  6704
    move.w  #$f800, d0                              ; 2FC00  303cf800
loc_2FC04:
    move.w  d0, $4c(a6)                             ; 2FC04  3d40004c  vel_y
    bclr.b  #$4, $58(a6)                            ; 2FC08  08ae00040058  colisao
loc_2FC0E:
    btst.b  #$4, $58(a6)                            ; 2FC0E  082e00040058  colisao
    bne.b   loc_2FC44                               ; 2FC14  662e
    move.b  #$ff, $24(a6)                           ; 2FC16  1d7c00ff0024  duracao_do_passo
    move.b  #$2, $23(a6)                            ; 2FC1C  1d7c00020023  passo_do_script
    tst.b   $4c(a6)                                 ; 2FC22  4a2e004c  vel_y
    bmi.b   loc_2FC2E                               ; 2FC26  6b06
    move.b  #$3, $23(a6)                            ; 2FC28  1d7c00030023  passo_do_script
loc_2FC2E:
    move.w  #$ff00, d1                              ; 2FC2E  323cff00
    btst.b  #$7, $c(a6)                             ; 2FC32  082e0007000c  direcao(b7)/costas(b4)
    bne.b   loc_2FC3C                               ; 2FC38  6602
    neg.w   d1                                      ; 2FC3A  4441
loc_2FC3C:
    move.w  d1, $44(a6)                             ; 2FC3C  3d410044  alvo_vel_x
    bra.w   loc_30050                               ; 2FC40  6000040e
loc_2FC44:
    cmpi.b  #$4, $23(a6)                            ; 2FC44  0c2e00040023  passo_do_script
    beq.b   loc_2FC74                               ; 2FC4A  6728
    move.b  #$4, $22(a6)                            ; 2FC4C  1d7c00040022  estado
    lea.l   $30566(pc), a0                          ; 2FC52  41fa0912  script_30566
    move.l  a0, $28(a6)                             ; 2FC56  2d480028  script
    move.b  #$4, $23(a6)                            ; 2FC5A  1d7c00040023  passo_do_script
    move.b  #$7, $24(a6)                            ; 2FC60  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 2FC66  7000
    move.w  d0, $40(a6)                             ; 2FC68  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 2FC6C  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 2FC70  3d400044  alvo_vel_x
loc_2FC74:
    cmpi.b  #$1, $24(a6)                            ; 2FC74  0c2e00010024  duracao_do_passo
    beq.w   loc_2F764                               ; 2FC7A  6700fae8
    bra.w   loc_30050                               ; 2FC7E  600003d0
loc_2FC82:
    move.b  #$18, $22(a6)                           ; 2FC82  1d7c00180022  estado
    lea.l   $305c0(pc), a0                          ; 2FC88  41fa0936  script_305C0
    move.l  a0, $28(a6)                             ; 2FC8C  2d480028  script
    move.b  #$7, $24(a6)                            ; 2FC90  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 2FC96  7000
    move.b  d0, $23(a6)                             ; 2FC98  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 2FC9C  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 2FCA0  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 2FCA4  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 2FCA8  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 2FCAC  3d40004a  alvo_vel_z
    move.w  #$10, $42(a6)                           ; 2FCB0  3d7c00100042  acel_x
    bclr.b  #$4, $58(a6)                            ; 2FCB6  08ae00040058  colisao

; --------------------------------------------------------------------------------
azul_b_estado_24:
    cmpi.b  #$1, $23(a6)                            ; 2FCBC  0c2e00010023  passo_do_script
    bcs.w   loc_30050                               ; 2FCC2  6500038c
    bne.b   loc_2FCDE                               ; 2FCC6  6616
    cmpi.b  #$1, $24(a6)                            ; 2FCC8  0c2e00010024  duracao_do_passo
    bne.w   loc_30050                               ; 2FCCE  66000380
    move.w  #$fa00, $4c(a6)                         ; 2FCD2  3d7cfa00004c  vel_y
    bclr.b  #$4, $58(a6)                            ; 2FCD8  08ae00040058  colisao
loc_2FCDE:
    btst.b  #$4, $58(a6)                            ; 2FCDE  082e00040058  colisao
    bne.b   loc_2FD14                               ; 2FCE4  662e
    move.b  #$ff, $24(a6)                           ; 2FCE6  1d7c00ff0024  duracao_do_passo
    move.b  #$2, $23(a6)                            ; 2FCEC  1d7c00020023  passo_do_script
    tst.b   $4c(a6)                                 ; 2FCF2  4a2e004c  vel_y
    bmi.b   loc_2FCFE                               ; 2FCF6  6b06
    move.b  #$3, $23(a6)                            ; 2FCF8  1d7c00030023  passo_do_script
loc_2FCFE:
    move.w  #$ff00, d1                              ; 2FCFE  323cff00
    btst.b  #$7, $c(a6)                             ; 2FD02  082e0007000c  direcao(b7)/costas(b4)
    bne.b   loc_2FD0C                               ; 2FD08  6602
    neg.w   d1                                      ; 2FD0A  4441
loc_2FD0C:
    move.w  d1, $44(a6)                             ; 2FD0C  3d410044  alvo_vel_x
    bra.w   loc_30050                               ; 2FD10  6000033e
loc_2FD14:
    cmpi.b  #$4, $23(a6)                            ; 2FD14  0c2e00040023  passo_do_script
    beq.b   loc_2FD36                               ; 2FD1A  671a
    move.b  #$4, $23(a6)                            ; 2FD1C  1d7c00040023  passo_do_script
    move.b  #$7, $24(a6)                            ; 2FD22  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 2FD28  7000
    move.w  d0, $40(a6)                             ; 2FD2A  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 2FD2E  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 2FD32  3d400044  alvo_vel_x
loc_2FD36:
    cmpi.b  #$1, $24(a6)                            ; 2FD36  0c2e00010024  duracao_do_passo
    beq.w   loc_2FF6C                               ; 2FD3C  6700022e
    bra.w   loc_30050                               ; 2FD40  6000030e

; --------------------------------------------------------------------------------
azul_b_estado_25:
    move.w  $ec2a.w, d0                             ; 2FD44  3038ec2a  contador_de_quadros
    andi.w  #$7, d0                                 ; 2FD48  02400007
    cmp.b   $f(a6), d0                              ; 2FD4C  b02e000f  fase_de_decisao
    beq.b   loc_2FD56                               ; 2FD50  6704
    moveq   #$ff, d3                                ; 2FD52  76ff
    rts                                             ; 2FD54  4e75
loc_2FD56:
    lea.l   $30190(pc), a1                          ; 2FD56  43fa0438  tabela_de_alcance_dos_golpes_azul_b
    jmp     ia_escolhe_ataque                       ; 2FD5A  4ef90000a95a
loc_2FD60:
    lea.l   $301ac(pc), a0                          ; 2FD60  41fa044a  tabela_de_golpes_azul_b
    add.w   d3, d3                                  ; 2FD64  d643
    add.w   d3, d3                                  ; 2FD66  d643
    movea.l (a0, d3.w), a0                          ; 2FD68  20703000
    jmp     (a0)                                    ; 2FD6C  4ed0

; --------------------------------------------------------------------------------
azul_b_estado_40:
    move.b  #$f, $22(a6)                            ; 2FD6E  1d7c000f0022  estado
    lea.l   $3045a(pc), a0                          ; 2FD74  41fa06e4  script_3045A
    move.l  a0, $28(a6)                             ; 2FD78  2d480028  script
    move.b  #$1, $24(a6)                            ; 2FD7C  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 2FD82  7000
    move.b  d0, $23(a6)                             ; 2FD84  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 2FD88  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 2FD8C  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 2FD90  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 2FD94  3d400046  vel_z
    move.w  d0, $48(a6)                             ; 2FD98  3d400048  acel_z
    move.w  d0, $4a(a6)                             ; 2FD9C  3d40004a  alvo_vel_z

; --------------------------------------------------------------------------------
azul_b_estado_15:
    tst.b   $23(a6)                                 ; 2FDA0  4a2e0023  passo_do_script
    bne.b   loc_2FDC2                               ; 2FDA4  661c
    cmpi.b  #$2, $24(a6)                            ; 2FDA6  0c2e00020024  duracao_do_passo
    bcs.w   loc_30050                               ; 2FDAC  650002a2
    beq.w   loc_2F764                               ; 2FDB0  6700f9b2
    bsr.w   azul_b_estado_25                        ; 2FDB4  6100ff8e
    tst.w   d3                                      ; 2FDB8  4a43
    bpl.w   loc_2FD60                               ; 2FDBA  6a00ffa4
    bra.w   loc_30050                               ; 2FDBE  60000290
loc_2FDC2:
    cmpi.b  #$3, $23(a6)                            ; 2FDC2  0c2e00030023  passo_do_script
    bne.w   loc_30050                               ; 2FDC8  66000286
    cmpi.b  #$1, $24(a6)                            ; 2FDCC  0c2e00010024  duracao_do_passo
    bne.w   loc_30050                               ; 2FDD2  6600027c
    move.l  a6, -(a7)                               ; 2FDD6  2f0e
    jsr     sub_0C18E                               ; 2FDD8  4eb90000c18e
    bcc.b   loc_2FDEC                               ; 2FDDE  640c
    subq.w  #$1, $ed5a.w                            ; 2FDE0  5378ed5a  inimigos_vivos
    movea.l (a7), a5                                ; 2FDE4  2a57
    jsr     sub_2ECA8                               ; 2FDE6  4eb90002eca8
loc_2FDEC:
    movea.l (a7)+, a6                               ; 2FDEC  2c5f
    bra.w   loc_30050                               ; 2FDEE  60000260

; --------------------------------------------------------------------------------
sub_2FDF2:
    move.b  #$b, $22(a6)                            ; 2FDF2  1d7c000b0022  estado
    lea.l   $3065c(pc), a0                          ; 2FDF8  41fa0862  script_3065C
    clr.b   $79(a6)                                 ; 2FDFC  422e0079  golpe_recebido
    move.l  a0, $28(a6)                             ; 2FE00  2d480028  script
    clr.b   $23(a6)                                 ; 2FE04  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 2FE08  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 2FE0E  7000
    move.b  d0, $7b(a6)                             ; 2FE10  1d40007b  vulnerabilidade
    move.w  d0, $40(a6)                             ; 2FE14  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 2FE18  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 2FE1C  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 2FE20  3d40004a  alvo_vel_z
    bra.b   sub_2FE3C                               ; 2FE24  6016

; --------------------------------------------------------------------------------
azul_b_estado_11:
    tst.b   $23(a6)                                 ; 2FE26  4a2e0023  passo_do_script
    bne.w   loc_30050                               ; 2FE2A  66000224
    cmpi.b  #$2, $24(a6)                            ; 2FE2E  0c2e00020024  duracao_do_passo
    bne.w   loc_30050                               ; 2FE34  6600021a
    bra.w   loc_2F764                               ; 2FE38  6000f92a

; --------------------------------------------------------------------------------
sub_2FE3C:
    lea.l   $e500.w, a0                             ; 2FE3C  41f8e500  montarias_livres
    moveq   #$f, d0                                 ; 2FE40  700f
    move.b  $8(a6), d1                              ; 2FE42  122e0008  numero_do_slot
loc_2FE46:
    cmp.b   (a0), d1                                ; 2FE46  b210
    beq.b   loc_2FE54                               ; 2FE48  670a
    addq.l  #$2, a0                                 ; 2FE4A  5488
    dbra    d0, loc_2FE46                           ; 2FE4C  51c8fff8
    bra.w   azul_b_estado_13                        ; 2FE50  60000136
loc_2FE54:
    clr.w   (a0)                                    ; 2FE54  4250
    rts                                             ; 2FE56  4e75

; --------------------------------------------------------------------------------
sub_2FE58:
    moveq   #$95, d0                                ; 2FE58  7095
    move.b  #$6, $22(a6)                            ; 2FE5A  1d7c00060022  estado
    lea.l   $30608(pc), a0                          ; 2FE60  41fa07a6  script_30608
    move.b  #$ff, $7b(a6)                           ; 2FE64  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 2FE6A  422e0079  golpe_recebido
    move.l  a0, $28(a6)                             ; 2FE6E  2d480028  script
    jsr     toca_som                                ; 2FE72  4eb900003616  Poe o comando D0 na fila $EC40.
    clr.b   $23(a6)                                 ; 2FE78  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 2FE7C  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 2FE82  7000
    move.w  d0, $40(a6)                             ; 2FE84  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 2FE88  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 2FE8C  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 2FE90  3d40004a  alvo_vel_z
    rts                                             ; 2FE94  4e75

; --------------------------------------------------------------------------------
azul_b_estado_26:
    bsr.b   sub_2FE58                               ; 2FE96  61c0
    move.l  a6, -(a7)                               ; 2FE98  2f0e
    jsr     sub_0C18E                               ; 2FE9A  4eb90000c18e
    bcc.b   loc_2FEE8                               ; 2FEA0  6446
    movea.l (a7), a5                                ; 2FEA2  2a57
    move.w  $10(a5), $2c(a6)                        ; 2FEA4  3d6d0010002c  x_base
    move.w  $14(a5), $30(a6)                        ; 2FEAA  3d6d00140030  z_base
    move.w  $18(a5), $34(a6)                        ; 2FEB0  3d6d00180034  y_base
    move.b  $c(a5), $c(a6)                          ; 2FEB6  1d6d000c000c  direcao(b7)/costas(b4)
    move.b  $f0(a5), $70(a6)                        ; 2FEBC  1d6d00f00070  energia
    move.b  $7a(a5), $7a(a6)                        ; 2FEC2  1d6d007a007a
    move.b  $5b(a5), $5b(a6)                        ; 2FEC8  1d6d005b005b
    move.b  $bf(a5), d0                             ; 2FECE  102d00bf
    move.b  d0, $3f(a6)                             ; 2FED2  1d40003f  variante
    andi.w  #$f, d0                                 ; 2FED6  0240000f
    add.w   d0, d0                                  ; 2FEDA  d040
    add.w   d0, d0                                  ; 2FEDC  d040
    lea.l   $300c0(pc), a0                          ; 2FEDE  41fa01e0  tabela_300C0
    movea.l (a0, d0.w), a0                          ; 2FEE2  20700000
    jsr     (a0)                                    ; 2FEE6  4e90
loc_2FEE8:
    movea.l (a7)+, a6                               ; 2FEE8  2c5f
    rts                                             ; 2FEEA  4e75

; --------------------------------------------------------------------------------
azul_b_estado_06:
    tst.b   $23(a6)                                 ; 2FEEC  4a2e0023  passo_do_script
    bne.w   loc_30050                               ; 2FEF0  6600015e
    cmpi.b  #$2, $24(a6)                            ; 2FEF4  0c2e00020024  duracao_do_passo
    bne.w   loc_30050                               ; 2FEFA  66000154

; --------------------------------------------------------------------------------
azul_b_estado_32:
    cmpi.w  #$654, $26(a6)                          ; 2FEFE  0c6e06540026  temporizador
    bcs.b   loc_2FF0C                               ; 2FF04  6506
    move.w  #$654, $26(a6)                          ; 2FF06  3d7c06540026  temporizador
loc_2FF0C:
    bset.b  #$2, $80(a6)                            ; 2FF0C  08ee00020080  objeto_acoplado
    move.b  #$c, $22(a6)                            ; 2FF12  1d7c000c0022  estado
    lea.l   $30696(pc), a0                          ; 2FF18  41fa077c  script_30696
    move.l  a0, $28(a6)                             ; 2FF1C  2d480028  script
    clr.b   $23(a6)                                 ; 2FF20  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 2FF24  1d7c00010024  duracao_do_passo
    subq.w  #$1, $ed5a.w                            ; 2FF2A  5378ed5a  inimigos_vivos
    lea.l   $e500.w, a0                             ; 2FF2E  41f8e500  montarias_livres
    moveq   #$f, d0                                 ; 2FF32  700f
loc_2FF34:
    tst.b   (a0)                                    ; 2FF34  4a10
    beq.b   loc_2FF42                               ; 2FF36  670a
    addq.l  #$2, a0                                 ; 2FF38  5488
    dbra    d0, loc_2FF34                           ; 2FF3A  51c8fff8
    bra.w   azul_b_estado_12                        ; 2FF3E  60000008
loc_2FF42:
    move.b  $8(a6), (a0)+                           ; 2FF42  10ee0008  numero_do_slot
    clr.b   (a0)                                    ; 2FF46  4210

; --------------------------------------------------------------------------------
azul_b_estado_12:
    cmpi.b  #$3, $65(a6)                            ; 2FF48  0c2e00030065
    bcc.b   loc_2FF68                               ; 2FF4E  6418
    cmpi.w  #$708, $26(a6)                          ; 2FF50  0c6e07080026  temporizador
    bcc.b   loc_2FF68                               ; 2FF56  6410
    moveq   #$2, d7                                 ; 2FF58  7e02
    jsr     sub_0C9BC                               ; 2FF5A  4eb90000c9bc
    bcs.w   sub_2FE3C                               ; 2FF60  6500feda
    bra.w   loc_30050                               ; 2FF64  600000ea
loc_2FF68:
    bsr.w   sub_2FE3C                               ; 2FF68  6100fed2
loc_2FF6C:
    move.b  #$d, $22(a6)                            ; 2FF6C  1d7c000d0022  estado
    clr.b   $23(a6)                                 ; 2FF72  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 2FF76  1d7c00010024  duracao_do_passo
    move.w  #$80, $42(a6)                           ; 2FF7C  3d7c00800042  acel_x
    move.w  #$80, $48(a6)                           ; 2FF82  3d7c00800048  acel_z

; --------------------------------------------------------------------------------
azul_b_estado_13:
    jsr     sub_0C0DA                               ; 2FF88  4eb90000c0da
    moveq   #$8, d0                                 ; 2FF8E  7008
    sub.w   $14(a6), d6                             ; 2FF90  9c6e0014  z
    bcc.b   loc_2FF9A                               ; 2FF94  6404
    neg.w   d6                                      ; 2FF96  4446
    moveq   #$4, d0                                 ; 2FF98  7004
loc_2FF9A:
    cmpi.w  #$8, d6                                 ; 2FF9A  0c460008
    bcc.b   loc_2FFA2                               ; 2FF9E  6402
    moveq   #$0, d0                                 ; 2FFA0  7000
loc_2FFA2:
    bset.b  #$1, d0                                 ; 2FFA2  08c00001
    move.w  $ed32.w, d6                             ; 2FFA6  3c38ed32  camera_x
    cmpi.w  #$1200, d6                              ; 2FFAA  0c461200
    bcs.b   loc_2FFC0                               ; 2FFAE  6510
    cmpi.w  #$12c0, d6                              ; 2FFB0  0c4612c0
    bcc.b   loc_2FFC8                               ; 2FFB4  6412
    addi.w  #$a0, d6                                ; 2FFB6  064600a0
    sub.w   $10(a6), d6                             ; 2FFBA  9c6e0010  x
    bcc.b   loc_2FFC8                               ; 2FFBE  6408
loc_2FFC0:
    bset.b  #$0, d0                                 ; 2FFC0  08c00000
    bclr.b  #$1, d0                                 ; 2FFC4  08800001
loc_2FFC8:
    move.w  d0, d6                                  ; 2FFC8  3c00
    lea.l   $300cc(pc), a0                          ; 2FFCA  41fa0100
    andi.w  #$f, d6                                 ; 2FFCE  0246000f
    add.w   d6, d6                                  ; 2FFD2  dc46
    add.w   d6, d6                                  ; 2FFD4  dc46
    adda.w  d6, a0                                  ; 2FFD6  d0c6
    move.w  (a0)+, d1                               ; 2FFD8  3218
    add.w   d1, d1                                  ; 2FFDA  d241
    add.w   d1, d1                                  ; 2FFDC  d241
    move.w  d1, $44(a6)                             ; 2FFDE  3d410044  alvo_vel_x
    move.w  (a0)+, d1                               ; 2FFE2  3218
    add.w   d1, d1                                  ; 2FFE4  d241
    add.w   d1, d1                                  ; 2FFE6  d241
    move.w  d1, $4a(a6)                             ; 2FFE8  3d41004a  alvo_vel_z
    lea.l   $3034e(pc), a0                          ; 2FFEC  41fa0360  script_3034E
    btst.b  #$2, d0                                 ; 2FFF0  08000002
    bne.b   loc_30004                               ; 2FFF4  660e
    lea.l   $3027e(pc), a0                          ; 2FFF6  41fa0286  script_3027E
    btst.b  #$3, d0                                 ; 2FFFA  08000003
    bne.b   loc_30004                               ; 2FFFE  6604
    lea.l   $3041e(pc), a0                          ; 30000  41fa041c  script_3041E
loc_30004:
    move.l  a0, $28(a6)                             ; 30004  2d480028  script
    bset.b  #$7, $c(a6)                             ; 30008  08ee0007000c  direcao(b7)/costas(b4)
    btst.b  #$1, d0                                 ; 3000E  08000001
    bne.b   loc_3001A                               ; 30012  6606
    bclr.b  #$7, $c(a6)                             ; 30014  08ae0007000c  direcao(b7)/costas(b4)
loc_3001A:
    move.b  $58(a6), d0                             ; 3001A  102e0058  colisao
    andi.b  #$c0, d0                                ; 3001E  020000c0
    beq.w   loc_30050                               ; 30022  6700002c
    cmpi.w  #$41, $66(a6)                           ; 30026  0c6e00410066  altura_do_degrau
    bcs.w   loc_2FC82                               ; 3002C  6500fc54
    bra.w   loc_30050                               ; 30030  6000001e

; --------------------------------------------------------------------------------
sub_30034:
    move.b  #$e, $22(a6)                            ; 30034  1d7c000e0022  estado
    rts                                             ; 3003A  4e75

; --------------------------------------------------------------------------------
azul_b_estado_14:
    clr.b   $7b(a6)                                 ; 3003C  422e007b  vulnerabilidade
    clr.w   $0(a6)                                  ; 30040  426e0000  flags
    jsr     libera_paleta                           ; 30044  4eb90000400e  Libera a linha de paleta do objeto.
    jmp     oculta_sprite                           ; 3004A  4ef900004400
loc_30050:
    jsr     acelera_x                               ; 30050  4eb9000045c4  Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z                               ; 30056  4eb9000045d8  Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade                               ; 3005C  4eb900004626  Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao                         ; 30062  4eb90000458e  Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     colisao_cenario                         ; 30068  4eb90000c42c  Compara com o mapa de alturas.
    jsr     ia_distancias                           ; 3006E  4eb90000ca6e  Distancia ao quadrado ate cada jogador e escolha do alvo.
    jsr     script_com_caixa_salvando               ; 30074  4eb90000bd54  Salva a posicao base e cai em $BD66.
    jsr     sub_0ADB2                               ; 3007A  4eb90000adb2
    tst.b   d0                                      ; 30080  4a00
    beq.b   loc_30092                               ; 30082  670e
    cmpi.b  #$3, $22(a6)                            ; 30084  0c2e00030022  estado
    bne.b   loc_30092                               ; 3008A  6606
    move.b  #$1, $25(a6)                            ; 3008C  1d7c00010025
loc_30092:
    jmp     desenha_base_centro                     ; 30092  4ef9000041fa
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 30098
    dc.w    $4E71,$4E71,$4E71,$4E71,$2900,$1900,$2100,$1100; 300A8
    dc.w    $0D00,$1D00,$1500,$2500                     ; 300B8

tabela_300C0:            ; 300C0
    dc.l    sub_2181C                                   ; [00] $2181C
    dc.l    sub_21838                                   ; [01] $21838
    dc.l    sub_229B2                                   ; [02] $229B2
    dc.w    $0000,$0000,$0180,$0000,$FE80,$0000,$0000,$0000; 300CC
    dc.w    $0000,$FE80,$0110,$FEF0,$FEF0,$FEF0,$0000,$0000; 300DC
    dc.w    $0000,$0180,$0110,$0110,$FEF0,$0110,$0000,$0000; 300EC
    dc.w    $0000,$0000,$0000,$0000,$0000,$0000,$0000,$0000; 300FC

tabela_de_estados_azul_b:            ; 3010C
    dc.l    azul_b_estado_00                            ; [00] $2F78E
    dc.l    azul_b_estado_01                            ; [01] $2F7E6
    dc.l    azul_b_estado_02                            ; [02] $2FAEC
    dc.l    azul_b_estado_03                            ; [03] $2FB56
    dc.l    azul_b_estado_04                            ; [04] $2FBDE
    dc.l    azul_b_estado_04                            ; [05] $2FBDE
    dc.l    azul_b_estado_06                            ; [06] $2FEEC
    dc.l    azul_b_estado_06                            ; [07] $2FEEC
    dc.l    azul_b_estado_06                            ; [08] $2FEEC
    dc.l    azul_b_estado_06                            ; [09] $2FEEC
    dc.l    azul_b_estado_06                            ; [10] $2FEEC
    dc.l    azul_b_estado_11                            ; [11] $2FE26
    dc.l    azul_b_estado_12                            ; [12] $2FF48
    dc.l    azul_b_estado_13                            ; [13] $2FF88
    dc.l    azul_b_estado_14                            ; [14] $3003C
    dc.l    azul_b_estado_15                            ; [15] $2FDA0
    dc.l    azul_b_estado_15                            ; [16] $2FDA0
    dc.l    azul_b_estado_15                            ; [17] $2FDA0
    dc.l    azul_b_estado_15                            ; [18] $2FDA0
    dc.l    azul_b_estado_15                            ; [19] $2FDA0
    dc.l    azul_b_estado_15                            ; [20] $2FDA0
    dc.l    azul_b_estado_15                            ; [21] $2FDA0
    dc.l    azul_b_estado_15                            ; [22] $2FDA0
    dc.l    azul_b_estado_15                            ; [23] $2FDA0
    dc.l    azul_b_estado_24                            ; [24] $2FCBC
    dc.l    azul_b_estado_25                            ; [25] $2FD44
tabela_de_reacoes_azul_b:            ; 30174
    dc.l    azul_b_estado_26                            ; [00] $2FE96
    dc.l    azul_b_estado_26                            ; [01] $2FE96
    dc.l    azul_b_estado_26                            ; [02] $2FE96
    dc.l    azul_b_estado_26                            ; [03] $2FE96
    dc.l    azul_b_estado_26                            ; [04] $2FE96
    dc.l    azul_b_estado_26                            ; [05] $2FE96
    dc.l    azul_b_estado_32                            ; [06] $2FEFE
tabela_de_alcance_dos_golpes_azul_b:            ; 30190
    dc.l    azul_b_estado_33                            ; [00] $3045A
    dc.l    azul_b_estado_33                            ; [01] $3045A
    dc.l    azul_b_estado_33                            ; [02] $3045A
    dc.l    azul_b_estado_33                            ; [03] $3045A
    dc.l    azul_b_estado_33                            ; [04] $3045A
    dc.l    azul_b_estado_33                            ; [05] $3045A
    dc.l    azul_b_estado_33                            ; [06] $3045A
tabela_de_golpes_azul_b:            ; 301AC
    dc.l    azul_b_estado_40                            ; [00] $2FD6E
    dc.l    azul_b_estado_40                            ; [01] $2FD6E
    dc.l    azul_b_estado_40                            ; [02] $2FD6E
    dc.l    azul_b_estado_40                            ; [03] $2FD6E
    dc.l    azul_b_estado_40                            ; [04] $2FD6E
    dc.l    azul_b_estado_40                            ; [05] $2FD6E
    dc.l    azul_b_estado_40                            ; [06] $2FD6E
    dc.w    $0000,$00FF,$0000,$0000                     ; 301C8

script_301D0:                    ; 301D0  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur  30  flags 1  dx   -6  dy    0  quadro  625   caixa [-6, 18, -60, 0]
    dc.b    $1E,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71
    dc.w    $82E9,$06ED,$0000,$00FF,$0000,$0000         ; 301DE

script_301EA:                    ; 301EA  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   6  flags 1  dx   10  dy   11  quadro  613   caixa [-22, 2, -71, -11]
    ; dur   6  flags 1  dx    9  dy   12  quadro  614   caixa [-21, 3, -72, -12]
    ; dur   6  flags 1  dx    6  dy    2  quadro  615   caixa [-18, 6, -62, -2]
    ; dur   6  flags 1  dx    7  dy    3  quadro  616   caixa [-19, 5, -63, -3]
    dc.b    $06,$01,$00,$0A,$00,$0B,$EA,$02,$B9,$F5,$02,$65
    dc.b    $06,$01,$00,$09,$00,$0C,$EB,$03,$B8,$F4,$02,$66
    dc.b    $06,$01,$00,$06,$00,$02,$EE,$06,$C2,$FE,$02,$67
    dc.b    $06,$01,$00,$07,$00,$03,$ED,$05,$C1,$FD,$02,$68
    dc.w    $82E7,$F9EA,$82E7,$FBE9,$82E7,$FDF2,$82E7,$FDF2; 3021C
    dc.w    $0000,$00FF,$0000,$0000                     ; 3022C

script_30234:                    ; 30234  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   6  flags 1  dx    7  dy    3  quadro  616   caixa [-19, 5, -63, -3]
    ; dur   6  flags 1  dx    6  dy    2  quadro  615   caixa [-18, 6, -62, -2]
    ; dur   6  flags 1  dx    9  dy   12  quadro  614   caixa [-21, 3, -72, -12]
    ; dur   6  flags 1  dx   10  dy   11  quadro  613   caixa [-22, 2, -71, -11]
    dc.b    $06,$01,$00,$07,$00,$03,$ED,$05,$C1,$FD,$02,$68
    dc.b    $06,$01,$00,$06,$00,$02,$EE,$06,$C2,$FE,$02,$67
    dc.b    $06,$01,$00,$09,$00,$0C,$EB,$03,$B8,$F4,$02,$66
    dc.b    $06,$01,$00,$0A,$00,$0B,$EA,$02,$B9,$F5,$02,$65
    dc.w    $82E7,$FDF2,$82E7,$FDF2,$82E7,$FBE9,$82E7,$F9EA; 30266
    dc.w    $0000,$00FF,$0000,$0000                     ; 30276

script_3027E:                    ; 3027E  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   4  flags 1  dx   10  dy   11  quadro  613   caixa [-22, 2, -71, -11]
    ; dur   4  flags 1  dx    9  dy   12  quadro  614   caixa [-21, 3, -72, -12]
    ; dur   4  flags 1  dx    6  dy    2  quadro  615   caixa [-18, 6, -62, -2]
    ; dur   4  flags 1  dx    7  dy    3  quadro  616   caixa [-19, 5, -63, -3]
    dc.b    $04,$01,$00,$0A,$00,$0B,$EA,$02,$B9,$F5,$02,$65
    dc.b    $04,$01,$00,$09,$00,$0C,$EB,$03,$B8,$F4,$02,$66
    dc.b    $04,$01,$00,$06,$00,$02,$EE,$06,$C2,$FE,$02,$67
    dc.b    $04,$01,$00,$07,$00,$03,$ED,$05,$C1,$FD,$02,$68
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 302B0

script_302BA:                    ; 302BA  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   6  flags 1  dx   -5  dy    0  quadro  617   caixa [-7, 17, -60, 0]
    ; dur   6  flags 1  dx   -6  dy    5  quadro  618   caixa [-6, 18, -65, -5]
    ; dur   6  flags 1  dx    4  dy    3  quadro  619   caixa [-16, 8, -63, -3]
    ; dur   6  flags 1  dx   -4  dy    3  quadro  620   caixa [-8, 16, -63, -3]
    dc.b    $06,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$69
    dc.b    $06,$01,$FF,$FA,$00,$05,$FA,$12,$BF,$FB,$02,$6A
    dc.b    $06,$01,$00,$04,$00,$03,$F0,$08,$C1,$FD,$02,$6B
    dc.b    $06,$01,$FF,$FC,$00,$03,$F8,$10,$C1,$FD,$02,$6C
    dc.w    $82E8,$07F2,$82E8,$08EE,$82E8,$FEEF,$82E8,$06F0; 302EC
    dc.w    $0000,$00FF,$0000,$0000                     ; 302FC

script_30304:                    ; 30304  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   6  flags 1  dx   -4  dy    3  quadro  620   caixa [-8, 16, -63, -3]
    ; dur   6  flags 1  dx    4  dy    3  quadro  619   caixa [-16, 8, -63, -3]
    ; dur   6  flags 1  dx   -6  dy    5  quadro  618   caixa [-6, 18, -65, -5]
    ; dur   6  flags 1  dx   -5  dy    0  quadro  617   caixa [-7, 17, -60, 0]
    dc.b    $06,$01,$FF,$FC,$00,$03,$F8,$10,$C1,$FD,$02,$6C
    dc.b    $06,$01,$00,$04,$00,$03,$F0,$08,$C1,$FD,$02,$6B
    dc.b    $06,$01,$FF,$FA,$00,$05,$FA,$12,$BF,$FB,$02,$6A
    dc.b    $06,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$69
    dc.w    $82E8,$06F0,$82E8,$FEEF,$82E8,$08EE,$82E8,$07F2; 30336
    dc.w    $0000,$00FF,$0000,$0000                     ; 30346

script_3034E:                    ; 3034E  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   4  flags 1  dx   -5  dy    0  quadro  617   caixa [-7, 17, -60, 0]
    ; dur   4  flags 1  dx   -6  dy    5  quadro  618   caixa [-6, 18, -65, -5]
    ; dur   4  flags 1  dx    4  dy    3  quadro  619   caixa [-16, 8, -63, -3]
    ; dur   4  flags 1  dx   -4  dy    3  quadro  620   caixa [-8, 16, -63, -3]
    dc.b    $04,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$69
    dc.b    $04,$01,$FF,$FA,$00,$05,$FA,$12,$BF,$FB,$02,$6A
    dc.b    $04,$01,$00,$04,$00,$03,$F0,$08,$C1,$FD,$02,$6B
    dc.b    $04,$01,$FF,$FC,$00,$03,$F8,$10,$C1,$FD,$02,$6C
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 30380

script_3038A:                    ; 3038A  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   6  flags 1  dx    2  dy    0  quadro  621   caixa [-14, 10, -60, 0]
    ; dur   6  flags 1  dx   -5  dy    0  quadro  622   caixa [-7, 17, -60, 0]
    ; dur   6  flags 1  dx   -2  dy   -2  quadro  623   caixa [-10, 14, -58, 2]
    ; dur   6  flags 1  dx   -5  dy   -2  quadro  624   caixa [-7, 17, -58, 2]
    dc.b    $06,$01,$00,$02,$00,$00,$F2,$0A,$C4,$00,$02,$6D
    dc.b    $06,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$6E
    dc.b    $06,$01,$FF,$FE,$FF,$FE,$F6,$0E,$C6,$02,$02,$6F
    dc.b    $06,$01,$FF,$FB,$FF,$FE,$F9,$11,$C6,$02,$02,$70
    dc.w    $82E9,$FEED,$82E9,$05EB,$82E9,$02EF,$82E9,$05ED; 303BC
    dc.w    $0000,$00FF,$0000,$0000                     ; 303CC

script_303D4:                    ; 303D4  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   4  flags 1  dx    2  dy    0  quadro  621   caixa [-14, 10, -60, 0]
    ; dur   4  flags 1  dx   -5  dy    0  quadro  622   caixa [-7, 17, -60, 0]
    ; dur   4  flags 1  dx   -2  dy   -2  quadro  623   caixa [-10, 14, -58, 2]
    ; dur   4  flags 1  dx   -5  dy   -2  quadro  624   caixa [-7, 17, -58, 2]
    dc.b    $04,$01,$00,$02,$00,$00,$F2,$0A,$C4,$00,$02,$6D
    dc.b    $04,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$6E
    dc.b    $04,$01,$FF,$FE,$FF,$FE,$F6,$0E,$C6,$02,$02,$6F
    dc.b    $04,$01,$FF,$FB,$FF,$FE,$F9,$11,$C6,$02,$02,$70
    dc.w    $82E9,$FEED,$82E9,$05EB,$82E9,$02EF,$82E9,$05ED; 30406
    dc.w    $0000,$00FF,$0000,$0000                     ; 30416

script_3041E:                    ; 3041E  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   4  flags 1  dx    2  dy    0  quadro  621   caixa [-14, 10, -60, 0]
    ; dur   4  flags 1  dx   -5  dy    0  quadro  622   caixa [-7, 17, -60, 0]
    ; dur   4  flags 1  dx   -2  dy   -2  quadro  623   caixa [-10, 14, -58, 2]
    ; dur   4  flags 1  dx   -5  dy   -2  quadro  624   caixa [-7, 17, -58, 2]
    dc.b    $04,$01,$00,$02,$00,$00,$F2,$0A,$C4,$00,$02,$6D
    dc.b    $04,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$6E
    dc.b    $04,$01,$FF,$FE,$FF,$FE,$F6,$0E,$C6,$02,$02,$6F
    dc.b    $04,$01,$FF,$FB,$FF,$FE,$F9,$11,$C6,$02,$02,$70
    dc.w    $FFFF,$0508,$0005,$3060,$E8FE               ; 30450

azul_b_estado_33:                    ; 3045A  script de 12 bytes por passo, 7 passos
    dc.w    7
    ; dur   8  flags 1  dx   -6  dy    0  quadro  625   caixa [-6, 18, -60, 0]
    ; dur   8  flags 1  dx   -6  dy    0  quadro  625   caixa [-6, 18, -60, 0]
    ; dur   8  flags 1  dx   -4  dy    0  quadro  629   caixa [-8, 16, -60, 0]
    ; dur  16  flags 1  dx   -4  dy    0  quadro  630   caixa [-8, 16, -60, 0]
    ; dur   4  flags 1  dx   -2  dy    0  quadro  631   caixa [-10, 14, -60, 0]
    ; dur  26  flags 1  dx   -2  dy    0  quadro  631   caixa [-10, 14, -60, 0]
    ; dur   2  flags 1  dx   -6  dy    0  quadro  625   caixa [-6, 18, -60, 0]
    dc.b    $08,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71
    dc.b    $08,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71
    dc.b    $08,$01,$FF,$FC,$00,$00,$F8,$10,$C4,$00,$02,$75
    dc.b    $10,$01,$FF,$FC,$00,$00,$F8,$10,$C4,$00,$02,$76
    dc.b    $04,$01,$FF,$FE,$00,$00,$F6,$0E,$C4,$00,$02,$77
    dc.b    $1A,$01,$FF,$FE,$00,$00,$F6,$0E,$C4,$00,$02,$77
    dc.b    $02,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71
    dc.w    $82E9,$06ED,$82E9,$06ED,$82E9,$03ED,$82E9,$03EC; 304B0
    dc.w    $82E9,$03EE,$82E9,$03EE,$82E9,$06ED,$0000,$00FF; 304C0
    dc.w    $0000,$0000                                 ; 304D0

script_304D4:                    ; 304D4  script de 12 bytes por passo, 9 passos
    dc.w    9
    ; dur   4  flags 1  dx   59  dy  -24  quadro  639   caixa [-59, -59, 24, 24]
    ; dur   2  flags 1  dx   52  dy  -38  quadro  638   caixa [-52, -52, 38, 38]
    ; dur   2  flags 1  dx   59  dy  -24  quadro  639   caixa [-59, -59, 24, 24]
    ; dur   4  flags 1  dx   75  dy   -2  quadro  640   caixa [-75, -75, 2, 2]
    ; dur   4  flags 1  dx   75  dy   -3  quadro  641   caixa [-75, -75, 3, 3]
    ; dur   4  flags 1  dx   75  dy   -4  quadro  642   caixa [-75, -75, 4, 4]
    ; dur   4  flags 1  dx   75  dy   -2  quadro  640   caixa [-75, -75, 2, 2]
    ; dur   4  flags 1  dx   75  dy   -3  quadro  641   caixa [-75, -75, 3, 3]
    ; dur   4  flags 1  dx   75  dy   -4  quadro  642   caixa [-75, -75, 4, 4]
    dc.b    $04,$01,$00,$3B,$FF,$E8,$C5,$C5,$18,$18,$02,$7F
    dc.b    $02,$01,$00,$34,$FF,$DA,$CC,$CC,$26,$26,$02,$7E
    dc.b    $02,$01,$00,$3B,$FF,$E8,$C5,$C5,$18,$18,$02,$7F
    dc.b    $04,$01,$00,$4B,$FF,$FE,$B5,$B5,$02,$02,$02,$80
    dc.b    $04,$01,$00,$4B,$FF,$FD,$B5,$B5,$03,$03,$02,$81
    dc.b    $04,$01,$00,$4B,$FF,$FC,$B5,$B5,$04,$04,$02,$82
    dc.b    $04,$01,$00,$4B,$FF,$FE,$B5,$B5,$02,$02,$02,$80
    dc.b    $04,$01,$00,$4B,$FF,$FD,$B5,$B5,$03,$03,$02,$81
    dc.b    $04,$01,$00,$4B,$FF,$FC,$B5,$B5,$04,$04,$02,$82
    dc.w    $FFFF,$0504,$0000,$0034,$D0F0               ; 30542

script_3054C:                    ; 3054C  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur 255  flags 1  dx    0  dy   -4  quadro  636   caixa [-12, 12, -56, 4]
    dc.b    $FF,$01,$00,$00,$FF,$FC,$F4,$0C,$C8,$04,$02,$7C
    dc.w    $82EA,$FDF8,$0000,$00FF,$0000,$0000         ; 3055A

script_30566:                    ; 30566  script de 12 bytes por passo, 5 passos
    dc.w    5
    ; dur   4  flags 1  dx   13  dy    0  quadro  634   caixa [-25, -1, -60, 0]
    ; dur   2  flags 1  dx   13  dy    0  quadro  634   caixa [-25, -1, -60, 0]
    ; dur  60  flags 1  dx   13  dy    0  quadro  634   caixa [-25, -1, -60, 0]
    ; dur  60  flags 1  dx    2  dy    0  quadro  635   caixa [-14, 10, -60, 0]
    ; dur   2  flags 1  dx   13  dy    0  quadro  634   caixa [-25, -1, -60, 0]
    dc.b    $04,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A
    dc.b    $02,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A
    dc.b    $3C,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A
    dc.b    $3C,$01,$00,$02,$00,$00,$F2,$0A,$C4,$00,$02,$7B
    dc.b    $02,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A
    dc.w    $82EA,$F0EA,$82EA,$F0EA,$82EA,$F0EA,$82EA,$FBE7; 305A4
    dc.w    $82EA,$F0EA,$0000,$00FF,$0000,$0000         ; 305B4

script_305C0:                    ; 305C0  script de 12 bytes por passo, 5 passos
    dc.w    5
    ; dur   4  flags 1  dx   13  dy    0  quadro  634   caixa [-25, -1, -60, 0]
    ; dur   2  flags 1  dx   13  dy    0  quadro  634   caixa [-25, -1, -60, 0]
    ; dur  60  flags 1  dx   13  dy    0  quadro  634   caixa [-25, -1, -60, 0]
    ; dur  60  flags 1  dx    2  dy    0  quadro  635   caixa [-14, 10, -60, 0]
    ; dur   2  flags 1  dx   13  dy    0  quadro  634   caixa [-25, -1, -60, 0]
    dc.b    $04,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A
    dc.b    $02,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A
    dc.b    $3C,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A
    dc.b    $3C,$01,$00,$02,$00,$00,$F2,$0A,$C4,$00,$02,$7B
    dc.b    $02,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 305FE

script_30608:                    ; 30608  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur  30  flags 1  dx   -6  dy    0  quadro  625   caixa [-6, 18, -60, 0]
    ; dur   4  flags 1  dx   -6  dy    0  quadro  625   caixa [-6, 18, -60, 0]
    ; dur   4  flags 1  dx   -4  dy    0  quadro  632   caixa [-8, 16, -60, 0]
    ; dur   4  flags 1  dx   -6  dy    0  quadro  633   caixa [-6, 18, -60, 0]
    ; dur   8  flags 1  dx   -6  dy    0  quadro  633   caixa [-6, 18, -60, 0]
    ; dur  12  flags 1  dx   -4  dy    0  quadro  632   caixa [-8, 16, -60, 0]
    dc.b    $1E,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71
    dc.b    $04,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71
    dc.b    $04,$01,$FF,$FC,$00,$00,$F8,$10,$C4,$00,$02,$78
    dc.b    $04,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$79
    dc.b    $08,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$79
    dc.b    $0C,$01,$FF,$FC,$00,$00,$F8,$10,$C4,$00,$02,$78
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 30652

script_3065C:                    ; 3065C  script de 12 bytes por passo, 3 passos
    dc.w    3
    ; dur  10  flags 1  dx   -6  dy    0  quadro  625   caixa [-6, 18, -60, 0]
    ; dur   8  flags 1  dx    5  dy    0  quadro  637   caixa [-5, -5, 40, 40]
    ; dur   8  flags 1  dx    5  dy    0  quadro  637   caixa [-5, -5, 40, 40]
    dc.b    $0A,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71
    dc.b    $08,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D
    dc.b    $08,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D
    dc.w    $82E9,$06ED,$82EB,$F900,$82EC,$FD00,$0000,$00FF; 30682
    dc.w    $0000,$0000                                 ; 30692

script_30696:                    ; 30696  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur   8  flags 1  dx    5  dy    0  quadro  637   caixa [-5, -5, 40, 40]
    dc.b    $08,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D
    dc.w    $FFFF,$4E71,$4E71                           ; 306A4

; --------------------------------------------------------------------------------
cria_objeto_306AA:
    moveq   #$79, d0                                ; 306AA  7079
    move.b  #$8, $f0(a6)                            ; 306AC  1d7c000800f0  acoplado.energia
    bsr.b   sub_30704                               ; 306B2  6150
    move.b  #$20, $bf(a6)                           ; 306B4  1d7c002000bf  acoplado.variante
    rts                                             ; 306BA  4e75

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_306BC:
    moveq   #$78, d0                                ; 306BC  7078
    move.b  #$10, $f0(a6)                           ; 306BE  1d7c001000f0  acoplado.energia
    bsr.b   sub_30704                               ; 306C4  613e
    move.b  #$21, $bf(a6)                           ; 306C6  1d7c002100bf  acoplado.variante
    rts                                             ; 306CC  4e75

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_306CE:
    moveq   #$77, d0                                ; 306CE  7077
    move.b  #$10, $f0(a6)                           ; 306D0  1d7c001000f0  acoplado.energia
    bsr.b   sub_30704                               ; 306D6  612c
    move.b  #$22, $bf(a6)                           ; 306D8  1d7c002200bf  acoplado.variante
    rts                                             ; 306DE  4e75

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_306E0:
    moveq   #$7b, d0                                ; 306E0  707b
    move.b  #$10, $f0(a6)                           ; 306E2  1d7c001000f0  acoplado.energia
    bsr.b   sub_30704                               ; 306E8  611a
    move.b  #$23, $bf(a6)                           ; 306EA  1d7c002300bf  acoplado.variante
    rts                                             ; 306F0  4e75

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_306F2:
    moveq   #$0, d0                                 ; 306F2  7000
    move.b  #$18, $f0(a6)                           ; 306F4  1d7c001800f0  acoplado.energia
    bsr.b   sub_30704                               ; 306FA  6108
    move.b  #$24, $bf(a6)                           ; 306FC  1d7c002400bf  acoplado.variante
    rts                                             ; 30702  4e75

; --------------------------------------------------------------------------------
sub_30704:
    move.w  d0, -(a7)                               ; 30704  3f00
    lea.l   $3074e(pc), a0                          ; 30706  41fa0046  dragao_azul_c
    move.l  a0, $2(a6)                              ; 3070A  2d480002  manipulador
    lea.l   $312ae(pc), a0                          ; 3070E  41fa0b9e  script_312AE
    move.l  a0, $28(a6)                             ; 30712  2d480028  script
    move.w  #$f40c, $52(a6)                         ; 30716  3d7cf40c0052
    move.b  #$43, $b(a6)                            ; 3071C  1d7c0043000b  paleta
    move.b  #$1, $24(a6)                            ; 30722  1d7c00010024  duracao_do_passo
    move.b  #$20, $70(a6)                           ; 30728  1d7c00200070  energia
    move.b  #$10, $73(a6)                           ; 3072E  1d7c00100073  golpes_que_da
    move.b  #$30, $72(a6)                           ; 30734  1d7c00300072  golpes_que_recebe
    jsr     aloca_paleta                            ; 3073A  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    jsr     sub_0C174                               ; 30740  4eb90000c174
    move.w  (a7)+, d0                               ; 30746  301f
    jmp     monta_cavaleiro                         ; 30748  4ef90000af12

; --------------------------------------------------------------------------------
; Manipulador de objeto.
dragao_azul_c:
    tst.b   $ec9f.w                                 ; 3074E  4a38ec9f  magia_em_curso
    beq.b   loc_3075A                               ; 30752  6706
    jmp     sub_0A8A0                               ; 30754  4ef90000a8a0
loc_3075A:
    tst.b   $64(a6)                                 ; 3075A  4a2e0064  espera
    beq.b   loc_3077C                               ; 3075E  671c
    subq.b  #$1, $64(a6)                            ; 30760  532e0064  espera
    move.b  $58(a6), d0                             ; 30764  102e0058  colisao
    andi.b  #$c0, d0                                ; 30768  020000c0
    bne.b   loc_3077C                               ; 3076C  660e
    cmpi.b  #$8, $64(a6)                            ; 3076E  0c2e00080064  espera
    bcs.b   loc_3077C                               ; 30774  6506
    move.b  #$7, $64(a6)                            ; 30776  1d7c00070064  espera
loc_3077C:
    bclr.b  #$2, $0(a6)                             ; 3077C  08ae00020000  flags
    beq.b   loc_30798                               ; 30782  6714
    jmp     sub_0CBD8                               ; 30784  4ef90000cbd8

; --------------------------------------------------------------------------------
sub_3078A:
    bsr.w   sub_30EC8                               ; 3078A  6100073c
    move.b  $8b(a6), d0                             ; 3078E  102e008b  acoplado.paleta
    jsr     monta_cavaleiro                         ; 30792  4eb90000af12  Mostra o cavaleiro sobre a montaria.
loc_30798:
    jsr     restaura_posicao                        ; 30798  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    jsr     ia_sorteia_temperamento                 ; 3079E  4eb900018c76  A cada 128 quadros troca +$3D.
    addq.w  #$1, $26(a6)                            ; 307A4  526e0026  temporizador
    bclr.b  #$7, $d(a6)                             ; 307A8  08ae0007000d
    tst.b   $79(a6)                                 ; 307AE  4a2e0079  golpe_recebido
    beq.b   loc_307DA                               ; 307B2  6726
    tst.b   $7b(a6)                                 ; 307B4  4a2e007b  vulnerabilidade
    bpl.b   loc_307C4                               ; 307B8  6a0a
    clr.b   $79(a6)                                 ; 307BA  422e0079  golpe_recebido
    clr.b   $7a(a6)                                 ; 307BE  422e007a
    bra.b   loc_307DA                               ; 307C2  6016
loc_307C4:
    lea.l   $31252(pc), a0                          ; 307C4  41fa0a8c  tabela_de_reacoes_azul_c
    moveq   #$0, d0                                 ; 307C8  7000
    move.b  $79(a6), d0                             ; 307CA  102e0079  golpe_recebido
    subq.w  #$1, d0                                 ; 307CE  5340
    add.w   d0, d0                                  ; 307D0  d040
    add.w   d0, d0                                  ; 307D2  d040
    movea.l (a0, d0.w), a0                          ; 307D4  20700000
    jsr     (a0)                                    ; 307D8  4e90
loc_307DA:
    btst.b  #$3, $0(a6)                             ; 307DA  082e00030000  flags
    bne.b   loc_3081E                               ; 307E0  663c
    cmpi.b  #$c, $22(a6)                            ; 307E2  0c2e000c0022  estado
    bne.b   loc_307EE                               ; 307E8  6604
    addq.w  #$8, $26(a6)                            ; 307EA  506e0026  temporizador
loc_307EE:
    cmpi.b  #$d, $22(a6)                            ; 307EE  0c2e000d0022  estado
    beq.b   loc_3081A                               ; 307F4  6724
    cmpi.b  #$e, $22(a6)                            ; 307F6  0c2e000e0022  estado
    beq.b   loc_3081E                               ; 307FC  6720
    cmpi.w  #$1500, $54(a6)                         ; 307FE  0c6e15000054  altura_do_chao
    bcs.b   loc_3081E                               ; 30804  6518
    cmpi.w  #$1400, $18(a6)                         ; 30806  0c6e14000018  y
    bcs.b   loc_3081E                               ; 3080C  6510
    subq.w  #$1, $ed5a.w                            ; 3080E  5378ed5a  inimigos_vivos
    moveq   #$2, d1                                 ; 30812  7202
    jsr     ia_perde_registro                       ; 30814  4eb9000195b2  Libera o registro e conta a derrota.
loc_3081A:
    bsr.w   sub_3110A                               ; 3081A  610008ee
loc_3081E:
    moveq   #$0, d6                                 ; 3081E  7c00
    moveq   #$0, d7                                 ; 30820  7e00
    movea.w $38(a6), a4                             ; 30822  386e0038  registro_de_ia
    lea.l   $311ea(pc), a0                          ; 30826  41fa09c2  tabela_de_estados_azul_c
    moveq   #$0, d0                                 ; 3082A  7000
    move.b  $22(a6), d0                             ; 3082C  102e0022  estado
    add.w   d0, d0                                  ; 30830  d040
    add.w   d0, d0                                  ; 30832  d040
    movea.l (a0, d0.w), a0                          ; 30834  20700000
    jmp     (a0)                                    ; 30838  4ed0
loc_3083A:
    move.b  #$0, $22(a6)                            ; 3083A  1d7c00000022  estado
    lea.l   $312ae(pc), a0                          ; 30840  41fa0a6c  script_312AE
    move.l  a0, $28(a6)                             ; 30844  2d480028  script
    clr.b   $23(a6)                                 ; 30848  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 3084C  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 30852  7000
    move.w  d0, $40(a6)                             ; 30854  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 30858  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 3085C  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 30860  3d40004a  alvo_vel_z

; --------------------------------------------------------------------------------
azul_c_estado_00:
    tst.w   $74(a6)                                 ; 30864  4a6e0074  parametro_de_aparicao
    beq.b   loc_30890                               ; 30868  6726
    cmpi.w  #$1000, $74(a6)                         ; 3086A  0c6e10000074  parametro_de_aparicao
    bcs.b   loc_30884                               ; 30870  6512
    move.w  $74(a6), d0                             ; 30872  302e0074  parametro_de_aparicao
    andi.w  #$f, d0                                 ; 30876  0240000f
    cmp.w   $ed5a.w, d0                             ; 3087A  b078ed5a  inimigos_vivos
    bcc.b   loc_3088C                               ; 3087E  640c
    bra.w   loc_31126                               ; 30880  600008a4
loc_30884:
    subq.w  #$1, $74(a6)                            ; 30884  536e0074  parametro_de_aparicao
    bra.w   loc_31126                               ; 30888  6000089c
loc_3088C:
    clr.w   $74(a6)                                 ; 3088C  426e0074  parametro_de_aparicao
loc_30890:
    bsr.w   azul_c_estado_25                        ; 30890  61000588
    tst.w   d3                                      ; 30894  4a43
    bpl.w   loc_30E36                               ; 30896  6a00059e
    tst.b   $1(a4)                                  ; 3089A  4a2c0001
    beq.w   loc_31126                               ; 3089E  67000886
loc_308A2:
    move.b  #$1, $22(a6)                            ; 308A2  1d7c00010022  estado
    clr.b   $23(a6)                                 ; 308A8  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 308AC  1d7c00010024  duracao_do_passo
    moveq   #$20, d0                                ; 308B2  7020
    move.w  d0, $42(a6)                             ; 308B4  3d400042  acel_x
    move.w  d0, $48(a6)                             ; 308B8  3d400048  acel_z

; --------------------------------------------------------------------------------
azul_c_estado_01:
    bsr.w   azul_c_estado_25                        ; 308BC  6100055c
    tst.w   d3                                      ; 308C0  4a43
    bpl.w   loc_30E36                               ; 308C2  6a000572
    cmpi.b  #$1, $24(a6)                            ; 308C6  0c2e00010024  duracao_do_passo
    bne.w   loc_31126                               ; 308CC  66000858
    tst.b   $1(a4)                                  ; 308D0  4a2c0001
    beq.w   loc_3083A                               ; 308D4  6700ff64
    move.b  $8(a6), d0                              ; 308D8  102e0008  numero_do_slot
    lea.l   $c000.w, a5                             ; 308DC  4bf8c000  objetos
    move.w  #$ffc0, d7                              ; 308E0  3e3cffc0
    cmp.b   $ed5c.w, d0                             ; 308E4  b038ed5c  vaga_p1_esquerda
    beq.w   loc_3099C                               ; 308E8  670000b2
    move.w  #$40, d7                                ; 308EC  3e3c0040
    cmp.b   $ed5d.w, d0                             ; 308F0  b038ed5d  vaga_p1_direita
    beq.w   loc_3099C                               ; 308F4  670000a6
    lea.l   $c200.w, a5                             ; 308F8  4bf8c200  objeto_jogador2
    move.w  #$ffc0, d7                              ; 308FC  3e3cffc0
    cmp.b   $ed5e.w, d0                             ; 30900  b038ed5e  vaga_p2_esquerda
    beq.w   loc_3099C                               ; 30904  67000096
    move.w  #$40, d7                                ; 30908  3e3c0040
    cmp.b   $ed5f.w, d0                             ; 3090C  b038ed5f  vaga_p2_direita
    beq.w   loc_3099C                               ; 30910  6700008a
    moveq   #$0, d7                                 ; 30914  7e00
    move.w  #$2, d0                                 ; 30916  303c0002
    move.w  #$6, d3                                 ; 3091A  363c0006
    lea.l   $ed5c.w, a0                             ; 3091E  41f8ed5c  vaga_p1_esquerda
    lea.l   $c200.w, a3                             ; 30922  47f8c200  objeto_jogador2
    lea.l   $c000.w, a5                             ; 30926  4bf8c000  objetos
    cmpi.b  #$2, $1(a4)                             ; 3092A  0c2c00020001
    beq.b   loc_30946                               ; 30930  6714
    move.w  #$6, d0                                 ; 30932  303c0006
    move.w  #$2, d3                                 ; 30936  363c0002
    lea.l   $ed5e.w, a0                             ; 3093A  41f8ed5e  vaga_p2_esquerda
    lea.l   $c000.w, a3                             ; 3093E  47f8c000  objetos
    lea.l   $c200.w, a5                             ; 30942  4bf8c200  objeto_jogador2
loc_30946:
    tst.w   (a4, d0.w)                              ; 30946  4a740000
    bmi.b   loc_30954                               ; 3094A  6b08
    tst.b   (a0)+                                   ; 3094C  4a18
    beq.b   loc_3099C                               ; 3094E  674c
    tst.b   (a0)+                                   ; 30950  4a18
    beq.b   loc_3099C                               ; 30952  6748
loc_30954:
    movea.l a3, a5                                  ; 30954  2a4b
    move.w  $2c(a5), d1                             ; 30956  322d002c
    sub.w   $2c(a6), d1                             ; 3095A  926e002c  x_base
    move.w  $30(a5), d2                             ; 3095E  342d0030
    sub.w   $30(a6), d2                             ; 30962  946e0030  z_base
    move.l  (a4, d3.w), d0                          ; 30966  20343000
    lea.l   $31186(pc), a1                          ; 3096A  43fa081a
    moveq   #$0, d3                                 ; 3096E  7600
    move.b  $3d(a6), d3                             ; 30970  162e003d  temperamento
    add.w   d3, d3                                  ; 30974  d643
    add.b   $8(a6), d3                              ; 30976  d62e0008  numero_do_slot
    andi.w  #$e, d3                                 ; 3097A  0243000e
    move.w  (a1, d3.w), d3                          ; 3097E  36313000
    sub.l   d0, d3                                  ; 30982  9680
    bcs.b   loc_309F0                               ; 30984  656a
    neg.w   d1                                      ; 30986  4441
    neg.w   d2                                      ; 30988  4442
    cmpi.w  #$200, d3                               ; 3098A  0c430200
    bcc.b   loc_309F0                               ; 3098E  6460
    clr.w   $44(a6)                                 ; 30990  426e0044  alvo_vel_x
    clr.w   $4a(a6)                                 ; 30994  426e004a  alvo_vel_z
    bra.w   loc_30A90                               ; 30998  600000f6
loc_3099C:
    move.w  $2c(a5), d1                             ; 3099C  322d002c
    add.w   d7, d1                                  ; 309A0  d247
    sub.w   $2c(a6), d1                             ; 309A2  926e002c  x_base
    move.w  $30(a5), d2                             ; 309A6  342d0030
    sub.w   $30(a6), d2                             ; 309AA  946e0030  z_base
    move.w  d2, d3                                  ; 309AE  3602
    bpl.b   loc_309B4                               ; 309B0  6a02
    neg.w   d3                                      ; 309B2  4443
loc_309B4:
    cmpi.w  #$3, d3                                 ; 309B4  0c430003
    bcc.b   loc_309F0                               ; 309B8  6436
    tst.w   d7                                      ; 309BA  4a47
    beq.b   loc_309F0                               ; 309BC  6732
    bpl.b   loc_309C6                               ; 309BE  6a06
    move.w  d1, d3                                  ; 309C0  3601
    bmi.b   loc_309F0                               ; 309C2  6b2c
    bra.b   loc_309CC                               ; 309C4  6006
loc_309C6:
    move.w  d1, d3                                  ; 309C6  3601
    bpl.b   loc_309F0                               ; 309C8  6a26
    neg.w   d3                                      ; 309CA  4443
loc_309CC:
    cmpi.w  #$50, d3                                ; 309CC  0c430050
    bcs.b   loc_309F0                               ; 309D0  651e
    tst.b   $64(a6)                                 ; 309D2  4a2e0064  espera
    bne.b   loc_309F0                               ; 309D6  6618
    move.w  $ed32.w, d4                             ; 309D8  3838ed32  camera_x
    addi.w  #$a0, d4                                ; 309DC  064400a0
    sub.w   $2c(a6), d4                             ; 309E0  986e002c  x_base
    bpl.b   loc_309E8                               ; 309E4  6a02
    neg.w   d4                                      ; 309E6  4444
loc_309E8:
    cmpi.w  #$80, d4                                ; 309E8  0c440080
    bcs.w   loc_30B6C                               ; 309EC  6500017e
loc_309F0:
    moveq   #$0, d6                                 ; 309F0  7c00
    tst.w   d7                                      ; 309F2  4a47
    bmi.b   loc_309FC                               ; 309F4  6b06
    bne.b   loc_30A08                               ; 309F6  6610
    tst.w   d1                                      ; 309F8  4a41
    bpl.b   loc_30A08                               ; 309FA  6a0c
loc_309FC:
    bsr.b   sub_30A18                               ; 309FC  611a
    tst.w   d0                                      ; 309FE  4a40
    bmi.w   loc_30B56                               ; 30A00  6b000154
    bra.w   loc_30A90                               ; 30A04  6000008a
loc_30A08:
    neg.w   d1                                      ; 30A08  4441
    bsr.b   sub_30A18                               ; 30A0A  610c
    tst.w   d0                                      ; 30A0C  4a40
    bmi.w   loc_30B56                               ; 30A0E  6b000146
    neg.w   $44(a6)                                 ; 30A12  446e0044  alvo_vel_x
    bra.b   loc_30A90                               ; 30A16  6078

; --------------------------------------------------------------------------------
sub_30A18:
    tst.w   d1                                      ; 30A18  4a41
    bpl.b   sub_30A5E                               ; 30A1A  6a42
    tst.b   $64(a6)                                 ; 30A1C  4a2e0064  espera
    beq.b   loc_30A2C                               ; 30A20  670a
    bsr.w   sub_30A5E                               ; 30A22  6100003a
    neg.w   $44(a6)                                 ; 30A26  446e0044  alvo_vel_x
    rts                                             ; 30A2A  4e75
loc_30A2C:
    neg.w   d1                                      ; 30A2C  4441
    cmpi.w  #$10, d1                                ; 30A2E  0c410010
    bcc.b   loc_30A3E                               ; 30A32  640a
    tst.w   d2                                      ; 30A34  4a42
    beq.b   sub_30A5E                               ; 30A36  6726
    bset.b  #$1, d6                                 ; 30A38  08c60001
    bra.b   loc_30A62                               ; 30A3C  6024
loc_30A3E:
    bset.b  #$1, d6                                 ; 30A3E  08c60001
    move.w  d2, d3                                  ; 30A42  3602
    bpl.b   loc_30A48                               ; 30A44  6a02
    neg.w   d3                                      ; 30A46  4443
loc_30A48:
    cmpi.w  #$10, d3                                ; 30A48  0c430010
    bcs.b   loc_30A5A                               ; 30A4C  650c
    tst.b   d7                                      ; 30A4E  4a07
    beq.b   loc_30A72                               ; 30A50  6720
    cmpi.w  #$50, d1                                ; 30A52  0c410050
    bcc.b   loc_30A8C                               ; 30A56  6434
    bra.b   loc_30A72                               ; 30A58  6018
loc_30A5A:
    neg.w   d2                                      ; 30A5A  4442
    bra.b   loc_30A66                               ; 30A5C  6008

; --------------------------------------------------------------------------------
sub_30A5E:
    bset.b  #$0, d6                                 ; 30A5E  08c60000
loc_30A62:
    tst.w   d2                                      ; 30A62  4a42
    beq.b   loc_30A72                               ; 30A64  670c
loc_30A66:
    bpl.b   loc_30A6E                               ; 30A66  6a06
    bset.b  #$2, d6                                 ; 30A68  08c60002
    bra.b   loc_30A72                               ; 30A6C  6004
loc_30A6E:
    bset.b  #$3, d6                                 ; 30A6E  08c60003
loc_30A72:
    lea.l   $311aa(pc), a0                          ; 30A72  41fa0736
    andi.w  #$f, d6                                 ; 30A76  0246000f
    add.w   d6, d6                                  ; 30A7A  dc46
    add.w   d6, d6                                  ; 30A7C  dc46
    adda.w  d6, a0                                  ; 30A7E  d0c6
    move.w  (a0)+, $44(a6)                          ; 30A80  3d580044  alvo_vel_x
    move.w  (a0)+, $4a(a6)                          ; 30A84  3d58004a  alvo_vel_z
    moveq   #$0, d0                                 ; 30A88  7000
    rts                                             ; 30A8A  4e75
loc_30A8C:
    moveq   #$ff, d0                                ; 30A8C  70ff
    rts                                             ; 30A8E  4e75
loc_30A90:
    move.b  $58(a6), d0                             ; 30A90  102e0058  colisao
    andi.w  #$c0, d0                                ; 30A94  024000c0
    beq.b   loc_30AB4                               ; 30A98  671a
    move.w  $40(a6), d1                             ; 30A9A  322e0040  vel_x
    btst.b  #$6, d0                                 ; 30A9E  08000006
    bne.b   loc_30AA6                               ; 30AA2  6602
    neg.w   d1                                      ; 30AA4  4441
loc_30AA6:
    tst.w   d1                                      ; 30AA6  4a41
    bmi.b   loc_30AB4                               ; 30AA8  6b0a
    cmpi.w  #$41, $66(a6)                           ; 30AAA  0c6e00410066  altura_do_degrau
    bcs.w   loc_30C7A                               ; 30AB0  650001c8
loc_30AB4:
    moveq   #$0, d1                                 ; 30AB4  7200
    move.w  $2c(a5), d0                             ; 30AB6  302d002c
    sub.w   $2c(a6), d0                             ; 30ABA  906e002c  x_base
    beq.b   loc_30AE2                               ; 30ABE  6722
    tst.w   d0                                      ; 30AC0  4a40
    bpl.b   loc_30AD4                               ; 30AC2  6a10
    bset.b  #$7, $c(a6)                             ; 30AC4  08ee0007000c  direcao(b7)/costas(b4)
    tst.w   $44(a6)                                 ; 30ACA  4a6e0044  alvo_vel_x
    bmi.b   loc_30AE2                               ; 30ACE  6b12
    moveq   #$1, d1                                 ; 30AD0  7201
    bra.b   loc_30AE2                               ; 30AD2  600e
loc_30AD4:
    bclr.b  #$7, $c(a6)                             ; 30AD4  08ae0007000c  direcao(b7)/costas(b4)
    tst.w   $44(a6)                                 ; 30ADA  4a6e0044  alvo_vel_x
    bpl.b   loc_30AE2                               ; 30ADE  6a02
    moveq   #$1, d1                                 ; 30AE0  7201
loc_30AE2:
    bset.b  #$4, $c(a6)                             ; 30AE2  08ee0004000c  direcao(b7)/costas(b4)
    move.w  $30(a5), d0                             ; 30AE8  302d0030
    addq.w  #$4, d0                                 ; 30AEC  5840
    sub.w   $30(a6), d0                             ; 30AEE  906e0030  z_base
    bpl.b   loc_30AFA                               ; 30AF2  6a06
    bclr.b  #$4, $c(a6)                             ; 30AF4  08ae0004000c  direcao(b7)/costas(b4)
loc_30AFA:
    btst.b  #$4, $c(a6)                             ; 30AFA  082e0004000c  direcao(b7)/costas(b4)
    beq.b   loc_30B16                               ; 30B00  6714
    lea.l   $312c8(pc), a0                          ; 30B02  41fa07c4  script_312C8
    tst.w   $4a(a6)                                 ; 30B06  4a6e004a  alvo_vel_z
    bmi.b   loc_30B10                               ; 30B0A  6b04
    tst.w   d1                                      ; 30B0C  4a41
    beq.b   loc_30B28                               ; 30B0E  6718
loc_30B10:
    lea.l   $31312(pc), a0                          ; 30B10  41fa0800  script_31312
    bra.b   loc_30B28                               ; 30B14  6012
loc_30B16:
    lea.l   $31398(pc), a0                          ; 30B16  41fa0880  script_31398
    tst.w   $4a(a6)                                 ; 30B1A  4a6e004a  alvo_vel_z
    bpl.b   loc_30B24                               ; 30B1E  6a04
    tst.w   d1                                      ; 30B20  4a41
    beq.b   loc_30B28                               ; 30B22  6704
loc_30B24:
    lea.l   $313e2(pc), a0                          ; 30B24  41fa08bc  script_313E2
loc_30B28:
    cmp.b   $25(a6), d1                             ; 30B28  b22e0025
    beq.b   loc_30B36                               ; 30B2C  6708
    neg.b   $23(a6)                                 ; 30B2E  442e0023  passo_do_script
    addq.b  #$3, $23(a6)                            ; 30B32  562e0023  passo_do_script
loc_30B36:
    move.b  d1, $25(a6)                             ; 30B36  1d410025
    move.l  a0, $28(a6)                             ; 30B3A  2d480028  script
    tst.w   $44(a6)                                 ; 30B3E  4a6e0044  alvo_vel_x
    bne.w   loc_31126                               ; 30B42  660005e2
    tst.w   $4a(a6)                                 ; 30B46  4a6e004a  alvo_vel_z
    bne.w   loc_31126                               ; 30B4A  660005da
    addq.b  #$1, $24(a6)                            ; 30B4E  522e0024  duracao_do_passo
    bra.w   loc_31126                               ; 30B52  600005d2
loc_30B56:
    clr.b   $3c(a6)                                 ; 30B56  422e003c
    move.w  #$20, d0                                ; 30B5A  303c0020
    neg.w   d7                                      ; 30B5E  4447
    move.w  #$300, $44(a6)                          ; 30B60  3d7c03000044  alvo_vel_x
    lea.l   $31468(pc), a0                          ; 30B66  41fa0900  script_31468
    bra.b   loc_30B80                               ; 30B6A  6014
loc_30B6C:
    move.b  #$1, $3c(a6)                            ; 30B6C  1d7c0001003c
    move.w  #$ffa0, d0                              ; 30B72  303cffa0
    move.w  #$400, $44(a6)                          ; 30B76  3d7c04000044  alvo_vel_x
    lea.l   $314b2(pc), a0                          ; 30B7C  41fa0934  script_314B2
loc_30B80:
    move.l  a0, $28(a6)                             ; 30B80  2d480028  script
    bclr.b  #$7, $c(a6)                             ; 30B84  08ae0007000c  direcao(b7)/costas(b4)
    move.w  #$80, $42(a6)                           ; 30B8A  3d7c00800042  acel_x
    tst.w   d7                                      ; 30B90  4a47
    bmi.b   loc_30BA0                               ; 30B92  6b0c
    bset.b  #$7, $c(a6)                             ; 30B94  08ee0007000c  direcao(b7)/costas(b4)
    neg.w   $44(a6)                                 ; 30B9A  446e0044  alvo_vel_x
    neg.w   d0                                      ; 30B9E  4440
loc_30BA0:
    add.w   $2c(a5), d0                             ; 30BA0  d06d002c
    move.w  d0, $3a(a6)                             ; 30BA4  3d40003a
    move.b  #$2, $22(a6)                            ; 30BA8  1d7c00020022  estado
    moveq   #$0, d0                                 ; 30BAE  7000
    move.w  d0, $46(a6)                             ; 30BB0  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 30BB4  3d40004a  alvo_vel_z
    move.b  d0, $23(a6)                             ; 30BB8  1d400023  passo_do_script
    move.b  #$1, $24(a6)                            ; 30BBC  1d7c00010024  duracao_do_passo

; --------------------------------------------------------------------------------
azul_c_estado_02:
    move.w  $3a(a6), d0                             ; 30BC2  302e003a
    sub.w   $2c(a6), d0                             ; 30BC6  906e002c  x_base
    tst.w   $44(a6)                                 ; 30BCA  4a6e0044  alvo_vel_x
    bmi.b   loc_30BD6                               ; 30BCE  6b06
    tst.w   d0                                      ; 30BD0  4a40
    bpl.b   loc_30BDA                               ; 30BD2  6a06
    bra.b   loc_30BFA                               ; 30BD4  6024
loc_30BD6:
    tst.w   d0                                      ; 30BD6  4a40
    bpl.b   loc_30BFA                               ; 30BD8  6a20
loc_30BDA:
    move.b  $58(a6), d0                             ; 30BDA  102e0058  colisao
    andi.w  #$c0, d0                                ; 30BDE  024000c0
    beq.w   loc_31126                               ; 30BE2  67000542
    cmpi.w  #$41, $66(a6)                           ; 30BE6  0c6e00410066  altura_do_degrau
    bcs.w   loc_30C7A                               ; 30BEC  6500008c
    move.b  #$1e, $64(a6)                           ; 30BF0  1d7c001e0064  espera
    bra.w   loc_308A2                               ; 30BF6  6000fcaa
loc_30BFA:
    tst.b   $3c(a6)                                 ; 30BFA  4a2e003c
    bne.b   loc_30C04                               ; 30BFE  6604
    bra.w   loc_308A2                               ; 30C00  6000fca0
loc_30C04:
    move.b  #$3, $22(a6)                            ; 30C04  1d7c00030022  estado
    move.w  #$fd00, $4c(a6)                         ; 30C0A  3d7cfd00004c  vel_y
    clr.b   $23(a6)                                 ; 30C10  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 30C14  1d7c00010024  duracao_do_passo
    lea.l   $3162a(pc), a0                          ; 30C1A  41fa0a0e  script_3162A
    move.l  a0, $28(a6)                             ; 30C1E  2d480028  script
    bclr.b  #$4, $58(a6)                            ; 30C22  08ae00040058  colisao
    clr.b   $25(a6)                                 ; 30C28  422e0025

; --------------------------------------------------------------------------------
azul_c_estado_03:
    btst.b  #$4, $58(a6)                            ; 30C2C  082e00040058  colisao
    bne.b   loc_30C5C                               ; 30C32  6628
    tst.b   $25(a6)                                 ; 30C34  4a2e0025
    bne.b   loc_30C54                               ; 30C38  661a
    move.b  $58(a6), d0                             ; 30C3A  102e0058  colisao
    andi.w  #$c0, d0                                ; 30C3E  024000c0
    bne.b   loc_30C54                               ; 30C42  6610
    moveq   #$1, d5                                 ; 30C44  7a01
    move.l  a5, -(a7)                               ; 30C46  2f0d
    moveq   #$0, d0                                 ; 30C48  7000
    movea.l (a7)+, a5                               ; 30C4A  2a5f
    tst.b   d0                                      ; 30C4C  4a00
    beq.w   loc_31126                               ; 30C4E  670004d6
    bra.b   loc_30C5C                               ; 30C52  6008
loc_30C54:
    clr.w   $40(a6)                                 ; 30C54  426e0040  vel_x
    clr.w   $44(a6)                                 ; 30C58  426e0044  alvo_vel_x
loc_30C5C:
    move.b  #$80, d6                                ; 30C5C  1c3c0080
    moveq   #$0, d7                                 ; 30C60  7e00
    tst.w   $44(a6)                                 ; 30C62  4a6e0044  alvo_vel_x
    bmi.w   loc_308A2                               ; 30C66  6b00fc3a
    move.b  #$40, d6                                ; 30C6A  1c3c0040
    bra.w   loc_308A2                               ; 30C6E  6000fc32

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_30C72:
    move.b  #$5, $22(a6)                            ; 30C72  1d7c00050022  estado
    bra.b   loc_30C80                               ; 30C78  6006
loc_30C7A:
    move.b  #$4, $22(a6)                            ; 30C7A  1d7c00040022  estado
loc_30C80:
    lea.l   $31644(pc), a0                          ; 30C80  41fa09c2  script_31644
    move.l  a0, $28(a6)                             ; 30C84  2d480028  script
    move.b  #$7, $24(a6)                            ; 30C88  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 30C8E  7000
    move.b  d0, $23(a6)                             ; 30C90  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 30C94  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 30C98  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 30C9C  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 30CA0  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 30CA4  3d40004a  alvo_vel_z
    move.w  #$10, $42(a6)                           ; 30CA8  3d7c00100042  acel_x
    bclr.b  #$4, $58(a6)                            ; 30CAE  08ae00040058  colisao

; --------------------------------------------------------------------------------
azul_c_estado_04:
    cmpi.b  #$1, $23(a6)                            ; 30CB4  0c2e00010023  passo_do_script
    bcs.w   loc_31126                               ; 30CBA  6500046a
    bne.b   loc_30CE4                               ; 30CBE  6624
    cmpi.b  #$1, $24(a6)                            ; 30CC0  0c2e00010024  duracao_do_passo
    bne.w   loc_31126                               ; 30CC6  6600045e
    move.w  #$fa00, d0                              ; 30CCA  303cfa00
    cmpi.b  #$4, $22(a6)                            ; 30CCE  0c2e00040022  estado
    beq.b   loc_30CDA                               ; 30CD4  6704
    move.w  #$f800, d0                              ; 30CD6  303cf800
loc_30CDA:
    move.w  d0, $4c(a6)                             ; 30CDA  3d40004c  vel_y
    bclr.b  #$4, $58(a6)                            ; 30CDE  08ae00040058  colisao
loc_30CE4:
    btst.b  #$4, $58(a6)                            ; 30CE4  082e00040058  colisao
    bne.b   loc_30D1A                               ; 30CEA  662e
    move.b  #$ff, $24(a6)                           ; 30CEC  1d7c00ff0024  duracao_do_passo
    move.b  #$2, $23(a6)                            ; 30CF2  1d7c00020023  passo_do_script
    tst.b   $4c(a6)                                 ; 30CF8  4a2e004c  vel_y
    bmi.b   loc_30D04                               ; 30CFC  6b06
    move.b  #$3, $23(a6)                            ; 30CFE  1d7c00030023  passo_do_script
loc_30D04:
    move.w  #$ff00, d1                              ; 30D04  323cff00
    btst.b  #$7, $c(a6)                             ; 30D08  082e0007000c  direcao(b7)/costas(b4)
    bne.b   loc_30D12                               ; 30D0E  6602
    neg.w   d1                                      ; 30D10  4441
loc_30D12:
    move.w  d1, $44(a6)                             ; 30D12  3d410044  alvo_vel_x
    bra.w   loc_31126                               ; 30D16  6000040e
loc_30D1A:
    cmpi.b  #$4, $23(a6)                            ; 30D1A  0c2e00040023  passo_do_script
    beq.b   loc_30D4A                               ; 30D20  6728
    move.b  #$4, $22(a6)                            ; 30D22  1d7c00040022  estado
    lea.l   $31644(pc), a0                          ; 30D28  41fa091a  script_31644
    move.l  a0, $28(a6)                             ; 30D2C  2d480028  script
    move.b  #$4, $23(a6)                            ; 30D30  1d7c00040023  passo_do_script
    move.b  #$7, $24(a6)                            ; 30D36  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 30D3C  7000
    move.w  d0, $40(a6)                             ; 30D3E  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 30D42  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 30D46  3d400044  alvo_vel_x
loc_30D4A:
    cmpi.b  #$1, $24(a6)                            ; 30D4A  0c2e00010024  duracao_do_passo
    beq.w   loc_3083A                               ; 30D50  6700fae8
    bra.w   loc_31126                               ; 30D54  600003d0
loc_30D58:
    move.b  #$18, $22(a6)                           ; 30D58  1d7c00180022  estado
    lea.l   $3169e(pc), a0                          ; 30D5E  41fa093e  script_3169E
    move.l  a0, $28(a6)                             ; 30D62  2d480028  script
    move.b  #$7, $24(a6)                            ; 30D66  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 30D6C  7000
    move.b  d0, $23(a6)                             ; 30D6E  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 30D72  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 30D76  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 30D7A  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 30D7E  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 30D82  3d40004a  alvo_vel_z
    move.w  #$10, $42(a6)                           ; 30D86  3d7c00100042  acel_x
    bclr.b  #$4, $58(a6)                            ; 30D8C  08ae00040058  colisao

; --------------------------------------------------------------------------------
azul_c_estado_24:
    cmpi.b  #$1, $23(a6)                            ; 30D92  0c2e00010023  passo_do_script
    bcs.w   loc_31126                               ; 30D98  6500038c
    bne.b   loc_30DB4                               ; 30D9C  6616
    cmpi.b  #$1, $24(a6)                            ; 30D9E  0c2e00010024  duracao_do_passo
    bne.w   loc_31126                               ; 30DA4  66000380
    move.w  #$fa00, $4c(a6)                         ; 30DA8  3d7cfa00004c  vel_y
    bclr.b  #$4, $58(a6)                            ; 30DAE  08ae00040058  colisao
loc_30DB4:
    btst.b  #$4, $58(a6)                            ; 30DB4  082e00040058  colisao
    bne.b   loc_30DEA                               ; 30DBA  662e
    move.b  #$ff, $24(a6)                           ; 30DBC  1d7c00ff0024  duracao_do_passo
    move.b  #$2, $23(a6)                            ; 30DC2  1d7c00020023  passo_do_script
    tst.b   $4c(a6)                                 ; 30DC8  4a2e004c  vel_y
    bmi.b   loc_30DD4                               ; 30DCC  6b06
    move.b  #$3, $23(a6)                            ; 30DCE  1d7c00030023  passo_do_script
loc_30DD4:
    move.w  #$ff00, d1                              ; 30DD4  323cff00
    btst.b  #$7, $c(a6)                             ; 30DD8  082e0007000c  direcao(b7)/costas(b4)
    bne.b   loc_30DE2                               ; 30DDE  6602
    neg.w   d1                                      ; 30DE0  4441
loc_30DE2:
    move.w  d1, $44(a6)                             ; 30DE2  3d410044  alvo_vel_x
    bra.w   loc_31126                               ; 30DE6  6000033e
loc_30DEA:
    cmpi.b  #$4, $23(a6)                            ; 30DEA  0c2e00040023  passo_do_script
    beq.b   loc_30E0C                               ; 30DF0  671a
    move.b  #$4, $23(a6)                            ; 30DF2  1d7c00040023  passo_do_script
    move.b  #$7, $24(a6)                            ; 30DF8  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 30DFE  7000
    move.w  d0, $40(a6)                             ; 30E00  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 30E04  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 30E08  3d400044  alvo_vel_x
loc_30E0C:
    cmpi.b  #$1, $24(a6)                            ; 30E0C  0c2e00010024  duracao_do_passo
    beq.w   loc_31042                               ; 30E12  6700022e
    bra.w   loc_31126                               ; 30E16  6000030e

; --------------------------------------------------------------------------------
azul_c_estado_25:
    move.w  $ec2a.w, d0                             ; 30E1A  3038ec2a  contador_de_quadros
    andi.w  #$7, d0                                 ; 30E1E  02400007
    cmp.b   $f(a6), d0                              ; 30E22  b02e000f  fase_de_decisao
    beq.b   loc_30E2C                               ; 30E26  6704
    moveq   #$ff, d3                                ; 30E28  76ff
    rts                                             ; 30E2A  4e75
loc_30E2C:
    lea.l   $3126e(pc), a1                          ; 30E2C  43fa0440  tabela_de_alcance_dos_golpes_azul_c
    jmp     ia_escolhe_ataque                       ; 30E30  4ef90000a95a
loc_30E36:
    lea.l   $3128a(pc), a0                          ; 30E36  41fa0452  tabela_de_golpes_azul_c
    add.w   d3, d3                                  ; 30E3A  d643
    add.w   d3, d3                                  ; 30E3C  d643
    movea.l (a0, d3.w), a0                          ; 30E3E  20703000
    jmp     (a0)                                    ; 30E42  4ed0

; --------------------------------------------------------------------------------
azul_c_estado_40:
    move.b  #$f, $22(a6)                            ; 30E44  1d7c000f0022  estado
    lea.l   $31538(pc), a0                          ; 30E4A  41fa06ec  script_31538
    move.l  a0, $28(a6)                             ; 30E4E  2d480028  script
    move.b  #$1, $24(a6)                            ; 30E52  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 30E58  7000
    move.b  d0, $23(a6)                             ; 30E5A  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 30E5E  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 30E62  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 30E66  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 30E6A  3d400046  vel_z
    move.w  d0, $48(a6)                             ; 30E6E  3d400048  acel_z
    move.w  d0, $4a(a6)                             ; 30E72  3d40004a  alvo_vel_z

; --------------------------------------------------------------------------------
azul_c_estado_15:
    tst.b   $23(a6)                                 ; 30E76  4a2e0023  passo_do_script
    bne.b   loc_30E98                               ; 30E7A  661c
    cmpi.b  #$2, $24(a6)                            ; 30E7C  0c2e00020024  duracao_do_passo
    bcs.w   loc_31126                               ; 30E82  650002a2
    beq.w   loc_3083A                               ; 30E86  6700f9b2
    bsr.w   azul_c_estado_25                        ; 30E8A  6100ff8e
    tst.w   d3                                      ; 30E8E  4a43
    bpl.w   loc_30E36                               ; 30E90  6a00ffa4
    bra.w   loc_31126                               ; 30E94  60000290
loc_30E98:
    cmpi.b  #$3, $23(a6)                            ; 30E98  0c2e00030023  passo_do_script
    bne.w   loc_31126                               ; 30E9E  66000286
    cmpi.b  #$1, $24(a6)                            ; 30EA2  0c2e00010024  duracao_do_passo
    bne.w   loc_31126                               ; 30EA8  6600027c
    move.l  a6, -(a7)                               ; 30EAC  2f0e
    jsr     sub_0C18E                               ; 30EAE  4eb90000c18e
    bcc.b   loc_30EC2                               ; 30EB4  640c
    subq.w  #$1, $ed5a.w                            ; 30EB6  5378ed5a  inimigos_vivos
    movea.l (a7), a5                                ; 30EBA  2a57
    jsr     sub_2ECA8                               ; 30EBC  4eb90002eca8
loc_30EC2:
    movea.l (a7)+, a6                               ; 30EC2  2c5f
    bra.w   loc_31126                               ; 30EC4  60000260

; --------------------------------------------------------------------------------
sub_30EC8:
    move.b  #$b, $22(a6)                            ; 30EC8  1d7c000b0022  estado
    lea.l   $3173a(pc), a0                          ; 30ECE  41fa086a  script_3173A
    clr.b   $79(a6)                                 ; 30ED2  422e0079  golpe_recebido
    move.l  a0, $28(a6)                             ; 30ED6  2d480028  script
    clr.b   $23(a6)                                 ; 30EDA  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 30EDE  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 30EE4  7000
    move.b  d0, $7b(a6)                             ; 30EE6  1d40007b  vulnerabilidade
    move.w  d0, $40(a6)                             ; 30EEA  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 30EEE  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 30EF2  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 30EF6  3d40004a  alvo_vel_z
    bra.b   sub_30F12                               ; 30EFA  6016

; --------------------------------------------------------------------------------
azul_c_estado_11:
    tst.b   $23(a6)                                 ; 30EFC  4a2e0023  passo_do_script
    bne.w   loc_31126                               ; 30F00  66000224
    cmpi.b  #$2, $24(a6)                            ; 30F04  0c2e00020024  duracao_do_passo
    bne.w   loc_31126                               ; 30F0A  6600021a
    bra.w   loc_3083A                               ; 30F0E  6000f92a

; --------------------------------------------------------------------------------
sub_30F12:
    lea.l   $e500.w, a0                             ; 30F12  41f8e500  montarias_livres
    moveq   #$f, d0                                 ; 30F16  700f
    move.b  $8(a6), d1                              ; 30F18  122e0008  numero_do_slot
loc_30F1C:
    cmp.b   (a0), d1                                ; 30F1C  b210
    beq.b   loc_30F2A                               ; 30F1E  670a
    addq.l  #$2, a0                                 ; 30F20  5488
    dbra    d0, loc_30F1C                           ; 30F22  51c8fff8
    bra.w   azul_c_estado_13                        ; 30F26  60000136
loc_30F2A:
    clr.w   (a0)                                    ; 30F2A  4250
    rts                                             ; 30F2C  4e75

; --------------------------------------------------------------------------------
sub_30F2E:
    moveq   #$95, d0                                ; 30F2E  7095
    move.b  #$6, $22(a6)                            ; 30F30  1d7c00060022  estado
    lea.l   $316e6(pc), a0                          ; 30F36  41fa07ae  script_316E6
    move.b  #$ff, $7b(a6)                           ; 30F3A  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 30F40  422e0079  golpe_recebido
    move.l  a0, $28(a6)                             ; 30F44  2d480028  script
    jsr     toca_som                                ; 30F48  4eb900003616  Poe o comando D0 na fila $EC40.
    clr.b   $23(a6)                                 ; 30F4E  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 30F52  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 30F58  7000
    move.w  d0, $40(a6)                             ; 30F5A  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 30F5E  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 30F62  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 30F66  3d40004a  alvo_vel_z
    rts                                             ; 30F6A  4e75

; --------------------------------------------------------------------------------
azul_c_estado_26:
    bsr.b   sub_30F2E                               ; 30F6C  61c0
    move.l  a6, -(a7)                               ; 30F6E  2f0e
    jsr     sub_0C18E                               ; 30F70  4eb90000c18e
    bcc.b   loc_30FBE                               ; 30F76  6446
    movea.l (a7), a5                                ; 30F78  2a57
    move.w  $10(a5), $2c(a6)                        ; 30F7A  3d6d0010002c  x_base
    move.w  $14(a5), $30(a6)                        ; 30F80  3d6d00140030  z_base
    move.w  $18(a5), $34(a6)                        ; 30F86  3d6d00180034  y_base
    move.b  $c(a5), $c(a6)                          ; 30F8C  1d6d000c000c  direcao(b7)/costas(b4)
    move.b  $f0(a5), $70(a6)                        ; 30F92  1d6d00f00070  energia
    move.b  $7a(a5), $7a(a6)                        ; 30F98  1d6d007a007a
    move.b  $5b(a5), $5b(a6)                        ; 30F9E  1d6d005b005b
    move.b  $bf(a5), d0                             ; 30FA4  102d00bf
    move.b  d0, $3f(a6)                             ; 30FA8  1d40003f  variante
    andi.w  #$f, d0                                 ; 30FAC  0240000f
    add.w   d0, d0                                  ; 30FB0  d040
    add.w   d0, d0                                  ; 30FB2  d040
    lea.l   $31196(pc), a0                          ; 30FB4  41fa01e0  tabela_31196
    movea.l (a0, d0.w), a0                          ; 30FB8  20700000
    jsr     (a0)                                    ; 30FBC  4e90
loc_30FBE:
    movea.l (a7)+, a6                               ; 30FBE  2c5f
    rts                                             ; 30FC0  4e75

; --------------------------------------------------------------------------------
azul_c_estado_06:
    tst.b   $23(a6)                                 ; 30FC2  4a2e0023  passo_do_script
    bne.w   loc_31126                               ; 30FC6  6600015e
    cmpi.b  #$2, $24(a6)                            ; 30FCA  0c2e00020024  duracao_do_passo
    bne.w   loc_31126                               ; 30FD0  66000154

; --------------------------------------------------------------------------------
azul_c_estado_32:
    cmpi.w  #$654, $26(a6)                          ; 30FD4  0c6e06540026  temporizador
    bcs.b   loc_30FE2                               ; 30FDA  6506
    move.w  #$654, $26(a6)                          ; 30FDC  3d7c06540026  temporizador
loc_30FE2:
    bset.b  #$2, $80(a6)                            ; 30FE2  08ee00020080  objeto_acoplado
    move.b  #$c, $22(a6)                            ; 30FE8  1d7c000c0022  estado
    lea.l   $31774(pc), a0                          ; 30FEE  41fa0784  script_31774
    move.l  a0, $28(a6)                             ; 30FF2  2d480028  script
    clr.b   $23(a6)                                 ; 30FF6  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 30FFA  1d7c00010024  duracao_do_passo
    subq.w  #$1, $ed5a.w                            ; 31000  5378ed5a  inimigos_vivos
    lea.l   $e500.w, a0                             ; 31004  41f8e500  montarias_livres
    moveq   #$f, d0                                 ; 31008  700f
loc_3100A:
    tst.b   (a0)                                    ; 3100A  4a10
    beq.b   loc_31018                               ; 3100C  670a
    addq.l  #$2, a0                                 ; 3100E  5488
    dbra    d0, loc_3100A                           ; 31010  51c8fff8
    bra.w   azul_c_estado_12                        ; 31014  60000008
loc_31018:
    move.b  $8(a6), (a0)+                           ; 31018  10ee0008  numero_do_slot
    clr.b   (a0)                                    ; 3101C  4210

; --------------------------------------------------------------------------------
azul_c_estado_12:
    cmpi.b  #$3, $65(a6)                            ; 3101E  0c2e00030065
    bcc.b   loc_3103E                               ; 31024  6418
    cmpi.w  #$708, $26(a6)                          ; 31026  0c6e07080026  temporizador
    bcc.b   loc_3103E                               ; 3102C  6410
    moveq   #$2, d7                                 ; 3102E  7e02
    jsr     sub_0C9BC                               ; 31030  4eb90000c9bc
    bcs.w   sub_30F12                               ; 31036  6500feda
    bra.w   loc_31126                               ; 3103A  600000ea
loc_3103E:
    bsr.w   sub_30F12                               ; 3103E  6100fed2
loc_31042:
    move.b  #$d, $22(a6)                            ; 31042  1d7c000d0022  estado
    clr.b   $23(a6)                                 ; 31048  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 3104C  1d7c00010024  duracao_do_passo
    move.w  #$80, $42(a6)                           ; 31052  3d7c00800042  acel_x
    move.w  #$80, $48(a6)                           ; 31058  3d7c00800048  acel_z

; --------------------------------------------------------------------------------
azul_c_estado_13:
    jsr     sub_0C0DA                               ; 3105E  4eb90000c0da
    moveq   #$8, d0                                 ; 31064  7008
    sub.w   $14(a6), d6                             ; 31066  9c6e0014  z
    bcc.b   loc_31070                               ; 3106A  6404
    neg.w   d6                                      ; 3106C  4446
    moveq   #$4, d0                                 ; 3106E  7004
loc_31070:
    cmpi.w  #$8, d6                                 ; 31070  0c460008
    bcc.b   loc_31078                               ; 31074  6402
    moveq   #$0, d0                                 ; 31076  7000
loc_31078:
    bset.b  #$1, d0                                 ; 31078  08c00001
    move.w  $ed32.w, d6                             ; 3107C  3c38ed32  camera_x
    cmpi.w  #$1200, d6                              ; 31080  0c461200
    bcs.b   loc_31096                               ; 31084  6510
    cmpi.w  #$12c0, d6                              ; 31086  0c4612c0
    bcc.b   loc_3109E                               ; 3108A  6412
    addi.w  #$a0, d6                                ; 3108C  064600a0
    sub.w   $10(a6), d6                             ; 31090  9c6e0010  x
    bcc.b   loc_3109E                               ; 31094  6408
loc_31096:
    bset.b  #$0, d0                                 ; 31096  08c00000
    bclr.b  #$1, d0                                 ; 3109A  08800001
loc_3109E:
    move.w  d0, d6                                  ; 3109E  3c00
    lea.l   $311aa(pc), a0                          ; 310A0  41fa0108
    andi.w  #$f, d6                                 ; 310A4  0246000f
    add.w   d6, d6                                  ; 310A8  dc46
    add.w   d6, d6                                  ; 310AA  dc46
    adda.w  d6, a0                                  ; 310AC  d0c6
    move.w  (a0)+, d1                               ; 310AE  3218
    add.w   d1, d1                                  ; 310B0  d241
    add.w   d1, d1                                  ; 310B2  d241
    move.w  d1, $44(a6)                             ; 310B4  3d410044  alvo_vel_x
    move.w  (a0)+, d1                               ; 310B8  3218
    add.w   d1, d1                                  ; 310BA  d241
    add.w   d1, d1                                  ; 310BC  d241
    move.w  d1, $4a(a6)                             ; 310BE  3d41004a  alvo_vel_z
    lea.l   $3142c(pc), a0                          ; 310C2  41fa0368  script_3142C
    btst.b  #$2, d0                                 ; 310C6  08000002
    bne.b   loc_310DA                               ; 310CA  660e
    lea.l   $3135c(pc), a0                          ; 310CC  41fa028e  script_3135C
    btst.b  #$3, d0                                 ; 310D0  08000003
    bne.b   loc_310DA                               ; 310D4  6604
    lea.l   $314fc(pc), a0                          ; 310D6  41fa0424  script_314FC
loc_310DA:
    move.l  a0, $28(a6)                             ; 310DA  2d480028  script
    bset.b  #$7, $c(a6)                             ; 310DE  08ee0007000c  direcao(b7)/costas(b4)
    btst.b  #$1, d0                                 ; 310E4  08000001
    bne.b   loc_310F0                               ; 310E8  6606
    bclr.b  #$7, $c(a6)                             ; 310EA  08ae0007000c  direcao(b7)/costas(b4)
loc_310F0:
    move.b  $58(a6), d0                             ; 310F0  102e0058  colisao
    andi.b  #$c0, d0                                ; 310F4  020000c0
    beq.w   loc_31126                               ; 310F8  6700002c
    cmpi.w  #$41, $66(a6)                           ; 310FC  0c6e00410066  altura_do_degrau
    bcs.w   loc_30D58                               ; 31102  6500fc54
    bra.w   loc_31126                               ; 31106  6000001e

; --------------------------------------------------------------------------------
sub_3110A:
    move.b  #$e, $22(a6)                            ; 3110A  1d7c000e0022  estado
    rts                                             ; 31110  4e75

; --------------------------------------------------------------------------------
azul_c_estado_14:
    clr.b   $7b(a6)                                 ; 31112  422e007b  vulnerabilidade
    clr.w   $0(a6)                                  ; 31116  426e0000  flags
    jsr     libera_paleta                           ; 3111A  4eb90000400e  Libera a linha de paleta do objeto.
    jmp     oculta_sprite                           ; 31120  4ef900004400
loc_31126:
    jsr     acelera_x                               ; 31126  4eb9000045c4  Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z                               ; 3112C  4eb9000045d8  Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade                               ; 31132  4eb900004626  Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao                         ; 31138  4eb90000458e  Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     colisao_cenario                         ; 3113E  4eb90000c42c  Compara com o mapa de alturas.
    jsr     ia_distancias                           ; 31144  4eb90000ca6e  Distancia ao quadrado ate cada jogador e escolha do alvo.
    jsr     script_com_caixa_salvando               ; 3114A  4eb90000bd54  Salva a posicao base e cai em $BD66.
    jsr     sub_0ADB2                               ; 31150  4eb90000adb2
    tst.b   d0                                      ; 31156  4a00
    beq.b   loc_31168                               ; 31158  670e
    cmpi.b  #$3, $22(a6)                            ; 3115A  0c2e00030022  estado
    bne.b   loc_31168                               ; 31160  6606
    move.b  #$1, $25(a6)                            ; 31162  1d7c00010025
loc_31168:
    jmp     desenha_base_centro                     ; 31168  4ef9000041fa
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 3116E
    dc.w    $4E71,$4E71,$4E71,$4E71,$2900,$1900,$2100,$1100; 3117E
    dc.w    $0D00,$1D00,$1500,$2500                     ; 3118E

tabela_31196:            ; 31196
    dc.l    sub_1C80A                                   ; [00] $1C80A
    dc.l    sub_1C828                                   ; [01] $1C828
    dc.l    sub_1DC2C                                   ; [02] $1DC2C
    dc.l    sub_1F006                                   ; [03] $1F006
    dc.l    sub_203FA                                   ; [04] $203FA
    dc.w    $0000,$0000,$0180,$0000,$FE80,$0000,$0000,$0000; 311AA
    dc.w    $0000,$FE80,$0110,$FEF0,$FEF0,$FEF0,$0000,$0000; 311BA
    dc.w    $0000,$0180,$0110,$0110,$FEF0,$0110,$0000,$0000; 311CA
    dc.w    $0000,$0000,$0000,$0000,$0000,$0000,$0000,$0000; 311DA

tabela_de_estados_azul_c:            ; 311EA
    dc.l    azul_c_estado_00                            ; [00] $30864
    dc.l    azul_c_estado_01                            ; [01] $308BC
    dc.l    azul_c_estado_02                            ; [02] $30BC2
    dc.l    azul_c_estado_03                            ; [03] $30C2C
    dc.l    azul_c_estado_04                            ; [04] $30CB4
    dc.l    azul_c_estado_04                            ; [05] $30CB4
    dc.l    azul_c_estado_06                            ; [06] $30FC2
    dc.l    azul_c_estado_06                            ; [07] $30FC2
    dc.l    azul_c_estado_06                            ; [08] $30FC2
    dc.l    azul_c_estado_06                            ; [09] $30FC2
    dc.l    azul_c_estado_06                            ; [10] $30FC2
    dc.l    azul_c_estado_11                            ; [11] $30EFC
    dc.l    azul_c_estado_12                            ; [12] $3101E
    dc.l    azul_c_estado_13                            ; [13] $3105E
    dc.l    azul_c_estado_14                            ; [14] $31112
    dc.l    azul_c_estado_15                            ; [15] $30E76
    dc.l    azul_c_estado_15                            ; [16] $30E76
    dc.l    azul_c_estado_15                            ; [17] $30E76
    dc.l    azul_c_estado_15                            ; [18] $30E76
    dc.l    azul_c_estado_15                            ; [19] $30E76
    dc.l    azul_c_estado_15                            ; [20] $30E76
    dc.l    azul_c_estado_15                            ; [21] $30E76
    dc.l    azul_c_estado_15                            ; [22] $30E76
    dc.l    azul_c_estado_15                            ; [23] $30E76
    dc.l    azul_c_estado_24                            ; [24] $30D92
    dc.l    azul_c_estado_25                            ; [25] $30E1A
tabela_de_reacoes_azul_c:            ; 31252
    dc.l    azul_c_estado_26                            ; [00] $30F6C
    dc.l    azul_c_estado_26                            ; [01] $30F6C
    dc.l    azul_c_estado_26                            ; [02] $30F6C
    dc.l    azul_c_estado_26                            ; [03] $30F6C
    dc.l    azul_c_estado_26                            ; [04] $30F6C
    dc.l    azul_c_estado_26                            ; [05] $30F6C
    dc.l    azul_c_estado_32                            ; [06] $30FD4
tabela_de_alcance_dos_golpes_azul_c:            ; 3126E
    dc.l    azul_c_estado_33                            ; [00] $31538
    dc.l    azul_c_estado_33                            ; [01] $31538
    dc.l    azul_c_estado_33                            ; [02] $31538
    dc.l    azul_c_estado_33                            ; [03] $31538
    dc.l    azul_c_estado_33                            ; [04] $31538
    dc.l    azul_c_estado_33                            ; [05] $31538
    dc.l    azul_c_estado_33                            ; [06] $31538
tabela_de_golpes_azul_c:            ; 3128A
    dc.l    azul_c_estado_40                            ; [00] $30E44
    dc.l    azul_c_estado_40                            ; [01] $30E44
    dc.l    azul_c_estado_40                            ; [02] $30E44
    dc.l    azul_c_estado_40                            ; [03] $30E44
    dc.l    azul_c_estado_40                            ; [04] $30E44
    dc.l    azul_c_estado_40                            ; [05] $30E44
    dc.l    azul_c_estado_40                            ; [06] $30E44
    dc.w    $0000,$00FF,$0000,$0000                     ; 312A6

script_312AE:                    ; 312AE  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur  30  flags 1  dx   -6  dy    0  quadro  625   caixa [-6, 18, -60, 0]
    dc.b    $1E,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71
    dc.w    $83CF,$0EE4,$0000,$00FF,$0000,$0000         ; 312BC

script_312C8:                    ; 312C8  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   6  flags 1  dx   10  dy   11  quadro  613   caixa [-22, 2, -71, -11]
    ; dur   6  flags 1  dx    9  dy   12  quadro  614   caixa [-21, 3, -72, -12]
    ; dur   6  flags 1  dx    6  dy    2  quadro  615   caixa [-18, 6, -62, -2]
    ; dur   6  flags 1  dx    7  dy    3  quadro  616   caixa [-19, 5, -63, -3]
    dc.b    $06,$01,$00,$0A,$00,$0B,$EA,$02,$B9,$F5,$02,$65
    dc.b    $06,$01,$00,$09,$00,$0C,$EB,$03,$B8,$F4,$02,$66
    dc.b    $06,$01,$00,$06,$00,$02,$EE,$06,$C2,$FE,$02,$67
    dc.b    $06,$01,$00,$07,$00,$03,$ED,$05,$C1,$FD,$02,$68
    dc.w    $83CC,$FFE5,$83CC,$00E5,$83CC,$03EE,$83CC,$02EE; 312FA
    dc.w    $0000,$00FF,$0000,$0000                     ; 3130A

script_31312:                    ; 31312  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   6  flags 1  dx    7  dy    3  quadro  616   caixa [-19, 5, -63, -3]
    ; dur   6  flags 1  dx    6  dy    2  quadro  615   caixa [-18, 6, -62, -2]
    ; dur   6  flags 1  dx    9  dy   12  quadro  614   caixa [-21, 3, -72, -12]
    ; dur   6  flags 1  dx   10  dy   11  quadro  613   caixa [-22, 2, -71, -11]
    dc.b    $06,$01,$00,$07,$00,$03,$ED,$05,$C1,$FD,$02,$68
    dc.b    $06,$01,$00,$06,$00,$02,$EE,$06,$C2,$FE,$02,$67
    dc.b    $06,$01,$00,$09,$00,$0C,$EB,$03,$B8,$F4,$02,$66
    dc.b    $06,$01,$00,$0A,$00,$0B,$EA,$02,$B9,$F5,$02,$65
    dc.w    $83CC,$02EE,$83CC,$03EE,$83CC,$00E5,$83CC,$FFE5; 31344
    dc.w    $0000,$00FF,$0000,$0000                     ; 31354

script_3135C:                    ; 3135C  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   4  flags 1  dx   10  dy   11  quadro  613   caixa [-22, 2, -71, -11]
    ; dur   4  flags 1  dx    9  dy   12  quadro  614   caixa [-21, 3, -72, -12]
    ; dur   4  flags 1  dx    6  dy    2  quadro  615   caixa [-18, 6, -62, -2]
    ; dur   4  flags 1  dx    7  dy    3  quadro  616   caixa [-19, 5, -63, -3]
    dc.b    $04,$01,$00,$0A,$00,$0B,$EA,$02,$B9,$F5,$02,$65
    dc.b    $04,$01,$00,$09,$00,$0C,$EB,$03,$B8,$F4,$02,$66
    dc.b    $04,$01,$00,$06,$00,$02,$EE,$06,$C2,$FE,$02,$67
    dc.b    $04,$01,$00,$07,$00,$03,$ED,$05,$C1,$FD,$02,$68
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 3138E

script_31398:                    ; 31398  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   6  flags 1  dx   -5  dy    0  quadro  617   caixa [-7, 17, -60, 0]
    ; dur   6  flags 1  dx   -6  dy    5  quadro  618   caixa [-6, 18, -65, -5]
    ; dur   6  flags 1  dx    4  dy    3  quadro  619   caixa [-16, 8, -63, -3]
    ; dur   6  flags 1  dx   -4  dy    3  quadro  620   caixa [-8, 16, -63, -3]
    dc.b    $06,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$69
    dc.b    $06,$01,$FF,$FA,$00,$05,$FA,$12,$BF,$FB,$02,$6A
    dc.b    $06,$01,$00,$04,$00,$03,$F0,$08,$C1,$FD,$02,$6B
    dc.b    $06,$01,$FF,$FC,$00,$03,$F8,$10,$C1,$FD,$02,$6C
    dc.w    $83CD,$0AEF,$83CD,$0CEB,$83CD,$03EC,$83CD,$0AED; 313CA
    dc.w    $0000,$00FF,$0000,$0000                     ; 313DA

script_313E2:                    ; 313E2  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   6  flags 1  dx   -4  dy    3  quadro  620   caixa [-8, 16, -63, -3]
    ; dur   6  flags 1  dx    4  dy    3  quadro  619   caixa [-16, 8, -63, -3]
    ; dur   6  flags 1  dx   -6  dy    5  quadro  618   caixa [-6, 18, -65, -5]
    ; dur   6  flags 1  dx   -5  dy    0  quadro  617   caixa [-7, 17, -60, 0]
    dc.b    $06,$01,$FF,$FC,$00,$03,$F8,$10,$C1,$FD,$02,$6C
    dc.b    $06,$01,$00,$04,$00,$03,$F0,$08,$C1,$FD,$02,$6B
    dc.b    $06,$01,$FF,$FA,$00,$05,$FA,$12,$BF,$FB,$02,$6A
    dc.b    $06,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$69
    dc.w    $83CD,$0AED,$83CD,$03EC,$83CD,$0CEB,$83CD,$0AEF; 31414
    dc.w    $0000,$00FF,$0000,$0000                     ; 31424

script_3142C:                    ; 3142C  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   4  flags 1  dx   -5  dy    0  quadro  617   caixa [-7, 17, -60, 0]
    ; dur   4  flags 1  dx   -6  dy    5  quadro  618   caixa [-6, 18, -65, -5]
    ; dur   4  flags 1  dx    4  dy    3  quadro  619   caixa [-16, 8, -63, -3]
    ; dur   4  flags 1  dx   -4  dy    3  quadro  620   caixa [-8, 16, -63, -3]
    dc.b    $04,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$69
    dc.b    $04,$01,$FF,$FA,$00,$05,$FA,$12,$BF,$FB,$02,$6A
    dc.b    $04,$01,$00,$04,$00,$03,$F0,$08,$C1,$FD,$02,$6B
    dc.b    $04,$01,$FF,$FC,$00,$03,$F8,$10,$C1,$FD,$02,$6C
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 3145E

script_31468:                    ; 31468  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   6  flags 1  dx    2  dy    0  quadro  621   caixa [-14, 10, -60, 0]
    ; dur   6  flags 1  dx   -5  dy    0  quadro  622   caixa [-7, 17, -60, 0]
    ; dur   6  flags 1  dx   -2  dy   -2  quadro  623   caixa [-10, 14, -58, 2]
    ; dur   6  flags 1  dx   -5  dy   -2  quadro  624   caixa [-7, 17, -58, 2]
    dc.b    $06,$01,$00,$02,$00,$00,$F2,$0A,$C4,$00,$02,$6D
    dc.b    $06,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$6E
    dc.b    $06,$01,$FF,$FE,$FF,$FE,$F6,$0E,$C6,$02,$02,$6F
    dc.b    $06,$01,$FF,$FB,$FF,$FE,$F9,$11,$C6,$02,$02,$70
    dc.w    $83CF,$06E4,$83CF,$0DE2,$83CF,$0AE6,$83CF,$0DE4; 3149A
    dc.w    $0000,$00FF,$0000,$0000                     ; 314AA

script_314B2:                    ; 314B2  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   4  flags 1  dx    2  dy    0  quadro  621   caixa [-14, 10, -60, 0]
    ; dur   4  flags 1  dx   -5  dy    0  quadro  622   caixa [-7, 17, -60, 0]
    ; dur   4  flags 1  dx   -2  dy   -2  quadro  623   caixa [-10, 14, -58, 2]
    ; dur   4  flags 1  dx   -5  dy   -2  quadro  624   caixa [-7, 17, -58, 2]
    dc.b    $04,$01,$00,$02,$00,$00,$F2,$0A,$C4,$00,$02,$6D
    dc.b    $04,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$6E
    dc.b    $04,$01,$FF,$FE,$FF,$FE,$F6,$0E,$C6,$02,$02,$6F
    dc.b    $04,$01,$FF,$FB,$FF,$FE,$F9,$11,$C6,$02,$02,$70
    dc.w    $83CF,$06E4,$83CF,$0DE2,$83CF,$0AE6,$83CF,$0DE4; 314E4
    dc.w    $0000,$00FF,$0000,$0000                     ; 314F4

script_314FC:                    ; 314FC  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   4  flags 1  dx    2  dy    0  quadro  621   caixa [-14, 10, -60, 0]
    ; dur   4  flags 1  dx   -5  dy    0  quadro  622   caixa [-7, 17, -60, 0]
    ; dur   4  flags 1  dx   -2  dy   -2  quadro  623   caixa [-10, 14, -58, 2]
    ; dur   4  flags 1  dx   -5  dy   -2  quadro  624   caixa [-7, 17, -58, 2]
    dc.b    $04,$01,$00,$02,$00,$00,$F2,$0A,$C4,$00,$02,$6D
    dc.b    $04,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$6E
    dc.b    $04,$01,$FF,$FE,$FF,$FE,$F6,$0E,$C6,$02,$02,$6F
    dc.b    $04,$01,$FF,$FB,$FF,$FE,$F9,$11,$C6,$02,$02,$70
    dc.w    $FFFF,$0508,$0005,$3060,$E8FE               ; 3152E

azul_c_estado_33:                    ; 31538  script de 12 bytes por passo, 7 passos
    dc.w    7
    ; dur   8  flags 1  dx   -6  dy    0  quadro  625   caixa [-6, 18, -60, 0]
    ; dur   8  flags 1  dx   -6  dy    0  quadro  625   caixa [-6, 18, -60, 0]
    ; dur   8  flags 1  dx   -4  dy    0  quadro  629   caixa [-8, 16, -60, 0]
    ; dur  16  flags 1  dx   -4  dy    0  quadro  630   caixa [-8, 16, -60, 0]
    ; dur   4  flags 1  dx   -2  dy    0  quadro  631   caixa [-10, 14, -60, 0]
    ; dur  26  flags 1  dx   -2  dy    0  quadro  631   caixa [-10, 14, -60, 0]
    ; dur   2  flags 1  dx   -6  dy    0  quadro  625   caixa [-6, 18, -60, 0]
    dc.b    $08,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71
    dc.b    $08,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71
    dc.b    $08,$01,$FF,$FC,$00,$00,$F8,$10,$C4,$00,$02,$75
    dc.b    $10,$01,$FF,$FC,$00,$00,$F8,$10,$C4,$00,$02,$76
    dc.b    $04,$01,$FF,$FE,$00,$00,$F6,$0E,$C4,$00,$02,$77
    dc.b    $1A,$01,$FF,$FE,$00,$00,$F6,$0E,$C4,$00,$02,$77
    dc.b    $02,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71
    dc.w    $83CF,$0EE4,$83CF,$0EE4,$83CF,$0BE4,$83CF,$0BE4; 3158E
    dc.w    $83CF,$0BE5,$83CF,$0BE5,$83CF,$0EE4,$0000,$00FF; 3159E
    dc.w    $0000,$0000                                 ; 315AE

script_315B2:                    ; 315B2  script de 12 bytes por passo, 9 passos
    dc.w    9
    ; dur   4  flags 1  dx   59  dy  -24  quadro  639   caixa [-59, -59, 24, 24]
    ; dur   2  flags 1  dx   52  dy  -38  quadro  638   caixa [-52, -52, 38, 38]
    ; dur   2  flags 1  dx   59  dy  -24  quadro  639   caixa [-59, -59, 24, 24]
    ; dur   4  flags 1  dx   75  dy   -2  quadro  640   caixa [-75, -75, 2, 2]
    ; dur   4  flags 1  dx   75  dy   -3  quadro  641   caixa [-75, -75, 3, 3]
    ; dur   4  flags 1  dx   75  dy   -4  quadro  642   caixa [-75, -75, 4, 4]
    ; dur   4  flags 1  dx   75  dy   -2  quadro  640   caixa [-75, -75, 2, 2]
    ; dur   4  flags 1  dx   75  dy   -3  quadro  641   caixa [-75, -75, 3, 3]
    ; dur   4  flags 1  dx   75  dy   -4  quadro  642   caixa [-75, -75, 4, 4]
    dc.b    $04,$01,$00,$3B,$FF,$E8,$C5,$C5,$18,$18,$02,$7F
    dc.b    $02,$01,$00,$34,$FF,$DA,$CC,$CC,$26,$26,$02,$7E
    dc.b    $02,$01,$00,$3B,$FF,$E8,$C5,$C5,$18,$18,$02,$7F
    dc.b    $04,$01,$00,$4B,$FF,$FE,$B5,$B5,$02,$02,$02,$80
    dc.b    $04,$01,$00,$4B,$FF,$FD,$B5,$B5,$03,$03,$02,$81
    dc.b    $04,$01,$00,$4B,$FF,$FC,$B5,$B5,$04,$04,$02,$82
    dc.b    $04,$01,$00,$4B,$FF,$FE,$B5,$B5,$02,$02,$02,$80
    dc.b    $04,$01,$00,$4B,$FF,$FD,$B5,$B5,$03,$03,$02,$81
    dc.b    $04,$01,$00,$4B,$FF,$FC,$B5,$B5,$04,$04,$02,$82
    dc.w    $FFFF,$0504,$0000,$0034,$D0F0               ; 31620

script_3162A:                    ; 3162A  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur 255  flags 1  dx    0  dy   -4  quadro  636   caixa [-12, 12, -56, 4]
    dc.b    $FF,$01,$00,$00,$FF,$FC,$F4,$0C,$C8,$04,$02,$7C
    dc.w    $83CE,$02EF,$0000,$00FF,$0000,$0000         ; 31638

script_31644:                    ; 31644  script de 12 bytes por passo, 5 passos
    dc.w    5
    ; dur   4  flags 1  dx   13  dy    0  quadro  634   caixa [-25, -1, -60, 0]
    ; dur   2  flags 1  dx   13  dy    0  quadro  634   caixa [-25, -1, -60, 0]
    ; dur  60  flags 1  dx   13  dy    0  quadro  634   caixa [-25, -1, -60, 0]
    ; dur  60  flags 1  dx    2  dy    0  quadro  635   caixa [-14, 10, -60, 0]
    ; dur   2  flags 1  dx   13  dy    0  quadro  634   caixa [-25, -1, -60, 0]
    dc.b    $04,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A
    dc.b    $02,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A
    dc.b    $3C,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A
    dc.b    $3C,$01,$00,$02,$00,$00,$F2,$0A,$C4,$00,$02,$7B
    dc.b    $02,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A
    dc.w    $83CE,$F5E1,$83CE,$F5E1,$83CE,$F5E1,$83CE,$00DE; 31682
    dc.w    $83CE,$F5E1,$0000,$00FF,$0000,$0000         ; 31692

script_3169E:                    ; 3169E  script de 12 bytes por passo, 5 passos
    dc.w    5
    ; dur   4  flags 1  dx   13  dy    0  quadro  634   caixa [-25, -1, -60, 0]
    ; dur   2  flags 1  dx   13  dy    0  quadro  634   caixa [-25, -1, -60, 0]
    ; dur  60  flags 1  dx   13  dy    0  quadro  634   caixa [-25, -1, -60, 0]
    ; dur  60  flags 1  dx    2  dy    0  quadro  635   caixa [-14, 10, -60, 0]
    ; dur   2  flags 1  dx   13  dy    0  quadro  634   caixa [-25, -1, -60, 0]
    dc.b    $04,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A
    dc.b    $02,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A
    dc.b    $3C,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A
    dc.b    $3C,$01,$00,$02,$00,$00,$F2,$0A,$C4,$00,$02,$7B
    dc.b    $02,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 316DC

script_316E6:                    ; 316E6  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur  30  flags 1  dx   -6  dy    0  quadro  625   caixa [-6, 18, -60, 0]
    ; dur   4  flags 1  dx   -6  dy    0  quadro  625   caixa [-6, 18, -60, 0]
    ; dur   4  flags 1  dx   -4  dy    0  quadro  632   caixa [-8, 16, -60, 0]
    ; dur   4  flags 1  dx   -6  dy    0  quadro  633   caixa [-6, 18, -60, 0]
    ; dur   8  flags 1  dx   -6  dy    0  quadro  633   caixa [-6, 18, -60, 0]
    ; dur  12  flags 1  dx   -4  dy    0  quadro  632   caixa [-8, 16, -60, 0]
    dc.b    $1E,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71
    dc.b    $04,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71
    dc.b    $04,$01,$FF,$FC,$00,$00,$F8,$10,$C4,$00,$02,$78
    dc.b    $04,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$79
    dc.b    $08,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$79
    dc.b    $0C,$01,$FF,$FC,$00,$00,$F8,$10,$C4,$00,$02,$78
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 31730

script_3173A:                    ; 3173A  script de 12 bytes por passo, 3 passos
    dc.w    3
    ; dur  10  flags 1  dx   -6  dy    0  quadro  625   caixa [-6, 18, -60, 0]
    ; dur   8  flags 1  dx    5  dy    0  quadro  637   caixa [-5, -5, 40, 40]
    ; dur   8  flags 1  dx    5  dy    0  quadro  637   caixa [-5, -5, 40, 40]
    dc.b    $0A,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71
    dc.b    $08,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D
    dc.b    $08,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D
    dc.w    $83CF,$0EE4,$83D0,$F200,$83D1,$FC00,$0000,$00FF; 31760
    dc.w    $0000,$0000                                 ; 31770

script_31774:                    ; 31774  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur   8  flags 1  dx    5  dy    0  quadro  637   caixa [-5, -5, 40, 40]
    dc.b    $08,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D
    dc.w    $FFFF,$4E71,$4E71                           ; 31782
