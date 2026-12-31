; ====================================================================================================
; Golden Axe (Sega System 16B) - Montaria de cauda: livre e com cada inimigo montado
; ROM do 68000: $2B0AE a $2E3C3
; A6 = objeto em execucao; campos e variaveis identificados aparecem nos comentarios.
; ====================================================================================================

; --------------------------------------------------------------------------------
cria_objeto_2B0AE:
    lea.l   $e000.w, a0                             ; 2B0AE  41f8e000  jogador1
    bra.b   loc_2B0B8                               ; 2B0B2  6004

; --------------------------------------------------------------------------------
cria_objeto_2B0B4:
    lea.l   $e080.w, a0                             ; 2B0B4  41f8e080  jogador2
loc_2B0B8:
    subq.w  #$1, $ed5a.w                            ; 2B0B8  5378ed5a  inimigos_vivos
    move.b  $39(a0), d0                             ; 2B0BC  10280039
    beq.b   loc_2B0D6                               ; 2B0C0  6714
    andi.w  #$3, d0                                 ; 2B0C2  02400003
    subq.w  #$1, d0                                 ; 2B0C6  5340
    add.w   d0, d0                                  ; 2B0C8  d040
    add.w   d0, d0                                  ; 2B0CA  d040
    lea.l   $2c254(pc), a0                          ; 2B0CC  41fa1186  tabela_2C254
    movea.l (a0, d0.w), a0                          ; 2B0D0  20700000
    jmp     (a0)                                    ; 2B0D4  4ed0
loc_2B0D6:
    clr.w   $0(a6)                                  ; 2B0D6  426e0000  flags
    rts                                             ; 2B0DA  4e75

; --------------------------------------------------------------------------------
sub_2B0DC:
    bsr.w   cria_objeto_2B10C                       ; 2B0DC  6100002e
    move.b  #$ff, $5c(a6)                           ; 2B0E0  1d7c00ff005c
    move.b  #$c, $22(a6)                            ; 2B0E6  1d7c000c0022  estado
    move.w  #$708, d0                               ; 2B0EC  303c0708
    sub.w   $74(a6), d0                             ; 2B0F0  906e0074  parametro_de_aparicao
    move.w  d0, $26(a6)                             ; 2B0F4  3d400026  temporizador
    clr.w   $74(a6)                                 ; 2B0F8  426e0074  parametro_de_aparicao
    bset.b  #$2, $80(a6)                            ; 2B0FC  08ee00020080  objeto_acoplado
    lea.l   $2c244(pc), a0                          ; 2B102  41fa1140  script_2C244
    move.l  a0, $28(a6)                             ; 2B106  2d480028  script
    rts                                             ; 2B10A  4e75

; --------------------------------------------------------------------------------
cria_objeto_2B10C:
    moveq   #$1b, d0                                ; 2B10C  701b
    move.b  #$8, $f0(a6)                            ; 2B10E  1d7c000800f0  acoplado.energia
    bsr.b   sub_2B166                               ; 2B114  6150
    move.b  #$0, $bf(a6)                            ; 2B116  1d7c000000bf  acoplado.variante
    rts                                             ; 2B11C  4e75

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_2B11E:
    moveq   #$18, d0                                ; 2B11E  7018
    move.b  #$10, $f0(a6)                           ; 2B120  1d7c001000f0  acoplado.energia
    bsr.b   sub_2B166                               ; 2B126  613e
    move.b  #$1, $bf(a6)                            ; 2B128  1d7c000100bf  acoplado.variante
    rts                                             ; 2B12E  4e75

; --------------------------------------------------------------------------------
sub_2B130:
    moveq   #$1d, d0                                ; 2B130  701d
    move.b  #$10, $f0(a6)                           ; 2B132  1d7c001000f0  acoplado.energia
    bsr.b   sub_2B166                               ; 2B138  612c
    move.b  #$2, $bf(a6)                            ; 2B13A  1d7c000200bf  acoplado.variante
    rts                                             ; 2B140  4e75

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_2B142:
    moveq   #$1a, d0                                ; 2B142  701a
    move.b  #$10, $f0(a6)                           ; 2B144  1d7c001000f0  acoplado.energia
    bsr.b   sub_2B166                               ; 2B14A  611a
    move.b  #$3, $bf(a6)                            ; 2B14C  1d7c000300bf  acoplado.variante
    rts                                             ; 2B152  4e75

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_2B154:
    moveq   #$0, d0                                 ; 2B154  7000
    move.b  #$18, $f0(a6)                           ; 2B156  1d7c001800f0  acoplado.energia
    bsr.b   sub_2B166                               ; 2B15C  6108
    move.b  #$4, $bf(a6)                            ; 2B15E  1d7c000400bf  acoplado.variante
    rts                                             ; 2B164  4e75

; --------------------------------------------------------------------------------
sub_2B166:
    move.w  d0, -(a7)                               ; 2B166  3f00
    lea.l   $2b22e(pc), a0                          ; 2B168  41fa00c4  montaria_de_cauda_a
    move.l  a0, $2(a6)                              ; 2B16C  2d480002  manipulador
    lea.l   $2bd70(pc), a0                          ; 2B170  41fa0bfe  script_2BD70
    move.l  a0, $28(a6)                             ; 2B174  2d480028  script
    move.w  #$f40c, $52(a6)                         ; 2B178  3d7cf40c0052
    move.b  #$23, $b(a6)                            ; 2B17E  1d7c0023000b  paleta
    move.b  #$1, $24(a6)                            ; 2B184  1d7c00010024  duracao_do_passo
    move.b  #$20, $70(a6)                           ; 2B18A  1d7c00200070  energia
    move.b  #$10, $73(a6)                           ; 2B190  1d7c00100073  golpes_que_da
    move.b  #$30, $72(a6)                           ; 2B196  1d7c00300072  golpes_que_recebe
    jsr     aloca_paleta                            ; 2B19C  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    jsr     sub_0C174                               ; 2B1A2  4eb90000c174
    move.w  (a7)+, d0                               ; 2B1A8  301f
    jmp     monta_cavaleiro                         ; 2B1AA  4ef90000af12

; --------------------------------------------------------------------------------
sub_2B1B0:
    move.l  a6, -(a7)                               ; 2B1B0  2f0e
    jsr     sub_0C18E                               ; 2B1B2  4eb90000c18e
    bcc.b   loc_2B22A                               ; 2B1B8  6470
    movea.l (a7), a5                                ; 2B1BA  2a57
    lea.l   $2b22e(pc), a0                          ; 2B1BC  41fa0070  montaria_de_cauda_a
    move.l  a0, $2(a6)                              ; 2B1C0  2d480002  manipulador
    lea.l   $2bd70(pc), a0                          ; 2B1C4  41fa0baa  script_2BD70
    move.l  a0, $28(a6)                             ; 2B1C8  2d480028  script
    move.w  #$f40c, $52(a6)                         ; 2B1CC  3d7cf40c0052
    move.b  #$23, $b(a6)                            ; 2B1D2  1d7c0023000b  paleta
    move.b  #$1, $24(a6)                            ; 2B1D8  1d7c00010024  duracao_do_passo
    move.b  #$20, $70(a6)                           ; 2B1DE  1d7c00200070  energia
    move.b  #$10, $73(a6)                           ; 2B1E4  1d7c00100073  golpes_que_da
    move.b  #$30, $72(a6)                           ; 2B1EA  1d7c00300072  golpes_que_recebe
    move.w  $10(a5), $2c(a6)                        ; 2B1F0  3d6d0010002c  x_base
    move.w  $14(a5), $30(a6)                        ; 2B1F6  3d6d00140030  z_base
    move.w  $18(a5), $34(a6)                        ; 2B1FC  3d6d00180034  y_base
    move.b  $c(a5), $c(a6)                          ; 2B202  1d6d000c000c  direcao(b7)/costas(b4)
    move.b  $65(a5), $65(a6)                        ; 2B208  1d6d00650065
    addq.b  #$1, $65(a6)                            ; 2B20E  522e0065
    move.w  #$690, $26(a6)                          ; 2B212  3d7c06900026  temporizador
    bsr.w   sub_2B9E8                               ; 2B218  610007ce
    jsr     aloca_paleta                            ; 2B21C  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    moveq   #$18, d0                                ; 2B222  7018
    jsr     monta_cavaleiro                         ; 2B224  4eb90000af12  Mostra o cavaleiro sobre a montaria.
loc_2B22A:
    movea.l (a7)+, a6                               ; 2B22A  2c5f
    rts                                             ; 2B22C  4e75

; --------------------------------------------------------------------------------
; Manipulador de objeto.
montaria_de_cauda_a:
    tst.b   $ec9f.w                                 ; 2B22E  4a38ec9f  magia_em_curso
    beq.b   loc_2B23A                               ; 2B232  6706
    jmp     sub_0A8A0                               ; 2B234  4ef90000a8a0
loc_2B23A:
    tst.b   $64(a6)                                 ; 2B23A  4a2e0064  espera
    beq.b   loc_2B25C                               ; 2B23E  671c
    subq.b  #$1, $64(a6)                            ; 2B240  532e0064  espera
    move.b  $58(a6), d0                             ; 2B244  102e0058  colisao
    andi.b  #$c0, d0                                ; 2B248  020000c0
    bne.b   loc_2B25C                               ; 2B24C  660e
    cmpi.b  #$8, $64(a6)                            ; 2B24E  0c2e00080064  espera
    bcs.b   loc_2B25C                               ; 2B254  6506
    move.b  #$7, $64(a6)                            ; 2B256  1d7c00070064  espera
loc_2B25C:
    bclr.b  #$2, $0(a6)                             ; 2B25C  08ae00020000  flags
    beq.b   loc_2B278                               ; 2B262  6714
    jmp     sub_0CBD2                               ; 2B264  4ef90000cbd2

; --------------------------------------------------------------------------------
sub_2B26A:
    bsr.w   sub_2B982                               ; 2B26A  61000716
    move.b  $8b(a6), d0                             ; 2B26E  102e008b  acoplado.paleta
    jsr     monta_cavaleiro                         ; 2B272  4eb90000af12  Mostra o cavaleiro sobre a montaria.
loc_2B278:
    jsr     restaura_posicao                        ; 2B278  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    jsr     ia_sorteia_temperamento                 ; 2B27E  4eb900018c76  A cada 128 quadros troca +$3D.
    addq.w  #$1, $26(a6)                            ; 2B284  526e0026  temporizador
    bclr.b  #$7, $d(a6)                             ; 2B288  08ae0007000d
    tst.b   $79(a6)                                 ; 2B28E  4a2e0079  golpe_recebido
    beq.b   loc_2B2BA                               ; 2B292  6726
    tst.b   $7b(a6)                                 ; 2B294  4a2e007b  vulnerabilidade
    bpl.b   loc_2B2A4                               ; 2B298  6a0a
    clr.b   $79(a6)                                 ; 2B29A  422e0079  golpe_recebido
    clr.b   $7a(a6)                                 ; 2B29E  422e007a
    bra.b   loc_2B2BA                               ; 2B2A2  6016
loc_2B2A4:
    lea.l   $2bd14(pc), a0                          ; 2B2A4  41fa0a6e  tabela_de_reacoes_cauda_a
    moveq   #$0, d0                                 ; 2B2A8  7000
    move.b  $79(a6), d0                             ; 2B2AA  102e0079  golpe_recebido
    subq.w  #$1, d0                                 ; 2B2AE  5340
    add.w   d0, d0                                  ; 2B2B0  d040
    add.w   d0, d0                                  ; 2B2B2  d040
    movea.l (a0, d0.w), a0                          ; 2B2B4  20700000
    jsr     (a0)                                    ; 2B2B8  4e90
loc_2B2BA:
    btst.b  #$3, $0(a6)                             ; 2B2BA  082e00030000  flags
    bne.b   loc_2B2FE                               ; 2B2C0  663c
    cmpi.b  #$c, $22(a6)                            ; 2B2C2  0c2e000c0022  estado
    bne.b   loc_2B2CE                               ; 2B2C8  6604
    addq.w  #$8, $26(a6)                            ; 2B2CA  506e0026  temporizador
loc_2B2CE:
    cmpi.b  #$d, $22(a6)                            ; 2B2CE  0c2e000d0022  estado
    beq.b   loc_2B2FA                               ; 2B2D4  6724
    cmpi.b  #$e, $22(a6)                            ; 2B2D6  0c2e000e0022  estado
    beq.b   loc_2B2FE                               ; 2B2DC  6720
    cmpi.w  #$1500, $54(a6)                         ; 2B2DE  0c6e15000054  altura_do_chao
    bcs.b   loc_2B2FE                               ; 2B2E4  6518
    cmpi.w  #$1400, $18(a6)                         ; 2B2E6  0c6e14000018  y
    bcs.b   loc_2B2FE                               ; 2B2EC  6510
    subq.w  #$1, $ed5a.w                            ; 2B2EE  5378ed5a  inimigos_vivos
    moveq   #$2, d1                                 ; 2B2F2  7202
    jsr     ia_perde_registro                       ; 2B2F4  4eb9000195b2  Libera o registro e conta a derrota.
loc_2B2FA:
    bsr.w   sub_2BBCC                               ; 2B2FA  610008d0
loc_2B2FE:
    moveq   #$0, d6                                 ; 2B2FE  7c00
    moveq   #$0, d7                                 ; 2B300  7e00
    movea.w $38(a6), a4                             ; 2B302  386e0038  registro_de_ia
    lea.l   $2bcac(pc), a0                          ; 2B306  41fa09a4  tabela_de_estados_cauda_a
    moveq   #$0, d0                                 ; 2B30A  7000
    move.b  $22(a6), d0                             ; 2B30C  102e0022  estado
    add.w   d0, d0                                  ; 2B310  d040
    add.w   d0, d0                                  ; 2B312  d040
    movea.l (a0, d0.w), a0                          ; 2B314  20700000
    jmp     (a0)                                    ; 2B318  4ed0
loc_2B31A:
    move.b  #$0, $22(a6)                            ; 2B31A  1d7c00000022  estado
    lea.l   $2bd70(pc), a0                          ; 2B320  41fa0a4e  script_2BD70
    move.l  a0, $28(a6)                             ; 2B324  2d480028  script
    clr.b   $23(a6)                                 ; 2B328  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 2B32C  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 2B332  7000
    move.w  d0, $40(a6)                             ; 2B334  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 2B338  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 2B33C  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 2B340  3d40004a  alvo_vel_z

; --------------------------------------------------------------------------------
cauda_a_estado_00:
    tst.w   $74(a6)                                 ; 2B344  4a6e0074  parametro_de_aparicao
    beq.b   loc_2B370                               ; 2B348  6726
    cmpi.w  #$1000, $74(a6)                         ; 2B34A  0c6e10000074  parametro_de_aparicao
    bcs.b   loc_2B364                               ; 2B350  6512
    move.w  $74(a6), d0                             ; 2B352  302e0074  parametro_de_aparicao
    andi.w  #$f, d0                                 ; 2B356  0240000f
    cmp.w   $ed5a.w, d0                             ; 2B35A  b078ed5a  inimigos_vivos
    bcc.b   loc_2B36C                               ; 2B35E  640c
    bra.w   loc_2BBE8                               ; 2B360  60000886
loc_2B364:
    subq.w  #$1, $74(a6)                            ; 2B364  536e0074  parametro_de_aparicao
    bra.w   loc_2BBE8                               ; 2B368  6000087e
loc_2B36C:
    clr.w   $74(a6)                                 ; 2B36C  426e0074  parametro_de_aparicao
loc_2B370:
    bsr.w   cauda_a_estado_25                       ; 2B370  61000588
    tst.w   d3                                      ; 2B374  4a43
    bpl.w   loc_2B916                               ; 2B376  6a00059e
    tst.b   $1(a4)                                  ; 2B37A  4a2c0001
    beq.w   loc_2BBE8                               ; 2B37E  67000868
loc_2B382:
    move.b  #$1, $22(a6)                            ; 2B382  1d7c00010022  estado
    clr.b   $23(a6)                                 ; 2B388  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 2B38C  1d7c00010024  duracao_do_passo
    moveq   #$20, d0                                ; 2B392  7020
    move.w  d0, $42(a6)                             ; 2B394  3d400042  acel_x
    move.w  d0, $48(a6)                             ; 2B398  3d400048  acel_z

; --------------------------------------------------------------------------------
cauda_a_estado_01:
    bsr.w   cauda_a_estado_25                       ; 2B39C  6100055c
    tst.w   d3                                      ; 2B3A0  4a43
    bpl.w   loc_2B916                               ; 2B3A2  6a000572
    cmpi.b  #$1, $24(a6)                            ; 2B3A6  0c2e00010024  duracao_do_passo
    bne.w   loc_2BBE8                               ; 2B3AC  6600083a
    tst.b   $1(a4)                                  ; 2B3B0  4a2c0001
    beq.w   loc_2B31A                               ; 2B3B4  6700ff64
    move.b  $8(a6), d0                              ; 2B3B8  102e0008  numero_do_slot
    lea.l   $c000.w, a5                             ; 2B3BC  4bf8c000  objetos
    move.w  #$ffd0, d7                              ; 2B3C0  3e3cffd0
    cmp.b   $ed5c.w, d0                             ; 2B3C4  b038ed5c  vaga_p1_esquerda
    beq.w   loc_2B47C                               ; 2B3C8  670000b2
    move.w  #$30, d7                                ; 2B3CC  3e3c0030
    cmp.b   $ed5d.w, d0                             ; 2B3D0  b038ed5d  vaga_p1_direita
    beq.w   loc_2B47C                               ; 2B3D4  670000a6
    lea.l   $c200.w, a5                             ; 2B3D8  4bf8c200  objeto_jogador2
    move.w  #$ffd0, d7                              ; 2B3DC  3e3cffd0
    cmp.b   $ed5e.w, d0                             ; 2B3E0  b038ed5e  vaga_p2_esquerda
    beq.w   loc_2B47C                               ; 2B3E4  67000096
    move.w  #$30, d7                                ; 2B3E8  3e3c0030
    cmp.b   $ed5f.w, d0                             ; 2B3EC  b038ed5f  vaga_p2_direita
    beq.w   loc_2B47C                               ; 2B3F0  6700008a
    moveq   #$0, d7                                 ; 2B3F4  7e00
    move.w  #$2, d0                                 ; 2B3F6  303c0002
    move.w  #$6, d3                                 ; 2B3FA  363c0006
    lea.l   $ed5c.w, a0                             ; 2B3FE  41f8ed5c  vaga_p1_esquerda
    lea.l   $c200.w, a3                             ; 2B402  47f8c200  objeto_jogador2
    lea.l   $c000.w, a5                             ; 2B406  4bf8c000  objetos
    cmpi.b  #$2, $1(a4)                             ; 2B40A  0c2c00020001
    beq.b   loc_2B426                               ; 2B410  6714
    move.w  #$6, d0                                 ; 2B412  303c0006
    move.w  #$2, d3                                 ; 2B416  363c0002
    lea.l   $ed5e.w, a0                             ; 2B41A  41f8ed5e  vaga_p2_esquerda
    lea.l   $c000.w, a3                             ; 2B41E  47f8c000  objetos
    lea.l   $c200.w, a5                             ; 2B422  4bf8c200  objeto_jogador2
loc_2B426:
    tst.w   (a4, d0.w)                              ; 2B426  4a740000
    bmi.b   loc_2B434                               ; 2B42A  6b08
    tst.b   (a0)+                                   ; 2B42C  4a18
    beq.b   loc_2B47C                               ; 2B42E  674c
    tst.b   (a0)+                                   ; 2B430  4a18
    beq.b   loc_2B47C                               ; 2B432  6748
loc_2B434:
    movea.l a3, a5                                  ; 2B434  2a4b
    move.w  $2c(a5), d1                             ; 2B436  322d002c
    sub.w   $2c(a6), d1                             ; 2B43A  926e002c  x_base
    move.w  $30(a5), d2                             ; 2B43E  342d0030
    sub.w   $30(a6), d2                             ; 2B442  946e0030  z_base
    move.l  (a4, d3.w), d0                          ; 2B446  20343000
    lea.l   $2bc48(pc), a1                          ; 2B44A  43fa07fc
    moveq   #$0, d3                                 ; 2B44E  7600
    move.b  $3d(a6), d3                             ; 2B450  162e003d  temperamento
    add.w   d3, d3                                  ; 2B454  d643
    add.b   $8(a6), d3                              ; 2B456  d62e0008  numero_do_slot
    andi.w  #$e, d3                                 ; 2B45A  0243000e
    move.w  (a1, d3.w), d3                          ; 2B45E  36313000
    sub.l   d0, d3                                  ; 2B462  9680
    bcs.b   loc_2B4D0                               ; 2B464  656a
    neg.w   d1                                      ; 2B466  4441
    neg.w   d2                                      ; 2B468  4442
    cmpi.w  #$200, d3                               ; 2B46A  0c430200
    bcc.b   loc_2B4D0                               ; 2B46E  6460
    clr.w   $44(a6)                                 ; 2B470  426e0044  alvo_vel_x
    clr.w   $4a(a6)                                 ; 2B474  426e004a  alvo_vel_z
    bra.w   loc_2B570                               ; 2B478  600000f6
loc_2B47C:
    move.w  $2c(a5), d1                             ; 2B47C  322d002c
    add.w   d7, d1                                  ; 2B480  d247
    sub.w   $2c(a6), d1                             ; 2B482  926e002c  x_base
    move.w  $30(a5), d2                             ; 2B486  342d0030
    sub.w   $30(a6), d2                             ; 2B48A  946e0030  z_base
    move.w  d2, d3                                  ; 2B48E  3602
    bpl.b   loc_2B494                               ; 2B490  6a02
    neg.w   d3                                      ; 2B492  4443
loc_2B494:
    cmpi.w  #$3, d3                                 ; 2B494  0c430003
    bcc.b   loc_2B4D0                               ; 2B498  6436
    tst.w   d7                                      ; 2B49A  4a47
    beq.b   loc_2B4D0                               ; 2B49C  6732
    bpl.b   loc_2B4A6                               ; 2B49E  6a06
    move.w  d1, d3                                  ; 2B4A0  3601
    bmi.b   loc_2B4D0                               ; 2B4A2  6b2c
    bra.b   loc_2B4AC                               ; 2B4A4  6006
loc_2B4A6:
    move.w  d1, d3                                  ; 2B4A6  3601
    bpl.b   loc_2B4D0                               ; 2B4A8  6a26
    neg.w   d3                                      ; 2B4AA  4443
loc_2B4AC:
    cmpi.w  #$50, d3                                ; 2B4AC  0c430050
    bcs.b   loc_2B4D0                               ; 2B4B0  651e
    tst.b   $64(a6)                                 ; 2B4B2  4a2e0064  espera
    bne.b   loc_2B4D0                               ; 2B4B6  6618
    move.w  $ed32.w, d4                             ; 2B4B8  3838ed32  camera_x
    addi.w  #$a0, d4                                ; 2B4BC  064400a0
    sub.w   $2c(a6), d4                             ; 2B4C0  986e002c  x_base
    bpl.b   loc_2B4C8                               ; 2B4C4  6a02
    neg.w   d4                                      ; 2B4C6  4444
loc_2B4C8:
    cmpi.w  #$80, d4                                ; 2B4C8  0c440080
    bcs.w   loc_2B64C                               ; 2B4CC  6500017e
loc_2B4D0:
    moveq   #$0, d6                                 ; 2B4D0  7c00
    tst.w   d7                                      ; 2B4D2  4a47
    bmi.b   loc_2B4DC                               ; 2B4D4  6b06
    bne.b   loc_2B4E8                               ; 2B4D6  6610
    tst.w   d1                                      ; 2B4D8  4a41
    bpl.b   loc_2B4E8                               ; 2B4DA  6a0c
loc_2B4DC:
    bsr.b   sub_2B4F8                               ; 2B4DC  611a
    tst.w   d0                                      ; 2B4DE  4a40
    bmi.w   loc_2B636                               ; 2B4E0  6b000154
    bra.w   loc_2B570                               ; 2B4E4  6000008a
loc_2B4E8:
    neg.w   d1                                      ; 2B4E8  4441
    bsr.b   sub_2B4F8                               ; 2B4EA  610c
    tst.w   d0                                      ; 2B4EC  4a40
    bmi.w   loc_2B636                               ; 2B4EE  6b000146
    neg.w   $44(a6)                                 ; 2B4F2  446e0044  alvo_vel_x
    bra.b   loc_2B570                               ; 2B4F6  6078

; --------------------------------------------------------------------------------
sub_2B4F8:
    tst.w   d1                                      ; 2B4F8  4a41
    bpl.b   sub_2B53E                               ; 2B4FA  6a42
    tst.b   $64(a6)                                 ; 2B4FC  4a2e0064  espera
    beq.b   loc_2B50C                               ; 2B500  670a
    bsr.w   sub_2B53E                               ; 2B502  6100003a
    neg.w   $44(a6)                                 ; 2B506  446e0044  alvo_vel_x
    rts                                             ; 2B50A  4e75
loc_2B50C:
    neg.w   d1                                      ; 2B50C  4441
    cmpi.w  #$10, d1                                ; 2B50E  0c410010
    bcc.b   loc_2B51E                               ; 2B512  640a
    tst.w   d2                                      ; 2B514  4a42
    beq.b   sub_2B53E                               ; 2B516  6726
    bset.b  #$1, d6                                 ; 2B518  08c60001
    bra.b   loc_2B542                               ; 2B51C  6024
loc_2B51E:
    bset.b  #$1, d6                                 ; 2B51E  08c60001
    move.w  d2, d3                                  ; 2B522  3602
    bpl.b   loc_2B528                               ; 2B524  6a02
    neg.w   d3                                      ; 2B526  4443
loc_2B528:
    cmpi.w  #$10, d3                                ; 2B528  0c430010
    bcs.b   loc_2B53A                               ; 2B52C  650c
    tst.b   d7                                      ; 2B52E  4a07
    beq.b   loc_2B552                               ; 2B530  6720
    cmpi.w  #$50, d1                                ; 2B532  0c410050
    bcc.b   loc_2B56C                               ; 2B536  6434
    bra.b   loc_2B552                               ; 2B538  6018
loc_2B53A:
    neg.w   d2                                      ; 2B53A  4442
    bra.b   loc_2B546                               ; 2B53C  6008

; --------------------------------------------------------------------------------
sub_2B53E:
    bset.b  #$0, d6                                 ; 2B53E  08c60000
loc_2B542:
    tst.w   d2                                      ; 2B542  4a42
    beq.b   loc_2B552                               ; 2B544  670c
loc_2B546:
    bpl.b   loc_2B54E                               ; 2B546  6a06
    bset.b  #$2, d6                                 ; 2B548  08c60002
    bra.b   loc_2B552                               ; 2B54C  6004
loc_2B54E:
    bset.b  #$3, d6                                 ; 2B54E  08c60003
loc_2B552:
    lea.l   $2bc6c(pc), a0                          ; 2B552  41fa0718
    andi.w  #$f, d6                                 ; 2B556  0246000f
    add.w   d6, d6                                  ; 2B55A  dc46
    add.w   d6, d6                                  ; 2B55C  dc46
    adda.w  d6, a0                                  ; 2B55E  d0c6
    move.w  (a0)+, $44(a6)                          ; 2B560  3d580044  alvo_vel_x
    move.w  (a0)+, $4a(a6)                          ; 2B564  3d58004a  alvo_vel_z
    moveq   #$0, d0                                 ; 2B568  7000
    rts                                             ; 2B56A  4e75
loc_2B56C:
    moveq   #$ff, d0                                ; 2B56C  70ff
    rts                                             ; 2B56E  4e75
loc_2B570:
    move.b  $58(a6), d0                             ; 2B570  102e0058  colisao
    andi.w  #$c0, d0                                ; 2B574  024000c0
    beq.b   loc_2B594                               ; 2B578  671a
    move.w  $40(a6), d1                             ; 2B57A  322e0040  vel_x
    btst.b  #$6, d0                                 ; 2B57E  08000006
    bne.b   loc_2B586                               ; 2B582  6602
    neg.w   d1                                      ; 2B584  4441
loc_2B586:
    tst.w   d1                                      ; 2B586  4a41
    bmi.b   loc_2B594                               ; 2B588  6b0a
    cmpi.w  #$41, $66(a6)                           ; 2B58A  0c6e00410066  altura_do_degrau
    bcs.w   loc_2B75A                               ; 2B590  650001c8
loc_2B594:
    moveq   #$0, d1                                 ; 2B594  7200
    move.w  $2c(a5), d0                             ; 2B596  302d002c
    sub.w   $2c(a6), d0                             ; 2B59A  906e002c  x_base
    beq.b   loc_2B5C2                               ; 2B59E  6722
    tst.w   d0                                      ; 2B5A0  4a40
    bpl.b   loc_2B5B4                               ; 2B5A2  6a10
    bset.b  #$7, $c(a6)                             ; 2B5A4  08ee0007000c  direcao(b7)/costas(b4)
    tst.w   $44(a6)                                 ; 2B5AA  4a6e0044  alvo_vel_x
    bmi.b   loc_2B5C2                               ; 2B5AE  6b12
    moveq   #$1, d1                                 ; 2B5B0  7201
    bra.b   loc_2B5C2                               ; 2B5B2  600e
loc_2B5B4:
    bclr.b  #$7, $c(a6)                             ; 2B5B4  08ae0007000c  direcao(b7)/costas(b4)
    tst.w   $44(a6)                                 ; 2B5BA  4a6e0044  alvo_vel_x
    bpl.b   loc_2B5C2                               ; 2B5BE  6a02
    moveq   #$1, d1                                 ; 2B5C0  7201
loc_2B5C2:
    bset.b  #$4, $c(a6)                             ; 2B5C2  08ee0004000c  direcao(b7)/costas(b4)
    move.w  $30(a5), d0                             ; 2B5C8  302d0030
    addq.w  #$4, d0                                 ; 2B5CC  5840
    sub.w   $30(a6), d0                             ; 2B5CE  906e0030  z_base
    bpl.b   loc_2B5DA                               ; 2B5D2  6a06
    bclr.b  #$4, $c(a6)                             ; 2B5D4  08ae0004000c  direcao(b7)/costas(b4)
loc_2B5DA:
    btst.b  #$4, $c(a6)                             ; 2B5DA  082e0004000c  direcao(b7)/costas(b4)
    beq.b   loc_2B5F6                               ; 2B5E0  6714
    lea.l   $2bd8a(pc), a0                          ; 2B5E2  41fa07a6  script_2BD8A
    tst.w   $4a(a6)                                 ; 2B5E6  4a6e004a  alvo_vel_z
    bmi.b   loc_2B5F0                               ; 2B5EA  6b04
    tst.w   d1                                      ; 2B5EC  4a41
    beq.b   loc_2B608                               ; 2B5EE  6718
loc_2B5F0:
    lea.l   $2bdd4(pc), a0                          ; 2B5F0  41fa07e2  script_2BDD4
    bra.b   loc_2B608                               ; 2B5F4  6012
loc_2B5F6:
    lea.l   $2be5a(pc), a0                          ; 2B5F6  41fa0862  script_2BE5A
    tst.w   $4a(a6)                                 ; 2B5FA  4a6e004a  alvo_vel_z
    bpl.b   loc_2B604                               ; 2B5FE  6a04
    tst.w   d1                                      ; 2B600  4a41
    beq.b   loc_2B608                               ; 2B602  6704
loc_2B604:
    lea.l   $2bea4(pc), a0                          ; 2B604  41fa089e  script_2BEA4
loc_2B608:
    cmp.b   $25(a6), d1                             ; 2B608  b22e0025
    beq.b   loc_2B616                               ; 2B60C  6708
    neg.b   $23(a6)                                 ; 2B60E  442e0023  passo_do_script
    addq.b  #$3, $23(a6)                            ; 2B612  562e0023  passo_do_script
loc_2B616:
    move.b  d1, $25(a6)                             ; 2B616  1d410025
    move.l  a0, $28(a6)                             ; 2B61A  2d480028  script
    tst.w   $44(a6)                                 ; 2B61E  4a6e0044  alvo_vel_x
    bne.w   loc_2BBE8                               ; 2B622  660005c4
    tst.w   $4a(a6)                                 ; 2B626  4a6e004a  alvo_vel_z
    bne.w   loc_2BBE8                               ; 2B62A  660005bc
    addq.b  #$1, $24(a6)                            ; 2B62E  522e0024  duracao_do_passo
    bra.w   loc_2BBE8                               ; 2B632  600005b4
loc_2B636:
    clr.b   $3c(a6)                                 ; 2B636  422e003c
    move.w  #$20, d0                                ; 2B63A  303c0020
    neg.w   d7                                      ; 2B63E  4447
    move.w  #$300, $44(a6)                          ; 2B640  3d7c03000044  alvo_vel_x
    lea.l   $2bf2a(pc), a0                          ; 2B646  41fa08e2  script_2BF2A
    bra.b   loc_2B660                               ; 2B64A  6014
loc_2B64C:
    move.b  #$1, $3c(a6)                            ; 2B64C  1d7c0001003c
    move.w  #$ffa0, d0                              ; 2B652  303cffa0
    move.w  #$400, $44(a6)                          ; 2B656  3d7c04000044  alvo_vel_x
    lea.l   $2bf74(pc), a0                          ; 2B65C  41fa0916  script_2BF74
loc_2B660:
    move.l  a0, $28(a6)                             ; 2B660  2d480028  script
    bclr.b  #$7, $c(a6)                             ; 2B664  08ae0007000c  direcao(b7)/costas(b4)
    move.w  #$80, $42(a6)                           ; 2B66A  3d7c00800042  acel_x
    tst.w   d7                                      ; 2B670  4a47
    bmi.b   loc_2B680                               ; 2B672  6b0c
    bset.b  #$7, $c(a6)                             ; 2B674  08ee0007000c  direcao(b7)/costas(b4)
    neg.w   $44(a6)                                 ; 2B67A  446e0044  alvo_vel_x
    neg.w   d0                                      ; 2B67E  4440
loc_2B680:
    add.w   $2c(a5), d0                             ; 2B680  d06d002c
    move.w  d0, $3a(a6)                             ; 2B684  3d40003a
    move.b  #$2, $22(a6)                            ; 2B688  1d7c00020022  estado
    moveq   #$0, d0                                 ; 2B68E  7000
    move.w  d0, $46(a6)                             ; 2B690  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 2B694  3d40004a  alvo_vel_z
    move.b  d0, $23(a6)                             ; 2B698  1d400023  passo_do_script
    move.b  #$1, $24(a6)                            ; 2B69C  1d7c00010024  duracao_do_passo

; --------------------------------------------------------------------------------
cauda_a_estado_02:
    move.w  $3a(a6), d0                             ; 2B6A2  302e003a
    sub.w   $2c(a6), d0                             ; 2B6A6  906e002c  x_base
    tst.w   $44(a6)                                 ; 2B6AA  4a6e0044  alvo_vel_x
    bmi.b   loc_2B6B6                               ; 2B6AE  6b06
    tst.w   d0                                      ; 2B6B0  4a40
    bpl.b   loc_2B6BA                               ; 2B6B2  6a06
    bra.b   loc_2B6DA                               ; 2B6B4  6024
loc_2B6B6:
    tst.w   d0                                      ; 2B6B6  4a40
    bpl.b   loc_2B6DA                               ; 2B6B8  6a20
loc_2B6BA:
    move.b  $58(a6), d0                             ; 2B6BA  102e0058  colisao
    andi.w  #$c0, d0                                ; 2B6BE  024000c0
    beq.w   loc_2BBE8                               ; 2B6C2  67000524
    cmpi.w  #$41, $66(a6)                           ; 2B6C6  0c6e00410066  altura_do_degrau
    bcs.w   loc_2B75A                               ; 2B6CC  6500008c
    move.b  #$1e, $64(a6)                           ; 2B6D0  1d7c001e0064  espera
    bra.w   loc_2B382                               ; 2B6D6  6000fcaa
loc_2B6DA:
    tst.b   $3c(a6)                                 ; 2B6DA  4a2e003c
    bne.b   loc_2B6E4                               ; 2B6DE  6604
    bra.w   loc_2B382                               ; 2B6E0  6000fca0
loc_2B6E4:
    move.b  #$3, $22(a6)                            ; 2B6E4  1d7c00030022  estado
    move.w  #$fd00, $4c(a6)                         ; 2B6EA  3d7cfd00004c  vel_y
    clr.b   $23(a6)                                 ; 2B6F0  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 2B6F4  1d7c00010024  duracao_do_passo
    lea.l   $2c0d4(pc), a0                          ; 2B6FA  41fa09d8  script_2C0D4
    move.l  a0, $28(a6)                             ; 2B6FE  2d480028  script
    bclr.b  #$4, $58(a6)                            ; 2B702  08ae00040058  colisao
    clr.b   $25(a6)                                 ; 2B708  422e0025

; --------------------------------------------------------------------------------
cauda_a_estado_03:
    btst.b  #$4, $58(a6)                            ; 2B70C  082e00040058  colisao
    bne.b   loc_2B73C                               ; 2B712  6628
    tst.b   $25(a6)                                 ; 2B714  4a2e0025
    bne.b   loc_2B734                               ; 2B718  661a
    move.b  $58(a6), d0                             ; 2B71A  102e0058  colisao
    andi.w  #$c0, d0                                ; 2B71E  024000c0
    bne.b   loc_2B734                               ; 2B722  6610
    moveq   #$1, d5                                 ; 2B724  7a01
    move.l  a5, -(a7)                               ; 2B726  2f0d
    moveq   #$0, d0                                 ; 2B728  7000
    movea.l (a7)+, a5                               ; 2B72A  2a5f
    tst.b   d0                                      ; 2B72C  4a00
    beq.w   loc_2BBE8                               ; 2B72E  670004b8
    bra.b   loc_2B73C                               ; 2B732  6008
loc_2B734:
    clr.w   $40(a6)                                 ; 2B734  426e0040  vel_x
    clr.w   $44(a6)                                 ; 2B738  426e0044  alvo_vel_x
loc_2B73C:
    move.b  #$80, d6                                ; 2B73C  1c3c0080
    moveq   #$0, d7                                 ; 2B740  7e00
    tst.w   $44(a6)                                 ; 2B742  4a6e0044  alvo_vel_x
    bmi.w   loc_2B382                               ; 2B746  6b00fc3a
    move.b  #$40, d6                                ; 2B74A  1c3c0040
    bra.w   loc_2B382                               ; 2B74E  6000fc32

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_2B752:
    move.b  #$5, $22(a6)                            ; 2B752  1d7c00050022  estado
    bra.b   loc_2B760                               ; 2B758  6006
loc_2B75A:
    move.b  #$4, $22(a6)                            ; 2B75A  1d7c00040022  estado
loc_2B760:
    lea.l   $2c0fe(pc), a0                          ; 2B760  41fa099c  script_2C0FE
    move.l  a0, $28(a6)                             ; 2B764  2d480028  script
    move.b  #$7, $24(a6)                            ; 2B768  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 2B76E  7000
    move.b  d0, $23(a6)                             ; 2B770  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 2B774  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 2B778  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 2B77C  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 2B780  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 2B784  3d40004a  alvo_vel_z
    move.w  #$10, $42(a6)                           ; 2B788  3d7c00100042  acel_x
    bclr.b  #$4, $58(a6)                            ; 2B78E  08ae00040058  colisao

; --------------------------------------------------------------------------------
cauda_a_estado_04:
    cmpi.b  #$1, $23(a6)                            ; 2B794  0c2e00010023  passo_do_script
    bcs.w   loc_2BBE8                               ; 2B79A  6500044c
    bne.b   loc_2B7C4                               ; 2B79E  6624
    cmpi.b  #$1, $24(a6)                            ; 2B7A0  0c2e00010024  duracao_do_passo
    bne.w   loc_2BBE8                               ; 2B7A6  66000440
    move.w  #$fa00, d0                              ; 2B7AA  303cfa00
    cmpi.b  #$4, $22(a6)                            ; 2B7AE  0c2e00040022  estado
    beq.b   loc_2B7BA                               ; 2B7B4  6704
    move.w  #$f800, d0                              ; 2B7B6  303cf800
loc_2B7BA:
    move.w  d0, $4c(a6)                             ; 2B7BA  3d40004c  vel_y
    bclr.b  #$4, $58(a6)                            ; 2B7BE  08ae00040058  colisao
loc_2B7C4:
    btst.b  #$4, $58(a6)                            ; 2B7C4  082e00040058  colisao
    bne.b   loc_2B7FA                               ; 2B7CA  662e
    move.b  #$ff, $24(a6)                           ; 2B7CC  1d7c00ff0024  duracao_do_passo
    move.b  #$2, $23(a6)                            ; 2B7D2  1d7c00020023  passo_do_script
    tst.b   $4c(a6)                                 ; 2B7D8  4a2e004c  vel_y
    bmi.b   loc_2B7E4                               ; 2B7DC  6b06
    move.b  #$3, $23(a6)                            ; 2B7DE  1d7c00030023  passo_do_script
loc_2B7E4:
    move.w  #$ff00, d1                              ; 2B7E4  323cff00
    btst.b  #$7, $c(a6)                             ; 2B7E8  082e0007000c  direcao(b7)/costas(b4)
    bne.b   loc_2B7F2                               ; 2B7EE  6602
    neg.w   d1                                      ; 2B7F0  4441
loc_2B7F2:
    move.w  d1, $44(a6)                             ; 2B7F2  3d410044  alvo_vel_x
    bra.w   loc_2BBE8                               ; 2B7F6  600003f0
loc_2B7FA:
    cmpi.b  #$4, $23(a6)                            ; 2B7FA  0c2e00040023  passo_do_script
    beq.b   loc_2B82A                               ; 2B800  6728
    move.b  #$4, $22(a6)                            ; 2B802  1d7c00040022  estado
    lea.l   $2c0fe(pc), a0                          ; 2B808  41fa08f4  script_2C0FE
    move.l  a0, $28(a6)                             ; 2B80C  2d480028  script
    move.b  #$4, $23(a6)                            ; 2B810  1d7c00040023  passo_do_script
    move.b  #$7, $24(a6)                            ; 2B816  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 2B81C  7000
    move.w  d0, $40(a6)                             ; 2B81E  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 2B822  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 2B826  3d400044  alvo_vel_x
loc_2B82A:
    cmpi.b  #$1, $24(a6)                            ; 2B82A  0c2e00010024  duracao_do_passo
    beq.w   loc_2B31A                               ; 2B830  6700fae8
    bra.w   loc_2BBE8                               ; 2B834  600003b2
loc_2B838:
    move.b  #$18, $22(a6)                           ; 2B838  1d7c00180022  estado
    lea.l   $2c158(pc), a0                          ; 2B83E  41fa0918  script_2C158
    move.l  a0, $28(a6)                             ; 2B842  2d480028  script
    move.b  #$7, $24(a6)                            ; 2B846  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 2B84C  7000
    move.b  d0, $23(a6)                             ; 2B84E  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 2B852  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 2B856  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 2B85A  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 2B85E  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 2B862  3d40004a  alvo_vel_z
    move.w  #$10, $42(a6)                           ; 2B866  3d7c00100042  acel_x
    bclr.b  #$4, $58(a6)                            ; 2B86C  08ae00040058  colisao

; --------------------------------------------------------------------------------
cauda_a_estado_24:
    cmpi.b  #$1, $23(a6)                            ; 2B872  0c2e00010023  passo_do_script
    bcs.w   loc_2BBE8                               ; 2B878  6500036e
    bne.b   loc_2B894                               ; 2B87C  6616
    cmpi.b  #$1, $24(a6)                            ; 2B87E  0c2e00010024  duracao_do_passo
    bne.w   loc_2BBE8                               ; 2B884  66000362
    move.w  #$fa00, $4c(a6)                         ; 2B888  3d7cfa00004c  vel_y
    bclr.b  #$4, $58(a6)                            ; 2B88E  08ae00040058  colisao
loc_2B894:
    btst.b  #$4, $58(a6)                            ; 2B894  082e00040058  colisao
    bne.b   loc_2B8CA                               ; 2B89A  662e
    move.b  #$ff, $24(a6)                           ; 2B89C  1d7c00ff0024  duracao_do_passo
    move.b  #$2, $23(a6)                            ; 2B8A2  1d7c00020023  passo_do_script
    tst.b   $4c(a6)                                 ; 2B8A8  4a2e004c  vel_y
    bmi.b   loc_2B8B4                               ; 2B8AC  6b06
    move.b  #$3, $23(a6)                            ; 2B8AE  1d7c00030023  passo_do_script
loc_2B8B4:
    move.w  #$ff00, d1                              ; 2B8B4  323cff00
    btst.b  #$7, $c(a6)                             ; 2B8B8  082e0007000c  direcao(b7)/costas(b4)
    bne.b   loc_2B8C2                               ; 2B8BE  6602
    neg.w   d1                                      ; 2B8C0  4441
loc_2B8C2:
    move.w  d1, $44(a6)                             ; 2B8C2  3d410044  alvo_vel_x
    bra.w   loc_2BBE8                               ; 2B8C6  60000320
loc_2B8CA:
    cmpi.b  #$4, $23(a6)                            ; 2B8CA  0c2e00040023  passo_do_script
    beq.b   loc_2B8EC                               ; 2B8D0  671a
    move.b  #$4, $23(a6)                            ; 2B8D2  1d7c00040023  passo_do_script
    move.b  #$7, $24(a6)                            ; 2B8D8  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 2B8DE  7000
    move.w  d0, $40(a6)                             ; 2B8E0  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 2B8E4  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 2B8E8  3d400044  alvo_vel_x
loc_2B8EC:
    cmpi.b  #$1, $24(a6)                            ; 2B8EC  0c2e00010024  duracao_do_passo
    beq.w   loc_2BAFA                               ; 2B8F2  67000206
    bra.w   loc_2BBE8                               ; 2B8F6  600002f0

; --------------------------------------------------------------------------------
cauda_a_estado_25:
    move.w  $ec2a.w, d0                             ; 2B8FA  3038ec2a  contador_de_quadros
    andi.w  #$7, d0                                 ; 2B8FE  02400007
    cmp.b   $f(a6), d0                              ; 2B902  b02e000f  fase_de_decisao
    beq.b   loc_2B90C                               ; 2B906  6704
    moveq   #$ff, d3                                ; 2B908  76ff
    rts                                             ; 2B90A  4e75
loc_2B90C:
    lea.l   $2bd30(pc), a1                          ; 2B90C  43fa0422  tabela_de_alcance_dos_golpes_cauda_a
    jmp     ia_escolhe_ataque                       ; 2B910  4ef90000a95a
loc_2B916:
    lea.l   $2bd4c(pc), a0                          ; 2B916  41fa0434  tabela_de_golpes_cauda_a
    add.w   d3, d3                                  ; 2B91A  d643
    add.w   d3, d3                                  ; 2B91C  d643
    movea.l (a0, d3.w), a0                          ; 2B91E  20703000
    jmp     (a0)                                    ; 2B922  4ed0

; --------------------------------------------------------------------------------
cauda_a_estado_40:
    move.b  #$f, $22(a6)                            ; 2B924  1d7c000f0022  estado
    lea.l   $2bffa(pc), a0                          ; 2B92A  41fa06ce  script_2BFFA
    move.l  a0, $28(a6)                             ; 2B92E  2d480028  script
    move.b  #$1, $24(a6)                            ; 2B932  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 2B938  7000
    move.b  d0, $23(a6)                             ; 2B93A  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 2B93E  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 2B942  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 2B946  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 2B94A  3d400046  vel_z
    move.w  d0, $48(a6)                             ; 2B94E  3d400048  acel_z
    move.w  d0, $4a(a6)                             ; 2B952  3d40004a  alvo_vel_z
    moveq   #$a2, d0                                ; 2B956  70a2
    jsr     toca_som                                ; 2B958  4eb900003616  Poe o comando D0 na fila $EC40.

; --------------------------------------------------------------------------------
cauda_a_estado_15:
    tst.b   $23(a6)                                 ; 2B95E  4a2e0023  passo_do_script
    bne.w   loc_2BBE8                               ; 2B962  66000284
    cmpi.b  #$2, $24(a6)                            ; 2B966  0c2e00020024  duracao_do_passo
    bcs.w   loc_2BBE8                               ; 2B96C  6500027a
    beq.w   loc_2B31A                               ; 2B970  6700f9a8
    bsr.w   cauda_a_estado_25                       ; 2B974  6100ff84
    tst.w   d3                                      ; 2B978  4a43
    bpl.w   loc_2B916                               ; 2B97A  6a00ff9a
    bra.w   loc_2BBE8                               ; 2B97E  60000268

; --------------------------------------------------------------------------------
sub_2B982:
    move.b  #$b, $22(a6)                            ; 2B982  1d7c000b0022  estado
    lea.l   $2c20a(pc), a0                          ; 2B988  41fa0880  script_2C20A
    clr.b   $79(a6)                                 ; 2B98C  422e0079  golpe_recebido
    move.l  a0, $28(a6)                             ; 2B990  2d480028  script
    clr.b   $23(a6)                                 ; 2B994  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 2B998  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 2B99E  7000
    move.b  d0, $7b(a6)                             ; 2B9A0  1d40007b  vulnerabilidade
    move.w  d0, $40(a6)                             ; 2B9A4  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 2B9A8  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 2B9AC  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 2B9B0  3d40004a  alvo_vel_z
    bra.b   sub_2B9CC                               ; 2B9B4  6016

; --------------------------------------------------------------------------------
cauda_a_estado_11:
    tst.b   $23(a6)                                 ; 2B9B6  4a2e0023  passo_do_script
    bne.w   loc_2BBE8                               ; 2B9BA  6600022c
    cmpi.b  #$2, $24(a6)                            ; 2B9BE  0c2e00020024  duracao_do_passo
    bne.w   loc_2BBE8                               ; 2B9C4  66000222
    bra.w   loc_2B31A                               ; 2B9C8  6000f950

; --------------------------------------------------------------------------------
sub_2B9CC:
    lea.l   $e500.w, a0                             ; 2B9CC  41f8e500  montarias_livres
    moveq   #$f, d0                                 ; 2B9D0  700f
    move.b  $8(a6), d1                              ; 2B9D2  122e0008  numero_do_slot
loc_2B9D6:
    cmp.b   (a0), d1                                ; 2B9D6  b210
    beq.b   loc_2B9E4                               ; 2B9D8  670a
    addq.l  #$2, a0                                 ; 2B9DA  5488
    dbra    d0, loc_2B9D6                           ; 2B9DC  51c8fff8
    bra.w   cauda_a_estado_13                       ; 2B9E0  60000134
loc_2B9E4:
    clr.w   (a0)                                    ; 2B9E4  4250
    rts                                             ; 2B9E6  4e75

; --------------------------------------------------------------------------------
sub_2B9E8:
    moveq   #$95, d0                                ; 2B9E8  7095
    move.b  #$6, $22(a6)                            ; 2B9EA  1d7c00060022  estado
    lea.l   $2c1a0(pc), a0                          ; 2B9F0  41fa07ae  script_2C1A0
    move.b  #$ff, $7b(a6)                           ; 2B9F4  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 2B9FA  422e0079  golpe_recebido
    move.l  a0, $28(a6)                             ; 2B9FE  2d480028  script
    jsr     toca_som                                ; 2BA02  4eb900003616  Poe o comando D0 na fila $EC40.
    clr.b   $23(a6)                                 ; 2BA08  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 2BA0C  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 2BA12  7000
    move.w  d0, $40(a6)                             ; 2BA14  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 2BA18  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 2BA1C  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 2BA20  3d40004a  alvo_vel_z
    rts                                             ; 2BA24  4e75

; --------------------------------------------------------------------------------
cauda_a_estado_26:
    bsr.b   sub_2B9E8                               ; 2BA26  61c0
    move.l  a6, -(a7)                               ; 2BA28  2f0e
    jsr     sub_0C18E                               ; 2BA2A  4eb90000c18e
    bcc.b   loc_2BA76                               ; 2BA30  6444
    movea.l (a7), a5                                ; 2BA32  2a57
    move.w  $10(a5), $2c(a6)                        ; 2BA34  3d6d0010002c  x_base
    move.w  $14(a5), $30(a6)                        ; 2BA3A  3d6d00140030  z_base
    move.w  $18(a5), $34(a6)                        ; 2BA40  3d6d00180034  y_base
    move.b  $c(a5), $c(a6)                          ; 2BA46  1d6d000c000c  direcao(b7)/costas(b4)
    move.b  $f0(a5), $70(a6)                        ; 2BA4C  1d6d00f00070  energia
    move.b  $7a(a5), $7a(a6)                        ; 2BA52  1d6d007a007a
    move.b  $5b(a5), $5b(a6)                        ; 2BA58  1d6d005b005b
    moveq   #$0, d0                                 ; 2BA5E  7000
    move.b  $bf(a5), d0                             ; 2BA60  102d00bf
    move.b  d0, $3f(a6)                             ; 2BA64  1d40003f  variante
    add.w   d0, d0                                  ; 2BA68  d040
    add.w   d0, d0                                  ; 2BA6A  d040
    lea.l   $2bc58(pc), a0                          ; 2BA6C  41fa01ea  tabela_2BC58
    movea.l (a0, d0.w), a0                          ; 2BA70  20700000
    jsr     (a0)                                    ; 2BA74  4e90
loc_2BA76:
    movea.l (a7)+, a6                               ; 2BA76  2c5f
    rts                                             ; 2BA78  4e75

; --------------------------------------------------------------------------------
cauda_a_estado_06:
    tst.b   $23(a6)                                 ; 2BA7A  4a2e0023  passo_do_script
    bne.w   loc_2BBE8                               ; 2BA7E  66000168
    cmpi.b  #$2, $24(a6)                            ; 2BA82  0c2e00020024  duracao_do_passo
    bne.w   loc_2BBE8                               ; 2BA88  6600015e

; --------------------------------------------------------------------------------
cauda_a_estado_32:
    cmpi.w  #$654, $26(a6)                          ; 2BA8C  0c6e06540026  temporizador
    bcs.b   loc_2BA9A                               ; 2BA92  6506
    move.w  #$654, $26(a6)                          ; 2BA94  3d7c06540026  temporizador
loc_2BA9A:
    bset.b  #$2, $80(a6)                            ; 2BA9A  08ee00020080  objeto_acoplado
    move.b  #$c, $22(a6)                            ; 2BAA0  1d7c000c0022  estado
    lea.l   $2c244(pc), a0                          ; 2BAA6  41fa079c  script_2C244
    move.l  a0, $28(a6)                             ; 2BAAA  2d480028  script
    clr.b   $23(a6)                                 ; 2BAAE  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 2BAB2  1d7c00010024  duracao_do_passo
    subq.w  #$1, $ed5a.w                            ; 2BAB8  5378ed5a  inimigos_vivos
    lea.l   $e500.w, a0                             ; 2BABC  41f8e500  montarias_livres
    moveq   #$f, d0                                 ; 2BAC0  700f
loc_2BAC2:
    tst.b   (a0)                                    ; 2BAC2  4a10
    beq.b   loc_2BAD0                               ; 2BAC4  670a
    addq.l  #$2, a0                                 ; 2BAC6  5488
    dbra    d0, loc_2BAC2                           ; 2BAC8  51c8fff8
    bra.w   cauda_a_estado_12                       ; 2BACC  60000008
loc_2BAD0:
    move.b  $8(a6), (a0)+                           ; 2BAD0  10ee0008  numero_do_slot
    clr.b   (a0)                                    ; 2BAD4  4210

; --------------------------------------------------------------------------------
cauda_a_estado_12:
    cmpi.b  #$3, $65(a6)                            ; 2BAD6  0c2e00030065
    bcc.b   loc_2BAF6                               ; 2BADC  6418
    cmpi.w  #$708, $26(a6)                          ; 2BADE  0c6e07080026  temporizador
    bcc.b   loc_2BAF6                               ; 2BAE4  6410
    moveq   #$1, d7                                 ; 2BAE6  7e01
    jsr     sub_0C9BC                               ; 2BAE8  4eb90000c9bc
    bcs.w   sub_2B9CC                               ; 2BAEE  6500fedc
    bra.w   loc_2BBE8                               ; 2BAF2  600000f4
loc_2BAF6:
    bsr.w   sub_2B9CC                               ; 2BAF6  6100fed4
loc_2BAFA:
    move.b  #$d, $22(a6)                            ; 2BAFA  1d7c000d0022  estado
    clr.b   $23(a6)                                 ; 2BB00  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 2BB04  1d7c00010024  duracao_do_passo
    move.w  #$80, $42(a6)                           ; 2BB0A  3d7c00800042  acel_x
    move.w  #$80, $48(a6)                           ; 2BB10  3d7c00800048  acel_z

; --------------------------------------------------------------------------------
cauda_a_estado_13:
    move.w  $14(a6), d6                             ; 2BB16  3c2e0014  z
    tst.b   $5c(a6)                                 ; 2BB1A  4a2e005c
    bmi.b   loc_2BB26                               ; 2BB1E  6b06
    jsr     sub_0C0DA                               ; 2BB20  4eb90000c0da
loc_2BB26:
    moveq   #$8, d0                                 ; 2BB26  7008
    sub.w   $14(a6), d6                             ; 2BB28  9c6e0014  z
    bcc.b   loc_2BB32                               ; 2BB2C  6404
    neg.w   d6                                      ; 2BB2E  4446
    moveq   #$4, d0                                 ; 2BB30  7004
loc_2BB32:
    cmpi.w  #$8, d6                                 ; 2BB32  0c460008
    bcc.b   loc_2BB3A                               ; 2BB36  6402
    moveq   #$0, d0                                 ; 2BB38  7000
loc_2BB3A:
    bset.b  #$1, d0                                 ; 2BB3A  08c00001
    move.w  $ed32.w, d6                             ; 2BB3E  3c38ed32  camera_x
    cmpi.w  #$1200, d6                              ; 2BB42  0c461200
    bcs.b   loc_2BB58                               ; 2BB46  6510
    cmpi.w  #$12c0, d6                              ; 2BB48  0c4612c0
    bcc.b   loc_2BB60                               ; 2BB4C  6412
    addi.w  #$a0, d6                                ; 2BB4E  064600a0
    sub.w   $10(a6), d6                             ; 2BB52  9c6e0010  x
    bcc.b   loc_2BB60                               ; 2BB56  6408
loc_2BB58:
    bset.b  #$0, d0                                 ; 2BB58  08c00000
    bclr.b  #$1, d0                                 ; 2BB5C  08800001
loc_2BB60:
    move.w  d0, d6                                  ; 2BB60  3c00
    lea.l   $2bc6c(pc), a0                          ; 2BB62  41fa0108
    andi.w  #$f, d6                                 ; 2BB66  0246000f
    add.w   d6, d6                                  ; 2BB6A  dc46
    add.w   d6, d6                                  ; 2BB6C  dc46
    adda.w  d6, a0                                  ; 2BB6E  d0c6
    move.w  (a0)+, d1                               ; 2BB70  3218
    add.w   d1, d1                                  ; 2BB72  d241
    add.w   d1, d1                                  ; 2BB74  d241
    move.w  d1, $44(a6)                             ; 2BB76  3d410044  alvo_vel_x
    move.w  (a0)+, d1                               ; 2BB7A  3218
    add.w   d1, d1                                  ; 2BB7C  d241
    add.w   d1, d1                                  ; 2BB7E  d241
    move.w  d1, $4a(a6)                             ; 2BB80  3d41004a  alvo_vel_z
    lea.l   $2beee(pc), a0                          ; 2BB84  41fa0368  script_2BEEE
    btst.b  #$2, d0                                 ; 2BB88  08000002
    bne.b   loc_2BB9C                               ; 2BB8C  660e
    lea.l   $2be1e(pc), a0                          ; 2BB8E  41fa028e  script_2BE1E
    btst.b  #$3, d0                                 ; 2BB92  08000003
    bne.b   loc_2BB9C                               ; 2BB96  6604
    lea.l   $2bfbe(pc), a0                          ; 2BB98  41fa0424  script_2BFBE
loc_2BB9C:
    move.l  a0, $28(a6)                             ; 2BB9C  2d480028  script
    bset.b  #$7, $c(a6)                             ; 2BBA0  08ee0007000c  direcao(b7)/costas(b4)
    btst.b  #$1, d0                                 ; 2BBA6  08000001
    bne.b   loc_2BBB2                               ; 2BBAA  6606
    bclr.b  #$7, $c(a6)                             ; 2BBAC  08ae0007000c  direcao(b7)/costas(b4)
loc_2BBB2:
    move.b  $58(a6), d0                             ; 2BBB2  102e0058  colisao
    andi.b  #$c0, d0                                ; 2BBB6  020000c0
    beq.w   loc_2BBE8                               ; 2BBBA  6700002c
    cmpi.w  #$41, $66(a6)                           ; 2BBBE  0c6e00410066  altura_do_degrau
    bcs.w   loc_2B838                               ; 2BBC4  6500fc72
    bra.w   loc_2BBE8                               ; 2BBC8  6000001e

; --------------------------------------------------------------------------------
sub_2BBCC:
    move.b  #$e, $22(a6)                            ; 2BBCC  1d7c000e0022  estado
    rts                                             ; 2BBD2  4e75

; --------------------------------------------------------------------------------
cauda_a_estado_14:
    clr.b   $7b(a6)                                 ; 2BBD4  422e007b  vulnerabilidade
    clr.w   $0(a6)                                  ; 2BBD8  426e0000  flags
    jsr     libera_paleta                           ; 2BBDC  4eb90000400e  Libera a linha de paleta do objeto.
    jmp     oculta_sprite                           ; 2BBE2  4ef900004400
loc_2BBE8:
    jsr     acelera_x                               ; 2BBE8  4eb9000045c4  Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z                               ; 2BBEE  4eb9000045d8  Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade                               ; 2BBF4  4eb900004626  Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao                         ; 2BBFA  4eb90000458e  Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     colisao_cenario                         ; 2BC00  4eb90000c42c  Compara com o mapa de alturas.
    jsr     ia_distancias                           ; 2BC06  4eb90000ca6e  Distancia ao quadrado ate cada jogador e escolha do alvo.
    jsr     script_com_caixa_salvando               ; 2BC0C  4eb90000bd54  Salva a posicao base e cai em $BD66.
    jsr     sub_0ADB2                               ; 2BC12  4eb90000adb2
    tst.b   d0                                      ; 2BC18  4a00
    beq.b   loc_2BC2A                               ; 2BC1A  670e
    cmpi.b  #$3, $22(a6)                            ; 2BC1C  0c2e00030022  estado
    bne.b   loc_2BC2A                               ; 2BC22  6606
    move.b  #$1, $25(a6)                            ; 2BC24  1d7c00010025
loc_2BC2A:
    jmp     desenha_base_centro                     ; 2BC2A  4ef9000041fa
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 2BC30
    dc.w    $4E71,$4E71,$4E71,$4E71,$2900,$1900,$2100,$1100; 2BC40
    dc.w    $0D00,$1D00,$1500,$2500                     ; 2BC50

tabela_2BC58:            ; 2BC58
    dc.l    sub_18AD2                                   ; [00] $18AD2
    dc.l    sub_18AF0                                   ; [01] $18AF0
    dc.l    sub_18B0C                                   ; [02] $18B0C
    dc.l    sub_1A092                                   ; [03] $1A092
    dc.l    sub_1B434                                   ; [04] $1B434
    dc.w    $0000,$0000,$0180,$0000,$FE80,$0000,$0000,$0000; 2BC6C
    dc.w    $0000,$FE80,$0110,$FEF0,$FEF0,$FEF0,$0000,$0000; 2BC7C
    dc.w    $0000,$0180,$0110,$0110,$FEF0,$0110,$0000,$0000; 2BC8C
    dc.w    $0000,$0000,$0000,$0000,$0000,$0000,$0000,$0000; 2BC9C

tabela_de_estados_cauda_a:            ; 2BCAC
    dc.l    cauda_a_estado_00                           ; [00] $2B344
    dc.l    cauda_a_estado_01                           ; [01] $2B39C
    dc.l    cauda_a_estado_02                           ; [02] $2B6A2
    dc.l    cauda_a_estado_03                           ; [03] $2B70C
    dc.l    cauda_a_estado_04                           ; [04] $2B794
    dc.l    cauda_a_estado_04                           ; [05] $2B794
    dc.l    cauda_a_estado_06                           ; [06] $2BA7A
    dc.l    cauda_a_estado_06                           ; [07] $2BA7A
    dc.l    cauda_a_estado_06                           ; [08] $2BA7A
    dc.l    cauda_a_estado_06                           ; [09] $2BA7A
    dc.l    cauda_a_estado_06                           ; [10] $2BA7A
    dc.l    cauda_a_estado_11                           ; [11] $2B9B6
    dc.l    cauda_a_estado_12                           ; [12] $2BAD6
    dc.l    cauda_a_estado_13                           ; [13] $2BB16
    dc.l    cauda_a_estado_14                           ; [14] $2BBD4
    dc.l    cauda_a_estado_15                           ; [15] $2B95E
    dc.l    cauda_a_estado_15                           ; [16] $2B95E
    dc.l    cauda_a_estado_15                           ; [17] $2B95E
    dc.l    cauda_a_estado_15                           ; [18] $2B95E
    dc.l    cauda_a_estado_15                           ; [19] $2B95E
    dc.l    cauda_a_estado_15                           ; [20] $2B95E
    dc.l    cauda_a_estado_15                           ; [21] $2B95E
    dc.l    cauda_a_estado_15                           ; [22] $2B95E
    dc.l    cauda_a_estado_15                           ; [23] $2B95E
    dc.l    cauda_a_estado_24                           ; [24] $2B872
    dc.l    cauda_a_estado_25                           ; [25] $2B8FA
tabela_de_reacoes_cauda_a:            ; 2BD14
    dc.l    cauda_a_estado_26                           ; [00] $2BA26
    dc.l    cauda_a_estado_26                           ; [01] $2BA26
    dc.l    cauda_a_estado_26                           ; [02] $2BA26
    dc.l    cauda_a_estado_26                           ; [03] $2BA26
    dc.l    cauda_a_estado_26                           ; [04] $2BA26
    dc.l    cauda_a_estado_26                           ; [05] $2BA26
    dc.l    cauda_a_estado_32                           ; [06] $2BA8C
tabela_de_alcance_dos_golpes_cauda_a:            ; 2BD30
    dc.l    cauda_a_estado_33                           ; [00] $2BFFA
    dc.l    cauda_a_estado_33                           ; [01] $2BFFA
    dc.l    cauda_a_estado_33                           ; [02] $2BFFA
    dc.l    cauda_a_estado_33                           ; [03] $2BFFA
    dc.l    cauda_a_estado_33                           ; [04] $2BFFA
    dc.l    cauda_a_estado_33                           ; [05] $2BFFA
    dc.l    cauda_a_estado_33                           ; [06] $2BFFA
tabela_de_golpes_cauda_a:            ; 2BD4C
    dc.l    cauda_a_estado_40                           ; [00] $2B924
    dc.l    cauda_a_estado_40                           ; [01] $2B924
    dc.l    cauda_a_estado_40                           ; [02] $2B924
    dc.l    cauda_a_estado_40                           ; [03] $2B924
    dc.l    cauda_a_estado_40                           ; [04] $2B924
    dc.l    cauda_a_estado_40                           ; [05] $2B924
    dc.l    cauda_a_estado_40                           ; [06] $2B924
    dc.w    $0000,$00FF,$0000,$0000                     ; 2BD68

script_2BD70:                    ; 2BD70  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur   1  flags 1  dx   -8  dy    0  quadro  191   caixa [-4, 20, -60, 0]
    dc.b    $01,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$BF
    dc.w    $8126,$0FF3,$0000,$00FF,$0000,$0000         ; 2BD7E

script_2BD8A:                    ; 2BD8A  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   6  flags 1  dx  -10  dy    6  quadro  181   caixa [-2, 22, -66, -6]
    ; dur   6  flags 1  dx   -7  dy    5  quadro  182   caixa [-5, 19, -65, -5]
    ; dur   6  flags 1  dx   -6  dy    2  quadro  183   caixa [-6, 18, -62, -2]
    ; dur   6  flags 1  dx   -7  dy    0  quadro  184   caixa [-5, 19, -60, 0]
    dc.b    $06,$01,$FF,$F6,$00,$06,$FE,$16,$BE,$FA,$00,$B5
    dc.b    $06,$01,$FF,$F9,$00,$05,$FB,$13,$BF,$FB,$00,$B6
    dc.b    $06,$01,$FF,$FA,$00,$02,$FA,$12,$C2,$FE,$00,$B7
    dc.b    $06,$01,$FF,$F9,$00,$00,$FB,$13,$C4,$00,$00,$B8
    dc.w    $8121,$10F1,$8121,$0DF3,$8121,$0DF6,$8121,$0DF8; 2BDBC
    dc.w    $0000,$00FF,$0000,$0000                     ; 2BDCC

script_2BDD4:                    ; 2BDD4  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   6  flags 1  dx   -7  dy    0  quadro  184   caixa [-5, 19, -60, 0]
    ; dur   6  flags 1  dx   -6  dy    2  quadro  183   caixa [-6, 18, -62, -2]
    ; dur   6  flags 1  dx   -7  dy    5  quadro  182   caixa [-5, 19, -65, -5]
    ; dur   6  flags 1  dx  -10  dy    6  quadro  181   caixa [-2, 22, -66, -6]
    dc.b    $06,$01,$FF,$F9,$00,$00,$FB,$13,$C4,$00,$00,$B8
    dc.b    $06,$01,$FF,$FA,$00,$02,$FA,$12,$C2,$FE,$00,$B7
    dc.b    $06,$01,$FF,$F9,$00,$05,$FB,$13,$BF,$FB,$00,$B6
    dc.b    $06,$01,$FF,$F6,$00,$06,$FE,$16,$BE,$FA,$00,$B5
    dc.w    $8121,$0DF8,$8121,$0DF6,$8121,$0DF3,$8121,$10F1; 2BE06
    dc.w    $0000,$00FF,$0000,$0000                     ; 2BE16

script_2BE1E:                    ; 2BE1E  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   4  flags 1  dx  -10  dy    6  quadro  181   caixa [10, 10, 34, 34]
    ; dur   4  flags 1  dx   -7  dy    5  quadro  182   caixa [7, 7, 35, 35]
    ; dur   4  flags 1  dx   -6  dy    2  quadro  183   caixa [6, 6, 38, 38]
    ; dur   4  flags 1  dx   -7  dy    0  quadro  184   caixa [7, 7, 40, 40]
    dc.b    $04,$01,$FF,$F6,$00,$06,$0A,$0A,$22,$22,$00,$B5
    dc.b    $04,$01,$FF,$F9,$00,$05,$07,$07,$23,$23,$00,$B6
    dc.b    $04,$01,$FF,$FA,$00,$02,$06,$06,$26,$26,$00,$B7
    dc.b    $04,$01,$FF,$F9,$00,$00,$07,$07,$28,$28,$00,$B8
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2BE50

script_2BE5A:                    ; 2BE5A  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   6  flags 1  dx   -5  dy    3  quadro  185   caixa [-7, 17, -63, -3]
    ; dur   6  flags 1  dx   -7  dy    4  quadro  186   caixa [-5, 19, -64, -4]
    ; dur   6  flags 1  dx   -3  dy    4  quadro  187   caixa [-9, 15, -64, -4]
    ; dur   6  flags 1  dx   -6  dy    4  quadro  188   caixa [-6, 18, -64, -4]
    dc.b    $06,$01,$FF,$FB,$00,$03,$F9,$11,$C1,$FD,$00,$B9
    dc.b    $06,$01,$FF,$F9,$00,$04,$FB,$13,$C0,$FC,$00,$BA
    dc.b    $06,$01,$FF,$FD,$00,$04,$F7,$0F,$C0,$FC,$00,$BB
    dc.b    $06,$01,$FF,$FA,$00,$04,$FA,$12,$C0,$FC,$00,$BC
    dc.w    $8122,$07F0,$8122,$09F0,$8122,$06F0,$8122,$08F0; 2BE8C
    dc.w    $0000,$00FF,$0000,$0000                     ; 2BE9C

script_2BEA4:                    ; 2BEA4  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   6  flags 1  dx   -6  dy    4  quadro  188   caixa [-6, 18, -64, -4]
    ; dur   6  flags 1  dx   -3  dy    4  quadro  187   caixa [-9, 15, -64, -4]
    ; dur   6  flags 1  dx   -7  dy    4  quadro  186   caixa [-5, 19, -64, -4]
    ; dur   6  flags 1  dx   -5  dy    3  quadro  185   caixa [-7, 17, -63, -3]
    dc.b    $06,$01,$FF,$FA,$00,$04,$FA,$12,$C0,$FC,$00,$BC
    dc.b    $06,$01,$FF,$FD,$00,$04,$F7,$0F,$C0,$FC,$00,$BB
    dc.b    $06,$01,$FF,$F9,$00,$04,$FB,$13,$C0,$FC,$00,$BA
    dc.b    $06,$01,$FF,$FB,$00,$03,$F9,$11,$C1,$FD,$00,$B9
    dc.w    $8122,$08F0,$8122,$06F0,$8122,$09F0,$8122,$07F0; 2BED6
    dc.w    $0000,$00FF,$0000,$0000                     ; 2BEE6

script_2BEEE:                    ; 2BEEE  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   4  flags 1  dx   -5  dy    3  quadro  185   caixa [5, 5, 37, 37]
    ; dur   4  flags 1  dx   -7  dy    4  quadro  186   caixa [7, 7, 36, 36]
    ; dur   4  flags 1  dx   -3  dy    4  quadro  187   caixa [3, 3, 36, 36]
    ; dur   4  flags 1  dx   -6  dy    4  quadro  188   caixa [6, 6, 36, 36]
    dc.b    $04,$01,$FF,$FB,$00,$03,$05,$05,$25,$25,$00,$B9
    dc.b    $04,$01,$FF,$F9,$00,$04,$07,$07,$24,$24,$00,$BA
    dc.b    $04,$01,$FF,$FD,$00,$04,$03,$03,$24,$24,$00,$BB
    dc.b    $04,$01,$FF,$FA,$00,$04,$06,$06,$24,$24,$00,$BC
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2BF20

script_2BF2A:                    ; 2BF2A  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   6  flags 1  dx   -8  dy    0  quadro  189   caixa [-4, 20, -60, 0]
    ; dur   6  flags 1  dx   -8  dy    0  quadro  194   caixa [-4, 20, -60, 0]
    ; dur   6  flags 1  dx   -8  dy    0  quadro  190   caixa [-4, 20, -60, 0]
    ; dur   6  flags 1  dx   -8  dy    0  quadro  195   caixa [-4, 20, -60, 0]
    dc.b    $06,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$BD
    dc.b    $06,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$C2
    dc.b    $06,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$BE
    dc.b    $06,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$C3
    dc.w    $8123,$12F3,$8123,$11F2,$8123,$11F3,$8123,$11F2; 2BF5C
    dc.w    $0000,$00FF,$0000,$0000                     ; 2BF6C

script_2BF74:                    ; 2BF74  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   4  flags 1  dx   -8  dy    0  quadro  189   caixa [-4, 20, -60, 0]
    ; dur   4  flags 1  dx   -8  dy    0  quadro  194   caixa [-4, 20, -60, 0]
    ; dur   4  flags 1  dx   -8  dy    0  quadro  190   caixa [-4, 20, -60, 0]
    ; dur   4  flags 1  dx   -8  dy    0  quadro  195   caixa [-4, 20, -60, 0]
    dc.b    $04,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$BD
    dc.b    $04,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$C2
    dc.b    $04,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$BE
    dc.b    $04,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$C3
    dc.w    $8123,$12F3,$8123,$11F2,$8123,$11F3,$8123,$11F2; 2BFA6
    dc.w    $0000,$00FF,$0000,$0000                     ; 2BFB6

script_2BFBE:                    ; 2BFBE  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   4  flags 1  dx   -8  dy    0  quadro  189   caixa [8, 8, 40, 40]
    ; dur   4  flags 1  dx   -8  dy    0  quadro  194   caixa [8, 8, 40, 40]
    ; dur   4  flags 1  dx   -8  dy    0  quadro  190   caixa [8, 8, 40, 40]
    ; dur   4  flags 1  dx   -8  dy    0  quadro  195   caixa [8, 8, 40, 40]
    dc.b    $04,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$BD
    dc.b    $04,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$C2
    dc.b    $04,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$BE
    dc.b    $04,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$C3
    dc.w    $FFFF,$0508,$0005,$F828,$F8FE               ; 2BFF0

cauda_a_estado_33:                    ; 2BFFA  script de 12 bytes por passo, 13 passos
    dc.w    13
    ; dur   8  flags 1  dx   -8  dy    0  quadro  191   caixa [-4, 20, -60, 0]
    ; dur   8  flags 1  dx   -8  dy    0  quadro  191   caixa [-4, 20, -60, 0]
    ; dur   4  flags 1  dx  -14  dy    0  quadro  196   caixa [2, 26, -60, 0]
    ; dur   4  flags 1  dx   -6  dy    0  quadro  197   caixa [-6, 18, -60, 0]
    ; dur   4  flags 1  dx    8  dy    0  quadro  198   caixa [-20, 4, -60, 0]
    ; dur   1  flags 1  dx   20  dy    0  quadro  199   caixa [-32, -8, -60, 0]
    ; dur   3  flags 1  dx   20  dy    0  quadro  199   caixa [-32, -8, -60, 0]
    ; dur   8  flags 0  dx    8  dy    0  quadro  191   caixa [-20, 4, -60, 0]
    ; dur   4  flags 0  dx   14  dy    0  quadro  196   caixa [-26, -2, -60, 0]
    ; dur   4  flags 0  dx    6  dy    0  quadro  197   caixa [-18, 6, -60, 0]
    ; dur   4  flags 0  dx   -8  dy    0  quadro  198   caixa [-4, 20, -60, 0]
    ; dur   4  flags 0  dx  -20  dy    0  quadro  199   caixa [8, 32, -60, 0]
    ; dur   8  flags 1  dx   -8  dy    0  quadro  191   caixa [-4, 20, -60, 0]
    dc.b    $08,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$BF
    dc.b    $08,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$BF
    dc.b    $04,$01,$FF,$F2,$00,$00,$02,$1A,$C4,$00,$00,$C4
    dc.b    $04,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$00,$C5
    dc.b    $04,$01,$00,$08,$00,$00,$EC,$04,$C4,$00,$00,$C6
    dc.b    $01,$01,$00,$14,$00,$00,$E0,$F8,$C4,$00,$00,$C7
    dc.b    $03,$01,$00,$14,$00,$00,$E0,$F8,$C4,$00,$00,$C7
    dc.b    $08,$00,$00,$08,$00,$00,$EC,$04,$C4,$00,$00,$BF
    dc.b    $04,$00,$00,$0E,$00,$00,$E6,$FE,$C4,$00,$00,$C4
    dc.b    $04,$00,$00,$06,$00,$00,$EE,$06,$C4,$00,$00,$C5
    dc.b    $04,$00,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$C6
    dc.b    $04,$00,$FF,$EC,$00,$00,$08,$20,$C4,$00,$00,$C7
    dc.b    $08,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$BF
    dc.w    $8126,$0FF3,$8126,$0FF3,$8127,$10F1,$0127,$05F1; 2C098
    dc.w    $8128,$F2F3,$0126,$E5F3,$0126,$E5F3,$0126,$F1F3; 2C0A8
    dc.w    $0127,$F0F1,$8127,$FBF1,$0128,$0EF3,$8126,$1BF3; 2C0B8
    dc.w    $8126,$0FF3,$0504,$0000,$102E,$E0F8         ; 2C0C8

script_2C0D4:                    ; 2C0D4  script de 12 bytes por passo, 2 passos
    dc.w    2
    ; dur 255  flags 1  dx  -20  dy    0  quadro  202   caixa [8, 32, -60, 0]
    ; dur   8  flags 1  dx    0  dy   12  quadro  200   caixa [-12, 12, -72, -12]
    dc.b    $FF,$01,$FF,$EC,$00,$00,$08,$20,$C4,$00,$00,$CA
    dc.b    $08,$01,$00,$00,$00,$0C,$F4,$0C,$B8,$F4,$00,$C8
    dc.w    $8125,$16FB,$8124,$08EF,$0000,$00FF,$0000,$0000; 2C0EE

script_2C0FE:                    ; 2C0FE  script de 12 bytes por passo, 5 passos
    dc.w    5
    ; dur   4  flags 1  dx    0  dy    0  quadro  200   caixa [-12, 12, -60, 0]
    ; dur   2  flags 1  dx    0  dy    0  quadro  200   caixa [-12, 12, -60, 0]
    ; dur  60  flags 1  dx    6  dy    4  quadro  201   caixa [-18, 6, -64, -4]
    ; dur  60  flags 1  dx    6  dy    4  quadro  201   caixa [-18, 6, -64, -4]
    ; dur   2  flags 1  dx    0  dy    0  quadro  200   caixa [-12, 12, -60, 0]
    dc.b    $04,$01,$00,$00,$00,$00,$F4,$0C,$C4,$00,$00,$C8
    dc.b    $02,$01,$00,$00,$00,$00,$F4,$0C,$C4,$00,$00,$C8
    dc.b    $3C,$01,$00,$06,$00,$04,$EE,$06,$C0,$FC,$00,$C9
    dc.b    $3C,$01,$00,$06,$00,$04,$EE,$06,$C0,$FC,$00,$C9
    dc.b    $02,$01,$00,$00,$00,$00,$F4,$0C,$C4,$00,$00,$C8
    dc.w    $8124,$08EF,$8124,$08EF,$8124,$02E4,$8124,$02E4; 2C13C
    dc.w    $8124,$08EF,$0000,$00FF,$0000,$0000         ; 2C14C

script_2C158:                    ; 2C158  script de 12 bytes por passo, 5 passos
    dc.w    5
    ; dur   4  flags 1  dx    0  dy    0  quadro  200   caixa [-12, 12, -60, 0]
    ; dur   2  flags 1  dx    0  dy    0  quadro  200   caixa [-12, 12, -60, 0]
    ; dur  60  flags 1  dx    6  dy    4  quadro  201   caixa [-18, 6, -64, -4]
    ; dur  60  flags 1  dx    6  dy    4  quadro  201   caixa [-18, 6, -64, -4]
    ; dur   2  flags 1  dx    0  dy    0  quadro  200   caixa [-12, 12, -60, 0]
    dc.b    $04,$01,$00,$00,$00,$00,$F4,$0C,$C4,$00,$00,$C8
    dc.b    $02,$01,$00,$00,$00,$00,$F4,$0C,$C4,$00,$00,$C8
    dc.b    $3C,$01,$00,$06,$00,$04,$EE,$06,$C0,$FC,$00,$C9
    dc.b    $3C,$01,$00,$06,$00,$04,$EE,$06,$C0,$FC,$00,$C9
    dc.b    $02,$01,$00,$00,$00,$00,$F4,$0C,$C4,$00,$00,$C8
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2C196

script_2C1A0:                    ; 2C1A0  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur  30  flags 1  dx   -8  dy    0  quadro  191   caixa [8, 8, 40, 40]
    ; dur   4  flags 1  dx   -8  dy    0  quadro  191   caixa [8, 8, 40, 40]
    ; dur   4  flags 1  dx   -8  dy    0  quadro  192   caixa [8, 8, 40, 40]
    ; dur   4  flags 1  dx   -8  dy    0  quadro  193   caixa [8, 8, 40, 40]
    ; dur   8  flags 1  dx   -8  dy    0  quadro  193   caixa [8, 8, 40, 40]
    ; dur  12  flags 1  dx   -8  dy    0  quadro  192   caixa [8, 8, 40, 40]
    dc.b    $1E,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$BF
    dc.b    $04,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$BF
    dc.b    $04,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$C0
    dc.b    $04,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$C1
    dc.b    $08,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$C1
    dc.b    $0C,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$C0
    dc.w    $8000,$0000,$8126,$0FF3,$8000,$0FF0,$8000,$0FF0; 2C1EA
    dc.w    $8000,$0000,$8000,$0000,$0000,$00FF,$0000,$0000; 2C1FA

script_2C20A:                    ; 2C20A  script de 12 bytes por passo, 3 passos
    dc.w    3
    ; dur  10  flags 1  dx  -10  dy    6  quadro  181   caixa [-2, 22, -66, -6]
    ; dur   8  flags 1  dx   -4  dy    0  quadro  203   caixa [4, 4, 40, 40]
    ; dur   8  flags 1  dx   -4  dy    0  quadro  203   caixa [4, 4, 40, 40]
    dc.b    $0A,$01,$FF,$F6,$00,$06,$FE,$16,$BE,$FA,$00,$B5
    dc.b    $08,$01,$FF,$FC,$00,$00,$04,$04,$28,$28,$00,$CB
    dc.b    $08,$01,$FF,$FC,$00,$00,$04,$04,$28,$28,$00,$CB
    dc.w    $8121,$10F1,$8129,$0000,$812A,$0F00,$0000,$00FF; 2C230
    dc.w    $0000,$0000                                 ; 2C240

script_2C244:                    ; 2C244  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur  12  flags 1  dx   -4  dy    0  quadro  203   caixa [4, 4, 40, 40]
    dc.b    $0C,$01,$FF,$FC,$00,$00,$04,$04,$28,$28,$00,$CB
    dc.w    $FFFF                                       ; 2C252

tabela_2C254:            ; 2C254
    dc.l    sub_2B0DC                                   ; [00] $2B0DC
    dc.l    sub_2E3C4                                   ; [01] $2E3C4
    dc.l    sub_31788                                   ; [02] $31788
    dc.w    $4E71,$4E71                                 ; 2C260

; --------------------------------------------------------------------------------
cria_objeto_2C264:
    moveq   #$63, d0                                ; 2C264  7063
    move.b  #$10, $f0(a6)                           ; 2C266  1d7c001000f0  acoplado.energia
    bsr.b   sub_2C29A                               ; 2C26C  612c
    move.b  #$10, $bf(a6)                           ; 2C26E  1d7c001000bf  acoplado.variante
    rts                                             ; 2C274  4e75

; --------------------------------------------------------------------------------
cria_objeto_2C276:
    moveq   #$64, d0                                ; 2C276  7064
    move.b  #$10, $f0(a6)                           ; 2C278  1d7c001000f0  acoplado.energia
    bsr.b   sub_2C29A                               ; 2C27E  611a
    move.b  #$11, $bf(a6)                           ; 2C280  1d7c001100bf  acoplado.variante
    rts                                             ; 2C286  4e75

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_2C288:
    moveq   #$65, d0                                ; 2C288  7065
    move.b  #$10, $f0(a6)                           ; 2C28A  1d7c001000f0  acoplado.energia
    bsr.b   sub_2C29A                               ; 2C290  6108
    move.b  #$12, $bf(a6)                           ; 2C292  1d7c001200bf  acoplado.variante
    rts                                             ; 2C298  4e75

; --------------------------------------------------------------------------------
sub_2C29A:
    move.w  d0, -(a7)                               ; 2C29A  3f00
    lea.l   $2c2e4(pc), a0                          ; 2C29C  41fa0046  montaria_de_cauda_b
    move.l  a0, $2(a6)                              ; 2C2A0  2d480002  manipulador
    lea.l   $2ce16(pc), a0                          ; 2C2A4  41fa0b70  script_2CE16
    move.l  a0, $28(a6)                             ; 2C2A8  2d480028  script
    move.w  #$f40c, $52(a6)                         ; 2C2AC  3d7cf40c0052
    move.b  #$23, $b(a6)                            ; 2C2B2  1d7c0023000b  paleta
    move.b  #$1, $24(a6)                            ; 2C2B8  1d7c00010024  duracao_do_passo
    move.b  #$20, $70(a6)                           ; 2C2BE  1d7c00200070  energia
    move.b  #$10, $73(a6)                           ; 2C2C4  1d7c00100073  golpes_que_da
    move.b  #$30, $72(a6)                           ; 2C2CA  1d7c00300072  golpes_que_recebe
    jsr     aloca_paleta                            ; 2C2D0  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    jsr     sub_0C174                               ; 2C2D6  4eb90000c174
    move.w  (a7)+, d0                               ; 2C2DC  301f
    jmp     monta_cavaleiro                         ; 2C2DE  4ef90000af12

; --------------------------------------------------------------------------------
; Manipulador de objeto.
montaria_de_cauda_b:
    tst.b   $ec9f.w                                 ; 2C2E4  4a38ec9f  magia_em_curso
    beq.b   loc_2C2F0                               ; 2C2E8  6706
    jmp     sub_0A8A0                               ; 2C2EA  4ef90000a8a0
loc_2C2F0:
    tst.b   $64(a6)                                 ; 2C2F0  4a2e0064  espera
    beq.b   loc_2C312                               ; 2C2F4  671c
    subq.b  #$1, $64(a6)                            ; 2C2F6  532e0064  espera
    move.b  $58(a6), d0                             ; 2C2FA  102e0058  colisao
    andi.b  #$c0, d0                                ; 2C2FE  020000c0
    bne.b   loc_2C312                               ; 2C302  660e
    cmpi.b  #$8, $64(a6)                            ; 2C304  0c2e00080064  espera
    bcs.b   loc_2C312                               ; 2C30A  6506
    move.b  #$7, $64(a6)                            ; 2C30C  1d7c00070064  espera
loc_2C312:
    bclr.b  #$2, $0(a6)                             ; 2C312  08ae00020000  flags
    beq.b   loc_2C32E                               ; 2C318  6714
    jmp     sub_0CBD2                               ; 2C31A  4ef90000cbd2

; --------------------------------------------------------------------------------
sub_2C320:
    bsr.w   sub_2CA38                               ; 2C320  61000716
    move.b  $8b(a6), d0                             ; 2C324  102e008b  acoplado.paleta
    jsr     monta_cavaleiro                         ; 2C328  4eb90000af12  Mostra o cavaleiro sobre a montaria.
loc_2C32E:
    jsr     restaura_posicao                        ; 2C32E  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    jsr     ia_sorteia_temperamento                 ; 2C334  4eb900018c76  A cada 128 quadros troca +$3D.
    addq.w  #$1, $26(a6)                            ; 2C33A  526e0026  temporizador
    bclr.b  #$7, $d(a6)                             ; 2C33E  08ae0007000d
    tst.b   $79(a6)                                 ; 2C344  4a2e0079  golpe_recebido
    beq.b   loc_2C370                               ; 2C348  6726
    tst.b   $7b(a6)                                 ; 2C34A  4a2e007b  vulnerabilidade
    bpl.b   loc_2C35A                               ; 2C34E  6a0a
    clr.b   $79(a6)                                 ; 2C350  422e0079  golpe_recebido
    clr.b   $7a(a6)                                 ; 2C354  422e007a
    bra.b   loc_2C370                               ; 2C358  6016
loc_2C35A:
    lea.l   $2cdba(pc), a0                          ; 2C35A  41fa0a5e  tabela_de_reacoes_cauda_b
    moveq   #$0, d0                                 ; 2C35E  7000
    move.b  $79(a6), d0                             ; 2C360  102e0079  golpe_recebido
    subq.w  #$1, d0                                 ; 2C364  5340
    add.w   d0, d0                                  ; 2C366  d040
    add.w   d0, d0                                  ; 2C368  d040
    movea.l (a0, d0.w), a0                          ; 2C36A  20700000
    jsr     (a0)                                    ; 2C36E  4e90
loc_2C370:
    btst.b  #$3, $0(a6)                             ; 2C370  082e00030000  flags
    bne.b   loc_2C3B4                               ; 2C376  663c
    cmpi.b  #$c, $22(a6)                            ; 2C378  0c2e000c0022  estado
    bne.b   loc_2C384                               ; 2C37E  6604
    addq.w  #$8, $26(a6)                            ; 2C380  506e0026  temporizador
loc_2C384:
    cmpi.b  #$d, $22(a6)                            ; 2C384  0c2e000d0022  estado
    beq.b   loc_2C3B0                               ; 2C38A  6724
    cmpi.b  #$e, $22(a6)                            ; 2C38C  0c2e000e0022  estado
    beq.b   loc_2C3B4                               ; 2C392  6720
    cmpi.w  #$1500, $54(a6)                         ; 2C394  0c6e15000054  altura_do_chao
    bcs.b   loc_2C3B4                               ; 2C39A  6518
    cmpi.w  #$1400, $18(a6)                         ; 2C39C  0c6e14000018  y
    bcs.b   loc_2C3B4                               ; 2C3A2  6510
    subq.w  #$1, $ed5a.w                            ; 2C3A4  5378ed5a  inimigos_vivos
    moveq   #$2, d1                                 ; 2C3A8  7202
    jsr     ia_perde_registro                       ; 2C3AA  4eb9000195b2  Libera o registro e conta a derrota.
loc_2C3B0:
    bsr.w   sub_2CC7A                               ; 2C3B0  610008c8
loc_2C3B4:
    moveq   #$0, d6                                 ; 2C3B4  7c00
    moveq   #$0, d7                                 ; 2C3B6  7e00
    movea.w $38(a6), a4                             ; 2C3B8  386e0038  registro_de_ia
    lea.l   $2cd52(pc), a0                          ; 2C3BC  41fa0994  tabela_de_estados_cauda_b
    moveq   #$0, d0                                 ; 2C3C0  7000
    move.b  $22(a6), d0                             ; 2C3C2  102e0022  estado
    add.w   d0, d0                                  ; 2C3C6  d040
    add.w   d0, d0                                  ; 2C3C8  d040
    movea.l (a0, d0.w), a0                          ; 2C3CA  20700000
    jmp     (a0)                                    ; 2C3CE  4ed0
loc_2C3D0:
    move.b  #$0, $22(a6)                            ; 2C3D0  1d7c00000022  estado
    lea.l   $2ce16(pc), a0                          ; 2C3D6  41fa0a3e  script_2CE16
    move.l  a0, $28(a6)                             ; 2C3DA  2d480028  script
    clr.b   $23(a6)                                 ; 2C3DE  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 2C3E2  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 2C3E8  7000
    move.w  d0, $40(a6)                             ; 2C3EA  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 2C3EE  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 2C3F2  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 2C3F6  3d40004a  alvo_vel_z

; --------------------------------------------------------------------------------
cauda_b_estado_00:
    tst.w   $74(a6)                                 ; 2C3FA  4a6e0074  parametro_de_aparicao
    beq.b   loc_2C426                               ; 2C3FE  6726
    cmpi.w  #$1000, $74(a6)                         ; 2C400  0c6e10000074  parametro_de_aparicao
    bcs.b   loc_2C41A                               ; 2C406  6512
    move.w  $74(a6), d0                             ; 2C408  302e0074  parametro_de_aparicao
    andi.w  #$f, d0                                 ; 2C40C  0240000f
    cmp.w   $ed5a.w, d0                             ; 2C410  b078ed5a  inimigos_vivos
    bcc.b   loc_2C422                               ; 2C414  640c
    bra.w   loc_2CC96                               ; 2C416  6000087e
loc_2C41A:
    subq.w  #$1, $74(a6)                            ; 2C41A  536e0074  parametro_de_aparicao
    bra.w   loc_2CC96                               ; 2C41E  60000876
loc_2C422:
    clr.w   $74(a6)                                 ; 2C422  426e0074  parametro_de_aparicao
loc_2C426:
    bsr.w   cauda_b_estado_25                       ; 2C426  61000588
    tst.w   d3                                      ; 2C42A  4a43
    bpl.w   loc_2C9CC                               ; 2C42C  6a00059e
    tst.b   $1(a4)                                  ; 2C430  4a2c0001
    beq.w   loc_2CC96                               ; 2C434  67000860
loc_2C438:
    move.b  #$1, $22(a6)                            ; 2C438  1d7c00010022  estado
    clr.b   $23(a6)                                 ; 2C43E  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 2C442  1d7c00010024  duracao_do_passo
    moveq   #$20, d0                                ; 2C448  7020
    move.w  d0, $42(a6)                             ; 2C44A  3d400042  acel_x
    move.w  d0, $48(a6)                             ; 2C44E  3d400048  acel_z

; --------------------------------------------------------------------------------
cauda_b_estado_01:
    bsr.w   cauda_b_estado_25                       ; 2C452  6100055c
    tst.w   d3                                      ; 2C456  4a43
    bpl.w   loc_2C9CC                               ; 2C458  6a000572
    cmpi.b  #$1, $24(a6)                            ; 2C45C  0c2e00010024  duracao_do_passo
    bne.w   loc_2CC96                               ; 2C462  66000832
    tst.b   $1(a4)                                  ; 2C466  4a2c0001
    beq.w   loc_2C3D0                               ; 2C46A  6700ff64
    move.b  $8(a6), d0                              ; 2C46E  102e0008  numero_do_slot
    lea.l   $c000.w, a5                             ; 2C472  4bf8c000  objetos
    move.w  #$ffd0, d7                              ; 2C476  3e3cffd0
    cmp.b   $ed5c.w, d0                             ; 2C47A  b038ed5c  vaga_p1_esquerda
    beq.w   loc_2C532                               ; 2C47E  670000b2
    move.w  #$30, d7                                ; 2C482  3e3c0030
    cmp.b   $ed5d.w, d0                             ; 2C486  b038ed5d  vaga_p1_direita
    beq.w   loc_2C532                               ; 2C48A  670000a6
    lea.l   $c200.w, a5                             ; 2C48E  4bf8c200  objeto_jogador2
    move.w  #$ffd0, d7                              ; 2C492  3e3cffd0
    cmp.b   $ed5e.w, d0                             ; 2C496  b038ed5e  vaga_p2_esquerda
    beq.w   loc_2C532                               ; 2C49A  67000096
    move.w  #$30, d7                                ; 2C49E  3e3c0030
    cmp.b   $ed5f.w, d0                             ; 2C4A2  b038ed5f  vaga_p2_direita
    beq.w   loc_2C532                               ; 2C4A6  6700008a
    moveq   #$0, d7                                 ; 2C4AA  7e00
    move.w  #$2, d0                                 ; 2C4AC  303c0002
    move.w  #$6, d3                                 ; 2C4B0  363c0006
    lea.l   $ed5c.w, a0                             ; 2C4B4  41f8ed5c  vaga_p1_esquerda
    lea.l   $c200.w, a3                             ; 2C4B8  47f8c200  objeto_jogador2
    lea.l   $c000.w, a5                             ; 2C4BC  4bf8c000  objetos
    cmpi.b  #$2, $1(a4)                             ; 2C4C0  0c2c00020001
    beq.b   loc_2C4DC                               ; 2C4C6  6714
    move.w  #$6, d0                                 ; 2C4C8  303c0006
    move.w  #$2, d3                                 ; 2C4CC  363c0002
    lea.l   $ed5e.w, a0                             ; 2C4D0  41f8ed5e  vaga_p2_esquerda
    lea.l   $c000.w, a3                             ; 2C4D4  47f8c000  objetos
    lea.l   $c200.w, a5                             ; 2C4D8  4bf8c200  objeto_jogador2
loc_2C4DC:
    tst.w   (a4, d0.w)                              ; 2C4DC  4a740000
    bmi.b   loc_2C4EA                               ; 2C4E0  6b08
    tst.b   (a0)+                                   ; 2C4E2  4a18
    beq.b   loc_2C532                               ; 2C4E4  674c
    tst.b   (a0)+                                   ; 2C4E6  4a18
    beq.b   loc_2C532                               ; 2C4E8  6748
loc_2C4EA:
    movea.l a3, a5                                  ; 2C4EA  2a4b
    move.w  $2c(a5), d1                             ; 2C4EC  322d002c
    sub.w   $2c(a6), d1                             ; 2C4F0  926e002c  x_base
    move.w  $30(a5), d2                             ; 2C4F4  342d0030
    sub.w   $30(a6), d2                             ; 2C4F8  946e0030  z_base
    move.l  (a4, d3.w), d0                          ; 2C4FC  20343000
    lea.l   $2ccf6(pc), a1                          ; 2C500  43fa07f4
    moveq   #$0, d3                                 ; 2C504  7600
    move.b  $3d(a6), d3                             ; 2C506  162e003d  temperamento
    add.w   d3, d3                                  ; 2C50A  d643
    add.b   $8(a6), d3                              ; 2C50C  d62e0008  numero_do_slot
    andi.w  #$e, d3                                 ; 2C510  0243000e
    move.w  (a1, d3.w), d3                          ; 2C514  36313000
    sub.l   d0, d3                                  ; 2C518  9680
    bcs.b   loc_2C586                               ; 2C51A  656a
    neg.w   d1                                      ; 2C51C  4441
    neg.w   d2                                      ; 2C51E  4442
    cmpi.w  #$200, d3                               ; 2C520  0c430200
    bcc.b   loc_2C586                               ; 2C524  6460
    clr.w   $44(a6)                                 ; 2C526  426e0044  alvo_vel_x
    clr.w   $4a(a6)                                 ; 2C52A  426e004a  alvo_vel_z
    bra.w   loc_2C626                               ; 2C52E  600000f6
loc_2C532:
    move.w  $2c(a5), d1                             ; 2C532  322d002c
    add.w   d7, d1                                  ; 2C536  d247
    sub.w   $2c(a6), d1                             ; 2C538  926e002c  x_base
    move.w  $30(a5), d2                             ; 2C53C  342d0030
    sub.w   $30(a6), d2                             ; 2C540  946e0030  z_base
    move.w  d2, d3                                  ; 2C544  3602
    bpl.b   loc_2C54A                               ; 2C546  6a02
    neg.w   d3                                      ; 2C548  4443
loc_2C54A:
    cmpi.w  #$3, d3                                 ; 2C54A  0c430003
    bcc.b   loc_2C586                               ; 2C54E  6436
    tst.w   d7                                      ; 2C550  4a47
    beq.b   loc_2C586                               ; 2C552  6732
    bpl.b   loc_2C55C                               ; 2C554  6a06
    move.w  d1, d3                                  ; 2C556  3601
    bmi.b   loc_2C586                               ; 2C558  6b2c
    bra.b   loc_2C562                               ; 2C55A  6006
loc_2C55C:
    move.w  d1, d3                                  ; 2C55C  3601
    bpl.b   loc_2C586                               ; 2C55E  6a26
    neg.w   d3                                      ; 2C560  4443
loc_2C562:
    cmpi.w  #$50, d3                                ; 2C562  0c430050
    bcs.b   loc_2C586                               ; 2C566  651e
    tst.b   $64(a6)                                 ; 2C568  4a2e0064  espera
    bne.b   loc_2C586                               ; 2C56C  6618
    move.w  $ed32.w, d4                             ; 2C56E  3838ed32  camera_x
    addi.w  #$a0, d4                                ; 2C572  064400a0
    sub.w   $2c(a6), d4                             ; 2C576  986e002c  x_base
    bpl.b   loc_2C57E                               ; 2C57A  6a02
    neg.w   d4                                      ; 2C57C  4444
loc_2C57E:
    cmpi.w  #$80, d4                                ; 2C57E  0c440080
    bcs.w   loc_2C702                               ; 2C582  6500017e
loc_2C586:
    moveq   #$0, d6                                 ; 2C586  7c00
    tst.w   d7                                      ; 2C588  4a47
    bmi.b   loc_2C592                               ; 2C58A  6b06
    bne.b   loc_2C59E                               ; 2C58C  6610
    tst.w   d1                                      ; 2C58E  4a41
    bpl.b   loc_2C59E                               ; 2C590  6a0c
loc_2C592:
    bsr.b   sub_2C5AE                               ; 2C592  611a
    tst.w   d0                                      ; 2C594  4a40
    bmi.w   loc_2C6EC                               ; 2C596  6b000154
    bra.w   loc_2C626                               ; 2C59A  6000008a
loc_2C59E:
    neg.w   d1                                      ; 2C59E  4441
    bsr.b   sub_2C5AE                               ; 2C5A0  610c
    tst.w   d0                                      ; 2C5A2  4a40
    bmi.w   loc_2C6EC                               ; 2C5A4  6b000146
    neg.w   $44(a6)                                 ; 2C5A8  446e0044  alvo_vel_x
    bra.b   loc_2C626                               ; 2C5AC  6078

; --------------------------------------------------------------------------------
sub_2C5AE:
    tst.w   d1                                      ; 2C5AE  4a41
    bpl.b   sub_2C5F4                               ; 2C5B0  6a42
    tst.b   $64(a6)                                 ; 2C5B2  4a2e0064  espera
    beq.b   loc_2C5C2                               ; 2C5B6  670a
    bsr.w   sub_2C5F4                               ; 2C5B8  6100003a
    neg.w   $44(a6)                                 ; 2C5BC  446e0044  alvo_vel_x
    rts                                             ; 2C5C0  4e75
loc_2C5C2:
    neg.w   d1                                      ; 2C5C2  4441
    cmpi.w  #$10, d1                                ; 2C5C4  0c410010
    bcc.b   loc_2C5D4                               ; 2C5C8  640a
    tst.w   d2                                      ; 2C5CA  4a42
    beq.b   sub_2C5F4                               ; 2C5CC  6726
    bset.b  #$1, d6                                 ; 2C5CE  08c60001
    bra.b   loc_2C5F8                               ; 2C5D2  6024
loc_2C5D4:
    bset.b  #$1, d6                                 ; 2C5D4  08c60001
    move.w  d2, d3                                  ; 2C5D8  3602
    bpl.b   loc_2C5DE                               ; 2C5DA  6a02
    neg.w   d3                                      ; 2C5DC  4443
loc_2C5DE:
    cmpi.w  #$10, d3                                ; 2C5DE  0c430010
    bcs.b   loc_2C5F0                               ; 2C5E2  650c
    tst.b   d7                                      ; 2C5E4  4a07
    beq.b   loc_2C608                               ; 2C5E6  6720
    cmpi.w  #$50, d1                                ; 2C5E8  0c410050
    bcc.b   loc_2C622                               ; 2C5EC  6434
    bra.b   loc_2C608                               ; 2C5EE  6018
loc_2C5F0:
    neg.w   d2                                      ; 2C5F0  4442
    bra.b   loc_2C5FC                               ; 2C5F2  6008

; --------------------------------------------------------------------------------
sub_2C5F4:
    bset.b  #$0, d6                                 ; 2C5F4  08c60000
loc_2C5F8:
    tst.w   d2                                      ; 2C5F8  4a42
    beq.b   loc_2C608                               ; 2C5FA  670c
loc_2C5FC:
    bpl.b   loc_2C604                               ; 2C5FC  6a06
    bset.b  #$2, d6                                 ; 2C5FE  08c60002
    bra.b   loc_2C608                               ; 2C602  6004
loc_2C604:
    bset.b  #$3, d6                                 ; 2C604  08c60003
loc_2C608:
    lea.l   $2cd12(pc), a0                          ; 2C608  41fa0708
    andi.w  #$f, d6                                 ; 2C60C  0246000f
    add.w   d6, d6                                  ; 2C610  dc46
    add.w   d6, d6                                  ; 2C612  dc46
    adda.w  d6, a0                                  ; 2C614  d0c6
    move.w  (a0)+, $44(a6)                          ; 2C616  3d580044  alvo_vel_x
    move.w  (a0)+, $4a(a6)                          ; 2C61A  3d58004a  alvo_vel_z
    moveq   #$0, d0                                 ; 2C61E  7000
    rts                                             ; 2C620  4e75
loc_2C622:
    moveq   #$ff, d0                                ; 2C622  70ff
    rts                                             ; 2C624  4e75
loc_2C626:
    move.b  $58(a6), d0                             ; 2C626  102e0058  colisao
    andi.w  #$c0, d0                                ; 2C62A  024000c0
    beq.b   loc_2C64A                               ; 2C62E  671a
    move.w  $40(a6), d1                             ; 2C630  322e0040  vel_x
    btst.b  #$6, d0                                 ; 2C634  08000006
    bne.b   loc_2C63C                               ; 2C638  6602
    neg.w   d1                                      ; 2C63A  4441
loc_2C63C:
    tst.w   d1                                      ; 2C63C  4a41
    bmi.b   loc_2C64A                               ; 2C63E  6b0a
    cmpi.w  #$41, $66(a6)                           ; 2C640  0c6e00410066  altura_do_degrau
    bcs.w   loc_2C810                               ; 2C646  650001c8
loc_2C64A:
    moveq   #$0, d1                                 ; 2C64A  7200
    move.w  $2c(a5), d0                             ; 2C64C  302d002c
    sub.w   $2c(a6), d0                             ; 2C650  906e002c  x_base
    beq.b   loc_2C678                               ; 2C654  6722
    tst.w   d0                                      ; 2C656  4a40
    bpl.b   loc_2C66A                               ; 2C658  6a10
    bset.b  #$7, $c(a6)                             ; 2C65A  08ee0007000c  direcao(b7)/costas(b4)
    tst.w   $44(a6)                                 ; 2C660  4a6e0044  alvo_vel_x
    bmi.b   loc_2C678                               ; 2C664  6b12
    moveq   #$1, d1                                 ; 2C666  7201
    bra.b   loc_2C678                               ; 2C668  600e
loc_2C66A:
    bclr.b  #$7, $c(a6)                             ; 2C66A  08ae0007000c  direcao(b7)/costas(b4)
    tst.w   $44(a6)                                 ; 2C670  4a6e0044  alvo_vel_x
    bpl.b   loc_2C678                               ; 2C674  6a02
    moveq   #$1, d1                                 ; 2C676  7201
loc_2C678:
    bset.b  #$4, $c(a6)                             ; 2C678  08ee0004000c  direcao(b7)/costas(b4)
    move.w  $30(a5), d0                             ; 2C67E  302d0030
    addq.w  #$4, d0                                 ; 2C682  5840
    sub.w   $30(a6), d0                             ; 2C684  906e0030  z_base
    bpl.b   loc_2C690                               ; 2C688  6a06
    bclr.b  #$4, $c(a6)                             ; 2C68A  08ae0004000c  direcao(b7)/costas(b4)
loc_2C690:
    btst.b  #$4, $c(a6)                             ; 2C690  082e0004000c  direcao(b7)/costas(b4)
    beq.b   loc_2C6AC                               ; 2C696  6714
    lea.l   $2ce30(pc), a0                          ; 2C698  41fa0796  script_2CE30
    tst.w   $4a(a6)                                 ; 2C69C  4a6e004a  alvo_vel_z
    bmi.b   loc_2C6A6                               ; 2C6A0  6b04
    tst.w   d1                                      ; 2C6A2  4a41
    beq.b   loc_2C6BE                               ; 2C6A4  6718
loc_2C6A6:
    lea.l   $2ce7a(pc), a0                          ; 2C6A6  41fa07d2  script_2CE7A
    bra.b   loc_2C6BE                               ; 2C6AA  6012
loc_2C6AC:
    lea.l   $2cf00(pc), a0                          ; 2C6AC  41fa0852  script_2CF00
    tst.w   $4a(a6)                                 ; 2C6B0  4a6e004a  alvo_vel_z
    bpl.b   loc_2C6BA                               ; 2C6B4  6a04
    tst.w   d1                                      ; 2C6B6  4a41
    beq.b   loc_2C6BE                               ; 2C6B8  6704
loc_2C6BA:
    lea.l   $2cf4a(pc), a0                          ; 2C6BA  41fa088e  script_2CF4A
loc_2C6BE:
    cmp.b   $25(a6), d1                             ; 2C6BE  b22e0025
    beq.b   loc_2C6CC                               ; 2C6C2  6708
    neg.b   $23(a6)                                 ; 2C6C4  442e0023  passo_do_script
    addq.b  #$3, $23(a6)                            ; 2C6C8  562e0023  passo_do_script
loc_2C6CC:
    move.b  d1, $25(a6)                             ; 2C6CC  1d410025
    move.l  a0, $28(a6)                             ; 2C6D0  2d480028  script
    tst.w   $44(a6)                                 ; 2C6D4  4a6e0044  alvo_vel_x
    bne.w   loc_2CC96                               ; 2C6D8  660005bc
    tst.w   $4a(a6)                                 ; 2C6DC  4a6e004a  alvo_vel_z
    bne.w   loc_2CC96                               ; 2C6E0  660005b4
    addq.b  #$1, $24(a6)                            ; 2C6E4  522e0024  duracao_do_passo
    bra.w   loc_2CC96                               ; 2C6E8  600005ac
loc_2C6EC:
    clr.b   $3c(a6)                                 ; 2C6EC  422e003c
    move.w  #$20, d0                                ; 2C6F0  303c0020
    neg.w   d7                                      ; 2C6F4  4447
    move.w  #$300, $44(a6)                          ; 2C6F6  3d7c03000044  alvo_vel_x
    lea.l   $2cfd0(pc), a0                          ; 2C6FC  41fa08d2  script_2CFD0
    bra.b   loc_2C716                               ; 2C700  6014
loc_2C702:
    move.b  #$1, $3c(a6)                            ; 2C702  1d7c0001003c
    move.w  #$ffa0, d0                              ; 2C708  303cffa0
    move.w  #$400, $44(a6)                          ; 2C70C  3d7c04000044  alvo_vel_x
    lea.l   $2d01a(pc), a0                          ; 2C712  41fa0906  script_2D01A
loc_2C716:
    move.l  a0, $28(a6)                             ; 2C716  2d480028  script
    bclr.b  #$7, $c(a6)                             ; 2C71A  08ae0007000c  direcao(b7)/costas(b4)
    move.w  #$80, $42(a6)                           ; 2C720  3d7c00800042  acel_x
    tst.w   d7                                      ; 2C726  4a47
    bmi.b   loc_2C736                               ; 2C728  6b0c
    bset.b  #$7, $c(a6)                             ; 2C72A  08ee0007000c  direcao(b7)/costas(b4)
    neg.w   $44(a6)                                 ; 2C730  446e0044  alvo_vel_x
    neg.w   d0                                      ; 2C734  4440
loc_2C736:
    add.w   $2c(a5), d0                             ; 2C736  d06d002c
    move.w  d0, $3a(a6)                             ; 2C73A  3d40003a
    move.b  #$2, $22(a6)                            ; 2C73E  1d7c00020022  estado
    moveq   #$0, d0                                 ; 2C744  7000
    move.w  d0, $46(a6)                             ; 2C746  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 2C74A  3d40004a  alvo_vel_z
    move.b  d0, $23(a6)                             ; 2C74E  1d400023  passo_do_script
    move.b  #$1, $24(a6)                            ; 2C752  1d7c00010024  duracao_do_passo

; --------------------------------------------------------------------------------
cauda_b_estado_02:
    move.w  $3a(a6), d0                             ; 2C758  302e003a
    sub.w   $2c(a6), d0                             ; 2C75C  906e002c  x_base
    tst.w   $44(a6)                                 ; 2C760  4a6e0044  alvo_vel_x
    bmi.b   loc_2C76C                               ; 2C764  6b06
    tst.w   d0                                      ; 2C766  4a40
    bpl.b   loc_2C770                               ; 2C768  6a06
    bra.b   loc_2C790                               ; 2C76A  6024
loc_2C76C:
    tst.w   d0                                      ; 2C76C  4a40
    bpl.b   loc_2C790                               ; 2C76E  6a20
loc_2C770:
    move.b  $58(a6), d0                             ; 2C770  102e0058  colisao
    andi.w  #$c0, d0                                ; 2C774  024000c0
    beq.w   loc_2CC96                               ; 2C778  6700051c
    cmpi.w  #$41, $66(a6)                           ; 2C77C  0c6e00410066  altura_do_degrau
    bcs.w   loc_2C810                               ; 2C782  6500008c
    move.b  #$1e, $64(a6)                           ; 2C786  1d7c001e0064  espera
    bra.w   loc_2C438                               ; 2C78C  6000fcaa
loc_2C790:
    tst.b   $3c(a6)                                 ; 2C790  4a2e003c
    bne.b   loc_2C79A                               ; 2C794  6604
    bra.w   loc_2C438                               ; 2C796  6000fca0
loc_2C79A:
    move.b  #$3, $22(a6)                            ; 2C79A  1d7c00030022  estado
    move.w  #$fd00, $4c(a6)                         ; 2C7A0  3d7cfd00004c  vel_y
    clr.b   $23(a6)                                 ; 2C7A6  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 2C7AA  1d7c00010024  duracao_do_passo
    lea.l   $2d17a(pc), a0                          ; 2C7B0  41fa09c8  script_2D17A
    move.l  a0, $28(a6)                             ; 2C7B4  2d480028  script
    bclr.b  #$4, $58(a6)                            ; 2C7B8  08ae00040058  colisao
    clr.b   $25(a6)                                 ; 2C7BE  422e0025

; --------------------------------------------------------------------------------
cauda_b_estado_03:
    btst.b  #$4, $58(a6)                            ; 2C7C2  082e00040058  colisao
    bne.b   loc_2C7F2                               ; 2C7C8  6628
    tst.b   $25(a6)                                 ; 2C7CA  4a2e0025
    bne.b   loc_2C7EA                               ; 2C7CE  661a
    move.b  $58(a6), d0                             ; 2C7D0  102e0058  colisao
    andi.w  #$c0, d0                                ; 2C7D4  024000c0
    bne.b   loc_2C7EA                               ; 2C7D8  6610
    moveq   #$1, d5                                 ; 2C7DA  7a01
    move.l  a5, -(a7)                               ; 2C7DC  2f0d
    moveq   #$0, d0                                 ; 2C7DE  7000
    movea.l (a7)+, a5                               ; 2C7E0  2a5f
    tst.b   d0                                      ; 2C7E2  4a00
    beq.w   loc_2CC96                               ; 2C7E4  670004b0
    bra.b   loc_2C7F2                               ; 2C7E8  6008
loc_2C7EA:
    clr.w   $40(a6)                                 ; 2C7EA  426e0040  vel_x
    clr.w   $44(a6)                                 ; 2C7EE  426e0044  alvo_vel_x
loc_2C7F2:
    move.b  #$80, d6                                ; 2C7F2  1c3c0080
    moveq   #$0, d7                                 ; 2C7F6  7e00
    tst.w   $44(a6)                                 ; 2C7F8  4a6e0044  alvo_vel_x
    bmi.w   loc_2C438                               ; 2C7FC  6b00fc3a
    move.b  #$40, d6                                ; 2C800  1c3c0040
    bra.w   loc_2C438                               ; 2C804  6000fc32

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_2C808:
    move.b  #$5, $22(a6)                            ; 2C808  1d7c00050022  estado
    bra.b   loc_2C816                               ; 2C80E  6006
loc_2C810:
    move.b  #$4, $22(a6)                            ; 2C810  1d7c00040022  estado
loc_2C816:
    lea.l   $2d1a4(pc), a0                          ; 2C816  41fa098c  script_2D1A4
    move.l  a0, $28(a6)                             ; 2C81A  2d480028  script
    move.b  #$7, $24(a6)                            ; 2C81E  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 2C824  7000
    move.b  d0, $23(a6)                             ; 2C826  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 2C82A  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 2C82E  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 2C832  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 2C836  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 2C83A  3d40004a  alvo_vel_z
    move.w  #$10, $42(a6)                           ; 2C83E  3d7c00100042  acel_x
    bclr.b  #$4, $58(a6)                            ; 2C844  08ae00040058  colisao

; --------------------------------------------------------------------------------
cauda_b_estado_04:
    cmpi.b  #$1, $23(a6)                            ; 2C84A  0c2e00010023  passo_do_script
    bcs.w   loc_2CC96                               ; 2C850  65000444
    bne.b   loc_2C87A                               ; 2C854  6624
    cmpi.b  #$1, $24(a6)                            ; 2C856  0c2e00010024  duracao_do_passo
    bne.w   loc_2CC96                               ; 2C85C  66000438
    move.w  #$fa00, d0                              ; 2C860  303cfa00
    cmpi.b  #$4, $22(a6)                            ; 2C864  0c2e00040022  estado
    beq.b   loc_2C870                               ; 2C86A  6704
    move.w  #$f800, d0                              ; 2C86C  303cf800
loc_2C870:
    move.w  d0, $4c(a6)                             ; 2C870  3d40004c  vel_y
    bclr.b  #$4, $58(a6)                            ; 2C874  08ae00040058  colisao
loc_2C87A:
    btst.b  #$4, $58(a6)                            ; 2C87A  082e00040058  colisao
    bne.b   loc_2C8B0                               ; 2C880  662e
    move.b  #$ff, $24(a6)                           ; 2C882  1d7c00ff0024  duracao_do_passo
    move.b  #$2, $23(a6)                            ; 2C888  1d7c00020023  passo_do_script
    tst.b   $4c(a6)                                 ; 2C88E  4a2e004c  vel_y
    bmi.b   loc_2C89A                               ; 2C892  6b06
    move.b  #$3, $23(a6)                            ; 2C894  1d7c00030023  passo_do_script
loc_2C89A:
    move.w  #$ff00, d1                              ; 2C89A  323cff00
    btst.b  #$7, $c(a6)                             ; 2C89E  082e0007000c  direcao(b7)/costas(b4)
    bne.b   loc_2C8A8                               ; 2C8A4  6602
    neg.w   d1                                      ; 2C8A6  4441
loc_2C8A8:
    move.w  d1, $44(a6)                             ; 2C8A8  3d410044  alvo_vel_x
    bra.w   loc_2CC96                               ; 2C8AC  600003e8
loc_2C8B0:
    cmpi.b  #$4, $23(a6)                            ; 2C8B0  0c2e00040023  passo_do_script
    beq.b   loc_2C8E0                               ; 2C8B6  6728
    move.b  #$4, $22(a6)                            ; 2C8B8  1d7c00040022  estado
    lea.l   $2d1a4(pc), a0                          ; 2C8BE  41fa08e4  script_2D1A4
    move.l  a0, $28(a6)                             ; 2C8C2  2d480028  script
    move.b  #$4, $23(a6)                            ; 2C8C6  1d7c00040023  passo_do_script
    move.b  #$7, $24(a6)                            ; 2C8CC  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 2C8D2  7000
    move.w  d0, $40(a6)                             ; 2C8D4  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 2C8D8  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 2C8DC  3d400044  alvo_vel_x
loc_2C8E0:
    cmpi.b  #$1, $24(a6)                            ; 2C8E0  0c2e00010024  duracao_do_passo
    beq.w   loc_2C3D0                               ; 2C8E6  6700fae8
    bra.w   loc_2CC96                               ; 2C8EA  600003aa
loc_2C8EE:
    move.b  #$18, $22(a6)                           ; 2C8EE  1d7c00180022  estado
    lea.l   $2d1fe(pc), a0                          ; 2C8F4  41fa0908  script_2D1FE
    move.l  a0, $28(a6)                             ; 2C8F8  2d480028  script
    move.b  #$7, $24(a6)                            ; 2C8FC  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 2C902  7000
    move.b  d0, $23(a6)                             ; 2C904  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 2C908  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 2C90C  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 2C910  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 2C914  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 2C918  3d40004a  alvo_vel_z
    move.w  #$10, $42(a6)                           ; 2C91C  3d7c00100042  acel_x
    bclr.b  #$4, $58(a6)                            ; 2C922  08ae00040058  colisao

; --------------------------------------------------------------------------------
cauda_b_estado_24:
    cmpi.b  #$1, $23(a6)                            ; 2C928  0c2e00010023  passo_do_script
    bcs.w   loc_2CC96                               ; 2C92E  65000366
    bne.b   loc_2C94A                               ; 2C932  6616
    cmpi.b  #$1, $24(a6)                            ; 2C934  0c2e00010024  duracao_do_passo
    bne.w   loc_2CC96                               ; 2C93A  6600035a
    move.w  #$fa00, $4c(a6)                         ; 2C93E  3d7cfa00004c  vel_y
    bclr.b  #$4, $58(a6)                            ; 2C944  08ae00040058  colisao
loc_2C94A:
    btst.b  #$4, $58(a6)                            ; 2C94A  082e00040058  colisao
    bne.b   loc_2C980                               ; 2C950  662e
    move.b  #$ff, $24(a6)                           ; 2C952  1d7c00ff0024  duracao_do_passo
    move.b  #$2, $23(a6)                            ; 2C958  1d7c00020023  passo_do_script
    tst.b   $4c(a6)                                 ; 2C95E  4a2e004c  vel_y
    bmi.b   loc_2C96A                               ; 2C962  6b06
    move.b  #$3, $23(a6)                            ; 2C964  1d7c00030023  passo_do_script
loc_2C96A:
    move.w  #$ff00, d1                              ; 2C96A  323cff00
    btst.b  #$7, $c(a6)                             ; 2C96E  082e0007000c  direcao(b7)/costas(b4)
    bne.b   loc_2C978                               ; 2C974  6602
    neg.w   d1                                      ; 2C976  4441
loc_2C978:
    move.w  d1, $44(a6)                             ; 2C978  3d410044  alvo_vel_x
    bra.w   loc_2CC96                               ; 2C97C  60000318
loc_2C980:
    cmpi.b  #$4, $23(a6)                            ; 2C980  0c2e00040023  passo_do_script
    beq.b   loc_2C9A2                               ; 2C986  671a
    move.b  #$4, $23(a6)                            ; 2C988  1d7c00040023  passo_do_script
    move.b  #$7, $24(a6)                            ; 2C98E  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 2C994  7000
    move.w  d0, $40(a6)                             ; 2C996  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 2C99A  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 2C99E  3d400044  alvo_vel_x
loc_2C9A2:
    cmpi.b  #$1, $24(a6)                            ; 2C9A2  0c2e00010024  duracao_do_passo
    beq.w   loc_2CBB2                               ; 2C9A8  67000208
    bra.w   loc_2CC96                               ; 2C9AC  600002e8

; --------------------------------------------------------------------------------
cauda_b_estado_25:
    move.w  $ec2a.w, d0                             ; 2C9B0  3038ec2a  contador_de_quadros
    andi.w  #$7, d0                                 ; 2C9B4  02400007
    cmp.b   $f(a6), d0                              ; 2C9B8  b02e000f  fase_de_decisao
    beq.b   loc_2C9C2                               ; 2C9BC  6704
    moveq   #$ff, d3                                ; 2C9BE  76ff
    rts                                             ; 2C9C0  4e75
loc_2C9C2:
    lea.l   $2cdd6(pc), a1                          ; 2C9C2  43fa0412  tabela_de_alcance_dos_golpes_cauda_b
    jmp     ia_escolhe_ataque                       ; 2C9C6  4ef90000a95a
loc_2C9CC:
    lea.l   $2cdf2(pc), a0                          ; 2C9CC  41fa0424  tabela_de_golpes_cauda_b
    add.w   d3, d3                                  ; 2C9D0  d643
    add.w   d3, d3                                  ; 2C9D2  d643
    movea.l (a0, d3.w), a0                          ; 2C9D4  20703000
    jmp     (a0)                                    ; 2C9D8  4ed0

; --------------------------------------------------------------------------------
cauda_b_estado_40:
    move.b  #$f, $22(a6)                            ; 2C9DA  1d7c000f0022  estado
    lea.l   $2d0a0(pc), a0                          ; 2C9E0  41fa06be  script_2D0A0
    move.l  a0, $28(a6)                             ; 2C9E4  2d480028  script
    move.b  #$1, $24(a6)                            ; 2C9E8  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 2C9EE  7000
    move.b  d0, $23(a6)                             ; 2C9F0  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 2C9F4  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 2C9F8  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 2C9FC  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 2CA00  3d400046  vel_z
    move.w  d0, $48(a6)                             ; 2CA04  3d400048  acel_z
    move.w  d0, $4a(a6)                             ; 2CA08  3d40004a  alvo_vel_z
    moveq   #$a2, d0                                ; 2CA0C  70a2
    jsr     toca_som                                ; 2CA0E  4eb900003616  Poe o comando D0 na fila $EC40.

; --------------------------------------------------------------------------------
cauda_b_estado_15:
    tst.b   $23(a6)                                 ; 2CA14  4a2e0023  passo_do_script
    bne.w   loc_2CC96                               ; 2CA18  6600027c
    cmpi.b  #$2, $24(a6)                            ; 2CA1C  0c2e00020024  duracao_do_passo
    bcs.w   loc_2CC96                               ; 2CA22  65000272
    beq.w   loc_2C3D0                               ; 2CA26  6700f9a8
    bsr.w   cauda_b_estado_25                       ; 2CA2A  6100ff84
    tst.w   d3                                      ; 2CA2E  4a43
    bpl.w   loc_2C9CC                               ; 2CA30  6a00ff9a
    bra.w   loc_2CC96                               ; 2CA34  60000260

; --------------------------------------------------------------------------------
sub_2CA38:
    move.b  #$b, $22(a6)                            ; 2CA38  1d7c000b0022  estado
    lea.l   $2d2b0(pc), a0                          ; 2CA3E  41fa0870  script_2D2B0
    clr.b   $79(a6)                                 ; 2CA42  422e0079  golpe_recebido
    move.l  a0, $28(a6)                             ; 2CA46  2d480028  script
    clr.b   $23(a6)                                 ; 2CA4A  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 2CA4E  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 2CA54  7000
    move.b  d0, $7b(a6)                             ; 2CA56  1d40007b  vulnerabilidade
    move.w  d0, $40(a6)                             ; 2CA5A  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 2CA5E  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 2CA62  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 2CA66  3d40004a  alvo_vel_z
    bra.b   sub_2CA82                               ; 2CA6A  6016

; --------------------------------------------------------------------------------
cauda_b_estado_11:
    tst.b   $23(a6)                                 ; 2CA6C  4a2e0023  passo_do_script
    bne.w   loc_2CC96                               ; 2CA70  66000224
    cmpi.b  #$2, $24(a6)                            ; 2CA74  0c2e00020024  duracao_do_passo
    bne.w   loc_2CC96                               ; 2CA7A  6600021a
    bra.w   loc_2C3D0                               ; 2CA7E  6000f950

; --------------------------------------------------------------------------------
sub_2CA82:
    lea.l   $e500.w, a0                             ; 2CA82  41f8e500  montarias_livres
    moveq   #$f, d0                                 ; 2CA86  700f
    move.b  $8(a6), d1                              ; 2CA88  122e0008  numero_do_slot
loc_2CA8C:
    cmp.b   (a0), d1                                ; 2CA8C  b210
    beq.b   loc_2CA9A                               ; 2CA8E  670a
    addq.l  #$2, a0                                 ; 2CA90  5488
    dbra    d0, loc_2CA8C                           ; 2CA92  51c8fff8
    bra.w   cauda_b_estado_13                       ; 2CA96  60000136
loc_2CA9A:
    clr.w   (a0)                                    ; 2CA9A  4250
    rts                                             ; 2CA9C  4e75

; --------------------------------------------------------------------------------
sub_2CA9E:
    moveq   #$95, d0                                ; 2CA9E  7095
    move.b  #$6, $22(a6)                            ; 2CAA0  1d7c00060022  estado
    lea.l   $2d246(pc), a0                          ; 2CAA6  41fa079e  script_2D246
    move.b  #$ff, $7b(a6)                           ; 2CAAA  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 2CAB0  422e0079  golpe_recebido
    move.l  a0, $28(a6)                             ; 2CAB4  2d480028  script
    jsr     toca_som                                ; 2CAB8  4eb900003616  Poe o comando D0 na fila $EC40.
    clr.b   $23(a6)                                 ; 2CABE  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 2CAC2  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 2CAC8  7000
    move.w  d0, $40(a6)                             ; 2CACA  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 2CACE  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 2CAD2  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 2CAD6  3d40004a  alvo_vel_z
    rts                                             ; 2CADA  4e75

; --------------------------------------------------------------------------------
cauda_b_estado_26:
    bsr.b   sub_2CA9E                               ; 2CADC  61c0
    move.l  a6, -(a7)                               ; 2CADE  2f0e
    jsr     sub_0C18E                               ; 2CAE0  4eb90000c18e
    bcc.b   loc_2CB2E                               ; 2CAE6  6446
    movea.l (a7), a5                                ; 2CAE8  2a57
    move.w  $10(a5), $2c(a6)                        ; 2CAEA  3d6d0010002c  x_base
    move.w  $14(a5), $30(a6)                        ; 2CAF0  3d6d00140030  z_base
    move.w  $18(a5), $34(a6)                        ; 2CAF6  3d6d00180034  y_base
    move.b  $c(a5), $c(a6)                          ; 2CAFC  1d6d000c000c  direcao(b7)/costas(b4)
    move.b  $f0(a5), $70(a6)                        ; 2CB02  1d6d00f00070  energia
    move.b  $7a(a5), $7a(a6)                        ; 2CB08  1d6d007a007a
    move.b  $5b(a5), $5b(a6)                        ; 2CB0E  1d6d005b005b
    move.b  $bf(a5), d0                             ; 2CB14  102d00bf
    move.b  d0, $3f(a6)                             ; 2CB18  1d40003f  variante
    andi.w  #$f, d0                                 ; 2CB1C  0240000f
    add.w   d0, d0                                  ; 2CB20  d040
    add.w   d0, d0                                  ; 2CB22  d040
    lea.l   $2cd06(pc), a0                          ; 2CB24  41fa01e0  tabela_2CD06
    movea.l (a0, d0.w), a0                          ; 2CB28  20700000
    jsr     (a0)                                    ; 2CB2C  4e90
loc_2CB2E:
    movea.l (a7)+, a6                               ; 2CB2E  2c5f
    rts                                             ; 2CB30  4e75

; --------------------------------------------------------------------------------
cauda_b_estado_06:
    tst.b   $23(a6)                                 ; 2CB32  4a2e0023  passo_do_script
    bne.w   loc_2CC96                               ; 2CB36  6600015e
    cmpi.b  #$2, $24(a6)                            ; 2CB3A  0c2e00020024  duracao_do_passo
    bne.w   loc_2CC96                               ; 2CB40  66000154

; --------------------------------------------------------------------------------
cauda_b_estado_32:
    cmpi.w  #$654, $26(a6)                          ; 2CB44  0c6e06540026  temporizador
    bcs.b   loc_2CB52                               ; 2CB4A  6506
    move.w  #$654, $26(a6)                          ; 2CB4C  3d7c06540026  temporizador
loc_2CB52:
    bset.b  #$2, $80(a6)                            ; 2CB52  08ee00020080  objeto_acoplado
    move.b  #$c, $22(a6)                            ; 2CB58  1d7c000c0022  estado
    lea.l   $2d2ea(pc), a0                          ; 2CB5E  41fa078a  script_2D2EA
    move.l  a0, $28(a6)                             ; 2CB62  2d480028  script
    clr.b   $23(a6)                                 ; 2CB66  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 2CB6A  1d7c00010024  duracao_do_passo
    subq.w  #$1, $ed5a.w                            ; 2CB70  5378ed5a  inimigos_vivos
    lea.l   $e500.w, a0                             ; 2CB74  41f8e500  montarias_livres
    moveq   #$f, d0                                 ; 2CB78  700f
loc_2CB7A:
    tst.b   (a0)                                    ; 2CB7A  4a10
    beq.b   loc_2CB88                               ; 2CB7C  670a
    addq.l  #$2, a0                                 ; 2CB7E  5488
    dbra    d0, loc_2CB7A                           ; 2CB80  51c8fff8
    bra.w   cauda_b_estado_12                       ; 2CB84  60000008
loc_2CB88:
    move.b  $8(a6), (a0)+                           ; 2CB88  10ee0008  numero_do_slot
    clr.b   (a0)                                    ; 2CB8C  4210

; --------------------------------------------------------------------------------
cauda_b_estado_12:
    cmpi.b  #$3, $65(a6)                            ; 2CB8E  0c2e00030065
    bcc.b   loc_2CBAE                               ; 2CB94  6418
    cmpi.w  #$708, $26(a6)                          ; 2CB96  0c6e07080026  temporizador
    bcc.b   loc_2CBAE                               ; 2CB9C  6410
    moveq   #$1, d7                                 ; 2CB9E  7e01
    jsr     sub_0C9BC                               ; 2CBA0  4eb90000c9bc
    bcs.w   sub_2CA82                               ; 2CBA6  6500feda
    bra.w   loc_2CC96                               ; 2CBAA  600000ea
loc_2CBAE:
    bsr.w   sub_2CA82                               ; 2CBAE  6100fed2
loc_2CBB2:
    move.b  #$d, $22(a6)                            ; 2CBB2  1d7c000d0022  estado
    clr.b   $23(a6)                                 ; 2CBB8  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 2CBBC  1d7c00010024  duracao_do_passo
    move.w  #$80, $42(a6)                           ; 2CBC2  3d7c00800042  acel_x
    move.w  #$80, $48(a6)                           ; 2CBC8  3d7c00800048  acel_z

; --------------------------------------------------------------------------------
cauda_b_estado_13:
    jsr     sub_0C0DA                               ; 2CBCE  4eb90000c0da
    moveq   #$8, d0                                 ; 2CBD4  7008
    sub.w   $14(a6), d6                             ; 2CBD6  9c6e0014  z
    bcc.b   loc_2CBE0                               ; 2CBDA  6404
    neg.w   d6                                      ; 2CBDC  4446
    moveq   #$4, d0                                 ; 2CBDE  7004
loc_2CBE0:
    cmpi.w  #$8, d6                                 ; 2CBE0  0c460008
    bcc.b   loc_2CBE8                               ; 2CBE4  6402
    moveq   #$0, d0                                 ; 2CBE6  7000
loc_2CBE8:
    bset.b  #$1, d0                                 ; 2CBE8  08c00001
    move.w  $ed32.w, d6                             ; 2CBEC  3c38ed32  camera_x
    cmpi.w  #$1200, d6                              ; 2CBF0  0c461200
    bcs.b   loc_2CC06                               ; 2CBF4  6510
    cmpi.w  #$12c0, d6                              ; 2CBF6  0c4612c0
    bcc.b   loc_2CC0E                               ; 2CBFA  6412
    addi.w  #$a0, d6                                ; 2CBFC  064600a0
    sub.w   $10(a6), d6                             ; 2CC00  9c6e0010  x
    bcc.b   loc_2CC0E                               ; 2CC04  6408
loc_2CC06:
    bset.b  #$0, d0                                 ; 2CC06  08c00000
    bclr.b  #$1, d0                                 ; 2CC0A  08800001
loc_2CC0E:
    move.w  d0, d6                                  ; 2CC0E  3c00
    lea.l   $2cd12(pc), a0                          ; 2CC10  41fa0100
    andi.w  #$f, d6                                 ; 2CC14  0246000f
    add.w   d6, d6                                  ; 2CC18  dc46
    add.w   d6, d6                                  ; 2CC1A  dc46
    adda.w  d6, a0                                  ; 2CC1C  d0c6
    move.w  (a0)+, d1                               ; 2CC1E  3218
    add.w   d1, d1                                  ; 2CC20  d241
    add.w   d1, d1                                  ; 2CC22  d241
    move.w  d1, $44(a6)                             ; 2CC24  3d410044  alvo_vel_x
    move.w  (a0)+, d1                               ; 2CC28  3218
    add.w   d1, d1                                  ; 2CC2A  d241
    add.w   d1, d1                                  ; 2CC2C  d241
    move.w  d1, $4a(a6)                             ; 2CC2E  3d41004a  alvo_vel_z
    lea.l   $2cf94(pc), a0                          ; 2CC32  41fa0360  script_2CF94
    btst.b  #$2, d0                                 ; 2CC36  08000002
    bne.b   loc_2CC4A                               ; 2CC3A  660e
    lea.l   $2cec4(pc), a0                          ; 2CC3C  41fa0286  script_2CEC4
    btst.b  #$3, d0                                 ; 2CC40  08000003
    bne.b   loc_2CC4A                               ; 2CC44  6604
    lea.l   $2d064(pc), a0                          ; 2CC46  41fa041c  script_2D064
loc_2CC4A:
    move.l  a0, $28(a6)                             ; 2CC4A  2d480028  script
    bset.b  #$7, $c(a6)                             ; 2CC4E  08ee0007000c  direcao(b7)/costas(b4)
    btst.b  #$1, d0                                 ; 2CC54  08000001
    bne.b   loc_2CC60                               ; 2CC58  6606
    bclr.b  #$7, $c(a6)                             ; 2CC5A  08ae0007000c  direcao(b7)/costas(b4)
loc_2CC60:
    move.b  $58(a6), d0                             ; 2CC60  102e0058  colisao
    andi.b  #$c0, d0                                ; 2CC64  020000c0
    beq.w   loc_2CC96                               ; 2CC68  6700002c
    cmpi.w  #$41, $66(a6)                           ; 2CC6C  0c6e00410066  altura_do_degrau
    bcs.w   loc_2C8EE                               ; 2CC72  6500fc7a
    bra.w   loc_2CC96                               ; 2CC76  6000001e

; --------------------------------------------------------------------------------
sub_2CC7A:
    move.b  #$e, $22(a6)                            ; 2CC7A  1d7c000e0022  estado
    rts                                             ; 2CC80  4e75

; --------------------------------------------------------------------------------
cauda_b_estado_14:
    clr.b   $7b(a6)                                 ; 2CC82  422e007b  vulnerabilidade
    clr.w   $0(a6)                                  ; 2CC86  426e0000  flags
    jsr     libera_paleta                           ; 2CC8A  4eb90000400e  Libera a linha de paleta do objeto.
    jmp     oculta_sprite                           ; 2CC90  4ef900004400
loc_2CC96:
    jsr     acelera_x                               ; 2CC96  4eb9000045c4  Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z                               ; 2CC9C  4eb9000045d8  Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade                               ; 2CCA2  4eb900004626  Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao                         ; 2CCA8  4eb90000458e  Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     colisao_cenario                         ; 2CCAE  4eb90000c42c  Compara com o mapa de alturas.
    jsr     ia_distancias                           ; 2CCB4  4eb90000ca6e  Distancia ao quadrado ate cada jogador e escolha do alvo.
    jsr     script_com_caixa_salvando               ; 2CCBA  4eb90000bd54  Salva a posicao base e cai em $BD66.
    jsr     sub_0ADB2                               ; 2CCC0  4eb90000adb2
    tst.b   d0                                      ; 2CCC6  4a00
    beq.b   loc_2CCD8                               ; 2CCC8  670e
    cmpi.b  #$3, $22(a6)                            ; 2CCCA  0c2e00030022  estado
    bne.b   loc_2CCD8                               ; 2CCD0  6606
    move.b  #$1, $25(a6)                            ; 2CCD2  1d7c00010025
loc_2CCD8:
    jmp     desenha_base_centro                     ; 2CCD8  4ef9000041fa
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 2CCDE
    dc.w    $4E71,$4E71,$4E71,$4E71,$2900,$1900,$2100,$1100; 2CCEE
    dc.w    $0D00,$1D00,$1500,$2500                     ; 2CCFE

tabela_2CD06:            ; 2CD06
    dc.l    sub_2181C                                   ; [00] $2181C
    dc.l    sub_21838                                   ; [01] $21838
    dc.l    sub_229B2                                   ; [02] $229B2
    dc.w    $0000,$0000,$0180,$0000,$FE80,$0000,$0000,$0000; 2CD12
    dc.w    $0000,$FE80,$0110,$FEF0,$FEF0,$FEF0,$0000,$0000; 2CD22
    dc.w    $0000,$0180,$0110,$0110,$FEF0,$0110,$0000,$0000; 2CD32
    dc.w    $0000,$0000,$0000,$0000,$0000,$0000,$0000,$0000; 2CD42

tabela_de_estados_cauda_b:            ; 2CD52
    dc.l    cauda_b_estado_00                           ; [00] $2C3FA
    dc.l    cauda_b_estado_01                           ; [01] $2C452
    dc.l    cauda_b_estado_02                           ; [02] $2C758
    dc.l    cauda_b_estado_03                           ; [03] $2C7C2
    dc.l    cauda_b_estado_04                           ; [04] $2C84A
    dc.l    cauda_b_estado_04                           ; [05] $2C84A
    dc.l    cauda_b_estado_06                           ; [06] $2CB32
    dc.l    cauda_b_estado_06                           ; [07] $2CB32
    dc.l    cauda_b_estado_06                           ; [08] $2CB32
    dc.l    cauda_b_estado_06                           ; [09] $2CB32
    dc.l    cauda_b_estado_06                           ; [10] $2CB32
    dc.l    cauda_b_estado_11                           ; [11] $2CA6C
    dc.l    cauda_b_estado_12                           ; [12] $2CB8E
    dc.l    cauda_b_estado_13                           ; [13] $2CBCE
    dc.l    cauda_b_estado_14                           ; [14] $2CC82
    dc.l    cauda_b_estado_15                           ; [15] $2CA14
    dc.l    cauda_b_estado_15                           ; [16] $2CA14
    dc.l    cauda_b_estado_15                           ; [17] $2CA14
    dc.l    cauda_b_estado_15                           ; [18] $2CA14
    dc.l    cauda_b_estado_15                           ; [19] $2CA14
    dc.l    cauda_b_estado_15                           ; [20] $2CA14
    dc.l    cauda_b_estado_15                           ; [21] $2CA14
    dc.l    cauda_b_estado_15                           ; [22] $2CA14
    dc.l    cauda_b_estado_15                           ; [23] $2CA14
    dc.l    cauda_b_estado_24                           ; [24] $2C928
    dc.l    cauda_b_estado_25                           ; [25] $2C9B0
tabela_de_reacoes_cauda_b:            ; 2CDBA
    dc.l    cauda_b_estado_26                           ; [00] $2CADC
    dc.l    cauda_b_estado_26                           ; [01] $2CADC
    dc.l    cauda_b_estado_26                           ; [02] $2CADC
    dc.l    cauda_b_estado_26                           ; [03] $2CADC
    dc.l    cauda_b_estado_26                           ; [04] $2CADC
    dc.l    cauda_b_estado_26                           ; [05] $2CADC
    dc.l    cauda_b_estado_32                           ; [06] $2CB44
tabela_de_alcance_dos_golpes_cauda_b:            ; 2CDD6
    dc.l    cauda_b_estado_33                           ; [00] $2D0A0
    dc.l    cauda_b_estado_33                           ; [01] $2D0A0
    dc.l    cauda_b_estado_33                           ; [02] $2D0A0
    dc.l    cauda_b_estado_33                           ; [03] $2D0A0
    dc.l    cauda_b_estado_33                           ; [04] $2D0A0
    dc.l    cauda_b_estado_33                           ; [05] $2D0A0
    dc.l    cauda_b_estado_33                           ; [06] $2D0A0
tabela_de_golpes_cauda_b:            ; 2CDF2
    dc.l    cauda_b_estado_40                           ; [00] $2C9DA
    dc.l    cauda_b_estado_40                           ; [01] $2C9DA
    dc.l    cauda_b_estado_40                           ; [02] $2C9DA
    dc.l    cauda_b_estado_40                           ; [03] $2C9DA
    dc.l    cauda_b_estado_40                           ; [04] $2C9DA
    dc.l    cauda_b_estado_40                           ; [05] $2C9DA
    dc.l    cauda_b_estado_40                           ; [06] $2C9DA
    dc.w    $0000,$00FF,$0000,$0000                     ; 2CE0E

script_2CE16:                    ; 2CE16  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur   1  flags 1  dx   -8  dy    0  quadro  191   caixa [-4, 20, -60, 0]
    dc.b    $01,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$BF
    dc.w    $82E9,$08F9,$0000,$00FF,$0000,$0000         ; 2CE24

script_2CE30:                    ; 2CE30  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   6  flags 1  dx  -10  dy    6  quadro  181   caixa [-2, 22, -66, -6]
    ; dur   6  flags 1  dx   -7  dy    5  quadro  182   caixa [-5, 19, -65, -5]
    ; dur   6  flags 1  dx   -6  dy    2  quadro  183   caixa [-6, 18, -62, -2]
    ; dur   6  flags 1  dx   -7  dy    0  quadro  184   caixa [-5, 19, -60, 0]
    dc.b    $06,$01,$FF,$F6,$00,$06,$FE,$16,$BE,$FA,$00,$B5
    dc.b    $06,$01,$FF,$F9,$00,$05,$FB,$13,$BF,$FB,$00,$B6
    dc.b    $06,$01,$FF,$FA,$00,$02,$FA,$12,$C2,$FE,$00,$B7
    dc.b    $06,$01,$FF,$F9,$00,$00,$FB,$13,$C4,$00,$00,$B8
    dc.w    $82E7,$08F4,$82E7,$06F5,$82E7,$06F7,$82E7,$07FA; 2CE62
    dc.w    $0000,$00FF,$0000,$0000                     ; 2CE72

script_2CE7A:                    ; 2CE7A  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   6  flags 1  dx   -7  dy    0  quadro  184   caixa [-5, 19, -60, 0]
    ; dur   6  flags 1  dx   -6  dy    2  quadro  183   caixa [-6, 18, -62, -2]
    ; dur   6  flags 1  dx   -7  dy    5  quadro  182   caixa [-5, 19, -65, -5]
    ; dur   6  flags 1  dx  -10  dy    6  quadro  181   caixa [-2, 22, -66, -6]
    dc.b    $06,$01,$FF,$F9,$00,$00,$FB,$13,$C4,$00,$00,$B8
    dc.b    $06,$01,$FF,$FA,$00,$02,$FA,$12,$C2,$FE,$00,$B7
    dc.b    $06,$01,$FF,$F9,$00,$05,$FB,$13,$BF,$FB,$00,$B6
    dc.b    $06,$01,$FF,$F6,$00,$06,$FE,$16,$BE,$FA,$00,$B5
    dc.w    $82E7,$07FA,$82E7,$06F7,$82E7,$06F5,$82E7,$08F4; 2CEAC
    dc.w    $0000,$00FF,$0000,$0000                     ; 2CEBC

script_2CEC4:                    ; 2CEC4  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   4  flags 1  dx  -10  dy    6  quadro  181   caixa [10, 10, 34, 34]
    ; dur   4  flags 1  dx   -7  dy    5  quadro  182   caixa [7, 7, 35, 35]
    ; dur   4  flags 1  dx   -6  dy    2  quadro  183   caixa [6, 6, 38, 38]
    ; dur   4  flags 1  dx   -7  dy    0  quadro  184   caixa [7, 7, 40, 40]
    dc.b    $04,$01,$FF,$F6,$00,$06,$0A,$0A,$22,$22,$00,$B5
    dc.b    $04,$01,$FF,$F9,$00,$05,$07,$07,$23,$23,$00,$B6
    dc.b    $04,$01,$FF,$FA,$00,$02,$06,$06,$26,$26,$00,$B7
    dc.b    $04,$01,$FF,$F9,$00,$00,$07,$07,$28,$28,$00,$B8
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2CEF6

script_2CF00:                    ; 2CF00  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   6  flags 1  dx   -5  dy    3  quadro  185   caixa [-7, 17, -63, -3]
    ; dur   6  flags 1  dx   -7  dy    4  quadro  186   caixa [-5, 19, -64, -4]
    ; dur   6  flags 1  dx   -3  dy    4  quadro  187   caixa [-9, 15, -64, -4]
    ; dur   6  flags 1  dx   -6  dy    4  quadro  188   caixa [-6, 18, -64, -4]
    dc.b    $06,$01,$FF,$FB,$00,$03,$F9,$11,$C1,$FD,$00,$B9
    dc.b    $06,$01,$FF,$F9,$00,$04,$FB,$13,$C0,$FC,$00,$BA
    dc.b    $06,$01,$FF,$FD,$00,$04,$F7,$0F,$C0,$FC,$00,$BB
    dc.b    $06,$01,$FF,$FA,$00,$04,$FA,$12,$C0,$FC,$00,$BC
    dc.w    $82E8,$02F4,$82E8,$04F4,$82E8,$01F3,$82E8,$03F4; 2CF32
    dc.w    $0000,$00FF,$0000,$0000                     ; 2CF42

script_2CF4A:                    ; 2CF4A  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   6  flags 1  dx   -6  dy    4  quadro  188   caixa [-6, 18, -64, -4]
    ; dur   6  flags 1  dx   -3  dy    4  quadro  187   caixa [-9, 15, -64, -4]
    ; dur   6  flags 1  dx   -7  dy    4  quadro  186   caixa [-5, 19, -64, -4]
    ; dur   6  flags 1  dx   -5  dy    3  quadro  185   caixa [-7, 17, -63, -3]
    dc.b    $06,$01,$FF,$FA,$00,$04,$FA,$12,$C0,$FC,$00,$BC
    dc.b    $06,$01,$FF,$FD,$00,$04,$F7,$0F,$C0,$FC,$00,$BB
    dc.b    $06,$01,$FF,$F9,$00,$04,$FB,$13,$C0,$FC,$00,$BA
    dc.b    $06,$01,$FF,$FB,$00,$03,$F9,$11,$C1,$FD,$00,$B9
    dc.w    $82E8,$04F4,$82E8,$03F3,$82E8,$05F4,$82E8,$01F4; 2CF7C
    dc.w    $0000,$00FF,$0000,$0000                     ; 2CF8C

script_2CF94:                    ; 2CF94  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   4  flags 1  dx   -5  dy    3  quadro  185   caixa [5, 5, 37, 37]
    ; dur   4  flags 1  dx   -7  dy    4  quadro  186   caixa [7, 7, 36, 36]
    ; dur   4  flags 1  dx   -3  dy    4  quadro  187   caixa [3, 3, 36, 36]
    ; dur   4  flags 1  dx   -6  dy    4  quadro  188   caixa [6, 6, 36, 36]
    dc.b    $04,$01,$FF,$FB,$00,$03,$05,$05,$25,$25,$00,$B9
    dc.b    $04,$01,$FF,$F9,$00,$04,$07,$07,$24,$24,$00,$BA
    dc.b    $04,$01,$FF,$FD,$00,$04,$03,$03,$24,$24,$00,$BB
    dc.b    $04,$01,$FF,$FA,$00,$04,$06,$06,$24,$24,$00,$BC
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2CFC6

script_2CFD0:                    ; 2CFD0  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   6  flags 1  dx   -8  dy    0  quadro  189   caixa [-4, 20, -60, 0]
    ; dur   6  flags 1  dx   -8  dy    0  quadro  194   caixa [-4, 20, -60, 0]
    ; dur   6  flags 1  dx   -8  dy    0  quadro  190   caixa [-4, 20, -60, 0]
    ; dur   6  flags 1  dx   -8  dy    0  quadro  195   caixa [-4, 20, -60, 0]
    dc.b    $06,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$BD
    dc.b    $06,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$C2
    dc.b    $06,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$BE
    dc.b    $06,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$C3
    dc.w    $82E9,$08F9,$82E9,$08F9,$82E9,$08F9,$82E9,$08F9; 2D002
    dc.w    $0000,$00FF,$0000,$0000                     ; 2D012

script_2D01A:                    ; 2D01A  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   4  flags 1  dx   -8  dy    0  quadro  189   caixa [-4, 20, -60, 0]
    ; dur   4  flags 1  dx   -8  dy    0  quadro  194   caixa [-4, 20, -60, 0]
    ; dur   4  flags 1  dx   -8  dy    0  quadro  190   caixa [-4, 20, -60, 0]
    ; dur   4  flags 1  dx   -8  dy    0  quadro  195   caixa [-4, 20, -60, 0]
    dc.b    $04,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$BD
    dc.b    $04,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$C2
    dc.b    $04,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$BE
    dc.b    $04,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$C3
    dc.w    $82E9,$08F9,$82E9,$08F9,$82E9,$08F9,$82E9,$08F9; 2D04C
    dc.w    $0000,$00FF,$0000,$0000                     ; 2D05C

script_2D064:                    ; 2D064  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   4  flags 1  dx   -8  dy    0  quadro  189   caixa [8, 8, 40, 40]
    ; dur   4  flags 1  dx   -8  dy    0  quadro  194   caixa [8, 8, 40, 40]
    ; dur   4  flags 1  dx   -8  dy    0  quadro  190   caixa [8, 8, 40, 40]
    ; dur   4  flags 1  dx   -8  dy    0  quadro  195   caixa [8, 8, 40, 40]
    dc.b    $04,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$BD
    dc.b    $04,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$C2
    dc.b    $04,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$BE
    dc.b    $04,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$C3
    dc.w    $FFFF,$0508,$0005,$F828,$F8FE               ; 2D096

cauda_b_estado_33:                    ; 2D0A0  script de 12 bytes por passo, 13 passos
    dc.w    13
    ; dur   8  flags 1  dx   -8  dy    0  quadro  191   caixa [-4, 20, -60, 0]
    ; dur   8  flags 1  dx   -8  dy    0  quadro  191   caixa [-4, 20, -60, 0]
    ; dur   4  flags 1  dx  -14  dy    0  quadro  196   caixa [2, 26, -60, 0]
    ; dur   4  flags 1  dx   -6  dy    0  quadro  197   caixa [-6, 18, -60, 0]
    ; dur   4  flags 1  dx    8  dy    0  quadro  198   caixa [-20, 4, -60, 0]
    ; dur   1  flags 1  dx   20  dy    0  quadro  199   caixa [-32, -8, -60, 0]
    ; dur   3  flags 1  dx   20  dy    0  quadro  199   caixa [-32, -8, -60, 0]
    ; dur   8  flags 0  dx    8  dy    0  quadro  191   caixa [-20, 4, -60, 0]
    ; dur   4  flags 0  dx   14  dy    0  quadro  196   caixa [-26, -2, -60, 0]
    ; dur   4  flags 0  dx    6  dy    0  quadro  197   caixa [-18, 6, -60, 0]
    ; dur   4  flags 0  dx   -8  dy    0  quadro  198   caixa [-4, 20, -60, 0]
    ; dur   4  flags 0  dx  -20  dy    0  quadro  199   caixa [8, 32, -60, 0]
    ; dur   8  flags 1  dx   -8  dy    0  quadro  191   caixa [-4, 20, -60, 0]
    dc.b    $08,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$BF
    dc.b    $08,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$BF
    dc.b    $04,$01,$FF,$F2,$00,$00,$02,$1A,$C4,$00,$00,$C4
    dc.b    $04,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$00,$C5
    dc.b    $04,$01,$00,$08,$00,$00,$EC,$04,$C4,$00,$00,$C6
    dc.b    $01,$01,$00,$14,$00,$00,$E0,$F8,$C4,$00,$00,$C7
    dc.b    $03,$01,$00,$14,$00,$00,$E0,$F8,$C4,$00,$00,$C7
    dc.b    $08,$00,$00,$08,$00,$00,$EC,$04,$C4,$00,$00,$BF
    dc.b    $04,$00,$00,$0E,$00,$00,$E6,$FE,$C4,$00,$00,$C4
    dc.b    $04,$00,$00,$06,$00,$00,$EE,$06,$C4,$00,$00,$C5
    dc.b    $04,$00,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$C6
    dc.b    $04,$00,$FF,$EC,$00,$00,$08,$20,$C4,$00,$00,$C7
    dc.b    $08,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$BF
    dc.w    $82E9,$08F9,$82E9,$08F9,$82E8,$0EF5,$02E8,$06F5; 2D13E
    dc.w    $02E9,$F8F9,$02E9,$ECF9,$02E9,$ECF9,$02E9,$F8F9; 2D14E
    dc.w    $82E8,$F2F5,$82E8,$FAF5,$82E9,$08F9,$82E9,$14F9; 2D15E
    dc.w    $82E9,$08F9,$0504,$0000,$102E,$E0F8         ; 2D16E

script_2D17A:                    ; 2D17A  script de 12 bytes por passo, 2 passos
    dc.w    2
    ; dur 255  flags 1  dx  -20  dy    0  quadro  202   caixa [8, 32, -60, 0]
    ; dur   8  flags 1  dx    0  dy   12  quadro  200   caixa [-12, 12, -72, -12]
    dc.b    $FF,$01,$FF,$EC,$00,$00,$08,$20,$C4,$00,$00,$CA
    dc.b    $08,$01,$00,$00,$00,$0C,$F4,$0C,$B8,$F4,$00,$C8
    dc.w    $82EA,$0800,$82EA,$FEF4,$0000,$00FF,$0000,$0000; 2D194

script_2D1A4:                    ; 2D1A4  script de 12 bytes por passo, 5 passos
    dc.w    5
    ; dur   4  flags 1  dx    0  dy    0  quadro  200   caixa [-12, 12, -60, 0]
    ; dur   2  flags 1  dx    0  dy    0  quadro  200   caixa [-12, 12, -60, 0]
    ; dur  60  flags 1  dx    6  dy    4  quadro  201   caixa [-18, 6, -64, -4]
    ; dur  60  flags 1  dx    6  dy    4  quadro  201   caixa [-18, 6, -64, -4]
    ; dur   2  flags 1  dx    0  dy    0  quadro  200   caixa [-12, 12, -60, 0]
    dc.b    $04,$01,$00,$00,$00,$00,$F4,$0C,$C4,$00,$00,$C8
    dc.b    $02,$01,$00,$00,$00,$00,$F4,$0C,$C4,$00,$00,$C8
    dc.b    $3C,$01,$00,$06,$00,$04,$EE,$06,$C0,$FC,$00,$C9
    dc.b    $3C,$01,$00,$06,$00,$04,$EE,$06,$C0,$FC,$00,$C9
    dc.b    $02,$01,$00,$00,$00,$00,$F4,$0C,$C4,$00,$00,$C8
    dc.w    $82EA,$FEF4,$82EA,$FE04,$82EA,$F2E9,$82EA,$F2E9; 2D1E2
    dc.w    $82EA,$FE04,$0000,$00FF,$0000,$0000         ; 2D1F2

script_2D1FE:                    ; 2D1FE  script de 12 bytes por passo, 5 passos
    dc.w    5
    ; dur   4  flags 1  dx    0  dy    0  quadro  200   caixa [-12, 12, -60, 0]
    ; dur   2  flags 1  dx    0  dy    0  quadro  200   caixa [-12, 12, -60, 0]
    ; dur  60  flags 1  dx    6  dy    4  quadro  201   caixa [-18, 6, -64, -4]
    ; dur  60  flags 1  dx    6  dy    4  quadro  201   caixa [-18, 6, -64, -4]
    ; dur   2  flags 1  dx    0  dy    0  quadro  200   caixa [-12, 12, -60, 0]
    dc.b    $04,$01,$00,$00,$00,$00,$F4,$0C,$C4,$00,$00,$C8
    dc.b    $02,$01,$00,$00,$00,$00,$F4,$0C,$C4,$00,$00,$C8
    dc.b    $3C,$01,$00,$06,$00,$04,$EE,$06,$C0,$FC,$00,$C9
    dc.b    $3C,$01,$00,$06,$00,$04,$EE,$06,$C0,$FC,$00,$C9
    dc.b    $02,$01,$00,$00,$00,$00,$F4,$0C,$C4,$00,$00,$C8
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2D23C

script_2D246:                    ; 2D246  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur  30  flags 1  dx   -8  dy    0  quadro  191   caixa [8, 8, 40, 40]
    ; dur   4  flags 1  dx   -8  dy    0  quadro  191   caixa [8, 8, 40, 40]
    ; dur   4  flags 1  dx   -8  dy    0  quadro  192   caixa [8, 8, 40, 40]
    ; dur   4  flags 1  dx   -8  dy    0  quadro  193   caixa [8, 8, 40, 40]
    ; dur   8  flags 1  dx   -8  dy    0  quadro  193   caixa [8, 8, 40, 40]
    ; dur  12  flags 1  dx   -8  dy    0  quadro  192   caixa [8, 8, 40, 40]
    dc.b    $1E,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$BF
    dc.b    $04,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$BF
    dc.b    $04,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$C0
    dc.b    $04,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$C1
    dc.b    $08,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$C1
    dc.b    $0C,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$C0
    dc.w    $8000,$0000,$82E9,$04F9,$8000,$0000,$8000,$0000; 2D290
    dc.w    $8000,$0000,$8000,$0000,$0000,$00FF,$0000,$0000; 2D2A0

script_2D2B0:                    ; 2D2B0  script de 12 bytes por passo, 3 passos
    dc.w    3
    ; dur  10  flags 1  dx  -10  dy    6  quadro  181   caixa [-2, 22, -66, -6]
    ; dur   8  flags 1  dx   -4  dy    0  quadro  203   caixa [4, 4, 40, 40]
    ; dur   8  flags 1  dx   -4  dy    0  quadro  203   caixa [4, 4, 40, 40]
    dc.b    $0A,$01,$FF,$F6,$00,$06,$FE,$16,$BE,$FA,$00,$B5
    dc.b    $08,$01,$FF,$FC,$00,$00,$04,$04,$28,$28,$00,$CB
    dc.b    $08,$01,$FF,$FC,$00,$00,$04,$04,$28,$28,$00,$CB
    dc.w    $82E7,$07F4,$82EB,$0300,$82EC,$0900,$0000,$00FF; 2D2D6
    dc.w    $0000,$0000                                 ; 2D2E6

script_2D2EA:                    ; 2D2EA  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur  12  flags 1  dx   -4  dy    0  quadro  203   caixa [4, 4, 40, 40]
    dc.b    $0C,$01,$FF,$FC,$00,$00,$04,$04,$28,$28,$00,$CB
    dc.w    $FFFF,$4E71,$4E71,$7079,$1D7C,$0008,$00F0   ; 2D2F8

; --------------------------------------------------------------------------------
sub_2D306:
    bsr.b   sub_2D358                               ; 2D306  6150
    move.b  #$20, $bf(a6)                           ; 2D308  1d7c002000bf  acoplado.variante
    rts                                             ; 2D30E  4e75

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_2D310:
    moveq   #$78, d0                                ; 2D310  7078
    move.b  #$10, $f0(a6)                           ; 2D312  1d7c001000f0  acoplado.energia
    bsr.b   sub_2D358                               ; 2D318  613e
    move.b  #$21, $bf(a6)                           ; 2D31A  1d7c002100bf  acoplado.variante
    rts                                             ; 2D320  4e75

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_2D322:
    moveq   #$77, d0                                ; 2D322  7077
    move.b  #$10, $f0(a6)                           ; 2D324  1d7c001000f0  acoplado.energia
    bsr.b   sub_2D358                               ; 2D32A  612c
    move.b  #$22, $bf(a6)                           ; 2D32C  1d7c002200bf  acoplado.variante
    rts                                             ; 2D332  4e75

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_2D334:
    moveq   #$7b, d0                                ; 2D334  707b
    move.b  #$10, $f0(a6)                           ; 2D336  1d7c001000f0  acoplado.energia
    bsr.b   sub_2D358                               ; 2D33C  611a
    move.b  #$23, $bf(a6)                           ; 2D33E  1d7c002300bf  acoplado.variante
    rts                                             ; 2D344  4e75

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_2D346:
    moveq   #$0, d0                                 ; 2D346  7000
    move.b  #$18, $f0(a6)                           ; 2D348  1d7c001800f0  acoplado.energia
    bsr.b   sub_2D358                               ; 2D34E  6108
    move.b  #$24, $bf(a6)                           ; 2D350  1d7c002400bf  acoplado.variante
    rts                                             ; 2D356  4e75

; --------------------------------------------------------------------------------
sub_2D358:
    move.w  d0, -(a7)                               ; 2D358  3f00
    lea.l   $2d3a2(pc), a0                          ; 2D35A  41fa0046  montaria_de_cauda_c
    move.l  a0, $2(a6)                              ; 2D35E  2d480002  manipulador
    lea.l   $2dedc(pc), a0                          ; 2D362  41fa0b78  script_2DEDC
    move.l  a0, $28(a6)                             ; 2D366  2d480028  script
    move.w  #$f40c, $52(a6)                         ; 2D36A  3d7cf40c0052
    move.b  #$23, $b(a6)                            ; 2D370  1d7c0023000b  paleta
    move.b  #$1, $24(a6)                            ; 2D376  1d7c00010024  duracao_do_passo
    move.b  #$20, $70(a6)                           ; 2D37C  1d7c00200070  energia
    move.b  #$10, $73(a6)                           ; 2D382  1d7c00100073  golpes_que_da
    move.b  #$30, $72(a6)                           ; 2D388  1d7c00300072  golpes_que_recebe
    jsr     aloca_paleta                            ; 2D38E  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    jsr     sub_0C174                               ; 2D394  4eb90000c174
    move.w  (a7)+, d0                               ; 2D39A  301f
    jmp     monta_cavaleiro                         ; 2D39C  4ef90000af12

; --------------------------------------------------------------------------------
; Manipulador de objeto.
montaria_de_cauda_c:
    tst.b   $ec9f.w                                 ; 2D3A2  4a38ec9f  magia_em_curso
    beq.b   loc_2D3AE                               ; 2D3A6  6706
    jmp     sub_0A8A0                               ; 2D3A8  4ef90000a8a0
loc_2D3AE:
    tst.b   $64(a6)                                 ; 2D3AE  4a2e0064  espera
    beq.b   loc_2D3D0                               ; 2D3B2  671c
    subq.b  #$1, $64(a6)                            ; 2D3B4  532e0064  espera
    move.b  $58(a6), d0                             ; 2D3B8  102e0058  colisao
    andi.b  #$c0, d0                                ; 2D3BC  020000c0
    bne.b   loc_2D3D0                               ; 2D3C0  660e
    cmpi.b  #$8, $64(a6)                            ; 2D3C2  0c2e00080064  espera
    bcs.b   loc_2D3D0                               ; 2D3C8  6506
    move.b  #$7, $64(a6)                            ; 2D3CA  1d7c00070064  espera
loc_2D3D0:
    bclr.b  #$2, $0(a6)                             ; 2D3D0  08ae00020000  flags
    beq.b   loc_2D3EC                               ; 2D3D6  6714
    jmp     sub_0CBD2                               ; 2D3D8  4ef90000cbd2

; --------------------------------------------------------------------------------
sub_2D3DE:
    bsr.w   sub_2DAF6                               ; 2D3DE  61000716
    move.b  $8b(a6), d0                             ; 2D3E2  102e008b  acoplado.paleta
    jsr     monta_cavaleiro                         ; 2D3E6  4eb90000af12  Mostra o cavaleiro sobre a montaria.
loc_2D3EC:
    jsr     restaura_posicao                        ; 2D3EC  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    jsr     ia_sorteia_temperamento                 ; 2D3F2  4eb900018c76  A cada 128 quadros troca +$3D.
    addq.w  #$1, $26(a6)                            ; 2D3F8  526e0026  temporizador
    bclr.b  #$7, $d(a6)                             ; 2D3FC  08ae0007000d
    tst.b   $79(a6)                                 ; 2D402  4a2e0079  golpe_recebido
    beq.b   loc_2D42E                               ; 2D406  6726
    tst.b   $7b(a6)                                 ; 2D408  4a2e007b  vulnerabilidade
    bpl.b   loc_2D418                               ; 2D40C  6a0a
    clr.b   $79(a6)                                 ; 2D40E  422e0079  golpe_recebido
    clr.b   $7a(a6)                                 ; 2D412  422e007a
    bra.b   loc_2D42E                               ; 2D416  6016
loc_2D418:
    lea.l   $2de80(pc), a0                          ; 2D418  41fa0a66  tabela_de_reacoes_cauda_c
    moveq   #$0, d0                                 ; 2D41C  7000
    move.b  $79(a6), d0                             ; 2D41E  102e0079  golpe_recebido
    subq.w  #$1, d0                                 ; 2D422  5340
    add.w   d0, d0                                  ; 2D424  d040
    add.w   d0, d0                                  ; 2D426  d040
    movea.l (a0, d0.w), a0                          ; 2D428  20700000
    jsr     (a0)                                    ; 2D42C  4e90
loc_2D42E:
    btst.b  #$3, $0(a6)                             ; 2D42E  082e00030000  flags
    bne.b   loc_2D472                               ; 2D434  663c
    cmpi.b  #$c, $22(a6)                            ; 2D436  0c2e000c0022  estado
    bne.b   loc_2D442                               ; 2D43C  6604
    addq.w  #$8, $26(a6)                            ; 2D43E  506e0026  temporizador
loc_2D442:
    cmpi.b  #$d, $22(a6)                            ; 2D442  0c2e000d0022  estado
    beq.b   loc_2D46E                               ; 2D448  6724
    cmpi.b  #$e, $22(a6)                            ; 2D44A  0c2e000e0022  estado
    beq.b   loc_2D472                               ; 2D450  6720
    cmpi.w  #$1500, $54(a6)                         ; 2D452  0c6e15000054  altura_do_chao
    bcs.b   loc_2D472                               ; 2D458  6518
    cmpi.w  #$1400, $18(a6)                         ; 2D45A  0c6e14000018  y
    bcs.b   loc_2D472                               ; 2D460  6510
    subq.w  #$1, $ed5a.w                            ; 2D462  5378ed5a  inimigos_vivos
    moveq   #$2, d1                                 ; 2D466  7202
    jsr     ia_perde_registro                       ; 2D468  4eb9000195b2  Libera o registro e conta a derrota.
loc_2D46E:
    bsr.w   sub_2DD38                               ; 2D46E  610008c8
loc_2D472:
    moveq   #$0, d6                                 ; 2D472  7c00
    moveq   #$0, d7                                 ; 2D474  7e00
    movea.w $38(a6), a4                             ; 2D476  386e0038  registro_de_ia
    lea.l   $2de18(pc), a0                          ; 2D47A  41fa099c  tabela_de_estados_cauda_c
    moveq   #$0, d0                                 ; 2D47E  7000
    move.b  $22(a6), d0                             ; 2D480  102e0022  estado
    add.w   d0, d0                                  ; 2D484  d040
    add.w   d0, d0                                  ; 2D486  d040
    movea.l (a0, d0.w), a0                          ; 2D488  20700000
    jmp     (a0)                                    ; 2D48C  4ed0
loc_2D48E:
    move.b  #$0, $22(a6)                            ; 2D48E  1d7c00000022  estado
    lea.l   $2dedc(pc), a0                          ; 2D494  41fa0a46  script_2DEDC
    move.l  a0, $28(a6)                             ; 2D498  2d480028  script
    clr.b   $23(a6)                                 ; 2D49C  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 2D4A0  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 2D4A6  7000
    move.w  d0, $40(a6)                             ; 2D4A8  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 2D4AC  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 2D4B0  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 2D4B4  3d40004a  alvo_vel_z

; --------------------------------------------------------------------------------
cauda_c_estado_00:
    tst.w   $74(a6)                                 ; 2D4B8  4a6e0074  parametro_de_aparicao
    beq.b   loc_2D4E4                               ; 2D4BC  6726
    cmpi.w  #$1000, $74(a6)                         ; 2D4BE  0c6e10000074  parametro_de_aparicao
    bcs.b   loc_2D4D8                               ; 2D4C4  6512
    move.w  $74(a6), d0                             ; 2D4C6  302e0074  parametro_de_aparicao
    andi.w  #$f, d0                                 ; 2D4CA  0240000f
    cmp.w   $ed5a.w, d0                             ; 2D4CE  b078ed5a  inimigos_vivos
    bcc.b   loc_2D4E0                               ; 2D4D2  640c
    bra.w   loc_2DD54                               ; 2D4D4  6000087e
loc_2D4D8:
    subq.w  #$1, $74(a6)                            ; 2D4D8  536e0074  parametro_de_aparicao
    bra.w   loc_2DD54                               ; 2D4DC  60000876
loc_2D4E0:
    clr.w   $74(a6)                                 ; 2D4E0  426e0074  parametro_de_aparicao
loc_2D4E4:
    bsr.w   cauda_c_estado_25                       ; 2D4E4  61000588
    tst.w   d3                                      ; 2D4E8  4a43
    bpl.w   loc_2DA8A                               ; 2D4EA  6a00059e
    tst.b   $1(a4)                                  ; 2D4EE  4a2c0001
    beq.w   loc_2DD54                               ; 2D4F2  67000860
loc_2D4F6:
    move.b  #$1, $22(a6)                            ; 2D4F6  1d7c00010022  estado
    clr.b   $23(a6)                                 ; 2D4FC  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 2D500  1d7c00010024  duracao_do_passo
    moveq   #$20, d0                                ; 2D506  7020
    move.w  d0, $42(a6)                             ; 2D508  3d400042  acel_x
    move.w  d0, $48(a6)                             ; 2D50C  3d400048  acel_z

; --------------------------------------------------------------------------------
cauda_c_estado_01:
    bsr.w   cauda_c_estado_25                       ; 2D510  6100055c
    tst.w   d3                                      ; 2D514  4a43
    bpl.w   loc_2DA8A                               ; 2D516  6a000572
    cmpi.b  #$1, $24(a6)                            ; 2D51A  0c2e00010024  duracao_do_passo
    bne.w   loc_2DD54                               ; 2D520  66000832
    tst.b   $1(a4)                                  ; 2D524  4a2c0001
    beq.w   loc_2D48E                               ; 2D528  6700ff64
    move.b  $8(a6), d0                              ; 2D52C  102e0008  numero_do_slot
    lea.l   $c000.w, a5                             ; 2D530  4bf8c000  objetos
    move.w  #$ffd0, d7                              ; 2D534  3e3cffd0
    cmp.b   $ed5c.w, d0                             ; 2D538  b038ed5c  vaga_p1_esquerda
    beq.w   loc_2D5F0                               ; 2D53C  670000b2
    move.w  #$30, d7                                ; 2D540  3e3c0030
    cmp.b   $ed5d.w, d0                             ; 2D544  b038ed5d  vaga_p1_direita
    beq.w   loc_2D5F0                               ; 2D548  670000a6
    lea.l   $c200.w, a5                             ; 2D54C  4bf8c200  objeto_jogador2
    move.w  #$ffd0, d7                              ; 2D550  3e3cffd0
    cmp.b   $ed5e.w, d0                             ; 2D554  b038ed5e  vaga_p2_esquerda
    beq.w   loc_2D5F0                               ; 2D558  67000096
    move.w  #$30, d7                                ; 2D55C  3e3c0030
    cmp.b   $ed5f.w, d0                             ; 2D560  b038ed5f  vaga_p2_direita
    beq.w   loc_2D5F0                               ; 2D564  6700008a
    moveq   #$0, d7                                 ; 2D568  7e00
    move.w  #$2, d0                                 ; 2D56A  303c0002
    move.w  #$6, d3                                 ; 2D56E  363c0006
    lea.l   $ed5c.w, a0                             ; 2D572  41f8ed5c  vaga_p1_esquerda
    lea.l   $c200.w, a3                             ; 2D576  47f8c200  objeto_jogador2
    lea.l   $c000.w, a5                             ; 2D57A  4bf8c000  objetos
    cmpi.b  #$2, $1(a4)                             ; 2D57E  0c2c00020001
    beq.b   loc_2D59A                               ; 2D584  6714
    move.w  #$6, d0                                 ; 2D586  303c0006
    move.w  #$2, d3                                 ; 2D58A  363c0002
    lea.l   $ed5e.w, a0                             ; 2D58E  41f8ed5e  vaga_p2_esquerda
    lea.l   $c000.w, a3                             ; 2D592  47f8c000  objetos
    lea.l   $c200.w, a5                             ; 2D596  4bf8c200  objeto_jogador2
loc_2D59A:
    tst.w   (a4, d0.w)                              ; 2D59A  4a740000
    bmi.b   loc_2D5A8                               ; 2D59E  6b08
    tst.b   (a0)+                                   ; 2D5A0  4a18
    beq.b   loc_2D5F0                               ; 2D5A2  674c
    tst.b   (a0)+                                   ; 2D5A4  4a18
    beq.b   loc_2D5F0                               ; 2D5A6  6748
loc_2D5A8:
    movea.l a3, a5                                  ; 2D5A8  2a4b
    move.w  $2c(a5), d1                             ; 2D5AA  322d002c
    sub.w   $2c(a6), d1                             ; 2D5AE  926e002c  x_base
    move.w  $30(a5), d2                             ; 2D5B2  342d0030
    sub.w   $30(a6), d2                             ; 2D5B6  946e0030  z_base
    move.l  (a4, d3.w), d0                          ; 2D5BA  20343000
    lea.l   $2ddb4(pc), a1                          ; 2D5BE  43fa07f4
    moveq   #$0, d3                                 ; 2D5C2  7600
    move.b  $3d(a6), d3                             ; 2D5C4  162e003d  temperamento
    add.w   d3, d3                                  ; 2D5C8  d643
    add.b   $8(a6), d3                              ; 2D5CA  d62e0008  numero_do_slot
    andi.w  #$e, d3                                 ; 2D5CE  0243000e
    move.w  (a1, d3.w), d3                          ; 2D5D2  36313000
    sub.l   d0, d3                                  ; 2D5D6  9680
    bcs.b   loc_2D644                               ; 2D5D8  656a
    neg.w   d1                                      ; 2D5DA  4441
    neg.w   d2                                      ; 2D5DC  4442
    cmpi.w  #$200, d3                               ; 2D5DE  0c430200
    bcc.b   loc_2D644                               ; 2D5E2  6460
    clr.w   $44(a6)                                 ; 2D5E4  426e0044  alvo_vel_x
    clr.w   $4a(a6)                                 ; 2D5E8  426e004a  alvo_vel_z
    bra.w   loc_2D6E4                               ; 2D5EC  600000f6
loc_2D5F0:
    move.w  $2c(a5), d1                             ; 2D5F0  322d002c
    add.w   d7, d1                                  ; 2D5F4  d247
    sub.w   $2c(a6), d1                             ; 2D5F6  926e002c  x_base
    move.w  $30(a5), d2                             ; 2D5FA  342d0030
    sub.w   $30(a6), d2                             ; 2D5FE  946e0030  z_base
    move.w  d2, d3                                  ; 2D602  3602
    bpl.b   loc_2D608                               ; 2D604  6a02
    neg.w   d3                                      ; 2D606  4443
loc_2D608:
    cmpi.w  #$3, d3                                 ; 2D608  0c430003
    bcc.b   loc_2D644                               ; 2D60C  6436
    tst.w   d7                                      ; 2D60E  4a47
    beq.b   loc_2D644                               ; 2D610  6732
    bpl.b   loc_2D61A                               ; 2D612  6a06
    move.w  d1, d3                                  ; 2D614  3601
    bmi.b   loc_2D644                               ; 2D616  6b2c
    bra.b   loc_2D620                               ; 2D618  6006
loc_2D61A:
    move.w  d1, d3                                  ; 2D61A  3601
    bpl.b   loc_2D644                               ; 2D61C  6a26
    neg.w   d3                                      ; 2D61E  4443
loc_2D620:
    cmpi.w  #$50, d3                                ; 2D620  0c430050
    bcs.b   loc_2D644                               ; 2D624  651e
    tst.b   $64(a6)                                 ; 2D626  4a2e0064  espera
    bne.b   loc_2D644                               ; 2D62A  6618
    move.w  $ed32.w, d4                             ; 2D62C  3838ed32  camera_x
    addi.w  #$a0, d4                                ; 2D630  064400a0
    sub.w   $2c(a6), d4                             ; 2D634  986e002c  x_base
    bpl.b   loc_2D63C                               ; 2D638  6a02
    neg.w   d4                                      ; 2D63A  4444
loc_2D63C:
    cmpi.w  #$80, d4                                ; 2D63C  0c440080
    bcs.w   loc_2D7C0                               ; 2D640  6500017e
loc_2D644:
    moveq   #$0, d6                                 ; 2D644  7c00
    tst.w   d7                                      ; 2D646  4a47
    bmi.b   loc_2D650                               ; 2D648  6b06
    bne.b   loc_2D65C                               ; 2D64A  6610
    tst.w   d1                                      ; 2D64C  4a41
    bpl.b   loc_2D65C                               ; 2D64E  6a0c
loc_2D650:
    bsr.b   sub_2D66C                               ; 2D650  611a
    tst.w   d0                                      ; 2D652  4a40
    bmi.w   loc_2D7AA                               ; 2D654  6b000154
    bra.w   loc_2D6E4                               ; 2D658  6000008a
loc_2D65C:
    neg.w   d1                                      ; 2D65C  4441
    bsr.b   sub_2D66C                               ; 2D65E  610c
    tst.w   d0                                      ; 2D660  4a40
    bmi.w   loc_2D7AA                               ; 2D662  6b000146
    neg.w   $44(a6)                                 ; 2D666  446e0044  alvo_vel_x
    bra.b   loc_2D6E4                               ; 2D66A  6078

; --------------------------------------------------------------------------------
sub_2D66C:
    tst.w   d1                                      ; 2D66C  4a41
    bpl.b   sub_2D6B2                               ; 2D66E  6a42
    tst.b   $64(a6)                                 ; 2D670  4a2e0064  espera
    beq.b   loc_2D680                               ; 2D674  670a
    bsr.w   sub_2D6B2                               ; 2D676  6100003a
    neg.w   $44(a6)                                 ; 2D67A  446e0044  alvo_vel_x
    rts                                             ; 2D67E  4e75
loc_2D680:
    neg.w   d1                                      ; 2D680  4441
    cmpi.w  #$10, d1                                ; 2D682  0c410010
    bcc.b   loc_2D692                               ; 2D686  640a
    tst.w   d2                                      ; 2D688  4a42
    beq.b   sub_2D6B2                               ; 2D68A  6726
    bset.b  #$1, d6                                 ; 2D68C  08c60001
    bra.b   loc_2D6B6                               ; 2D690  6024
loc_2D692:
    bset.b  #$1, d6                                 ; 2D692  08c60001
    move.w  d2, d3                                  ; 2D696  3602
    bpl.b   loc_2D69C                               ; 2D698  6a02
    neg.w   d3                                      ; 2D69A  4443
loc_2D69C:
    cmpi.w  #$10, d3                                ; 2D69C  0c430010
    bcs.b   loc_2D6AE                               ; 2D6A0  650c
    tst.b   d7                                      ; 2D6A2  4a07
    beq.b   loc_2D6C6                               ; 2D6A4  6720
    cmpi.w  #$50, d1                                ; 2D6A6  0c410050
    bcc.b   loc_2D6E0                               ; 2D6AA  6434
    bra.b   loc_2D6C6                               ; 2D6AC  6018
loc_2D6AE:
    neg.w   d2                                      ; 2D6AE  4442
    bra.b   loc_2D6BA                               ; 2D6B0  6008

; --------------------------------------------------------------------------------
sub_2D6B2:
    bset.b  #$0, d6                                 ; 2D6B2  08c60000
loc_2D6B6:
    tst.w   d2                                      ; 2D6B6  4a42
    beq.b   loc_2D6C6                               ; 2D6B8  670c
loc_2D6BA:
    bpl.b   loc_2D6C2                               ; 2D6BA  6a06
    bset.b  #$2, d6                                 ; 2D6BC  08c60002
    bra.b   loc_2D6C6                               ; 2D6C0  6004
loc_2D6C2:
    bset.b  #$3, d6                                 ; 2D6C2  08c60003
loc_2D6C6:
    lea.l   $2ddd8(pc), a0                          ; 2D6C6  41fa0710
    andi.w  #$f, d6                                 ; 2D6CA  0246000f
    add.w   d6, d6                                  ; 2D6CE  dc46
    add.w   d6, d6                                  ; 2D6D0  dc46
    adda.w  d6, a0                                  ; 2D6D2  d0c6
    move.w  (a0)+, $44(a6)                          ; 2D6D4  3d580044  alvo_vel_x
    move.w  (a0)+, $4a(a6)                          ; 2D6D8  3d58004a  alvo_vel_z
    moveq   #$0, d0                                 ; 2D6DC  7000
    rts                                             ; 2D6DE  4e75
loc_2D6E0:
    moveq   #$ff, d0                                ; 2D6E0  70ff
    rts                                             ; 2D6E2  4e75
loc_2D6E4:
    move.b  $58(a6), d0                             ; 2D6E4  102e0058  colisao
    andi.w  #$c0, d0                                ; 2D6E8  024000c0
    beq.b   loc_2D708                               ; 2D6EC  671a
    move.w  $40(a6), d1                             ; 2D6EE  322e0040  vel_x
    btst.b  #$6, d0                                 ; 2D6F2  08000006
    bne.b   loc_2D6FA                               ; 2D6F6  6602
    neg.w   d1                                      ; 2D6F8  4441
loc_2D6FA:
    tst.w   d1                                      ; 2D6FA  4a41
    bmi.b   loc_2D708                               ; 2D6FC  6b0a
    cmpi.w  #$41, $66(a6)                           ; 2D6FE  0c6e00410066  altura_do_degrau
    bcs.w   loc_2D8CE                               ; 2D704  650001c8
loc_2D708:
    moveq   #$0, d1                                 ; 2D708  7200
    move.w  $2c(a5), d0                             ; 2D70A  302d002c
    sub.w   $2c(a6), d0                             ; 2D70E  906e002c  x_base
    beq.b   loc_2D736                               ; 2D712  6722
    tst.w   d0                                      ; 2D714  4a40
    bpl.b   loc_2D728                               ; 2D716  6a10
    bset.b  #$7, $c(a6)                             ; 2D718  08ee0007000c  direcao(b7)/costas(b4)
    tst.w   $44(a6)                                 ; 2D71E  4a6e0044  alvo_vel_x
    bmi.b   loc_2D736                               ; 2D722  6b12
    moveq   #$1, d1                                 ; 2D724  7201
    bra.b   loc_2D736                               ; 2D726  600e
loc_2D728:
    bclr.b  #$7, $c(a6)                             ; 2D728  08ae0007000c  direcao(b7)/costas(b4)
    tst.w   $44(a6)                                 ; 2D72E  4a6e0044  alvo_vel_x
    bpl.b   loc_2D736                               ; 2D732  6a02
    moveq   #$1, d1                                 ; 2D734  7201
loc_2D736:
    bset.b  #$4, $c(a6)                             ; 2D736  08ee0004000c  direcao(b7)/costas(b4)
    move.w  $30(a5), d0                             ; 2D73C  302d0030
    addq.w  #$4, d0                                 ; 2D740  5840
    sub.w   $30(a6), d0                             ; 2D742  906e0030  z_base
    bpl.b   loc_2D74E                               ; 2D746  6a06
    bclr.b  #$4, $c(a6)                             ; 2D748  08ae0004000c  direcao(b7)/costas(b4)
loc_2D74E:
    btst.b  #$4, $c(a6)                             ; 2D74E  082e0004000c  direcao(b7)/costas(b4)
    beq.b   loc_2D76A                               ; 2D754  6714
    lea.l   $2def6(pc), a0                          ; 2D756  41fa079e  script_2DEF6
    tst.w   $4a(a6)                                 ; 2D75A  4a6e004a  alvo_vel_z
    bmi.b   loc_2D764                               ; 2D75E  6b04
    tst.w   d1                                      ; 2D760  4a41
    beq.b   loc_2D77C                               ; 2D762  6718
loc_2D764:
    lea.l   $2df40(pc), a0                          ; 2D764  41fa07da  script_2DF40
    bra.b   loc_2D77C                               ; 2D768  6012
loc_2D76A:
    lea.l   $2dfc6(pc), a0                          ; 2D76A  41fa085a  script_2DFC6
    tst.w   $4a(a6)                                 ; 2D76E  4a6e004a  alvo_vel_z
    bpl.b   loc_2D778                               ; 2D772  6a04
    tst.w   d1                                      ; 2D774  4a41
    beq.b   loc_2D77C                               ; 2D776  6704
loc_2D778:
    lea.l   $2e010(pc), a0                          ; 2D778  41fa0896  script_2E010
loc_2D77C:
    cmp.b   $25(a6), d1                             ; 2D77C  b22e0025
    beq.b   loc_2D78A                               ; 2D780  6708
    neg.b   $23(a6)                                 ; 2D782  442e0023  passo_do_script
    addq.b  #$3, $23(a6)                            ; 2D786  562e0023  passo_do_script
loc_2D78A:
    move.b  d1, $25(a6)                             ; 2D78A  1d410025
    move.l  a0, $28(a6)                             ; 2D78E  2d480028  script
    tst.w   $44(a6)                                 ; 2D792  4a6e0044  alvo_vel_x
    bne.w   loc_2DD54                               ; 2D796  660005bc
    tst.w   $4a(a6)                                 ; 2D79A  4a6e004a  alvo_vel_z
    bne.w   loc_2DD54                               ; 2D79E  660005b4
    addq.b  #$1, $24(a6)                            ; 2D7A2  522e0024  duracao_do_passo
    bra.w   loc_2DD54                               ; 2D7A6  600005ac
loc_2D7AA:
    clr.b   $3c(a6)                                 ; 2D7AA  422e003c
    move.w  #$20, d0                                ; 2D7AE  303c0020
    neg.w   d7                                      ; 2D7B2  4447
    move.w  #$300, $44(a6)                          ; 2D7B4  3d7c03000044  alvo_vel_x
    lea.l   $2e096(pc), a0                          ; 2D7BA  41fa08da  script_2E096
    bra.b   loc_2D7D4                               ; 2D7BE  6014
loc_2D7C0:
    move.b  #$1, $3c(a6)                            ; 2D7C0  1d7c0001003c
    move.w  #$ffa0, d0                              ; 2D7C6  303cffa0
    move.w  #$400, $44(a6)                          ; 2D7CA  3d7c04000044  alvo_vel_x
    lea.l   $2e0e0(pc), a0                          ; 2D7D0  41fa090e  script_2E0E0
loc_2D7D4:
    move.l  a0, $28(a6)                             ; 2D7D4  2d480028  script
    bclr.b  #$7, $c(a6)                             ; 2D7D8  08ae0007000c  direcao(b7)/costas(b4)
    move.w  #$80, $42(a6)                           ; 2D7DE  3d7c00800042  acel_x
    tst.w   d7                                      ; 2D7E4  4a47
    bmi.b   loc_2D7F4                               ; 2D7E6  6b0c
    bset.b  #$7, $c(a6)                             ; 2D7E8  08ee0007000c  direcao(b7)/costas(b4)
    neg.w   $44(a6)                                 ; 2D7EE  446e0044  alvo_vel_x
    neg.w   d0                                      ; 2D7F2  4440
loc_2D7F4:
    add.w   $2c(a5), d0                             ; 2D7F4  d06d002c
    move.w  d0, $3a(a6)                             ; 2D7F8  3d40003a
    move.b  #$2, $22(a6)                            ; 2D7FC  1d7c00020022  estado
    moveq   #$0, d0                                 ; 2D802  7000
    move.w  d0, $46(a6)                             ; 2D804  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 2D808  3d40004a  alvo_vel_z
    move.b  d0, $23(a6)                             ; 2D80C  1d400023  passo_do_script
    move.b  #$1, $24(a6)                            ; 2D810  1d7c00010024  duracao_do_passo

; --------------------------------------------------------------------------------
cauda_c_estado_02:
    move.w  $3a(a6), d0                             ; 2D816  302e003a
    sub.w   $2c(a6), d0                             ; 2D81A  906e002c  x_base
    tst.w   $44(a6)                                 ; 2D81E  4a6e0044  alvo_vel_x
    bmi.b   loc_2D82A                               ; 2D822  6b06
    tst.w   d0                                      ; 2D824  4a40
    bpl.b   loc_2D82E                               ; 2D826  6a06
    bra.b   loc_2D84E                               ; 2D828  6024
loc_2D82A:
    tst.w   d0                                      ; 2D82A  4a40
    bpl.b   loc_2D84E                               ; 2D82C  6a20
loc_2D82E:
    move.b  $58(a6), d0                             ; 2D82E  102e0058  colisao
    andi.w  #$c0, d0                                ; 2D832  024000c0
    beq.w   loc_2DD54                               ; 2D836  6700051c
    cmpi.w  #$41, $66(a6)                           ; 2D83A  0c6e00410066  altura_do_degrau
    bcs.w   loc_2D8CE                               ; 2D840  6500008c
    move.b  #$1e, $64(a6)                           ; 2D844  1d7c001e0064  espera
    bra.w   loc_2D4F6                               ; 2D84A  6000fcaa
loc_2D84E:
    tst.b   $3c(a6)                                 ; 2D84E  4a2e003c
    bne.b   loc_2D858                               ; 2D852  6604
    bra.w   loc_2D4F6                               ; 2D854  6000fca0
loc_2D858:
    move.b  #$3, $22(a6)                            ; 2D858  1d7c00030022  estado
    move.w  #$fd00, $4c(a6)                         ; 2D85E  3d7cfd00004c  vel_y
    clr.b   $23(a6)                                 ; 2D864  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 2D868  1d7c00010024  duracao_do_passo
    lea.l   $2e240(pc), a0                          ; 2D86E  41fa09d0  script_2E240
    move.l  a0, $28(a6)                             ; 2D872  2d480028  script
    bclr.b  #$4, $58(a6)                            ; 2D876  08ae00040058  colisao
    clr.b   $25(a6)                                 ; 2D87C  422e0025

; --------------------------------------------------------------------------------
cauda_c_estado_03:
    btst.b  #$4, $58(a6)                            ; 2D880  082e00040058  colisao
    bne.b   loc_2D8B0                               ; 2D886  6628
    tst.b   $25(a6)                                 ; 2D888  4a2e0025
    bne.b   loc_2D8A8                               ; 2D88C  661a
    move.b  $58(a6), d0                             ; 2D88E  102e0058  colisao
    andi.w  #$c0, d0                                ; 2D892  024000c0
    bne.b   loc_2D8A8                               ; 2D896  6610
    moveq   #$1, d5                                 ; 2D898  7a01
    move.l  a5, -(a7)                               ; 2D89A  2f0d
    moveq   #$0, d0                                 ; 2D89C  7000
    movea.l (a7)+, a5                               ; 2D89E  2a5f
    tst.b   d0                                      ; 2D8A0  4a00
    beq.w   loc_2DD54                               ; 2D8A2  670004b0
    bra.b   loc_2D8B0                               ; 2D8A6  6008
loc_2D8A8:
    clr.w   $40(a6)                                 ; 2D8A8  426e0040  vel_x
    clr.w   $44(a6)                                 ; 2D8AC  426e0044  alvo_vel_x
loc_2D8B0:
    move.b  #$80, d6                                ; 2D8B0  1c3c0080
    moveq   #$0, d7                                 ; 2D8B4  7e00
    tst.w   $44(a6)                                 ; 2D8B6  4a6e0044  alvo_vel_x
    bmi.w   loc_2D4F6                               ; 2D8BA  6b00fc3a
    move.b  #$40, d6                                ; 2D8BE  1c3c0040
    bra.w   loc_2D4F6                               ; 2D8C2  6000fc32

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_2D8C6:
    move.b  #$5, $22(a6)                            ; 2D8C6  1d7c00050022  estado
    bra.b   loc_2D8D4                               ; 2D8CC  6006
loc_2D8CE:
    move.b  #$4, $22(a6)                            ; 2D8CE  1d7c00040022  estado
loc_2D8D4:
    lea.l   $2e26a(pc), a0                          ; 2D8D4  41fa0994  script_2E26A
    move.l  a0, $28(a6)                             ; 2D8D8  2d480028  script
    move.b  #$7, $24(a6)                            ; 2D8DC  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 2D8E2  7000
    move.b  d0, $23(a6)                             ; 2D8E4  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 2D8E8  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 2D8EC  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 2D8F0  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 2D8F4  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 2D8F8  3d40004a  alvo_vel_z
    move.w  #$10, $42(a6)                           ; 2D8FC  3d7c00100042  acel_x
    bclr.b  #$4, $58(a6)                            ; 2D902  08ae00040058  colisao

; --------------------------------------------------------------------------------
cauda_c_estado_04:
    cmpi.b  #$1, $23(a6)                            ; 2D908  0c2e00010023  passo_do_script
    bcs.w   loc_2DD54                               ; 2D90E  65000444
    bne.b   loc_2D938                               ; 2D912  6624
    cmpi.b  #$1, $24(a6)                            ; 2D914  0c2e00010024  duracao_do_passo
    bne.w   loc_2DD54                               ; 2D91A  66000438
    move.w  #$fa00, d0                              ; 2D91E  303cfa00
    cmpi.b  #$4, $22(a6)                            ; 2D922  0c2e00040022  estado
    beq.b   loc_2D92E                               ; 2D928  6704
    move.w  #$f800, d0                              ; 2D92A  303cf800
loc_2D92E:
    move.w  d0, $4c(a6)                             ; 2D92E  3d40004c  vel_y
    bclr.b  #$4, $58(a6)                            ; 2D932  08ae00040058  colisao
loc_2D938:
    btst.b  #$4, $58(a6)                            ; 2D938  082e00040058  colisao
    bne.b   loc_2D96E                               ; 2D93E  662e
    move.b  #$ff, $24(a6)                           ; 2D940  1d7c00ff0024  duracao_do_passo
    move.b  #$2, $23(a6)                            ; 2D946  1d7c00020023  passo_do_script
    tst.b   $4c(a6)                                 ; 2D94C  4a2e004c  vel_y
    bmi.b   loc_2D958                               ; 2D950  6b06
    move.b  #$3, $23(a6)                            ; 2D952  1d7c00030023  passo_do_script
loc_2D958:
    move.w  #$ff00, d1                              ; 2D958  323cff00
    btst.b  #$7, $c(a6)                             ; 2D95C  082e0007000c  direcao(b7)/costas(b4)
    bne.b   loc_2D966                               ; 2D962  6602
    neg.w   d1                                      ; 2D964  4441
loc_2D966:
    move.w  d1, $44(a6)                             ; 2D966  3d410044  alvo_vel_x
    bra.w   loc_2DD54                               ; 2D96A  600003e8
loc_2D96E:
    cmpi.b  #$4, $23(a6)                            ; 2D96E  0c2e00040023  passo_do_script
    beq.b   loc_2D99E                               ; 2D974  6728
    move.b  #$4, $22(a6)                            ; 2D976  1d7c00040022  estado
    lea.l   $2e26a(pc), a0                          ; 2D97C  41fa08ec  script_2E26A
    move.l  a0, $28(a6)                             ; 2D980  2d480028  script
    move.b  #$4, $23(a6)                            ; 2D984  1d7c00040023  passo_do_script
    move.b  #$7, $24(a6)                            ; 2D98A  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 2D990  7000
    move.w  d0, $40(a6)                             ; 2D992  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 2D996  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 2D99A  3d400044  alvo_vel_x
loc_2D99E:
    cmpi.b  #$1, $24(a6)                            ; 2D99E  0c2e00010024  duracao_do_passo
    beq.w   loc_2D48E                               ; 2D9A4  6700fae8
    bra.w   loc_2DD54                               ; 2D9A8  600003aa
loc_2D9AC:
    move.b  #$18, $22(a6)                           ; 2D9AC  1d7c00180022  estado
    lea.l   $2e2c4(pc), a0                          ; 2D9B2  41fa0910  script_2E2C4
    move.l  a0, $28(a6)                             ; 2D9B6  2d480028  script
    move.b  #$7, $24(a6)                            ; 2D9BA  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 2D9C0  7000
    move.b  d0, $23(a6)                             ; 2D9C2  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 2D9C6  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 2D9CA  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 2D9CE  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 2D9D2  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 2D9D6  3d40004a  alvo_vel_z
    move.w  #$10, $42(a6)                           ; 2D9DA  3d7c00100042  acel_x
    bclr.b  #$4, $58(a6)                            ; 2D9E0  08ae00040058  colisao

; --------------------------------------------------------------------------------
cauda_c_estado_24:
    cmpi.b  #$1, $23(a6)                            ; 2D9E6  0c2e00010023  passo_do_script
    bcs.w   loc_2DD54                               ; 2D9EC  65000366
    bne.b   loc_2DA08                               ; 2D9F0  6616
    cmpi.b  #$1, $24(a6)                            ; 2D9F2  0c2e00010024  duracao_do_passo
    bne.w   loc_2DD54                               ; 2D9F8  6600035a
    move.w  #$fa00, $4c(a6)                         ; 2D9FC  3d7cfa00004c  vel_y
    bclr.b  #$4, $58(a6)                            ; 2DA02  08ae00040058  colisao
loc_2DA08:
    btst.b  #$4, $58(a6)                            ; 2DA08  082e00040058  colisao
    bne.b   loc_2DA3E                               ; 2DA0E  662e
    move.b  #$ff, $24(a6)                           ; 2DA10  1d7c00ff0024  duracao_do_passo
    move.b  #$2, $23(a6)                            ; 2DA16  1d7c00020023  passo_do_script
    tst.b   $4c(a6)                                 ; 2DA1C  4a2e004c  vel_y
    bmi.b   loc_2DA28                               ; 2DA20  6b06
    move.b  #$3, $23(a6)                            ; 2DA22  1d7c00030023  passo_do_script
loc_2DA28:
    move.w  #$ff00, d1                              ; 2DA28  323cff00
    btst.b  #$7, $c(a6)                             ; 2DA2C  082e0007000c  direcao(b7)/costas(b4)
    bne.b   loc_2DA36                               ; 2DA32  6602
    neg.w   d1                                      ; 2DA34  4441
loc_2DA36:
    move.w  d1, $44(a6)                             ; 2DA36  3d410044  alvo_vel_x
    bra.w   loc_2DD54                               ; 2DA3A  60000318
loc_2DA3E:
    cmpi.b  #$4, $23(a6)                            ; 2DA3E  0c2e00040023  passo_do_script
    beq.b   loc_2DA60                               ; 2DA44  671a
    move.b  #$4, $23(a6)                            ; 2DA46  1d7c00040023  passo_do_script
    move.b  #$7, $24(a6)                            ; 2DA4C  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 2DA52  7000
    move.w  d0, $40(a6)                             ; 2DA54  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 2DA58  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 2DA5C  3d400044  alvo_vel_x
loc_2DA60:
    cmpi.b  #$1, $24(a6)                            ; 2DA60  0c2e00010024  duracao_do_passo
    beq.w   loc_2DC70                               ; 2DA66  67000208
    bra.w   loc_2DD54                               ; 2DA6A  600002e8

; --------------------------------------------------------------------------------
cauda_c_estado_25:
    move.w  $ec2a.w, d0                             ; 2DA6E  3038ec2a  contador_de_quadros
    andi.w  #$7, d0                                 ; 2DA72  02400007
    cmp.b   $f(a6), d0                              ; 2DA76  b02e000f  fase_de_decisao
    beq.b   loc_2DA80                               ; 2DA7A  6704
    moveq   #$ff, d3                                ; 2DA7C  76ff
    rts                                             ; 2DA7E  4e75
loc_2DA80:
    lea.l   $2de9c(pc), a1                          ; 2DA80  43fa041a  tabela_de_alcance_dos_golpes_cauda_c
    jmp     ia_escolhe_ataque                       ; 2DA84  4ef90000a95a
loc_2DA8A:
    lea.l   $2deb8(pc), a0                          ; 2DA8A  41fa042c  tabela_de_golpes_cauda_c
    add.w   d3, d3                                  ; 2DA8E  d643
    add.w   d3, d3                                  ; 2DA90  d643
    movea.l (a0, d3.w), a0                          ; 2DA92  20703000
    jmp     (a0)                                    ; 2DA96  4ed0

; --------------------------------------------------------------------------------
cauda_c_estado_40:
    move.b  #$f, $22(a6)                            ; 2DA98  1d7c000f0022  estado
    lea.l   $2e166(pc), a0                          ; 2DA9E  41fa06c6  script_2E166
    move.l  a0, $28(a6)                             ; 2DAA2  2d480028  script
    move.b  #$1, $24(a6)                            ; 2DAA6  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 2DAAC  7000
    move.b  d0, $23(a6)                             ; 2DAAE  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 2DAB2  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 2DAB6  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 2DABA  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 2DABE  3d400046  vel_z
    move.w  d0, $48(a6)                             ; 2DAC2  3d400048  acel_z
    move.w  d0, $4a(a6)                             ; 2DAC6  3d40004a  alvo_vel_z
    moveq   #$a2, d0                                ; 2DACA  70a2
    jsr     toca_som                                ; 2DACC  4eb900003616  Poe o comando D0 na fila $EC40.

; --------------------------------------------------------------------------------
cauda_c_estado_15:
    tst.b   $23(a6)                                 ; 2DAD2  4a2e0023  passo_do_script
    bne.w   loc_2DD54                               ; 2DAD6  6600027c
    cmpi.b  #$2, $24(a6)                            ; 2DADA  0c2e00020024  duracao_do_passo
    bcs.w   loc_2DD54                               ; 2DAE0  65000272
    beq.w   loc_2D48E                               ; 2DAE4  6700f9a8
    bsr.w   cauda_c_estado_25                       ; 2DAE8  6100ff84
    tst.w   d3                                      ; 2DAEC  4a43
    bpl.w   loc_2DA8A                               ; 2DAEE  6a00ff9a
    bra.w   loc_2DD54                               ; 2DAF2  60000260

; --------------------------------------------------------------------------------
sub_2DAF6:
    move.b  #$b, $22(a6)                            ; 2DAF6  1d7c000b0022  estado
    lea.l   $2e376(pc), a0                          ; 2DAFC  41fa0878  script_2E376
    clr.b   $79(a6)                                 ; 2DB00  422e0079  golpe_recebido
    move.l  a0, $28(a6)                             ; 2DB04  2d480028  script
    clr.b   $23(a6)                                 ; 2DB08  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 2DB0C  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 2DB12  7000
    move.b  d0, $7b(a6)                             ; 2DB14  1d40007b  vulnerabilidade
    move.w  d0, $40(a6)                             ; 2DB18  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 2DB1C  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 2DB20  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 2DB24  3d40004a  alvo_vel_z
    bra.b   sub_2DB40                               ; 2DB28  6016

; --------------------------------------------------------------------------------
cauda_c_estado_11:
    tst.b   $23(a6)                                 ; 2DB2A  4a2e0023  passo_do_script
    bne.w   loc_2DD54                               ; 2DB2E  66000224
    cmpi.b  #$2, $24(a6)                            ; 2DB32  0c2e00020024  duracao_do_passo
    bne.w   loc_2DD54                               ; 2DB38  6600021a
    bra.w   loc_2D48E                               ; 2DB3C  6000f950

; --------------------------------------------------------------------------------
sub_2DB40:
    lea.l   $e500.w, a0                             ; 2DB40  41f8e500  montarias_livres
    moveq   #$f, d0                                 ; 2DB44  700f
    move.b  $8(a6), d1                              ; 2DB46  122e0008  numero_do_slot
loc_2DB4A:
    cmp.b   (a0), d1                                ; 2DB4A  b210
    beq.b   loc_2DB58                               ; 2DB4C  670a
    addq.l  #$2, a0                                 ; 2DB4E  5488
    dbra    d0, loc_2DB4A                           ; 2DB50  51c8fff8
    bra.w   cauda_c_estado_13                       ; 2DB54  60000136
loc_2DB58:
    clr.w   (a0)                                    ; 2DB58  4250
    rts                                             ; 2DB5A  4e75

; --------------------------------------------------------------------------------
sub_2DB5C:
    moveq   #$95, d0                                ; 2DB5C  7095
    move.b  #$6, $22(a6)                            ; 2DB5E  1d7c00060022  estado
    lea.l   $2e30c(pc), a0                          ; 2DB64  41fa07a6  script_2E30C
    move.b  #$ff, $7b(a6)                           ; 2DB68  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 2DB6E  422e0079  golpe_recebido
    move.l  a0, $28(a6)                             ; 2DB72  2d480028  script
    jsr     toca_som                                ; 2DB76  4eb900003616  Poe o comando D0 na fila $EC40.
    clr.b   $23(a6)                                 ; 2DB7C  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 2DB80  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 2DB86  7000
    move.w  d0, $40(a6)                             ; 2DB88  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 2DB8C  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 2DB90  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 2DB94  3d40004a  alvo_vel_z
    rts                                             ; 2DB98  4e75

; --------------------------------------------------------------------------------
cauda_c_estado_26:
    bsr.b   sub_2DB5C                               ; 2DB9A  61c0
    move.l  a6, -(a7)                               ; 2DB9C  2f0e
    jsr     sub_0C18E                               ; 2DB9E  4eb90000c18e
    bcc.b   loc_2DBEC                               ; 2DBA4  6446
    movea.l (a7), a5                                ; 2DBA6  2a57
    move.w  $10(a5), $2c(a6)                        ; 2DBA8  3d6d0010002c  x_base
    move.w  $14(a5), $30(a6)                        ; 2DBAE  3d6d00140030  z_base
    move.w  $18(a5), $34(a6)                        ; 2DBB4  3d6d00180034  y_base
    move.b  $c(a5), $c(a6)                          ; 2DBBA  1d6d000c000c  direcao(b7)/costas(b4)
    move.b  $f0(a5), $70(a6)                        ; 2DBC0  1d6d00f00070  energia
    move.b  $7a(a5), $7a(a6)                        ; 2DBC6  1d6d007a007a
    move.b  $5b(a5), $5b(a6)                        ; 2DBCC  1d6d005b005b
    move.b  $bf(a5), d0                             ; 2DBD2  102d00bf
    move.b  d0, $3f(a6)                             ; 2DBD6  1d40003f  variante
    andi.w  #$f, d0                                 ; 2DBDA  0240000f
    add.w   d0, d0                                  ; 2DBDE  d040
    add.w   d0, d0                                  ; 2DBE0  d040
    lea.l   $2ddc4(pc), a0                          ; 2DBE2  41fa01e0  tabela_2DDC4
    movea.l (a0, d0.w), a0                          ; 2DBE6  20700000
    jsr     (a0)                                    ; 2DBEA  4e90
loc_2DBEC:
    movea.l (a7)+, a6                               ; 2DBEC  2c5f
    rts                                             ; 2DBEE  4e75

; --------------------------------------------------------------------------------
cauda_c_estado_06:
    tst.b   $23(a6)                                 ; 2DBF0  4a2e0023  passo_do_script
    bne.w   loc_2DD54                               ; 2DBF4  6600015e
    cmpi.b  #$2, $24(a6)                            ; 2DBF8  0c2e00020024  duracao_do_passo
    bne.w   loc_2DD54                               ; 2DBFE  66000154

; --------------------------------------------------------------------------------
cauda_c_estado_32:
    cmpi.w  #$654, $26(a6)                          ; 2DC02  0c6e06540026  temporizador
    bcs.b   loc_2DC10                               ; 2DC08  6506
    move.w  #$654, $26(a6)                          ; 2DC0A  3d7c06540026  temporizador
loc_2DC10:
    bset.b  #$2, $80(a6)                            ; 2DC10  08ee00020080  objeto_acoplado
    move.b  #$c, $22(a6)                            ; 2DC16  1d7c000c0022  estado
    lea.l   $2e3b0(pc), a0                          ; 2DC1C  41fa0792  script_2E3B0
    move.l  a0, $28(a6)                             ; 2DC20  2d480028  script
    clr.b   $23(a6)                                 ; 2DC24  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 2DC28  1d7c00010024  duracao_do_passo
    subq.w  #$1, $ed5a.w                            ; 2DC2E  5378ed5a  inimigos_vivos
    lea.l   $e500.w, a0                             ; 2DC32  41f8e500  montarias_livres
    moveq   #$f, d0                                 ; 2DC36  700f
loc_2DC38:
    tst.b   (a0)                                    ; 2DC38  4a10
    beq.b   loc_2DC46                               ; 2DC3A  670a
    addq.l  #$2, a0                                 ; 2DC3C  5488
    dbra    d0, loc_2DC38                           ; 2DC3E  51c8fff8
    bra.w   cauda_c_estado_12                       ; 2DC42  60000008
loc_2DC46:
    move.b  $8(a6), (a0)+                           ; 2DC46  10ee0008  numero_do_slot
    clr.b   (a0)                                    ; 2DC4A  4210

; --------------------------------------------------------------------------------
cauda_c_estado_12:
    cmpi.b  #$3, $65(a6)                            ; 2DC4C  0c2e00030065
    bcc.b   loc_2DC6C                               ; 2DC52  6418
    cmpi.w  #$708, $26(a6)                          ; 2DC54  0c6e07080026  temporizador
    bcc.b   loc_2DC6C                               ; 2DC5A  6410
    moveq   #$1, d7                                 ; 2DC5C  7e01
    jsr     sub_0C9BC                               ; 2DC5E  4eb90000c9bc
    bcs.w   sub_2DB40                               ; 2DC64  6500feda
    bra.w   loc_2DD54                               ; 2DC68  600000ea
loc_2DC6C:
    bsr.w   sub_2DB40                               ; 2DC6C  6100fed2
loc_2DC70:
    move.b  #$d, $22(a6)                            ; 2DC70  1d7c000d0022  estado
    clr.b   $23(a6)                                 ; 2DC76  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 2DC7A  1d7c00010024  duracao_do_passo
    move.w  #$80, $42(a6)                           ; 2DC80  3d7c00800042  acel_x
    move.w  #$80, $48(a6)                           ; 2DC86  3d7c00800048  acel_z

; --------------------------------------------------------------------------------
cauda_c_estado_13:
    jsr     sub_0C0DA                               ; 2DC8C  4eb90000c0da
    moveq   #$8, d0                                 ; 2DC92  7008
    sub.w   $14(a6), d6                             ; 2DC94  9c6e0014  z
    bcc.b   loc_2DC9E                               ; 2DC98  6404
    neg.w   d6                                      ; 2DC9A  4446
    moveq   #$4, d0                                 ; 2DC9C  7004
loc_2DC9E:
    cmpi.w  #$8, d6                                 ; 2DC9E  0c460008
    bcc.b   loc_2DCA6                               ; 2DCA2  6402
    moveq   #$0, d0                                 ; 2DCA4  7000
loc_2DCA6:
    bset.b  #$1, d0                                 ; 2DCA6  08c00001
    move.w  $ed32.w, d6                             ; 2DCAA  3c38ed32  camera_x
    cmpi.w  #$1200, d6                              ; 2DCAE  0c461200
    bcs.b   loc_2DCC4                               ; 2DCB2  6510
    cmpi.w  #$12c0, d6                              ; 2DCB4  0c4612c0
    bcc.b   loc_2DCCC                               ; 2DCB8  6412
    addi.w  #$a0, d6                                ; 2DCBA  064600a0
    sub.w   $10(a6), d6                             ; 2DCBE  9c6e0010  x
    bcc.b   loc_2DCCC                               ; 2DCC2  6408
loc_2DCC4:
    bset.b  #$0, d0                                 ; 2DCC4  08c00000
    bclr.b  #$1, d0                                 ; 2DCC8  08800001
loc_2DCCC:
    move.w  d0, d6                                  ; 2DCCC  3c00
    lea.l   $2ddd8(pc), a0                          ; 2DCCE  41fa0108
    andi.w  #$f, d6                                 ; 2DCD2  0246000f
    add.w   d6, d6                                  ; 2DCD6  dc46
    add.w   d6, d6                                  ; 2DCD8  dc46
    adda.w  d6, a0                                  ; 2DCDA  d0c6
    move.w  (a0)+, d1                               ; 2DCDC  3218
    add.w   d1, d1                                  ; 2DCDE  d241
    add.w   d1, d1                                  ; 2DCE0  d241
    move.w  d1, $44(a6)                             ; 2DCE2  3d410044  alvo_vel_x
    move.w  (a0)+, d1                               ; 2DCE6  3218
    add.w   d1, d1                                  ; 2DCE8  d241
    add.w   d1, d1                                  ; 2DCEA  d241
    move.w  d1, $4a(a6)                             ; 2DCEC  3d41004a  alvo_vel_z
    lea.l   $2e05a(pc), a0                          ; 2DCF0  41fa0368  script_2E05A
    btst.b  #$2, d0                                 ; 2DCF4  08000002
    bne.b   loc_2DD08                               ; 2DCF8  660e
    lea.l   $2df8a(pc), a0                          ; 2DCFA  41fa028e  script_2DF8A
    btst.b  #$3, d0                                 ; 2DCFE  08000003
    bne.b   loc_2DD08                               ; 2DD02  6604
    lea.l   $2e12a(pc), a0                          ; 2DD04  41fa0424  script_2E12A
loc_2DD08:
    move.l  a0, $28(a6)                             ; 2DD08  2d480028  script
    bset.b  #$7, $c(a6)                             ; 2DD0C  08ee0007000c  direcao(b7)/costas(b4)
    btst.b  #$1, d0                                 ; 2DD12  08000001
    bne.b   loc_2DD1E                               ; 2DD16  6606
    bclr.b  #$7, $c(a6)                             ; 2DD18  08ae0007000c  direcao(b7)/costas(b4)
loc_2DD1E:
    move.b  $58(a6), d0                             ; 2DD1E  102e0058  colisao
    andi.b  #$c0, d0                                ; 2DD22  020000c0
    beq.w   loc_2DD54                               ; 2DD26  6700002c
    cmpi.w  #$41, $66(a6)                           ; 2DD2A  0c6e00410066  altura_do_degrau
    bcs.w   loc_2D9AC                               ; 2DD30  6500fc7a
    bra.w   loc_2DD54                               ; 2DD34  6000001e

; --------------------------------------------------------------------------------
sub_2DD38:
    move.b  #$e, $22(a6)                            ; 2DD38  1d7c000e0022  estado
    rts                                             ; 2DD3E  4e75

; --------------------------------------------------------------------------------
cauda_c_estado_14:
    clr.b   $7b(a6)                                 ; 2DD40  422e007b  vulnerabilidade
    clr.w   $0(a6)                                  ; 2DD44  426e0000  flags
    jsr     libera_paleta                           ; 2DD48  4eb90000400e  Libera a linha de paleta do objeto.
    jmp     oculta_sprite                           ; 2DD4E  4ef900004400
loc_2DD54:
    jsr     acelera_x                               ; 2DD54  4eb9000045c4  Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z                               ; 2DD5A  4eb9000045d8  Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade                               ; 2DD60  4eb900004626  Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao                         ; 2DD66  4eb90000458e  Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     colisao_cenario                         ; 2DD6C  4eb90000c42c  Compara com o mapa de alturas.
    jsr     ia_distancias                           ; 2DD72  4eb90000ca6e  Distancia ao quadrado ate cada jogador e escolha do alvo.
    jsr     script_com_caixa_salvando               ; 2DD78  4eb90000bd54  Salva a posicao base e cai em $BD66.
    jsr     sub_0ADB2                               ; 2DD7E  4eb90000adb2
    tst.b   d0                                      ; 2DD84  4a00
    beq.b   loc_2DD96                               ; 2DD86  670e
    cmpi.b  #$3, $22(a6)                            ; 2DD88  0c2e00030022  estado
    bne.b   loc_2DD96                               ; 2DD8E  6606
    move.b  #$1, $25(a6)                            ; 2DD90  1d7c00010025
loc_2DD96:
    jmp     desenha_base_centro                     ; 2DD96  4ef9000041fa
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 2DD9C
    dc.w    $4E71,$4E71,$4E71,$4E71,$2900,$1900,$2100,$1100; 2DDAC
    dc.w    $0D00,$1D00,$1500,$2500                     ; 2DDBC

tabela_2DDC4:            ; 2DDC4
    dc.l    sub_1C80A                                   ; [00] $1C80A
    dc.l    sub_1C828                                   ; [01] $1C828
    dc.l    sub_1DC2C                                   ; [02] $1DC2C
    dc.l    sub_1F006                                   ; [03] $1F006
    dc.l    sub_203FA                                   ; [04] $203FA
    dc.w    $0000,$0000,$0180,$0000,$FE80,$0000,$0000,$0000; 2DDD8
    dc.w    $0000,$FE80,$0110,$FEF0,$FEF0,$FEF0,$0000,$0000; 2DDE8
    dc.w    $0000,$0180,$0110,$0110,$FEF0,$0110,$0000,$0000; 2DDF8
    dc.w    $0000,$0000,$0000,$0000,$0000,$0000,$0000,$0000; 2DE08

tabela_de_estados_cauda_c:            ; 2DE18
    dc.l    cauda_c_estado_00                           ; [00] $2D4B8
    dc.l    cauda_c_estado_01                           ; [01] $2D510
    dc.l    cauda_c_estado_02                           ; [02] $2D816
    dc.l    cauda_c_estado_03                           ; [03] $2D880
    dc.l    cauda_c_estado_04                           ; [04] $2D908
    dc.l    cauda_c_estado_04                           ; [05] $2D908
    dc.l    cauda_c_estado_06                           ; [06] $2DBF0
    dc.l    cauda_c_estado_06                           ; [07] $2DBF0
    dc.l    cauda_c_estado_06                           ; [08] $2DBF0
    dc.l    cauda_c_estado_06                           ; [09] $2DBF0
    dc.l    cauda_c_estado_06                           ; [10] $2DBF0
    dc.l    cauda_c_estado_11                           ; [11] $2DB2A
    dc.l    cauda_c_estado_12                           ; [12] $2DC4C
    dc.l    cauda_c_estado_13                           ; [13] $2DC8C
    dc.l    cauda_c_estado_14                           ; [14] $2DD40
    dc.l    cauda_c_estado_15                           ; [15] $2DAD2
    dc.l    cauda_c_estado_15                           ; [16] $2DAD2
    dc.l    cauda_c_estado_15                           ; [17] $2DAD2
    dc.l    cauda_c_estado_15                           ; [18] $2DAD2
    dc.l    cauda_c_estado_15                           ; [19] $2DAD2
    dc.l    cauda_c_estado_15                           ; [20] $2DAD2
    dc.l    cauda_c_estado_15                           ; [21] $2DAD2
    dc.l    cauda_c_estado_15                           ; [22] $2DAD2
    dc.l    cauda_c_estado_15                           ; [23] $2DAD2
    dc.l    cauda_c_estado_24                           ; [24] $2D9E6
    dc.l    cauda_c_estado_25                           ; [25] $2DA6E
tabela_de_reacoes_cauda_c:            ; 2DE80
    dc.l    cauda_c_estado_26                           ; [00] $2DB9A
    dc.l    cauda_c_estado_26                           ; [01] $2DB9A
    dc.l    cauda_c_estado_26                           ; [02] $2DB9A
    dc.l    cauda_c_estado_26                           ; [03] $2DB9A
    dc.l    cauda_c_estado_26                           ; [04] $2DB9A
    dc.l    cauda_c_estado_26                           ; [05] $2DB9A
    dc.l    cauda_c_estado_32                           ; [06] $2DC02
tabela_de_alcance_dos_golpes_cauda_c:            ; 2DE9C
    dc.l    cauda_c_estado_33                           ; [00] $2E166
    dc.l    cauda_c_estado_33                           ; [01] $2E166
    dc.l    cauda_c_estado_33                           ; [02] $2E166
    dc.l    cauda_c_estado_33                           ; [03] $2E166
    dc.l    cauda_c_estado_33                           ; [04] $2E166
    dc.l    cauda_c_estado_33                           ; [05] $2E166
    dc.l    cauda_c_estado_33                           ; [06] $2E166
tabela_de_golpes_cauda_c:            ; 2DEB8
    dc.l    cauda_c_estado_40                           ; [00] $2DA98
    dc.l    cauda_c_estado_40                           ; [01] $2DA98
    dc.l    cauda_c_estado_40                           ; [02] $2DA98
    dc.l    cauda_c_estado_40                           ; [03] $2DA98
    dc.l    cauda_c_estado_40                           ; [04] $2DA98
    dc.l    cauda_c_estado_40                           ; [05] $2DA98
    dc.l    cauda_c_estado_40                           ; [06] $2DA98
    dc.w    $0000,$00FF,$0000,$0000                     ; 2DED4

script_2DEDC:                    ; 2DEDC  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur   1  flags 1  dx   -8  dy    0  quadro  191   caixa [-4, 20, -60, 0]
    dc.b    $01,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$BF
    dc.w    $83CF,$12EF,$0000,$00FF,$0000,$0000         ; 2DEEA

script_2DEF6:                    ; 2DEF6  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   6  flags 1  dx  -10  dy    6  quadro  181   caixa [-2, 22, -66, -6]
    ; dur   6  flags 1  dx   -7  dy    5  quadro  182   caixa [-5, 19, -65, -5]
    ; dur   6  flags 1  dx   -6  dy    2  quadro  183   caixa [-6, 18, -62, -2]
    ; dur   6  flags 1  dx   -7  dy    0  quadro  184   caixa [-5, 19, -60, 0]
    dc.b    $06,$01,$FF,$F6,$00,$06,$FE,$16,$BE,$FA,$00,$B5
    dc.b    $06,$01,$FF,$F9,$00,$05,$FB,$13,$BF,$FB,$00,$B6
    dc.b    $06,$01,$FF,$FA,$00,$02,$FA,$12,$C2,$FE,$00,$B7
    dc.b    $06,$01,$FF,$F9,$00,$00,$FB,$13,$C4,$00,$00,$B8
    dc.w    $83CC,$0FEF,$83CC,$0DF1,$83CC,$0DF4,$83CC,$0DF6; 2DF28
    dc.w    $0000,$00FF,$0000,$0000                     ; 2DF38

script_2DF40:                    ; 2DF40  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   6  flags 1  dx   -7  dy    0  quadro  184   caixa [-5, 19, -60, 0]
    ; dur   6  flags 1  dx   -6  dy    2  quadro  183   caixa [-6, 18, -62, -2]
    ; dur   6  flags 1  dx   -7  dy    5  quadro  182   caixa [-5, 19, -65, -5]
    ; dur   6  flags 1  dx  -10  dy    6  quadro  181   caixa [-2, 22, -66, -6]
    dc.b    $06,$01,$FF,$F9,$00,$00,$FB,$13,$C4,$00,$00,$B8
    dc.b    $06,$01,$FF,$FA,$00,$02,$FA,$12,$C2,$FE,$00,$B7
    dc.b    $06,$01,$FF,$F9,$00,$05,$FB,$13,$BF,$FB,$00,$B6
    dc.b    $06,$01,$FF,$F6,$00,$06,$FE,$16,$BE,$FA,$00,$B5
    dc.w    $83CC,$0DF6,$83CC,$0DF4,$83CC,$0DF1,$83CC,$0FEF; 2DF72
    dc.w    $0000,$00FF,$0000,$0000                     ; 2DF82

script_2DF8A:                    ; 2DF8A  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   4  flags 1  dx  -10  dy    6  quadro  181   caixa [10, 10, 34, 34]
    ; dur   4  flags 1  dx   -7  dy    5  quadro  182   caixa [7, 7, 35, 35]
    ; dur   4  flags 1  dx   -6  dy    2  quadro  183   caixa [6, 6, 38, 38]
    ; dur   4  flags 1  dx   -7  dy    0  quadro  184   caixa [7, 7, 40, 40]
    dc.b    $04,$01,$FF,$F6,$00,$06,$0A,$0A,$22,$22,$00,$B5
    dc.b    $04,$01,$FF,$F9,$00,$05,$07,$07,$23,$23,$00,$B6
    dc.b    $04,$01,$FF,$FA,$00,$02,$06,$06,$26,$26,$00,$B7
    dc.b    $04,$01,$FF,$F9,$00,$00,$07,$07,$28,$28,$00,$B8
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2DFBC

script_2DFC6:                    ; 2DFC6  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   6  flags 1  dx   -5  dy    3  quadro  185   caixa [-7, 17, -63, -3]
    ; dur   6  flags 1  dx   -7  dy    4  quadro  186   caixa [-5, 19, -64, -4]
    ; dur   6  flags 1  dx   -3  dy    4  quadro  187   caixa [-9, 15, -64, -4]
    ; dur   6  flags 1  dx   -6  dy    4  quadro  188   caixa [-6, 18, -64, -4]
    dc.b    $06,$01,$FF,$FB,$00,$03,$F9,$11,$C1,$FD,$00,$B9
    dc.b    $06,$01,$FF,$F9,$00,$04,$FB,$13,$C0,$FC,$00,$BA
    dc.b    $06,$01,$FF,$FD,$00,$04,$F7,$0F,$C0,$FC,$00,$BB
    dc.b    $06,$01,$FF,$FA,$00,$04,$FA,$12,$C0,$FC,$00,$BC
    dc.w    $83CD,$07F1,$83CD,$09F1,$83CD,$06F0,$83CD,$08F1; 2DFF8
    dc.w    $0000,$00FF,$0000,$0000                     ; 2E008

script_2E010:                    ; 2E010  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   6  flags 1  dx   -6  dy    4  quadro  188   caixa [-6, 18, -64, -4]
    ; dur   6  flags 1  dx   -3  dy    4  quadro  187   caixa [-9, 15, -64, -4]
    ; dur   6  flags 1  dx   -7  dy    4  quadro  186   caixa [-5, 19, -64, -4]
    ; dur   6  flags 1  dx   -5  dy    3  quadro  185   caixa [-7, 17, -63, -3]
    dc.b    $06,$01,$FF,$FA,$00,$04,$FA,$12,$C0,$FC,$00,$BC
    dc.b    $06,$01,$FF,$FD,$00,$04,$F7,$0F,$C0,$FC,$00,$BB
    dc.b    $06,$01,$FF,$F9,$00,$04,$FB,$13,$C0,$FC,$00,$BA
    dc.b    $06,$01,$FF,$FB,$00,$03,$F9,$11,$C1,$FD,$00,$B9
    dc.w    $83CD,$08F1,$83CD,$06F0,$83CD,$09F1,$83CD,$07F1; 2E042
    dc.w    $0000,$00FF,$0000,$0000                     ; 2E052

script_2E05A:                    ; 2E05A  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   4  flags 1  dx   -5  dy    3  quadro  185   caixa [5, 5, 37, 37]
    ; dur   4  flags 1  dx   -7  dy    4  quadro  186   caixa [7, 7, 36, 36]
    ; dur   4  flags 1  dx   -3  dy    4  quadro  187   caixa [3, 3, 36, 36]
    ; dur   4  flags 1  dx   -6  dy    4  quadro  188   caixa [6, 6, 36, 36]
    dc.b    $04,$01,$FF,$FB,$00,$03,$05,$05,$25,$25,$00,$B9
    dc.b    $04,$01,$FF,$F9,$00,$04,$07,$07,$24,$24,$00,$BA
    dc.b    $04,$01,$FF,$FD,$00,$04,$03,$03,$24,$24,$00,$BB
    dc.b    $04,$01,$FF,$FA,$00,$04,$06,$06,$24,$24,$00,$BC
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2E08C

script_2E096:                    ; 2E096  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   6  flags 1  dx   -8  dy    0  quadro  189   caixa [-4, 20, -60, 0]
    ; dur   6  flags 1  dx   -8  dy    0  quadro  194   caixa [-4, 20, -60, 0]
    ; dur   6  flags 1  dx   -8  dy    0  quadro  190   caixa [-4, 20, -60, 0]
    ; dur   6  flags 1  dx   -8  dy    0  quadro  195   caixa [-4, 20, -60, 0]
    dc.b    $06,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$BD
    dc.b    $06,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$C2
    dc.b    $06,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$BE
    dc.b    $06,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$C3
    dc.w    $83CF,$12F3,$83CF,$11F2,$83CF,$11F3,$83CF,$11F2; 2E0C8
    dc.w    $0000,$00FF,$0000,$0000                     ; 2E0D8

script_2E0E0:                    ; 2E0E0  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   4  flags 1  dx   -8  dy    0  quadro  189   caixa [-4, 20, -60, 0]
    ; dur   4  flags 1  dx   -8  dy    0  quadro  194   caixa [-4, 20, -60, 0]
    ; dur   4  flags 1  dx   -8  dy    0  quadro  190   caixa [-4, 20, -60, 0]
    ; dur   4  flags 1  dx   -8  dy    0  quadro  195   caixa [-4, 20, -60, 0]
    dc.b    $04,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$BD
    dc.b    $04,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$C2
    dc.b    $04,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$BE
    dc.b    $04,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$C3
    dc.w    $83CF,$11F0,$83CF,$12EF,$83CF,$11F0,$83CF,$12EF; 2E112
    dc.w    $0000,$00FF,$0000,$0000                     ; 2E122

script_2E12A:                    ; 2E12A  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   4  flags 1  dx   -8  dy    0  quadro  189   caixa [8, 8, 40, 40]
    ; dur   4  flags 1  dx   -8  dy    0  quadro  194   caixa [8, 8, 40, 40]
    ; dur   4  flags 1  dx   -8  dy    0  quadro  190   caixa [8, 8, 40, 40]
    ; dur   4  flags 1  dx   -8  dy    0  quadro  195   caixa [8, 8, 40, 40]
    dc.b    $04,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$BD
    dc.b    $04,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$C2
    dc.b    $04,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$BE
    dc.b    $04,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$C3
    dc.w    $FFFF,$0508,$0005,$F828,$F8FE               ; 2E15C

cauda_c_estado_33:                    ; 2E166  script de 12 bytes por passo, 13 passos
    dc.w    13
    ; dur   8  flags 1  dx   -8  dy    0  quadro  191   caixa [-4, 20, -60, 0]
    ; dur   8  flags 1  dx   -8  dy    0  quadro  191   caixa [-4, 20, -60, 0]
    ; dur   4  flags 1  dx  -14  dy    0  quadro  196   caixa [2, 26, -60, 0]
    ; dur   4  flags 1  dx   -6  dy    0  quadro  197   caixa [-6, 18, -60, 0]
    ; dur   4  flags 1  dx    8  dy    0  quadro  198   caixa [-20, 4, -60, 0]
    ; dur   1  flags 1  dx   20  dy    0  quadro  199   caixa [-32, -8, -60, 0]
    ; dur   3  flags 1  dx   20  dy    0  quadro  199   caixa [-32, -8, -60, 0]
    ; dur   8  flags 0  dx    8  dy    0  quadro  191   caixa [-20, 4, -60, 0]
    ; dur   4  flags 0  dx   14  dy    0  quadro  196   caixa [-26, -2, -60, 0]
    ; dur   4  flags 0  dx    6  dy    0  quadro  197   caixa [-18, 6, -60, 0]
    ; dur   4  flags 0  dx   -8  dy    0  quadro  198   caixa [-4, 20, -60, 0]
    ; dur   4  flags 0  dx  -20  dy    0  quadro  199   caixa [8, 32, -60, 0]
    ; dur   8  flags 1  dx   -8  dy    0  quadro  191   caixa [-4, 20, -60, 0]
    dc.b    $08,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$BF
    dc.b    $08,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$BF
    dc.b    $04,$01,$FF,$F2,$00,$00,$02,$1A,$C4,$00,$00,$C4
    dc.b    $04,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$00,$C5
    dc.b    $04,$01,$00,$08,$00,$00,$EC,$04,$C4,$00,$00,$C6
    dc.b    $01,$01,$00,$14,$00,$00,$E0,$F8,$C4,$00,$00,$C7
    dc.b    $03,$01,$00,$14,$00,$00,$E0,$F8,$C4,$00,$00,$C7
    dc.b    $08,$00,$00,$08,$00,$00,$EC,$04,$C4,$00,$00,$BF
    dc.b    $04,$00,$00,$0E,$00,$00,$E6,$FE,$C4,$00,$00,$C4
    dc.b    $04,$00,$00,$06,$00,$00,$EE,$06,$C4,$00,$00,$C5
    dc.b    $04,$00,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$C6
    dc.b    $04,$00,$FF,$EC,$00,$00,$08,$20,$C4,$00,$00,$C7
    dc.b    $08,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$BF
    dc.w    $83CF,$12EF,$83CF,$12EF,$83CD,$10F2,$03CD,$05F2; 2E204
    dc.w    $03CF,$F2F0,$03CF,$E2EF,$03CF,$E2EF,$03CF,$EEEF; 2E214
    dc.w    $83CD,$F0F2,$83CD,$FBF2,$83CF,$0EF0,$83CF,$1EEF; 2E224
    dc.w    $83CF,$12EF,$0504,$0000,$102E,$E0F8         ; 2E234

script_2E240:                    ; 2E240  script de 12 bytes por passo, 2 passos
    dc.w    2
    ; dur 255  flags 1  dx  -20  dy    0  quadro  202   caixa [8, 32, -60, 0]
    ; dur   8  flags 1  dx    0  dy   12  quadro  200   caixa [-12, 12, -72, -12]
    dc.b    $FF,$01,$FF,$EC,$00,$00,$08,$20,$C4,$00,$00,$CA
    dc.b    $08,$01,$00,$00,$00,$0C,$F4,$0C,$B8,$F4,$00,$C8
    dc.w    $83CE,$0BF7,$83CE,$01EB,$0000,$00FF,$0000,$0000; 2E25A

script_2E26A:                    ; 2E26A  script de 12 bytes por passo, 5 passos
    dc.w    5
    ; dur   4  flags 1  dx    0  dy    0  quadro  200   caixa [-12, 12, -60, 0]
    ; dur   2  flags 1  dx    0  dy    0  quadro  200   caixa [-12, 12, -60, 0]
    ; dur  60  flags 1  dx    6  dy    4  quadro  201   caixa [-18, 6, -64, -4]
    ; dur  60  flags 1  dx    6  dy    4  quadro  201   caixa [-18, 6, -64, -4]
    ; dur   2  flags 1  dx    0  dy    0  quadro  200   caixa [-12, 12, -60, 0]
    dc.b    $04,$01,$00,$00,$00,$00,$F4,$0C,$C4,$00,$00,$C8
    dc.b    $02,$01,$00,$00,$00,$00,$F4,$0C,$C4,$00,$00,$C8
    dc.b    $3C,$01,$00,$06,$00,$04,$EE,$06,$C0,$FC,$00,$C9
    dc.b    $3C,$01,$00,$06,$00,$04,$EE,$06,$C0,$FC,$00,$C9
    dc.b    $02,$01,$00,$00,$00,$00,$F4,$0C,$C4,$00,$00,$C8
    dc.w    $83CE,$01EB,$83CE,$01EB,$83CE,$FCDE,$83CE,$FCDE; 2E2A8
    dc.w    $83CE,$01EB,$0000,$00FF,$0000,$0000         ; 2E2B8

script_2E2C4:                    ; 2E2C4  script de 12 bytes por passo, 5 passos
    dc.w    5
    ; dur   4  flags 1  dx    0  dy    0  quadro  200   caixa [-12, 12, -60, 0]
    ; dur   2  flags 1  dx    0  dy    0  quadro  200   caixa [-12, 12, -60, 0]
    ; dur  60  flags 1  dx    6  dy    4  quadro  201   caixa [-18, 6, -64, -4]
    ; dur  60  flags 1  dx    6  dy    4  quadro  201   caixa [-18, 6, -64, -4]
    ; dur   2  flags 1  dx    0  dy    0  quadro  200   caixa [-12, 12, -60, 0]
    dc.b    $04,$01,$00,$00,$00,$00,$F4,$0C,$C4,$00,$00,$C8
    dc.b    $02,$01,$00,$00,$00,$00,$F4,$0C,$C4,$00,$00,$C8
    dc.b    $3C,$01,$00,$06,$00,$04,$EE,$06,$C0,$FC,$00,$C9
    dc.b    $3C,$01,$00,$06,$00,$04,$EE,$06,$C0,$FC,$00,$C9
    dc.b    $02,$01,$00,$00,$00,$00,$F4,$0C,$C4,$00,$00,$C8
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2E302

script_2E30C:                    ; 2E30C  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur  30  flags 1  dx   -8  dy    0  quadro  191   caixa [8, 8, 40, 40]
    ; dur   4  flags 1  dx   -8  dy    0  quadro  191   caixa [8, 8, 40, 40]
    ; dur   4  flags 1  dx   -8  dy    0  quadro  192   caixa [8, 8, 40, 40]
    ; dur   4  flags 1  dx   -8  dy    0  quadro  193   caixa [8, 8, 40, 40]
    ; dur   8  flags 1  dx   -8  dy    0  quadro  193   caixa [8, 8, 40, 40]
    ; dur  12  flags 1  dx   -8  dy    0  quadro  192   caixa [8, 8, 40, 40]
    dc.b    $1E,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$BF
    dc.b    $04,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$BF
    dc.b    $04,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$C0
    dc.b    $04,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$C1
    dc.b    $08,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$C1
    dc.b    $0C,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$C0
    dc.w    $8000,$0000,$83CF,$12EF,$8000,$0000,$8000,$0000; 2E356
    dc.w    $8000,$0000,$8000,$0000,$0000,$00FF,$0000,$0000; 2E366

script_2E376:                    ; 2E376  script de 12 bytes por passo, 3 passos
    dc.w    3
    ; dur  10  flags 1  dx  -10  dy    6  quadro  181   caixa [-2, 22, -66, -6]
    ; dur   8  flags 1  dx   -4  dy    0  quadro  203   caixa [4, 4, 40, 40]
    ; dur   8  flags 1  dx   -4  dy    0  quadro  203   caixa [4, 4, 40, 40]
    dc.b    $0A,$01,$FF,$F6,$00,$06,$FE,$16,$BE,$FA,$00,$B5
    dc.b    $08,$01,$FF,$FC,$00,$00,$04,$04,$28,$28,$00,$CB
    dc.b    $08,$01,$FF,$FC,$00,$00,$04,$04,$28,$28,$00,$CB
    dc.w    $83CC,$0FEF,$83D0,$FD00,$83D1,$0700,$0000,$00FF; 2E39C
    dc.w    $0000,$0000                                 ; 2E3AC

script_2E3B0:                    ; 2E3B0  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur  12  flags 1  dx   -4  dy    0  quadro  203   caixa [4, 4, 40, 40]
    dc.b    $0C,$01,$FF,$FC,$00,$00,$04,$04,$28,$28,$00,$CB
    dc.w    $FFFF,$4E71,$4E71                           ; 2E3BE
