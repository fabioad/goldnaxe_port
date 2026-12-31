; ====================================================================================================
; Golden Axe (Sega System 16B) - Dragao vermelho (bola de fogo): livre e com cada inimigo montado
; ROM do 68000: $31788 a $34C8F
; A6 = objeto em execucao; campos e variaveis identificados aparecem nos comentarios.
; ====================================================================================================

; --------------------------------------------------------------------------------
sub_31788:
    bsr.w   cria_objeto_317B8                       ; 31788  6100002e
    move.b  #$ff, $5c(a6)                           ; 3178C  1d7c00ff005c
    move.b  #$c, $22(a6)                            ; 31792  1d7c000c0022  estado
    move.w  #$708, d0                               ; 31798  303c0708
    sub.w   $74(a6), d0                             ; 3179C  906e0074  parametro_de_aparicao
    move.w  d0, $26(a6)                             ; 317A0  3d400026  temporizador
    clr.w   $74(a6)                                 ; 317A4  426e0074  parametro_de_aparicao
    bset.b  #$2, $80(a6)                            ; 317A8  08ee00020080  objeto_acoplado
    lea.l   $32adc(pc), a0                          ; 317AE  41fa132c  script_32ADC
    move.l  a0, $28(a6)                             ; 317B2  2d480028  script
    rts                                             ; 317B6  4e75

; --------------------------------------------------------------------------------
cria_objeto_317B8:
    moveq   #$1b, d0                                ; 317B8  701b
    move.b  #$8, $f0(a6)                            ; 317BA  1d7c000800f0  acoplado.energia
    bsr.b   sub_31812                               ; 317C0  6150
    move.b  #$0, $bf(a6)                            ; 317C2  1d7c000000bf  acoplado.variante
    rts                                             ; 317C8  4e75

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_317CA:
    moveq   #$18, d0                                ; 317CA  7018
    move.b  #$10, $f0(a6)                           ; 317CC  1d7c001000f0  acoplado.energia
    bsr.b   sub_31812                               ; 317D2  613e
    move.b  #$1, $bf(a6)                            ; 317D4  1d7c000100bf  acoplado.variante
    rts                                             ; 317DA  4e75

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_317DC:
    moveq   #$1d, d0                                ; 317DC  701d
    move.b  #$10, $f0(a6)                           ; 317DE  1d7c001000f0  acoplado.energia
    bsr.b   sub_31812                               ; 317E4  612c
    move.b  #$2, $bf(a6)                            ; 317E6  1d7c000200bf  acoplado.variante
    rts                                             ; 317EC  4e75

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_317EE:
    moveq   #$1a, d0                                ; 317EE  701a
    move.b  #$10, $f0(a6)                           ; 317F0  1d7c001000f0  acoplado.energia
    bsr.b   sub_31812                               ; 317F6  611a
    move.b  #$3, $bf(a6)                            ; 317F8  1d7c000300bf  acoplado.variante
    rts                                             ; 317FE  4e75

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_31800:
    moveq   #$0, d0                                 ; 31800  7000
    move.b  #$18, $f0(a6)                           ; 31802  1d7c001800f0  acoplado.energia
    bsr.b   sub_31812                               ; 31808  6108
    move.b  #$4, $bf(a6)                            ; 3180A  1d7c000400bf  acoplado.variante
    rts                                             ; 31810  4e75

; --------------------------------------------------------------------------------
sub_31812:
    move.w  d0, -(a7)                               ; 31812  3f00
    lea.l   $318da(pc), a0                          ; 31814  41fa00c4  dragao_vermelho_a
    move.l  a0, $2(a6)                              ; 31818  2d480002  manipulador
    lea.l   $32678(pc), a0                          ; 3181C  41fa0e5a  script_32678
    move.l  a0, $28(a6)                             ; 31820  2d480028  script
    move.w  #$f40c, $52(a6)                         ; 31824  3d7cf40c0052
    move.b  #$44, $b(a6)                            ; 3182A  1d7c0044000b  paleta
    move.b  #$1, $24(a6)                            ; 31830  1d7c00010024  duracao_do_passo
    move.b  #$20, $70(a6)                           ; 31836  1d7c00200070  energia
    move.b  #$10, $73(a6)                           ; 3183C  1d7c00100073  golpes_que_da
    move.b  #$30, $72(a6)                           ; 31842  1d7c00300072  golpes_que_recebe
    jsr     aloca_paleta                            ; 31848  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    jsr     sub_0C174                               ; 3184E  4eb90000c174
    move.w  (a7)+, d0                               ; 31854  301f
    jmp     monta_cavaleiro                         ; 31856  4ef90000af12

; --------------------------------------------------------------------------------
sub_3185C:
    move.l  a6, -(a7)                               ; 3185C  2f0e
    jsr     sub_0C18E                               ; 3185E  4eb90000c18e
    bcc.b   loc_318D6                               ; 31864  6470
    movea.l (a7), a5                                ; 31866  2a57
    lea.l   $318da(pc), a0                          ; 31868  41fa0070  dragao_vermelho_a
    move.l  a0, $2(a6)                              ; 3186C  2d480002  manipulador
    lea.l   $32678(pc), a0                          ; 31870  41fa0e06  script_32678
    move.l  a0, $28(a6)                             ; 31874  2d480028  script
    move.w  #$f40c, $52(a6)                         ; 31878  3d7cf40c0052
    move.b  #$44, $b(a6)                            ; 3187E  1d7c0044000b  paleta
    move.b  #$1, $24(a6)                            ; 31884  1d7c00010024  duracao_do_passo
    move.b  #$20, $70(a6)                           ; 3188A  1d7c00200070  energia
    move.b  #$10, $73(a6)                           ; 31890  1d7c00100073  golpes_que_da
    move.b  #$30, $72(a6)                           ; 31896  1d7c00300072  golpes_que_recebe
    move.w  $10(a5), $2c(a6)                        ; 3189C  3d6d0010002c  x_base
    move.w  $14(a5), $30(a6)                        ; 318A2  3d6d00140030  z_base
    move.w  $18(a5), $34(a6)                        ; 318A8  3d6d00180034  y_base
    move.b  $c(a5), $c(a6)                          ; 318AE  1d6d000c000c  direcao(b7)/costas(b4)
    move.b  $65(a5), $65(a6)                        ; 318B4  1d6d00650065
    addq.b  #$1, $65(a6)                            ; 318BA  522e0065
    move.w  #$690, $26(a6)                          ; 318BE  3d7c06900026  temporizador
    bsr.w   sub_322F0                               ; 318C4  61000a2a
    jsr     aloca_paleta                            ; 318C8  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    moveq   #$18, d0                                ; 318CE  7018
    jsr     monta_cavaleiro                         ; 318D0  4eb90000af12  Mostra o cavaleiro sobre a montaria.
loc_318D6:
    movea.l (a7)+, a6                               ; 318D6  2c5f
    rts                                             ; 318D8  4e75

; --------------------------------------------------------------------------------
; Manipulador de objeto.
dragao_vermelho_a:
    tst.b   $ec9f.w                                 ; 318DA  4a38ec9f  magia_em_curso
    beq.b   loc_318E6                               ; 318DE  6706
    jmp     sub_0A8A0                               ; 318E0  4ef90000a8a0
loc_318E6:
    tst.b   $64(a6)                                 ; 318E6  4a2e0064  espera
    beq.b   loc_31908                               ; 318EA  671c
    subq.b  #$1, $64(a6)                            ; 318EC  532e0064  espera
    move.b  $58(a6), d0                             ; 318F0  102e0058  colisao
    andi.b  #$c0, d0                                ; 318F4  020000c0
    bne.b   loc_31908                               ; 318F8  660e
    cmpi.b  #$8, $64(a6)                            ; 318FA  0c2e00080064  espera
    bcs.b   loc_31908                               ; 31900  6506
    move.b  #$7, $64(a6)                            ; 31902  1d7c00070064  espera
loc_31908:
    bclr.b  #$2, $0(a6)                             ; 31908  08ae00020000  flags
    beq.b   loc_31924                               ; 3190E  6714
    jmp     sub_0CBDE                               ; 31910  4ef90000cbde

; --------------------------------------------------------------------------------
sub_31916:
    bsr.w   sub_3228A                               ; 31916  61000972
    move.b  $8b(a6), d0                             ; 3191A  102e008b  acoplado.paleta
    jsr     monta_cavaleiro                         ; 3191E  4eb90000af12  Mostra o cavaleiro sobre a montaria.
loc_31924:
    jsr     restaura_posicao                        ; 31924  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    jsr     ia_sorteia_temperamento                 ; 3192A  4eb900018c76  A cada 128 quadros troca +$3D.
    addq.w  #$1, $26(a6)                            ; 31930  526e0026  temporizador
    bclr.b  #$7, $d(a6)                             ; 31934  08ae0007000d
    tst.b   $79(a6)                                 ; 3193A  4a2e0079  golpe_recebido
    beq.b   loc_31966                               ; 3193E  6726
    tst.b   $7b(a6)                                 ; 31940  4a2e007b  vulnerabilidade
    bpl.b   loc_31950                               ; 31944  6a0a
    clr.b   $79(a6)                                 ; 31946  422e0079  golpe_recebido
    clr.b   $7a(a6)                                 ; 3194A  422e007a
    bra.b   loc_31966                               ; 3194E  6016
loc_31950:
    lea.l   $3261c(pc), a0                          ; 31950  41fa0cca  tabela_3261C
    moveq   #$0, d0                                 ; 31954  7000
    move.b  $79(a6), d0                             ; 31956  102e0079  golpe_recebido
    subq.w  #$1, d0                                 ; 3195A  5340
    add.w   d0, d0                                  ; 3195C  d040
    add.w   d0, d0                                  ; 3195E  d040
    movea.l (a0, d0.w), a0                          ; 31960  20700000
    jsr     (a0)                                    ; 31964  4e90
loc_31966:
    btst.b  #$3, $0(a6)                             ; 31966  082e00030000  flags
    bne.b   loc_319AA                               ; 3196C  663c
    cmpi.b  #$c, $22(a6)                            ; 3196E  0c2e000c0022  estado
    bne.b   loc_3197A                               ; 31974  6604
    addq.w  #$8, $26(a6)                            ; 31976  506e0026  temporizador
loc_3197A:
    cmpi.b  #$d, $22(a6)                            ; 3197A  0c2e000d0022  estado
    beq.b   loc_319A6                               ; 31980  6724
    cmpi.b  #$e, $22(a6)                            ; 31982  0c2e000e0022  estado
    beq.b   loc_319AA                               ; 31988  6720
    cmpi.w  #$1500, $54(a6)                         ; 3198A  0c6e15000054  altura_do_chao
    bcs.b   loc_319AA                               ; 31990  6518
    cmpi.w  #$1400, $18(a6)                         ; 31992  0c6e14000018  y
    bcs.b   loc_319AA                               ; 31998  6510
    subq.w  #$1, $ed5a.w                            ; 3199A  5378ed5a  inimigos_vivos
    moveq   #$2, d1                                 ; 3199E  7202
    jsr     ia_perde_registro                       ; 319A0  4eb9000195b2  Libera o registro e conta a derrota.
loc_319A6:
    bsr.w   sub_324D4                               ; 319A6  61000b2c
loc_319AA:
    moveq   #$0, d6                                 ; 319AA  7c00
    moveq   #$0, d7                                 ; 319AC  7e00
    movea.w $38(a6), a4                             ; 319AE  386e0038  registro_de_ia
    lea.l   $325b4(pc), a0                          ; 319B2  41fa0c00  tabela_de_estados_vermelho_a
    moveq   #$0, d0                                 ; 319B6  7000
    move.b  $22(a6), d0                             ; 319B8  102e0022  estado
    add.w   d0, d0                                  ; 319BC  d040
    add.w   d0, d0                                  ; 319BE  d040
    movea.l (a0, d0.w), a0                          ; 319C0  20700000
    jmp     (a0)                                    ; 319C4  4ed0
loc_319C6:
    move.b  #$0, $22(a6)                            ; 319C6  1d7c00000022  estado
    lea.l   $32678(pc), a0                          ; 319CC  41fa0caa  script_32678
    move.l  a0, $28(a6)                             ; 319D0  2d480028  script
    clr.b   $23(a6)                                 ; 319D4  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 319D8  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 319DE  7000
    move.w  d0, $40(a6)                             ; 319E0  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 319E4  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 319E8  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 319EC  3d40004a  alvo_vel_z

; --------------------------------------------------------------------------------
vermelho_a_estado_00:
    tst.w   $74(a6)                                 ; 319F0  4a6e0074  parametro_de_aparicao
    beq.b   loc_31A1C                               ; 319F4  6726
    cmpi.w  #$1000, $74(a6)                         ; 319F6  0c6e10000074  parametro_de_aparicao
    bcs.b   loc_31A10                               ; 319FC  6512
    move.w  $74(a6), d0                             ; 319FE  302e0074  parametro_de_aparicao
    andi.w  #$f, d0                                 ; 31A02  0240000f
    cmp.w   $ed5a.w, d0                             ; 31A06  b078ed5a  inimigos_vivos
    bcc.b   loc_31A18                               ; 31A0A  640c
    bra.w   loc_324F0                               ; 31A0C  60000ae2
loc_31A10:
    subq.w  #$1, $74(a6)                            ; 31A10  536e0074  parametro_de_aparicao
    bra.w   loc_324F0                               ; 31A14  60000ada
loc_31A18:
    clr.w   $74(a6)                                 ; 31A18  426e0074  parametro_de_aparicao
loc_31A1C:
    bsr.w   vermelho_a_estado_25                    ; 31A1C  6100058c
    tst.w   d3                                      ; 31A20  4a43
    bpl.w   loc_31FC6                               ; 31A22  6a0005a2
    tst.b   $1(a4)                                  ; 31A26  4a2c0001
    beq.w   loc_324F0                               ; 31A2A  67000ac4
loc_31A2E:
    move.b  #$1, $22(a6)                            ; 31A2E  1d7c00010022  estado
    clr.b   $23(a6)                                 ; 31A34  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 31A38  1d7c00010024  duracao_do_passo
    moveq   #$20, d0                                ; 31A3E  7020
    move.w  d0, $42(a6)                             ; 31A40  3d400042  acel_x
    move.w  d0, $48(a6)                             ; 31A44  3d400048  acel_z

; --------------------------------------------------------------------------------
vermelho_a_estado_01:
    bsr.w   vermelho_a_estado_25                    ; 31A48  61000560
    tst.w   d3                                      ; 31A4C  4a43
    bpl.w   loc_31FC6                               ; 31A4E  6a000576
    cmpi.b  #$1, $24(a6)                            ; 31A52  0c2e00010024  duracao_do_passo
    bne.w   loc_324F0                               ; 31A58  66000a96
    tst.b   $1(a4)                                  ; 31A5C  4a2c0001
    beq.w   loc_319C6                               ; 31A60  6700ff64
    move.b  $8(a6), d0                              ; 31A64  102e0008  numero_do_slot
    lea.l   $c000.w, a5                             ; 31A68  4bf8c000  objetos
    move.w  #$ffc0, d7                              ; 31A6C  3e3cffc0
    cmp.b   $ed5c.w, d0                             ; 31A70  b038ed5c  vaga_p1_esquerda
    beq.w   loc_31B28                               ; 31A74  670000b2
    move.w  #$40, d7                                ; 31A78  3e3c0040
    cmp.b   $ed5d.w, d0                             ; 31A7C  b038ed5d  vaga_p1_direita
    beq.w   loc_31B28                               ; 31A80  670000a6
    lea.l   $c200.w, a5                             ; 31A84  4bf8c200  objeto_jogador2
    move.w  #$ffc0, d7                              ; 31A88  3e3cffc0
    cmp.b   $ed5e.w, d0                             ; 31A8C  b038ed5e  vaga_p2_esquerda
    beq.w   loc_31B28                               ; 31A90  67000096
    move.w  #$40, d7                                ; 31A94  3e3c0040
    cmp.b   $ed5f.w, d0                             ; 31A98  b038ed5f  vaga_p2_direita
    beq.w   loc_31B28                               ; 31A9C  6700008a
    moveq   #$0, d7                                 ; 31AA0  7e00
    move.w  #$2, d0                                 ; 31AA2  303c0002
    move.w  #$6, d3                                 ; 31AA6  363c0006
    lea.l   $ed5c.w, a0                             ; 31AAA  41f8ed5c  vaga_p1_esquerda
    lea.l   $c200.w, a3                             ; 31AAE  47f8c200  objeto_jogador2
    lea.l   $c000.w, a5                             ; 31AB2  4bf8c000  objetos
    cmpi.b  #$2, $1(a4)                             ; 31AB6  0c2c00020001
    beq.b   loc_31AD2                               ; 31ABC  6714
    move.w  #$6, d0                                 ; 31ABE  303c0006
    move.w  #$2, d3                                 ; 31AC2  363c0002
    lea.l   $ed5e.w, a0                             ; 31AC6  41f8ed5e  vaga_p2_esquerda
    lea.l   $c000.w, a3                             ; 31ACA  47f8c000  objetos
    lea.l   $c200.w, a5                             ; 31ACE  4bf8c200  objeto_jogador2
loc_31AD2:
    tst.w   (a4, d0.w)                              ; 31AD2  4a740000
    bmi.b   loc_31AE0                               ; 31AD6  6b08
    tst.b   (a0)+                                   ; 31AD8  4a18
    beq.b   loc_31B28                               ; 31ADA  674c
    tst.b   (a0)+                                   ; 31ADC  4a18
    beq.b   loc_31B28                               ; 31ADE  6748
loc_31AE0:
    movea.l a3, a5                                  ; 31AE0  2a4b
    move.w  $2c(a5), d1                             ; 31AE2  322d002c
    sub.w   $2c(a6), d1                             ; 31AE6  926e002c  x_base
    move.w  $30(a5), d2                             ; 31AEA  342d0030
    sub.w   $30(a6), d2                             ; 31AEE  946e0030  z_base
    move.l  (a4, d3.w), d0                          ; 31AF2  20343000
    lea.l   $32550(pc), a1                          ; 31AF6  43fa0a58
    moveq   #$0, d3                                 ; 31AFA  7600
    move.b  $3d(a6), d3                             ; 31AFC  162e003d  temperamento
    add.w   d3, d3                                  ; 31B00  d643
    add.b   $8(a6), d3                              ; 31B02  d62e0008  numero_do_slot
    andi.w  #$e, d3                                 ; 31B06  0243000e
    move.w  (a1, d3.w), d3                          ; 31B0A  36313000
    sub.l   d0, d3                                  ; 31B0E  9680
    bcs.b   loc_31B7C                               ; 31B10  656a
    neg.w   d1                                      ; 31B12  4441
    neg.w   d2                                      ; 31B14  4442
    cmpi.w  #$200, d3                               ; 31B16  0c430200
    bcc.b   loc_31B7C                               ; 31B1A  6460
    clr.w   $44(a6)                                 ; 31B1C  426e0044  alvo_vel_x
    clr.w   $4a(a6)                                 ; 31B20  426e004a  alvo_vel_z
    bra.w   loc_31C1C                               ; 31B24  600000f6
loc_31B28:
    move.w  $2c(a5), d1                             ; 31B28  322d002c
    add.w   d7, d1                                  ; 31B2C  d247
    sub.w   $2c(a6), d1                             ; 31B2E  926e002c  x_base
    move.w  $30(a5), d2                             ; 31B32  342d0030
    sub.w   $30(a6), d2                             ; 31B36  946e0030  z_base
    move.w  d2, d3                                  ; 31B3A  3602
    bpl.b   loc_31B40                               ; 31B3C  6a02
    neg.w   d3                                      ; 31B3E  4443
loc_31B40:
    cmpi.w  #$3, d3                                 ; 31B40  0c430003
    bcc.b   loc_31B7C                               ; 31B44  6436
    tst.w   d7                                      ; 31B46  4a47
    beq.b   loc_31B7C                               ; 31B48  6732
    bpl.b   loc_31B52                               ; 31B4A  6a06
    move.w  d1, d3                                  ; 31B4C  3601
    bmi.b   loc_31B7C                               ; 31B4E  6b2c
    bra.b   loc_31B58                               ; 31B50  6006
loc_31B52:
    move.w  d1, d3                                  ; 31B52  3601
    bpl.b   loc_31B7C                               ; 31B54  6a26
    neg.w   d3                                      ; 31B56  4443
loc_31B58:
    cmpi.w  #$10, d3                                ; 31B58  0c430010
    bcs.b   loc_31B7C                               ; 31B5C  651e
    tst.b   $64(a6)                                 ; 31B5E  4a2e0064  espera
    bne.b   loc_31B7C                               ; 31B62  6618
    move.w  $ed32.w, d4                             ; 31B64  3838ed32  camera_x
    addi.w  #$a0, d4                                ; 31B68  064400a0
    sub.w   $2c(a6), d4                             ; 31B6C  986e002c  x_base
    bpl.b   loc_31B74                               ; 31B70  6a02
    neg.w   d4                                      ; 31B72  4444
loc_31B74:
    cmpi.w  #$a0, d4                                ; 31B74  0c4400a0
    bcs.w   loc_31CF8                               ; 31B78  6500017e
loc_31B7C:
    moveq   #$0, d6                                 ; 31B7C  7c00
    tst.w   d7                                      ; 31B7E  4a47
    bmi.b   loc_31B88                               ; 31B80  6b06
    bne.b   loc_31B94                               ; 31B82  6610
    tst.w   d1                                      ; 31B84  4a41
    bpl.b   loc_31B94                               ; 31B86  6a0c
loc_31B88:
    bsr.b   sub_31BA4                               ; 31B88  611a
    tst.w   d0                                      ; 31B8A  4a40
    bmi.w   loc_31CE2                               ; 31B8C  6b000154
    bra.w   loc_31C1C                               ; 31B90  6000008a
loc_31B94:
    neg.w   d1                                      ; 31B94  4441
    bsr.b   sub_31BA4                               ; 31B96  610c
    tst.w   d0                                      ; 31B98  4a40
    bmi.w   loc_31CE2                               ; 31B9A  6b000146
    neg.w   $44(a6)                                 ; 31B9E  446e0044  alvo_vel_x
    bra.b   loc_31C1C                               ; 31BA2  6078

; --------------------------------------------------------------------------------
sub_31BA4:
    tst.w   d1                                      ; 31BA4  4a41
    bpl.b   sub_31BEA                               ; 31BA6  6a42
    tst.b   $64(a6)                                 ; 31BA8  4a2e0064  espera
    beq.b   loc_31BB8                               ; 31BAC  670a
    bsr.w   sub_31BEA                               ; 31BAE  6100003a
    neg.w   $44(a6)                                 ; 31BB2  446e0044  alvo_vel_x
    rts                                             ; 31BB6  4e75
loc_31BB8:
    neg.w   d1                                      ; 31BB8  4441
    cmpi.w  #$10, d1                                ; 31BBA  0c410010
    bcc.b   loc_31BCA                               ; 31BBE  640a
    tst.w   d2                                      ; 31BC0  4a42
    beq.b   sub_31BEA                               ; 31BC2  6726
    bset.b  #$1, d6                                 ; 31BC4  08c60001
    bra.b   loc_31BEE                               ; 31BC8  6024
loc_31BCA:
    bset.b  #$1, d6                                 ; 31BCA  08c60001
    move.w  d2, d3                                  ; 31BCE  3602
    bpl.b   loc_31BD4                               ; 31BD0  6a02
    neg.w   d3                                      ; 31BD2  4443
loc_31BD4:
    cmpi.w  #$10, d3                                ; 31BD4  0c430010
    bcs.b   loc_31BE6                               ; 31BD8  650c
    tst.b   d7                                      ; 31BDA  4a07
    beq.b   loc_31BFE                               ; 31BDC  6720
    cmpi.w  #$50, d1                                ; 31BDE  0c410050
    bcc.b   loc_31C18                               ; 31BE2  6434
    bra.b   loc_31BFE                               ; 31BE4  6018
loc_31BE6:
    neg.w   d2                                      ; 31BE6  4442
    bra.b   loc_31BF2                               ; 31BE8  6008

; --------------------------------------------------------------------------------
sub_31BEA:
    bset.b  #$0, d6                                 ; 31BEA  08c60000
loc_31BEE:
    tst.w   d2                                      ; 31BEE  4a42
    beq.b   loc_31BFE                               ; 31BF0  670c
loc_31BF2:
    bpl.b   loc_31BFA                               ; 31BF2  6a06
    bset.b  #$2, d6                                 ; 31BF4  08c60002
    bra.b   loc_31BFE                               ; 31BF8  6004
loc_31BFA:
    bset.b  #$3, d6                                 ; 31BFA  08c60003
loc_31BFE:
    lea.l   $32574(pc), a0                          ; 31BFE  41fa0974
    andi.w  #$f, d6                                 ; 31C02  0246000f
    add.w   d6, d6                                  ; 31C06  dc46
    add.w   d6, d6                                  ; 31C08  dc46
    adda.w  d6, a0                                  ; 31C0A  d0c6
    move.w  (a0)+, $44(a6)                          ; 31C0C  3d580044  alvo_vel_x
    move.w  (a0)+, $4a(a6)                          ; 31C10  3d58004a  alvo_vel_z
    moveq   #$0, d0                                 ; 31C14  7000
    rts                                             ; 31C16  4e75
loc_31C18:
    moveq   #$ff, d0                                ; 31C18  70ff
    rts                                             ; 31C1A  4e75
loc_31C1C:
    move.b  $58(a6), d0                             ; 31C1C  102e0058  colisao
    andi.w  #$c0, d0                                ; 31C20  024000c0
    beq.b   loc_31C40                               ; 31C24  671a
    move.w  $40(a6), d1                             ; 31C26  322e0040  vel_x
    btst.b  #$6, d0                                 ; 31C2A  08000006
    bne.b   loc_31C32                               ; 31C2E  6602
    neg.w   d1                                      ; 31C30  4441
loc_31C32:
    tst.w   d1                                      ; 31C32  4a41
    bmi.b   loc_31C40                               ; 31C34  6b0a
    cmpi.w  #$41, $66(a6)                           ; 31C36  0c6e00410066  altura_do_degrau
    bcs.w   loc_31E0A                               ; 31C3C  650001cc
loc_31C40:
    moveq   #$0, d1                                 ; 31C40  7200
    move.w  $2c(a5), d0                             ; 31C42  302d002c
    sub.w   $2c(a6), d0                             ; 31C46  906e002c  x_base
    beq.b   loc_31C6E                               ; 31C4A  6722
    tst.w   d0                                      ; 31C4C  4a40
    bpl.b   loc_31C60                               ; 31C4E  6a10
    bset.b  #$7, $c(a6)                             ; 31C50  08ee0007000c  direcao(b7)/costas(b4)
    tst.w   $44(a6)                                 ; 31C56  4a6e0044  alvo_vel_x
    bmi.b   loc_31C6E                               ; 31C5A  6b12
    moveq   #$1, d1                                 ; 31C5C  7201
    bra.b   loc_31C6E                               ; 31C5E  600e
loc_31C60:
    bclr.b  #$7, $c(a6)                             ; 31C60  08ae0007000c  direcao(b7)/costas(b4)
    tst.w   $44(a6)                                 ; 31C66  4a6e0044  alvo_vel_x
    bpl.b   loc_31C6E                               ; 31C6A  6a02
    moveq   #$1, d1                                 ; 31C6C  7201
loc_31C6E:
    bset.b  #$4, $c(a6)                             ; 31C6E  08ee0004000c  direcao(b7)/costas(b4)
    move.w  $30(a5), d0                             ; 31C74  302d0030
    addq.w  #$4, d0                                 ; 31C78  5840
    sub.w   $30(a6), d0                             ; 31C7A  906e0030  z_base
    bpl.b   loc_31C86                               ; 31C7E  6a06
    bclr.b  #$4, $c(a6)                             ; 31C80  08ae0004000c  direcao(b7)/costas(b4)
loc_31C86:
    btst.b  #$4, $c(a6)                             ; 31C86  082e0004000c  direcao(b7)/costas(b4)
    beq.b   loc_31CA2                               ; 31C8C  6714
    lea.l   $32692(pc), a0                          ; 31C8E  41fa0a02  script_32692
    tst.w   $4a(a6)                                 ; 31C92  4a6e004a  alvo_vel_z
    bmi.b   loc_31C9C                               ; 31C96  6b04
    tst.w   d1                                      ; 31C98  4a41
    beq.b   loc_31CB4                               ; 31C9A  6718
loc_31C9C:
    lea.l   $326dc(pc), a0                          ; 31C9C  41fa0a3e  script_326DC
    bra.b   loc_31CB4                               ; 31CA0  6012
loc_31CA2:
    lea.l   $32762(pc), a0                          ; 31CA2  41fa0abe  script_32762
    tst.w   $4a(a6)                                 ; 31CA6  4a6e004a  alvo_vel_z
    bpl.b   loc_31CB0                               ; 31CAA  6a04
    tst.w   d1                                      ; 31CAC  4a41
    beq.b   loc_31CB4                               ; 31CAE  6704
loc_31CB0:
    lea.l   $327ac(pc), a0                          ; 31CB0  41fa0afa  script_327AC
loc_31CB4:
    cmp.b   $25(a6), d1                             ; 31CB4  b22e0025
    beq.b   loc_31CC2                               ; 31CB8  6708
    neg.b   $23(a6)                                 ; 31CBA  442e0023  passo_do_script
    addq.b  #$3, $23(a6)                            ; 31CBE  562e0023  passo_do_script
loc_31CC2:
    move.b  d1, $25(a6)                             ; 31CC2  1d410025
    move.l  a0, $28(a6)                             ; 31CC6  2d480028  script
    tst.w   $44(a6)                                 ; 31CCA  4a6e0044  alvo_vel_x
    bne.w   loc_324F0                               ; 31CCE  66000820
    tst.w   $4a(a6)                                 ; 31CD2  4a6e004a  alvo_vel_z
    bne.w   loc_324F0                               ; 31CD6  66000818
    addq.b  #$1, $24(a6)                            ; 31CDA  522e0024  duracao_do_passo
    bra.w   loc_324F0                               ; 31CDE  60000810
loc_31CE2:
    clr.b   $3c(a6)                                 ; 31CE2  422e003c
    move.w  #$30, d0                                ; 31CE6  303c0030
    neg.w   d7                                      ; 31CEA  4447
    move.w  #$300, $44(a6)                          ; 31CEC  3d7c03000044  alvo_vel_x
    lea.l   $32832(pc), a0                          ; 31CF2  41fa0b3e  script_32832
    bra.b   loc_31D10                               ; 31CF6  6018
loc_31CF8:
    bra.w   vermelho_a_estado_40                    ; 31CF8  600002da

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_31CFC:
    move.b  #$1, $3c(a6)                            ; 31CFC  1d7c0001003c
    move.w  #$ffa0, d0                              ; 31D02  303cffa0
    move.w  #$400, $44(a6)                          ; 31D06  3d7c04000044  alvo_vel_x
    lea.l   $3287c(pc), a0                          ; 31D0C  41fa0b6e  script_3287C
loc_31D10:
    move.l  a0, $28(a6)                             ; 31D10  2d480028  script
    bclr.b  #$7, $c(a6)                             ; 31D14  08ae0007000c  direcao(b7)/costas(b4)
    move.w  #$80, $42(a6)                           ; 31D1A  3d7c00800042  acel_x
    tst.w   d7                                      ; 31D20  4a47
    bmi.b   loc_31D30                               ; 31D22  6b0c
    bset.b  #$7, $c(a6)                             ; 31D24  08ee0007000c  direcao(b7)/costas(b4)
    neg.w   $44(a6)                                 ; 31D2A  446e0044  alvo_vel_x
    neg.w   d0                                      ; 31D2E  4440
loc_31D30:
    add.w   $2c(a5), d0                             ; 31D30  d06d002c
    move.w  d0, $3a(a6)                             ; 31D34  3d40003a
    move.b  #$2, $22(a6)                            ; 31D38  1d7c00020022  estado
    moveq   #$0, d0                                 ; 31D3E  7000
    move.w  d0, $46(a6)                             ; 31D40  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 31D44  3d40004a  alvo_vel_z
    move.b  d0, $23(a6)                             ; 31D48  1d400023  passo_do_script
    move.b  #$1, $24(a6)                            ; 31D4C  1d7c00010024  duracao_do_passo

; --------------------------------------------------------------------------------
vermelho_a_estado_02:
    move.w  $3a(a6), d0                             ; 31D52  302e003a
    sub.w   $2c(a6), d0                             ; 31D56  906e002c  x_base
    tst.w   $44(a6)                                 ; 31D5A  4a6e0044  alvo_vel_x
    bmi.b   loc_31D66                               ; 31D5E  6b06
    tst.w   d0                                      ; 31D60  4a40
    bpl.b   loc_31D6A                               ; 31D62  6a06
    bra.b   loc_31D8A                               ; 31D64  6024
loc_31D66:
    tst.w   d0                                      ; 31D66  4a40
    bpl.b   loc_31D8A                               ; 31D68  6a20
loc_31D6A:
    move.b  $58(a6), d0                             ; 31D6A  102e0058  colisao
    andi.w  #$c0, d0                                ; 31D6E  024000c0
    beq.w   loc_324F0                               ; 31D72  6700077c
    cmpi.w  #$41, $66(a6)                           ; 31D76  0c6e00410066  altura_do_degrau
    bcs.w   loc_31E0A                               ; 31D7C  6500008c
    move.b  #$1e, $64(a6)                           ; 31D80  1d7c001e0064  espera
    bra.w   loc_31A2E                               ; 31D86  6000fca6
loc_31D8A:
    tst.b   $3c(a6)                                 ; 31D8A  4a2e003c
    bne.b   loc_31D94                               ; 31D8E  6604
    bra.w   loc_31A2E                               ; 31D90  6000fc9c
loc_31D94:
    move.b  #$3, $22(a6)                            ; 31D94  1d7c00030022  estado
    move.w  #$fd00, $4c(a6)                         ; 31D9A  3d7cfd00004c  vel_y
    clr.b   $23(a6)                                 ; 31DA0  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 31DA4  1d7c00010024  duracao_do_passo
    lea.l   $32992(pc), a0                          ; 31DAA  41fa0be6  script_32992
    move.l  a0, $28(a6)                             ; 31DAE  2d480028  script
    bclr.b  #$4, $58(a6)                            ; 31DB2  08ae00040058  colisao
    clr.b   $25(a6)                                 ; 31DB8  422e0025

; --------------------------------------------------------------------------------
vermelho_a_estado_03:
    btst.b  #$4, $58(a6)                            ; 31DBC  082e00040058  colisao
    bne.b   loc_31DEC                               ; 31DC2  6628
    tst.b   $25(a6)                                 ; 31DC4  4a2e0025
    bne.b   loc_31DE4                               ; 31DC8  661a
    move.b  $58(a6), d0                             ; 31DCA  102e0058  colisao
    andi.w  #$c0, d0                                ; 31DCE  024000c0
    bne.b   loc_31DE4                               ; 31DD2  6610
    moveq   #$1, d5                                 ; 31DD4  7a01
    move.l  a5, -(a7)                               ; 31DD6  2f0d
    moveq   #$0, d0                                 ; 31DD8  7000
    movea.l (a7)+, a5                               ; 31DDA  2a5f
    tst.b   d0                                      ; 31DDC  4a00
    beq.w   loc_324F0                               ; 31DDE  67000710
    bra.b   loc_31DEC                               ; 31DE2  6008
loc_31DE4:
    clr.w   $40(a6)                                 ; 31DE4  426e0040  vel_x
    clr.w   $44(a6)                                 ; 31DE8  426e0044  alvo_vel_x
loc_31DEC:
    move.b  #$80, d6                                ; 31DEC  1c3c0080
    moveq   #$0, d7                                 ; 31DF0  7e00
    tst.w   $44(a6)                                 ; 31DF2  4a6e0044  alvo_vel_x
    bmi.w   loc_31A2E                               ; 31DF6  6b00fc36
    move.b  #$40, d6                                ; 31DFA  1c3c0040
    bra.w   loc_31A2E                               ; 31DFE  6000fc2e

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_31E02:
    move.b  #$5, $22(a6)                            ; 31E02  1d7c00050022  estado
    bra.b   loc_31E10                               ; 31E08  6006
loc_31E0A:
    move.b  #$4, $22(a6)                            ; 31E0A  1d7c00040022  estado
loc_31E10:
    lea.l   $329ac(pc), a0                          ; 31E10  41fa0b9a  script_329AC
    move.l  a0, $28(a6)                             ; 31E14  2d480028  script
    move.b  #$7, $24(a6)                            ; 31E18  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 31E1E  7000
    move.b  d0, $23(a6)                             ; 31E20  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 31E24  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 31E28  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 31E2C  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 31E30  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 31E34  3d40004a  alvo_vel_z
    move.w  #$10, $42(a6)                           ; 31E38  3d7c00100042  acel_x
    bclr.b  #$4, $58(a6)                            ; 31E3E  08ae00040058  colisao

; --------------------------------------------------------------------------------
vermelho_a_estado_04:
    cmpi.b  #$1, $23(a6)                            ; 31E44  0c2e00010023  passo_do_script
    bcs.w   loc_324F0                               ; 31E4A  650006a4
    bne.b   loc_31E74                               ; 31E4E  6624
    cmpi.b  #$1, $24(a6)                            ; 31E50  0c2e00010024  duracao_do_passo
    bne.w   loc_324F0                               ; 31E56  66000698
    move.w  #$fa00, d0                              ; 31E5A  303cfa00
    cmpi.b  #$4, $22(a6)                            ; 31E5E  0c2e00040022  estado
    beq.b   loc_31E6A                               ; 31E64  6704
    move.w  #$f800, d0                              ; 31E66  303cf800
loc_31E6A:
    move.w  d0, $4c(a6)                             ; 31E6A  3d40004c  vel_y
    bclr.b  #$4, $58(a6)                            ; 31E6E  08ae00040058  colisao
loc_31E74:
    btst.b  #$4, $58(a6)                            ; 31E74  082e00040058  colisao
    bne.b   loc_31EAA                               ; 31E7A  662e
    move.b  #$ff, $24(a6)                           ; 31E7C  1d7c00ff0024  duracao_do_passo
    move.b  #$2, $23(a6)                            ; 31E82  1d7c00020023  passo_do_script
    tst.b   $4c(a6)                                 ; 31E88  4a2e004c  vel_y
    bmi.b   loc_31E94                               ; 31E8C  6b06
    move.b  #$3, $23(a6)                            ; 31E8E  1d7c00030023  passo_do_script
loc_31E94:
    move.w  #$ff00, d1                              ; 31E94  323cff00
    btst.b  #$7, $c(a6)                             ; 31E98  082e0007000c  direcao(b7)/costas(b4)
    bne.b   loc_31EA2                               ; 31E9E  6602
    neg.w   d1                                      ; 31EA0  4441
loc_31EA2:
    move.w  d1, $44(a6)                             ; 31EA2  3d410044  alvo_vel_x
    bra.w   loc_324F0                               ; 31EA6  60000648
loc_31EAA:
    cmpi.b  #$4, $23(a6)                            ; 31EAA  0c2e00040023  passo_do_script
    beq.b   loc_31EDA                               ; 31EB0  6728
    move.b  #$4, $22(a6)                            ; 31EB2  1d7c00040022  estado
    lea.l   $329ac(pc), a0                          ; 31EB8  41fa0af2  script_329AC
    move.l  a0, $28(a6)                             ; 31EBC  2d480028  script
    move.b  #$4, $23(a6)                            ; 31EC0  1d7c00040023  passo_do_script
    move.b  #$7, $24(a6)                            ; 31EC6  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 31ECC  7000
    move.w  d0, $40(a6)                             ; 31ECE  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 31ED2  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 31ED6  3d400044  alvo_vel_x
loc_31EDA:
    cmpi.b  #$1, $24(a6)                            ; 31EDA  0c2e00010024  duracao_do_passo
    beq.w   loc_319C6                               ; 31EE0  6700fae4
    bra.w   loc_324F0                               ; 31EE4  6000060a
loc_31EE8:
    move.b  #$18, $22(a6)                           ; 31EE8  1d7c00180022  estado
    lea.l   $32a06(pc), a0                          ; 31EEE  41fa0b16  script_32A06
    move.l  a0, $28(a6)                             ; 31EF2  2d480028  script
    move.b  #$7, $24(a6)                            ; 31EF6  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 31EFC  7000
    move.b  d0, $23(a6)                             ; 31EFE  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 31F02  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 31F06  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 31F0A  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 31F0E  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 31F12  3d40004a  alvo_vel_z
    move.w  #$10, $42(a6)                           ; 31F16  3d7c00100042  acel_x
    bclr.b  #$4, $58(a6)                            ; 31F1C  08ae00040058  colisao

; --------------------------------------------------------------------------------
vermelho_a_estado_24:
    cmpi.b  #$1, $23(a6)                            ; 31F22  0c2e00010023  passo_do_script
    bcs.w   loc_324F0                               ; 31F28  650005c6
    bne.b   loc_31F44                               ; 31F2C  6616
    cmpi.b  #$1, $24(a6)                            ; 31F2E  0c2e00010024  duracao_do_passo
    bne.w   loc_324F0                               ; 31F34  660005ba
    move.w  #$fa00, $4c(a6)                         ; 31F38  3d7cfa00004c  vel_y
    bclr.b  #$4, $58(a6)                            ; 31F3E  08ae00040058  colisao
loc_31F44:
    btst.b  #$4, $58(a6)                            ; 31F44  082e00040058  colisao
    bne.b   loc_31F7A                               ; 31F4A  662e
    move.b  #$ff, $24(a6)                           ; 31F4C  1d7c00ff0024  duracao_do_passo
    move.b  #$2, $23(a6)                            ; 31F52  1d7c00020023  passo_do_script
    tst.b   $4c(a6)                                 ; 31F58  4a2e004c  vel_y
    bmi.b   loc_31F64                               ; 31F5C  6b06
    move.b  #$3, $23(a6)                            ; 31F5E  1d7c00030023  passo_do_script
loc_31F64:
    move.w  #$ff00, d1                              ; 31F64  323cff00
    btst.b  #$7, $c(a6)                             ; 31F68  082e0007000c  direcao(b7)/costas(b4)
    bne.b   loc_31F72                               ; 31F6E  6602
    neg.w   d1                                      ; 31F70  4441
loc_31F72:
    move.w  d1, $44(a6)                             ; 31F72  3d410044  alvo_vel_x
    bra.w   loc_324F0                               ; 31F76  60000578
loc_31F7A:
    cmpi.b  #$4, $23(a6)                            ; 31F7A  0c2e00040023  passo_do_script
    beq.b   loc_31F9C                               ; 31F80  671a
    move.b  #$4, $23(a6)                            ; 31F82  1d7c00040023  passo_do_script
    move.b  #$7, $24(a6)                            ; 31F88  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 31F8E  7000
    move.w  d0, $40(a6)                             ; 31F90  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 31F94  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 31F98  3d400044  alvo_vel_x
loc_31F9C:
    cmpi.b  #$1, $24(a6)                            ; 31F9C  0c2e00010024  duracao_do_passo
    beq.w   loc_32402                               ; 31FA2  6700045e
    bra.w   loc_324F0                               ; 31FA6  60000548

; --------------------------------------------------------------------------------
vermelho_a_estado_25:
    move.w  $ec2a.w, d0                             ; 31FAA  3038ec2a  contador_de_quadros
    andi.w  #$7, d0                                 ; 31FAE  02400007
    cmp.b   $f(a6), d0                              ; 31FB2  b02e000f  fase_de_decisao
    beq.b   loc_31FBC                               ; 31FB6  6704
    moveq   #$ff, d3                                ; 31FB8  76ff
    rts                                             ; 31FBA  4e75
loc_31FBC:
    lea.l   $32638(pc), a1                          ; 31FBC  43fa067a
    jmp     ia_escolhe_ataque                       ; 31FC0  4ef90000a95a
loc_31FC6:
    lea.l   $32654(pc), a0                          ; 31FC6  41fa068c  tabela_32654
    add.w   d3, d3                                  ; 31FCA  d643
    add.w   d3, d3                                  ; 31FCC  d643
    movea.l (a0, d3.w), a0                          ; 31FCE  20703000
    jmp     (a0)                                    ; 31FD2  4ed0

; --------------------------------------------------------------------------------
vermelho_a_estado_40:
    move.b  #$f, $22(a6)                            ; 31FD4  1d7c000f0022  estado
    lea.l   $32918(pc), a0                          ; 31FDA  41fa093c  script_32918
    move.l  a0, $28(a6)                             ; 31FDE  2d480028  script
    move.b  #$1, $24(a6)                            ; 31FE2  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 31FE8  7000
    move.b  d0, $23(a6)                             ; 31FEA  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 31FEE  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 31FF2  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 31FF6  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 31FFA  3d400046  vel_z
    move.w  d0, $48(a6)                             ; 31FFE  3d400048  acel_z
    move.w  d0, $4a(a6)                             ; 32002  3d40004a  alvo_vel_z

; --------------------------------------------------------------------------------
vermelho_a_estado_15:
    tst.b   $23(a6)                                 ; 32006  4a2e0023  passo_do_script
    bne.b   loc_32028                               ; 3200A  661c
    cmpi.b  #$2, $24(a6)                            ; 3200C  0c2e00020024  duracao_do_passo
    bcs.w   loc_324F0                               ; 32012  650004dc
    beq.w   loc_319C6                               ; 32016  6700f9ae
    bsr.w   vermelho_a_estado_25                    ; 3201A  6100ff8e
    tst.w   d3                                      ; 3201E  4a43
    bpl.w   loc_31FC6                               ; 32020  6a00ffa4
    bra.w   loc_324F0                               ; 32024  600004ca
loc_32028:
    cmpi.b  #$3, $23(a6)                            ; 32028  0c2e00030023  passo_do_script
    bne.w   loc_324F0                               ; 3202E  660004c0
    cmpi.b  #$1, $24(a6)                            ; 32032  0c2e00010024  duracao_do_passo
    bne.w   loc_324F0                               ; 32038  660004b6
    move.l  a6, -(a7)                               ; 3203C  2f0e
    jsr     sub_0C18E                               ; 3203E  4eb90000c18e
    bcc.b   loc_32052                               ; 32044  640c
    subq.w  #$1, $ed5a.w                            ; 32046  5378ed5a  inimigos_vivos
    movea.l (a7), a5                                ; 3204A  2a57
    jsr     sub_3207C                               ; 3204C  4eb90003207c
loc_32052:
    movea.l (a7)+, a6                               ; 32052  2c5f
    bra.w   loc_324F0                               ; 32054  6000049a

; --------------------------------------------------------------------------------
sub_32058:
    move.l  a6, -(a7)                               ; 32058  2f0e
    lea.l   $100(a6), a6                            ; 3205A  4dee0100  acoplado.objeto_acoplado
    tst.w   $0(a6)                                  ; 3205E  4a6e0000  flags
    bne.b   loc_32074                               ; 32062  6610
    movea.l (a7), a5                                ; 32064  2a57
    jsr     sub_3207C                               ; 32066  4eb90003207c
    movea.l (a7)+, a6                               ; 3206C  2c5f
    move.w  #$0, ccr                                ; 3206E  44fc0000
    rts                                             ; 32072  4e75
loc_32074:
    movea.l (a7)+, a6                               ; 32074  2c5f
    move.w  #$1, ccr                                ; 32076  44fc0001
    rts                                             ; 3207A  4e75

; --------------------------------------------------------------------------------
sub_3207C:
    moveq   #$bd, d0                                ; 3207C  70bd
    jsr     toca_som                                ; 3207E  4eb900003616  Poe o comando D0 na fila $EC40.
    bsr.w   sub_32140                               ; 32084  610000ba
    move.w  a5, $38(a6)                             ; 32088  3d4d0038  registro_de_ia
    move.w  #$8000, $0(a6)                          ; 3208C  3d7c80000000  flags
    lea.l   $32178(pc), a0                          ; 32092  41fa00e4  bola_de_fogo
    move.l  a0, $2(a6)                              ; 32096  2d480002  manipulador
    lea.l   $32b00(pc), a0                          ; 3209A  41fa0a64  script_32B00
    move.l  a0, $28(a6)                             ; 3209E  2d480028  script
    move.w  #$f808, $52(a6)                         ; 320A2  3d7cf8080052
    move.b  #$45, $b(a6)                            ; 320A8  1d7c0045000b  paleta
    move.b  #$1, $24(a6)                            ; 320AE  1d7c00010024  duracao_do_passo
    move.b  $c(a5), $c(a6)                          ; 320B4  1d6d000c000c  direcao(b7)/costas(b4)
    move.w  #$36, d0                                ; 320BA  303c0036
    move.w  #$400, d1                               ; 320BE  323c0400
    btst.b  #$7, $c(a6)                             ; 320C2  082e0007000c  direcao(b7)/costas(b4)
    beq.b   loc_320CE                               ; 320C8  6704
    neg.w   d0                                      ; 320CA  4440
    neg.w   d1                                      ; 320CC  4441
loc_320CE:
    add.w   $10(a5), d0                             ; 320CE  d06d0010
    move.w  d0, $10(a6)                             ; 320D2  3d400010  x
    move.w  $14(a5), $14(a6)                        ; 320D6  3d6d00140014  z
    move.w  d1, $40(a6)                             ; 320DC  3d410040  vel_x
    jsr     sub_0C174                               ; 320E0  4eb90000c174
    move.w  $18(a5), d0                             ; 320E6  302d0018
    subi.w  #$1c, d0                                ; 320EA  0440001c
    move.w  d0, $34(a6)                             ; 320EE  3d400034  y_base
    cmp.w   $54(a6), d0                             ; 320F2  b06e0054  altura_do_chao
    bcs.b   loc_32102                               ; 320F6  650a
    clr.w   $0(a6)                                  ; 320F8  426e0000  flags
    move.w  #$1, ccr                                ; 320FC  44fc0001
    rts                                             ; 32100  4e75
loc_32102:
    jsr     aloca_paleta                            ; 32102  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    lea.l   $80(a6), a6                             ; 32108  4dee0080  objeto_acoplado
    move.w  #$8000, $0(a6)                          ; 3210C  3d7c80000000  flags
    lea.l   $32252(pc), a0                          ; 32112  41fa013e  bola_de_fogo_sombra
    move.l  a0, $2(a6)                              ; 32116  2d480002  manipulador
    move.b  -$74(a6), $c(a6)                        ; 3211A  1d6eff8c000c  direcao(b7)/costas(b4)
    btst.b  #$7, $c(a6)                             ; 32120  082e0007000c  direcao(b7)/costas(b4)
    bne.b   loc_3212E                               ; 32126  6606
    bset.b  #$0, $0(a6)                             ; 32128  08ee00000000  flags
loc_3212E:
    move.b  #$0, $d(a6)                             ; 3212E  1d7c0000000d
    move.b  #$3f, $a(a6)                            ; 32134  1d7c003f000a
    move.w  #$0, ccr                                ; 3213A  44fc0000
    rts                                             ; 3213E  4e75

; --------------------------------------------------------------------------------
sub_32140:
    movea.l a6, a0                                  ; 32140  204e
    move.w  #$3f, d0                                ; 32142  303c003f
    moveq   #$0, d1                                 ; 32146  7200
    move.b  $8(a6), d2                              ; 32148  142e0008  numero_do_slot
    move.b  $88(a6), d3                             ; 3214C  162e0088  acoplado.numero_do_slot
loc_32150:
    move.l  d1, (a0)+                               ; 32150  20c1
    dbra    d0, loc_32150                           ; 32152  51c8fffc
    move.b  d2, $8(a6)                              ; 32156  1d420008  numero_do_slot
    move.b  #$2, $9(a6)                             ; 3215A  1d7c00020009  ordem_de_desenho
    move.b  #$1, $d(a6)                             ; 32160  1d7c0001000d
    move.b  d3, $88(a6)                             ; 32166  1d430088  acoplado.numero_do_slot
    move.b  #$2, $89(a6)                            ; 3216A  1d7c00020089  acoplado.ordem_de_desenho
    move.b  #$1, $8d(a6)                            ; 32170  1d7c0001008d
    rts                                             ; 32176  4e75

; --------------------------------------------------------------------------------
; Manipulador de objeto.
bola_de_fogo:
    jsr     restaura_posicao                        ; 32178  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    move.w  $ed32.w, d0                             ; 3217E  3038ed32  camera_x
    addi.w  #$a0, d0                                ; 32182  064000a0
    sub.w   $10(a6), d0                             ; 32186  906e0010  x
    bpl.b   loc_3218E                               ; 3218A  6a02
    neg.w   d0                                      ; 3218C  4440
loc_3218E:
    cmpi.w  #$c0, d0                                ; 3218E  0c4000c0
    bcs.b   loc_3219E                               ; 32192  650a
    bset.b  #$2, $80(a6)                            ; 32194  08ee00020080  objeto_acoplado
    bra.w   vermelho_a_estado_14                    ; 3219A  60000340
loc_3219E:
    move.b  $58(a6), d0                             ; 3219E  102e0058  colisao
    andi.b  #$c0, d0                                ; 321A2  020000c0
    bne.b   loc_32208                               ; 321A6  6660
    tst.b   $ec9f.w                                 ; 321A8  4a38ec9f  magia_em_curso
    bne.b   loc_32208                               ; 321AC  665a
    jsr     integra_x                               ; 321AE  4eb900004594
    jsr     colisao_cenario                         ; 321B4  4eb90000c42c  Compara com o mapa de alturas.
    cmpi.b  #$1, $24(a6)                            ; 321BA  0c2e00010024  duracao_do_passo
    bne.b   loc_321E2                               ; 321C0  6620
    lea.l   $32aec(pc), a0                          ; 321C2  41fa0928
    moveq   #$0, d0                                 ; 321C6  7000
    move.b  $23(a6), d0                             ; 321C8  102e0023  passo_do_script
    addq.w  #$1, d0                                 ; 321CC  5240
    cmpi.w  #$3, d0                                 ; 321CE  0c400003
    bcs.b   loc_321D6                               ; 321D2  6502
    moveq   #$0, d0                                 ; 321D4  7000
loc_321D6:
    add.w   d0, d0                                  ; 321D6  d040
    add.w   d0, d0                                  ; 321D8  d040
    movea.l (a0, d0.w), a0                          ; 321DA  20700000
    move.l  a0, $28(a6)                             ; 321DE  2d480028  script
loc_321E2:
    jsr     script_com_caixa_salvando               ; 321E2  4eb90000bd54  Salva a posicao base e cai em $BD66.
    lea.l   $adb2.l, a0                             ; 321E8  41f90000adb2
    cmpi.b  #$8, $ed09.w                            ; 321EE  0c380008ed09
    bcc.b   loc_321FC                               ; 321F4  6406
    lea.l   $ad26.l, a0                             ; 321F6  41f90000ad26  aplica_golpe
loc_321FC:
    jsr     (a0)                                    ; 321FC  4e90
    tst.b   d0                                      ; 321FE  4a00
    bne.b   loc_32208                               ; 32200  6606
    jmp     desenha_base_centro                     ; 32202  4ef9000041fa
loc_32208:
    moveq   #$9f, d0                                ; 32208  709f
    jsr     toca_som                                ; 3220A  4eb900003616  Poe o comando D0 na fila $EC40.
    bset.b  #$2, $80(a6)                            ; 32210  08ee00020080  objeto_acoplado
    lea.l   $32230(pc), a0                          ; 32216  41fa0018  bola_de_fogo_impacto
    move.l  a0, $2(a6)                              ; 3221A  2d480002  manipulador
    lea.l   $32b90(pc), a0                          ; 3221E  41fa0970  script_32B90
    move.l  a0, $28(a6)                             ; 32222  2d480028  script
    clr.b   $23(a6)                                 ; 32226  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 3222A  1d7c00010024  duracao_do_passo

; --------------------------------------------------------------------------------
; Manipulador de objeto.
bola_de_fogo_impacto:
    jsr     restaura_posicao                        ; 32230  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    tst.b   $23(a6)                                 ; 32236  4a2e0023  passo_do_script
    bne.b   loc_32246                               ; 3223A  660a
    cmpi.b  #$2, $24(a6)                            ; 3223C  0c2e00020024  duracao_do_passo
    beq.w   vermelho_a_estado_14                    ; 32242  67000298
loc_32246:
    jsr     script_com_caixa_salvando               ; 32246  4eb90000bd54  Salva a posicao base e cai em $BD66.
    jmp     desenha_base_centro                     ; 3224C  4ef9000041fa

; --------------------------------------------------------------------------------
; Manipulador de objeto.
bola_de_fogo_sombra:
    btst.b  #$2, $0(a6)                             ; 32252  082e00020000  flags
    beq.b   loc_32268                               ; 32258  670e
    clr.b   $7b(a6)                                 ; 3225A  422e007b  vulnerabilidade
    clr.w   $0(a6)                                  ; 3225E  426e0000  flags
    jmp     oculta_sprite                           ; 32262  4ef900004400
loc_32268:
    move.w  -$7a(a6), $6(a6)                        ; 32268  3d6eff860006  quadro
    move.w  -$70(a6), $10(a6)                       ; 3226E  3d6eff900010  x
    move.w  -$50(a6), d0                            ; 32274  302effb0
    addq.w  #$8, d0                                 ; 32278  5040
    move.w  d0, $14(a6)                             ; 3227A  3d400014  z
    move.w  -$2c(a6), $18(a6)                       ; 3227E  3d6effd40018  y
    jmp     desenha_base_centro                     ; 32284  4ef9000041fa

; --------------------------------------------------------------------------------
sub_3228A:
    move.b  #$b, $22(a6)                            ; 3228A  1d7c000b0022  estado
    lea.l   $32aa2(pc), a0                          ; 32290  41fa0810  script_32AA2
    clr.b   $79(a6)                                 ; 32294  422e0079  golpe_recebido
    move.l  a0, $28(a6)                             ; 32298  2d480028  script
    clr.b   $23(a6)                                 ; 3229C  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 322A0  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 322A6  7000
    move.b  d0, $7b(a6)                             ; 322A8  1d40007b  vulnerabilidade
    move.w  d0, $40(a6)                             ; 322AC  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 322B0  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 322B4  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 322B8  3d40004a  alvo_vel_z
    bra.b   sub_322D4                               ; 322BC  6016

; --------------------------------------------------------------------------------
vermelho_a_estado_11:
    tst.b   $23(a6)                                 ; 322BE  4a2e0023  passo_do_script
    bne.w   loc_324F0                               ; 322C2  6600022c
    cmpi.b  #$2, $24(a6)                            ; 322C6  0c2e00020024  duracao_do_passo
    bne.w   loc_324F0                               ; 322CC  66000222
    bra.w   loc_319C6                               ; 322D0  6000f6f4

; --------------------------------------------------------------------------------
sub_322D4:
    lea.l   $e500.w, a0                             ; 322D4  41f8e500  montarias_livres
    moveq   #$f, d0                                 ; 322D8  700f
    move.b  $8(a6), d1                              ; 322DA  122e0008  numero_do_slot
loc_322DE:
    cmp.b   (a0), d1                                ; 322DE  b210
    beq.b   loc_322EC                               ; 322E0  670a
    addq.l  #$2, a0                                 ; 322E2  5488
    dbra    d0, loc_322DE                           ; 322E4  51c8fff8
    bra.w   vermelho_a_estado_13                    ; 322E8  60000134
loc_322EC:
    clr.w   (a0)                                    ; 322EC  4250
    rts                                             ; 322EE  4e75

; --------------------------------------------------------------------------------
sub_322F0:
    moveq   #$95, d0                                ; 322F0  7095
    move.b  #$6, $22(a6)                            ; 322F2  1d7c00060022  estado
    lea.l   $32a4e(pc), a0                          ; 322F8  41fa0754  script_32A4E
    move.b  #$ff, $7b(a6)                           ; 322FC  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 32302  422e0079  golpe_recebido
    move.l  a0, $28(a6)                             ; 32306  2d480028  script
    jsr     toca_som                                ; 3230A  4eb900003616  Poe o comando D0 na fila $EC40.
    clr.b   $23(a6)                                 ; 32310  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 32314  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 3231A  7000
    move.w  d0, $40(a6)                             ; 3231C  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 32320  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 32324  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 32328  3d40004a  alvo_vel_z
    rts                                             ; 3232C  4e75

; --------------------------------------------------------------------------------
vermelho_a_estado_26:
    bsr.b   sub_322F0                               ; 3232E  61c0
    move.l  a6, -(a7)                               ; 32330  2f0e
    jsr     sub_0C18E                               ; 32332  4eb90000c18e
    bcc.b   loc_3237E                               ; 32338  6444
    movea.l (a7), a5                                ; 3233A  2a57
    move.w  $10(a5), $2c(a6)                        ; 3233C  3d6d0010002c  x_base
    move.w  $14(a5), $30(a6)                        ; 32342  3d6d00140030  z_base
    move.w  $18(a5), $34(a6)                        ; 32348  3d6d00180034  y_base
    move.b  $c(a5), $c(a6)                          ; 3234E  1d6d000c000c  direcao(b7)/costas(b4)
    move.b  $f0(a5), $70(a6)                        ; 32354  1d6d00f00070  energia
    move.b  $7a(a5), $7a(a6)                        ; 3235A  1d6d007a007a
    move.b  $5b(a5), $5b(a6)                        ; 32360  1d6d005b005b
    moveq   #$0, d0                                 ; 32366  7000
    move.b  $bf(a5), d0                             ; 32368  102d00bf
    move.b  d0, $3f(a6)                             ; 3236C  1d40003f  variante
    add.w   d0, d0                                  ; 32370  d040
    add.w   d0, d0                                  ; 32372  d040
    lea.l   $32560(pc), a0                          ; 32374  41fa01ea  tabela_32560
    movea.l (a0, d0.w), a0                          ; 32378  20700000
    jsr     (a0)                                    ; 3237C  4e90
loc_3237E:
    movea.l (a7)+, a6                               ; 3237E  2c5f
    rts                                             ; 32380  4e75

; --------------------------------------------------------------------------------
vermelho_a_estado_06:
    tst.b   $23(a6)                                 ; 32382  4a2e0023  passo_do_script
    bne.w   loc_324F0                               ; 32386  66000168
    cmpi.b  #$2, $24(a6)                            ; 3238A  0c2e00020024  duracao_do_passo
    bne.w   loc_324F0                               ; 32390  6600015e

; --------------------------------------------------------------------------------
vermelho_a_estado_32:
    cmpi.w  #$654, $26(a6)                          ; 32394  0c6e06540026  temporizador
    bcs.b   loc_323A2                               ; 3239A  6506
    move.w  #$654, $26(a6)                          ; 3239C  3d7c06540026  temporizador
loc_323A2:
    bset.b  #$2, $80(a6)                            ; 323A2  08ee00020080  objeto_acoplado
    move.b  #$c, $22(a6)                            ; 323A8  1d7c000c0022  estado
    lea.l   $32adc(pc), a0                          ; 323AE  41fa072c  script_32ADC
    move.l  a0, $28(a6)                             ; 323B2  2d480028  script
    clr.b   $23(a6)                                 ; 323B6  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 323BA  1d7c00010024  duracao_do_passo
    subq.w  #$1, $ed5a.w                            ; 323C0  5378ed5a  inimigos_vivos
    lea.l   $e500.w, a0                             ; 323C4  41f8e500  montarias_livres
    moveq   #$f, d0                                 ; 323C8  700f
loc_323CA:
    tst.b   (a0)                                    ; 323CA  4a10
    beq.b   loc_323D8                               ; 323CC  670a
    addq.l  #$2, a0                                 ; 323CE  5488
    dbra    d0, loc_323CA                           ; 323D0  51c8fff8
    bra.w   vermelho_a_estado_12                    ; 323D4  60000008
loc_323D8:
    move.b  $8(a6), (a0)+                           ; 323D8  10ee0008  numero_do_slot
    clr.b   (a0)                                    ; 323DC  4210

; --------------------------------------------------------------------------------
vermelho_a_estado_12:
    cmpi.b  #$3, $65(a6)                            ; 323DE  0c2e00030065
    bcc.b   loc_323FE                               ; 323E4  6418
    cmpi.w  #$708, $26(a6)                          ; 323E6  0c6e07080026  temporizador
    bcc.b   loc_323FE                               ; 323EC  6410
    moveq   #$3, d7                                 ; 323EE  7e03
    jsr     sub_0C9BC                               ; 323F0  4eb90000c9bc
    bcs.w   sub_322D4                               ; 323F6  6500fedc
    bra.w   loc_324F0                               ; 323FA  600000f4
loc_323FE:
    bsr.w   sub_322D4                               ; 323FE  6100fed4
loc_32402:
    move.b  #$d, $22(a6)                            ; 32402  1d7c000d0022  estado
    clr.b   $23(a6)                                 ; 32408  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 3240C  1d7c00010024  duracao_do_passo
    move.w  #$80, $42(a6)                           ; 32412  3d7c00800042  acel_x
    move.w  #$80, $48(a6)                           ; 32418  3d7c00800048  acel_z

; --------------------------------------------------------------------------------
vermelho_a_estado_13:
    move.w  $14(a6), d6                             ; 3241E  3c2e0014  z
    tst.b   $5c(a6)                                 ; 32422  4a2e005c
    bmi.b   loc_3242E                               ; 32426  6b06
    jsr     sub_0C0DA                               ; 32428  4eb90000c0da
loc_3242E:
    moveq   #$8, d0                                 ; 3242E  7008
    sub.w   $14(a6), d6                             ; 32430  9c6e0014  z
    bcc.b   loc_3243A                               ; 32434  6404
    neg.w   d6                                      ; 32436  4446
    moveq   #$4, d0                                 ; 32438  7004
loc_3243A:
    cmpi.w  #$8, d6                                 ; 3243A  0c460008
    bcc.b   loc_32442                               ; 3243E  6402
    moveq   #$0, d0                                 ; 32440  7000
loc_32442:
    bset.b  #$1, d0                                 ; 32442  08c00001
    move.w  $ed32.w, d6                             ; 32446  3c38ed32  camera_x
    cmpi.w  #$1200, d6                              ; 3244A  0c461200
    bcs.b   loc_32460                               ; 3244E  6510
    cmpi.w  #$12c0, d6                              ; 32450  0c4612c0
    bcc.b   loc_32468                               ; 32454  6412
    addi.w  #$a0, d6                                ; 32456  064600a0
    sub.w   $10(a6), d6                             ; 3245A  9c6e0010  x
    bcc.b   loc_32468                               ; 3245E  6408
loc_32460:
    bset.b  #$0, d0                                 ; 32460  08c00000
    bclr.b  #$1, d0                                 ; 32464  08800001
loc_32468:
    move.w  d0, d6                                  ; 32468  3c00
    lea.l   $32574(pc), a0                          ; 3246A  41fa0108
    andi.w  #$f, d6                                 ; 3246E  0246000f
    add.w   d6, d6                                  ; 32472  dc46
    add.w   d6, d6                                  ; 32474  dc46
    adda.w  d6, a0                                  ; 32476  d0c6
    move.w  (a0)+, d1                               ; 32478  3218
    add.w   d1, d1                                  ; 3247A  d241
    add.w   d1, d1                                  ; 3247C  d241
    move.w  d1, $44(a6)                             ; 3247E  3d410044  alvo_vel_x
    move.w  (a0)+, d1                               ; 32482  3218
    add.w   d1, d1                                  ; 32484  d241
    add.w   d1, d1                                  ; 32486  d241
    move.w  d1, $4a(a6)                             ; 32488  3d41004a  alvo_vel_z
    lea.l   $327f6(pc), a0                          ; 3248C  41fa0368  script_327F6
    btst.b  #$2, d0                                 ; 32490  08000002
    bne.b   loc_324A4                               ; 32494  660e
    lea.l   $32726(pc), a0                          ; 32496  41fa028e  script_32726
    btst.b  #$3, d0                                 ; 3249A  08000003
    bne.b   loc_324A4                               ; 3249E  6604
    lea.l   $328c6(pc), a0                          ; 324A0  41fa0424  script_328C6
loc_324A4:
    move.l  a0, $28(a6)                             ; 324A4  2d480028  script
    bset.b  #$7, $c(a6)                             ; 324A8  08ee0007000c  direcao(b7)/costas(b4)
    btst.b  #$1, d0                                 ; 324AE  08000001
    bne.b   loc_324BA                               ; 324B2  6606
    bclr.b  #$7, $c(a6)                             ; 324B4  08ae0007000c  direcao(b7)/costas(b4)
loc_324BA:
    move.b  $58(a6), d0                             ; 324BA  102e0058  colisao
    andi.b  #$c0, d0                                ; 324BE  020000c0
    beq.w   loc_324F0                               ; 324C2  6700002c
    cmpi.w  #$41, $66(a6)                           ; 324C6  0c6e00410066  altura_do_degrau
    bcs.w   loc_31EE8                               ; 324CC  6500fa1a
    bra.w   loc_324F0                               ; 324D0  6000001e

; --------------------------------------------------------------------------------
sub_324D4:
    move.b  #$e, $22(a6)                            ; 324D4  1d7c000e0022  estado
    rts                                             ; 324DA  4e75

; --------------------------------------------------------------------------------
vermelho_a_estado_14:
    clr.b   $7b(a6)                                 ; 324DC  422e007b  vulnerabilidade
    clr.w   $0(a6)                                  ; 324E0  426e0000  flags
    jsr     libera_paleta                           ; 324E4  4eb90000400e  Libera a linha de paleta do objeto.
    jmp     oculta_sprite                           ; 324EA  4ef900004400
loc_324F0:
    jsr     acelera_x                               ; 324F0  4eb9000045c4  Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z                               ; 324F6  4eb9000045d8  Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade                               ; 324FC  4eb900004626  Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao                         ; 32502  4eb90000458e  Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     colisao_cenario                         ; 32508  4eb90000c42c  Compara com o mapa de alturas.
    jsr     ia_distancias                           ; 3250E  4eb90000ca6e  Distancia ao quadrado ate cada jogador e escolha do alvo.
    jsr     script_com_caixa_salvando               ; 32514  4eb90000bd54  Salva a posicao base e cai em $BD66.
    jsr     sub_0ADB2                               ; 3251A  4eb90000adb2
    tst.b   d0                                      ; 32520  4a00
    beq.b   loc_32532                               ; 32522  670e
    cmpi.b  #$3, $22(a6)                            ; 32524  0c2e00030022  estado
    bne.b   loc_32532                               ; 3252A  6606
    move.b  #$1, $25(a6)                            ; 3252C  1d7c00010025
loc_32532:
    jmp     desenha_base_centro                     ; 32532  4ef9000041fa
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 32538
    dc.w    $4E71,$4E71,$4E71,$4E71,$2900,$1900,$2100,$1100; 32548
    dc.w    $0D00,$1D00,$1500,$2500                     ; 32558

tabela_32560:            ; 32560
    dc.l    sub_18AD2                                   ; [00] $18AD2
    dc.l    sub_18AF0                                   ; [01] $18AF0
    dc.l    sub_18B0C                                   ; [02] $18B0C
    dc.l    sub_1A092                                   ; [03] $1A092
    dc.l    sub_1B434                                   ; [04] $1B434
    dc.w    $0000,$0000,$0180,$0000,$FE80,$0000,$0000,$0000; 32574
    dc.w    $0000,$FE80,$0110,$FEF0,$FEF0,$FEF0,$0000,$0000; 32584
    dc.w    $0000,$0180,$0110,$0110,$FEF0,$0110,$0000,$0000; 32594
    dc.w    $0000,$0000,$0000,$0000,$0000,$0000,$0000,$0000; 325A4

tabela_de_estados_vermelho_a:            ; 325B4
    dc.l    vermelho_a_estado_00                        ; [00] $319F0
    dc.l    vermelho_a_estado_01                        ; [01] $31A48
    dc.l    vermelho_a_estado_02                        ; [02] $31D52
    dc.l    vermelho_a_estado_03                        ; [03] $31DBC
    dc.l    vermelho_a_estado_04                        ; [04] $31E44
    dc.l    vermelho_a_estado_04                        ; [05] $31E44
    dc.l    vermelho_a_estado_06                        ; [06] $32382
    dc.l    vermelho_a_estado_06                        ; [07] $32382
    dc.l    vermelho_a_estado_06                        ; [08] $32382
    dc.l    vermelho_a_estado_06                        ; [09] $32382
    dc.l    vermelho_a_estado_06                        ; [10] $32382
    dc.l    vermelho_a_estado_11                        ; [11] $322BE
    dc.l    vermelho_a_estado_12                        ; [12] $323DE
    dc.l    vermelho_a_estado_13                        ; [13] $3241E
    dc.l    vermelho_a_estado_14                        ; [14] $324DC
    dc.l    vermelho_a_estado_15                        ; [15] $32006
    dc.l    vermelho_a_estado_15                        ; [16] $32006
    dc.l    vermelho_a_estado_15                        ; [17] $32006
    dc.l    vermelho_a_estado_15                        ; [18] $32006
    dc.l    vermelho_a_estado_15                        ; [19] $32006
    dc.l    vermelho_a_estado_15                        ; [20] $32006
    dc.l    vermelho_a_estado_15                        ; [21] $32006
    dc.l    vermelho_a_estado_15                        ; [22] $32006
    dc.l    vermelho_a_estado_15                        ; [23] $32006
    dc.l    vermelho_a_estado_24                        ; [24] $31F22
    dc.l    vermelho_a_estado_25                        ; [25] $31FAA
tabela_3261C:            ; 3261C
    dc.l    vermelho_a_estado_26                        ; [00] $3232E
    dc.l    vermelho_a_estado_26                        ; [01] $3232E
    dc.l    vermelho_a_estado_26                        ; [02] $3232E
    dc.l    vermelho_a_estado_26                        ; [03] $3232E
    dc.l    vermelho_a_estado_26                        ; [04] $3232E
    dc.l    vermelho_a_estado_26                        ; [05] $3232E
    dc.l    vermelho_a_estado_32                        ; [06] $32394
    dc.l    vermelho_a_estado_33                        ; [07] $32902
    dc.l    vermelho_a_estado_33                        ; [08] $32902
    dc.l    vermelho_a_estado_33                        ; [09] $32902
    dc.l    vermelho_a_estado_33                        ; [10] $32902
    dc.l    vermelho_a_estado_33                        ; [11] $32902
    dc.l    vermelho_a_estado_33                        ; [12] $32902
    dc.l    vermelho_a_estado_33                        ; [13] $32902
tabela_32654:            ; 32654
    dc.l    vermelho_a_estado_40                        ; [00] $31FD4
    dc.l    vermelho_a_estado_40                        ; [01] $31FD4
    dc.l    vermelho_a_estado_40                        ; [02] $31FD4
    dc.l    vermelho_a_estado_40                        ; [03] $31FD4
    dc.l    vermelho_a_estado_40                        ; [04] $31FD4
    dc.l    vermelho_a_estado_40                        ; [05] $31FD4
    dc.l    vermelho_a_estado_40                        ; [06] $31FD4
    dc.w    $0000,$00FF,$0000,$0000                     ; 32670

script_32678:                    ; 32678  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur  30  flags 1  dx   -6  dy    0  quadro  625   caixa [-6, 18, -60, 0]
    dc.b    $1E,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71
    dc.w    $8126,$0EE8,$0000,$00FF,$0000,$0000         ; 32686

script_32692:                    ; 32692  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   6  flags 1  dx   10  dy   11  quadro  613   caixa [-22, 2, -71, -11]
    ; dur   6  flags 1  dx    9  dy   12  quadro  614   caixa [-21, 3, -72, -12]
    ; dur   6  flags 1  dx    6  dy    2  quadro  615   caixa [-18, 6, -62, -2]
    ; dur   6  flags 1  dx    7  dy    3  quadro  616   caixa [-19, 5, -63, -3]
    dc.b    $06,$01,$00,$0A,$00,$0B,$EA,$02,$B9,$F5,$02,$65
    dc.b    $06,$01,$00,$09,$00,$0C,$EB,$03,$B8,$F4,$02,$66
    dc.b    $06,$01,$00,$06,$00,$02,$EE,$06,$C2,$FE,$02,$67
    dc.b    $06,$01,$00,$07,$00,$03,$ED,$05,$C1,$FD,$02,$68
    dc.w    $8121,$FEE8,$8121,$FFE8,$8121,$02F1,$8121,$01F1; 326C4
    dc.w    $0000,$00FF,$0000,$0000                     ; 326D4

script_326DC:                    ; 326DC  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   6  flags 1  dx    7  dy    3  quadro  616   caixa [-19, 5, -63, -3]
    ; dur   6  flags 1  dx    6  dy    2  quadro  615   caixa [-18, 6, -62, -2]
    ; dur   6  flags 1  dx    9  dy   12  quadro  614   caixa [-21, 3, -72, -12]
    ; dur   6  flags 1  dx   10  dy   11  quadro  613   caixa [-22, 2, -71, -11]
    dc.b    $06,$01,$00,$07,$00,$03,$ED,$05,$C1,$FD,$02,$68
    dc.b    $06,$01,$00,$06,$00,$02,$EE,$06,$C2,$FE,$02,$67
    dc.b    $06,$01,$00,$09,$00,$0C,$EB,$03,$B8,$F4,$02,$66
    dc.b    $06,$01,$00,$0A,$00,$0B,$EA,$02,$B9,$F5,$02,$65
    dc.w    $8121,$01F1,$8121,$02F1,$8121,$FFE8,$8121,$FEE8; 3270E
    dc.w    $0000,$00FF,$0000,$0000                     ; 3271E

script_32726:                    ; 32726  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   4  flags 1  dx   10  dy   11  quadro  613   caixa [-22, 2, -71, -11]
    ; dur   4  flags 1  dx    9  dy   12  quadro  614   caixa [-21, 3, -72, -12]
    ; dur   4  flags 1  dx    6  dy    2  quadro  615   caixa [-18, 6, -62, -2]
    ; dur   4  flags 1  dx    7  dy    3  quadro  616   caixa [-19, 5, -63, -3]
    dc.b    $04,$01,$00,$0A,$00,$0B,$EA,$02,$B9,$F5,$02,$65
    dc.b    $04,$01,$00,$09,$00,$0C,$EB,$03,$B8,$F4,$02,$66
    dc.b    $04,$01,$00,$06,$00,$02,$EE,$06,$C2,$FE,$02,$67
    dc.b    $04,$01,$00,$07,$00,$03,$ED,$05,$C1,$FD,$02,$68
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 32758

script_32762:                    ; 32762  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   6  flags 1  dx   -5  dy    0  quadro  617   caixa [-7, 17, -60, 0]
    ; dur   6  flags 1  dx   -6  dy    5  quadro  618   caixa [-6, 18, -65, -5]
    ; dur   6  flags 1  dx    4  dy    3  quadro  619   caixa [-16, 8, -63, -3]
    ; dur   6  flags 1  dx   -4  dy    3  quadro  620   caixa [-8, 16, -63, -3]
    dc.b    $06,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$69
    dc.b    $06,$01,$FF,$FA,$00,$05,$FA,$12,$BF,$FB,$02,$6A
    dc.b    $06,$01,$00,$04,$00,$03,$F0,$08,$C1,$FD,$02,$6B
    dc.b    $06,$01,$FF,$FC,$00,$03,$F8,$10,$C1,$FD,$02,$6C
    dc.w    $8122,$0BEE,$8122,$0CEA,$8122,$02EB,$8122,$0AEC; 32794
    dc.w    $0000,$00FF,$0000,$0000                     ; 327A4

script_327AC:                    ; 327AC  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   6  flags 1  dx   -4  dy    3  quadro  620   caixa [-8, 16, -63, -3]
    ; dur   6  flags 1  dx    4  dy    3  quadro  619   caixa [-16, 8, -63, -3]
    ; dur   6  flags 1  dx   -6  dy    5  quadro  618   caixa [-6, 18, -65, -5]
    ; dur   6  flags 1  dx   -5  dy    0  quadro  617   caixa [-7, 17, -60, 0]
    dc.b    $06,$01,$FF,$FC,$00,$03,$F8,$10,$C1,$FD,$02,$6C
    dc.b    $06,$01,$00,$04,$00,$03,$F0,$08,$C1,$FD,$02,$6B
    dc.b    $06,$01,$FF,$FA,$00,$05,$FA,$12,$BF,$FB,$02,$6A
    dc.b    $06,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$69
    dc.w    $8122,$0AEC,$8122,$02EB,$8122,$0CEA,$8122,$0BEE; 327DE
    dc.w    $0000,$00FF,$0000,$0000                     ; 327EE

script_327F6:                    ; 327F6  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   4  flags 1  dx   -5  dy    0  quadro  617   caixa [-7, 17, -60, 0]
    ; dur   4  flags 1  dx   -6  dy    5  quadro  618   caixa [-6, 18, -65, -5]
    ; dur   4  flags 1  dx    4  dy    3  quadro  619   caixa [-16, 8, -63, -3]
    ; dur   4  flags 1  dx   -4  dy    3  quadro  620   caixa [-8, 16, -63, -3]
    dc.b    $04,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$69
    dc.b    $04,$01,$FF,$FA,$00,$05,$FA,$12,$BF,$FB,$02,$6A
    dc.b    $04,$01,$00,$04,$00,$03,$F0,$08,$C1,$FD,$02,$6B
    dc.b    $04,$01,$FF,$FC,$00,$03,$F8,$10,$C1,$FD,$02,$6C
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 32828

script_32832:                    ; 32832  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   6  flags 1  dx    2  dy    0  quadro  621   caixa [-14, 10, -60, 0]
    ; dur   6  flags 1  dx   -5  dy    0  quadro  622   caixa [-7, 17, -60, 0]
    ; dur   6  flags 1  dx   -2  dy   -2  quadro  623   caixa [-10, 14, -58, 2]
    ; dur   6  flags 1  dx   -5  dy   -2  quadro  624   caixa [-7, 17, -58, 2]
    dc.b    $06,$01,$00,$02,$00,$00,$F2,$0A,$C4,$00,$02,$6D
    dc.b    $06,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$6E
    dc.b    $06,$01,$FF,$FE,$FF,$FE,$F6,$0E,$C6,$02,$02,$6F
    dc.b    $06,$01,$FF,$FB,$FF,$FE,$F9,$11,$C6,$02,$02,$70
    dc.w    $8123,$07EC,$8123,$0EEA,$8123,$0BEE,$8123,$0EEC; 32864
    dc.w    $0000,$00FF,$0000,$0000                     ; 32874

script_3287C:                    ; 3287C  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   4  flags 1  dx    2  dy    0  quadro  621   caixa [-14, 10, -60, 0]
    ; dur   4  flags 1  dx   -5  dy    0  quadro  622   caixa [-7, 17, -60, 0]
    ; dur   4  flags 1  dx   -2  dy   -2  quadro  623   caixa [-10, 14, -58, 2]
    ; dur   4  flags 1  dx   -5  dy   -2  quadro  624   caixa [-7, 17, -58, 2]
    dc.b    $04,$01,$00,$02,$00,$00,$F2,$0A,$C4,$00,$02,$6D
    dc.b    $04,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$6E
    dc.b    $04,$01,$FF,$FE,$FF,$FE,$F6,$0E,$C6,$02,$02,$6F
    dc.b    $04,$01,$FF,$FB,$FF,$FE,$F9,$11,$C6,$02,$02,$70
    dc.w    $8123,$07EC,$8123,$0EEA,$8123,$0BEE,$8123,$0EEC; 328AE
    dc.w    $0000,$00FF,$0000,$0000                     ; 328BE

script_328C6:                    ; 328C6  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   4  flags 1  dx    2  dy    0  quadro  621   caixa [-14, 10, -60, 0]
    ; dur   4  flags 1  dx   -5  dy    0  quadro  622   caixa [-7, 17, -60, 0]
    ; dur   4  flags 1  dx   -2  dy   -2  quadro  623   caixa [-10, 14, -58, 2]
    ; dur   4  flags 1  dx   -5  dy   -2  quadro  624   caixa [-7, 17, -58, 2]
    dc.b    $04,$01,$00,$02,$00,$00,$F2,$0A,$C4,$00,$02,$6D
    dc.b    $04,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$6E
    dc.b    $04,$01,$FF,$FE,$FF,$FE,$F6,$0E,$C6,$02,$02,$6F
    dc.b    $04,$01,$FF,$FB,$FF,$FE,$F9,$11,$C6,$02,$02,$70
    dc.w    $FFFF,$0504,$0000,$3C78,$D8E2               ; 328F8

; --------------------------------------------------------------------------------
vermelho_a_estado_33:
    move.b  d1, d7                                  ; 32902  1e01
    dc.w    $FFFA,$0000,$FA12,$C400,$0271,$FFFF,$0000,$00FF; 32904
    dc.w    $0000,$0000                                 ; 32914

script_32918:                    ; 32918  script de 12 bytes por passo, 7 passos
    dc.w    7
    ; dur  30  flags 1  dx   -6  dy    0  quadro  625   caixa [-6, 18, -60, 0]
    ; dur   4  flags 1  dx   -6  dy    0  quadro  625   caixa [-6, 18, -60, 0]
    ; dur   8  flags 1  dx    0  dy    0  quadro  626   caixa [-12, 12, -60, 0]
    ; dur  18  flags 1  dx    4  dy    0  quadro  627   caixa [-16, 8, -60, 0]
    ; dur   8  flags 1  dx    8  dy    0  quadro  628   caixa [-20, 4, -60, 0]
    ; dur  30  flags 1  dx    4  dy    0  quadro  627   caixa [-16, 8, -60, 0]
    ; dur   4  flags 1  dx    0  dy    0  quadro  626   caixa [-12, 12, -60, 0]
    dc.b    $1E,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71
    dc.b    $04,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71
    dc.b    $08,$01,$00,$00,$00,$00,$F4,$0C,$C4,$00,$02,$72
    dc.b    $12,$01,$00,$04,$00,$00,$F0,$08,$C4,$00,$02,$73
    dc.b    $08,$01,$00,$08,$00,$00,$EC,$04,$C4,$00,$02,$74
    dc.b    $1E,$01,$00,$04,$00,$00,$F0,$08,$C4,$00,$02,$73
    dc.b    $04,$01,$00,$00,$00,$00,$F4,$0C,$C4,$00,$02,$72
    dc.w    $8126,$0EE8,$8126,$0EE8,$8126,$08E9,$8126,$04EA; 3296E
    dc.w    $8126,$FFEA,$8126,$04EA,$8126,$08E9,$0504,$0000; 3297E
    dc.w    $0034,$D0F0                                 ; 3298E

script_32992:                    ; 32992  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur 255  flags 1  dx    0  dy   -4  quadro  636   caixa [-12, 12, -56, 4]
    dc.b    $FF,$01,$00,$00,$FF,$FC,$F4,$0C,$C8,$04,$02,$7C
    dc.w    $8126,$09EC,$0000,$00FF,$0000,$0000         ; 329A0

script_329AC:                    ; 329AC  script de 12 bytes por passo, 5 passos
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
    dc.w    $8124,$F9E4,$8124,$F9E4,$8124,$F9E4,$8124,$03E2; 329EA
    dc.w    $8124,$F9E4,$0000,$00FF,$0000,$0000         ; 329FA

script_32A06:                    ; 32A06  script de 12 bytes por passo, 5 passos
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
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 32A44

script_32A4E:                    ; 32A4E  script de 12 bytes por passo, 6 passos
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
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 32A98

script_32AA2:                    ; 32AA2  script de 12 bytes por passo, 3 passos
    dc.w    3
    ; dur  10  flags 1  dx   -6  dy    0  quadro  625   caixa [-6, 18, -60, 0]
    ; dur   8  flags 1  dx    5  dy    0  quadro  637   caixa [-5, -5, 40, 40]
    ; dur   8  flags 1  dx    5  dy    0  quadro  637   caixa [-5, -5, 40, 40]
    dc.b    $0A,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71
    dc.b    $08,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D
    dc.b    $08,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D
    dc.w    $8126,$0EE8,$8129,$F400,$812A,$0200,$0000,$00FF; 32AC8
    dc.w    $0000,$0000                                 ; 32AD8

script_32ADC:                    ; 32ADC  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur   8  flags 1  dx    5  dy    0  quadro  637   caixa [-5, -5, 40, 40]
    dc.b    $08,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D
    dc.w    $FFFF,$0003,$2B00,$0003,$2B30,$0003,$2B60,$0508; 32AEA
    dc.w    $0000,$F808,$F4FF                           ; 32AFA

script_32B00:                    ; 32B00  script de 12 bytes por passo, 3 passos
    dc.w    3
    ; dur   4  flags 1  dx   -8  dy    0  quadro  272   caixa [8, 8, 40, 40]
    ; dur   4  flags 1  dx   -4  dy    0  quadro  273   caixa [4, 4, 40, 40]
    ; dur   4  flags 1  dx   -6  dy    0  quadro  274   caixa [6, 6, 40, 40]
    dc.b    $04,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$01,$10
    dc.b    $04,$01,$FF,$FC,$00,$00,$04,$04,$28,$28,$01,$11
    dc.b    $04,$01,$FF,$FA,$00,$00,$06,$06,$28,$28,$01,$12
    dc.w    $FFFF,$0508,$0001,$F808,$F4FF               ; 32B26

script_32B30:                    ; 32B30  script de 12 bytes por passo, 3 passos
    dc.w    3
    ; dur   4  flags 1  dx   -8  dy    0  quadro  272   caixa [8, 8, 40, 40]
    ; dur   4  flags 1  dx   -4  dy    0  quadro  273   caixa [4, 4, 40, 40]
    ; dur   4  flags 1  dx   -6  dy    0  quadro  274   caixa [6, 6, 40, 40]
    dc.b    $04,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$01,$10
    dc.b    $04,$01,$FF,$FC,$00,$00,$04,$04,$28,$28,$01,$11
    dc.b    $04,$01,$FF,$FA,$00,$00,$06,$06,$28,$28,$01,$12
    dc.w    $FFFF,$0508,$0002,$F808,$F4FF               ; 32B56

script_32B60:                    ; 32B60  script de 12 bytes por passo, 3 passos
    dc.w    3
    ; dur   4  flags 1  dx   -8  dy    0  quadro  272   caixa [8, 8, 40, 40]
    ; dur   4  flags 1  dx   -4  dy    0  quadro  273   caixa [4, 4, 40, 40]
    ; dur   4  flags 1  dx   -6  dy    0  quadro  274   caixa [6, 6, 40, 40]
    dc.b    $04,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$01,$10
    dc.b    $04,$01,$FF,$FC,$00,$00,$04,$04,$28,$28,$01,$11
    dc.b    $04,$01,$FF,$FA,$00,$00,$06,$06,$28,$28,$01,$12
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 32B86

script_32B90:                    ; 32B90  script de 12 bytes por passo, 3 passos
    dc.w    3
    ; dur   6  flags 1  dx   -1  dy   33  quadro  277   caixa [1, 1, 7, 7]
    ; dur   4  flags 1  dx    0  dy    7  quadro  275   caixa [0, 0, 33, 33]
    ; dur   4  flags 1  dx    1  dy   17  quadro  276   caixa [-1, -1, 23, 23]
    dc.b    $06,$01,$FF,$FF,$00,$21,$01,$01,$07,$07,$01,$15
    dc.b    $04,$01,$00,$00,$00,$07,$00,$00,$21,$21,$01,$13
    dc.b    $04,$01,$00,$01,$00,$11,$FF,$FF,$17,$17,$01,$14
    dc.w    $FFFF,$4E71,$4E71,$7063,$1D7C,$0010,$00F0,$612C; 32BB6
    dc.w    $1D7C,$0010,$00BF,$4E75                     ; 32BC6

; --------------------------------------------------------------------------------
sub_32BCE:
    moveq   #$64, d0                                ; 32BCE  7064
    move.b  #$10, $f0(a6)                           ; 32BD0  1d7c001000f0  acoplado.energia
    bsr.b   sub_32BF2                               ; 32BD6  611a
    move.b  #$11, $bf(a6)                           ; 32BD8  1d7c001100bf  acoplado.variante
    rts                                             ; 32BDE  4e75

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_32BE0:
    moveq   #$65, d0                                ; 32BE0  7065
    move.b  #$10, $f0(a6)                           ; 32BE2  1d7c001000f0  acoplado.energia
    bsr.b   sub_32BF2                               ; 32BE8  6108
    move.b  #$12, $bf(a6)                           ; 32BEA  1d7c001200bf  acoplado.variante
    rts                                             ; 32BF0  4e75

; --------------------------------------------------------------------------------
sub_32BF2:
    move.w  d0, -(a7)                               ; 32BF2  3f00
    lea.l   $32c3c(pc), a0                          ; 32BF4  41fa0046  dragao_vermelho_b
    move.l  a0, $2(a6)                              ; 32BF8  2d480002  manipulador
    lea.l   $33798(pc), a0                          ; 32BFC  41fa0b9a  script_33798
    move.l  a0, $28(a6)                             ; 32C00  2d480028  script
    move.w  #$f40c, $52(a6)                         ; 32C04  3d7cf40c0052
    move.b  #$44, $b(a6)                            ; 32C0A  1d7c0044000b  paleta
    move.b  #$1, $24(a6)                            ; 32C10  1d7c00010024  duracao_do_passo
    move.b  #$20, $70(a6)                           ; 32C16  1d7c00200070  energia
    move.b  #$10, $73(a6)                           ; 32C1C  1d7c00100073  golpes_que_da
    move.b  #$30, $72(a6)                           ; 32C22  1d7c00300072  golpes_que_recebe
    jsr     aloca_paleta                            ; 32C28  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    jsr     sub_0C174                               ; 32C2E  4eb90000c174
    move.w  (a7)+, d0                               ; 32C34  301f
    jmp     monta_cavaleiro                         ; 32C36  4ef90000af12

; --------------------------------------------------------------------------------
; Manipulador de objeto.
dragao_vermelho_b:
    tst.b   $ec9f.w                                 ; 32C3C  4a38ec9f  magia_em_curso
    beq.b   loc_32C48                               ; 32C40  6706
    jmp     sub_0A8A0                               ; 32C42  4ef90000a8a0
loc_32C48:
    tst.b   $64(a6)                                 ; 32C48  4a2e0064  espera
    beq.b   loc_32C6A                               ; 32C4C  671c
    subq.b  #$1, $64(a6)                            ; 32C4E  532e0064  espera
    move.b  $58(a6), d0                             ; 32C52  102e0058  colisao
    andi.b  #$c0, d0                                ; 32C56  020000c0
    bne.b   loc_32C6A                               ; 32C5A  660e
    cmpi.b  #$8, $64(a6)                            ; 32C5C  0c2e00080064  espera
    bcs.b   loc_32C6A                               ; 32C62  6506
    move.b  #$7, $64(a6)                            ; 32C64  1d7c00070064  espera
loc_32C6A:
    bclr.b  #$2, $0(a6)                             ; 32C6A  08ae00020000  flags
    beq.b   loc_32C86                               ; 32C70  6714
    jmp     sub_0CBDE                               ; 32C72  4ef90000cbde

; --------------------------------------------------------------------------------
sub_32C78:
    bsr.w   sub_333BA                               ; 32C78  61000740
    move.b  $8b(a6), d0                             ; 32C7C  102e008b  acoplado.paleta
    jsr     monta_cavaleiro                         ; 32C80  4eb90000af12  Mostra o cavaleiro sobre a montaria.
loc_32C86:
    jsr     restaura_posicao                        ; 32C86  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    jsr     ia_sorteia_temperamento                 ; 32C8C  4eb900018c76  A cada 128 quadros troca +$3D.
    addq.w  #$1, $26(a6)                            ; 32C92  526e0026  temporizador
    bclr.b  #$7, $d(a6)                             ; 32C96  08ae0007000d
    tst.b   $79(a6)                                 ; 32C9C  4a2e0079  golpe_recebido
    beq.b   loc_32CC8                               ; 32CA0  6726
    tst.b   $7b(a6)                                 ; 32CA2  4a2e007b  vulnerabilidade
    bpl.b   loc_32CB2                               ; 32CA6  6a0a
    clr.b   $79(a6)                                 ; 32CA8  422e0079  golpe_recebido
    clr.b   $7a(a6)                                 ; 32CAC  422e007a
    bra.b   loc_32CC8                               ; 32CB0  6016
loc_32CB2:
    lea.l   $3373c(pc), a0                          ; 32CB2  41fa0a88  tabela_3373C
    moveq   #$0, d0                                 ; 32CB6  7000
    move.b  $79(a6), d0                             ; 32CB8  102e0079  golpe_recebido
    subq.w  #$1, d0                                 ; 32CBC  5340
    add.w   d0, d0                                  ; 32CBE  d040
    add.w   d0, d0                                  ; 32CC0  d040
    movea.l (a0, d0.w), a0                          ; 32CC2  20700000
    jsr     (a0)                                    ; 32CC6  4e90
loc_32CC8:
    btst.b  #$3, $0(a6)                             ; 32CC8  082e00030000  flags
    bne.b   loc_32D0C                               ; 32CCE  663c
    cmpi.b  #$c, $22(a6)                            ; 32CD0  0c2e000c0022  estado
    bne.b   loc_32CDC                               ; 32CD6  6604
    addq.w  #$8, $26(a6)                            ; 32CD8  506e0026  temporizador
loc_32CDC:
    cmpi.b  #$d, $22(a6)                            ; 32CDC  0c2e000d0022  estado
    beq.b   loc_32D08                               ; 32CE2  6724
    cmpi.b  #$e, $22(a6)                            ; 32CE4  0c2e000e0022  estado
    beq.b   loc_32D0C                               ; 32CEA  6720
    cmpi.w  #$1500, $54(a6)                         ; 32CEC  0c6e15000054  altura_do_chao
    bcs.b   loc_32D0C                               ; 32CF2  6518
    cmpi.w  #$1400, $18(a6)                         ; 32CF4  0c6e14000018  y
    bcs.b   loc_32D0C                               ; 32CFA  6510
    subq.w  #$1, $ed5a.w                            ; 32CFC  5378ed5a  inimigos_vivos
    moveq   #$2, d1                                 ; 32D00  7202
    jsr     ia_perde_registro                       ; 32D02  4eb9000195b2  Libera o registro e conta a derrota.
loc_32D08:
    bsr.w   sub_335FC                               ; 32D08  610008f2
loc_32D0C:
    moveq   #$0, d6                                 ; 32D0C  7c00
    moveq   #$0, d7                                 ; 32D0E  7e00
    movea.w $38(a6), a4                             ; 32D10  386e0038  registro_de_ia
    lea.l   $336d4(pc), a0                          ; 32D14  41fa09be  tabela_de_estados_vermelho_b
    moveq   #$0, d0                                 ; 32D18  7000
    move.b  $22(a6), d0                             ; 32D1A  102e0022  estado
    add.w   d0, d0                                  ; 32D1E  d040
    add.w   d0, d0                                  ; 32D20  d040
    movea.l (a0, d0.w), a0                          ; 32D22  20700000
    jmp     (a0)                                    ; 32D26  4ed0
loc_32D28:
    move.b  #$0, $22(a6)                            ; 32D28  1d7c00000022  estado
    lea.l   $33798(pc), a0                          ; 32D2E  41fa0a68  script_33798
    move.l  a0, $28(a6)                             ; 32D32  2d480028  script
    clr.b   $23(a6)                                 ; 32D36  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 32D3A  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 32D40  7000
    move.w  d0, $40(a6)                             ; 32D42  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 32D46  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 32D4A  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 32D4E  3d40004a  alvo_vel_z

; --------------------------------------------------------------------------------
vermelho_b_estado_00:
    tst.w   $74(a6)                                 ; 32D52  4a6e0074  parametro_de_aparicao
    beq.b   loc_32D7E                               ; 32D56  6726
    cmpi.w  #$1000, $74(a6)                         ; 32D58  0c6e10000074  parametro_de_aparicao
    bcs.b   loc_32D72                               ; 32D5E  6512
    move.w  $74(a6), d0                             ; 32D60  302e0074  parametro_de_aparicao
    andi.w  #$f, d0                                 ; 32D64  0240000f
    cmp.w   $ed5a.w, d0                             ; 32D68  b078ed5a  inimigos_vivos
    bcc.b   loc_32D7A                               ; 32D6C  640c
    bra.w   loc_33618                               ; 32D6E  600008a8
loc_32D72:
    subq.w  #$1, $74(a6)                            ; 32D72  536e0074  parametro_de_aparicao
    bra.w   loc_33618                               ; 32D76  600008a0
loc_32D7A:
    clr.w   $74(a6)                                 ; 32D7A  426e0074  parametro_de_aparicao
loc_32D7E:
    bsr.w   vermelho_b_estado_25                    ; 32D7E  6100058c
    tst.w   d3                                      ; 32D82  4a43
    bpl.w   loc_33328                               ; 32D84  6a0005a2
    tst.b   $1(a4)                                  ; 32D88  4a2c0001
    beq.w   loc_33618                               ; 32D8C  6700088a
loc_32D90:
    move.b  #$1, $22(a6)                            ; 32D90  1d7c00010022  estado
    clr.b   $23(a6)                                 ; 32D96  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 32D9A  1d7c00010024  duracao_do_passo
    moveq   #$20, d0                                ; 32DA0  7020
    move.w  d0, $42(a6)                             ; 32DA2  3d400042  acel_x
    move.w  d0, $48(a6)                             ; 32DA6  3d400048  acel_z

; --------------------------------------------------------------------------------
vermelho_b_estado_01:
    bsr.w   vermelho_b_estado_25                    ; 32DAA  61000560
    tst.w   d3                                      ; 32DAE  4a43
    bpl.w   loc_33328                               ; 32DB0  6a000576
    cmpi.b  #$1, $24(a6)                            ; 32DB4  0c2e00010024  duracao_do_passo
    bne.w   loc_33618                               ; 32DBA  6600085c
    tst.b   $1(a4)                                  ; 32DBE  4a2c0001
    beq.w   loc_32D28                               ; 32DC2  6700ff64
    move.b  $8(a6), d0                              ; 32DC6  102e0008  numero_do_slot
    lea.l   $c000.w, a5                             ; 32DCA  4bf8c000  objetos
    move.w  #$ffc0, d7                              ; 32DCE  3e3cffc0
    cmp.b   $ed5c.w, d0                             ; 32DD2  b038ed5c  vaga_p1_esquerda
    beq.w   loc_32E8A                               ; 32DD6  670000b2
    move.w  #$40, d7                                ; 32DDA  3e3c0040
    cmp.b   $ed5d.w, d0                             ; 32DDE  b038ed5d  vaga_p1_direita
    beq.w   loc_32E8A                               ; 32DE2  670000a6
    lea.l   $c200.w, a5                             ; 32DE6  4bf8c200  objeto_jogador2
    move.w  #$ffc0, d7                              ; 32DEA  3e3cffc0
    cmp.b   $ed5e.w, d0                             ; 32DEE  b038ed5e  vaga_p2_esquerda
    beq.w   loc_32E8A                               ; 32DF2  67000096
    move.w  #$40, d7                                ; 32DF6  3e3c0040
    cmp.b   $ed5f.w, d0                             ; 32DFA  b038ed5f  vaga_p2_direita
    beq.w   loc_32E8A                               ; 32DFE  6700008a
    moveq   #$0, d7                                 ; 32E02  7e00
    move.w  #$2, d0                                 ; 32E04  303c0002
    move.w  #$6, d3                                 ; 32E08  363c0006
    lea.l   $ed5c.w, a0                             ; 32E0C  41f8ed5c  vaga_p1_esquerda
    lea.l   $c200.w, a3                             ; 32E10  47f8c200  objeto_jogador2
    lea.l   $c000.w, a5                             ; 32E14  4bf8c000  objetos
    cmpi.b  #$2, $1(a4)                             ; 32E18  0c2c00020001
    beq.b   loc_32E34                               ; 32E1E  6714
    move.w  #$6, d0                                 ; 32E20  303c0006
    move.w  #$2, d3                                 ; 32E24  363c0002
    lea.l   $ed5e.w, a0                             ; 32E28  41f8ed5e  vaga_p2_esquerda
    lea.l   $c000.w, a3                             ; 32E2C  47f8c000  objetos
    lea.l   $c200.w, a5                             ; 32E30  4bf8c200  objeto_jogador2
loc_32E34:
    tst.w   (a4, d0.w)                              ; 32E34  4a740000
    bmi.b   loc_32E42                               ; 32E38  6b08
    tst.b   (a0)+                                   ; 32E3A  4a18
    beq.b   loc_32E8A                               ; 32E3C  674c
    tst.b   (a0)+                                   ; 32E3E  4a18
    beq.b   loc_32E8A                               ; 32E40  6748
loc_32E42:
    movea.l a3, a5                                  ; 32E42  2a4b
    move.w  $2c(a5), d1                             ; 32E44  322d002c
    sub.w   $2c(a6), d1                             ; 32E48  926e002c  x_base
    move.w  $30(a5), d2                             ; 32E4C  342d0030
    sub.w   $30(a6), d2                             ; 32E50  946e0030  z_base
    move.l  (a4, d3.w), d0                          ; 32E54  20343000
    lea.l   $33678(pc), a1                          ; 32E58  43fa081e
    moveq   #$0, d3                                 ; 32E5C  7600
    move.b  $3d(a6), d3                             ; 32E5E  162e003d  temperamento
    add.w   d3, d3                                  ; 32E62  d643
    add.b   $8(a6), d3                              ; 32E64  d62e0008  numero_do_slot
    andi.w  #$e, d3                                 ; 32E68  0243000e
    move.w  (a1, d3.w), d3                          ; 32E6C  36313000
    sub.l   d0, d3                                  ; 32E70  9680
    bcs.b   loc_32EDE                               ; 32E72  656a
    neg.w   d1                                      ; 32E74  4441
    neg.w   d2                                      ; 32E76  4442
    cmpi.w  #$200, d3                               ; 32E78  0c430200
    bcc.b   loc_32EDE                               ; 32E7C  6460
    clr.w   $44(a6)                                 ; 32E7E  426e0044  alvo_vel_x
    clr.w   $4a(a6)                                 ; 32E82  426e004a  alvo_vel_z
    bra.w   loc_32F7E                               ; 32E86  600000f6
loc_32E8A:
    move.w  $2c(a5), d1                             ; 32E8A  322d002c
    add.w   d7, d1                                  ; 32E8E  d247
    sub.w   $2c(a6), d1                             ; 32E90  926e002c  x_base
    move.w  $30(a5), d2                             ; 32E94  342d0030
    sub.w   $30(a6), d2                             ; 32E98  946e0030  z_base
    move.w  d2, d3                                  ; 32E9C  3602
    bpl.b   loc_32EA2                               ; 32E9E  6a02
    neg.w   d3                                      ; 32EA0  4443
loc_32EA2:
    cmpi.w  #$3, d3                                 ; 32EA2  0c430003
    bcc.b   loc_32EDE                               ; 32EA6  6436
    tst.w   d7                                      ; 32EA8  4a47
    beq.b   loc_32EDE                               ; 32EAA  6732
    bpl.b   loc_32EB4                               ; 32EAC  6a06
    move.w  d1, d3                                  ; 32EAE  3601
    bmi.b   loc_32EDE                               ; 32EB0  6b2c
    bra.b   loc_32EBA                               ; 32EB2  6006
loc_32EB4:
    move.w  d1, d3                                  ; 32EB4  3601
    bpl.b   loc_32EDE                               ; 32EB6  6a26
    neg.w   d3                                      ; 32EB8  4443
loc_32EBA:
    cmpi.w  #$10, d3                                ; 32EBA  0c430010
    bcs.b   loc_32EDE                               ; 32EBE  651e
    tst.b   $64(a6)                                 ; 32EC0  4a2e0064  espera
    bne.b   loc_32EDE                               ; 32EC4  6618
    move.w  $ed32.w, d4                             ; 32EC6  3838ed32  camera_x
    addi.w  #$a0, d4                                ; 32ECA  064400a0
    sub.w   $2c(a6), d4                             ; 32ECE  986e002c  x_base
    bpl.b   loc_32ED6                               ; 32ED2  6a02
    neg.w   d4                                      ; 32ED4  4444
loc_32ED6:
    cmpi.w  #$a0, d4                                ; 32ED6  0c4400a0
    bcs.w   loc_3305A                               ; 32EDA  6500017e
loc_32EDE:
    moveq   #$0, d6                                 ; 32EDE  7c00
    tst.w   d7                                      ; 32EE0  4a47
    bmi.b   loc_32EEA                               ; 32EE2  6b06
    bne.b   loc_32EF6                               ; 32EE4  6610
    tst.w   d1                                      ; 32EE6  4a41
    bpl.b   loc_32EF6                               ; 32EE8  6a0c
loc_32EEA:
    bsr.b   sub_32F06                               ; 32EEA  611a
    tst.w   d0                                      ; 32EEC  4a40
    bmi.w   loc_33044                               ; 32EEE  6b000154
    bra.w   loc_32F7E                               ; 32EF2  6000008a
loc_32EF6:
    neg.w   d1                                      ; 32EF6  4441
    bsr.b   sub_32F06                               ; 32EF8  610c
    tst.w   d0                                      ; 32EFA  4a40
    bmi.w   loc_33044                               ; 32EFC  6b000146
    neg.w   $44(a6)                                 ; 32F00  446e0044  alvo_vel_x
    bra.b   loc_32F7E                               ; 32F04  6078

; --------------------------------------------------------------------------------
sub_32F06:
    tst.w   d1                                      ; 32F06  4a41
    bpl.b   sub_32F4C                               ; 32F08  6a42
    tst.b   $64(a6)                                 ; 32F0A  4a2e0064  espera
    beq.b   loc_32F1A                               ; 32F0E  670a
    bsr.w   sub_32F4C                               ; 32F10  6100003a
    neg.w   $44(a6)                                 ; 32F14  446e0044  alvo_vel_x
    rts                                             ; 32F18  4e75
loc_32F1A:
    neg.w   d1                                      ; 32F1A  4441
    cmpi.w  #$10, d1                                ; 32F1C  0c410010
    bcc.b   loc_32F2C                               ; 32F20  640a
    tst.w   d2                                      ; 32F22  4a42
    beq.b   sub_32F4C                               ; 32F24  6726
    bset.b  #$1, d6                                 ; 32F26  08c60001
    bra.b   loc_32F50                               ; 32F2A  6024
loc_32F2C:
    bset.b  #$1, d6                                 ; 32F2C  08c60001
    move.w  d2, d3                                  ; 32F30  3602
    bpl.b   loc_32F36                               ; 32F32  6a02
    neg.w   d3                                      ; 32F34  4443
loc_32F36:
    cmpi.w  #$10, d3                                ; 32F36  0c430010
    bcs.b   loc_32F48                               ; 32F3A  650c
    tst.b   d7                                      ; 32F3C  4a07
    beq.b   loc_32F60                               ; 32F3E  6720
    cmpi.w  #$50, d1                                ; 32F40  0c410050
    bcc.b   loc_32F7A                               ; 32F44  6434
    bra.b   loc_32F60                               ; 32F46  6018
loc_32F48:
    neg.w   d2                                      ; 32F48  4442
    bra.b   loc_32F54                               ; 32F4A  6008

; --------------------------------------------------------------------------------
sub_32F4C:
    bset.b  #$0, d6                                 ; 32F4C  08c60000
loc_32F50:
    tst.w   d2                                      ; 32F50  4a42
    beq.b   loc_32F60                               ; 32F52  670c
loc_32F54:
    bpl.b   loc_32F5C                               ; 32F54  6a06
    bset.b  #$2, d6                                 ; 32F56  08c60002
    bra.b   loc_32F60                               ; 32F5A  6004
loc_32F5C:
    bset.b  #$3, d6                                 ; 32F5C  08c60003
loc_32F60:
    lea.l   $33694(pc), a0                          ; 32F60  41fa0732
    andi.w  #$f, d6                                 ; 32F64  0246000f
    add.w   d6, d6                                  ; 32F68  dc46
    add.w   d6, d6                                  ; 32F6A  dc46
    adda.w  d6, a0                                  ; 32F6C  d0c6
    move.w  (a0)+, $44(a6)                          ; 32F6E  3d580044  alvo_vel_x
    move.w  (a0)+, $4a(a6)                          ; 32F72  3d58004a  alvo_vel_z
    moveq   #$0, d0                                 ; 32F76  7000
    rts                                             ; 32F78  4e75
loc_32F7A:
    moveq   #$ff, d0                                ; 32F7A  70ff
    rts                                             ; 32F7C  4e75
loc_32F7E:
    move.b  $58(a6), d0                             ; 32F7E  102e0058  colisao
    andi.w  #$c0, d0                                ; 32F82  024000c0
    beq.b   loc_32FA2                               ; 32F86  671a
    move.w  $40(a6), d1                             ; 32F88  322e0040  vel_x
    btst.b  #$6, d0                                 ; 32F8C  08000006
    bne.b   loc_32F94                               ; 32F90  6602
    neg.w   d1                                      ; 32F92  4441
loc_32F94:
    tst.w   d1                                      ; 32F94  4a41
    bmi.b   loc_32FA2                               ; 32F96  6b0a
    cmpi.w  #$41, $66(a6)                           ; 32F98  0c6e00410066  altura_do_degrau
    bcs.w   loc_3316C                               ; 32F9E  650001cc
loc_32FA2:
    moveq   #$0, d1                                 ; 32FA2  7200
    move.w  $2c(a5), d0                             ; 32FA4  302d002c
    sub.w   $2c(a6), d0                             ; 32FA8  906e002c  x_base
    beq.b   loc_32FD0                               ; 32FAC  6722
    tst.w   d0                                      ; 32FAE  4a40
    bpl.b   loc_32FC2                               ; 32FB0  6a10
    bset.b  #$7, $c(a6)                             ; 32FB2  08ee0007000c  direcao(b7)/costas(b4)
    tst.w   $44(a6)                                 ; 32FB8  4a6e0044  alvo_vel_x
    bmi.b   loc_32FD0                               ; 32FBC  6b12
    moveq   #$1, d1                                 ; 32FBE  7201
    bra.b   loc_32FD0                               ; 32FC0  600e
loc_32FC2:
    bclr.b  #$7, $c(a6)                             ; 32FC2  08ae0007000c  direcao(b7)/costas(b4)
    tst.w   $44(a6)                                 ; 32FC8  4a6e0044  alvo_vel_x
    bpl.b   loc_32FD0                               ; 32FCC  6a02
    moveq   #$1, d1                                 ; 32FCE  7201
loc_32FD0:
    bset.b  #$4, $c(a6)                             ; 32FD0  08ee0004000c  direcao(b7)/costas(b4)
    move.w  $30(a5), d0                             ; 32FD6  302d0030
    addq.w  #$4, d0                                 ; 32FDA  5840
    sub.w   $30(a6), d0                             ; 32FDC  906e0030  z_base
    bpl.b   loc_32FE8                               ; 32FE0  6a06
    bclr.b  #$4, $c(a6)                             ; 32FE2  08ae0004000c  direcao(b7)/costas(b4)
loc_32FE8:
    btst.b  #$4, $c(a6)                             ; 32FE8  082e0004000c  direcao(b7)/costas(b4)
    beq.b   loc_33004                               ; 32FEE  6714
    lea.l   $337b2(pc), a0                          ; 32FF0  41fa07c0  script_337B2
    tst.w   $4a(a6)                                 ; 32FF4  4a6e004a  alvo_vel_z
    bmi.b   loc_32FFE                               ; 32FF8  6b04
    tst.w   d1                                      ; 32FFA  4a41
    beq.b   loc_33016                               ; 32FFC  6718
loc_32FFE:
    lea.l   $337fc(pc), a0                          ; 32FFE  41fa07fc  script_337FC
    bra.b   loc_33016                               ; 33002  6012
loc_33004:
    lea.l   $33882(pc), a0                          ; 33004  41fa087c  script_33882
    tst.w   $4a(a6)                                 ; 33008  4a6e004a  alvo_vel_z
    bpl.b   loc_33012                               ; 3300C  6a04
    tst.w   d1                                      ; 3300E  4a41
    beq.b   loc_33016                               ; 33010  6704
loc_33012:
    lea.l   $338cc(pc), a0                          ; 33012  41fa08b8  script_338CC
loc_33016:
    cmp.b   $25(a6), d1                             ; 33016  b22e0025
    beq.b   loc_33024                               ; 3301A  6708
    neg.b   $23(a6)                                 ; 3301C  442e0023  passo_do_script
    addq.b  #$3, $23(a6)                            ; 33020  562e0023  passo_do_script
loc_33024:
    move.b  d1, $25(a6)                             ; 33024  1d410025
    move.l  a0, $28(a6)                             ; 33028  2d480028  script
    tst.w   $44(a6)                                 ; 3302C  4a6e0044  alvo_vel_x
    bne.w   loc_33618                               ; 33030  660005e6
    tst.w   $4a(a6)                                 ; 33034  4a6e004a  alvo_vel_z
    bne.w   loc_33618                               ; 33038  660005de
    addq.b  #$1, $24(a6)                            ; 3303C  522e0024  duracao_do_passo
    bra.w   loc_33618                               ; 33040  600005d6
loc_33044:
    clr.b   $3c(a6)                                 ; 33044  422e003c
    move.w  #$30, d0                                ; 33048  303c0030
    neg.w   d7                                      ; 3304C  4447
    move.w  #$300, $44(a6)                          ; 3304E  3d7c03000044  alvo_vel_x
    lea.l   $33952(pc), a0                          ; 33054  41fa08fc  script_33952
    bra.b   loc_33072                               ; 33058  6018
loc_3305A:
    bra.w   vermelho_b_estado_40                    ; 3305A  600002da

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_3305E:
    move.b  #$1, $3c(a6)                            ; 3305E  1d7c0001003c
    move.w  #$ffa0, d0                              ; 33064  303cffa0
    move.w  #$400, $44(a6)                          ; 33068  3d7c04000044  alvo_vel_x
    lea.l   $3399c(pc), a0                          ; 3306E  41fa092c  script_3399C
loc_33072:
    move.l  a0, $28(a6)                             ; 33072  2d480028  script
    bclr.b  #$7, $c(a6)                             ; 33076  08ae0007000c  direcao(b7)/costas(b4)
    move.w  #$80, $42(a6)                           ; 3307C  3d7c00800042  acel_x
    tst.w   d7                                      ; 33082  4a47
    bmi.b   loc_33092                               ; 33084  6b0c
    bset.b  #$7, $c(a6)                             ; 33086  08ee0007000c  direcao(b7)/costas(b4)
    neg.w   $44(a6)                                 ; 3308C  446e0044  alvo_vel_x
    neg.w   d0                                      ; 33090  4440
loc_33092:
    add.w   $2c(a5), d0                             ; 33092  d06d002c
    move.w  d0, $3a(a6)                             ; 33096  3d40003a
    move.b  #$2, $22(a6)                            ; 3309A  1d7c00020022  estado
    moveq   #$0, d0                                 ; 330A0  7000
    move.w  d0, $46(a6)                             ; 330A2  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 330A6  3d40004a  alvo_vel_z
    move.b  d0, $23(a6)                             ; 330AA  1d400023  passo_do_script
    move.b  #$1, $24(a6)                            ; 330AE  1d7c00010024  duracao_do_passo

; --------------------------------------------------------------------------------
vermelho_b_estado_02:
    move.w  $3a(a6), d0                             ; 330B4  302e003a
    sub.w   $2c(a6), d0                             ; 330B8  906e002c  x_base
    tst.w   $44(a6)                                 ; 330BC  4a6e0044  alvo_vel_x
    bmi.b   loc_330C8                               ; 330C0  6b06
    tst.w   d0                                      ; 330C2  4a40
    bpl.b   loc_330CC                               ; 330C4  6a06
    bra.b   loc_330EC                               ; 330C6  6024
loc_330C8:
    tst.w   d0                                      ; 330C8  4a40
    bpl.b   loc_330EC                               ; 330CA  6a20
loc_330CC:
    move.b  $58(a6), d0                             ; 330CC  102e0058  colisao
    andi.w  #$c0, d0                                ; 330D0  024000c0
    beq.w   loc_33618                               ; 330D4  67000542
    cmpi.w  #$41, $66(a6)                           ; 330D8  0c6e00410066  altura_do_degrau
    bcs.w   loc_3316C                               ; 330DE  6500008c
    move.b  #$1e, $64(a6)                           ; 330E2  1d7c001e0064  espera
    bra.w   loc_32D90                               ; 330E8  6000fca6
loc_330EC:
    tst.b   $3c(a6)                                 ; 330EC  4a2e003c
    bne.b   loc_330F6                               ; 330F0  6604
    bra.w   loc_32D90                               ; 330F2  6000fc9c
loc_330F6:
    move.b  #$3, $22(a6)                            ; 330F6  1d7c00030022  estado
    move.w  #$fd00, $4c(a6)                         ; 330FC  3d7cfd00004c  vel_y
    clr.b   $23(a6)                                 ; 33102  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 33106  1d7c00010024  duracao_do_passo
    lea.l   $33ab2(pc), a0                          ; 3310C  41fa09a4  script_33AB2
    move.l  a0, $28(a6)                             ; 33110  2d480028  script
    bclr.b  #$4, $58(a6)                            ; 33114  08ae00040058  colisao
    clr.b   $25(a6)                                 ; 3311A  422e0025

; --------------------------------------------------------------------------------
vermelho_b_estado_03:
    btst.b  #$4, $58(a6)                            ; 3311E  082e00040058  colisao
    bne.b   loc_3314E                               ; 33124  6628
    tst.b   $25(a6)                                 ; 33126  4a2e0025
    bne.b   loc_33146                               ; 3312A  661a
    move.b  $58(a6), d0                             ; 3312C  102e0058  colisao
    andi.w  #$c0, d0                                ; 33130  024000c0
    bne.b   loc_33146                               ; 33134  6610
    moveq   #$1, d5                                 ; 33136  7a01
    move.l  a5, -(a7)                               ; 33138  2f0d
    moveq   #$0, d0                                 ; 3313A  7000
    movea.l (a7)+, a5                               ; 3313C  2a5f
    tst.b   d0                                      ; 3313E  4a00
    beq.w   loc_33618                               ; 33140  670004d6
    bra.b   loc_3314E                               ; 33144  6008
loc_33146:
    clr.w   $40(a6)                                 ; 33146  426e0040  vel_x
    clr.w   $44(a6)                                 ; 3314A  426e0044  alvo_vel_x
loc_3314E:
    move.b  #$80, d6                                ; 3314E  1c3c0080
    moveq   #$0, d7                                 ; 33152  7e00
    tst.w   $44(a6)                                 ; 33154  4a6e0044  alvo_vel_x
    bmi.w   loc_32D90                               ; 33158  6b00fc36
    move.b  #$40, d6                                ; 3315C  1c3c0040
    bra.w   loc_32D90                               ; 33160  6000fc2e

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_33164:
    move.b  #$5, $22(a6)                            ; 33164  1d7c00050022  estado
    bra.b   loc_33172                               ; 3316A  6006
loc_3316C:
    move.b  #$4, $22(a6)                            ; 3316C  1d7c00040022  estado
loc_33172:
    lea.l   $33acc(pc), a0                          ; 33172  41fa0958  script_33ACC
    move.l  a0, $28(a6)                             ; 33176  2d480028  script
    move.b  #$7, $24(a6)                            ; 3317A  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 33180  7000
    move.b  d0, $23(a6)                             ; 33182  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 33186  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 3318A  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 3318E  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 33192  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 33196  3d40004a  alvo_vel_z
    move.w  #$10, $42(a6)                           ; 3319A  3d7c00100042  acel_x
    bclr.b  #$4, $58(a6)                            ; 331A0  08ae00040058  colisao

; --------------------------------------------------------------------------------
vermelho_b_estado_04:
    cmpi.b  #$1, $23(a6)                            ; 331A6  0c2e00010023  passo_do_script
    bcs.w   loc_33618                               ; 331AC  6500046a
    bne.b   loc_331D6                               ; 331B0  6624
    cmpi.b  #$1, $24(a6)                            ; 331B2  0c2e00010024  duracao_do_passo
    bne.w   loc_33618                               ; 331B8  6600045e
    move.w  #$fa00, d0                              ; 331BC  303cfa00
    cmpi.b  #$4, $22(a6)                            ; 331C0  0c2e00040022  estado
    beq.b   loc_331CC                               ; 331C6  6704
    move.w  #$f800, d0                              ; 331C8  303cf800
loc_331CC:
    move.w  d0, $4c(a6)                             ; 331CC  3d40004c  vel_y
    bclr.b  #$4, $58(a6)                            ; 331D0  08ae00040058  colisao
loc_331D6:
    btst.b  #$4, $58(a6)                            ; 331D6  082e00040058  colisao
    bne.b   loc_3320C                               ; 331DC  662e
    move.b  #$ff, $24(a6)                           ; 331DE  1d7c00ff0024  duracao_do_passo
    move.b  #$2, $23(a6)                            ; 331E4  1d7c00020023  passo_do_script
    tst.b   $4c(a6)                                 ; 331EA  4a2e004c  vel_y
    bmi.b   loc_331F6                               ; 331EE  6b06
    move.b  #$3, $23(a6)                            ; 331F0  1d7c00030023  passo_do_script
loc_331F6:
    move.w  #$ff00, d1                              ; 331F6  323cff00
    btst.b  #$7, $c(a6)                             ; 331FA  082e0007000c  direcao(b7)/costas(b4)
    bne.b   loc_33204                               ; 33200  6602
    neg.w   d1                                      ; 33202  4441
loc_33204:
    move.w  d1, $44(a6)                             ; 33204  3d410044  alvo_vel_x
    bra.w   loc_33618                               ; 33208  6000040e
loc_3320C:
    cmpi.b  #$4, $23(a6)                            ; 3320C  0c2e00040023  passo_do_script
    beq.b   loc_3323C                               ; 33212  6728
    move.b  #$4, $22(a6)                            ; 33214  1d7c00040022  estado
    lea.l   $33acc(pc), a0                          ; 3321A  41fa08b0  script_33ACC
    move.l  a0, $28(a6)                             ; 3321E  2d480028  script
    move.b  #$4, $23(a6)                            ; 33222  1d7c00040023  passo_do_script
    move.b  #$7, $24(a6)                            ; 33228  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 3322E  7000
    move.w  d0, $40(a6)                             ; 33230  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 33234  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 33238  3d400044  alvo_vel_x
loc_3323C:
    cmpi.b  #$1, $24(a6)                            ; 3323C  0c2e00010024  duracao_do_passo
    beq.w   loc_32D28                               ; 33242  6700fae4
    bra.w   loc_33618                               ; 33246  600003d0
loc_3324A:
    move.b  #$18, $22(a6)                           ; 3324A  1d7c00180022  estado
    lea.l   $33b26(pc), a0                          ; 33250  41fa08d4  script_33B26
    move.l  a0, $28(a6)                             ; 33254  2d480028  script
    move.b  #$7, $24(a6)                            ; 33258  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 3325E  7000
    move.b  d0, $23(a6)                             ; 33260  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 33264  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 33268  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 3326C  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 33270  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 33274  3d40004a  alvo_vel_z
    move.w  #$10, $42(a6)                           ; 33278  3d7c00100042  acel_x
    bclr.b  #$4, $58(a6)                            ; 3327E  08ae00040058  colisao

; --------------------------------------------------------------------------------
vermelho_b_estado_24:
    cmpi.b  #$1, $23(a6)                            ; 33284  0c2e00010023  passo_do_script
    bcs.w   loc_33618                               ; 3328A  6500038c
    bne.b   loc_332A6                               ; 3328E  6616
    cmpi.b  #$1, $24(a6)                            ; 33290  0c2e00010024  duracao_do_passo
    bne.w   loc_33618                               ; 33296  66000380
    move.w  #$fa00, $4c(a6)                         ; 3329A  3d7cfa00004c  vel_y
    bclr.b  #$4, $58(a6)                            ; 332A0  08ae00040058  colisao
loc_332A6:
    btst.b  #$4, $58(a6)                            ; 332A6  082e00040058  colisao
    bne.b   loc_332DC                               ; 332AC  662e
    move.b  #$ff, $24(a6)                           ; 332AE  1d7c00ff0024  duracao_do_passo
    move.b  #$2, $23(a6)                            ; 332B4  1d7c00020023  passo_do_script
    tst.b   $4c(a6)                                 ; 332BA  4a2e004c  vel_y
    bmi.b   loc_332C6                               ; 332BE  6b06
    move.b  #$3, $23(a6)                            ; 332C0  1d7c00030023  passo_do_script
loc_332C6:
    move.w  #$ff00, d1                              ; 332C6  323cff00
    btst.b  #$7, $c(a6)                             ; 332CA  082e0007000c  direcao(b7)/costas(b4)
    bne.b   loc_332D4                               ; 332D0  6602
    neg.w   d1                                      ; 332D2  4441
loc_332D4:
    move.w  d1, $44(a6)                             ; 332D4  3d410044  alvo_vel_x
    bra.w   loc_33618                               ; 332D8  6000033e
loc_332DC:
    cmpi.b  #$4, $23(a6)                            ; 332DC  0c2e00040023  passo_do_script
    beq.b   loc_332FE                               ; 332E2  671a
    move.b  #$4, $23(a6)                            ; 332E4  1d7c00040023  passo_do_script
    move.b  #$7, $24(a6)                            ; 332EA  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 332F0  7000
    move.w  d0, $40(a6)                             ; 332F2  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 332F6  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 332FA  3d400044  alvo_vel_x
loc_332FE:
    cmpi.b  #$1, $24(a6)                            ; 332FE  0c2e00010024  duracao_do_passo
    beq.w   loc_33534                               ; 33304  6700022e
    bra.w   loc_33618                               ; 33308  6000030e

; --------------------------------------------------------------------------------
vermelho_b_estado_25:
    move.w  $ec2a.w, d0                             ; 3330C  3038ec2a  contador_de_quadros
    andi.w  #$7, d0                                 ; 33310  02400007
    cmp.b   $f(a6), d0                              ; 33314  b02e000f  fase_de_decisao
    beq.b   loc_3331E                               ; 33318  6704
    moveq   #$ff, d3                                ; 3331A  76ff
    rts                                             ; 3331C  4e75
loc_3331E:
    lea.l   $33758(pc), a1                          ; 3331E  43fa0438
    jmp     ia_escolhe_ataque                       ; 33322  4ef90000a95a
loc_33328:
    lea.l   $33774(pc), a0                          ; 33328  41fa044a  tabela_33774
    add.w   d3, d3                                  ; 3332C  d643
    add.w   d3, d3                                  ; 3332E  d643
    movea.l (a0, d3.w), a0                          ; 33330  20703000
    jmp     (a0)                                    ; 33334  4ed0

; --------------------------------------------------------------------------------
vermelho_b_estado_40:
    move.b  #$f, $22(a6)                            ; 33336  1d7c000f0022  estado
    lea.l   $33a38(pc), a0                          ; 3333C  41fa06fa  script_33A38
    move.l  a0, $28(a6)                             ; 33340  2d480028  script
    move.b  #$1, $24(a6)                            ; 33344  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 3334A  7000
    move.b  d0, $23(a6)                             ; 3334C  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 33350  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 33354  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 33358  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 3335C  3d400046  vel_z
    move.w  d0, $48(a6)                             ; 33360  3d400048  acel_z
    move.w  d0, $4a(a6)                             ; 33364  3d40004a  alvo_vel_z

; --------------------------------------------------------------------------------
vermelho_b_estado_15:
    tst.b   $23(a6)                                 ; 33368  4a2e0023  passo_do_script
    bne.b   loc_3338A                               ; 3336C  661c
    cmpi.b  #$2, $24(a6)                            ; 3336E  0c2e00020024  duracao_do_passo
    bcs.w   loc_33618                               ; 33374  650002a2
    beq.w   loc_32D28                               ; 33378  6700f9ae
    bsr.w   vermelho_b_estado_25                    ; 3337C  6100ff8e
    tst.w   d3                                      ; 33380  4a43
    bpl.w   loc_33328                               ; 33382  6a00ffa4
    bra.w   loc_33618                               ; 33386  60000290
loc_3338A:
    cmpi.b  #$3, $23(a6)                            ; 3338A  0c2e00030023  passo_do_script
    bne.w   loc_33618                               ; 33390  66000286
    cmpi.b  #$1, $24(a6)                            ; 33394  0c2e00010024  duracao_do_passo
    bne.w   loc_33618                               ; 3339A  6600027c
    move.l  a6, -(a7)                               ; 3339E  2f0e
    jsr     sub_0C18E                               ; 333A0  4eb90000c18e
    bcc.b   loc_333B4                               ; 333A6  640c
    subq.w  #$1, $ed5a.w                            ; 333A8  5378ed5a  inimigos_vivos
    movea.l (a7), a5                                ; 333AC  2a57
    jsr     sub_3207C                               ; 333AE  4eb90003207c
loc_333B4:
    movea.l (a7)+, a6                               ; 333B4  2c5f
    bra.w   loc_33618                               ; 333B6  60000260

; --------------------------------------------------------------------------------
sub_333BA:
    move.b  #$b, $22(a6)                            ; 333BA  1d7c000b0022  estado
    lea.l   $33bc2(pc), a0                          ; 333C0  41fa0800  script_33BC2
    clr.b   $79(a6)                                 ; 333C4  422e0079  golpe_recebido
    move.l  a0, $28(a6)                             ; 333C8  2d480028  script
    clr.b   $23(a6)                                 ; 333CC  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 333D0  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 333D6  7000
    move.b  d0, $7b(a6)                             ; 333D8  1d40007b  vulnerabilidade
    move.w  d0, $40(a6)                             ; 333DC  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 333E0  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 333E4  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 333E8  3d40004a  alvo_vel_z
    bra.b   sub_33404                               ; 333EC  6016

; --------------------------------------------------------------------------------
vermelho_b_estado_11:
    tst.b   $23(a6)                                 ; 333EE  4a2e0023  passo_do_script
    bne.w   loc_33618                               ; 333F2  66000224
    cmpi.b  #$2, $24(a6)                            ; 333F6  0c2e00020024  duracao_do_passo
    bne.w   loc_33618                               ; 333FC  6600021a
    bra.w   loc_32D28                               ; 33400  6000f926

; --------------------------------------------------------------------------------
sub_33404:
    lea.l   $e500.w, a0                             ; 33404  41f8e500  montarias_livres
    moveq   #$f, d0                                 ; 33408  700f
    move.b  $8(a6), d1                              ; 3340A  122e0008  numero_do_slot
loc_3340E:
    cmp.b   (a0), d1                                ; 3340E  b210
    beq.b   loc_3341C                               ; 33410  670a
    addq.l  #$2, a0                                 ; 33412  5488
    dbra    d0, loc_3340E                           ; 33414  51c8fff8
    bra.w   vermelho_b_estado_13                    ; 33418  60000136
loc_3341C:
    clr.w   (a0)                                    ; 3341C  4250
    rts                                             ; 3341E  4e75

; --------------------------------------------------------------------------------
sub_33420:
    moveq   #$95, d0                                ; 33420  7095
    move.b  #$6, $22(a6)                            ; 33422  1d7c00060022  estado
    lea.l   $33b6e(pc), a0                          ; 33428  41fa0744  script_33B6E
    move.b  #$ff, $7b(a6)                           ; 3342C  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 33432  422e0079  golpe_recebido
    move.l  a0, $28(a6)                             ; 33436  2d480028  script
    jsr     toca_som                                ; 3343A  4eb900003616  Poe o comando D0 na fila $EC40.
    clr.b   $23(a6)                                 ; 33440  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 33444  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 3344A  7000
    move.w  d0, $40(a6)                             ; 3344C  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 33450  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 33454  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 33458  3d40004a  alvo_vel_z
    rts                                             ; 3345C  4e75

; --------------------------------------------------------------------------------
vermelho_b_estado_26:
    bsr.b   sub_33420                               ; 3345E  61c0
    move.l  a6, -(a7)                               ; 33460  2f0e
    jsr     sub_0C18E                               ; 33462  4eb90000c18e
    bcc.b   loc_334B0                               ; 33468  6446
    movea.l (a7), a5                                ; 3346A  2a57
    move.w  $10(a5), $2c(a6)                        ; 3346C  3d6d0010002c  x_base
    move.w  $14(a5), $30(a6)                        ; 33472  3d6d00140030  z_base
    move.w  $18(a5), $34(a6)                        ; 33478  3d6d00180034  y_base
    move.b  $c(a5), $c(a6)                          ; 3347E  1d6d000c000c  direcao(b7)/costas(b4)
    move.b  $f0(a5), $70(a6)                        ; 33484  1d6d00f00070  energia
    move.b  $7a(a5), $7a(a6)                        ; 3348A  1d6d007a007a
    move.b  $5b(a5), $5b(a6)                        ; 33490  1d6d005b005b
    move.b  $bf(a5), d0                             ; 33496  102d00bf
    move.b  d0, $3f(a6)                             ; 3349A  1d40003f  variante
    andi.w  #$f, d0                                 ; 3349E  0240000f
    add.w   d0, d0                                  ; 334A2  d040
    add.w   d0, d0                                  ; 334A4  d040
    lea.l   $33688(pc), a0                          ; 334A6  41fa01e0  tabela_33688
    movea.l (a0, d0.w), a0                          ; 334AA  20700000
    jsr     (a0)                                    ; 334AE  4e90
loc_334B0:
    movea.l (a7)+, a6                               ; 334B0  2c5f
    rts                                             ; 334B2  4e75

; --------------------------------------------------------------------------------
vermelho_b_estado_06:
    tst.b   $23(a6)                                 ; 334B4  4a2e0023  passo_do_script
    bne.w   loc_33618                               ; 334B8  6600015e
    cmpi.b  #$2, $24(a6)                            ; 334BC  0c2e00020024  duracao_do_passo
    bne.w   loc_33618                               ; 334C2  66000154

; --------------------------------------------------------------------------------
vermelho_b_estado_32:
    cmpi.w  #$654, $26(a6)                          ; 334C6  0c6e06540026  temporizador
    bcs.b   loc_334D4                               ; 334CC  6506
    move.w  #$654, $26(a6)                          ; 334CE  3d7c06540026  temporizador
loc_334D4:
    bset.b  #$2, $80(a6)                            ; 334D4  08ee00020080  objeto_acoplado
    move.b  #$c, $22(a6)                            ; 334DA  1d7c000c0022  estado
    lea.l   $33bfc(pc), a0                          ; 334E0  41fa071a  script_33BFC
    move.l  a0, $28(a6)                             ; 334E4  2d480028  script
    clr.b   $23(a6)                                 ; 334E8  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 334EC  1d7c00010024  duracao_do_passo
    subq.w  #$1, $ed5a.w                            ; 334F2  5378ed5a  inimigos_vivos
    lea.l   $e500.w, a0                             ; 334F6  41f8e500  montarias_livres
    moveq   #$f, d0                                 ; 334FA  700f
loc_334FC:
    tst.b   (a0)                                    ; 334FC  4a10
    beq.b   loc_3350A                               ; 334FE  670a
    addq.l  #$2, a0                                 ; 33500  5488
    dbra    d0, loc_334FC                           ; 33502  51c8fff8
    bra.w   vermelho_b_estado_12                    ; 33506  60000008
loc_3350A:
    move.b  $8(a6), (a0)+                           ; 3350A  10ee0008  numero_do_slot
    clr.b   (a0)                                    ; 3350E  4210

; --------------------------------------------------------------------------------
vermelho_b_estado_12:
    cmpi.b  #$3, $65(a6)                            ; 33510  0c2e00030065
    bcc.b   loc_33530                               ; 33516  6418
    cmpi.w  #$708, $26(a6)                          ; 33518  0c6e07080026  temporizador
    bcc.b   loc_33530                               ; 3351E  6410
    moveq   #$3, d7                                 ; 33520  7e03
    jsr     sub_0C9BC                               ; 33522  4eb90000c9bc
    bcs.w   sub_33404                               ; 33528  6500feda
    bra.w   loc_33618                               ; 3352C  600000ea
loc_33530:
    bsr.w   sub_33404                               ; 33530  6100fed2
loc_33534:
    move.b  #$d, $22(a6)                            ; 33534  1d7c000d0022  estado
    clr.b   $23(a6)                                 ; 3353A  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 3353E  1d7c00010024  duracao_do_passo
    move.w  #$80, $42(a6)                           ; 33544  3d7c00800042  acel_x
    move.w  #$80, $48(a6)                           ; 3354A  3d7c00800048  acel_z

; --------------------------------------------------------------------------------
vermelho_b_estado_13:
    jsr     sub_0C0DA                               ; 33550  4eb90000c0da
    moveq   #$8, d0                                 ; 33556  7008
    sub.w   $14(a6), d6                             ; 33558  9c6e0014  z
    bcc.b   loc_33562                               ; 3355C  6404
    neg.w   d6                                      ; 3355E  4446
    moveq   #$4, d0                                 ; 33560  7004
loc_33562:
    cmpi.w  #$8, d6                                 ; 33562  0c460008
    bcc.b   loc_3356A                               ; 33566  6402
    moveq   #$0, d0                                 ; 33568  7000
loc_3356A:
    bset.b  #$1, d0                                 ; 3356A  08c00001
    move.w  $ed32.w, d6                             ; 3356E  3c38ed32  camera_x
    cmpi.w  #$1200, d6                              ; 33572  0c461200
    bcs.b   loc_33588                               ; 33576  6510
    cmpi.w  #$12c0, d6                              ; 33578  0c4612c0
    bcc.b   loc_33590                               ; 3357C  6412
    addi.w  #$a0, d6                                ; 3357E  064600a0
    sub.w   $10(a6), d6                             ; 33582  9c6e0010  x
    bcc.b   loc_33590                               ; 33586  6408
loc_33588:
    bset.b  #$0, d0                                 ; 33588  08c00000
    bclr.b  #$1, d0                                 ; 3358C  08800001
loc_33590:
    move.w  d0, d6                                  ; 33590  3c00
    lea.l   $33694(pc), a0                          ; 33592  41fa0100
    andi.w  #$f, d6                                 ; 33596  0246000f
    add.w   d6, d6                                  ; 3359A  dc46
    add.w   d6, d6                                  ; 3359C  dc46
    adda.w  d6, a0                                  ; 3359E  d0c6
    move.w  (a0)+, d1                               ; 335A0  3218
    add.w   d1, d1                                  ; 335A2  d241
    add.w   d1, d1                                  ; 335A4  d241
    move.w  d1, $44(a6)                             ; 335A6  3d410044  alvo_vel_x
    move.w  (a0)+, d1                               ; 335AA  3218
    add.w   d1, d1                                  ; 335AC  d241
    add.w   d1, d1                                  ; 335AE  d241
    move.w  d1, $4a(a6)                             ; 335B0  3d41004a  alvo_vel_z
    lea.l   $33916(pc), a0                          ; 335B4  41fa0360  script_33916
    btst.b  #$2, d0                                 ; 335B8  08000002
    bne.b   loc_335CC                               ; 335BC  660e
    lea.l   $33846(pc), a0                          ; 335BE  41fa0286  script_33846
    btst.b  #$3, d0                                 ; 335C2  08000003
    bne.b   loc_335CC                               ; 335C6  6604
    lea.l   $339e6(pc), a0                          ; 335C8  41fa041c  script_339E6
loc_335CC:
    move.l  a0, $28(a6)                             ; 335CC  2d480028  script
    bset.b  #$7, $c(a6)                             ; 335D0  08ee0007000c  direcao(b7)/costas(b4)
    btst.b  #$1, d0                                 ; 335D6  08000001
    bne.b   loc_335E2                               ; 335DA  6606
    bclr.b  #$7, $c(a6)                             ; 335DC  08ae0007000c  direcao(b7)/costas(b4)
loc_335E2:
    move.b  $58(a6), d0                             ; 335E2  102e0058  colisao
    andi.b  #$c0, d0                                ; 335E6  020000c0
    beq.w   loc_33618                               ; 335EA  6700002c
    cmpi.w  #$41, $66(a6)                           ; 335EE  0c6e00410066  altura_do_degrau
    bcs.w   loc_3324A                               ; 335F4  6500fc54
    bra.w   loc_33618                               ; 335F8  6000001e

; --------------------------------------------------------------------------------
sub_335FC:
    move.b  #$e, $22(a6)                            ; 335FC  1d7c000e0022  estado
    rts                                             ; 33602  4e75

; --------------------------------------------------------------------------------
vermelho_b_estado_14:
    clr.b   $7b(a6)                                 ; 33604  422e007b  vulnerabilidade
    clr.w   $0(a6)                                  ; 33608  426e0000  flags
    jsr     libera_paleta                           ; 3360C  4eb90000400e  Libera a linha de paleta do objeto.
    jmp     oculta_sprite                           ; 33612  4ef900004400
loc_33618:
    jsr     acelera_x                               ; 33618  4eb9000045c4  Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z                               ; 3361E  4eb9000045d8  Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade                               ; 33624  4eb900004626  Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao                         ; 3362A  4eb90000458e  Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     colisao_cenario                         ; 33630  4eb90000c42c  Compara com o mapa de alturas.
    jsr     ia_distancias                           ; 33636  4eb90000ca6e  Distancia ao quadrado ate cada jogador e escolha do alvo.
    jsr     script_com_caixa_salvando               ; 3363C  4eb90000bd54  Salva a posicao base e cai em $BD66.
    jsr     sub_0ADB2                               ; 33642  4eb90000adb2
    tst.b   d0                                      ; 33648  4a00
    beq.b   loc_3365A                               ; 3364A  670e
    cmpi.b  #$3, $22(a6)                            ; 3364C  0c2e00030022  estado
    bne.b   loc_3365A                               ; 33652  6606
    move.b  #$1, $25(a6)                            ; 33654  1d7c00010025
loc_3365A:
    jmp     desenha_base_centro                     ; 3365A  4ef9000041fa
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 33660
    dc.w    $4E71,$4E71,$4E71,$4E71,$2900,$1900,$2100,$1100; 33670
    dc.w    $0D00,$1D00,$1500,$2500                     ; 33680

tabela_33688:            ; 33688
    dc.l    sub_2181C                                   ; [00] $2181C
    dc.l    sub_21838                                   ; [01] $21838
    dc.l    sub_229B2                                   ; [02] $229B2
    dc.w    $0000,$0000,$0180,$0000,$FE80,$0000,$0000,$0000; 33694
    dc.w    $0000,$FE80,$0110,$FEF0,$FEF0,$FEF0,$0000,$0000; 336A4
    dc.w    $0000,$0180,$0110,$0110,$FEF0,$0110,$0000,$0000; 336B4
    dc.w    $0000,$0000,$0000,$0000,$0000,$0000,$0000,$0000; 336C4

tabela_de_estados_vermelho_b:            ; 336D4
    dc.l    vermelho_b_estado_00                        ; [00] $32D52
    dc.l    vermelho_b_estado_01                        ; [01] $32DAA
    dc.l    vermelho_b_estado_02                        ; [02] $330B4
    dc.l    vermelho_b_estado_03                        ; [03] $3311E
    dc.l    vermelho_b_estado_04                        ; [04] $331A6
    dc.l    vermelho_b_estado_04                        ; [05] $331A6
    dc.l    vermelho_b_estado_06                        ; [06] $334B4
    dc.l    vermelho_b_estado_06                        ; [07] $334B4
    dc.l    vermelho_b_estado_06                        ; [08] $334B4
    dc.l    vermelho_b_estado_06                        ; [09] $334B4
    dc.l    vermelho_b_estado_06                        ; [10] $334B4
    dc.l    vermelho_b_estado_11                        ; [11] $333EE
    dc.l    vermelho_b_estado_12                        ; [12] $33510
    dc.l    vermelho_b_estado_13                        ; [13] $33550
    dc.l    vermelho_b_estado_14                        ; [14] $33604
    dc.l    vermelho_b_estado_15                        ; [15] $33368
    dc.l    vermelho_b_estado_15                        ; [16] $33368
    dc.l    vermelho_b_estado_15                        ; [17] $33368
    dc.l    vermelho_b_estado_15                        ; [18] $33368
    dc.l    vermelho_b_estado_15                        ; [19] $33368
    dc.l    vermelho_b_estado_15                        ; [20] $33368
    dc.l    vermelho_b_estado_15                        ; [21] $33368
    dc.l    vermelho_b_estado_15                        ; [22] $33368
    dc.l    vermelho_b_estado_15                        ; [23] $33368
    dc.l    vermelho_b_estado_24                        ; [24] $33284
    dc.l    vermelho_b_estado_25                        ; [25] $3330C
tabela_3373C:            ; 3373C
    dc.l    vermelho_b_estado_26                        ; [00] $3345E
    dc.l    vermelho_b_estado_26                        ; [01] $3345E
    dc.l    vermelho_b_estado_26                        ; [02] $3345E
    dc.l    vermelho_b_estado_26                        ; [03] $3345E
    dc.l    vermelho_b_estado_26                        ; [04] $3345E
    dc.l    vermelho_b_estado_26                        ; [05] $3345E
    dc.l    vermelho_b_estado_32                        ; [06] $334C6
    dc.l    vermelho_b_estado_33                        ; [07] $33A22
    dc.l    vermelho_b_estado_33                        ; [08] $33A22
    dc.l    vermelho_b_estado_33                        ; [09] $33A22
    dc.l    vermelho_b_estado_33                        ; [10] $33A22
    dc.l    vermelho_b_estado_33                        ; [11] $33A22
    dc.l    vermelho_b_estado_33                        ; [12] $33A22
    dc.l    vermelho_b_estado_33                        ; [13] $33A22
tabela_33774:            ; 33774
    dc.l    vermelho_b_estado_40                        ; [00] $33336
    dc.l    vermelho_b_estado_40                        ; [01] $33336
    dc.l    vermelho_b_estado_40                        ; [02] $33336
    dc.l    vermelho_b_estado_40                        ; [03] $33336
    dc.l    vermelho_b_estado_40                        ; [04] $33336
    dc.l    vermelho_b_estado_40                        ; [05] $33336
    dc.l    vermelho_b_estado_40                        ; [06] $33336
    dc.w    $0000,$00FF,$0000,$0000                     ; 33790

script_33798:                    ; 33798  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur  30  flags 1  dx   -6  dy    0  quadro  625   caixa [-6, 18, -60, 0]
    dc.b    $1E,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71
    dc.w    $82E9,$06ED,$0000,$00FF,$0000,$0000         ; 337A6

script_337B2:                    ; 337B2  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   6  flags 1  dx   10  dy   11  quadro  613   caixa [-22, 2, -71, -11]
    ; dur   6  flags 1  dx    9  dy   12  quadro  614   caixa [-21, 3, -72, -12]
    ; dur   6  flags 1  dx    6  dy    2  quadro  615   caixa [-18, 6, -62, -2]
    ; dur   6  flags 1  dx    7  dy    3  quadro  616   caixa [-19, 5, -63, -3]
    dc.b    $06,$01,$00,$0A,$00,$0B,$EA,$02,$B9,$F5,$02,$65
    dc.b    $06,$01,$00,$09,$00,$0C,$EB,$03,$B8,$F4,$02,$66
    dc.b    $06,$01,$00,$06,$00,$02,$EE,$06,$C2,$FE,$02,$67
    dc.b    $06,$01,$00,$07,$00,$03,$ED,$05,$C1,$FD,$02,$68
    dc.w    $82E7,$F9EA,$82E7,$FBE9,$82E7,$FDF2,$82E7,$FDF2; 337E4
    dc.w    $0000,$00FF,$0000,$0000                     ; 337F4

script_337FC:                    ; 337FC  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   6  flags 1  dx    7  dy    3  quadro  616   caixa [-19, 5, -63, -3]
    ; dur   6  flags 1  dx    6  dy    2  quadro  615   caixa [-18, 6, -62, -2]
    ; dur   6  flags 1  dx    9  dy   12  quadro  614   caixa [-21, 3, -72, -12]
    ; dur   6  flags 1  dx   10  dy   11  quadro  613   caixa [-22, 2, -71, -11]
    dc.b    $06,$01,$00,$07,$00,$03,$ED,$05,$C1,$FD,$02,$68
    dc.b    $06,$01,$00,$06,$00,$02,$EE,$06,$C2,$FE,$02,$67
    dc.b    $06,$01,$00,$09,$00,$0C,$EB,$03,$B8,$F4,$02,$66
    dc.b    $06,$01,$00,$0A,$00,$0B,$EA,$02,$B9,$F5,$02,$65
    dc.w    $82E7,$FDF2,$82E7,$FDF2,$82E7,$FBE9,$82E7,$F9EA; 3382E
    dc.w    $0000,$00FF,$0000,$0000                     ; 3383E

script_33846:                    ; 33846  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   4  flags 1  dx   10  dy   11  quadro  613   caixa [-22, 2, -71, -11]
    ; dur   4  flags 1  dx    9  dy   12  quadro  614   caixa [-21, 3, -72, -12]
    ; dur   4  flags 1  dx    6  dy    2  quadro  615   caixa [-18, 6, -62, -2]
    ; dur   4  flags 1  dx    7  dy    3  quadro  616   caixa [-19, 5, -63, -3]
    dc.b    $04,$01,$00,$0A,$00,$0B,$EA,$02,$B9,$F5,$02,$65
    dc.b    $04,$01,$00,$09,$00,$0C,$EB,$03,$B8,$F4,$02,$66
    dc.b    $04,$01,$00,$06,$00,$02,$EE,$06,$C2,$FE,$02,$67
    dc.b    $04,$01,$00,$07,$00,$03,$ED,$05,$C1,$FD,$02,$68
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 33878

script_33882:                    ; 33882  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   6  flags 1  dx   -5  dy    0  quadro  617   caixa [-7, 17, -60, 0]
    ; dur   6  flags 1  dx   -6  dy    5  quadro  618   caixa [-6, 18, -65, -5]
    ; dur   6  flags 1  dx    4  dy    3  quadro  619   caixa [-16, 8, -63, -3]
    ; dur   6  flags 1  dx   -4  dy    3  quadro  620   caixa [-8, 16, -63, -3]
    dc.b    $06,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$69
    dc.b    $06,$01,$FF,$FA,$00,$05,$FA,$12,$BF,$FB,$02,$6A
    dc.b    $06,$01,$00,$04,$00,$03,$F0,$08,$C1,$FD,$02,$6B
    dc.b    $06,$01,$FF,$FC,$00,$03,$F8,$10,$C1,$FD,$02,$6C
    dc.w    $82E8,$07F2,$82E8,$08EE,$82E8,$FEEF,$82E8,$06F0; 338B4
    dc.w    $0000,$00FF,$0000,$0000                     ; 338C4

script_338CC:                    ; 338CC  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   6  flags 1  dx   -4  dy    3  quadro  620   caixa [-8, 16, -63, -3]
    ; dur   6  flags 1  dx    4  dy    3  quadro  619   caixa [-16, 8, -63, -3]
    ; dur   6  flags 1  dx   -6  dy    5  quadro  618   caixa [-6, 18, -65, -5]
    ; dur   6  flags 1  dx   -5  dy    0  quadro  617   caixa [-7, 17, -60, 0]
    dc.b    $06,$01,$FF,$FC,$00,$03,$F8,$10,$C1,$FD,$02,$6C
    dc.b    $06,$01,$00,$04,$00,$03,$F0,$08,$C1,$FD,$02,$6B
    dc.b    $06,$01,$FF,$FA,$00,$05,$FA,$12,$BF,$FB,$02,$6A
    dc.b    $06,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$69
    dc.w    $82E8,$06F0,$82E8,$FEEF,$82E8,$08EE,$82E8,$07F2; 338FE
    dc.w    $0000,$00FF,$0000,$0000                     ; 3390E

script_33916:                    ; 33916  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   4  flags 1  dx   -5  dy    0  quadro  617   caixa [-7, 17, -60, 0]
    ; dur   4  flags 1  dx   -6  dy    5  quadro  618   caixa [-6, 18, -65, -5]
    ; dur   4  flags 1  dx    4  dy    3  quadro  619   caixa [-16, 8, -63, -3]
    ; dur   4  flags 1  dx   -4  dy    3  quadro  620   caixa [-8, 16, -63, -3]
    dc.b    $04,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$69
    dc.b    $04,$01,$FF,$FA,$00,$05,$FA,$12,$BF,$FB,$02,$6A
    dc.b    $04,$01,$00,$04,$00,$03,$F0,$08,$C1,$FD,$02,$6B
    dc.b    $04,$01,$FF,$FC,$00,$03,$F8,$10,$C1,$FD,$02,$6C
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 33948

script_33952:                    ; 33952  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   6  flags 1  dx    2  dy    0  quadro  621   caixa [-14, 10, -60, 0]
    ; dur   6  flags 1  dx   -5  dy    0  quadro  622   caixa [-7, 17, -60, 0]
    ; dur   6  flags 1  dx   -2  dy   -2  quadro  623   caixa [-10, 14, -58, 2]
    ; dur   6  flags 1  dx   -5  dy   -2  quadro  624   caixa [-7, 17, -58, 2]
    dc.b    $06,$01,$00,$02,$00,$00,$F2,$0A,$C4,$00,$02,$6D
    dc.b    $06,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$6E
    dc.b    $06,$01,$FF,$FE,$FF,$FE,$F6,$0E,$C6,$02,$02,$6F
    dc.b    $06,$01,$FF,$FB,$FF,$FE,$F9,$11,$C6,$02,$02,$70
    dc.w    $82E9,$FEED,$82E9,$05EB,$82E9,$02EF,$82E9,$05ED; 33984
    dc.w    $0000,$00FF,$0000,$0000                     ; 33994

script_3399C:                    ; 3399C  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   4  flags 1  dx    2  dy    0  quadro  621   caixa [-14, 10, -60, 0]
    ; dur   4  flags 1  dx   -5  dy    0  quadro  622   caixa [-7, 17, -60, 0]
    ; dur   4  flags 1  dx   -2  dy   -2  quadro  623   caixa [-10, 14, -58, 2]
    ; dur   4  flags 1  dx   -5  dy   -2  quadro  624   caixa [-7, 17, -58, 2]
    dc.b    $04,$01,$00,$02,$00,$00,$F2,$0A,$C4,$00,$02,$6D
    dc.b    $04,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$6E
    dc.b    $04,$01,$FF,$FE,$FF,$FE,$F6,$0E,$C6,$02,$02,$6F
    dc.b    $04,$01,$FF,$FB,$FF,$FE,$F9,$11,$C6,$02,$02,$70
    dc.w    $82E9,$FEED,$82E9,$05EB,$82E9,$02EF,$82E9,$05ED; 339CE
    dc.w    $0000,$00FF,$0000,$0000                     ; 339DE

script_339E6:                    ; 339E6  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   4  flags 1  dx    2  dy    0  quadro  621   caixa [-14, 10, -60, 0]
    ; dur   4  flags 1  dx   -5  dy    0  quadro  622   caixa [-7, 17, -60, 0]
    ; dur   4  flags 1  dx   -2  dy   -2  quadro  623   caixa [-10, 14, -58, 2]
    ; dur   4  flags 1  dx   -5  dy   -2  quadro  624   caixa [-7, 17, -58, 2]
    dc.b    $04,$01,$00,$02,$00,$00,$F2,$0A,$C4,$00,$02,$6D
    dc.b    $04,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$6E
    dc.b    $04,$01,$FF,$FE,$FF,$FE,$F6,$0E,$C6,$02,$02,$6F
    dc.b    $04,$01,$FF,$FB,$FF,$FE,$F9,$11,$C6,$02,$02,$70
    dc.w    $FFFF,$0504,$0000,$3C78,$D8E2               ; 33A18

; --------------------------------------------------------------------------------
vermelho_b_estado_33:
    move.b  d1, d7                                  ; 33A22  1e01
    dc.w    $FFFA,$0000,$FA12,$C400,$0271,$FFFF,$0000,$00FF; 33A24
    dc.w    $0000,$0000                                 ; 33A34

script_33A38:                    ; 33A38  script de 12 bytes por passo, 7 passos
    dc.w    7
    ; dur  30  flags 1  dx   -6  dy    0  quadro  625   caixa [-6, 18, -60, 0]
    ; dur   4  flags 1  dx   -6  dy    0  quadro  625   caixa [-6, 18, -60, 0]
    ; dur   8  flags 1  dx    0  dy    0  quadro  626   caixa [-12, 12, -60, 0]
    ; dur  18  flags 1  dx    4  dy    0  quadro  627   caixa [-16, 8, -60, 0]
    ; dur   8  flags 1  dx    8  dy    0  quadro  628   caixa [-20, 4, -60, 0]
    ; dur  30  flags 1  dx    4  dy    0  quadro  627   caixa [-16, 8, -60, 0]
    ; dur   4  flags 1  dx    0  dy    0  quadro  626   caixa [-12, 12, -60, 0]
    dc.b    $1E,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71
    dc.b    $04,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71
    dc.b    $08,$01,$00,$00,$00,$00,$F4,$0C,$C4,$00,$02,$72
    dc.b    $12,$01,$00,$04,$00,$00,$F0,$08,$C4,$00,$02,$73
    dc.b    $08,$01,$00,$08,$00,$00,$EC,$04,$C4,$00,$02,$74
    dc.b    $1E,$01,$00,$04,$00,$00,$F0,$08,$C4,$00,$02,$73
    dc.b    $04,$01,$00,$00,$00,$00,$F4,$0C,$C4,$00,$02,$72
    dc.w    $82E9,$06ED,$82E9,$06ED,$82E9,$00EE,$82E9,$FCEF; 33A8E
    dc.w    $82E9,$F7EF,$82E9,$FCEF,$82E9,$00EE,$0504,$0000; 33A9E
    dc.w    $0034,$D0F0                                 ; 33AAE

script_33AB2:                    ; 33AB2  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur 255  flags 1  dx    0  dy   -4  quadro  636   caixa [-12, 12, -56, 4]
    dc.b    $FF,$01,$00,$00,$FF,$FC,$F4,$0C,$C8,$04,$02,$7C
    dc.w    $82EA,$FDF8,$0000,$00FF,$0000,$0000         ; 33AC0

script_33ACC:                    ; 33ACC  script de 12 bytes por passo, 5 passos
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
    dc.w    $82EA,$F0EA,$82EA,$F0EA,$82EA,$F0EA,$82EA,$FBE7; 33B0A
    dc.w    $82EA,$F0EA,$0000,$00FF,$0000,$0000         ; 33B1A

script_33B26:                    ; 33B26  script de 12 bytes por passo, 5 passos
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
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 33B64

script_33B6E:                    ; 33B6E  script de 12 bytes por passo, 6 passos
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
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 33BB8

script_33BC2:                    ; 33BC2  script de 12 bytes por passo, 3 passos
    dc.w    3
    ; dur  10  flags 1  dx   -6  dy    0  quadro  625   caixa [-6, 18, -60, 0]
    ; dur   8  flags 1  dx    5  dy    0  quadro  637   caixa [-5, -5, 40, 40]
    ; dur   8  flags 1  dx    5  dy    0  quadro  637   caixa [-5, -5, 40, 40]
    dc.b    $0A,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71
    dc.b    $08,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D
    dc.b    $08,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D
    dc.w    $82E9,$06ED,$82EB,$F900,$82EC,$FD00,$0000,$00FF; 33BE8
    dc.w    $0000,$0000                                 ; 33BF8

script_33BFC:                    ; 33BFC  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur   8  flags 1  dx    5  dy    0  quadro  637   caixa [-5, -5, 40, 40]
    dc.b    $08,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D
    dc.w    $FFFF,$4E71,$4E71,$7079,$1D7C,$0008,$00F0   ; 33C0A

; --------------------------------------------------------------------------------
sub_33C18:
    bsr.b   sub_33C6A                               ; 33C18  6150
    move.b  #$20, $bf(a6)                           ; 33C1A  1d7c002000bf  acoplado.variante
    rts                                             ; 33C20  4e75

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_33C22:
    moveq   #$78, d0                                ; 33C22  7078
    move.b  #$10, $f0(a6)                           ; 33C24  1d7c001000f0  acoplado.energia
    bsr.b   sub_33C6A                               ; 33C2A  613e
    move.b  #$21, $bf(a6)                           ; 33C2C  1d7c002100bf  acoplado.variante
    rts                                             ; 33C32  4e75

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_33C34:
    moveq   #$77, d0                                ; 33C34  7077
    move.b  #$10, $f0(a6)                           ; 33C36  1d7c001000f0  acoplado.energia
    bsr.b   sub_33C6A                               ; 33C3C  612c
    move.b  #$22, $bf(a6)                           ; 33C3E  1d7c002200bf  acoplado.variante
    rts                                             ; 33C44  4e75

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_33C46:
    moveq   #$7b, d0                                ; 33C46  707b
    move.b  #$10, $f0(a6)                           ; 33C48  1d7c001000f0  acoplado.energia
    bsr.b   sub_33C6A                               ; 33C4E  611a
    move.b  #$22, $bf(a6)                           ; 33C50  1d7c002200bf  acoplado.variante
    rts                                             ; 33C56  4e75

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_33C58:
    moveq   #$0, d0                                 ; 33C58  7000
    move.b  #$18, $f0(a6)                           ; 33C5A  1d7c001800f0  acoplado.energia
    bsr.b   sub_33C6A                               ; 33C60  6108
    move.b  #$22, $bf(a6)                           ; 33C62  1d7c002200bf  acoplado.variante
    rts                                             ; 33C68  4e75

; --------------------------------------------------------------------------------
sub_33C6A:
    move.w  d0, -(a7)                               ; 33C6A  3f00
    lea.l   $33cb4(pc), a0                          ; 33C6C  41fa0046  dragao_vermelho_c
    move.l  a0, $2(a6)                              ; 33C70  2d480002  manipulador
    lea.l   $34818(pc), a0                          ; 33C74  41fa0ba2  script_34818
    move.l  a0, $28(a6)                             ; 33C78  2d480028  script
    move.w  #$f40c, $52(a6)                         ; 33C7C  3d7cf40c0052
    move.b  #$44, $b(a6)                            ; 33C82  1d7c0044000b  paleta
    move.b  #$1, $24(a6)                            ; 33C88  1d7c00010024  duracao_do_passo
    move.b  #$20, $70(a6)                           ; 33C8E  1d7c00200070  energia
    move.b  #$10, $73(a6)                           ; 33C94  1d7c00100073  golpes_que_da
    move.b  #$30, $72(a6)                           ; 33C9A  1d7c00300072  golpes_que_recebe
    jsr     aloca_paleta                            ; 33CA0  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    jsr     sub_0C174                               ; 33CA6  4eb90000c174
    move.w  (a7)+, d0                               ; 33CAC  301f
    jmp     monta_cavaleiro                         ; 33CAE  4ef90000af12

; --------------------------------------------------------------------------------
; Manipulador de objeto.
dragao_vermelho_c:
    tst.b   $ec9f.w                                 ; 33CB4  4a38ec9f  magia_em_curso
    beq.b   loc_33CC0                               ; 33CB8  6706
    jmp     sub_0A8A0                               ; 33CBA  4ef90000a8a0
loc_33CC0:
    tst.b   $64(a6)                                 ; 33CC0  4a2e0064  espera
    beq.b   loc_33CE2                               ; 33CC4  671c
    subq.b  #$1, $64(a6)                            ; 33CC6  532e0064  espera
    move.b  $58(a6), d0                             ; 33CCA  102e0058  colisao
    andi.b  #$c0, d0                                ; 33CCE  020000c0
    bne.b   loc_33CE2                               ; 33CD2  660e
    cmpi.b  #$8, $64(a6)                            ; 33CD4  0c2e00080064  espera
    bcs.b   loc_33CE2                               ; 33CDA  6506
    move.b  #$7, $64(a6)                            ; 33CDC  1d7c00070064  espera
loc_33CE2:
    bclr.b  #$2, $0(a6)                             ; 33CE2  08ae00020000  flags
    beq.b   loc_33CFE                               ; 33CE8  6714
    jmp     sub_0CBDE                               ; 33CEA  4ef90000cbde

; --------------------------------------------------------------------------------
sub_33CF0:
    bsr.w   sub_34432                               ; 33CF0  61000740
    move.b  $8b(a6), d0                             ; 33CF4  102e008b  acoplado.paleta
    jsr     monta_cavaleiro                         ; 33CF8  4eb90000af12  Mostra o cavaleiro sobre a montaria.
loc_33CFE:
    jsr     restaura_posicao                        ; 33CFE  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    jsr     ia_sorteia_temperamento                 ; 33D04  4eb900018c76  A cada 128 quadros troca +$3D.
    addq.w  #$1, $26(a6)                            ; 33D0A  526e0026  temporizador
    bclr.b  #$7, $d(a6)                             ; 33D0E  08ae0007000d
    tst.b   $79(a6)                                 ; 33D14  4a2e0079  golpe_recebido
    beq.b   loc_33D40                               ; 33D18  6726
    tst.b   $7b(a6)                                 ; 33D1A  4a2e007b  vulnerabilidade
    bpl.b   loc_33D2A                               ; 33D1E  6a0a
    clr.b   $79(a6)                                 ; 33D20  422e0079  golpe_recebido
    clr.b   $7a(a6)                                 ; 33D24  422e007a
    bra.b   loc_33D40                               ; 33D28  6016
loc_33D2A:
    lea.l   $347bc(pc), a0                          ; 33D2A  41fa0a90  tabela_347BC
    moveq   #$0, d0                                 ; 33D2E  7000
    move.b  $79(a6), d0                             ; 33D30  102e0079  golpe_recebido
    subq.w  #$1, d0                                 ; 33D34  5340
    add.w   d0, d0                                  ; 33D36  d040
    add.w   d0, d0                                  ; 33D38  d040
    movea.l (a0, d0.w), a0                          ; 33D3A  20700000
    jsr     (a0)                                    ; 33D3E  4e90
loc_33D40:
    btst.b  #$3, $0(a6)                             ; 33D40  082e00030000  flags
    bne.b   loc_33D84                               ; 33D46  663c
    cmpi.b  #$c, $22(a6)                            ; 33D48  0c2e000c0022  estado
    bne.b   loc_33D54                               ; 33D4E  6604
    addq.w  #$8, $26(a6)                            ; 33D50  506e0026  temporizador
loc_33D54:
    cmpi.b  #$d, $22(a6)                            ; 33D54  0c2e000d0022  estado
    beq.b   loc_33D80                               ; 33D5A  6724
    cmpi.b  #$e, $22(a6)                            ; 33D5C  0c2e000e0022  estado
    beq.b   loc_33D84                               ; 33D62  6720
    cmpi.w  #$1500, $54(a6)                         ; 33D64  0c6e15000054  altura_do_chao
    bcs.b   loc_33D84                               ; 33D6A  6518
    cmpi.w  #$1400, $18(a6)                         ; 33D6C  0c6e14000018  y
    bcs.b   loc_33D84                               ; 33D72  6510
    subq.w  #$1, $ed5a.w                            ; 33D74  5378ed5a  inimigos_vivos
    moveq   #$2, d1                                 ; 33D78  7202
    jsr     ia_perde_registro                       ; 33D7A  4eb9000195b2  Libera o registro e conta a derrota.
loc_33D80:
    bsr.w   sub_34674                               ; 33D80  610008f2
loc_33D84:
    moveq   #$0, d6                                 ; 33D84  7c00
    moveq   #$0, d7                                 ; 33D86  7e00
    movea.w $38(a6), a4                             ; 33D88  386e0038  registro_de_ia
    lea.l   $34754(pc), a0                          ; 33D8C  41fa09c6  tabela_de_estados_vermelho_c
    moveq   #$0, d0                                 ; 33D90  7000
    move.b  $22(a6), d0                             ; 33D92  102e0022  estado
    add.w   d0, d0                                  ; 33D96  d040
    add.w   d0, d0                                  ; 33D98  d040
    movea.l (a0, d0.w), a0                          ; 33D9A  20700000
    jmp     (a0)                                    ; 33D9E  4ed0
loc_33DA0:
    move.b  #$0, $22(a6)                            ; 33DA0  1d7c00000022  estado
    lea.l   $34818(pc), a0                          ; 33DA6  41fa0a70  script_34818
    move.l  a0, $28(a6)                             ; 33DAA  2d480028  script
    clr.b   $23(a6)                                 ; 33DAE  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 33DB2  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 33DB8  7000
    move.w  d0, $40(a6)                             ; 33DBA  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 33DBE  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 33DC2  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 33DC6  3d40004a  alvo_vel_z

; --------------------------------------------------------------------------------
vermelho_c_estado_00:
    tst.w   $74(a6)                                 ; 33DCA  4a6e0074  parametro_de_aparicao
    beq.b   loc_33DF6                               ; 33DCE  6726
    cmpi.w  #$1000, $74(a6)                         ; 33DD0  0c6e10000074  parametro_de_aparicao
    bcs.b   loc_33DEA                               ; 33DD6  6512
    move.w  $74(a6), d0                             ; 33DD8  302e0074  parametro_de_aparicao
    andi.w  #$f, d0                                 ; 33DDC  0240000f
    cmp.w   $ed5a.w, d0                             ; 33DE0  b078ed5a  inimigos_vivos
    bcc.b   loc_33DF2                               ; 33DE4  640c
    bra.w   loc_34690                               ; 33DE6  600008a8
loc_33DEA:
    subq.w  #$1, $74(a6)                            ; 33DEA  536e0074  parametro_de_aparicao
    bra.w   loc_34690                               ; 33DEE  600008a0
loc_33DF2:
    clr.w   $74(a6)                                 ; 33DF2  426e0074  parametro_de_aparicao
loc_33DF6:
    bsr.w   vermelho_c_estado_25                    ; 33DF6  6100058c
    tst.w   d3                                      ; 33DFA  4a43
    bpl.w   loc_343A0                               ; 33DFC  6a0005a2
    tst.b   $1(a4)                                  ; 33E00  4a2c0001
    beq.w   loc_34690                               ; 33E04  6700088a
loc_33E08:
    move.b  #$1, $22(a6)                            ; 33E08  1d7c00010022  estado
    clr.b   $23(a6)                                 ; 33E0E  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 33E12  1d7c00010024  duracao_do_passo
    moveq   #$20, d0                                ; 33E18  7020
    move.w  d0, $42(a6)                             ; 33E1A  3d400042  acel_x
    move.w  d0, $48(a6)                             ; 33E1E  3d400048  acel_z

; --------------------------------------------------------------------------------
vermelho_c_estado_01:
    bsr.w   vermelho_c_estado_25                    ; 33E22  61000560
    tst.w   d3                                      ; 33E26  4a43
    bpl.w   loc_343A0                               ; 33E28  6a000576
    cmpi.b  #$1, $24(a6)                            ; 33E2C  0c2e00010024  duracao_do_passo
    bne.w   loc_34690                               ; 33E32  6600085c
    tst.b   $1(a4)                                  ; 33E36  4a2c0001
    beq.w   loc_33DA0                               ; 33E3A  6700ff64
    move.b  $8(a6), d0                              ; 33E3E  102e0008  numero_do_slot
    lea.l   $c000.w, a5                             ; 33E42  4bf8c000  objetos
    move.w  #$ffc0, d7                              ; 33E46  3e3cffc0
    cmp.b   $ed5c.w, d0                             ; 33E4A  b038ed5c  vaga_p1_esquerda
    beq.w   loc_33F02                               ; 33E4E  670000b2
    move.w  #$40, d7                                ; 33E52  3e3c0040
    cmp.b   $ed5d.w, d0                             ; 33E56  b038ed5d  vaga_p1_direita
    beq.w   loc_33F02                               ; 33E5A  670000a6
    lea.l   $c200.w, a5                             ; 33E5E  4bf8c200  objeto_jogador2
    move.w  #$ffc0, d7                              ; 33E62  3e3cffc0
    cmp.b   $ed5e.w, d0                             ; 33E66  b038ed5e  vaga_p2_esquerda
    beq.w   loc_33F02                               ; 33E6A  67000096
    move.w  #$40, d7                                ; 33E6E  3e3c0040
    cmp.b   $ed5f.w, d0                             ; 33E72  b038ed5f  vaga_p2_direita
    beq.w   loc_33F02                               ; 33E76  6700008a
    moveq   #$0, d7                                 ; 33E7A  7e00
    move.w  #$2, d0                                 ; 33E7C  303c0002
    move.w  #$6, d3                                 ; 33E80  363c0006
    lea.l   $ed5c.w, a0                             ; 33E84  41f8ed5c  vaga_p1_esquerda
    lea.l   $c200.w, a3                             ; 33E88  47f8c200  objeto_jogador2
    lea.l   $c000.w, a5                             ; 33E8C  4bf8c000  objetos
    cmpi.b  #$2, $1(a4)                             ; 33E90  0c2c00020001
    beq.b   loc_33EAC                               ; 33E96  6714
    move.w  #$6, d0                                 ; 33E98  303c0006
    move.w  #$2, d3                                 ; 33E9C  363c0002
    lea.l   $ed5e.w, a0                             ; 33EA0  41f8ed5e  vaga_p2_esquerda
    lea.l   $c000.w, a3                             ; 33EA4  47f8c000  objetos
    lea.l   $c200.w, a5                             ; 33EA8  4bf8c200  objeto_jogador2
loc_33EAC:
    tst.w   (a4, d0.w)                              ; 33EAC  4a740000
    bmi.b   loc_33EBA                               ; 33EB0  6b08
    tst.b   (a0)+                                   ; 33EB2  4a18
    beq.b   loc_33F02                               ; 33EB4  674c
    tst.b   (a0)+                                   ; 33EB6  4a18
    beq.b   loc_33F02                               ; 33EB8  6748
loc_33EBA:
    movea.l a3, a5                                  ; 33EBA  2a4b
    move.w  $2c(a5), d1                             ; 33EBC  322d002c
    sub.w   $2c(a6), d1                             ; 33EC0  926e002c  x_base
    move.w  $30(a5), d2                             ; 33EC4  342d0030
    sub.w   $30(a6), d2                             ; 33EC8  946e0030  z_base
    move.l  (a4, d3.w), d0                          ; 33ECC  20343000
    lea.l   $346f0(pc), a1                          ; 33ED0  43fa081e
    moveq   #$0, d3                                 ; 33ED4  7600
    move.b  $3d(a6), d3                             ; 33ED6  162e003d  temperamento
    add.w   d3, d3                                  ; 33EDA  d643
    add.b   $8(a6), d3                              ; 33EDC  d62e0008  numero_do_slot
    andi.w  #$e, d3                                 ; 33EE0  0243000e
    move.w  (a1, d3.w), d3                          ; 33EE4  36313000
    sub.l   d0, d3                                  ; 33EE8  9680
    bcs.b   loc_33F56                               ; 33EEA  656a
    neg.w   d1                                      ; 33EEC  4441
    neg.w   d2                                      ; 33EEE  4442
    cmpi.w  #$200, d3                               ; 33EF0  0c430200
    bcc.b   loc_33F56                               ; 33EF4  6460
    clr.w   $44(a6)                                 ; 33EF6  426e0044  alvo_vel_x
    clr.w   $4a(a6)                                 ; 33EFA  426e004a  alvo_vel_z
    bra.w   loc_33FF6                               ; 33EFE  600000f6
loc_33F02:
    move.w  $2c(a5), d1                             ; 33F02  322d002c
    add.w   d7, d1                                  ; 33F06  d247
    sub.w   $2c(a6), d1                             ; 33F08  926e002c  x_base
    move.w  $30(a5), d2                             ; 33F0C  342d0030
    sub.w   $30(a6), d2                             ; 33F10  946e0030  z_base
    move.w  d2, d3                                  ; 33F14  3602
    bpl.b   loc_33F1A                               ; 33F16  6a02
    neg.w   d3                                      ; 33F18  4443
loc_33F1A:
    cmpi.w  #$3, d3                                 ; 33F1A  0c430003
    bcc.b   loc_33F56                               ; 33F1E  6436
    tst.w   d7                                      ; 33F20  4a47
    beq.b   loc_33F56                               ; 33F22  6732
    bpl.b   loc_33F2C                               ; 33F24  6a06
    move.w  d1, d3                                  ; 33F26  3601
    bmi.b   loc_33F56                               ; 33F28  6b2c
    bra.b   loc_33F32                               ; 33F2A  6006
loc_33F2C:
    move.w  d1, d3                                  ; 33F2C  3601
    bpl.b   loc_33F56                               ; 33F2E  6a26
    neg.w   d3                                      ; 33F30  4443
loc_33F32:
    cmpi.w  #$10, d3                                ; 33F32  0c430010
    bcs.b   loc_33F56                               ; 33F36  651e
    tst.b   $64(a6)                                 ; 33F38  4a2e0064  espera
    bne.b   loc_33F56                               ; 33F3C  6618
    move.w  $ed32.w, d4                             ; 33F3E  3838ed32  camera_x
    addi.w  #$a0, d4                                ; 33F42  064400a0
    sub.w   $2c(a6), d4                             ; 33F46  986e002c  x_base
    bpl.b   loc_33F4E                               ; 33F4A  6a02
    neg.w   d4                                      ; 33F4C  4444
loc_33F4E:
    cmpi.w  #$a0, d4                                ; 33F4E  0c4400a0
    bcs.w   loc_340D2                               ; 33F52  6500017e
loc_33F56:
    moveq   #$0, d6                                 ; 33F56  7c00
    tst.w   d7                                      ; 33F58  4a47
    bmi.b   loc_33F62                               ; 33F5A  6b06
    bne.b   loc_33F6E                               ; 33F5C  6610
    tst.w   d1                                      ; 33F5E  4a41
    bpl.b   loc_33F6E                               ; 33F60  6a0c
loc_33F62:
    bsr.b   sub_33F7E                               ; 33F62  611a
    tst.w   d0                                      ; 33F64  4a40
    bmi.w   loc_340BC                               ; 33F66  6b000154
    bra.w   loc_33FF6                               ; 33F6A  6000008a
loc_33F6E:
    neg.w   d1                                      ; 33F6E  4441
    bsr.b   sub_33F7E                               ; 33F70  610c
    tst.w   d0                                      ; 33F72  4a40
    bmi.w   loc_340BC                               ; 33F74  6b000146
    neg.w   $44(a6)                                 ; 33F78  446e0044  alvo_vel_x
    bra.b   loc_33FF6                               ; 33F7C  6078

; --------------------------------------------------------------------------------
sub_33F7E:
    tst.w   d1                                      ; 33F7E  4a41
    bpl.b   sub_33FC4                               ; 33F80  6a42
loc_33F82:
    neg.w   d1                                      ; 33F82  4441
    cmpi.w  #$10, d1                                ; 33F84  0c410010
    bcc.b   loc_33F94                               ; 33F88  640a
    tst.w   d2                                      ; 33F8A  4a42
    beq.b   sub_33FC4                               ; 33F8C  6736
    bset.b  #$1, d6                                 ; 33F8E  08c60001
    bra.b   loc_33FC8                               ; 33F92  6034
loc_33F94:
    bset.b  #$1, d6                                 ; 33F94  08c60001
    move.w  d2, d3                                  ; 33F98  3602
    bpl.b   loc_33F9E                               ; 33F9A  6a02
    neg.w   d3                                      ; 33F9C  4443
loc_33F9E:
    cmpi.w  #$10, d3                                ; 33F9E  0c430010
    bcs.b   loc_33FB0                               ; 33FA2  650c
    tst.b   d7                                      ; 33FA4  4a07
    beq.b   loc_33FD8                               ; 33FA6  6730
    cmpi.w  #$50, d1                                ; 33FA8  0c410050
    bcc.b   loc_33FF2                               ; 33FAC  6444
    bra.b   loc_33FD8                               ; 33FAE  6028
loc_33FB0:
    neg.w   d2                                      ; 33FB0  4442
    bra.b   loc_33FCC                               ; 33FB2  6018

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_33FB4:
    tst.b   $64(a6)                                 ; 33FB4  4a2e0064  espera
    beq.b   loc_33F82                               ; 33FB8  67c8
    bsr.w   sub_33FC4                               ; 33FBA  61000008
    neg.w   $44(a6)                                 ; 33FBE  446e0044  alvo_vel_x
    rts                                             ; 33FC2  4e75

; --------------------------------------------------------------------------------
sub_33FC4:
    bset.b  #$0, d6                                 ; 33FC4  08c60000
loc_33FC8:
    tst.w   d2                                      ; 33FC8  4a42
    beq.b   loc_33FD8                               ; 33FCA  670c
loc_33FCC:
    bpl.b   loc_33FD4                               ; 33FCC  6a06
    bset.b  #$2, d6                                 ; 33FCE  08c60002
    bra.b   loc_33FD8                               ; 33FD2  6004
loc_33FD4:
    bset.b  #$3, d6                                 ; 33FD4  08c60003
loc_33FD8:
    lea.l   $34714(pc), a0                          ; 33FD8  41fa073a
    andi.w  #$f, d6                                 ; 33FDC  0246000f
    add.w   d6, d6                                  ; 33FE0  dc46
    add.w   d6, d6                                  ; 33FE2  dc46
    adda.w  d6, a0                                  ; 33FE4  d0c6
    move.w  (a0)+, $44(a6)                          ; 33FE6  3d580044  alvo_vel_x
    move.w  (a0)+, $4a(a6)                          ; 33FEA  3d58004a  alvo_vel_z
    moveq   #$0, d0                                 ; 33FEE  7000
    rts                                             ; 33FF0  4e75
loc_33FF2:
    moveq   #$ff, d0                                ; 33FF2  70ff
    rts                                             ; 33FF4  4e75
loc_33FF6:
    move.b  $58(a6), d0                             ; 33FF6  102e0058  colisao
    andi.w  #$c0, d0                                ; 33FFA  024000c0
    beq.b   loc_3401A                               ; 33FFE  671a
    move.w  $40(a6), d1                             ; 34000  322e0040  vel_x
    btst.b  #$6, d0                                 ; 34004  08000006
    bne.b   loc_3400C                               ; 34008  6602
    neg.w   d1                                      ; 3400A  4441
loc_3400C:
    tst.w   d1                                      ; 3400C  4a41
    bmi.b   loc_3401A                               ; 3400E  6b0a
    cmpi.w  #$41, $66(a6)                           ; 34010  0c6e00410066  altura_do_degrau
    bcs.w   loc_341E4                               ; 34016  650001cc
loc_3401A:
    moveq   #$0, d1                                 ; 3401A  7200
    move.w  $2c(a5), d0                             ; 3401C  302d002c
    sub.w   $2c(a6), d0                             ; 34020  906e002c  x_base
    beq.b   loc_34048                               ; 34024  6722
    tst.w   d0                                      ; 34026  4a40
    bpl.b   loc_3403A                               ; 34028  6a10
    bset.b  #$7, $c(a6)                             ; 3402A  08ee0007000c  direcao(b7)/costas(b4)
    tst.w   $44(a6)                                 ; 34030  4a6e0044  alvo_vel_x
    bmi.b   loc_34048                               ; 34034  6b12
    moveq   #$1, d1                                 ; 34036  7201
    bra.b   loc_34048                               ; 34038  600e
loc_3403A:
    bclr.b  #$7, $c(a6)                             ; 3403A  08ae0007000c  direcao(b7)/costas(b4)
    tst.w   $44(a6)                                 ; 34040  4a6e0044  alvo_vel_x
    bpl.b   loc_34048                               ; 34044  6a02
    moveq   #$1, d1                                 ; 34046  7201
loc_34048:
    bset.b  #$4, $c(a6)                             ; 34048  08ee0004000c  direcao(b7)/costas(b4)
    move.w  $30(a5), d0                             ; 3404E  302d0030
    addq.w  #$4, d0                                 ; 34052  5840
    sub.w   $30(a6), d0                             ; 34054  906e0030  z_base
    bpl.b   loc_34060                               ; 34058  6a06
    bclr.b  #$4, $c(a6)                             ; 3405A  08ae0004000c  direcao(b7)/costas(b4)
loc_34060:
    btst.b  #$4, $c(a6)                             ; 34060  082e0004000c  direcao(b7)/costas(b4)
    beq.b   loc_3407C                               ; 34066  6714
    lea.l   $34832(pc), a0                          ; 34068  41fa07c8  script_34832
    tst.w   $4a(a6)                                 ; 3406C  4a6e004a  alvo_vel_z
    bmi.b   loc_34076                               ; 34070  6b04
    tst.w   d1                                      ; 34072  4a41
    beq.b   loc_3408E                               ; 34074  6718
loc_34076:
    lea.l   $3487c(pc), a0                          ; 34076  41fa0804  script_3487C
    bra.b   loc_3408E                               ; 3407A  6012
loc_3407C:
    lea.l   $34902(pc), a0                          ; 3407C  41fa0884  script_34902
    tst.w   $4a(a6)                                 ; 34080  4a6e004a  alvo_vel_z
    bpl.b   loc_3408A                               ; 34084  6a04
    tst.w   d1                                      ; 34086  4a41
    beq.b   loc_3408E                               ; 34088  6704
loc_3408A:
    lea.l   $3494c(pc), a0                          ; 3408A  41fa08c0  script_3494C
loc_3408E:
    cmp.b   $25(a6), d1                             ; 3408E  b22e0025
    beq.b   loc_3409C                               ; 34092  6708
    neg.b   $23(a6)                                 ; 34094  442e0023  passo_do_script
    addq.b  #$3, $23(a6)                            ; 34098  562e0023  passo_do_script
loc_3409C:
    move.b  d1, $25(a6)                             ; 3409C  1d410025
    move.l  a0, $28(a6)                             ; 340A0  2d480028  script
    tst.w   $44(a6)                                 ; 340A4  4a6e0044  alvo_vel_x
    bne.w   loc_34690                               ; 340A8  660005e6
    tst.w   $4a(a6)                                 ; 340AC  4a6e004a  alvo_vel_z
    bne.w   loc_34690                               ; 340B0  660005de
    addq.b  #$1, $24(a6)                            ; 340B4  522e0024  duracao_do_passo
    bra.w   loc_34690                               ; 340B8  600005d6
loc_340BC:
    clr.b   $3c(a6)                                 ; 340BC  422e003c
    move.w  #$30, d0                                ; 340C0  303c0030
    neg.w   d7                                      ; 340C4  4447
    move.w  #$300, $44(a6)                          ; 340C6  3d7c03000044  alvo_vel_x
    lea.l   $349d2(pc), a0                          ; 340CC  41fa0904  script_349D2
    bra.b   loc_340EA                               ; 340D0  6018
loc_340D2:
    bra.w   vermelho_c_estado_40                    ; 340D2  600002da

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_340D6:
    move.b  #$1, $3c(a6)                            ; 340D6  1d7c0001003c
    move.w  #$ffa0, d0                              ; 340DC  303cffa0
    move.w  #$400, $44(a6)                          ; 340E0  3d7c04000044  alvo_vel_x
    lea.l   $34a1c(pc), a0                          ; 340E6  41fa0934  script_34A1C
loc_340EA:
    move.l  a0, $28(a6)                             ; 340EA  2d480028  script
    bclr.b  #$7, $c(a6)                             ; 340EE  08ae0007000c  direcao(b7)/costas(b4)
    move.w  #$80, $42(a6)                           ; 340F4  3d7c00800042  acel_x
    tst.w   d7                                      ; 340FA  4a47
    bmi.b   loc_3410A                               ; 340FC  6b0c
    bset.b  #$7, $c(a6)                             ; 340FE  08ee0007000c  direcao(b7)/costas(b4)
    neg.w   $44(a6)                                 ; 34104  446e0044  alvo_vel_x
    neg.w   d0                                      ; 34108  4440
loc_3410A:
    add.w   $2c(a5), d0                             ; 3410A  d06d002c
    move.w  d0, $3a(a6)                             ; 3410E  3d40003a
    move.b  #$2, $22(a6)                            ; 34112  1d7c00020022  estado
    moveq   #$0, d0                                 ; 34118  7000
    move.w  d0, $46(a6)                             ; 3411A  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 3411E  3d40004a  alvo_vel_z
    move.b  d0, $23(a6)                             ; 34122  1d400023  passo_do_script
    move.b  #$1, $24(a6)                            ; 34126  1d7c00010024  duracao_do_passo

; --------------------------------------------------------------------------------
vermelho_c_estado_02:
    move.w  $3a(a6), d0                             ; 3412C  302e003a
    sub.w   $2c(a6), d0                             ; 34130  906e002c  x_base
    tst.w   $44(a6)                                 ; 34134  4a6e0044  alvo_vel_x
    bmi.b   loc_34140                               ; 34138  6b06
    tst.w   d0                                      ; 3413A  4a40
    bpl.b   loc_34144                               ; 3413C  6a06
    bra.b   loc_34164                               ; 3413E  6024
loc_34140:
    tst.w   d0                                      ; 34140  4a40
    bpl.b   loc_34164                               ; 34142  6a20
loc_34144:
    move.b  $58(a6), d0                             ; 34144  102e0058  colisao
    andi.w  #$c0, d0                                ; 34148  024000c0
    beq.w   loc_34690                               ; 3414C  67000542
    cmpi.w  #$41, $66(a6)                           ; 34150  0c6e00410066  altura_do_degrau
    bcs.w   loc_341E4                               ; 34156  6500008c
    move.b  #$1e, $64(a6)                           ; 3415A  1d7c001e0064  espera
    bra.w   loc_33E08                               ; 34160  6000fca6
loc_34164:
    tst.b   $3c(a6)                                 ; 34164  4a2e003c
    bne.b   loc_3416E                               ; 34168  6604
    bra.w   loc_33E08                               ; 3416A  6000fc9c
loc_3416E:
    move.b  #$3, $22(a6)                            ; 3416E  1d7c00030022  estado
    move.w  #$fd00, $4c(a6)                         ; 34174  3d7cfd00004c  vel_y
    clr.b   $23(a6)                                 ; 3417A  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 3417E  1d7c00010024  duracao_do_passo
    lea.l   $34b32(pc), a0                          ; 34184  41fa09ac  script_34B32
    move.l  a0, $28(a6)                             ; 34188  2d480028  script
    bclr.b  #$4, $58(a6)                            ; 3418C  08ae00040058  colisao
    clr.b   $25(a6)                                 ; 34192  422e0025

; --------------------------------------------------------------------------------
vermelho_c_estado_03:
    btst.b  #$4, $58(a6)                            ; 34196  082e00040058  colisao
    bne.b   loc_341C6                               ; 3419C  6628
    tst.b   $25(a6)                                 ; 3419E  4a2e0025
    bne.b   loc_341BE                               ; 341A2  661a
    move.b  $58(a6), d0                             ; 341A4  102e0058  colisao
    andi.w  #$c0, d0                                ; 341A8  024000c0
    bne.b   loc_341BE                               ; 341AC  6610
    moveq   #$1, d5                                 ; 341AE  7a01
    move.l  a5, -(a7)                               ; 341B0  2f0d
    moveq   #$0, d0                                 ; 341B2  7000
    movea.l (a7)+, a5                               ; 341B4  2a5f
    tst.b   d0                                      ; 341B6  4a00
    beq.w   loc_34690                               ; 341B8  670004d6
    bra.b   loc_341C6                               ; 341BC  6008
loc_341BE:
    clr.w   $40(a6)                                 ; 341BE  426e0040  vel_x
    clr.w   $44(a6)                                 ; 341C2  426e0044  alvo_vel_x
loc_341C6:
    move.b  #$80, d6                                ; 341C6  1c3c0080
    moveq   #$0, d7                                 ; 341CA  7e00
    tst.w   $44(a6)                                 ; 341CC  4a6e0044  alvo_vel_x
    bmi.w   loc_33E08                               ; 341D0  6b00fc36
    move.b  #$40, d6                                ; 341D4  1c3c0040
    bra.w   loc_33E08                               ; 341D8  6000fc2e

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_341DC:
    move.b  #$5, $22(a6)                            ; 341DC  1d7c00050022  estado
    bra.b   loc_341EA                               ; 341E2  6006
loc_341E4:
    move.b  #$4, $22(a6)                            ; 341E4  1d7c00040022  estado
loc_341EA:
    lea.l   $34b4c(pc), a0                          ; 341EA  41fa0960  script_34B4C
    move.l  a0, $28(a6)                             ; 341EE  2d480028  script
    move.b  #$7, $24(a6)                            ; 341F2  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 341F8  7000
    move.b  d0, $23(a6)                             ; 341FA  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 341FE  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 34202  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 34206  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 3420A  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 3420E  3d40004a  alvo_vel_z
    move.w  #$10, $42(a6)                           ; 34212  3d7c00100042  acel_x
    bclr.b  #$4, $58(a6)                            ; 34218  08ae00040058  colisao

; --------------------------------------------------------------------------------
vermelho_c_estado_04:
    cmpi.b  #$1, $23(a6)                            ; 3421E  0c2e00010023  passo_do_script
    bcs.w   loc_34690                               ; 34224  6500046a
    bne.b   loc_3424E                               ; 34228  6624
    cmpi.b  #$1, $24(a6)                            ; 3422A  0c2e00010024  duracao_do_passo
    bne.w   loc_34690                               ; 34230  6600045e
    move.w  #$fa00, d0                              ; 34234  303cfa00
    cmpi.b  #$4, $22(a6)                            ; 34238  0c2e00040022  estado
    beq.b   loc_34244                               ; 3423E  6704
    move.w  #$f800, d0                              ; 34240  303cf800
loc_34244:
    move.w  d0, $4c(a6)                             ; 34244  3d40004c  vel_y
    bclr.b  #$4, $58(a6)                            ; 34248  08ae00040058  colisao
loc_3424E:
    btst.b  #$4, $58(a6)                            ; 3424E  082e00040058  colisao
    bne.b   loc_34284                               ; 34254  662e
    move.b  #$ff, $24(a6)                           ; 34256  1d7c00ff0024  duracao_do_passo
    move.b  #$2, $23(a6)                            ; 3425C  1d7c00020023  passo_do_script
    tst.b   $4c(a6)                                 ; 34262  4a2e004c  vel_y
    bmi.b   loc_3426E                               ; 34266  6b06
    move.b  #$3, $23(a6)                            ; 34268  1d7c00030023  passo_do_script
loc_3426E:
    move.w  #$ff00, d1                              ; 3426E  323cff00
    btst.b  #$7, $c(a6)                             ; 34272  082e0007000c  direcao(b7)/costas(b4)
    bne.b   loc_3427C                               ; 34278  6602
    neg.w   d1                                      ; 3427A  4441
loc_3427C:
    move.w  d1, $44(a6)                             ; 3427C  3d410044  alvo_vel_x
    bra.w   loc_34690                               ; 34280  6000040e
loc_34284:
    cmpi.b  #$4, $23(a6)                            ; 34284  0c2e00040023  passo_do_script
    beq.b   loc_342B4                               ; 3428A  6728
    move.b  #$4, $22(a6)                            ; 3428C  1d7c00040022  estado
    lea.l   $34b4c(pc), a0                          ; 34292  41fa08b8  script_34B4C
    move.l  a0, $28(a6)                             ; 34296  2d480028  script
    move.b  #$4, $23(a6)                            ; 3429A  1d7c00040023  passo_do_script
    move.b  #$7, $24(a6)                            ; 342A0  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 342A6  7000
    move.w  d0, $40(a6)                             ; 342A8  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 342AC  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 342B0  3d400044  alvo_vel_x
loc_342B4:
    cmpi.b  #$1, $24(a6)                            ; 342B4  0c2e00010024  duracao_do_passo
    beq.w   loc_33DA0                               ; 342BA  6700fae4
    bra.w   loc_34690                               ; 342BE  600003d0
loc_342C2:
    move.b  #$18, $22(a6)                           ; 342C2  1d7c00180022  estado
    lea.l   $34ba6(pc), a0                          ; 342C8  41fa08dc  script_34BA6
    move.l  a0, $28(a6)                             ; 342CC  2d480028  script
    move.b  #$7, $24(a6)                            ; 342D0  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 342D6  7000
    move.b  d0, $23(a6)                             ; 342D8  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 342DC  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 342E0  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 342E4  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 342E8  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 342EC  3d40004a  alvo_vel_z
    move.w  #$10, $42(a6)                           ; 342F0  3d7c00100042  acel_x
    bclr.b  #$4, $58(a6)                            ; 342F6  08ae00040058  colisao

; --------------------------------------------------------------------------------
vermelho_c_estado_24:
    cmpi.b  #$1, $23(a6)                            ; 342FC  0c2e00010023  passo_do_script
    bcs.w   loc_34690                               ; 34302  6500038c
    bne.b   loc_3431E                               ; 34306  6616
    cmpi.b  #$1, $24(a6)                            ; 34308  0c2e00010024  duracao_do_passo
    bne.w   loc_34690                               ; 3430E  66000380
    move.w  #$fa00, $4c(a6)                         ; 34312  3d7cfa00004c  vel_y
    bclr.b  #$4, $58(a6)                            ; 34318  08ae00040058  colisao
loc_3431E:
    btst.b  #$4, $58(a6)                            ; 3431E  082e00040058  colisao
    bne.b   loc_34354                               ; 34324  662e
    move.b  #$ff, $24(a6)                           ; 34326  1d7c00ff0024  duracao_do_passo
    move.b  #$2, $23(a6)                            ; 3432C  1d7c00020023  passo_do_script
    tst.b   $4c(a6)                                 ; 34332  4a2e004c  vel_y
    bmi.b   loc_3433E                               ; 34336  6b06
    move.b  #$3, $23(a6)                            ; 34338  1d7c00030023  passo_do_script
loc_3433E:
    move.w  #$ff00, d1                              ; 3433E  323cff00
    btst.b  #$7, $c(a6)                             ; 34342  082e0007000c  direcao(b7)/costas(b4)
    bne.b   loc_3434C                               ; 34348  6602
    neg.w   d1                                      ; 3434A  4441
loc_3434C:
    move.w  d1, $44(a6)                             ; 3434C  3d410044  alvo_vel_x
    bra.w   loc_34690                               ; 34350  6000033e
loc_34354:
    cmpi.b  #$4, $23(a6)                            ; 34354  0c2e00040023  passo_do_script
    beq.b   loc_34376                               ; 3435A  671a
    move.b  #$4, $23(a6)                            ; 3435C  1d7c00040023  passo_do_script
    move.b  #$7, $24(a6)                            ; 34362  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 34368  7000
    move.w  d0, $40(a6)                             ; 3436A  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 3436E  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 34372  3d400044  alvo_vel_x
loc_34376:
    cmpi.b  #$1, $24(a6)                            ; 34376  0c2e00010024  duracao_do_passo
    beq.w   loc_345AC                               ; 3437C  6700022e
    bra.w   loc_34690                               ; 34380  6000030e

; --------------------------------------------------------------------------------
vermelho_c_estado_25:
    move.w  $ec2a.w, d0                             ; 34384  3038ec2a  contador_de_quadros
    andi.w  #$7, d0                                 ; 34388  02400007
    cmp.b   $f(a6), d0                              ; 3438C  b02e000f  fase_de_decisao
    beq.b   loc_34396                               ; 34390  6704
    moveq   #$ff, d3                                ; 34392  76ff
    rts                                             ; 34394  4e75
loc_34396:
    lea.l   $347d8(pc), a1                          ; 34396  43fa0440
    jmp     ia_escolhe_ataque                       ; 3439A  4ef90000a95a
loc_343A0:
    lea.l   $347f4(pc), a0                          ; 343A0  41fa0452  tabela_347F4
    add.w   d3, d3                                  ; 343A4  d643
    add.w   d3, d3                                  ; 343A6  d643
    movea.l (a0, d3.w), a0                          ; 343A8  20703000
    jmp     (a0)                                    ; 343AC  4ed0

; --------------------------------------------------------------------------------
vermelho_c_estado_40:
    move.b  #$f, $22(a6)                            ; 343AE  1d7c000f0022  estado
    lea.l   $34ab8(pc), a0                          ; 343B4  41fa0702  script_34AB8
    move.l  a0, $28(a6)                             ; 343B8  2d480028  script
    move.b  #$1, $24(a6)                            ; 343BC  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 343C2  7000
    move.b  d0, $23(a6)                             ; 343C4  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 343C8  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 343CC  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 343D0  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 343D4  3d400046  vel_z
    move.w  d0, $48(a6)                             ; 343D8  3d400048  acel_z
    move.w  d0, $4a(a6)                             ; 343DC  3d40004a  alvo_vel_z

; --------------------------------------------------------------------------------
vermelho_c_estado_15:
    tst.b   $23(a6)                                 ; 343E0  4a2e0023  passo_do_script
    bne.b   loc_34402                               ; 343E4  661c
    cmpi.b  #$2, $24(a6)                            ; 343E6  0c2e00020024  duracao_do_passo
    bcs.w   loc_34690                               ; 343EC  650002a2
    beq.w   loc_33DA0                               ; 343F0  6700f9ae
    bsr.w   vermelho_c_estado_25                    ; 343F4  6100ff8e
    tst.w   d3                                      ; 343F8  4a43
    bpl.w   loc_343A0                               ; 343FA  6a00ffa4
    bra.w   loc_34690                               ; 343FE  60000290
loc_34402:
    cmpi.b  #$3, $23(a6)                            ; 34402  0c2e00030023  passo_do_script
    bne.w   loc_34690                               ; 34408  66000286
    cmpi.b  #$1, $24(a6)                            ; 3440C  0c2e00010024  duracao_do_passo
    bne.w   loc_34690                               ; 34412  6600027c
    move.l  a6, -(a7)                               ; 34416  2f0e
    jsr     sub_0C18E                               ; 34418  4eb90000c18e
    bcc.b   loc_3442C                               ; 3441E  640c
    subq.w  #$1, $ed5a.w                            ; 34420  5378ed5a  inimigos_vivos
    movea.l (a7), a5                                ; 34424  2a57
    jsr     sub_3207C                               ; 34426  4eb90003207c
loc_3442C:
    movea.l (a7)+, a6                               ; 3442C  2c5f
    bra.w   loc_34690                               ; 3442E  60000260

; --------------------------------------------------------------------------------
sub_34432:
    move.b  #$b, $22(a6)                            ; 34432  1d7c000b0022  estado
    lea.l   $34c42(pc), a0                          ; 34438  41fa0808  script_34C42
    clr.b   $79(a6)                                 ; 3443C  422e0079  golpe_recebido
    move.l  a0, $28(a6)                             ; 34440  2d480028  script
    clr.b   $23(a6)                                 ; 34444  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 34448  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 3444E  7000
    move.b  d0, $7b(a6)                             ; 34450  1d40007b  vulnerabilidade
    move.w  d0, $40(a6)                             ; 34454  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 34458  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 3445C  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 34460  3d40004a  alvo_vel_z
    bra.b   sub_3447C                               ; 34464  6016

; --------------------------------------------------------------------------------
vermelho_c_estado_11:
    tst.b   $23(a6)                                 ; 34466  4a2e0023  passo_do_script
    bne.w   loc_34690                               ; 3446A  66000224
    cmpi.b  #$2, $24(a6)                            ; 3446E  0c2e00020024  duracao_do_passo
    bne.w   loc_34690                               ; 34474  6600021a
    bra.w   loc_33DA0                               ; 34478  6000f926

; --------------------------------------------------------------------------------
sub_3447C:
    lea.l   $e500.w, a0                             ; 3447C  41f8e500  montarias_livres
    moveq   #$f, d0                                 ; 34480  700f
    move.b  $8(a6), d1                              ; 34482  122e0008  numero_do_slot
loc_34486:
    cmp.b   (a0), d1                                ; 34486  b210
    beq.b   loc_34494                               ; 34488  670a
    addq.l  #$2, a0                                 ; 3448A  5488
    dbra    d0, loc_34486                           ; 3448C  51c8fff8
    bra.w   vermelho_c_estado_13                    ; 34490  60000136
loc_34494:
    clr.w   (a0)                                    ; 34494  4250
    rts                                             ; 34496  4e75

; --------------------------------------------------------------------------------
sub_34498:
    moveq   #$95, d0                                ; 34498  7095
    move.b  #$6, $22(a6)                            ; 3449A  1d7c00060022  estado
    lea.l   $34bee(pc), a0                          ; 344A0  41fa074c  script_34BEE
    move.b  #$ff, $7b(a6)                           ; 344A4  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 344AA  422e0079  golpe_recebido
    move.l  a0, $28(a6)                             ; 344AE  2d480028  script
    jsr     toca_som                                ; 344B2  4eb900003616  Poe o comando D0 na fila $EC40.
    clr.b   $23(a6)                                 ; 344B8  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 344BC  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 344C2  7000
    move.w  d0, $40(a6)                             ; 344C4  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 344C8  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 344CC  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 344D0  3d40004a  alvo_vel_z
    rts                                             ; 344D4  4e75

; --------------------------------------------------------------------------------
vermelho_c_estado_26:
    bsr.b   sub_34498                               ; 344D6  61c0
    move.l  a6, -(a7)                               ; 344D8  2f0e
    jsr     sub_0C18E                               ; 344DA  4eb90000c18e
    bcc.b   loc_34528                               ; 344E0  6446
    movea.l (a7), a5                                ; 344E2  2a57
    move.w  $10(a5), $2c(a6)                        ; 344E4  3d6d0010002c  x_base
    move.w  $14(a5), $30(a6)                        ; 344EA  3d6d00140030  z_base
    move.w  $18(a5), $34(a6)                        ; 344F0  3d6d00180034  y_base
    move.b  $c(a5), $c(a6)                          ; 344F6  1d6d000c000c  direcao(b7)/costas(b4)
    move.b  $f0(a5), $70(a6)                        ; 344FC  1d6d00f00070  energia
    move.b  $7a(a5), $7a(a6)                        ; 34502  1d6d007a007a
    move.b  $5b(a5), $5b(a6)                        ; 34508  1d6d005b005b
    move.b  $bf(a5), d0                             ; 3450E  102d00bf
    move.b  d0, $3f(a6)                             ; 34512  1d40003f  variante
    andi.w  #$f, d0                                 ; 34516  0240000f
    add.w   d0, d0                                  ; 3451A  d040
    add.w   d0, d0                                  ; 3451C  d040
    lea.l   $34700(pc), a0                          ; 3451E  41fa01e0  tabela_34700
    movea.l (a0, d0.w), a0                          ; 34522  20700000
    jsr     (a0)                                    ; 34526  4e90
loc_34528:
    movea.l (a7)+, a6                               ; 34528  2c5f
    rts                                             ; 3452A  4e75

; --------------------------------------------------------------------------------
vermelho_c_estado_06:
    tst.b   $23(a6)                                 ; 3452C  4a2e0023  passo_do_script
    bne.w   loc_34690                               ; 34530  6600015e
    cmpi.b  #$2, $24(a6)                            ; 34534  0c2e00020024  duracao_do_passo
    bne.w   loc_34690                               ; 3453A  66000154

; --------------------------------------------------------------------------------
vermelho_c_estado_32:
    cmpi.w  #$654, $26(a6)                          ; 3453E  0c6e06540026  temporizador
    bcs.b   loc_3454C                               ; 34544  6506
    move.w  #$654, $26(a6)                          ; 34546  3d7c06540026  temporizador
loc_3454C:
    bset.b  #$2, $80(a6)                            ; 3454C  08ee00020080  objeto_acoplado
    move.b  #$c, $22(a6)                            ; 34552  1d7c000c0022  estado
    lea.l   $34c7c(pc), a0                          ; 34558  41fa0722  script_34C7C
    move.l  a0, $28(a6)                             ; 3455C  2d480028  script
    clr.b   $23(a6)                                 ; 34560  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 34564  1d7c00010024  duracao_do_passo
    subq.w  #$1, $ed5a.w                            ; 3456A  5378ed5a  inimigos_vivos
    lea.l   $e500.w, a0                             ; 3456E  41f8e500  montarias_livres
    moveq   #$f, d0                                 ; 34572  700f
loc_34574:
    tst.b   (a0)                                    ; 34574  4a10
    beq.b   loc_34582                               ; 34576  670a
    addq.l  #$2, a0                                 ; 34578  5488
    dbra    d0, loc_34574                           ; 3457A  51c8fff8
    bra.w   vermelho_c_estado_12                    ; 3457E  60000008
loc_34582:
    move.b  $8(a6), (a0)+                           ; 34582  10ee0008  numero_do_slot
    clr.b   (a0)                                    ; 34586  4210

; --------------------------------------------------------------------------------
vermelho_c_estado_12:
    cmpi.b  #$3, $65(a6)                            ; 34588  0c2e00030065
    bcc.b   loc_345A8                               ; 3458E  6418
    cmpi.w  #$708, $26(a6)                          ; 34590  0c6e07080026  temporizador
    bcc.b   loc_345A8                               ; 34596  6410
    moveq   #$3, d7                                 ; 34598  7e03
    jsr     sub_0C9BC                               ; 3459A  4eb90000c9bc
    bcs.w   sub_3447C                               ; 345A0  6500feda
    bra.w   loc_34690                               ; 345A4  600000ea
loc_345A8:
    bsr.w   sub_3447C                               ; 345A8  6100fed2
loc_345AC:
    move.b  #$d, $22(a6)                            ; 345AC  1d7c000d0022  estado
    clr.b   $23(a6)                                 ; 345B2  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 345B6  1d7c00010024  duracao_do_passo
    move.w  #$80, $42(a6)                           ; 345BC  3d7c00800042  acel_x
    move.w  #$80, $48(a6)                           ; 345C2  3d7c00800048  acel_z

; --------------------------------------------------------------------------------
vermelho_c_estado_13:
    jsr     sub_0C0DA                               ; 345C8  4eb90000c0da
    moveq   #$8, d0                                 ; 345CE  7008
    sub.w   $14(a6), d6                             ; 345D0  9c6e0014  z
    bcc.b   loc_345DA                               ; 345D4  6404
    neg.w   d6                                      ; 345D6  4446
    moveq   #$4, d0                                 ; 345D8  7004
loc_345DA:
    cmpi.w  #$8, d6                                 ; 345DA  0c460008
    bcc.b   loc_345E2                               ; 345DE  6402
    moveq   #$0, d0                                 ; 345E0  7000
loc_345E2:
    bset.b  #$1, d0                                 ; 345E2  08c00001
    move.w  $ed32.w, d6                             ; 345E6  3c38ed32  camera_x
    cmpi.w  #$1200, d6                              ; 345EA  0c461200
    bcs.b   loc_34600                               ; 345EE  6510
    cmpi.w  #$12c0, d6                              ; 345F0  0c4612c0
    bcc.b   loc_34608                               ; 345F4  6412
    addi.w  #$a0, d6                                ; 345F6  064600a0
    sub.w   $10(a6), d6                             ; 345FA  9c6e0010  x
    bcc.b   loc_34608                               ; 345FE  6408
loc_34600:
    bset.b  #$0, d0                                 ; 34600  08c00000
    bclr.b  #$1, d0                                 ; 34604  08800001
loc_34608:
    move.w  d0, d6                                  ; 34608  3c00
    lea.l   $34714(pc), a0                          ; 3460A  41fa0108
    andi.w  #$f, d6                                 ; 3460E  0246000f
    add.w   d6, d6                                  ; 34612  dc46
    add.w   d6, d6                                  ; 34614  dc46
    adda.w  d6, a0                                  ; 34616  d0c6
    move.w  (a0)+, d1                               ; 34618  3218
    add.w   d1, d1                                  ; 3461A  d241
    add.w   d1, d1                                  ; 3461C  d241
    move.w  d1, $44(a6)                             ; 3461E  3d410044  alvo_vel_x
    move.w  (a0)+, d1                               ; 34622  3218
    add.w   d1, d1                                  ; 34624  d241
    add.w   d1, d1                                  ; 34626  d241
    move.w  d1, $4a(a6)                             ; 34628  3d41004a  alvo_vel_z
    lea.l   $34996(pc), a0                          ; 3462C  41fa0368  script_34996
    btst.b  #$2, d0                                 ; 34630  08000002
    bne.b   loc_34644                               ; 34634  660e
    lea.l   $348c6(pc), a0                          ; 34636  41fa028e  script_348C6
    btst.b  #$3, d0                                 ; 3463A  08000003
    bne.b   loc_34644                               ; 3463E  6604
    lea.l   $34a66(pc), a0                          ; 34640  41fa0424  script_34A66
loc_34644:
    move.l  a0, $28(a6)                             ; 34644  2d480028  script
    bset.b  #$7, $c(a6)                             ; 34648  08ee0007000c  direcao(b7)/costas(b4)
    btst.b  #$1, d0                                 ; 3464E  08000001
    bne.b   loc_3465A                               ; 34652  6606
    bclr.b  #$7, $c(a6)                             ; 34654  08ae0007000c  direcao(b7)/costas(b4)
loc_3465A:
    move.b  $58(a6), d0                             ; 3465A  102e0058  colisao
    andi.b  #$c0, d0                                ; 3465E  020000c0
    beq.w   loc_34690                               ; 34662  6700002c
    cmpi.w  #$41, $66(a6)                           ; 34666  0c6e00410066  altura_do_degrau
    bcs.w   loc_342C2                               ; 3466C  6500fc54
    bra.w   loc_34690                               ; 34670  6000001e

; --------------------------------------------------------------------------------
sub_34674:
    move.b  #$e, $22(a6)                            ; 34674  1d7c000e0022  estado
    rts                                             ; 3467A  4e75

; --------------------------------------------------------------------------------
vermelho_c_estado_14:
    clr.b   $7b(a6)                                 ; 3467C  422e007b  vulnerabilidade
    clr.w   $0(a6)                                  ; 34680  426e0000  flags
    jsr     libera_paleta                           ; 34684  4eb90000400e  Libera a linha de paleta do objeto.
    jmp     oculta_sprite                           ; 3468A  4ef900004400
loc_34690:
    jsr     acelera_x                               ; 34690  4eb9000045c4  Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z                               ; 34696  4eb9000045d8  Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade                               ; 3469C  4eb900004626  Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao                         ; 346A2  4eb90000458e  Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     colisao_cenario                         ; 346A8  4eb90000c42c  Compara com o mapa de alturas.
    jsr     ia_distancias                           ; 346AE  4eb90000ca6e  Distancia ao quadrado ate cada jogador e escolha do alvo.
    jsr     script_com_caixa_salvando               ; 346B4  4eb90000bd54  Salva a posicao base e cai em $BD66.
    jsr     sub_0ADB2                               ; 346BA  4eb90000adb2
    tst.b   d0                                      ; 346C0  4a00
    beq.b   loc_346D2                               ; 346C2  670e
    cmpi.b  #$3, $22(a6)                            ; 346C4  0c2e00030022  estado
    bne.b   loc_346D2                               ; 346CA  6606
    move.b  #$1, $25(a6)                            ; 346CC  1d7c00010025
loc_346D2:
    jmp     desenha_base_centro                     ; 346D2  4ef9000041fa
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 346D8
    dc.w    $4E71,$4E71,$4E71,$4E71,$2900,$1900,$2100,$1100; 346E8
    dc.w    $0D00,$1D00,$1500,$2500                     ; 346F8

tabela_34700:            ; 34700
    dc.l    sub_1C80A                                   ; [00] $1C80A
    dc.l    sub_1C828                                   ; [01] $1C828
    dc.l    sub_1DC2C                                   ; [02] $1DC2C
    dc.l    sub_1F006                                   ; [03] $1F006
    dc.l    sub_203FA                                   ; [04] $203FA
    dc.w    $0000,$0000,$0180,$0000,$FE80,$0000,$0000,$0000; 34714
    dc.w    $0000,$FE80,$0110,$FEF0,$FEF0,$FEF0,$0000,$0000; 34724
    dc.w    $0000,$0180,$0110,$0110,$FEF0,$0110,$0000,$0000; 34734
    dc.w    $0000,$0000,$0000,$0000,$0000,$0000,$0000,$0000; 34744

tabela_de_estados_vermelho_c:            ; 34754
    dc.l    vermelho_c_estado_00                        ; [00] $33DCA
    dc.l    vermelho_c_estado_01                        ; [01] $33E22
    dc.l    vermelho_c_estado_02                        ; [02] $3412C
    dc.l    vermelho_c_estado_03                        ; [03] $34196
    dc.l    vermelho_c_estado_04                        ; [04] $3421E
    dc.l    vermelho_c_estado_04                        ; [05] $3421E
    dc.l    vermelho_c_estado_06                        ; [06] $3452C
    dc.l    vermelho_c_estado_06                        ; [07] $3452C
    dc.l    vermelho_c_estado_06                        ; [08] $3452C
    dc.l    vermelho_c_estado_06                        ; [09] $3452C
    dc.l    vermelho_c_estado_06                        ; [10] $3452C
    dc.l    vermelho_c_estado_11                        ; [11] $34466
    dc.l    vermelho_c_estado_12                        ; [12] $34588
    dc.l    vermelho_c_estado_13                        ; [13] $345C8
    dc.l    vermelho_c_estado_14                        ; [14] $3467C
    dc.l    vermelho_c_estado_15                        ; [15] $343E0
    dc.l    vermelho_c_estado_15                        ; [16] $343E0
    dc.l    vermelho_c_estado_15                        ; [17] $343E0
    dc.l    vermelho_c_estado_15                        ; [18] $343E0
    dc.l    vermelho_c_estado_15                        ; [19] $343E0
    dc.l    vermelho_c_estado_15                        ; [20] $343E0
    dc.l    vermelho_c_estado_15                        ; [21] $343E0
    dc.l    vermelho_c_estado_15                        ; [22] $343E0
    dc.l    vermelho_c_estado_15                        ; [23] $343E0
    dc.l    vermelho_c_estado_24                        ; [24] $342FC
    dc.l    vermelho_c_estado_25                        ; [25] $34384
tabela_347BC:            ; 347BC
    dc.l    vermelho_c_estado_26                        ; [00] $344D6
    dc.l    vermelho_c_estado_26                        ; [01] $344D6
    dc.l    vermelho_c_estado_26                        ; [02] $344D6
    dc.l    vermelho_c_estado_26                        ; [03] $344D6
    dc.l    vermelho_c_estado_26                        ; [04] $344D6
    dc.l    vermelho_c_estado_26                        ; [05] $344D6
    dc.l    vermelho_c_estado_32                        ; [06] $3453E
    dc.l    vermelho_c_estado_33                        ; [07] $34AA2
    dc.l    vermelho_c_estado_33                        ; [08] $34AA2
    dc.l    vermelho_c_estado_33                        ; [09] $34AA2
    dc.l    vermelho_c_estado_33                        ; [10] $34AA2
    dc.l    vermelho_c_estado_33                        ; [11] $34AA2
    dc.l    vermelho_c_estado_33                        ; [12] $34AA2
    dc.l    vermelho_c_estado_33                        ; [13] $34AA2
tabela_347F4:            ; 347F4
    dc.l    vermelho_c_estado_40                        ; [00] $343AE
    dc.l    vermelho_c_estado_40                        ; [01] $343AE
    dc.l    vermelho_c_estado_40                        ; [02] $343AE
    dc.l    vermelho_c_estado_40                        ; [03] $343AE
    dc.l    vermelho_c_estado_40                        ; [04] $343AE
    dc.l    vermelho_c_estado_40                        ; [05] $343AE
    dc.l    vermelho_c_estado_40                        ; [06] $343AE
    dc.w    $0000,$00FF,$0000,$0000                     ; 34810

script_34818:                    ; 34818  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur  30  flags 1  dx   -6  dy    0  quadro  625   caixa [-6, 18, -60, 0]
    dc.b    $1E,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71
    dc.w    $83CF,$0EE4,$0000,$00FF,$0000,$0000         ; 34826

script_34832:                    ; 34832  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   6  flags 1  dx   10  dy   11  quadro  613   caixa [-22, 2, -71, -11]
    ; dur   6  flags 1  dx    9  dy   12  quadro  614   caixa [-21, 3, -72, -12]
    ; dur   6  flags 1  dx    6  dy    2  quadro  615   caixa [-18, 6, -62, -2]
    ; dur   6  flags 1  dx    7  dy    3  quadro  616   caixa [-19, 5, -63, -3]
    dc.b    $06,$01,$00,$0A,$00,$0B,$EA,$02,$B9,$F5,$02,$65
    dc.b    $06,$01,$00,$09,$00,$0C,$EB,$03,$B8,$F4,$02,$66
    dc.b    $06,$01,$00,$06,$00,$02,$EE,$06,$C2,$FE,$02,$67
    dc.b    $06,$01,$00,$07,$00,$03,$ED,$05,$C1,$FD,$02,$68
    dc.w    $83CC,$FFE5,$83CC,$00E5,$83CC,$03EE,$83CC,$02EE; 34864
    dc.w    $0000,$00FF,$0000,$0000                     ; 34874

script_3487C:                    ; 3487C  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   6  flags 1  dx    7  dy    3  quadro  616   caixa [-19, 5, -63, -3]
    ; dur   6  flags 1  dx    6  dy    2  quadro  615   caixa [-18, 6, -62, -2]
    ; dur   6  flags 1  dx    9  dy   12  quadro  614   caixa [-21, 3, -72, -12]
    ; dur   6  flags 1  dx   10  dy   11  quadro  613   caixa [-22, 2, -71, -11]
    dc.b    $06,$01,$00,$07,$00,$03,$ED,$05,$C1,$FD,$02,$68
    dc.b    $06,$01,$00,$06,$00,$02,$EE,$06,$C2,$FE,$02,$67
    dc.b    $06,$01,$00,$09,$00,$0C,$EB,$03,$B8,$F4,$02,$66
    dc.b    $06,$01,$00,$0A,$00,$0B,$EA,$02,$B9,$F5,$02,$65
    dc.w    $83CC,$02EE,$83CC,$03EE,$83CC,$00E5,$83CC,$FFE5; 348AE
    dc.w    $0000,$00FF,$0000,$0000                     ; 348BE

script_348C6:                    ; 348C6  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   4  flags 1  dx   10  dy   11  quadro  613   caixa [-22, 2, -71, -11]
    ; dur   4  flags 1  dx    9  dy   12  quadro  614   caixa [-21, 3, -72, -12]
    ; dur   4  flags 1  dx    6  dy    2  quadro  615   caixa [-18, 6, -62, -2]
    ; dur   4  flags 1  dx    7  dy    3  quadro  616   caixa [-19, 5, -63, -3]
    dc.b    $04,$01,$00,$0A,$00,$0B,$EA,$02,$B9,$F5,$02,$65
    dc.b    $04,$01,$00,$09,$00,$0C,$EB,$03,$B8,$F4,$02,$66
    dc.b    $04,$01,$00,$06,$00,$02,$EE,$06,$C2,$FE,$02,$67
    dc.b    $04,$01,$00,$07,$00,$03,$ED,$05,$C1,$FD,$02,$68
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 348F8

script_34902:                    ; 34902  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   6  flags 1  dx   -5  dy    0  quadro  617   caixa [-7, 17, -60, 0]
    ; dur   6  flags 1  dx   -6  dy    5  quadro  618   caixa [-6, 18, -65, -5]
    ; dur   6  flags 1  dx    4  dy    3  quadro  619   caixa [-16, 8, -63, -3]
    ; dur   6  flags 1  dx   -4  dy    3  quadro  620   caixa [-8, 16, -63, -3]
    dc.b    $06,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$69
    dc.b    $06,$01,$FF,$FA,$00,$05,$FA,$12,$BF,$FB,$02,$6A
    dc.b    $06,$01,$00,$04,$00,$03,$F0,$08,$C1,$FD,$02,$6B
    dc.b    $06,$01,$FF,$FC,$00,$03,$F8,$10,$C1,$FD,$02,$6C
    dc.w    $83CD,$0AEF,$83CD,$0CEB,$83CD,$03EC,$83CD,$0AED; 34934
    dc.w    $0000,$00FF,$0000,$0000                     ; 34944

script_3494C:                    ; 3494C  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   6  flags 1  dx   -4  dy    3  quadro  620   caixa [-8, 16, -63, -3]
    ; dur   6  flags 1  dx    4  dy    3  quadro  619   caixa [-16, 8, -63, -3]
    ; dur   6  flags 1  dx   -6  dy    5  quadro  618   caixa [-6, 18, -65, -5]
    ; dur   6  flags 1  dx   -5  dy    0  quadro  617   caixa [-7, 17, -60, 0]
    dc.b    $06,$01,$FF,$FC,$00,$03,$F8,$10,$C1,$FD,$02,$6C
    dc.b    $06,$01,$00,$04,$00,$03,$F0,$08,$C1,$FD,$02,$6B
    dc.b    $06,$01,$FF,$FA,$00,$05,$FA,$12,$BF,$FB,$02,$6A
    dc.b    $06,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$69
    dc.w    $83CD,$0AED,$83CD,$03EC,$83CD,$0CEB,$83CD,$0AEF; 3497E
    dc.w    $0000,$00FF,$0000,$0000                     ; 3498E

script_34996:                    ; 34996  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   4  flags 1  dx   -5  dy    0  quadro  617   caixa [-7, 17, -60, 0]
    ; dur   4  flags 1  dx   -6  dy    5  quadro  618   caixa [-6, 18, -65, -5]
    ; dur   4  flags 1  dx    4  dy    3  quadro  619   caixa [-16, 8, -63, -3]
    ; dur   4  flags 1  dx   -4  dy    3  quadro  620   caixa [-8, 16, -63, -3]
    dc.b    $04,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$69
    dc.b    $04,$01,$FF,$FA,$00,$05,$FA,$12,$BF,$FB,$02,$6A
    dc.b    $04,$01,$00,$04,$00,$03,$F0,$08,$C1,$FD,$02,$6B
    dc.b    $04,$01,$FF,$FC,$00,$03,$F8,$10,$C1,$FD,$02,$6C
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 349C8

script_349D2:                    ; 349D2  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   6  flags 1  dx    2  dy    0  quadro  621   caixa [-14, 10, -60, 0]
    ; dur   6  flags 1  dx   -5  dy    0  quadro  622   caixa [-7, 17, -60, 0]
    ; dur   6  flags 1  dx   -2  dy   -2  quadro  623   caixa [-10, 14, -58, 2]
    ; dur   6  flags 1  dx   -5  dy   -2  quadro  624   caixa [-7, 17, -58, 2]
    dc.b    $06,$01,$00,$02,$00,$00,$F2,$0A,$C4,$00,$02,$6D
    dc.b    $06,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$6E
    dc.b    $06,$01,$FF,$FE,$FF,$FE,$F6,$0E,$C6,$02,$02,$6F
    dc.b    $06,$01,$FF,$FB,$FF,$FE,$F9,$11,$C6,$02,$02,$70
    dc.w    $83CF,$06E4,$83CF,$0DE2,$83CF,$0AE6,$83CF,$0DE4; 34A04
    dc.w    $0000,$00FF,$0000,$0000                     ; 34A14

script_34A1C:                    ; 34A1C  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   4  flags 1  dx    2  dy    0  quadro  621   caixa [-14, 10, -60, 0]
    ; dur   4  flags 1  dx   -5  dy    0  quadro  622   caixa [-7, 17, -60, 0]
    ; dur   4  flags 1  dx   -2  dy   -2  quadro  623   caixa [-10, 14, -58, 2]
    ; dur   4  flags 1  dx   -5  dy   -2  quadro  624   caixa [-7, 17, -58, 2]
    dc.b    $04,$01,$00,$02,$00,$00,$F2,$0A,$C4,$00,$02,$6D
    dc.b    $04,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$6E
    dc.b    $04,$01,$FF,$FE,$FF,$FE,$F6,$0E,$C6,$02,$02,$6F
    dc.b    $04,$01,$FF,$FB,$FF,$FE,$F9,$11,$C6,$02,$02,$70
    dc.w    $83CF,$06E4,$83CF,$0DE2,$83CF,$0AE6,$83CF,$0DE4; 34A4E
    dc.w    $0000,$00FF,$0000,$0000                     ; 34A5E

script_34A66:                    ; 34A66  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   4  flags 1  dx    2  dy    0  quadro  621   caixa [-14, 10, -60, 0]
    ; dur   4  flags 1  dx   -5  dy    0  quadro  622   caixa [-7, 17, -60, 0]
    ; dur   4  flags 1  dx   -2  dy   -2  quadro  623   caixa [-10, 14, -58, 2]
    ; dur   4  flags 1  dx   -5  dy   -2  quadro  624   caixa [-7, 17, -58, 2]
    dc.b    $04,$01,$00,$02,$00,$00,$F2,$0A,$C4,$00,$02,$6D
    dc.b    $04,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$6E
    dc.b    $04,$01,$FF,$FE,$FF,$FE,$F6,$0E,$C6,$02,$02,$6F
    dc.b    $04,$01,$FF,$FB,$FF,$FE,$F9,$11,$C6,$02,$02,$70
    dc.w    $FFFF,$0504,$0000,$3C78,$D8E2               ; 34A98

; --------------------------------------------------------------------------------
vermelho_c_estado_33:
    move.b  d1, d7                                  ; 34AA2  1e01
    dc.w    $FFFA,$0000,$FA12,$C400,$0271,$FFFF,$0000,$00FF; 34AA4
    dc.w    $0000,$0000                                 ; 34AB4

script_34AB8:                    ; 34AB8  script de 12 bytes por passo, 7 passos
    dc.w    7
    ; dur  30  flags 1  dx   -6  dy    0  quadro  625   caixa [-6, 18, -60, 0]
    ; dur   4  flags 1  dx   -6  dy    0  quadro  625   caixa [-6, 18, -60, 0]
    ; dur   8  flags 1  dx    0  dy    0  quadro  626   caixa [-12, 12, -60, 0]
    ; dur  18  flags 1  dx    4  dy    0  quadro  627   caixa [-16, 8, -60, 0]
    ; dur   8  flags 1  dx    8  dy    0  quadro  628   caixa [-20, 4, -60, 0]
    ; dur  30  flags 1  dx    4  dy    0  quadro  627   caixa [-16, 8, -60, 0]
    ; dur   4  flags 1  dx    0  dy    0  quadro  626   caixa [-12, 12, -60, 0]
    dc.b    $1E,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71
    dc.b    $04,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71
    dc.b    $08,$01,$00,$00,$00,$00,$F4,$0C,$C4,$00,$02,$72
    dc.b    $12,$01,$00,$04,$00,$00,$F0,$08,$C4,$00,$02,$73
    dc.b    $08,$01,$00,$08,$00,$00,$EC,$04,$C4,$00,$02,$74
    dc.b    $1E,$01,$00,$04,$00,$00,$F0,$08,$C4,$00,$02,$73
    dc.b    $04,$01,$00,$00,$00,$00,$F4,$0C,$C4,$00,$02,$72
    dc.w    $83CF,$0EE4,$83CF,$0EE4,$83CF,$08E5,$83CF,$04E6; 34B0E
    dc.w    $83CF,$FFE6,$83CF,$04E6,$83CF,$08E5,$0504,$0000; 34B1E
    dc.w    $0034,$D0F0                                 ; 34B2E

script_34B32:                    ; 34B32  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur 255  flags 1  dx    0  dy   -4  quadro  636   caixa [-12, 12, -56, 4]
    dc.b    $FF,$01,$00,$00,$FF,$FC,$F4,$0C,$C8,$04,$02,$7C
    dc.w    $83CE,$02EF,$0000,$00FF,$0000,$0000         ; 34B40

script_34B4C:                    ; 34B4C  script de 12 bytes por passo, 5 passos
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
    dc.w    $83CE,$F5E1,$83CE,$F5E1,$83CE,$F5E1,$83CE,$00DE; 34B8A
    dc.w    $83CE,$F5E1,$0000,$00FF,$0000,$0000         ; 34B9A

script_34BA6:                    ; 34BA6  script de 12 bytes por passo, 5 passos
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
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 34BE4

script_34BEE:                    ; 34BEE  script de 12 bytes por passo, 6 passos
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
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 34C38

script_34C42:                    ; 34C42  script de 12 bytes por passo, 3 passos
    dc.w    3
    ; dur  10  flags 1  dx   -6  dy    0  quadro  625   caixa [-6, 18, -60, 0]
    ; dur   8  flags 1  dx    5  dy    0  quadro  637   caixa [-5, -5, 40, 40]
    ; dur   8  flags 1  dx    5  dy    0  quadro  637   caixa [-5, -5, 40, 40]
    dc.b    $0A,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71
    dc.b    $08,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D
    dc.b    $08,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D
    dc.w    $83CF,$0EE4,$83D0,$F200,$83D1,$FC00,$0000,$00FF; 34C68
    dc.w    $0000,$0000                                 ; 34C78

script_34C7C:                    ; 34C7C  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur   8  flags 1  dx    5  dy    0  quadro  637   caixa [-5, -5, 40, 40]
    dc.b    $08,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D
    dc.w    $FFFF,$4E71,$4E71                           ; 34C8A
