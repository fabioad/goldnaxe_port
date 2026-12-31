; ====================================================================================================
; Golden Axe (Sega System 16B) - Esqueletos, inclusive o que sai do chao e o reforco continuo
; ROM do 68000: $23B02 a $2821B
; A6 = objeto em execucao; campos e variaveis identificados aparecem nos comentarios.
; ====================================================================================================

; --------------------------------------------------------------------------------
sub_23B02:
    lea.l   $e100.w, a5                             ; 23B02  4bf8e100  objetos_pequenos
    moveq   #$f, d7                                 ; 23B06  7e0f
loc_23B08:
    tst.w   $0(a5)                                  ; 23B08  4a6d0000
    beq.b   loc_23B18                               ; 23B0C  670a
    lea.l   $40(a5), a5                             ; 23B0E  4bed0040
    dbra    d7, loc_23B08                           ; 23B12  51cffff4
    rts                                             ; 23B16  4e75
loc_23B18:
    move.l  a6, -(a7)                               ; 23B18  2f0e
    exg.l   a5, a6                                  ; 23B1A  cb4e
    move.w  #$8000, $0(a6)                          ; 23B1C  3d7c80000000  flags
    lea.l   $23b78(pc), a0                          ; 23B22  41fa0054  buraco_do_esqueleto
    move.l  a0, $2(a6)                              ; 23B26  2d480002  manipulador
    move.b  #$2, $9(a6)                             ; 23B2A  1d7c00020009  ordem_de_desenho
    move.b  #$0, $d(a6)                             ; 23B30  1d7c0000000d
    move.b  #$74, $b(a6)                            ; 23B36  1d7c0074000b  paleta
    lea.l   $249ce(pc), a0                          ; 23B3C  41fa0e90  script_249CE
    move.l  a0, $28(a6)                             ; 23B40  2d480028  script
    moveq   #$0, d0                                 ; 23B44  7000
    move.b  d0, $23(a6)                             ; 23B46  1d400023  passo_do_script
    move.b  #$1, $24(a6)                            ; 23B4A  1d7c00010024  duracao_do_passo
    move.b  d0, $e(a6)                              ; 23B50  1d40000e
    move.w  $2c(a5), $2c(a6)                        ; 23B54  3d6d002c002c  x_base
    move.w  $30(a5), $30(a6)                        ; 23B5A  3d6d00300030  z_base
    move.w  $34(a5), $34(a6)                        ; 23B60  3d6d00340034  y_base
    jsr     aloca_paleta                            ; 23B66  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    moveq   #$a7, d0                                ; 23B6C  70a7
    jsr     toca_som                                ; 23B6E  4eb900003616  Poe o comando D0 na fila $EC40.
    movea.l (a7)+, a6                               ; 23B74  2c5f
    rts                                             ; 23B76  4e75

; --------------------------------------------------------------------------------
; Manipulador de objeto.
buraco_do_esqueleto:
    jsr     restaura_posicao                        ; 23B78  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    tst.b   $23(a6)                                 ; 23B7E  4a2e0023  passo_do_script
    bne.b   loc_23B90                               ; 23B82  660c
    cmpi.b  #$1, $24(a6)                            ; 23B84  0c2e00010024  duracao_do_passo
    beq.b   loc_23B90                               ; 23B8A  6704
    addq.b  #$1, $24(a6)                            ; 23B8C  522e0024  duracao_do_passo
loc_23B90:
    btst.b  #$3, $0(a6)                             ; 23B90  082e00030000  flags
    bne.b   loc_23BB2                               ; 23B96  661a
    move.w  $ed32.w, d0                             ; 23B98  3038ed32  camera_x
    cmp.w   $10(a6), d0                             ; 23B9C  b06e0010  x
    bcs.b   loc_23BB2                               ; 23BA0  6510
    clr.w   $0(a6)                                  ; 23BA2  426e0000  flags
    jsr     libera_paleta                           ; 23BA6  4eb90000400e  Libera a linha de paleta do objeto.
    jmp     oculta_sprite                           ; 23BAC  4ef900004400
loc_23BB2:
    jsr     script_simples_salvando                 ; 23BB2  4eb90000be22  Salva a posicao base e cai em $BE34.
    jmp     desenha_no_fundo                        ; 23BB8  4ef900004458

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_23BBE:
    move.b  #$10, $70(a6)                           ; 23BBE  1d7c00100070  energia
    move.b  #$71, $b(a6)                            ; 23BC4  1d7c0071000b  paleta
    bsr.b   sub_23C06                               ; 23BCA  613a
    jsr     sub_0C174                               ; 23BCC  4eb90000c174
    moveq   #$75, d0                                ; 23BD2  7075
    jmp     cria_arma                               ; 23BD4  4ef90000aeb0

; --------------------------------------------------------------------------------
cria_objeto_23BDA:
    move.b  #$10, $70(a6)                           ; 23BDA  1d7c00100070  energia
    move.b  #$71, $b(a6)                            ; 23BE0  1d7c0071000b  paleta
    bsr.b   sub_23C06                               ; 23BE6  611e
    lea.l   $23c46(pc), a0                          ; 23BE8  41fa005c  esqueleto_saindo_do_chao
    move.l  a0, $2(a6)                              ; 23BEC  2d480002  manipulador
    lea.l   $24a00(pc), a0                          ; 23BF0  41fa0e0e  script_24A00
    move.l  a0, $28(a6)                             ; 23BF4  2d480028  script
    jsr     sub_0C174                               ; 23BF8  4eb90000c174
    moveq   #$75, d0                                ; 23BFE  7075
    jmp     cria_arma                               ; 23C00  4ef90000aeb0

; --------------------------------------------------------------------------------
sub_23C06:
    tst.w   $74(a6)                                 ; 23C06  4a6e0074  parametro_de_aparicao
    bne.b   loc_23C12                               ; 23C0A  6606
    move.w  #$1, $74(a6)                            ; 23C0C  3d7c00010074  parametro_de_aparicao
loc_23C12:
    lea.l   $23cbc(pc), a0                          ; 23C12  41fa00a8  esqueleto_1
    move.l  a0, $2(a6)                              ; 23C16  2d480002  manipulador
    lea.l   $24a54(pc), a0                          ; 23C1A  41fa0e38  script_24A54
    move.l  a0, $28(a6)                             ; 23C1E  2d480028  script
    move.w  #$f808, $52(a6)                         ; 23C22  3d7cf8080052
    move.b  #$1, $24(a6)                            ; 23C28  1d7c00010024  duracao_do_passo
    move.b  #$ff, $71(a6)                           ; 23C2E  1d7c00ff0071
    move.b  #$3f, $73(a6)                           ; 23C34  1d7c003f0073  golpes_que_da
    move.b  #$7f, $72(a6)                           ; 23C3A  1d7c007f0072  golpes_que_recebe
    jmp     aloca_paleta                            ; 23C40  4ef900003f6e

; --------------------------------------------------------------------------------
; Manipulador de objeto.
esqueleto_saindo_do_chao:
    jsr     restaura_posicao                        ; 23C46  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    move.b  #$ff, $79(a6)                           ; 23C4C  1d7c00ff0079  golpe_recebido
    tst.w   $74(a6)                                 ; 23C52  4a6e0074  parametro_de_aparicao
    beq.b   loc_23C80                               ; 23C56  6728
    cmpi.w  #$1000, $74(a6)                         ; 23C58  0c6e10000074  parametro_de_aparicao
    bcs.b   loc_23C70                               ; 23C5E  6510
    move.w  $74(a6), d0                             ; 23C60  302e0074  parametro_de_aparicao
    andi.w  #$f, d0                                 ; 23C64  0240000f
    cmp.w   $ed5a.w, d0                             ; 23C68  b078ed5a  inimigos_vivos
    bcc.b   loc_23C78                               ; 23C6C  640a
    rts                                             ; 23C6E  4e75
loc_23C70:
    subq.w  #$1, $74(a6)                            ; 23C70  536e0074  parametro_de_aparicao
    beq.b   loc_23C78                               ; 23C74  6702
    rts                                             ; 23C76  4e75
loc_23C78:
    clr.w   $74(a6)                                 ; 23C78  426e0074  parametro_de_aparicao
    bsr.w   sub_23B02                               ; 23C7C  6100fe84
loc_23C80:
    tst.b   $23(a6)                                 ; 23C80  4a2e0023  passo_do_script
    bne.w   loc_2484C                               ; 23C84  66000bc6
    cmpi.b  #$2, $24(a6)                            ; 23C88  0c2e00020024  duracao_do_passo
    bne.w   loc_2484C                               ; 23C8E  66000bbc
    clr.b   $79(a6)                                 ; 23C92  422e0079  golpe_recebido
    lea.l   $23cbc(pc), a0                          ; 23C96  41fa0024  esqueleto_1
    move.l  a0, $2(a6)                              ; 23C9A  2d480002  manipulador
    move.b  #$0, $22(a6)                            ; 23C9E  1d7c00000022  estado
    lea.l   $24a54(pc), a0                          ; 23CA4  41fa0dae  script_24A54
    move.l  a0, $28(a6)                             ; 23CA8  2d480028  script
    clr.b   $23(a6)                                 ; 23CAC  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 23CB0  1d7c00010024  duracao_do_passo
    move.b  #$80, $c(a6)                            ; 23CB6  1d7c0080000c  direcao(b7)/costas(b4)

; --------------------------------------------------------------------------------
; Manipulador de objeto.
esqueleto_1:
    tst.b   $ec9f.w                                 ; 23CBC  4a38ec9f  magia_em_curso
    beq.b   loc_23CDE                               ; 23CC0  671c
    cmpi.b  #$e, $22(a6)                            ; 23CC2  0c2e000e0022  estado
    beq.b   loc_23CD8                               ; 23CC8  670e
    cmpi.b  #$f, $22(a6)                            ; 23CCA  0c2e000f0022  estado
    beq.b   loc_23CD8                               ; 23CD0  6706
    jmp     sub_0A8A0                               ; 23CD2  4ef90000a8a0
loc_23CD8:
    jmp     desenha_base_centro                     ; 23CD8  4ef9000041fa
loc_23CDE:
    tst.b   $64(a6)                                 ; 23CDE  4a2e0064  espera
    beq.b   loc_23D00                               ; 23CE2  671c
    subq.b  #$1, $64(a6)                            ; 23CE4  532e0064  espera
    move.b  $58(a6), d0                             ; 23CE8  102e0058  colisao
    andi.b  #$c0, d0                                ; 23CEC  020000c0
    bne.b   loc_23D00                               ; 23CF0  660e
    cmpi.b  #$8, $64(a6)                            ; 23CF2  0c2e00080064  espera
    bcs.b   loc_23D00                               ; 23CF8  6506
    move.b  #$7, $64(a6)                            ; 23CFA  1d7c00070064  espera
loc_23D00:
    jsr     restaura_posicao                        ; 23D00  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    jsr     ia_sorteia_temperamento                 ; 23D06  4eb900018c76  A cada 128 quadros troca +$3D.
    bclr.b  #$7, $d(a6)                             ; 23D0C  08ae0007000d
    tst.b   $79(a6)                                 ; 23D12  4a2e0079  golpe_recebido
    beq.b   loc_23D2E                               ; 23D16  6716
    lea.l   $2496a(pc), a0                          ; 23D18  41fa0c50  tabela_de_reacoes_esqueleto_1
    moveq   #$0, d0                                 ; 23D1C  7000
    move.b  $79(a6), d0                             ; 23D1E  102e0079  golpe_recebido
    subq.w  #$1, d0                                 ; 23D22  5340
    add.w   d0, d0                                  ; 23D24  d040
    add.w   d0, d0                                  ; 23D26  d040
    movea.l (a0, d0.w), a0                          ; 23D28  20700000
    jsr     (a0)                                    ; 23D2C  4e90
loc_23D2E:
    btst.b  #$3, $0(a6)                             ; 23D2E  082e00030000  flags
    bne.b   loc_23D62                               ; 23D34  662c
    cmpi.b  #$e, $22(a6)                            ; 23D36  0c2e000e0022  estado
    beq.b   loc_23D62                               ; 23D3C  6724
    cmpi.b  #$f, $22(a6)                            ; 23D3E  0c2e000f0022  estado
    beq.b   loc_23D62                               ; 23D44  671c
    cmpi.w  #$1500, $54(a6)                         ; 23D46  0c6e15000054  altura_do_chao
    bcs.b   loc_23D62                               ; 23D4C  6514
    cmpi.w  #$1400, $18(a6)                         ; 23D4E  0c6e14000018  y
    bcs.b   loc_23D62                               ; 23D54  650c
    moveq   #$4, d1                                 ; 23D56  7204
    jsr     ia_perde_registro                       ; 23D58  4eb9000195b2  Libera o registro e conta a derrota.
    bsr.w   sub_24768                               ; 23D5E  61000a08
loc_23D62:
    moveq   #$0, d6                                 ; 23D62  7c00
    moveq   #$0, d7                                 ; 23D64  7e00
    movea.w $38(a6), a4                             ; 23D66  386e0038  registro_de_ia
    lea.l   $248fe(pc), a0                          ; 23D6A  41fa0b92  tabela_de_estados_esqueleto_1
    moveq   #$0, d0                                 ; 23D6E  7000
    move.b  $22(a6), d0                             ; 23D70  102e0022  estado
    add.w   d0, d0                                  ; 23D74  d040
    add.w   d0, d0                                  ; 23D76  d040
    movea.l (a0, d0.w), a0                          ; 23D78  20700000
    jmp     (a0)                                    ; 23D7C  4ed0
loc_23D7E:
    move.b  #$0, $22(a6)                            ; 23D7E  1d7c00000022  estado
    lea.l   $24a54(pc), a0                          ; 23D84  41fa0cce  script_24A54
    move.l  a0, $28(a6)                             ; 23D88  2d480028  script
    andi.b  #$1, $23(a6)                            ; 23D8C  022e00010023  passo_do_script
    move.b  #$1, $24(a6)                            ; 23D92  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 23D98  7000
    move.w  d0, $40(a6)                             ; 23D9A  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 23D9E  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 23DA2  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 23DA6  3d40004a  alvo_vel_z

; --------------------------------------------------------------------------------
esqueleto_1_estado_00_parado:
    tst.w   $74(a6)                                 ; 23DAA  4a6e0074  parametro_de_aparicao
    beq.b   loc_23DD6                               ; 23DAE  6726
    cmpi.w  #$1000, $74(a6)                         ; 23DB0  0c6e10000074  parametro_de_aparicao
    bcs.b   loc_23DCA                               ; 23DB6  6512
    move.w  $74(a6), d0                             ; 23DB8  302e0074  parametro_de_aparicao
    andi.w  #$f, d0                                 ; 23DBC  0240000f
    cmp.w   $ed5a.w, d0                             ; 23DC0  b078ed5a  inimigos_vivos
    bcc.b   loc_23DD2                               ; 23DC4  640c
    bra.w   loc_2484C                               ; 23DC6  60000a84
loc_23DCA:
    subq.w  #$1, $74(a6)                            ; 23DCA  536e0074  parametro_de_aparicao
    bra.w   loc_2484C                               ; 23DCE  60000a7c
loc_23DD2:
    clr.w   $74(a6)                                 ; 23DD2  426e0074  parametro_de_aparicao
loc_23DD6:
    bsr.w   esqueleto_1_estado_26_sem_uso           ; 23DD6  610005c0
    tst.w   d3                                      ; 23DDA  4a43
    bpl.w   loc_243CA                               ; 23DDC  6a0005ec
    tst.b   $1(a4)                                  ; 23DE0  4a2c0001
    beq.w   loc_2484C                               ; 23DE4  67000a66
loc_23DE8:
    move.b  #$1, $22(a6)                            ; 23DE8  1d7c00010022  estado
    clr.b   $23(a6)                                 ; 23DEE  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 23DF2  1d7c00010024  duracao_do_passo
    move.w  #$1000, d0                              ; 23DF8  303c1000
    move.w  d0, $42(a6)                             ; 23DFC  3d400042  acel_x
    move.w  d0, $48(a6)                             ; 23E00  3d400048  acel_z

; --------------------------------------------------------------------------------
esqueleto_1_estado_01_perseguindo:
    bsr.w   esqueleto_1_estado_26_sem_uso           ; 23E04  61000592
    tst.w   d3                                      ; 23E08  4a43
    bpl.w   loc_243CA                               ; 23E0A  6a0005be
    tst.b   $1(a4)                                  ; 23E0E  4a2c0001
    beq.w   loc_23D7E                               ; 23E12  6700ff6a
    cmpi.b  #$1, $24(a6)                            ; 23E16  0c2e00010024  duracao_do_passo
    beq.b   loc_23E36                               ; 23E1C  6718
    cmpi.b  #$5, $24(a6)                            ; 23E1E  0c2e00050024  duracao_do_passo
    bcs.w   loc_2484C                               ; 23E24  65000a26
    moveq   #$0, d0                                 ; 23E28  7000
    move.w  d0, $44(a6)                             ; 23E2A  3d400044  alvo_vel_x
    move.w  d0, $4a(a6)                             ; 23E2E  3d40004a  alvo_vel_z
    bra.w   loc_2484C                               ; 23E32  60000a18
loc_23E36:
    move.b  $8(a6), d0                              ; 23E36  102e0008  numero_do_slot
    lea.l   $c000.w, a5                             ; 23E3A  4bf8c000  objetos
    move.w  #$ffd8, d7                              ; 23E3E  3e3cffd8
    cmp.b   $ed5c.w, d0                             ; 23E42  b038ed5c  vaga_p1_esquerda
    beq.w   loc_23EFA                               ; 23E46  670000b2
    move.w  #$28, d7                                ; 23E4A  3e3c0028
    cmp.b   $ed5d.w, d0                             ; 23E4E  b038ed5d  vaga_p1_direita
    beq.w   loc_23EFA                               ; 23E52  670000a6
    lea.l   $c200.w, a5                             ; 23E56  4bf8c200  objeto_jogador2
    move.w  #$ffd8, d7                              ; 23E5A  3e3cffd8
    cmp.b   $ed5e.w, d0                             ; 23E5E  b038ed5e  vaga_p2_esquerda
    beq.w   loc_23EFA                               ; 23E62  67000096
    move.w  #$28, d7                                ; 23E66  3e3c0028
    cmp.b   $ed5f.w, d0                             ; 23E6A  b038ed5f  vaga_p2_direita
    beq.w   loc_23EFA                               ; 23E6E  6700008a
    moveq   #$0, d7                                 ; 23E72  7e00
    move.w  #$2, d0                                 ; 23E74  303c0002
    move.w  #$6, d3                                 ; 23E78  363c0006
    lea.l   $ed5c.w, a0                             ; 23E7C  41f8ed5c  vaga_p1_esquerda
    lea.l   $c200.w, a3                             ; 23E80  47f8c200  objeto_jogador2
    lea.l   $c000.w, a5                             ; 23E84  4bf8c000  objetos
    cmpi.b  #$2, $1(a4)                             ; 23E88  0c2c00020001
    beq.b   loc_23EA4                               ; 23E8E  6714
    move.w  #$6, d0                                 ; 23E90  303c0006
    move.w  #$2, d3                                 ; 23E94  363c0002
    lea.l   $ed5e.w, a0                             ; 23E98  41f8ed5e  vaga_p2_esquerda
    lea.l   $c000.w, a3                             ; 23E9C  47f8c000  objetos
    lea.l   $c200.w, a5                             ; 23EA0  4bf8c200  objeto_jogador2
loc_23EA4:
    tst.w   (a4, d0.w)                              ; 23EA4  4a740000
    bmi.b   loc_23EB2                               ; 23EA8  6b08
    tst.b   (a0)+                                   ; 23EAA  4a18
    beq.b   loc_23EFA                               ; 23EAC  674c
    tst.b   (a0)+                                   ; 23EAE  4a18
    beq.b   loc_23EFA                               ; 23EB0  6748
loc_23EB2:
    movea.l a3, a5                                  ; 23EB2  2a4b
    move.w  $2c(a5), d1                             ; 23EB4  322d002c
    sub.w   $2c(a6), d1                             ; 23EB8  926e002c  x_base
    move.w  $30(a5), d2                             ; 23EBC  342d0030
    sub.w   $30(a6), d2                             ; 23EC0  946e0030  z_base
    move.l  (a4, d3.w), d0                          ; 23EC4  20343000
    lea.l   $248ee(pc), a1                          ; 23EC8  43fa0a24
    moveq   #$0, d3                                 ; 23ECC  7600
    move.b  $3d(a6), d3                             ; 23ECE  162e003d  temperamento
    add.w   d3, d3                                  ; 23ED2  d643
    add.b   $8(a6), d3                              ; 23ED4  d62e0008  numero_do_slot
    andi.w  #$e, d3                                 ; 23ED8  0243000e
    move.w  (a1, d3.w), d3                          ; 23EDC  36313000
    sub.l   d0, d3                                  ; 23EE0  9680
    bcs.b   loc_23F54                               ; 23EE2  6570
    neg.w   d1                                      ; 23EE4  4441
    neg.w   d2                                      ; 23EE6  4442
    cmpi.w  #$200, d3                               ; 23EE8  0c430200
    bcc.b   loc_23F54                               ; 23EEC  6466
    clr.w   $44(a6)                                 ; 23EEE  426e0044  alvo_vel_x
    clr.w   $4a(a6)                                 ; 23EF2  426e004a  alvo_vel_z
    bra.w   loc_24010                               ; 23EF6  60000118
loc_23EFA:
    move.w  $2c(a5), d1                             ; 23EFA  322d002c
    add.w   d7, d1                                  ; 23EFE  d247
    sub.w   $2c(a6), d1                             ; 23F00  926e002c  x_base
    move.w  $30(a5), d2                             ; 23F04  342d0030
    tst.w   d7                                      ; 23F08  4a47
    bne.b   loc_23F0E                               ; 23F0A  6602
    addq.w  #$1, d2                                 ; 23F0C  5242
loc_23F0E:
    sub.w   $30(a6), d2                             ; 23F0E  946e0030  z_base
    move.w  d2, d3                                  ; 23F12  3602
    bpl.b   loc_23F18                               ; 23F14  6a02
    neg.w   d3                                      ; 23F16  4443
loc_23F18:
    cmpi.w  #$3, d3                                 ; 23F18  0c430003
    bcc.b   loc_23F54                               ; 23F1C  6436
    tst.w   d7                                      ; 23F1E  4a47
    beq.b   loc_23F54                               ; 23F20  6732
    bpl.b   loc_23F2A                               ; 23F22  6a06
    move.w  d1, d3                                  ; 23F24  3601
    bmi.b   loc_23F54                               ; 23F26  6b2c
    bra.b   loc_23F30                               ; 23F28  6006
loc_23F2A:
    move.w  d1, d3                                  ; 23F2A  3601
    bpl.b   loc_23F54                               ; 23F2C  6a26
    neg.w   d3                                      ; 23F2E  4443
loc_23F30:
    cmpi.w  #$50, d3                                ; 23F30  0c430050
    bcs.b   loc_23F54                               ; 23F34  651e
    tst.b   $64(a6)                                 ; 23F36  4a2e0064  espera
    bne.b   loc_23F54                               ; 23F3A  6618
    move.w  $ed32.w, d4                             ; 23F3C  3838ed32  camera_x
    addi.w  #$a0, d4                                ; 23F40  064400a0
    sub.w   $2c(a6), d4                             ; 23F44  986e002c  x_base
    bpl.b   loc_23F4C                               ; 23F48  6a02
    neg.w   d4                                      ; 23F4A  4444
loc_23F4C:
    cmpi.w  #$80, d4                                ; 23F4C  0c440080
    bcs.w   loc_240EC                               ; 23F50  6500019a
loc_23F54:
    moveq   #$0, d6                                 ; 23F54  7c00
    tst.w   d7                                      ; 23F56  4a47
    bmi.b   loc_23F60                               ; 23F58  6b06
    bne.b   loc_23F6C                               ; 23F5A  6610
    tst.w   d1                                      ; 23F5C  4a41
    bpl.b   loc_23F6C                               ; 23F5E  6a0c
loc_23F60:
    bsr.b   sub_23F7E                               ; 23F60  611c
    tst.w   d0                                      ; 23F62  4a40
    bmi.w   loc_240D6                               ; 23F64  6b000170
    bra.w   loc_24010                               ; 23F68  600000a6
loc_23F6C:
    neg.w   d1                                      ; 23F6C  4441
    bsr.b   sub_23F7E                               ; 23F6E  610e
    tst.w   d0                                      ; 23F70  4a40
    bmi.w   loc_240D6                               ; 23F72  6b000162
    neg.w   $44(a6)                                 ; 23F76  446e0044  alvo_vel_x
    bra.w   loc_24010                               ; 23F7A  60000094

; --------------------------------------------------------------------------------
sub_23F7E:
    tst.w   d1                                      ; 23F7E  4a41
    bpl.b   sub_23FC8                               ; 23F80  6a46
    tst.b   $64(a6)                                 ; 23F82  4a2e0064  espera
    beq.b   loc_23F92                               ; 23F86  670a
    bsr.w   sub_23FC8                               ; 23F88  6100003e
    neg.w   $44(a6)                                 ; 23F8C  446e0044  alvo_vel_x
    rts                                             ; 23F90  4e75
loc_23F92:
    neg.w   d1                                      ; 23F92  4441
    cmpi.w  #$10, d1                                ; 23F94  0c410010
    bcc.b   loc_23FA8                               ; 23F98  640e
    tst.w   d7                                      ; 23F9A  4a47
    beq.b   loc_23FA8                               ; 23F9C  670a
    tst.w   d2                                      ; 23F9E  4a42
    beq.b   sub_23FC8                               ; 23FA0  6726
    bset.b  #$1, d6                                 ; 23FA2  08c60001
    bra.b   loc_23FCC                               ; 23FA6  6024
loc_23FA8:
    bset.b  #$1, d6                                 ; 23FA8  08c60001
    move.w  d2, d3                                  ; 23FAC  3602
    bpl.b   loc_23FB2                               ; 23FAE  6a02
    neg.w   d3                                      ; 23FB0  4443
loc_23FB2:
    tst.b   d7                                      ; 23FB2  4a07
    beq.b   loc_23FCC                               ; 23FB4  6716
    cmpi.w  #$10, d3                                ; 23FB6  0c430010
    bcs.b   loc_23FC4                               ; 23FBA  6508
    cmpi.w  #$80, d1                                ; 23FBC  0c410080
    bcc.b   loc_2400C                               ; 23FC0  644a
    bra.b   loc_23FDC                               ; 23FC2  6018
loc_23FC4:
    neg.w   d2                                      ; 23FC4  4442
    bra.b   loc_23FD0                               ; 23FC6  6008

; --------------------------------------------------------------------------------
sub_23FC8:
    bset.b  #$0, d6                                 ; 23FC8  08c60000
loc_23FCC:
    tst.w   d2                                      ; 23FCC  4a42
    beq.b   loc_23FDC                               ; 23FCE  670c
loc_23FD0:
    bpl.b   loc_23FD8                               ; 23FD0  6a06
    bset.b  #$2, d6                                 ; 23FD2  08c60002
    bra.b   loc_23FDC                               ; 23FD6  6004
loc_23FD8:
    bset.b  #$3, d6                                 ; 23FD8  08c60003
loc_23FDC:
    lea.l   $198a4.l, a0                            ; 23FDC  41f9000198a4
    andi.w  #$f, d6                                 ; 23FE2  0246000f
    add.w   d6, d6                                  ; 23FE6  dc46
    add.w   d6, d6                                  ; 23FE8  dc46
    adda.w  d6, a0                                  ; 23FEA  d0c6
    move.w  (a0)+, d0                               ; 23FEC  3018
    move.w  (a0)+, d6                               ; 23FEE  3c18
    btst.b  #$3, $0(a6)                             ; 23FF0  082e00030000  flags
    bne.b   loc_23FFC                               ; 23FF6  6604
    add.w   d0, d0                                  ; 23FF8  d040
    add.w   d6, d6                                  ; 23FFA  dc46
loc_23FFC:
    lsl.w   #$2, d0                                 ; 23FFC  e548
    lsl.w   #$2, d6                                 ; 23FFE  e54e
    move.w  d0, $44(a6)                             ; 24000  3d400044  alvo_vel_x
    move.w  d6, $4a(a6)                             ; 24004  3d46004a  alvo_vel_z
    moveq   #$0, d0                                 ; 24008  7000
    rts                                             ; 2400A  4e75
loc_2400C:
    moveq   #$ff, d0                                ; 2400C  70ff
    rts                                             ; 2400E  4e75
loc_24010:
    move.b  $58(a6), d0                             ; 24010  102e0058  colisao
    andi.w  #$c0, d0                                ; 24014  024000c0
    beq.b   loc_24034                               ; 24018  671a
    move.w  $40(a6), d1                             ; 2401A  322e0040  vel_x
    btst.b  #$6, d0                                 ; 2401E  08000006
    bne.b   loc_24026                               ; 24022  6602
    neg.w   d1                                      ; 24024  4441
loc_24026:
    tst.w   d1                                      ; 24026  4a41
    bmi.b   loc_24034                               ; 24028  6b0a
    cmpi.w  #$41, $66(a6)                           ; 2402A  0c6e00410066  altura_do_degrau
    bcs.w   loc_24232                               ; 24030  65000200
loc_24034:
    moveq   #$0, d1                                 ; 24034  7200
    move.w  $2c(a5), d0                             ; 24036  302d002c
    sub.w   $2c(a6), d0                             ; 2403A  906e002c  x_base
    beq.b   loc_24062                               ; 2403E  6722
    tst.w   d0                                      ; 24040  4a40
    bpl.b   loc_24054                               ; 24042  6a10
    bset.b  #$7, $c(a6)                             ; 24044  08ee0007000c  direcao(b7)/costas(b4)
    tst.w   $44(a6)                                 ; 2404A  4a6e0044  alvo_vel_x
    bmi.b   loc_24062                               ; 2404E  6b12
    moveq   #$1, d1                                 ; 24050  7201
    bra.b   loc_24062                               ; 24052  600e
loc_24054:
    bclr.b  #$7, $c(a6)                             ; 24054  08ae0007000c  direcao(b7)/costas(b4)
    tst.w   $44(a6)                                 ; 2405A  4a6e0044  alvo_vel_x
    bpl.b   loc_24062                               ; 2405E  6a02
    moveq   #$1, d1                                 ; 24060  7201
loc_24062:
    bset.b  #$4, $c(a6)                             ; 24062  08ee0004000c  direcao(b7)/costas(b4)
    move.w  $30(a5), d0                             ; 24068  302d0030
    addq.w  #$4, d0                                 ; 2406C  5840
    sub.w   $30(a6), d0                             ; 2406E  906e0030  z_base
    bpl.b   loc_2407A                               ; 24072  6a06
    bclr.b  #$4, $c(a6)                             ; 24074  08ae0004000c  direcao(b7)/costas(b4)
loc_2407A:
    btst.b  #$4, $c(a6)                             ; 2407A  082e0004000c  direcao(b7)/costas(b4)
    beq.b   loc_24096                               ; 24080  6714
    lea.l   $24a6c(pc), a0                          ; 24082  41fa09e8  script_24A6C
    tst.w   $4a(a6)                                 ; 24086  4a6e004a  alvo_vel_z
    bmi.b   loc_24090                               ; 2408A  6b04
    tst.w   d1                                      ; 2408C  4a41
    beq.b   loc_240A8                               ; 2408E  6718
loc_24090:
    lea.l   $24ac0(pc), a0                          ; 24090  41fa0a2e  script_24AC0
    bra.b   loc_240A8                               ; 24094  6012
loc_24096:
    lea.l   $24b14(pc), a0                          ; 24096  41fa0a7c  script_24B14
    tst.w   $4a(a6)                                 ; 2409A  4a6e004a  alvo_vel_z
    bpl.b   loc_240A4                               ; 2409E  6a04
    tst.w   d1                                      ; 240A0  4a41
    beq.b   loc_240A8                               ; 240A2  6704
loc_240A4:
    lea.l   $24b68(pc), a0                          ; 240A4  41fa0ac2  script_24B68
loc_240A8:
    cmp.b   $25(a6), d1                             ; 240A8  b22e0025
    beq.b   loc_240B6                               ; 240AC  6708
    neg.b   $23(a6)                                 ; 240AE  442e0023  passo_do_script
    addq.b  #$5, $23(a6)                            ; 240B2  5a2e0023  passo_do_script
loc_240B6:
    move.b  d1, $25(a6)                             ; 240B6  1d410025
    move.l  a0, $28(a6)                             ; 240BA  2d480028  script
    tst.w   $44(a6)                                 ; 240BE  4a6e0044  alvo_vel_x
    bne.w   loc_2484C                               ; 240C2  66000788
    tst.w   $4a(a6)                                 ; 240C6  4a6e004a  alvo_vel_z
    bne.w   loc_2484C                               ; 240CA  66000780
    addq.b  #$1, $24(a6)                            ; 240CE  522e0024  duracao_do_passo
    bra.w   loc_2484C                               ; 240D2  60000778
loc_240D6:
    clr.b   $3c(a6)                                 ; 240D6  422e003c
    move.w  #$40, d0                                ; 240DA  303c0040
    neg.w   d7                                      ; 240DE  4447
    move.w  #$c00, $44(a6)                          ; 240E0  3d7c0c000044  alvo_vel_x
    lea.l   $24bbc(pc), a0                          ; 240E6  41fa0ad4  script_24BBC
    bra.b   loc_24100                               ; 240EA  6014
loc_240EC:
    move.b  #$1, $3c(a6)                            ; 240EC  1d7c0001003c
    move.w  #$ffa0, d0                              ; 240F2  303cffa0
    move.w  #$c00, $44(a6)                          ; 240F6  3d7c0c000044  alvo_vel_x
    lea.l   $24c10(pc), a0                          ; 240FC  41fa0b12  script_24C10
loc_24100:
    move.l  a0, $28(a6)                             ; 24100  2d480028  script
    bclr.b  #$7, $c(a6)                             ; 24104  08ae0007000c  direcao(b7)/costas(b4)
    move.w  #$1000, $42(a6)                         ; 2410A  3d7c10000042  acel_x
    tst.w   d7                                      ; 24110  4a47
    bmi.b   loc_24120                               ; 24112  6b0c
    bset.b  #$7, $c(a6)                             ; 24114  08ee0007000c  direcao(b7)/costas(b4)
    neg.w   $44(a6)                                 ; 2411A  446e0044  alvo_vel_x
    neg.w   d0                                      ; 2411E  4440
loc_24120:
    add.w   $2c(a5), d0                             ; 24120  d06d002c
    move.w  d0, $3a(a6)                             ; 24124  3d40003a
    move.w  $44(a6), $26(a6)                        ; 24128  3d6e00440026  alvo_vel_x; temporizador
    move.b  #$2, $22(a6)                            ; 2412E  1d7c00020022  estado
    moveq   #$0, d0                                 ; 24134  7000
    move.w  d0, $46(a6)                             ; 24136  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 2413A  3d40004a  alvo_vel_z
    move.b  d0, $23(a6)                             ; 2413E  1d400023  passo_do_script
    move.b  #$1, $24(a6)                            ; 24142  1d7c00010024  duracao_do_passo

; --------------------------------------------------------------------------------
esqueleto_1_estado_02_investida:
    move.w  $3a(a6), d0                             ; 24148  302e003a
    sub.w   $2c(a6), d0                             ; 2414C  906e002c  x_base
    tst.w   $26(a6)                                 ; 24150  4a6e0026  temporizador
    bmi.b   loc_2415C                               ; 24154  6b06
    tst.w   d0                                      ; 24156  4a40
    bpl.b   loc_24160                               ; 24158  6a06
    bra.b   loc_24192                               ; 2415A  6036
loc_2415C:
    tst.w   d0                                      ; 2415C  4a40
    bpl.b   loc_24192                               ; 2415E  6a32
loc_24160:
    clr.w   $44(a6)                                 ; 24160  426e0044  alvo_vel_x
    cmpi.b  #$1, $24(a6)                            ; 24164  0c2e00010024  duracao_do_passo
    bne.b   loc_24172                               ; 2416A  6606
    move.w  $26(a6), $44(a6)                        ; 2416C  3d6e00260044  temporizador; alvo_vel_x
loc_24172:
    move.b  $58(a6), d0                             ; 24172  102e0058  colisao
    andi.w  #$c0, d0                                ; 24176  024000c0
    beq.w   loc_2484C                               ; 2417A  670006d0
    cmpi.w  #$41, $66(a6)                           ; 2417E  0c6e00410066  altura_do_degrau
    bcs.w   loc_24232                               ; 24184  650000ac
    move.b  #$1e, $64(a6)                           ; 24188  1d7c001e0064  espera
    bra.w   loc_23DE8                               ; 2418E  6000fc58
loc_24192:
    tst.b   $3c(a6)                                 ; 24192  4a2e003c
    bne.b   loc_2419C                               ; 24196  6604
    bra.w   loc_23DE8                               ; 24198  6000fc4e
loc_2419C:
    btst.b  #$2, $ec2b.w                            ; 2419C  08380002ec2b  contador_de_quadros_baixo
    bne.w   loc_24226                               ; 241A2  66000082
    move.b  #$3, $22(a6)                            ; 241A6  1d7c00030022  estado
    move.w  #$fd00, $4c(a6)                         ; 241AC  3d7cfd00004c  vel_y
    clr.b   $23(a6)                                 ; 241B2  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 241B6  1d7c00010024  duracao_do_passo
    lea.l   $25076(pc), a0                          ; 241BC  41fa0eb8  script_25076
    move.l  a0, $28(a6)                             ; 241C0  2d480028  script
    bclr.b  #$4, $58(a6)                            ; 241C4  08ae00040058  colisao
    clr.b   $25(a6)                                 ; 241CA  422e0025
    move.w  #$400, $44(a6)                          ; 241CE  3d7c04000044  alvo_vel_x
    btst.b  #$7, $c(a6)                             ; 241D4  082e0007000c  direcao(b7)/costas(b4)
    beq.b   esqueleto_1_estado_03_salto_da_investida; 241DA  6704
    neg.w   $44(a6)                                 ; 241DC  446e0044  alvo_vel_x

; --------------------------------------------------------------------------------
esqueleto_1_estado_03_salto_da_investida:
    btst.b  #$4, $58(a6)                            ; 241E0  082e00040058  colisao
    bne.b   loc_24210                               ; 241E6  6628
    tst.b   $25(a6)                                 ; 241E8  4a2e0025
    bne.b   loc_24208                               ; 241EC  661a
    move.b  $58(a6), d0                             ; 241EE  102e0058  colisao
    andi.w  #$c0, d0                                ; 241F2  024000c0
    bne.b   loc_24208                               ; 241F6  6610
    moveq   #$1, d5                                 ; 241F8  7a01
    move.l  a5, -(a7)                               ; 241FA  2f0d
    moveq   #$0, d0                                 ; 241FC  7000
    movea.l (a7)+, a5                               ; 241FE  2a5f
    tst.b   d0                                      ; 24200  4a00
    beq.w   loc_2484C                               ; 24202  67000648
    bra.b   loc_24210                               ; 24206  6008
loc_24208:
    clr.w   $40(a6)                                 ; 24208  426e0040  vel_x
    clr.w   $44(a6)                                 ; 2420C  426e0044  alvo_vel_x
loc_24210:
    move.b  #$80, d6                                ; 24210  1c3c0080
    moveq   #$0, d7                                 ; 24214  7e00
    tst.w   $44(a6)                                 ; 24216  4a6e0044  alvo_vel_x
    bmi.w   loc_23DE8                               ; 2421A  6b00fbcc
    move.b  #$40, d6                                ; 2421E  1c3c0040
    bra.w   loc_23DE8                               ; 24222  6000fbc4
loc_24226:
    move.b  #$5, $22(a6)                            ; 24226  1d7c00050022  estado
    lea.l   $25150(pc), a0                          ; 2422C  41fa0f22  script_25150
    bra.b   loc_2423C                               ; 24230  600a
loc_24232:
    move.b  #$4, $22(a6)                            ; 24232  1d7c00040022  estado
    lea.l   $2508e(pc), a0                          ; 24238  41fa0e54  script_2508E
loc_2423C:
    move.l  a0, $28(a6)                             ; 2423C  2d480028  script
    move.b  #$7, $24(a6)                            ; 24240  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 24246  7000
    move.b  d0, $23(a6)                             ; 24248  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 2424C  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 24250  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 24254  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 24258  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 2425C  3d40004a  alvo_vel_z
    move.w  #$10, $42(a6)                           ; 24260  3d7c00100042  acel_x
    bclr.b  #$4, $58(a6)                            ; 24266  08ae00040058  colisao

; --------------------------------------------------------------------------------
esqueleto_1_estado_04_salto_de_degrau:
    cmpi.b  #$1, $23(a6)                            ; 2426C  0c2e00010023  passo_do_script
    bcs.w   loc_2484C                               ; 24272  650005d8
    bne.b   loc_242C2                               ; 24276  664a
    cmpi.b  #$1, $24(a6)                            ; 24278  0c2e00010024  duracao_do_passo
    bne.w   loc_2484C                               ; 2427E  660005cc
    move.w  #$fa00, d0                              ; 24282  303cfa00
    cmpi.b  #$4, $22(a6)                            ; 24286  0c2e00040022  estado
    beq.b   loc_242B8                               ; 2428C  672a
    move.w  #$f800, $4c(a6)                         ; 2428E  3d7cf800004c  vel_y
    bclr.b  #$4, $58(a6)                            ; 24294  08ae00040058  colisao
    move.b  #$19, $22(a6)                           ; 2429A  1d7c00190022  estado
    move.w  #$fe00, $44(a6)                         ; 242A0  3d7cfe000044  alvo_vel_x
    btst.b  #$7, $c(a6)                             ; 242A6  082e0007000c  direcao(b7)/costas(b4)
    bne.w   loc_2484C                               ; 242AC  6600059e
    neg.w   $44(a6)                                 ; 242B0  446e0044  alvo_vel_x
    bra.w   loc_2484C                               ; 242B4  60000596
loc_242B8:
    move.w  d0, $4c(a6)                             ; 242B8  3d40004c  vel_y
    bclr.b  #$4, $58(a6)                            ; 242BC  08ae00040058  colisao
loc_242C2:
    btst.b  #$4, $58(a6)                            ; 242C2  082e00040058  colisao
    bne.b   loc_242F8                               ; 242C8  662e
    move.b  #$ff, $24(a6)                           ; 242CA  1d7c00ff0024  duracao_do_passo
    move.b  #$2, $23(a6)                            ; 242D0  1d7c00020023  passo_do_script
    tst.b   $4c(a6)                                 ; 242D6  4a2e004c  vel_y
    bmi.b   loc_242E2                               ; 242DA  6b06
    move.b  #$3, $23(a6)                            ; 242DC  1d7c00030023  passo_do_script
loc_242E2:
    move.w  #$ff00, d1                              ; 242E2  323cff00
    btst.b  #$7, $c(a6)                             ; 242E6  082e0007000c  direcao(b7)/costas(b4)
    bne.b   loc_242F0                               ; 242EC  6602
    neg.w   d1                                      ; 242EE  4441
loc_242F0:
    move.w  d1, $44(a6)                             ; 242F0  3d410044  alvo_vel_x
    bra.w   loc_2484C                               ; 242F4  60000556
loc_242F8:
    cmpi.b  #$4, $23(a6)                            ; 242F8  0c2e00040023  passo_do_script
    beq.b   loc_24328                               ; 242FE  6728
    move.b  #$4, $22(a6)                            ; 24300  1d7c00040022  estado
    lea.l   $2508e(pc), a0                          ; 24306  41fa0d86  script_2508E
    move.l  a0, $28(a6)                             ; 2430A  2d480028  script
    move.b  #$4, $23(a6)                            ; 2430E  1d7c00040023  passo_do_script
    move.b  #$7, $24(a6)                            ; 24314  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 2431A  7000
    move.w  d0, $40(a6)                             ; 2431C  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 24320  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 24324  3d400044  alvo_vel_x
loc_24328:
    cmpi.b  #$1, $24(a6)                            ; 24328  0c2e00010024  duracao_do_passo
    beq.w   loc_23D7E                               ; 2432E  6700fa4e
    bra.w   loc_2484C                               ; 24332  60000518
loc_24336:
    move.b  #$19, $22(a6)                           ; 24336  1d7c00190022  estado
    lea.l   $250d6(pc), a0                          ; 2433C  41fa0d98  script_250D6
    move.l  a0, $28(a6)                             ; 24340  2d480028  script
    move.b  #$1, $24(a6)                            ; 24344  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 2434A  7000
    move.b  d0, $23(a6)                             ; 2434C  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 24350  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 24354  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 24358  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 2435C  3d400046  vel_z
    move.w  d0, $48(a6)                             ; 24360  3d400048  acel_z
    move.w  d0, $4a(a6)                             ; 24364  3d40004a  alvo_vel_z

; --------------------------------------------------------------------------------
esqueleto_1_estado_25_pulo_contra_montado:
    cmpi.b  #$1, $23(a6)                            ; 24368  0c2e00010023  passo_do_script
    bcs.w   loc_2484C                               ; 2436E  650004dc
    bne.b   loc_2438A                               ; 24372  6616
    cmpi.b  #$1, $24(a6)                            ; 24374  0c2e00010024  duracao_do_passo
    bne.w   loc_2484C                               ; 2437A  660004d0
    move.w  #$fc00, $4c(a6)                         ; 2437E  3d7cfc00004c  vel_y
    bclr.b  #$4, $58(a6)                            ; 24384  08ae00040058  colisao
loc_2438A:
    btst.b  #$4, $58(a6)                            ; 2438A  082e00040058  colisao
    bne.w   loc_23D7E                               ; 24390  6600f9ec
    bra.w   loc_2484C                               ; 24394  600004b6

; --------------------------------------------------------------------------------
esqueleto_1_estado_26_sem_uso:
    move.w  $ec2a.w, d0                             ; 24398  3038ec2a  contador_de_quadros
    andi.w  #$3, d0                                 ; 2439C  02400003
    move.b  $f(a6), d1                              ; 243A0  122e000f  fase_de_decisao
    andi.w  #$3, d1                                 ; 243A4  02410003
    cmp.b   d0, d1                                  ; 243A8  b200
    beq.b   loc_243B0                               ; 243AA  6704
    moveq   #$ff, d3                                ; 243AC  76ff
    rts                                             ; 243AE  4e75
loc_243B0:
    jsr     sub_0AC94                               ; 243B0  4eb90000ac94
    tst.w   d3                                      ; 243B6  4a43
    bmi.b   loc_243C0                               ; 243B8  6b06
    move.w  #$10, d3                                ; 243BA  363c0010
    rts                                             ; 243BE  4e75
loc_243C0:
    lea.l   $24996(pc), a1                          ; 243C0  43fa05d4  tabela_de_alcance_dos_golpes_esqueleto_1
    jmp     ia_escolhe_ataque                       ; 243C4  4ef90000a95a
loc_243CA:
    cmpi.w  #$10, d3                                ; 243CA  0c430010
    beq.w   loc_24444                               ; 243CE  67000074
    lea.l   $249b2(pc), a0                          ; 243D2  41fa05de  tabela_de_golpes_esqueleto_1
    add.w   d3, d3                                  ; 243D6  d643
    add.w   d3, d3                                  ; 243D8  d643
    movea.l (a0, d3.w), a0                          ; 243DA  20703000
    jmp     (a0)                                    ; 243DE  4ed0

; --------------------------------------------------------------------------------
esqueleto_1_golpe_0:
    cmpi.b  #$11, $22(a6)                           ; 243E0  0c2e00110022  estado
    beq.b   esqueleto_1_golpe_1                     ; 243E6  6720
    btst.b  #$2, $ec2b.w                            ; 243E8  08380002ec2b  contador_de_quadros_baixo
    beq.b   loc_243FC                               ; 243EE  670c
    btst.b  #$3, $ec2b.w                            ; 243F0  08380003ec2b  contador_de_quadros_baixo
    bne.w   loc_24336                               ; 243F6  6600ff3e
    bra.b   esqueleto_1_golpe_4                     ; 243FA  6030
loc_243FC:
    move.b  #$10, $22(a6)                           ; 243FC  1d7c00100022  estado
    lea.l   $24c64(pc), a0                          ; 24402  41fa0860  script_24C64
    bra.b   loc_2446E                               ; 24406  6066

; --------------------------------------------------------------------------------
esqueleto_1_golpe_1:
    move.b  #$12, $22(a6)                           ; 24408  1d7c00120022  estado
    lea.l   $24d68(pc), a0                          ; 2440E  41fa0958  script_24D68
    bra.b   loc_2446E                               ; 24412  605a

; --------------------------------------------------------------------------------
esqueleto_1_golpe_2:
    move.b  #$13, $22(a6)                           ; 24414  1d7c00130022  estado
    lea.l   $24e02(pc), a0                          ; 2441A  41fa09e6  script_24E02
    bra.b   loc_2446E                               ; 2441E  604e

; --------------------------------------------------------------------------------
esqueleto_1_golpe_3:
    move.b  #$14, $22(a6)                           ; 24420  1d7c00140022  estado
    lea.l   $24e62(pc), a0                          ; 24426  41fa0a3a  script_24E62
    bra.b   loc_2446E                               ; 2442A  6042

; --------------------------------------------------------------------------------
esqueleto_1_golpe_4:
    move.b  #$15, $22(a6)                           ; 2442C  1d7c00150022  estado
    lea.l   $24eb6(pc), a0                          ; 24432  41fa0a82  script_24EB6
    bra.b   loc_2446E                               ; 24436  6036

; --------------------------------------------------------------------------------
esqueleto_1_golpe_5:
    move.b  #$16, $22(a6)                           ; 24438  1d7c00160022  estado
    lea.l   $24f50(pc), a0                          ; 2443E  41fa0b10  script_24F50
    bra.b   loc_2446E                               ; 24442  602a
loc_24444:
    move.w  a6, -(a7)                               ; 24444  3f0e
    lea.l   $80(a6), a6                             ; 24446  4dee0080  objeto_acoplado
    move.b  #$71, $b(a6)                            ; 2444A  1d7c0071000b  paleta
    jsr     libera_paleta                           ; 24450  4eb90000400e  Libera a linha de paleta do objeto.
    jsr     aloca_paleta                            ; 24456  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    movea.w (a7)+, a6                               ; 2445C  3c5f
    move.b  #$18, $22(a6)                           ; 2445E  1d7c00180022  estado
    bchg.b  #$7, $c(a6)                             ; 24464  086e0007000c  direcao(b7)/costas(b4)
    lea.l   $24fbc(pc), a0                          ; 2446A  41fa0b50  script_24FBC
loc_2446E:
    move.l  a0, $28(a6)                             ; 2446E  2d480028  script
    move.b  #$1, $24(a6)                            ; 24472  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 24478  7000
    move.b  d0, $23(a6)                             ; 2447A  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 2447E  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 24482  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 24486  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 2448A  3d400046  vel_z
    move.w  d0, $48(a6)                             ; 2448E  3d400048  acel_z
    move.w  d0, $4a(a6)                             ; 24492  3d40004a  alvo_vel_z
    move.b  #$98, $3e(a6)                           ; 24496  1d7c0098003e  som_do_golpe

; --------------------------------------------------------------------------------
esqueleto_1_estado_16_ataque_1:
    tst.b   $23(a6)                                 ; 2449C  4a2e0023  passo_do_script
    bne.w   loc_2484C                               ; 244A0  660003aa
    cmpi.b  #$2, $24(a6)                            ; 244A4  0c2e00020024  duracao_do_passo
    bcs.w   loc_2484C                               ; 244AA  650003a0
    beq.w   loc_23D7E                               ; 244AE  6700f8ce
    bsr.w   esqueleto_1_estado_26_sem_uso           ; 244B2  6100fee4
    tst.w   d3                                      ; 244B6  4a43
    bpl.w   loc_243CA                               ; 244B8  6a00ff10
    bra.w   loc_2484C                               ; 244BC  6000038e

; --------------------------------------------------------------------------------
esqueleto_1_estado_24_ataque_giratorio:
    bset.b  #$7, $d(a6)                             ; 244C0  08ee0007000d
    tst.b   $23(a6)                                 ; 244C6  4a2e0023  passo_do_script
    bne.b   loc_244E8                               ; 244CA  661c
    cmpi.b  #$2, $24(a6)                            ; 244CC  0c2e00020024  duracao_do_passo
    bcs.w   loc_2484C                               ; 244D2  65000378
    beq.w   loc_23D7E                               ; 244D6  6700f8a6
    bsr.w   esqueleto_1_estado_26_sem_uso           ; 244DA  6100febc
    tst.w   d3                                      ; 244DE  4a43
    bpl.w   loc_243CA                               ; 244E0  6a00fee8
    bra.w   loc_2484C                               ; 244E4  60000366
loc_244E8:
    cmpi.b  #$a, $23(a6)                            ; 244E8  0c2e000a0023  passo_do_script
    bne.w   loc_2484C                               ; 244EE  6600035c
    cmpi.b  #$2, $24(a6)                            ; 244F2  0c2e00020024  duracao_do_passo
    bcc.w   loc_2484C                               ; 244F8  64000352
    move.w  a6, -(a7)                               ; 244FC  3f0e
    lea.l   $80(a6), a6                             ; 244FE  4dee0080  objeto_acoplado
    move.b  #$75, $b(a6)                            ; 24502  1d7c0075000b  paleta
    jsr     libera_paleta                           ; 24508  4eb90000400e  Libera a linha de paleta do objeto.
    jsr     aloca_paleta                            ; 2450E  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    movea.w (a7)+, a6                               ; 24514  3c5f
    bra.w   loc_2484C                               ; 24516  60000334

; --------------------------------------------------------------------------------
esqueleto_1_reacao_00:
    cmpi.b  #$2, $7b(a6)                            ; 2451A  0c2e0002007b  vulnerabilidade
    bcc.w   esqueleto_1_reacao_04                   ; 24520  640000a0
    tst.b   $70(a6)                                 ; 24524  4a2e0070  energia
    beq.w   esqueleto_1_reacao_04                   ; 24528  67000098
    moveq   #$a6, d0                                ; 2452C  70a6
    tst.b   $7b(a6)                                 ; 2452E  4a2e007b  vulnerabilidade
    bne.b   esqueleto_1_reacao_01                   ; 24532  660c
    move.b  #$6, $22(a6)                            ; 24534  1d7c00060022  estado
    lea.l   $251ca(pc), a0                          ; 2453A  41fa0c8e  script_251CA
    bra.b   loc_2456E                               ; 2453E  602e

; --------------------------------------------------------------------------------
esqueleto_1_reacao_01:
    moveq   #$a6, d0                                ; 24540  70a6
    move.b  #$2, $79(a6)                            ; 24542  1d7c00020079  golpe_recebido
    move.b  #$7, $22(a6)                            ; 24548  1d7c00070022  estado
    lea.l   $251ee(pc), a0                          ; 2454E  41fa0c9e  script_251EE
    bra.b   loc_2456E                               ; 24552  601a

; --------------------------------------------------------------------------------
esqueleto_1_reacao_02:
    moveq   #$94, d0                                ; 24554  7094
    move.b  #$8, $22(a6)                            ; 24556  1d7c00080022  estado
    lea.l   $2521e(pc), a0                          ; 2455C  41fa0cc0  script_2521E
    bra.b   loc_2456E                               ; 24560  600c

; --------------------------------------------------------------------------------
esqueleto_1_reacao_03:
    moveq   #$94, d0                                ; 24562  7094
    move.b  #$9, $22(a6)                            ; 24564  1d7c00090022  estado
    lea.l   $2521e(pc), a0                          ; 2456A  41fa0cb2  script_2521E
loc_2456E:
    move.b  $79(a6), $7b(a6)                        ; 2456E  1d6e0079007b  golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                 ; 24574  422e0079  golpe_recebido
    move.l  a0, $28(a6)                             ; 24578  2d480028  script
    jsr     toca_som                                ; 2457C  4eb900003616  Poe o comando D0 na fila $EC40.
    clr.b   $23(a6)                                 ; 24582  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 24586  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 2458C  7000
    move.w  d0, $40(a6)                             ; 2458E  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 24592  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 24596  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 2459A  3d40004a  alvo_vel_z
    move.b  $7a(a6), d0                             ; 2459E  102e007a
    jmp     desconta_energia                        ; 245A2  4ef90000c726

; --------------------------------------------------------------------------------
esqueleto_1_estado_06_atingido_1:
    tst.b   $23(a6)                                 ; 245A8  4a2e0023  passo_do_script
    bne.w   loc_2484C                               ; 245AC  6600029e
    cmpi.b  #$2, $24(a6)                            ; 245B0  0c2e00020024  duracao_do_passo
    bne.w   loc_2484C                               ; 245B6  66000294
    clr.b   $7b(a6)                                 ; 245BA  422e007b  vulnerabilidade
    bra.w   loc_23D7E                               ; 245BE  6000f7be

; --------------------------------------------------------------------------------
esqueleto_1_reacao_04:
    move.b  #$ff, $79(a6)                           ; 245C2  1d7c00ff0079  golpe_recebido
    move.b  #$a, $22(a6)                            ; 245C8  1d7c000a0022  estado
    lea.l   $25242(pc), a0                          ; 245CE  41fa0c72  script_25242
    bra.b   loc_245E4                               ; 245D2  6010

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_245D4:
    move.b  #$ff, $79(a6)                           ; 245D4  1d7c00ff0079  golpe_recebido
    move.b  #$b, $22(a6)                            ; 245DA  1d7c000b0022  estado
    lea.l   $25242(pc), a0                          ; 245E0  41fa0c60  script_25242
loc_245E4:
    move.b  $79(a6), $7b(a6)                        ; 245E4  1d6e0079007b  golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                 ; 245EA  422e0079  golpe_recebido
    move.l  a0, $28(a6)                             ; 245EE  2d480028  script
    clr.b   $23(a6)                                 ; 245F2  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 245F6  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 245FC  7000
    move.w  d0, $46(a6)                             ; 245FE  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 24602  3d40004a  alvo_vel_z
    move.w  #$fd00, d1                              ; 24606  323cfd00
    btst.b  #$7, $c(a6)                             ; 2460A  082e0007000c  direcao(b7)/costas(b4)
    beq.b   loc_24614                               ; 24610  6702
    neg.w   d1                                      ; 24612  4441
loc_24614:
    move.w  #$fc00, $4c(a6)                         ; 24614  3d7cfc00004c  vel_y
    move.w  d1, $40(a6)                             ; 2461A  3d410040  vel_x
    move.w  d1, $44(a6)                             ; 2461E  3d410044  alvo_vel_x
    bclr.b  #$4, $58(a6)                            ; 24622  08ae00040058  colisao
    move.b  $7a(a6), d0                             ; 24628  102e007a
    jsr     desconta_energia                        ; 2462C  4eb90000c726  Desconta D0 da energia +$70.
    moveq   #$a6, d0                                ; 24632  70a6
    jsr     toca_som                                ; 24634  4eb900003616  Poe o comando D0 na fila $EC40.
    tst.b   $70(a6)                                 ; 2463A  4a2e0070  energia
    bne.b   loc_2464A                               ; 2463E  660a
    moveq   #$2, d1                                 ; 24640  7202
    jsr     sub_195E2                               ; 24642  4eb9000195e2
    moveq   #$4a, d0                                ; 24648  704a
loc_2464A:
    jmp     toca_som                                ; 2464A  4ef900003616

; --------------------------------------------------------------------------------
esqueleto_1_estado_10_derrubado_1:
    btst.b  #$4, $58(a6)                            ; 24650  082e00040058  colisao
    bne.w   loc_24704                               ; 24656  660000ac
    bra.w   loc_2484C                               ; 2465A  600001f0

; --------------------------------------------------------------------------------
esqueleto_1_reacao_06:
    move.b  #$ff, $7b(a6)                           ; 2465E  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 24664  422e0079  golpe_recebido
    move.b  #$c, $22(a6)                            ; 24668  1d7c000c0022  estado
    lea.l   $2528a(pc), a0                          ; 2466E  41fa0c1a  script_2528A
    move.l  a0, $28(a6)                             ; 24672  2d480028  script
    clr.b   $23(a6)                                 ; 24676  422e0023  passo_do_script
    move.b  #$d, $24(a6)                            ; 2467A  1d7c000d0024  duracao_do_passo
    moveq   #$0, d0                                 ; 24680  7000
    move.w  d0, $40(a6)                             ; 24682  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 24686  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 2468A  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 2468E  3d40004a  alvo_vel_z
    rts                                             ; 24692  4e75

; --------------------------------------------------------------------------------
esqueleto_1_estado_12_arremessado:
    cmpi.b  #$4, $23(a6)                            ; 24694  0c2e00040023  passo_do_script
    beq.b   loc_246D4                               ; 2469A  6738
    bcs.w   loc_2484C                               ; 2469C  650001ae
    btst.b  #$4, $58(a6)                            ; 246A0  082e00040058  colisao
    beq.w   loc_2484C                               ; 246A6  670001a4
    moveq   #$4, d0                                 ; 246AA  7004
    jsr     desconta_energia                        ; 246AC  4eb90000c726  Desconta D0 da energia +$70.
    bchg.b  #$7, $c(a6)                             ; 246B2  086e0007000c  direcao(b7)/costas(b4)
    tst.b   $70(a6)                                 ; 246B8  4a2e0070  energia
    bne.w   loc_24704                               ; 246BC  66000046
    moveq   #$2, d1                                 ; 246C0  7202
    jsr     sub_195E2                               ; 246C2  4eb9000195e2
    moveq   #$4a, d0                                ; 246C8  704a
    jsr     toca_som                                ; 246CA  4eb900003616  Poe o comando D0 na fila $EC40.
    bra.w   loc_24704                               ; 246D0  60000032
loc_246D4:
    move.w  #$ffe0, d0                              ; 246D4  303cffe0
    move.w  #$fd00, d1                              ; 246D8  323cfd00
    btst.b  #$7, $c(a6)                             ; 246DC  082e0007000c  direcao(b7)/costas(b4)
    beq.b   loc_246E8                               ; 246E2  6704
    neg.w   d0                                      ; 246E4  4440
    neg.w   d1                                      ; 246E6  4441
loc_246E8:
    add.w   d0, $10(a6)                             ; 246E8  d16e0010  x
    subi.w  #$30, $18(a6)                           ; 246EC  046e00300018  y
    move.w  #$fe00, $4c(a6)                         ; 246F2  3d7cfe00004c  vel_y
    move.w  d1, $40(a6)                             ; 246F8  3d410040  vel_x
    move.w  d1, $44(a6)                             ; 246FC  3d410044  alvo_vel_x
    bra.w   loc_2484C                               ; 24700  6000014a
loc_24704:
    move.b  #$1, $eca5.w                            ; 24704  11fc0001eca5
    tst.b   $70(a6)                                 ; 2470A  4a2e0070  energia
    beq.w   sub_24768                               ; 2470E  67000058
    move.b  #$ff, $7b(a6)                           ; 24712  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 24718  422e0079  golpe_recebido
    move.b  #$d, $22(a6)                            ; 2471C  1d7c000d0022  estado
    lea.l   $252ea(pc), a0                          ; 24722  41fa0bc6  script_252EA
    move.l  a0, $28(a6)                             ; 24726  2d480028  script
    clr.b   $23(a6)                                 ; 2472A  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 2472E  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 24734  7000
    move.w  d0, $40(a6)                             ; 24736  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 2473A  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 2473E  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 24742  3d40004a  alvo_vel_z
    moveq   #$97, d0                                ; 24746  7097
    jmp     toca_som                                ; 24748  4ef900003616

; --------------------------------------------------------------------------------
esqueleto_1_estado_13_levantando:
    tst.b   $23(a6)                                 ; 2474E  4a2e0023  passo_do_script
    bne.w   loc_2484C                               ; 24752  660000f8
    cmpi.b  #$2, $24(a6)                            ; 24756  0c2e00020024  duracao_do_passo
    bne.w   loc_2484C                               ; 2475C  660000ee
    clr.b   $7b(a6)                                 ; 24760  422e007b  vulnerabilidade
    bra.w   loc_23D7E                               ; 24764  6000f618

; --------------------------------------------------------------------------------
sub_24768:
    move.b  #$ff, $7b(a6)                           ; 24768  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 2476E  422e0079  golpe_recebido
    move.b  #$e, $22(a6)                            ; 24772  1d7c000e0022  estado
    lea.l   $2531a(pc), a0                          ; 24778  41fa0ba0  script_2531A
    move.l  a0, $28(a6)                             ; 2477C  2d480028  script
    clr.b   $23(a6)                                 ; 24780  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 24784  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 2478A  7000
    move.w  d0, $40(a6)                             ; 2478C  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 24790  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 24794  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 24798  3d40004a  alvo_vel_z
    moveq   #$97, d0                                ; 2479C  7097
    jmp     toca_som                                ; 2479E  4ef900003616

; --------------------------------------------------------------------------------
esqueleto_1_estado_14_morrendo:
    tst.b   $23(a6)                                 ; 247A4  4a2e0023  passo_do_script
    beq.w   loc_2484C                               ; 247A8  670000a2
    bsr.b   sub_247B0                               ; 247AC  6102
    bra.b   esqueleto_1_estado_15_sumindo           ; 247AE  6046

; --------------------------------------------------------------------------------
sub_247B0:
    move.b  #$ff, $7b(a6)                           ; 247B0  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 247B6  422e0079  golpe_recebido
    move.b  #$f, $22(a6)                            ; 247BA  1d7c000f0022  estado
    lea.l   $2533e(pc), a0                          ; 247C0  41fa0b7c  script_2533E
    move.l  a0, $28(a6)                             ; 247C4  2d480028  script
    clr.b   $23(a6)                                 ; 247C8  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 247CC  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 247D2  7000
    move.w  d0, $40(a6)                             ; 247D4  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 247D8  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 247DC  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 247E0  3d40004a  alvo_vel_z
    subq.w  #$1, $ed5a.w                            ; 247E4  5378ed5a  inimigos_vivos
    move.b  $b(a6), $3f(a6)                         ; 247E8  1d6e000b003f  paleta; variante
    move.b  #$1e, $26(a6)                           ; 247EE  1d7c001e0026  temporizador
    rts                                             ; 247F4  4e75

; --------------------------------------------------------------------------------
esqueleto_1_estado_15_sumindo:
    btst.b  #$3, $0(a6)                             ; 247F6  082e00030000  flags
    beq.b   loc_24838                               ; 247FC  673a
    tst.b   $26(a6)                                 ; 247FE  4a2e0026  temporizador
    beq.w   loc_2484C                               ; 24802  67000048
    subq.b  #$1, $26(a6)                            ; 24806  532e0026  temporizador
    bne.b   loc_24814                               ; 2480A  6608
    move.b  #$72, $b(a6)                            ; 2480C  1d7c0072000b  paleta
    bra.b   loc_24828                               ; 24812  6014
loc_24814:
    move.b  $3f(a6), $b(a6)                         ; 24814  1d6e003f000b  variante; paleta
    btst.b  #$0, $26(a6)                            ; 2481A  082e00000026  temporizador
    bne.b   loc_24828                               ; 24820  6606
    move.b  #$0, $b(a6)                             ; 24822  1d7c0000000b  paleta
loc_24828:
    jsr     libera_paleta                           ; 24828  4eb90000400e  Libera a linha de paleta do objeto.
    jsr     aloca_paleta                            ; 2482E  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    bra.w   loc_2484C                               ; 24834  60000016
loc_24838:
    clr.b   $7b(a6)                                 ; 24838  422e007b  vulnerabilidade
    clr.w   $0(a6)                                  ; 2483C  426e0000  flags
    jsr     libera_paleta                           ; 24840  4eb90000400e  Libera a linha de paleta do objeto.
    jmp     oculta_sprite                           ; 24846  4ef900004400
loc_2484C:
    jsr     acelera_x                               ; 2484C  4eb9000045c4  Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z                               ; 24852  4eb9000045d8  Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade                               ; 24858  4eb900004626  Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao                         ; 2485E  4eb90000458e  Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     colisao_cenario                         ; 24864  4eb90000c42c  Compara com o mapa de alturas.
    jsr     ia_distancias                           ; 2486A  4eb90000ca6e  Distancia ao quadrado ate cada jogador e escolha do alvo.
    jsr     script_com_caixa_salvando               ; 24870  4eb90000bd54  Salva a posicao base e cai em $BD66.
    jsr     toca_som_do_golpe                       ; 24876  4eb90000a938  Toca +$3E no segundo passo do script.
    cmpi.b  #$17, $22(a6)                           ; 2487C  0c2e00170022  estado
    beq.b   loc_248A6                               ; 24882  6722
    jsr     sub_0ADB2                               ; 24884  4eb90000adb2
    tst.b   d0                                      ; 2488A  4a00
    beq.b   loc_248B4                               ; 2488C  6726
    cmpi.b  #$10, $22(a6)                           ; 2488E  0c2e00100022  estado
    bne.b   loc_248A6                               ; 24894  6610
    move.b  #$11, $22(a6)                           ; 24896  1d7c00110022  estado
    lea.l   $24cee(pc), a0                          ; 2489C  41fa0450  script_24CEE
    move.l  a0, $28(a6)                             ; 248A0  2d480028  script
    bra.b   loc_248B4                               ; 248A4  600e
loc_248A6:
    cmpi.b  #$3, $22(a6)                            ; 248A6  0c2e00030022  estado
    bne.b   loc_248B4                               ; 248AC  6606
    move.b  #$1, $25(a6)                            ; 248AE  1d7c00010025
loc_248B4:
    jmp     desenha_base_centro                     ; 248B4  4ef9000041fa

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_248BA:
    cmpi.b  #$e, $22(a6)                            ; 248BA  0c2e000e0022  estado
    bne.b   loc_248D0                               ; 248C0  660e
    btst.b  #$0, $24(a6)                            ; 248C2  082e00000024  duracao_do_passo
    beq.b   loc_248D0                               ; 248C8  6706
    jmp     oculta_sprite                           ; 248CA  4ef900004400
loc_248D0:
    jmp     desenha_base_centro                     ; 248D0  4ef9000041fa
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 248D6
    dc.w    $4E71,$4E71,$4E71,$4E71,$5100,$3100,$4100,$2100; 248E6
    dc.w    $0400,$3900,$2900,$4900                     ; 248F6

tabela_de_estados_esqueleto_1:            ; 248FE
    dc.l    esqueleto_1_estado_00_parado                ; [00] $23DAA
    dc.l    esqueleto_1_estado_01_perseguindo           ; [01] $23E04
    dc.l    esqueleto_1_estado_02_investida             ; [02] $24148
    dc.l    esqueleto_1_estado_03_salto_da_investida    ; [03] $241E0
    dc.l    esqueleto_1_estado_04_salto_de_degrau       ; [04] $2426C
    dc.l    esqueleto_1_estado_04_salto_de_degrau       ; [05] $2426C
    dc.l    esqueleto_1_estado_06_atingido_1            ; [06] $245A8
    dc.l    esqueleto_1_estado_06_atingido_1            ; [07] $245A8
    dc.l    esqueleto_1_estado_06_atingido_1            ; [08] $245A8
    dc.l    esqueleto_1_estado_06_atingido_1            ; [09] $245A8
    dc.l    esqueleto_1_estado_10_derrubado_1           ; [10] $24650
    dc.l    esqueleto_1_estado_10_derrubado_1           ; [11] $24650
    dc.l    esqueleto_1_estado_12_arremessado           ; [12] $24694
    dc.l    esqueleto_1_estado_13_levantando            ; [13] $2474E
    dc.l    esqueleto_1_estado_14_morrendo              ; [14] $247A4
    dc.l    esqueleto_1_estado_15_sumindo               ; [15] $247F6
    dc.l    esqueleto_1_estado_16_ataque_1              ; [16] $2449C
    dc.l    esqueleto_1_estado_16_ataque_1              ; [17] $2449C
    dc.l    esqueleto_1_estado_16_ataque_1              ; [18] $2449C
    dc.l    esqueleto_1_estado_16_ataque_1              ; [19] $2449C
    dc.l    esqueleto_1_estado_16_ataque_1              ; [20] $2449C
    dc.l    esqueleto_1_estado_16_ataque_1              ; [21] $2449C
    dc.l    esqueleto_1_estado_16_ataque_1              ; [22] $2449C
    dc.l    esqueleto_1_estado_16_ataque_1              ; [23] $2449C
    dc.l    esqueleto_1_estado_24_ataque_giratorio      ; [24] $244C0
    dc.l    esqueleto_1_estado_25_pulo_contra_montado   ; [25] $24368
    dc.l    esqueleto_1_estado_26_sem_uso               ; [26] $24398

tabela_de_reacoes_esqueleto_1:            ; 2496A
    dc.l    esqueleto_1_reacao_00                       ; [00] $2451A
    dc.l    esqueleto_1_reacao_01                       ; [01] $24540
    dc.l    esqueleto_1_reacao_02                       ; [02] $24554
    dc.l    esqueleto_1_reacao_03                       ; [03] $24562
    dc.l    esqueleto_1_reacao_04                       ; [04] $245C2
    dc.l    esqueleto_1_reacao_04                       ; [05] $245C2
    dc.l    esqueleto_1_reacao_06                       ; [06] $2465E
    dc.l    esqueleto_1_reacao_06                       ; [07] $2465E
    dc.l    esqueleto_1_reacao_06                       ; [08] $2465E
    dc.l    esqueleto_1_reacao_06                       ; [09] $2465E
    dc.l    esqueleto_1_reacao_06                       ; [10] $2465E
tabela_de_alcance_dos_golpes_esqueleto_1:            ; 24996
    dc.l    script_24C64                                ; [00] $24C64
    dc.l    script_24D68                                ; [01] $24D68
    dc.l    script_24E02                                ; [02] $24E02
    dc.l    script_24E62                                ; [03] $24E62
    dc.l    script_24EB6                                ; [04] $24EB6
    dc.l    script_24F50                                ; [05] $24F50
    dc.l    script_24EB6                                ; [06] $24EB6
tabela_de_golpes_esqueleto_1:            ; 249B2
    dc.l    esqueleto_1_golpe_0                         ; [00] $243E0
    dc.l    esqueleto_1_golpe_1                         ; [01] $24408
    dc.l    esqueleto_1_golpe_2                         ; [02] $24414
    dc.l    esqueleto_1_golpe_3                         ; [03] $24420
    dc.l    esqueleto_1_golpe_4                         ; [04] $2442C
    dc.l    esqueleto_1_golpe_5                         ; [05] $24438
    dc.l    esqueleto_1_golpe_4                         ; [06] $2442C

script_249CE:                    ; 249CE  script de 8 bytes por passo, 5 passos
    dc.w    5
    ; dur   8  flags 0  dx    0  dy   16  quadro  857
    ; dur   8  flags 0  dx    0  dy   16  quadro  853
    ; dur   8  flags 0  dx    0  dy   16  quadro  854
    ; dur   8  flags 0  dx    0  dy   16  quadro  855
    ; dur   8  flags 0  dx    0  dy   16  quadro  856
    dc.b    $08,$00,$00,$00,$00,$10,$03,$59
    dc.b    $08,$00,$00,$00,$00,$10,$03,$55
    dc.b    $08,$00,$00,$00,$00,$10,$03,$56
    dc.b    $08,$00,$00,$00,$00,$10,$03,$57
    dc.b    $08,$00,$00,$00,$00,$10,$03,$58
    dc.w    $0000,$00FF,$0000,$0000                     ; 249F8

script_24A00:                    ; 24A00  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   8  flags 0  dx   -4  dy    2  quadro  780   caixa [4, 4, -2, -2]
    ; dur   8  flags 0  dx    0  dy   -3  quadro  846   caixa [0, 0, 3, 3]
    ; dur   8  flags 0  dx    4  dy    0  quadro  847   caixa [-4, -4, 0, 0]
    ; dur   8  flags 0  dx    0  dy    0  quadro  848   caixa [0, 0, 0, 0]
    ; dur   8  flags 0  dx   -6  dy    0  quadro  849   caixa [6, 6, 0, 0]
    ; dur   8  flags 0  dx   -7  dy   -1  quadro  850   caixa [7, 7, 1, 1]
    dc.b    $08,$00,$FF,$FC,$00,$02,$04,$04,$FE,$FE,$03,$0C
    dc.b    $08,$00,$00,$00,$FF,$FD,$00,$00,$03,$03,$03,$4E
    dc.b    $08,$00,$00,$04,$00,$00,$FC,$FC,$00,$00,$03,$4F
    dc.b    $08,$00,$00,$00,$00,$00,$00,$00,$00,$00,$03,$50
    dc.b    $08,$00,$FF,$FA,$00,$00,$06,$06,$00,$00,$03,$51
    dc.b    $08,$00,$FF,$F9,$FF,$FF,$07,$07,$01,$01,$03,$52
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 24A4A

script_24A54:                    ; 24A54  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur  16  flags 1  dx    8  dy    0  quadro  791   caixa [-18, 2, -50, 0]
    dc.b    $10,$01,$00,$08,$00,$00,$EE,$02,$CE,$00,$03,$17
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 24A62

script_24A6C:                    ; 24A6C  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   5  flags 1  dx    8  dy    0  quadro  791   caixa [-18, 2, -50, 0]
    ; dur   4  flags 1  dx    9  dy    0  quadro  792   caixa [-19, 1, -50, 0]
    ; dur   4  flags 1  dx    8  dy    3  quadro  793   caixa [-18, 2, -53, -3]
    ; dur   5  flags 1  dx    8  dy    7  quadro  794   caixa [-18, 2, -57, -7]
    ; dur   4  flags 1  dx    9  dy    5  quadro  795   caixa [-19, 1, -55, -5]
    ; dur   4  flags 1  dx    8  dy    2  quadro  796   caixa [-18, 2, -52, -2]
    dc.b    $05,$01,$00,$08,$00,$00,$EE,$02,$CE,$00,$03,$17
    dc.b    $04,$01,$00,$09,$00,$00,$ED,$01,$CE,$00,$03,$18
    dc.b    $04,$01,$00,$08,$00,$03,$EE,$02,$CB,$FD,$03,$19
    dc.b    $05,$01,$00,$08,$00,$07,$EE,$02,$C7,$F9,$03,$1A
    dc.b    $04,$01,$00,$09,$00,$05,$ED,$01,$C9,$FB,$03,$1B
    dc.b    $04,$01,$00,$08,$00,$02,$EE,$02,$CC,$FE,$03,$1C
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 24AB6

script_24AC0:                    ; 24AC0  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   4  flags 1  dx    8  dy    2  quadro  796   caixa [-18, 2, -52, -2]
    ; dur   4  flags 1  dx    9  dy    5  quadro  795   caixa [-19, 1, -55, -5]
    ; dur   5  flags 1  dx    8  dy    7  quadro  794   caixa [-18, 2, -57, -7]
    ; dur   4  flags 1  dx    8  dy    3  quadro  793   caixa [-18, 2, -53, -3]
    ; dur   4  flags 1  dx    9  dy    0  quadro  792   caixa [-19, 1, -50, 0]
    ; dur   5  flags 1  dx    8  dy    0  quadro  791   caixa [-18, 2, -50, 0]
    dc.b    $04,$01,$00,$08,$00,$02,$EE,$02,$CC,$FE,$03,$1C
    dc.b    $04,$01,$00,$09,$00,$05,$ED,$01,$C9,$FB,$03,$1B
    dc.b    $05,$01,$00,$08,$00,$07,$EE,$02,$C7,$F9,$03,$1A
    dc.b    $04,$01,$00,$08,$00,$03,$EE,$02,$CB,$FD,$03,$19
    dc.b    $04,$01,$00,$09,$00,$00,$ED,$01,$CE,$00,$03,$18
    dc.b    $05,$01,$00,$08,$00,$00,$EE,$02,$CE,$00,$03,$17
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 24B0A

script_24B14:                    ; 24B14  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   5  flags 1  dx    0  dy    7  quadro  779   caixa [-10, 10, -57, -7]
    ; dur   4  flags 1  dx    0  dy    2  quadro  774   caixa [-10, 10, -52, -2]
    ; dur   4  flags 1  dx    1  dy    3  quadro  775   caixa [-11, 9, -53, -3]
    ; dur   5  flags 1  dx   -2  dy    6  quadro  776   caixa [-8, 12, -56, -6]
    ; dur   4  flags 1  dx    0  dy    4  quadro  777   caixa [-10, 10, -54, -4]
    ; dur   4  flags 1  dx    1  dy    5  quadro  778   caixa [-11, 9, -55, -5]
    dc.b    $05,$01,$00,$00,$00,$07,$F6,$0A,$C7,$F9,$03,$0B
    dc.b    $04,$01,$00,$00,$00,$02,$F6,$0A,$CC,$FE,$03,$06
    dc.b    $04,$01,$00,$01,$00,$03,$F5,$09,$CB,$FD,$03,$07
    dc.b    $05,$01,$FF,$FE,$00,$06,$F8,$0C,$C8,$FA,$03,$08
    dc.b    $04,$01,$00,$00,$00,$04,$F6,$0A,$CA,$FC,$03,$09
    dc.b    $04,$01,$00,$01,$00,$05,$F5,$09,$C9,$FB,$03,$0A
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 24B5E

script_24B68:                    ; 24B68  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   4  flags 1  dx    1  dy    5  quadro  778   caixa [-11, 9, -55, -5]
    ; dur   4  flags 1  dx    0  dy    4  quadro  777   caixa [-10, 10, -54, -4]
    ; dur   5  flags 1  dx   -2  dy    6  quadro  776   caixa [-8, 12, -56, -6]
    ; dur   4  flags 1  dx    1  dy    3  quadro  775   caixa [-11, 9, -53, -3]
    ; dur   4  flags 1  dx    0  dy    2  quadro  774   caixa [-10, 10, -52, -2]
    ; dur   5  flags 1  dx    0  dy    7  quadro  779   caixa [-10, 10, -57, -7]
    dc.b    $04,$01,$00,$01,$00,$05,$F5,$09,$C9,$FB,$03,$0A
    dc.b    $04,$01,$00,$00,$00,$04,$F6,$0A,$CA,$FC,$03,$09
    dc.b    $05,$01,$FF,$FE,$00,$06,$F8,$0C,$C8,$FA,$03,$08
    dc.b    $04,$01,$00,$01,$00,$03,$F5,$09,$CB,$FD,$03,$07
    dc.b    $04,$01,$00,$00,$00,$02,$F6,$0A,$CC,$FE,$03,$06
    dc.b    $05,$01,$00,$00,$00,$07,$F6,$0A,$C7,$F9,$03,$0B
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 24BB2

script_24BBC:                    ; 24BBC  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   3  flags 1  dx    0  dy    0  quadro  797   caixa [-10, 10, -50, 0]
    ; dur   3  flags 1  dx    0  dy    0  quadro  798   caixa [-10, 10, -50, 0]
    ; dur   6  flags 1  dx    0  dy    0  quadro  799   caixa [-10, 10, -50, 0]
    ; dur   3  flags 1  dx    0  dy    0  quadro  800   caixa [-10, 10, -50, 0]
    ; dur   3  flags 1  dx    0  dy    0  quadro  801   caixa [-10, 10, -50, 0]
    ; dur   6  flags 1  dx    0  dy    0  quadro  802   caixa [-10, 10, -50, 0]
    dc.b    $03,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$1D
    dc.b    $03,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$1E
    dc.b    $06,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$1F
    dc.b    $03,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$20
    dc.b    $03,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$21
    dc.b    $06,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$22
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 24C06

script_24C10:                    ; 24C10  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   2  flags 1  dx    0  dy    0  quadro  797   caixa [-10, 10, -50, 0]
    ; dur   2  flags 1  dx    0  dy    0  quadro  798   caixa [-10, 10, -50, 0]
    ; dur   5  flags 1  dx    0  dy    0  quadro  799   caixa [-10, 10, -50, 0]
    ; dur   2  flags 1  dx    0  dy    0  quadro  800   caixa [-10, 10, -50, 0]
    ; dur   2  flags 1  dx    0  dy    0  quadro  801   caixa [-10, 10, -50, 0]
    ; dur   5  flags 1  dx    0  dy    0  quadro  802   caixa [-10, 10, -50, 0]
    dc.b    $02,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$1D
    dc.b    $02,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$1E
    dc.b    $05,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$1F
    dc.b    $02,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$20
    dc.b    $02,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$21
    dc.b    $05,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$22
    dc.w    $FFFF,$0104,$0003,$0030,$C4E0               ; 24C5A

script_24C64:                    ; 24C64  script de 12 bytes por passo, 8 passos
    dc.w    8
    ; dur  10  flags 1  dx    4  dy    2  quadro  780   caixa [-14, 6, -52, -2]
    ; dur   4  flags 1  dx    4  dy    2  quadro  780   caixa [-14, 6, -52, -2]
    ; dur   4  flags 1  dx   17  dy    2  quadro  781   caixa [-27, -7, -52, -2]
    ; dur   1  flags 1  dx    1  dy    2  quadro  782   caixa [-11, 9, -52, -2]
    ; dur   3  flags 1  dx    1  dy    2  quadro  782   caixa [-11, 9, -52, -2]
    ; dur   4  flags 1  dx    1  dy    2  quadro  782   caixa [-11, 9, -52, -2]
    ; dur   4  flags 1  dx   17  dy    2  quadro  781   caixa [-27, -7, -52, -2]
    ; dur   2  flags 1  dx    4  dy    2  quadro  780   caixa [-14, 6, -52, -2]
    dc.b    $0A,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$0C
    dc.b    $04,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$0C
    dc.b    $04,$01,$00,$11,$00,$02,$E5,$F9,$CC,$FE,$03,$0D
    dc.b    $01,$01,$00,$01,$00,$02,$F5,$09,$CC,$FE,$03,$0E
    dc.b    $03,$01,$00,$01,$00,$02,$F5,$09,$CC,$FE,$03,$0E
    dc.b    $04,$01,$00,$01,$00,$02,$F5,$09,$CC,$FE,$03,$0E
    dc.b    $04,$01,$00,$11,$00,$02,$E5,$F9,$CC,$FE,$03,$0D
    dc.b    $02,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$0C
    dc.w    $8000,$0000,$8000,$0000,$835A,$07D8,$835B,$1BEA; 24CC6
    dc.w    $835B,$1BEA,$8000,$0000,$8000,$0000,$8000,$0000; 24CD6
    dc.w    $0104,$0003,$002D,$C4E0                     ; 24CE6

script_24CEE:                    ; 24CEE  script de 12 bytes por passo, 7 passos
    dc.w    7
    ; dur  30  flags 1  dx   -9  dy    2  quadro  783   caixa [-1, 19, -52, -2]
    ; dur   4  flags 1  dx    4  dy    2  quadro  780   caixa [-14, 6, -52, -2]
    ; dur   4  flags 1  dx   17  dy    2  quadro  781   caixa [-27, -7, -52, -2]
    ; dur   1  flags 1  dx    1  dy    2  quadro  782   caixa [-11, 9, -52, -2]
    ; dur   3  flags 1  dx    1  dy    2  quadro  782   caixa [-11, 9, -52, -2]
    ; dur   4  flags 1  dx   -9  dy    2  quadro  783   caixa [-1, 19, -52, -2]
    ; dur   2  flags 1  dx   -9  dy    2  quadro  783   caixa [-1, 19, -52, -2]
    dc.b    $1E,$01,$FF,$F7,$00,$02,$FF,$13,$CC,$FE,$03,$0F
    dc.b    $04,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$0C
    dc.b    $04,$01,$00,$11,$00,$02,$E5,$F9,$CC,$FE,$03,$0D
    dc.b    $01,$01,$00,$01,$00,$02,$F5,$09,$CC,$FE,$03,$0E
    dc.b    $03,$01,$00,$01,$00,$02,$F5,$09,$CC,$FE,$03,$0E
    dc.b    $04,$01,$FF,$F7,$00,$02,$FF,$13,$CC,$FE,$03,$0F
    dc.b    $02,$01,$FF,$F7,$00,$02,$FF,$13,$CC,$FE,$03,$0F
    dc.w    $8000,$0000,$8000,$0000,$835A,$07D8,$835B,$1BEA; 24D44
    dc.w    $835B,$1BEA,$835C,$02E8,$8000,$0000,$0204,$0002; 24D54
    dc.w    $0033,$C4E0                                 ; 24D64

script_24D68:                    ; 24D68  script de 12 bytes por passo, 9 passos
    dc.w    9
    ; dur  30  flags 1  dx    4  dy    2  quadro  780   caixa [-14, 6, -52, -2]
    ; dur   4  flags 1  dx    0  dy    2  quadro  784   caixa [-10, 10, -52, -2]
    ; dur   1  flags 1  dx   21  dy    2  quadro  785   caixa [-31, -11, -52, -2]
    ; dur   3  flags 1  dx   21  dy    2  quadro  785   caixa [-31, -11, -52, -2]
    ; dur   4  flags 1  dx    4  dy    2  quadro  786   caixa [-14, 6, -52, -2]
    ; dur   4  flags 1  dx  -12  dy    2  quadro  787   caixa [2, 22, -52, -2]
    ; dur   4  flags 1  dx  -12  dy    2  quadro  788   caixa [2, 22, -52, -2]
    ; dur   4  flags 1  dx    4  dy    2  quadro  780   caixa [-14, 6, -52, -2]
    ; dur   2  flags 1  dx    4  dy    2  quadro  780   caixa [-14, 6, -52, -2]
    dc.b    $1E,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$0C
    dc.b    $04,$01,$00,$00,$00,$02,$F6,$0A,$CC,$FE,$03,$10
    dc.b    $01,$01,$00,$15,$00,$02,$E1,$F5,$CC,$FE,$03,$11
    dc.b    $03,$01,$00,$15,$00,$02,$E1,$F5,$CC,$FE,$03,$11
    dc.b    $04,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$12
    dc.b    $04,$01,$FF,$F4,$00,$02,$02,$16,$CC,$FE,$03,$13
    dc.b    $04,$01,$FF,$F4,$00,$02,$02,$16,$CC,$FE,$03,$14
    dc.b    $04,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$0C
    dc.b    $02,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$0C
    dc.w    $8000,$0000,$835D,$F2E1,$835E,$00EF,$835E,$00EF; 24DD6
    dc.w    $835F,$22E1,$8360,$FED8,$8361,$EBD6,$8362,$E8CB; 24DE6
    dc.w    $8000,$0000,$0304,$0003,$0026,$C4E0         ; 24DF6

script_24E02:                    ; 24E02  script de 12 bytes por passo, 7 passos
    dc.w    7
    ; dur  60  flags 1  dx   -5  dy    2  quadro  823   caixa [-5, 15, -52, -2]
    ; dur   4  flags 1  dx   -5  dy    2  quadro  823   caixa [-5, 15, -52, -2]
    ; dur   2  flags 1  dx    4  dy    2  quadro  824   caixa [-14, 6, -52, -2]
    ; dur   1  flags 1  dx    6  dy    2  quadro  825   caixa [-16, 4, -52, -2]
    ; dur   7  flags 1  dx    6  dy    2  quadro  825   caixa [-16, 4, -52, -2]
    ; dur   4  flags 1  dx    4  dy    2  quadro  824   caixa [-14, 6, -52, -2]
    ; dur   4  flags 1  dx   -5  dy    2  quadro  823   caixa [-5, 15, -52, -2]
    dc.b    $3C,$01,$FF,$FB,$00,$02,$FB,$0F,$CC,$FE,$03,$37
    dc.b    $04,$01,$FF,$FB,$00,$02,$FB,$0F,$CC,$FE,$03,$37
    dc.b    $02,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$38
    dc.b    $01,$01,$00,$06,$00,$02,$F0,$04,$CC,$FE,$03,$39
    dc.b    $07,$01,$00,$06,$00,$02,$F0,$04,$CC,$FE,$03,$39
    dc.b    $04,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$38
    dc.b    $04,$01,$FF,$FB,$00,$02,$FB,$0F,$CC,$FE,$03,$37
    dc.w    $FFFF,$0404,$0002,$0026,$C4E0               ; 24E58

script_24E62:                    ; 24E62  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur  60  flags 1  dx   -5  dy    2  quadro  823   caixa [-5, 15, -52, -2]
    ; dur   2  flags 1  dx    4  dy    2  quadro  824   caixa [-14, 6, -52, -2]
    ; dur   1  flags 1  dx    6  dy    2  quadro  825   caixa [-16, 4, -52, -2]
    ; dur   7  flags 1  dx    6  dy    2  quadro  825   caixa [-16, 4, -52, -2]
    ; dur   4  flags 1  dx    4  dy    2  quadro  824   caixa [-14, 6, -52, -2]
    ; dur   4  flags 1  dx   -5  dy    2  quadro  823   caixa [-5, 15, -52, -2]
    dc.b    $3C,$01,$FF,$FB,$00,$02,$FB,$0F,$CC,$FE,$03,$37
    dc.b    $02,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$38
    dc.b    $01,$01,$00,$06,$00,$02,$F0,$04,$CC,$FE,$03,$39
    dc.b    $07,$01,$00,$06,$00,$02,$F0,$04,$CC,$FE,$03,$39
    dc.b    $04,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$38
    dc.b    $04,$01,$FF,$FB,$00,$02,$FB,$0F,$CC,$FE,$03,$37
    dc.w    $FFFF,$0508,$0004,$0034,$C4F0               ; 24EAC

script_24EB6:                    ; 24EB6  script de 12 bytes por passo, 9 passos
    dc.w    9
    ; dur  10  flags 1  dx    4  dy    2  quadro  780   caixa [-14, 6, -52, -2]
    ; dur   4  flags 1  dx   -4  dy    2  quadro  804   caixa [-6, 14, -52, -2]
    ; dur   4  flags 1  dx    0  dy    2  quadro  805   caixa [-10, 10, -52, -2]
    ; dur   4  flags 1  dx   13  dy    2  quadro  806   caixa [-23, -3, -52, -2]
    ; dur   1  flags 1  dx   17  dy    2  quadro  807   caixa [-27, -7, -52, -2]
    ; dur   3  flags 1  dx   17  dy    2  quadro  807   caixa [-27, -7, -52, -2]
    ; dur   4  flags 1  dx   -1  dy    2  quadro  808   caixa [-9, 11, -52, -2]
    ; dur   4  flags 1  dx    4  dy    2  quadro  780   caixa [-14, 6, -52, -2]
    ; dur   4  flags 1  dx    4  dy    2  quadro  780   caixa [-14, 6, -52, -2]
    dc.b    $0A,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$0C
    dc.b    $04,$01,$FF,$FC,$00,$02,$FA,$0E,$CC,$FE,$03,$24
    dc.b    $04,$01,$00,$00,$00,$02,$F6,$0A,$CC,$FE,$03,$25
    dc.b    $04,$01,$00,$0D,$00,$02,$E9,$FD,$CC,$FE,$03,$26
    dc.b    $01,$01,$00,$11,$00,$02,$E5,$F9,$CC,$FE,$03,$27
    dc.b    $03,$01,$00,$11,$00,$02,$E5,$F9,$CC,$FE,$03,$27
    dc.b    $04,$01,$FF,$FF,$00,$02,$F7,$0B,$CC,$FE,$03,$28
    dc.b    $04,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$0C
    dc.b    $04,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$0C
    dc.w    $8000,$0000,$8000,$0000,$8363,$F3EB,$8364,$FEF4; 24F24
    dc.w    $8365,$13EC,$8365,$13EC,$8366,$13C2,$8367,$EFC8; 24F34
    dc.w    $8000,$0000,$0508,$0004,$0028,$C4F0         ; 24F44

script_24F50:                    ; 24F50  script de 12 bytes por passo, 8 passos
    dc.w    8
    ; dur  10  flags 1  dx    8  dy    0  quadro  791   caixa [-18, 2, -50, 0]
    ; dur   4  flags 1  dx    1  dy   -1  quadro  826   caixa [-11, 9, -49, 1]
    ; dur   4  flags 1  dx    3  dy   -1  quadro  827   caixa [-13, 7, -49, 1]
    ; dur   4  flags 1  dx    6  dy   -1  quadro  828   caixa [-16, 4, -49, 1]
    ; dur   1  flags 1  dx    7  dy   -1  quadro  829   caixa [-17, 3, -49, 1]
    ; dur  15  flags 1  dx    7  dy   -1  quadro  829   caixa [-17, 3, -49, 1]
    ; dur   8  flags 1  dx    6  dy   -1  quadro  828   caixa [-16, 4, -49, 1]
    ; dur   8  flags 1  dx    3  dy   -1  quadro  827   caixa [-13, 7, -49, 1]
    dc.b    $0A,$01,$00,$08,$00,$00,$EE,$02,$CE,$00,$03,$17
    dc.b    $04,$01,$00,$01,$FF,$FF,$F5,$09,$CF,$01,$03,$3A
    dc.b    $04,$01,$00,$03,$FF,$FF,$F3,$07,$CF,$01,$03,$3B
    dc.b    $04,$01,$00,$06,$FF,$FF,$F0,$04,$CF,$01,$03,$3C
    dc.b    $01,$01,$00,$07,$FF,$FF,$EF,$03,$CF,$01,$03,$3D
    dc.b    $0F,$01,$00,$07,$FF,$FF,$EF,$03,$CF,$01,$03,$3D
    dc.b    $08,$01,$00,$06,$FF,$FF,$F0,$04,$CF,$01,$03,$3C
    dc.b    $08,$01,$00,$03,$FF,$FF,$F3,$07,$CF,$01,$03,$3B
    dc.w    $FFFF,$0510,$0006,$F820,$CEEC               ; 24FB2

script_24FBC:                    ; 24FBC  script de 12 bytes por passo, 11 passos
    dc.w    11
    ; dur  10  flags 1  dx    4  dy    2  quadro  780   caixa [-14, 6, -52, -2]
    ; dur   4  flags 0  dx   -4  dy    2  quadro  780   caixa [-6, 14, -52, -2]
    ; dur   4  flags 0  dx    2  dy    2  quadro  835   caixa [-12, 8, -52, -2]
    ; dur   4  flags 0  dx    2  dy    1  quadro  836   caixa [-12, 8, -51, -1]
    ; dur   4  flags 0  dx   14  dy    1  quadro  837   caixa [-24, -4, -51, -1]
    ; dur   4  flags 0  dx   22  dy    0  quadro  838   caixa [-32, -12, -50, 0]
    ; dur   1  flags 0  dx   38  dy    0  quadro  839   caixa [-48, -28, -50, 0]
    ; dur   5  flags 0  dx   38  dy    0  quadro  839   caixa [-48, -28, -50, 0]
    ; dur   8  flags 0  dx   38  dy    0  quadro  839   caixa [-48, -28, -50, 0]
    ; dur   8  flags 0  dx   24  dy   -1  quadro  840   caixa [-34, -14, -49, 1]
    ; dur   8  flags 0  dx   14  dy   -1  quadro  841   caixa [-24, -4, -49, 1]
    dc.b    $0A,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$0C
    dc.b    $04,$00,$FF,$FC,$00,$02,$FA,$0E,$CC,$FE,$03,$0C
    dc.b    $04,$00,$00,$02,$00,$02,$F4,$08,$CC,$FE,$03,$43
    dc.b    $04,$00,$00,$02,$00,$01,$F4,$08,$CD,$FF,$03,$44
    dc.b    $04,$00,$00,$0E,$00,$01,$E8,$FC,$CD,$FF,$03,$45
    dc.b    $04,$00,$00,$16,$00,$00,$E0,$F4,$CE,$00,$03,$46
    dc.b    $01,$00,$00,$26,$00,$00,$D0,$E4,$CE,$00,$03,$47
    dc.b    $05,$00,$00,$26,$00,$00,$D0,$E4,$CE,$00,$03,$47
    dc.b    $08,$00,$00,$26,$00,$00,$D0,$E4,$CE,$00,$03,$47
    dc.b    $08,$00,$00,$18,$FF,$FF,$DE,$F2,$CF,$01,$03,$48
    dc.b    $08,$00,$00,$0E,$FF,$FF,$E8,$FC,$CF,$01,$03,$49
    dc.w    $8000,$0000,$0000,$0000,$030C,$FA00,$0343,$FE00; 25042
    dc.w    $0344,$F500,$0345,$F4FF,$0346,$F000,$0346,$F000; 25052
    dc.w    $0000,$0000,$0000,$0000,$0000,$0000,$0508,$0000; 25062
    dc.w    $0010,$D0F0                                 ; 25072

script_25076:                    ; 25076  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur   8  flags 1  dx    0  dy    0  quadro  803   caixa [-10, 10, -50, 0]
    dc.b    $08,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$23
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 25084

script_2508E:                    ; 2508E  script de 12 bytes por passo, 5 passos
    dc.w    5
    ; dur   8  flags 1  dx    4  dy    0  quadro  809   caixa [-14, 6, -50, 0]
    ; dur   4  flags 1  dx    4  dy    0  quadro  810   caixa [-14, 6, -50, 0]
    ; dur  60  flags 1  dx    0  dy    0  quadro  811   caixa [-10, 10, -50, 0]
    ; dur  60  flags 1  dx    8  dy    0  quadro  812   caixa [-18, 2, -50, 0]
    ; dur   8  flags 1  dx    4  dy    0  quadro  809   caixa [-14, 6, -50, 0]
    dc.b    $08,$01,$00,$04,$00,$00,$F2,$06,$CE,$00,$03,$29
    dc.b    $04,$01,$00,$04,$00,$00,$F2,$06,$CE,$00,$03,$2A
    dc.b    $3C,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$2B
    dc.b    $3C,$01,$00,$08,$00,$00,$EE,$02,$CE,$00,$03,$2C
    dc.b    $08,$01,$00,$04,$00,$00,$F2,$06,$CE,$00,$03,$29
    dc.w    $FFFF,$0508,$0004,$002C,$C8F8               ; 250CC

script_250D6:                    ; 250D6  script de 12 bytes por passo, 7 passos
    dc.w    7
    ; dur   8  flags 1  dx    4  dy    0  quadro  809   caixa [-14, 6, -50, 0]
    ; dur   4  flags 1  dx    4  dy    0  quadro  810   caixa [-14, 6, -50, 0]
    ; dur  16  flags 1  dx    0  dy    0  quadro  811   caixa [-10, 10, -50, 0]
    ; dur   4  flags 1  dx    8  dy    0  quadro  812   caixa [-18, 2, -50, 0]
    ; dur   4  flags 1  dx   16  dy    0  quadro  813   caixa [-26, -6, -50, 0]
    ; dur 255  flags 1  dx   16  dy    0  quadro  813   caixa [-26, -6, -50, 0]
    ; dur 255  flags 1  dx   16  dy    0  quadro  813   caixa [-26, -6, -50, 0]
    dc.b    $08,$01,$00,$04,$00,$00,$F2,$06,$CE,$00,$03,$29
    dc.b    $04,$01,$00,$04,$00,$00,$F2,$06,$CE,$00,$03,$2A
    dc.b    $10,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$2B
    dc.b    $04,$01,$00,$08,$00,$00,$EE,$02,$CE,$00,$03,$2C
    dc.b    $04,$01,$00,$10,$00,$00,$E6,$FA,$CE,$00,$03,$2D
    dc.b    $FF,$01,$00,$10,$00,$00,$E6,$FA,$CE,$00,$03,$2D
    dc.b    $FF,$01,$00,$10,$00,$00,$E6,$FA,$CE,$00,$03,$2D
    dc.w    $8000,$0000,$8000,$0000,$8000,$0000,$8315,$EFC3; 2512C
    dc.w    $8316,$08F2,$8000,$0000,$8000,$0000,$0510,$0005; 2513C
    dc.w    $0014,$F000                                 ; 2514C

script_25150:                    ; 25150  script de 12 bytes por passo, 7 passos
    dc.w    7
    ; dur   8  flags 1  dx    4  dy    0  quadro  809   caixa [-14, 6, -50, 0]
    ; dur   4  flags 1  dx    4  dy    0  quadro  810   caixa [-14, 6, -50, 0]
    ; dur  16  flags 1  dx    0  dy    0  quadro  811   caixa [-10, 10, -50, 0]
    ; dur   4  flags 1  dx    8  dy    0  quadro  812   caixa [-18, 2, -50, 0]
    ; dur   4  flags 1  dx   16  dy    0  quadro  813   caixa [-26, -6, -50, 0]
    ; dur 255  flags 1  dx    4  dy    0  quadro  814   caixa [-14, 6, -50, 0]
    ; dur 255  flags 1  dx    4  dy    0  quadro  814   caixa [-14, 6, -50, 0]
    dc.b    $08,$01,$00,$04,$00,$00,$F2,$06,$CE,$00,$03,$29
    dc.b    $04,$01,$00,$04,$00,$00,$F2,$06,$CE,$00,$03,$2A
    dc.b    $10,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$2B
    dc.b    $04,$01,$00,$08,$00,$00,$EE,$02,$CE,$00,$03,$2C
    dc.b    $04,$01,$00,$10,$00,$00,$E6,$FA,$CE,$00,$03,$2D
    dc.b    $FF,$01,$00,$04,$00,$00,$F2,$06,$CE,$00,$03,$2E
    dc.b    $FF,$01,$00,$04,$00,$00,$F2,$06,$CE,$00,$03,$2E
    dc.w    $8000,$0000,$8000,$0000,$8000,$0000,$8315,$EFC3; 251A6
    dc.w    $8316,$08F2,$8000,$0000,$8000,$0000,$0000,$00FF; 251B6
    dc.w    $0000,$0000                                 ; 251C6

script_251CA:                    ; 251CA  script de 12 bytes por passo, 2 passos
    dc.w    2
    ; dur  60  flags 1  dx    4  dy    0  quadro  817   caixa [-14, 6, -50, 0]
    ; dur  16  flags 1  dx   -8  dy    0  quadro  816   caixa [-2, 18, -50, 0]
    dc.b    $3C,$01,$00,$04,$00,$00,$F2,$06,$CE,$00,$03,$31
    dc.b    $10,$01,$FF,$F8,$00,$00,$FE,$12,$CE,$00,$03,$30
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 251E4

script_251EE:                    ; 251EE  script de 12 bytes por passo, 3 passos
    dc.w    3
    ; dur  60  flags 1  dx    4  dy    0  quadro  818   caixa [-14, 6, -40, 0]
    ; dur  16  flags 1  dx   -8  dy    0  quadro  816   caixa [-2, 18, -50, 0]
    ; dur   6  flags 1  dx    4  dy    0  quadro  817   caixa [-14, 6, -50, 0]
    dc.b    $3C,$01,$00,$04,$00,$00,$F2,$06,$D8,$00,$03,$32
    dc.b    $10,$01,$FF,$F8,$00,$00,$FE,$12,$CE,$00,$03,$30
    dc.b    $06,$01,$00,$04,$00,$00,$F2,$06,$CE,$00,$03,$31
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 25214

script_2521E:                    ; 2521E  script de 12 bytes por passo, 2 passos
    dc.w    2
    ; dur  60  flags 1  dx    4  dy    0  quadro  818   caixa [-14, 6, -40, 0]
    ; dur  16  flags 1  dx    4  dy    0  quadro  819   caixa [-14, 6, -40, 0]
    dc.b    $3C,$01,$00,$04,$00,$00,$F2,$06,$D8,$00,$03,$32
    dc.b    $10,$01,$00,$04,$00,$00,$F2,$06,$D8,$00,$03,$33
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 25238

script_25242:                    ; 25242  script de 12 bytes por passo, 5 passos
    dc.w    5
    ; dur   8  flags 1  dx    0  dy   12  quadro  820   caixa [-10, 10, -62, -12]
    ; dur   8  flags 1  dx   -8  dy    0  quadro  816   caixa [-2, 18, -50, 0]
    ; dur  16  flags 1  dx    0  dy    0  quadro  851   caixa [-10, 10, -50, 0]
    ; dur 255  flags 1  dx  -10  dy    0  quadro  852   caixa [0, 20, -50, 0]
    ; dur 255  flags 1  dx  -10  dy    0  quadro  852   caixa [0, 20, -50, 0]
    dc.b    $08,$01,$00,$00,$00,$0C,$F6,$0A,$C2,$F4,$03,$34
    dc.b    $08,$01,$FF,$F8,$00,$00,$FE,$12,$CE,$00,$03,$30
    dc.b    $10,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$53
    dc.b    $FF,$01,$FF,$F6,$00,$00,$00,$14,$CE,$00,$03,$54
    dc.b    $FF,$01,$FF,$F6,$00,$00,$00,$14,$CE,$00,$03,$54
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 25280

script_2528A:                    ; 2528A  script de 12 bytes por passo, 7 passos
    dc.w    7
    ; dur  12  flags 1  dx  -36  dy    0  quadro  818   caixa [26, 46, -40, 0]
    ; dur  12  flags 0  dx    0  dy  -16  quadro  842   caixa [0, 0, 16, 16]
    ; dur  24  flags 0  dx   10  dy  -18  quadro  843   caixa [-10, -10, 18, 18]
    ; dur   8  flags 0  dx   -2  dy  -10  quadro  844   caixa [2, 2, 10, 10]
    ; dur   1  flags 0  dx  -32  dy  -48  quadro  845   caixa [32, 32, 48, 48]
    ; dur 255  flags 0  dx   10  dy    0  quadro  845   caixa [-10, -10, 0, 0]
    ; dur 255  flags 0  dx   10  dy    0  quadro  845   caixa [-10, -10, 0, 0]
    dc.b    $0C,$01,$FF,$DC,$00,$00,$1A,$2E,$D8,$00,$03,$32
    dc.b    $0C,$00,$00,$00,$FF,$F0,$00,$00,$10,$10,$03,$4A
    dc.b    $18,$00,$00,$0A,$FF,$EE,$F6,$F6,$12,$12,$03,$4B
    dc.b    $08,$00,$FF,$FE,$FF,$F6,$02,$02,$0A,$0A,$03,$4C
    dc.b    $01,$00,$FF,$E0,$FF,$D0,$20,$20,$30,$30,$03,$4D
    dc.b    $FF,$00,$00,$0A,$00,$00,$F6,$F6,$00,$00,$03,$4D
    dc.b    $FF,$00,$00,$0A,$00,$00,$F6,$F6,$00,$00,$03,$4D
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 252E0

script_252EA:                    ; 252EA  script de 12 bytes por passo, 3 passos
    dc.w    3
    ; dur  16  flags 1  dx    0  dy    2  quadro  822   caixa [0, 0, -2, -2]
    ; dur  60  flags 1  dx  -24  dy   12  quadro  820   caixa [14, 34, -62, -12]
    ; dur  16  flags 1  dx  -17  dy    6  quadro  821   caixa [17, 17, -6, -6]
    dc.b    $10,$01,$00,$00,$00,$02,$00,$00,$FE,$FE,$03,$36
    dc.b    $3C,$01,$FF,$E8,$00,$0C,$0E,$22,$C2,$F4,$03,$34
    dc.b    $10,$01,$FF,$EF,$00,$06,$11,$11,$FA,$FA,$03,$35
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 25310

script_2531A:                    ; 2531A  script de 12 bytes por passo, 2 passos
    dc.w    2
    ; dur   1  flags 1  dx    0  dy   12  quadro  820   caixa [-10, 10, -62, -12]
    ; dur   1  flags 1  dx    0  dy   12  quadro  820   caixa [-10, 10, -62, -12]
    dc.b    $01,$01,$00,$00,$00,$0C,$F6,$0A,$C2,$F4,$03,$34
    dc.b    $01,$01,$00,$00,$00,$0C,$F6,$0A,$C2,$F4,$03,$34
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 25334

script_2533E:                    ; 2533E  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur  60  flags 1  dx    0  dy   12  quadro  820   caixa [-10, 10, -62, -12]
    dc.b    $3C,$01,$00,$00,$00,$0C,$F6,$0A,$C2,$F4,$03,$34
    dc.w    $FFFF,$4E71,$4E71                           ; 2534C

; --------------------------------------------------------------------------------
cria_objeto_25352:
    move.b  #$28, $70(a6)                           ; 25352  1d7c00280070  energia
    move.b  #$70, $b(a6)                            ; 25358  1d7c0070000b  paleta
    bsr.b   sub_253B6                               ; 2535E  6156
    jsr     sub_0C174                               ; 25360  4eb90000c174
    moveq   #$75, d0                                ; 25366  7075
    jmp     cria_arma                               ; 25368  4ef90000aeb0

; --------------------------------------------------------------------------------
cria_objeto_2536E:
    move.b  #$18, $70(a6)                           ; 2536E  1d7c00180070  energia
    move.b  #$6f, $b(a6)                            ; 25374  1d7c006f000b  paleta
    bsr.b   sub_253B6                               ; 2537A  613a
    jsr     sub_0C174                               ; 2537C  4eb90000c174
    moveq   #$75, d0                                ; 25382  7075
    jmp     cria_arma                               ; 25384  4ef90000aeb0

; --------------------------------------------------------------------------------
cria_objeto_2538A:
    move.b  #$18, $70(a6)                           ; 2538A  1d7c00180070  energia
    move.b  #$6f, $b(a6)                            ; 25390  1d7c006f000b  paleta
    bsr.b   sub_253B6                               ; 25396  611e
    lea.l   $253f6(pc), a0                          ; 25398  41fa005c  esqueleto_saindo_2
    move.l  a0, $2(a6)                              ; 2539C  2d480002  manipulador
    lea.l   $261cc(pc), a0                          ; 253A0  41fa0e2a  script_261CC
    move.l  a0, $28(a6)                             ; 253A4  2d480028  script
    jsr     sub_0C174                               ; 253A8  4eb90000c174
    moveq   #$75, d0                                ; 253AE  7075
    jmp     cria_arma                               ; 253B0  4ef90000aeb0

; --------------------------------------------------------------------------------
sub_253B6:
    tst.w   $74(a6)                                 ; 253B6  4a6e0074  parametro_de_aparicao
    bne.b   loc_253C2                               ; 253BA  6606
    move.w  #$1, $74(a6)                            ; 253BC  3d7c00010074  parametro_de_aparicao
loc_253C2:
    lea.l   $2546c(pc), a0                          ; 253C2  41fa00a8  esqueleto_2
    move.l  a0, $2(a6)                              ; 253C6  2d480002  manipulador
    lea.l   $26220(pc), a0                          ; 253CA  41fa0e54  script_26220
    move.l  a0, $28(a6)                             ; 253CE  2d480028  script
    move.w  #$f808, $52(a6)                         ; 253D2  3d7cf8080052
    move.b  #$1, $24(a6)                            ; 253D8  1d7c00010024  duracao_do_passo
    move.b  #$ff, $71(a6)                           ; 253DE  1d7c00ff0071
    move.b  #$3f, $73(a6)                           ; 253E4  1d7c003f0073  golpes_que_da
    move.b  #$7f, $72(a6)                           ; 253EA  1d7c007f0072  golpes_que_recebe
    jmp     aloca_paleta                            ; 253F0  4ef900003f6e

; --------------------------------------------------------------------------------
; Manipulador de objeto.
esqueleto_saindo_2:
    jsr     restaura_posicao                        ; 253F6  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    move.b  #$ff, $79(a6)                           ; 253FC  1d7c00ff0079  golpe_recebido
    tst.w   $74(a6)                                 ; 25402  4a6e0074  parametro_de_aparicao
    beq.b   loc_25430                               ; 25406  6728
    cmpi.w  #$1000, $74(a6)                         ; 25408  0c6e10000074  parametro_de_aparicao
    bcs.b   loc_25420                               ; 2540E  6510
    move.w  $74(a6), d0                             ; 25410  302e0074  parametro_de_aparicao
    andi.w  #$f, d0                                 ; 25414  0240000f
    cmp.w   $ed5a.w, d0                             ; 25418  b078ed5a  inimigos_vivos
    bcc.b   loc_25428                               ; 2541C  640a
    rts                                             ; 2541E  4e75
loc_25420:
    subq.w  #$1, $74(a6)                            ; 25420  536e0074  parametro_de_aparicao
    beq.b   loc_25428                               ; 25424  6702
    rts                                             ; 25426  4e75
loc_25428:
    clr.w   $74(a6)                                 ; 25428  426e0074  parametro_de_aparicao
    bsr.w   sub_23B02                               ; 2542C  6100e6d4
loc_25430:
    tst.b   $23(a6)                                 ; 25430  4a2e0023  passo_do_script
    bne.w   loc_26018                               ; 25434  66000be2
    cmpi.b  #$2, $24(a6)                            ; 25438  0c2e00020024  duracao_do_passo
    bne.w   loc_26018                               ; 2543E  66000bd8
    clr.b   $79(a6)                                 ; 25442  422e0079  golpe_recebido
    lea.l   $2546c(pc), a0                          ; 25446  41fa0024  esqueleto_2
    move.l  a0, $2(a6)                              ; 2544A  2d480002  manipulador
    move.b  #$0, $22(a6)                            ; 2544E  1d7c00000022  estado
    lea.l   $26220(pc), a0                          ; 25454  41fa0dca  script_26220
    move.l  a0, $28(a6)                             ; 25458  2d480028  script
    clr.b   $23(a6)                                 ; 2545C  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 25460  1d7c00010024  duracao_do_passo
    move.b  #$80, $c(a6)                            ; 25466  1d7c0080000c  direcao(b7)/costas(b4)

; --------------------------------------------------------------------------------
; Manipulador de objeto.
esqueleto_2:
    tst.b   $eccc.w                                 ; 2546C  4a38eccc
    beq.b   loc_25488                               ; 25470  6716
    cmpi.b  #$e, $22(a6)                            ; 25472  0c2e000e0022  estado
    beq.b   loc_25488                               ; 25478  670e
    cmpi.b  #$f, $22(a6)                            ; 2547A  0c2e000f0022  estado
    beq.b   loc_25488                               ; 25480  6706
    jmp     sub_0A83A                               ; 25482  4ef90000a83a
loc_25488:
    tst.b   $ec9f.w                                 ; 25488  4a38ec9f  magia_em_curso
    beq.b   loc_254AA                               ; 2548C  671c
    cmpi.b  #$e, $22(a6)                            ; 2548E  0c2e000e0022  estado
    beq.b   loc_254A4                               ; 25494  670e
    cmpi.b  #$f, $22(a6)                            ; 25496  0c2e000f0022  estado
    beq.b   loc_254A4                               ; 2549C  6706
    jmp     sub_0A8A0                               ; 2549E  4ef90000a8a0
loc_254A4:
    jmp     desenha_base_centro                     ; 254A4  4ef9000041fa
loc_254AA:
    tst.b   $64(a6)                                 ; 254AA  4a2e0064  espera
    beq.b   loc_254CC                               ; 254AE  671c
    subq.b  #$1, $64(a6)                            ; 254B0  532e0064  espera
    move.b  $58(a6), d0                             ; 254B4  102e0058  colisao
    andi.b  #$c0, d0                                ; 254B8  020000c0
    bne.b   loc_254CC                               ; 254BC  660e
    cmpi.b  #$8, $64(a6)                            ; 254BE  0c2e00080064  espera
    bcs.b   loc_254CC                               ; 254C4  6506
    move.b  #$7, $64(a6)                            ; 254C6  1d7c00070064  espera
loc_254CC:
    jsr     restaura_posicao                        ; 254CC  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    jsr     ia_sorteia_temperamento                 ; 254D2  4eb900018c76  A cada 128 quadros troca +$3D.
    bclr.b  #$7, $d(a6)                             ; 254D8  08ae0007000d
    tst.b   $79(a6)                                 ; 254DE  4a2e0079  golpe_recebido
    beq.b   loc_254FA                               ; 254E2  6716
    lea.l   $26136(pc), a0                          ; 254E4  41fa0c50  tabela_de_reacoes_esqueleto_2
    moveq   #$0, d0                                 ; 254E8  7000
    move.b  $79(a6), d0                             ; 254EA  102e0079  golpe_recebido
    subq.w  #$1, d0                                 ; 254EE  5340
    add.w   d0, d0                                  ; 254F0  d040
    add.w   d0, d0                                  ; 254F2  d040
    movea.l (a0, d0.w), a0                          ; 254F4  20700000
    jsr     (a0)                                    ; 254F8  4e90
loc_254FA:
    btst.b  #$3, $0(a6)                             ; 254FA  082e00030000  flags
    bne.b   loc_2552E                               ; 25500  662c
    cmpi.b  #$e, $22(a6)                            ; 25502  0c2e000e0022  estado
    beq.b   loc_2552E                               ; 25508  6724
    cmpi.b  #$f, $22(a6)                            ; 2550A  0c2e000f0022  estado
    beq.b   loc_2552E                               ; 25510  671c
    cmpi.w  #$1500, $54(a6)                         ; 25512  0c6e15000054  altura_do_chao
    bcs.b   loc_2552E                               ; 25518  6514
    cmpi.w  #$1400, $18(a6)                         ; 2551A  0c6e14000018  y
    bcs.b   loc_2552E                               ; 25520  650c
    moveq   #$2, d1                                 ; 25522  7202
    jsr     ia_perde_registro                       ; 25524  4eb9000195b2  Libera o registro e conta a derrota.
    bsr.w   sub_25F34                               ; 2552A  61000a08
loc_2552E:
    moveq   #$0, d6                                 ; 2552E  7c00
    moveq   #$0, d7                                 ; 25530  7e00
    movea.w $38(a6), a4                             ; 25532  386e0038  registro_de_ia
    lea.l   $260ca(pc), a0                          ; 25536  41fa0b92  tabela_de_estados_esqueleto_2
    moveq   #$0, d0                                 ; 2553A  7000
    move.b  $22(a6), d0                             ; 2553C  102e0022  estado
    add.w   d0, d0                                  ; 25540  d040
    add.w   d0, d0                                  ; 25542  d040
    movea.l (a0, d0.w), a0                          ; 25544  20700000
    jmp     (a0)                                    ; 25548  4ed0
loc_2554A:
    move.b  #$0, $22(a6)                            ; 2554A  1d7c00000022  estado
    lea.l   $26220(pc), a0                          ; 25550  41fa0cce  script_26220
    move.l  a0, $28(a6)                             ; 25554  2d480028  script
    andi.b  #$1, $23(a6)                            ; 25558  022e00010023  passo_do_script
    move.b  #$1, $24(a6)                            ; 2555E  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 25564  7000
    move.w  d0, $40(a6)                             ; 25566  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 2556A  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 2556E  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 25572  3d40004a  alvo_vel_z

; --------------------------------------------------------------------------------
esqueleto_2_estado_00_parado:
    tst.w   $74(a6)                                 ; 25576  4a6e0074  parametro_de_aparicao
    beq.b   loc_255A2                               ; 2557A  6726
    cmpi.w  #$1000, $74(a6)                         ; 2557C  0c6e10000074  parametro_de_aparicao
    bcs.b   loc_25596                               ; 25582  6512
    move.w  $74(a6), d0                             ; 25584  302e0074  parametro_de_aparicao
    andi.w  #$f, d0                                 ; 25588  0240000f
    cmp.w   $ed5a.w, d0                             ; 2558C  b078ed5a  inimigos_vivos
    bcc.b   loc_2559E                               ; 25590  640c
    bra.w   loc_26018                               ; 25592  60000a84
loc_25596:
    subq.w  #$1, $74(a6)                            ; 25596  536e0074  parametro_de_aparicao
    bra.w   loc_26018                               ; 2559A  60000a7c
loc_2559E:
    clr.w   $74(a6)                                 ; 2559E  426e0074  parametro_de_aparicao
loc_255A2:
    bsr.w   esqueleto_2_estado_26_sem_uso           ; 255A2  610005c0
    tst.w   d3                                      ; 255A6  4a43
    bpl.w   loc_25B96                               ; 255A8  6a0005ec
    tst.b   $1(a4)                                  ; 255AC  4a2c0001
    beq.w   loc_26018                               ; 255B0  67000a66
loc_255B4:
    move.b  #$1, $22(a6)                            ; 255B4  1d7c00010022  estado
    clr.b   $23(a6)                                 ; 255BA  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 255BE  1d7c00010024  duracao_do_passo
    move.w  #$1000, d0                              ; 255C4  303c1000
    move.w  d0, $42(a6)                             ; 255C8  3d400042  acel_x
    move.w  d0, $48(a6)                             ; 255CC  3d400048  acel_z

; --------------------------------------------------------------------------------
esqueleto_2_estado_01_perseguindo:
    bsr.w   esqueleto_2_estado_26_sem_uso           ; 255D0  61000592
    tst.w   d3                                      ; 255D4  4a43
    bpl.w   loc_25B96                               ; 255D6  6a0005be
    tst.b   $1(a4)                                  ; 255DA  4a2c0001
    beq.w   loc_2554A                               ; 255DE  6700ff6a
    cmpi.b  #$1, $24(a6)                            ; 255E2  0c2e00010024  duracao_do_passo
    beq.b   loc_25602                               ; 255E8  6718
    cmpi.b  #$5, $24(a6)                            ; 255EA  0c2e00050024  duracao_do_passo
    bcs.w   loc_26018                               ; 255F0  65000a26
    moveq   #$0, d0                                 ; 255F4  7000
    move.w  d0, $44(a6)                             ; 255F6  3d400044  alvo_vel_x
    move.w  d0, $4a(a6)                             ; 255FA  3d40004a  alvo_vel_z
    bra.w   loc_26018                               ; 255FE  60000a18
loc_25602:
    move.b  $8(a6), d0                              ; 25602  102e0008  numero_do_slot
    lea.l   $c000.w, a5                             ; 25606  4bf8c000  objetos
    move.w  #$ffd8, d7                              ; 2560A  3e3cffd8
    cmp.b   $ed5c.w, d0                             ; 2560E  b038ed5c  vaga_p1_esquerda
    beq.w   loc_256C6                               ; 25612  670000b2
    move.w  #$28, d7                                ; 25616  3e3c0028
    cmp.b   $ed5d.w, d0                             ; 2561A  b038ed5d  vaga_p1_direita
    beq.w   loc_256C6                               ; 2561E  670000a6
    lea.l   $c200.w, a5                             ; 25622  4bf8c200  objeto_jogador2
    move.w  #$ffd8, d7                              ; 25626  3e3cffd8
    cmp.b   $ed5e.w, d0                             ; 2562A  b038ed5e  vaga_p2_esquerda
    beq.w   loc_256C6                               ; 2562E  67000096
    move.w  #$28, d7                                ; 25632  3e3c0028
    cmp.b   $ed5f.w, d0                             ; 25636  b038ed5f  vaga_p2_direita
    beq.w   loc_256C6                               ; 2563A  6700008a
    moveq   #$0, d7                                 ; 2563E  7e00
    move.w  #$2, d0                                 ; 25640  303c0002
    move.w  #$6, d3                                 ; 25644  363c0006
    lea.l   $ed5c.w, a0                             ; 25648  41f8ed5c  vaga_p1_esquerda
    lea.l   $c200.w, a3                             ; 2564C  47f8c200  objeto_jogador2
    lea.l   $c000.w, a5                             ; 25650  4bf8c000  objetos
    cmpi.b  #$2, $1(a4)                             ; 25654  0c2c00020001
    beq.b   loc_25670                               ; 2565A  6714
    move.w  #$6, d0                                 ; 2565C  303c0006
    move.w  #$2, d3                                 ; 25660  363c0002
    lea.l   $ed5e.w, a0                             ; 25664  41f8ed5e  vaga_p2_esquerda
    lea.l   $c000.w, a3                             ; 25668  47f8c000  objetos
    lea.l   $c200.w, a5                             ; 2566C  4bf8c200  objeto_jogador2
loc_25670:
    tst.w   (a4, d0.w)                              ; 25670  4a740000
    bmi.b   loc_2567E                               ; 25674  6b08
    tst.b   (a0)+                                   ; 25676  4a18
    beq.b   loc_256C6                               ; 25678  674c
    tst.b   (a0)+                                   ; 2567A  4a18
    beq.b   loc_256C6                               ; 2567C  6748
loc_2567E:
    movea.l a3, a5                                  ; 2567E  2a4b
    move.w  $2c(a5), d1                             ; 25680  322d002c
    sub.w   $2c(a6), d1                             ; 25684  926e002c  x_base
    move.w  $30(a5), d2                             ; 25688  342d0030
    sub.w   $30(a6), d2                             ; 2568C  946e0030  z_base
    move.l  (a4, d3.w), d0                          ; 25690  20343000
    lea.l   $260ba(pc), a1                          ; 25694  43fa0a24
    moveq   #$0, d3                                 ; 25698  7600
    move.b  $3d(a6), d3                             ; 2569A  162e003d  temperamento
    add.w   d3, d3                                  ; 2569E  d643
    add.b   $8(a6), d3                              ; 256A0  d62e0008  numero_do_slot
    andi.w  #$e, d3                                 ; 256A4  0243000e
    move.w  (a1, d3.w), d3                          ; 256A8  36313000
    sub.l   d0, d3                                  ; 256AC  9680
    bcs.b   loc_25720                               ; 256AE  6570
    neg.w   d1                                      ; 256B0  4441
    neg.w   d2                                      ; 256B2  4442
    cmpi.w  #$200, d3                               ; 256B4  0c430200
    bcc.b   loc_25720                               ; 256B8  6466
    clr.w   $44(a6)                                 ; 256BA  426e0044  alvo_vel_x
    clr.w   $4a(a6)                                 ; 256BE  426e004a  alvo_vel_z
    bra.w   loc_257DC                               ; 256C2  60000118
loc_256C6:
    move.w  $2c(a5), d1                             ; 256C6  322d002c
    add.w   d7, d1                                  ; 256CA  d247
    sub.w   $2c(a6), d1                             ; 256CC  926e002c  x_base
    move.w  $30(a5), d2                             ; 256D0  342d0030
    tst.w   d7                                      ; 256D4  4a47
    bne.b   loc_256DA                               ; 256D6  6602
    addq.w  #$1, d2                                 ; 256D8  5242
loc_256DA:
    sub.w   $30(a6), d2                             ; 256DA  946e0030  z_base
    move.w  d2, d3                                  ; 256DE  3602
    bpl.b   loc_256E4                               ; 256E0  6a02
    neg.w   d3                                      ; 256E2  4443
loc_256E4:
    cmpi.w  #$3, d3                                 ; 256E4  0c430003
    bcc.b   loc_25720                               ; 256E8  6436
    tst.w   d7                                      ; 256EA  4a47
    beq.b   loc_25720                               ; 256EC  6732
    bpl.b   loc_256F6                               ; 256EE  6a06
    move.w  d1, d3                                  ; 256F0  3601
    bmi.b   loc_25720                               ; 256F2  6b2c
    bra.b   loc_256FC                               ; 256F4  6006
loc_256F6:
    move.w  d1, d3                                  ; 256F6  3601
    bpl.b   loc_25720                               ; 256F8  6a26
    neg.w   d3                                      ; 256FA  4443
loc_256FC:
    cmpi.w  #$50, d3                                ; 256FC  0c430050
    bcs.b   loc_25720                               ; 25700  651e
    tst.b   $64(a6)                                 ; 25702  4a2e0064  espera
    bne.b   loc_25720                               ; 25706  6618
    move.w  $ed32.w, d4                             ; 25708  3838ed32  camera_x
    addi.w  #$a0, d4                                ; 2570C  064400a0
    sub.w   $2c(a6), d4                             ; 25710  986e002c  x_base
    bpl.b   loc_25718                               ; 25714  6a02
    neg.w   d4                                      ; 25716  4444
loc_25718:
    cmpi.w  #$80, d4                                ; 25718  0c440080
    bcs.w   loc_258B8                               ; 2571C  6500019a
loc_25720:
    moveq   #$0, d6                                 ; 25720  7c00
    tst.w   d7                                      ; 25722  4a47
    bmi.b   loc_2572C                               ; 25724  6b06
    bne.b   loc_25738                               ; 25726  6610
    tst.w   d1                                      ; 25728  4a41
    bpl.b   loc_25738                               ; 2572A  6a0c
loc_2572C:
    bsr.b   sub_2574A                               ; 2572C  611c
    tst.w   d0                                      ; 2572E  4a40
    bmi.w   loc_258A2                               ; 25730  6b000170
    bra.w   loc_257DC                               ; 25734  600000a6
loc_25738:
    neg.w   d1                                      ; 25738  4441
    bsr.b   sub_2574A                               ; 2573A  610e
    tst.w   d0                                      ; 2573C  4a40
    bmi.w   loc_258A2                               ; 2573E  6b000162
    neg.w   $44(a6)                                 ; 25742  446e0044  alvo_vel_x
    bra.w   loc_257DC                               ; 25746  60000094

; --------------------------------------------------------------------------------
sub_2574A:
    tst.w   d1                                      ; 2574A  4a41
    bpl.b   sub_25794                               ; 2574C  6a46
    tst.b   $64(a6)                                 ; 2574E  4a2e0064  espera
    beq.b   loc_2575E                               ; 25752  670a
    bsr.w   sub_25794                               ; 25754  6100003e
    neg.w   $44(a6)                                 ; 25758  446e0044  alvo_vel_x
    rts                                             ; 2575C  4e75
loc_2575E:
    neg.w   d1                                      ; 2575E  4441
    cmpi.w  #$10, d1                                ; 25760  0c410010
    bcc.b   loc_25774                               ; 25764  640e
    tst.w   d7                                      ; 25766  4a47
    beq.b   loc_25774                               ; 25768  670a
    tst.w   d2                                      ; 2576A  4a42
    beq.b   sub_25794                               ; 2576C  6726
    bset.b  #$1, d6                                 ; 2576E  08c60001
    bra.b   loc_25798                               ; 25772  6024
loc_25774:
    bset.b  #$1, d6                                 ; 25774  08c60001
    move.w  d2, d3                                  ; 25778  3602
    bpl.b   loc_2577E                               ; 2577A  6a02
    neg.w   d3                                      ; 2577C  4443
loc_2577E:
    tst.b   d7                                      ; 2577E  4a07
    beq.b   loc_25798                               ; 25780  6716
    cmpi.w  #$10, d3                                ; 25782  0c430010
    bcs.b   loc_25790                               ; 25786  6508
    cmpi.w  #$80, d1                                ; 25788  0c410080
    bcc.b   loc_257D8                               ; 2578C  644a
    bra.b   loc_257A8                               ; 2578E  6018
loc_25790:
    neg.w   d2                                      ; 25790  4442
    bra.b   loc_2579C                               ; 25792  6008

; --------------------------------------------------------------------------------
sub_25794:
    bset.b  #$0, d6                                 ; 25794  08c60000
loc_25798:
    tst.w   d2                                      ; 25798  4a42
    beq.b   loc_257A8                               ; 2579A  670c
loc_2579C:
    bpl.b   loc_257A4                               ; 2579C  6a06
    bset.b  #$2, d6                                 ; 2579E  08c60002
    bra.b   loc_257A8                               ; 257A2  6004
loc_257A4:
    bset.b  #$3, d6                                 ; 257A4  08c60003
loc_257A8:
    lea.l   $198a4.l, a0                            ; 257A8  41f9000198a4
    andi.w  #$f, d6                                 ; 257AE  0246000f
    add.w   d6, d6                                  ; 257B2  dc46
    add.w   d6, d6                                  ; 257B4  dc46
    adda.w  d6, a0                                  ; 257B6  d0c6
    move.w  (a0)+, d0                               ; 257B8  3018
    move.w  (a0)+, d6                               ; 257BA  3c18
    btst.b  #$3, $0(a6)                             ; 257BC  082e00030000  flags
    bne.b   loc_257C8                               ; 257C2  6604
    add.w   d0, d0                                  ; 257C4  d040
    add.w   d6, d6                                  ; 257C6  dc46
loc_257C8:
    lsl.w   #$2, d0                                 ; 257C8  e548
    lsl.w   #$2, d6                                 ; 257CA  e54e
    move.w  d0, $44(a6)                             ; 257CC  3d400044  alvo_vel_x
    move.w  d6, $4a(a6)                             ; 257D0  3d46004a  alvo_vel_z
    moveq   #$0, d0                                 ; 257D4  7000
    rts                                             ; 257D6  4e75
loc_257D8:
    moveq   #$ff, d0                                ; 257D8  70ff
    rts                                             ; 257DA  4e75
loc_257DC:
    move.b  $58(a6), d0                             ; 257DC  102e0058  colisao
    andi.w  #$c0, d0                                ; 257E0  024000c0
    beq.b   loc_25800                               ; 257E4  671a
    move.w  $40(a6), d1                             ; 257E6  322e0040  vel_x
    btst.b  #$6, d0                                 ; 257EA  08000006
    bne.b   loc_257F2                               ; 257EE  6602
    neg.w   d1                                      ; 257F0  4441
loc_257F2:
    tst.w   d1                                      ; 257F2  4a41
    bmi.b   loc_25800                               ; 257F4  6b0a
    cmpi.w  #$41, $66(a6)                           ; 257F6  0c6e00410066  altura_do_degrau
    bcs.w   loc_259FE                               ; 257FC  65000200
loc_25800:
    moveq   #$0, d1                                 ; 25800  7200
    move.w  $2c(a5), d0                             ; 25802  302d002c
    sub.w   $2c(a6), d0                             ; 25806  906e002c  x_base
    beq.b   loc_2582E                               ; 2580A  6722
    tst.w   d0                                      ; 2580C  4a40
    bpl.b   loc_25820                               ; 2580E  6a10
    bset.b  #$7, $c(a6)                             ; 25810  08ee0007000c  direcao(b7)/costas(b4)
    tst.w   $44(a6)                                 ; 25816  4a6e0044  alvo_vel_x
    bmi.b   loc_2582E                               ; 2581A  6b12
    moveq   #$1, d1                                 ; 2581C  7201
    bra.b   loc_2582E                               ; 2581E  600e
loc_25820:
    bclr.b  #$7, $c(a6)                             ; 25820  08ae0007000c  direcao(b7)/costas(b4)
    tst.w   $44(a6)                                 ; 25826  4a6e0044  alvo_vel_x
    bpl.b   loc_2582E                               ; 2582A  6a02
    moveq   #$1, d1                                 ; 2582C  7201
loc_2582E:
    bset.b  #$4, $c(a6)                             ; 2582E  08ee0004000c  direcao(b7)/costas(b4)
    move.w  $30(a5), d0                             ; 25834  302d0030
    addq.w  #$4, d0                                 ; 25838  5840
    sub.w   $30(a6), d0                             ; 2583A  906e0030  z_base
    bpl.b   loc_25846                               ; 2583E  6a06
    bclr.b  #$4, $c(a6)                             ; 25840  08ae0004000c  direcao(b7)/costas(b4)
loc_25846:
    btst.b  #$4, $c(a6)                             ; 25846  082e0004000c  direcao(b7)/costas(b4)
    beq.b   loc_25862                               ; 2584C  6714
    lea.l   $26238(pc), a0                          ; 2584E  41fa09e8  script_26238
    tst.w   $4a(a6)                                 ; 25852  4a6e004a  alvo_vel_z
    bmi.b   loc_2585C                               ; 25856  6b04
    tst.w   d1                                      ; 25858  4a41
    beq.b   loc_25874                               ; 2585A  6718
loc_2585C:
    lea.l   $2628c(pc), a0                          ; 2585C  41fa0a2e  script_2628C
    bra.b   loc_25874                               ; 25860  6012
loc_25862:
    lea.l   $262e0(pc), a0                          ; 25862  41fa0a7c  script_262E0
    tst.w   $4a(a6)                                 ; 25866  4a6e004a  alvo_vel_z
    bpl.b   loc_25870                               ; 2586A  6a04
    tst.w   d1                                      ; 2586C  4a41
    beq.b   loc_25874                               ; 2586E  6704
loc_25870:
    lea.l   $26334(pc), a0                          ; 25870  41fa0ac2  script_26334
loc_25874:
    cmp.b   $25(a6), d1                             ; 25874  b22e0025
    beq.b   loc_25882                               ; 25878  6708
    neg.b   $23(a6)                                 ; 2587A  442e0023  passo_do_script
    addq.b  #$5, $23(a6)                            ; 2587E  5a2e0023  passo_do_script
loc_25882:
    move.b  d1, $25(a6)                             ; 25882  1d410025
    move.l  a0, $28(a6)                             ; 25886  2d480028  script
    tst.w   $44(a6)                                 ; 2588A  4a6e0044  alvo_vel_x
    bne.w   loc_26018                               ; 2588E  66000788
    tst.w   $4a(a6)                                 ; 25892  4a6e004a  alvo_vel_z
    bne.w   loc_26018                               ; 25896  66000780
    addq.b  #$1, $24(a6)                            ; 2589A  522e0024  duracao_do_passo
    bra.w   loc_26018                               ; 2589E  60000778
loc_258A2:
    clr.b   $3c(a6)                                 ; 258A2  422e003c
    move.w  #$40, d0                                ; 258A6  303c0040
    neg.w   d7                                      ; 258AA  4447
    move.w  #$c00, $44(a6)                          ; 258AC  3d7c0c000044  alvo_vel_x
    lea.l   $26388(pc), a0                          ; 258B2  41fa0ad4  script_26388
    bra.b   loc_258CC                               ; 258B6  6014
loc_258B8:
    move.b  #$1, $3c(a6)                            ; 258B8  1d7c0001003c
    move.w  #$ffa0, d0                              ; 258BE  303cffa0
    move.w  #$c00, $44(a6)                          ; 258C2  3d7c0c000044  alvo_vel_x
    lea.l   $263dc(pc), a0                          ; 258C8  41fa0b12  script_263DC
loc_258CC:
    move.l  a0, $28(a6)                             ; 258CC  2d480028  script
    bclr.b  #$7, $c(a6)                             ; 258D0  08ae0007000c  direcao(b7)/costas(b4)
    move.w  #$1000, $42(a6)                         ; 258D6  3d7c10000042  acel_x
    tst.w   d7                                      ; 258DC  4a47
    bmi.b   loc_258EC                               ; 258DE  6b0c
    bset.b  #$7, $c(a6)                             ; 258E0  08ee0007000c  direcao(b7)/costas(b4)
    neg.w   $44(a6)                                 ; 258E6  446e0044  alvo_vel_x
    neg.w   d0                                      ; 258EA  4440
loc_258EC:
    add.w   $2c(a5), d0                             ; 258EC  d06d002c
    move.w  d0, $3a(a6)                             ; 258F0  3d40003a
    move.w  $44(a6), $26(a6)                        ; 258F4  3d6e00440026  alvo_vel_x; temporizador
    move.b  #$2, $22(a6)                            ; 258FA  1d7c00020022  estado
    moveq   #$0, d0                                 ; 25900  7000
    move.w  d0, $46(a6)                             ; 25902  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 25906  3d40004a  alvo_vel_z
    move.b  d0, $23(a6)                             ; 2590A  1d400023  passo_do_script
    move.b  #$1, $24(a6)                            ; 2590E  1d7c00010024  duracao_do_passo

; --------------------------------------------------------------------------------
esqueleto_2_estado_02_investida:
    move.w  $3a(a6), d0                             ; 25914  302e003a
    sub.w   $2c(a6), d0                             ; 25918  906e002c  x_base
    tst.w   $26(a6)                                 ; 2591C  4a6e0026  temporizador
    bmi.b   loc_25928                               ; 25920  6b06
    tst.w   d0                                      ; 25922  4a40
    bpl.b   loc_2592C                               ; 25924  6a06
    bra.b   loc_2595E                               ; 25926  6036
loc_25928:
    tst.w   d0                                      ; 25928  4a40
    bpl.b   loc_2595E                               ; 2592A  6a32
loc_2592C:
    clr.w   $44(a6)                                 ; 2592C  426e0044  alvo_vel_x
    cmpi.b  #$1, $24(a6)                            ; 25930  0c2e00010024  duracao_do_passo
    bne.b   loc_2593E                               ; 25936  6606
    move.w  $26(a6), $44(a6)                        ; 25938  3d6e00260044  temporizador; alvo_vel_x
loc_2593E:
    move.b  $58(a6), d0                             ; 2593E  102e0058  colisao
    andi.w  #$c0, d0                                ; 25942  024000c0
    beq.w   loc_26018                               ; 25946  670006d0
    cmpi.w  #$41, $66(a6)                           ; 2594A  0c6e00410066  altura_do_degrau
    bcs.w   loc_259FE                               ; 25950  650000ac
    move.b  #$1e, $64(a6)                           ; 25954  1d7c001e0064  espera
    bra.w   loc_255B4                               ; 2595A  6000fc58
loc_2595E:
    tst.b   $3c(a6)                                 ; 2595E  4a2e003c
    bne.b   loc_25968                               ; 25962  6604
    bra.w   loc_255B4                               ; 25964  6000fc4e
loc_25968:
    btst.b  #$2, $ec2b.w                            ; 25968  08380002ec2b  contador_de_quadros_baixo
    bne.w   loc_259F2                               ; 2596E  66000082
    move.b  #$3, $22(a6)                            ; 25972  1d7c00030022  estado
    move.w  #$fd00, $4c(a6)                         ; 25978  3d7cfd00004c  vel_y
    clr.b   $23(a6)                                 ; 2597E  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 25982  1d7c00010024  duracao_do_passo
    lea.l   $26842(pc), a0                          ; 25988  41fa0eb8  script_26842
    move.l  a0, $28(a6)                             ; 2598C  2d480028  script
    bclr.b  #$4, $58(a6)                            ; 25990  08ae00040058  colisao
    clr.b   $25(a6)                                 ; 25996  422e0025
    move.w  #$400, $44(a6)                          ; 2599A  3d7c04000044  alvo_vel_x
    btst.b  #$7, $c(a6)                             ; 259A0  082e0007000c  direcao(b7)/costas(b4)
    beq.b   esqueleto_2_estado_03_salto_da_investida; 259A6  6704
    neg.w   $44(a6)                                 ; 259A8  446e0044  alvo_vel_x

; --------------------------------------------------------------------------------
esqueleto_2_estado_03_salto_da_investida:
    btst.b  #$4, $58(a6)                            ; 259AC  082e00040058  colisao
    bne.b   loc_259DC                               ; 259B2  6628
    tst.b   $25(a6)                                 ; 259B4  4a2e0025
    bne.b   loc_259D4                               ; 259B8  661a
    move.b  $58(a6), d0                             ; 259BA  102e0058  colisao
    andi.w  #$c0, d0                                ; 259BE  024000c0
    bne.b   loc_259D4                               ; 259C2  6610
    moveq   #$1, d5                                 ; 259C4  7a01
    move.l  a5, -(a7)                               ; 259C6  2f0d
    moveq   #$0, d0                                 ; 259C8  7000
    movea.l (a7)+, a5                               ; 259CA  2a5f
    tst.b   d0                                      ; 259CC  4a00
    beq.w   loc_26018                               ; 259CE  67000648
    bra.b   loc_259DC                               ; 259D2  6008
loc_259D4:
    clr.w   $40(a6)                                 ; 259D4  426e0040  vel_x
    clr.w   $44(a6)                                 ; 259D8  426e0044  alvo_vel_x
loc_259DC:
    move.b  #$80, d6                                ; 259DC  1c3c0080
    moveq   #$0, d7                                 ; 259E0  7e00
    tst.w   $44(a6)                                 ; 259E2  4a6e0044  alvo_vel_x
    bmi.w   loc_255B4                               ; 259E6  6b00fbcc
    move.b  #$40, d6                                ; 259EA  1c3c0040
    bra.w   loc_255B4                               ; 259EE  6000fbc4
loc_259F2:
    move.b  #$5, $22(a6)                            ; 259F2  1d7c00050022  estado
    lea.l   $2691c(pc), a0                          ; 259F8  41fa0f22  script_2691C
    bra.b   loc_25A08                               ; 259FC  600a
loc_259FE:
    move.b  #$4, $22(a6)                            ; 259FE  1d7c00040022  estado
    lea.l   $2685a(pc), a0                          ; 25A04  41fa0e54  script_2685A
loc_25A08:
    move.l  a0, $28(a6)                             ; 25A08  2d480028  script
    move.b  #$7, $24(a6)                            ; 25A0C  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 25A12  7000
    move.b  d0, $23(a6)                             ; 25A14  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 25A18  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 25A1C  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 25A20  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 25A24  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 25A28  3d40004a  alvo_vel_z
    move.w  #$10, $42(a6)                           ; 25A2C  3d7c00100042  acel_x
    bclr.b  #$4, $58(a6)                            ; 25A32  08ae00040058  colisao

; --------------------------------------------------------------------------------
esqueleto_2_estado_04_salto_de_degrau:
    cmpi.b  #$1, $23(a6)                            ; 25A38  0c2e00010023  passo_do_script
    bcs.w   loc_26018                               ; 25A3E  650005d8
    bne.b   loc_25A8E                               ; 25A42  664a
    cmpi.b  #$1, $24(a6)                            ; 25A44  0c2e00010024  duracao_do_passo
    bne.w   loc_26018                               ; 25A4A  660005cc
    move.w  #$fa00, d0                              ; 25A4E  303cfa00
    cmpi.b  #$4, $22(a6)                            ; 25A52  0c2e00040022  estado
    beq.b   loc_25A84                               ; 25A58  672a
    move.w  #$f800, $4c(a6)                         ; 25A5A  3d7cf800004c  vel_y
    bclr.b  #$4, $58(a6)                            ; 25A60  08ae00040058  colisao
    move.b  #$19, $22(a6)                           ; 25A66  1d7c00190022  estado
    move.w  #$fe00, $44(a6)                         ; 25A6C  3d7cfe000044  alvo_vel_x
    btst.b  #$7, $c(a6)                             ; 25A72  082e0007000c  direcao(b7)/costas(b4)
    bne.w   loc_26018                               ; 25A78  6600059e
    neg.w   $44(a6)                                 ; 25A7C  446e0044  alvo_vel_x
    bra.w   loc_26018                               ; 25A80  60000596
loc_25A84:
    move.w  d0, $4c(a6)                             ; 25A84  3d40004c  vel_y
    bclr.b  #$4, $58(a6)                            ; 25A88  08ae00040058  colisao
loc_25A8E:
    btst.b  #$4, $58(a6)                            ; 25A8E  082e00040058  colisao
    bne.b   loc_25AC4                               ; 25A94  662e
    move.b  #$ff, $24(a6)                           ; 25A96  1d7c00ff0024  duracao_do_passo
    move.b  #$2, $23(a6)                            ; 25A9C  1d7c00020023  passo_do_script
    tst.b   $4c(a6)                                 ; 25AA2  4a2e004c  vel_y
    bmi.b   loc_25AAE                               ; 25AA6  6b06
    move.b  #$3, $23(a6)                            ; 25AA8  1d7c00030023  passo_do_script
loc_25AAE:
    move.w  #$ff00, d1                              ; 25AAE  323cff00
    btst.b  #$7, $c(a6)                             ; 25AB2  082e0007000c  direcao(b7)/costas(b4)
    bne.b   loc_25ABC                               ; 25AB8  6602
    neg.w   d1                                      ; 25ABA  4441
loc_25ABC:
    move.w  d1, $44(a6)                             ; 25ABC  3d410044  alvo_vel_x
    bra.w   loc_26018                               ; 25AC0  60000556
loc_25AC4:
    cmpi.b  #$4, $23(a6)                            ; 25AC4  0c2e00040023  passo_do_script
    beq.b   loc_25AF4                               ; 25ACA  6728
    move.b  #$4, $22(a6)                            ; 25ACC  1d7c00040022  estado
    lea.l   $2685a(pc), a0                          ; 25AD2  41fa0d86  script_2685A
    move.l  a0, $28(a6)                             ; 25AD6  2d480028  script
    move.b  #$4, $23(a6)                            ; 25ADA  1d7c00040023  passo_do_script
    move.b  #$7, $24(a6)                            ; 25AE0  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 25AE6  7000
    move.w  d0, $40(a6)                             ; 25AE8  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 25AEC  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 25AF0  3d400044  alvo_vel_x
loc_25AF4:
    cmpi.b  #$1, $24(a6)                            ; 25AF4  0c2e00010024  duracao_do_passo
    beq.w   loc_2554A                               ; 25AFA  6700fa4e
    bra.w   loc_26018                               ; 25AFE  60000518
loc_25B02:
    move.b  #$19, $22(a6)                           ; 25B02  1d7c00190022  estado
    lea.l   $268a2(pc), a0                          ; 25B08  41fa0d98  script_268A2
    move.l  a0, $28(a6)                             ; 25B0C  2d480028  script
    move.b  #$1, $24(a6)                            ; 25B10  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 25B16  7000
    move.b  d0, $23(a6)                             ; 25B18  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 25B1C  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 25B20  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 25B24  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 25B28  3d400046  vel_z
    move.w  d0, $48(a6)                             ; 25B2C  3d400048  acel_z
    move.w  d0, $4a(a6)                             ; 25B30  3d40004a  alvo_vel_z

; --------------------------------------------------------------------------------
esqueleto_2_estado_25_pulo_contra_montado:
    cmpi.b  #$1, $23(a6)                            ; 25B34  0c2e00010023  passo_do_script
    bcs.w   loc_26018                               ; 25B3A  650004dc
    bne.b   loc_25B56                               ; 25B3E  6616
    cmpi.b  #$1, $24(a6)                            ; 25B40  0c2e00010024  duracao_do_passo
    bne.w   loc_26018                               ; 25B46  660004d0
    move.w  #$fc00, $4c(a6)                         ; 25B4A  3d7cfc00004c  vel_y
    bclr.b  #$4, $58(a6)                            ; 25B50  08ae00040058  colisao
loc_25B56:
    btst.b  #$4, $58(a6)                            ; 25B56  082e00040058  colisao
    bne.w   loc_2554A                               ; 25B5C  6600f9ec
    bra.w   loc_26018                               ; 25B60  600004b6

; --------------------------------------------------------------------------------
esqueleto_2_estado_26_sem_uso:
    move.w  $ec2a.w, d0                             ; 25B64  3038ec2a  contador_de_quadros
    andi.w  #$3, d0                                 ; 25B68  02400003
    move.b  $f(a6), d1                              ; 25B6C  122e000f  fase_de_decisao
    andi.w  #$3, d1                                 ; 25B70  02410003
    cmp.b   d0, d1                                  ; 25B74  b200
    beq.b   loc_25B7C                               ; 25B76  6704
    moveq   #$ff, d3                                ; 25B78  76ff
    rts                                             ; 25B7A  4e75
loc_25B7C:
    jsr     sub_0AC94                               ; 25B7C  4eb90000ac94
    tst.w   d3                                      ; 25B82  4a43
    bmi.b   loc_25B8C                               ; 25B84  6b06
    move.w  #$10, d3                                ; 25B86  363c0010
    rts                                             ; 25B8A  4e75
loc_25B8C:
    lea.l   $26162(pc), a1                          ; 25B8C  43fa05d4  tabela_de_alcance_dos_golpes_esqueleto_2
    jmp     ia_escolhe_ataque                       ; 25B90  4ef90000a95a
loc_25B96:
    cmpi.w  #$10, d3                                ; 25B96  0c430010
    beq.w   loc_25C10                               ; 25B9A  67000074
    lea.l   $2617e(pc), a0                          ; 25B9E  41fa05de  tabela_de_golpes_esqueleto_2
    add.w   d3, d3                                  ; 25BA2  d643
    add.w   d3, d3                                  ; 25BA4  d643
    movea.l (a0, d3.w), a0                          ; 25BA6  20703000
    jmp     (a0)                                    ; 25BAA  4ed0

; --------------------------------------------------------------------------------
esqueleto_2_golpe_0:
    cmpi.b  #$11, $22(a6)                           ; 25BAC  0c2e00110022  estado
    beq.b   esqueleto_2_golpe_1                     ; 25BB2  6720
    btst.b  #$2, $ec2b.w                            ; 25BB4  08380002ec2b  contador_de_quadros_baixo
    beq.b   loc_25BC8                               ; 25BBA  670c
    btst.b  #$3, $ec2b.w                            ; 25BBC  08380003ec2b  contador_de_quadros_baixo
    bne.w   loc_25B02                               ; 25BC2  6600ff3e
    bra.b   esqueleto_2_golpe_4                     ; 25BC6  6030
loc_25BC8:
    move.b  #$10, $22(a6)                           ; 25BC8  1d7c00100022  estado
    lea.l   $26430(pc), a0                          ; 25BCE  41fa0860  script_26430
    bra.b   loc_25C3A                               ; 25BD2  6066

; --------------------------------------------------------------------------------
esqueleto_2_golpe_1:
    move.b  #$12, $22(a6)                           ; 25BD4  1d7c00120022  estado
    lea.l   $26534(pc), a0                          ; 25BDA  41fa0958  script_26534
    bra.b   loc_25C3A                               ; 25BDE  605a

; --------------------------------------------------------------------------------
esqueleto_2_golpe_2:
    move.b  #$13, $22(a6)                           ; 25BE0  1d7c00130022  estado
    lea.l   $265ce(pc), a0                          ; 25BE6  41fa09e6  script_265CE
    bra.b   loc_25C3A                               ; 25BEA  604e

; --------------------------------------------------------------------------------
esqueleto_2_golpe_3:
    move.b  #$14, $22(a6)                           ; 25BEC  1d7c00140022  estado
    lea.l   $2662e(pc), a0                          ; 25BF2  41fa0a3a  script_2662E
    bra.b   loc_25C3A                               ; 25BF6  6042

; --------------------------------------------------------------------------------
esqueleto_2_golpe_4:
    move.b  #$15, $22(a6)                           ; 25BF8  1d7c00150022  estado
    lea.l   $26682(pc), a0                          ; 25BFE  41fa0a82  script_26682
    bra.b   loc_25C3A                               ; 25C02  6036

; --------------------------------------------------------------------------------
esqueleto_2_golpe_5:
    move.b  #$16, $22(a6)                           ; 25C04  1d7c00160022  estado
    lea.l   $2671c(pc), a0                          ; 25C0A  41fa0b10  script_2671C
    bra.b   loc_25C3A                               ; 25C0E  602a
loc_25C10:
    move.w  a6, -(a7)                               ; 25C10  3f0e
    lea.l   $80(a6), a6                             ; 25C12  4dee0080  objeto_acoplado
    move.b  #$71, $b(a6)                            ; 25C16  1d7c0071000b  paleta
    jsr     libera_paleta                           ; 25C1C  4eb90000400e  Libera a linha de paleta do objeto.
    jsr     aloca_paleta                            ; 25C22  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    movea.w (a7)+, a6                               ; 25C28  3c5f
    move.b  #$18, $22(a6)                           ; 25C2A  1d7c00180022  estado
    bchg.b  #$7, $c(a6)                             ; 25C30  086e0007000c  direcao(b7)/costas(b4)
    lea.l   $26788(pc), a0                          ; 25C36  41fa0b50  script_26788
loc_25C3A:
    move.l  a0, $28(a6)                             ; 25C3A  2d480028  script
    move.b  #$1, $24(a6)                            ; 25C3E  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 25C44  7000
    move.b  d0, $23(a6)                             ; 25C46  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 25C4A  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 25C4E  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 25C52  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 25C56  3d400046  vel_z
    move.w  d0, $48(a6)                             ; 25C5A  3d400048  acel_z
    move.w  d0, $4a(a6)                             ; 25C5E  3d40004a  alvo_vel_z
    move.b  #$98, $3e(a6)                           ; 25C62  1d7c0098003e  som_do_golpe

; --------------------------------------------------------------------------------
esqueleto_2_estado_16_ataque_1:
    tst.b   $23(a6)                                 ; 25C68  4a2e0023  passo_do_script
    bne.w   loc_26018                               ; 25C6C  660003aa
    cmpi.b  #$2, $24(a6)                            ; 25C70  0c2e00020024  duracao_do_passo
    bcs.w   loc_26018                               ; 25C76  650003a0
    beq.w   loc_2554A                               ; 25C7A  6700f8ce
    bsr.w   esqueleto_2_estado_26_sem_uso           ; 25C7E  6100fee4
    tst.w   d3                                      ; 25C82  4a43
    bpl.w   loc_25B96                               ; 25C84  6a00ff10
    bra.w   loc_26018                               ; 25C88  6000038e

; --------------------------------------------------------------------------------
esqueleto_2_estado_24_ataque_giratorio:
    bset.b  #$7, $d(a6)                             ; 25C8C  08ee0007000d
    tst.b   $23(a6)                                 ; 25C92  4a2e0023  passo_do_script
    bne.b   loc_25CB4                               ; 25C96  661c
    cmpi.b  #$2, $24(a6)                            ; 25C98  0c2e00020024  duracao_do_passo
    bcs.w   loc_26018                               ; 25C9E  65000378
    beq.w   loc_2554A                               ; 25CA2  6700f8a6
    bsr.w   esqueleto_2_estado_26_sem_uso           ; 25CA6  6100febc
    tst.w   d3                                      ; 25CAA  4a43
    bpl.w   loc_25B96                               ; 25CAC  6a00fee8
    bra.w   loc_26018                               ; 25CB0  60000366
loc_25CB4:
    cmpi.b  #$a, $23(a6)                            ; 25CB4  0c2e000a0023  passo_do_script
    bne.w   loc_26018                               ; 25CBA  6600035c
    cmpi.b  #$2, $24(a6)                            ; 25CBE  0c2e00020024  duracao_do_passo
    bcc.w   loc_26018                               ; 25CC4  64000352
    move.w  a6, -(a7)                               ; 25CC8  3f0e
    lea.l   $80(a6), a6                             ; 25CCA  4dee0080  objeto_acoplado
    move.b  #$75, $b(a6)                            ; 25CCE  1d7c0075000b  paleta
    jsr     libera_paleta                           ; 25CD4  4eb90000400e  Libera a linha de paleta do objeto.
    jsr     aloca_paleta                            ; 25CDA  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    movea.w (a7)+, a6                               ; 25CE0  3c5f
    bra.w   loc_26018                               ; 25CE2  60000334

; --------------------------------------------------------------------------------
esqueleto_2_reacao_00:
    cmpi.b  #$2, $7b(a6)                            ; 25CE6  0c2e0002007b  vulnerabilidade
    bcc.w   esqueleto_2_reacao_04                   ; 25CEC  640000a0
    tst.b   $70(a6)                                 ; 25CF0  4a2e0070  energia
    beq.w   esqueleto_2_reacao_04                   ; 25CF4  67000098
    moveq   #$a6, d0                                ; 25CF8  70a6
    tst.b   $7b(a6)                                 ; 25CFA  4a2e007b  vulnerabilidade
    bne.b   esqueleto_2_reacao_01                   ; 25CFE  660c
    move.b  #$6, $22(a6)                            ; 25D00  1d7c00060022  estado
    lea.l   $26996(pc), a0                          ; 25D06  41fa0c8e  script_26996
    bra.b   loc_25D3A                               ; 25D0A  602e

; --------------------------------------------------------------------------------
esqueleto_2_reacao_01:
    moveq   #$a6, d0                                ; 25D0C  70a6
    move.b  #$2, $79(a6)                            ; 25D0E  1d7c00020079  golpe_recebido
    move.b  #$7, $22(a6)                            ; 25D14  1d7c00070022  estado
    lea.l   $269ba(pc), a0                          ; 25D1A  41fa0c9e  script_269BA
    bra.b   loc_25D3A                               ; 25D1E  601a

; --------------------------------------------------------------------------------
esqueleto_2_reacao_02:
    moveq   #$94, d0                                ; 25D20  7094
    move.b  #$8, $22(a6)                            ; 25D22  1d7c00080022  estado
    lea.l   $269ea(pc), a0                          ; 25D28  41fa0cc0  script_269EA
    bra.b   loc_25D3A                               ; 25D2C  600c

; --------------------------------------------------------------------------------
esqueleto_2_reacao_03:
    moveq   #$94, d0                                ; 25D2E  7094
    move.b  #$9, $22(a6)                            ; 25D30  1d7c00090022  estado
    lea.l   $269ea(pc), a0                          ; 25D36  41fa0cb2  script_269EA
loc_25D3A:
    move.b  $79(a6), $7b(a6)                        ; 25D3A  1d6e0079007b  golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                 ; 25D40  422e0079  golpe_recebido
    move.l  a0, $28(a6)                             ; 25D44  2d480028  script
    jsr     toca_som                                ; 25D48  4eb900003616  Poe o comando D0 na fila $EC40.
    clr.b   $23(a6)                                 ; 25D4E  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 25D52  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 25D58  7000
    move.w  d0, $40(a6)                             ; 25D5A  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 25D5E  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 25D62  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 25D66  3d40004a  alvo_vel_z
    move.b  $7a(a6), d0                             ; 25D6A  102e007a
    jmp     desconta_energia                        ; 25D6E  4ef90000c726

; --------------------------------------------------------------------------------
esqueleto_2_estado_06_atingido_1:
    tst.b   $23(a6)                                 ; 25D74  4a2e0023  passo_do_script
    bne.w   loc_26018                               ; 25D78  6600029e
    cmpi.b  #$2, $24(a6)                            ; 25D7C  0c2e00020024  duracao_do_passo
    bne.w   loc_26018                               ; 25D82  66000294
    clr.b   $7b(a6)                                 ; 25D86  422e007b  vulnerabilidade
    bra.w   loc_2554A                               ; 25D8A  6000f7be

; --------------------------------------------------------------------------------
esqueleto_2_reacao_04:
    move.b  #$ff, $79(a6)                           ; 25D8E  1d7c00ff0079  golpe_recebido
    move.b  #$a, $22(a6)                            ; 25D94  1d7c000a0022  estado
    lea.l   $26a0e(pc), a0                          ; 25D9A  41fa0c72  script_26A0E
    bra.b   loc_25DB0                               ; 25D9E  6010

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_25DA0:
    move.b  #$ff, $79(a6)                           ; 25DA0  1d7c00ff0079  golpe_recebido
    move.b  #$b, $22(a6)                            ; 25DA6  1d7c000b0022  estado
    lea.l   $26a0e(pc), a0                          ; 25DAC  41fa0c60  script_26A0E
loc_25DB0:
    move.b  $79(a6), $7b(a6)                        ; 25DB0  1d6e0079007b  golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                 ; 25DB6  422e0079  golpe_recebido
    move.l  a0, $28(a6)                             ; 25DBA  2d480028  script
    clr.b   $23(a6)                                 ; 25DBE  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 25DC2  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 25DC8  7000
    move.w  d0, $46(a6)                             ; 25DCA  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 25DCE  3d40004a  alvo_vel_z
    move.w  #$fd00, d1                              ; 25DD2  323cfd00
    btst.b  #$7, $c(a6)                             ; 25DD6  082e0007000c  direcao(b7)/costas(b4)
    beq.b   loc_25DE0                               ; 25DDC  6702
    neg.w   d1                                      ; 25DDE  4441
loc_25DE0:
    move.w  #$fc00, $4c(a6)                         ; 25DE0  3d7cfc00004c  vel_y
    move.w  d1, $40(a6)                             ; 25DE6  3d410040  vel_x
    move.w  d1, $44(a6)                             ; 25DEA  3d410044  alvo_vel_x
    bclr.b  #$4, $58(a6)                            ; 25DEE  08ae00040058  colisao
    move.b  $7a(a6), d0                             ; 25DF4  102e007a
    jsr     desconta_energia                        ; 25DF8  4eb90000c726  Desconta D0 da energia +$70.
    moveq   #$a6, d0                                ; 25DFE  70a6
    jsr     toca_som                                ; 25E00  4eb900003616  Poe o comando D0 na fila $EC40.
    tst.b   $70(a6)                                 ; 25E06  4a2e0070  energia
    bne.b   loc_25E16                               ; 25E0A  660a
    moveq   #$1, d1                                 ; 25E0C  7201
    jsr     sub_195E2                               ; 25E0E  4eb9000195e2
    moveq   #$4a, d0                                ; 25E14  704a
loc_25E16:
    jmp     toca_som                                ; 25E16  4ef900003616

; --------------------------------------------------------------------------------
esqueleto_2_estado_10_derrubado_1:
    btst.b  #$4, $58(a6)                            ; 25E1C  082e00040058  colisao
    bne.w   loc_25ED0                               ; 25E22  660000ac
    bra.w   loc_26018                               ; 25E26  600001f0

; --------------------------------------------------------------------------------
esqueleto_2_reacao_06:
    move.b  #$ff, $7b(a6)                           ; 25E2A  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 25E30  422e0079  golpe_recebido
    move.b  #$c, $22(a6)                            ; 25E34  1d7c000c0022  estado
    lea.l   $26a56(pc), a0                          ; 25E3A  41fa0c1a  script_26A56
    move.l  a0, $28(a6)                             ; 25E3E  2d480028  script
    clr.b   $23(a6)                                 ; 25E42  422e0023  passo_do_script
    move.b  #$d, $24(a6)                            ; 25E46  1d7c000d0024  duracao_do_passo
    moveq   #$0, d0                                 ; 25E4C  7000
    move.w  d0, $40(a6)                             ; 25E4E  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 25E52  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 25E56  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 25E5A  3d40004a  alvo_vel_z
    rts                                             ; 25E5E  4e75

; --------------------------------------------------------------------------------
esqueleto_2_estado_12_arremessado:
    cmpi.b  #$4, $23(a6)                            ; 25E60  0c2e00040023  passo_do_script
    beq.b   loc_25EA0                               ; 25E66  6738
    bcs.w   loc_26018                               ; 25E68  650001ae
    btst.b  #$4, $58(a6)                            ; 25E6C  082e00040058  colisao
    beq.w   loc_26018                               ; 25E72  670001a4
    moveq   #$4, d0                                 ; 25E76  7004
    jsr     desconta_energia                        ; 25E78  4eb90000c726  Desconta D0 da energia +$70.
    bchg.b  #$7, $c(a6)                             ; 25E7E  086e0007000c  direcao(b7)/costas(b4)
    tst.b   $70(a6)                                 ; 25E84  4a2e0070  energia
    bne.w   loc_25ED0                               ; 25E88  66000046
    moveq   #$1, d1                                 ; 25E8C  7201
    jsr     sub_195E2                               ; 25E8E  4eb9000195e2
    moveq   #$4a, d0                                ; 25E94  704a
    jsr     toca_som                                ; 25E96  4eb900003616  Poe o comando D0 na fila $EC40.
    bra.w   loc_25ED0                               ; 25E9C  60000032
loc_25EA0:
    move.w  #$ffe0, d0                              ; 25EA0  303cffe0
    move.w  #$fd00, d1                              ; 25EA4  323cfd00
    btst.b  #$7, $c(a6)                             ; 25EA8  082e0007000c  direcao(b7)/costas(b4)
    beq.b   loc_25EB4                               ; 25EAE  6704
    neg.w   d0                                      ; 25EB0  4440
    neg.w   d1                                      ; 25EB2  4441
loc_25EB4:
    add.w   d0, $10(a6)                             ; 25EB4  d16e0010  x
    subi.w  #$30, $18(a6)                           ; 25EB8  046e00300018  y
    move.w  #$fe00, $4c(a6)                         ; 25EBE  3d7cfe00004c  vel_y
    move.w  d1, $40(a6)                             ; 25EC4  3d410040  vel_x
    move.w  d1, $44(a6)                             ; 25EC8  3d410044  alvo_vel_x
    bra.w   loc_26018                               ; 25ECC  6000014a
loc_25ED0:
    move.b  #$1, $eca5.w                            ; 25ED0  11fc0001eca5
    tst.b   $70(a6)                                 ; 25ED6  4a2e0070  energia
    beq.w   sub_25F34                               ; 25EDA  67000058
    move.b  #$ff, $7b(a6)                           ; 25EDE  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 25EE4  422e0079  golpe_recebido
    move.b  #$d, $22(a6)                            ; 25EE8  1d7c000d0022  estado
    lea.l   $26ab6(pc), a0                          ; 25EEE  41fa0bc6  script_26AB6
    move.l  a0, $28(a6)                             ; 25EF2  2d480028  script
    clr.b   $23(a6)                                 ; 25EF6  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 25EFA  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 25F00  7000
    move.w  d0, $40(a6)                             ; 25F02  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 25F06  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 25F0A  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 25F0E  3d40004a  alvo_vel_z
    moveq   #$97, d0                                ; 25F12  7097
    jmp     toca_som                                ; 25F14  4ef900003616

; --------------------------------------------------------------------------------
esqueleto_2_estado_13_levantando:
    tst.b   $23(a6)                                 ; 25F1A  4a2e0023  passo_do_script
    bne.w   loc_26018                               ; 25F1E  660000f8
    cmpi.b  #$2, $24(a6)                            ; 25F22  0c2e00020024  duracao_do_passo
    bne.w   loc_26018                               ; 25F28  660000ee
    clr.b   $7b(a6)                                 ; 25F2C  422e007b  vulnerabilidade
    bra.w   loc_2554A                               ; 25F30  6000f618

; --------------------------------------------------------------------------------
sub_25F34:
    move.b  #$ff, $7b(a6)                           ; 25F34  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 25F3A  422e0079  golpe_recebido
    move.b  #$e, $22(a6)                            ; 25F3E  1d7c000e0022  estado
    lea.l   $26ae6(pc), a0                          ; 25F44  41fa0ba0  script_26AE6
    move.l  a0, $28(a6)                             ; 25F48  2d480028  script
    clr.b   $23(a6)                                 ; 25F4C  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 25F50  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 25F56  7000
    move.w  d0, $40(a6)                             ; 25F58  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 25F5C  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 25F60  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 25F64  3d40004a  alvo_vel_z
    moveq   #$97, d0                                ; 25F68  7097
    jmp     toca_som                                ; 25F6A  4ef900003616

; --------------------------------------------------------------------------------
esqueleto_2_estado_14_morrendo:
    tst.b   $23(a6)                                 ; 25F70  4a2e0023  passo_do_script
    beq.w   loc_26018                               ; 25F74  670000a2
    bsr.b   sub_25F7C                               ; 25F78  6102
    bra.b   esqueleto_2_estado_15_sumindo           ; 25F7A  6046

; --------------------------------------------------------------------------------
sub_25F7C:
    move.b  #$ff, $7b(a6)                           ; 25F7C  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 25F82  422e0079  golpe_recebido
    move.b  #$f, $22(a6)                            ; 25F86  1d7c000f0022  estado
    lea.l   $26b0a(pc), a0                          ; 25F8C  41fa0b7c  script_26B0A
    move.l  a0, $28(a6)                             ; 25F90  2d480028  script
    clr.b   $23(a6)                                 ; 25F94  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 25F98  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 25F9E  7000
    move.w  d0, $40(a6)                             ; 25FA0  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 25FA4  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 25FA8  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 25FAC  3d40004a  alvo_vel_z
    subq.w  #$1, $ed5a.w                            ; 25FB0  5378ed5a  inimigos_vivos
    move.b  $b(a6), $3f(a6)                         ; 25FB4  1d6e000b003f  paleta; variante
    move.b  #$1e, $26(a6)                           ; 25FBA  1d7c001e0026  temporizador
    rts                                             ; 25FC0  4e75

; --------------------------------------------------------------------------------
esqueleto_2_estado_15_sumindo:
    btst.b  #$3, $0(a6)                             ; 25FC2  082e00030000  flags
    beq.b   loc_26004                               ; 25FC8  673a
    tst.b   $26(a6)                                 ; 25FCA  4a2e0026  temporizador
    beq.w   loc_26018                               ; 25FCE  67000048
    subq.b  #$1, $26(a6)                            ; 25FD2  532e0026  temporizador
    bne.b   loc_25FE0                               ; 25FD6  6608
    move.b  #$72, $b(a6)                            ; 25FD8  1d7c0072000b  paleta
    bra.b   loc_25FF4                               ; 25FDE  6014
loc_25FE0:
    move.b  $3f(a6), $b(a6)                         ; 25FE0  1d6e003f000b  variante; paleta
    btst.b  #$0, $26(a6)                            ; 25FE6  082e00000026  temporizador
    bne.b   loc_25FF4                               ; 25FEC  6606
    move.b  #$0, $b(a6)                             ; 25FEE  1d7c0000000b  paleta
loc_25FF4:
    jsr     libera_paleta                           ; 25FF4  4eb90000400e  Libera a linha de paleta do objeto.
    jsr     aloca_paleta                            ; 25FFA  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    bra.w   loc_26018                               ; 26000  60000016
loc_26004:
    clr.b   $7b(a6)                                 ; 26004  422e007b  vulnerabilidade
    clr.w   $0(a6)                                  ; 26008  426e0000  flags
    jsr     libera_paleta                           ; 2600C  4eb90000400e  Libera a linha de paleta do objeto.
    jmp     oculta_sprite                           ; 26012  4ef900004400
loc_26018:
    jsr     acelera_x                               ; 26018  4eb9000045c4  Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z                               ; 2601E  4eb9000045d8  Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade                               ; 26024  4eb900004626  Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao                         ; 2602A  4eb90000458e  Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     colisao_cenario                         ; 26030  4eb90000c42c  Compara com o mapa de alturas.
    jsr     ia_distancias                           ; 26036  4eb90000ca6e  Distancia ao quadrado ate cada jogador e escolha do alvo.
    jsr     script_com_caixa_salvando               ; 2603C  4eb90000bd54  Salva a posicao base e cai em $BD66.
    jsr     toca_som_do_golpe                       ; 26042  4eb90000a938  Toca +$3E no segundo passo do script.
    cmpi.b  #$17, $22(a6)                           ; 26048  0c2e00170022  estado
    beq.b   loc_26072                               ; 2604E  6722
    jsr     sub_0ADB2                               ; 26050  4eb90000adb2
    tst.b   d0                                      ; 26056  4a00
    beq.b   loc_26080                               ; 26058  6726
    cmpi.b  #$10, $22(a6)                           ; 2605A  0c2e00100022  estado
    bne.b   loc_26072                               ; 26060  6610
    move.b  #$11, $22(a6)                           ; 26062  1d7c00110022  estado
    lea.l   $264ba(pc), a0                          ; 26068  41fa0450  script_264BA
    move.l  a0, $28(a6)                             ; 2606C  2d480028  script
    bra.b   loc_26080                               ; 26070  600e
loc_26072:
    cmpi.b  #$3, $22(a6)                            ; 26072  0c2e00030022  estado
    bne.b   loc_26080                               ; 26078  6606
    move.b  #$1, $25(a6)                            ; 2607A  1d7c00010025
loc_26080:
    jmp     desenha_base_centro                     ; 26080  4ef9000041fa

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_26086:
    cmpi.b  #$e, $22(a6)                            ; 26086  0c2e000e0022  estado
    bne.b   loc_2609C                               ; 2608C  660e
    btst.b  #$0, $24(a6)                            ; 2608E  082e00000024  duracao_do_passo
    beq.b   loc_2609C                               ; 26094  6706
    jmp     oculta_sprite                           ; 26096  4ef900004400
loc_2609C:
    jmp     desenha_base_centro                     ; 2609C  4ef9000041fa
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 260A2
    dc.w    $4E71,$4E71,$4E71,$4E71,$5100,$3100,$4100,$2100; 260B2
    dc.w    $0400,$3900,$2900,$4900                     ; 260C2

tabela_de_estados_esqueleto_2:            ; 260CA
    dc.l    esqueleto_2_estado_00_parado                ; [00] $25576
    dc.l    esqueleto_2_estado_01_perseguindo           ; [01] $255D0
    dc.l    esqueleto_2_estado_02_investida             ; [02] $25914
    dc.l    esqueleto_2_estado_03_salto_da_investida    ; [03] $259AC
    dc.l    esqueleto_2_estado_04_salto_de_degrau       ; [04] $25A38
    dc.l    esqueleto_2_estado_04_salto_de_degrau       ; [05] $25A38
    dc.l    esqueleto_2_estado_06_atingido_1            ; [06] $25D74
    dc.l    esqueleto_2_estado_06_atingido_1            ; [07] $25D74
    dc.l    esqueleto_2_estado_06_atingido_1            ; [08] $25D74
    dc.l    esqueleto_2_estado_06_atingido_1            ; [09] $25D74
    dc.l    esqueleto_2_estado_10_derrubado_1           ; [10] $25E1C
    dc.l    esqueleto_2_estado_10_derrubado_1           ; [11] $25E1C
    dc.l    esqueleto_2_estado_12_arremessado           ; [12] $25E60
    dc.l    esqueleto_2_estado_13_levantando            ; [13] $25F1A
    dc.l    esqueleto_2_estado_14_morrendo              ; [14] $25F70
    dc.l    esqueleto_2_estado_15_sumindo               ; [15] $25FC2
    dc.l    esqueleto_2_estado_16_ataque_1              ; [16] $25C68
    dc.l    esqueleto_2_estado_16_ataque_1              ; [17] $25C68
    dc.l    esqueleto_2_estado_16_ataque_1              ; [18] $25C68
    dc.l    esqueleto_2_estado_16_ataque_1              ; [19] $25C68
    dc.l    esqueleto_2_estado_16_ataque_1              ; [20] $25C68
    dc.l    esqueleto_2_estado_16_ataque_1              ; [21] $25C68
    dc.l    esqueleto_2_estado_16_ataque_1              ; [22] $25C68
    dc.l    esqueleto_2_estado_16_ataque_1              ; [23] $25C68
    dc.l    esqueleto_2_estado_24_ataque_giratorio      ; [24] $25C8C
    dc.l    esqueleto_2_estado_25_pulo_contra_montado   ; [25] $25B34
    dc.l    esqueleto_2_estado_26_sem_uso               ; [26] $25B64

tabela_de_reacoes_esqueleto_2:            ; 26136
    dc.l    esqueleto_2_reacao_00                       ; [00] $25CE6
    dc.l    esqueleto_2_reacao_01                       ; [01] $25D0C
    dc.l    esqueleto_2_reacao_02                       ; [02] $25D20
    dc.l    esqueleto_2_reacao_03                       ; [03] $25D2E
    dc.l    esqueleto_2_reacao_04                       ; [04] $25D8E
    dc.l    esqueleto_2_reacao_04                       ; [05] $25D8E
    dc.l    esqueleto_2_reacao_06                       ; [06] $25E2A
    dc.l    esqueleto_2_reacao_06                       ; [07] $25E2A
    dc.l    esqueleto_2_reacao_06                       ; [08] $25E2A
    dc.l    esqueleto_2_reacao_06                       ; [09] $25E2A
    dc.l    esqueleto_2_reacao_06                       ; [10] $25E2A
tabela_de_alcance_dos_golpes_esqueleto_2:            ; 26162
    dc.l    script_26430                                ; [00] $26430
    dc.l    script_26534                                ; [01] $26534
    dc.l    script_265CE                                ; [02] $265CE
    dc.l    script_2662E                                ; [03] $2662E
    dc.l    script_26682                                ; [04] $26682
    dc.l    script_2671C                                ; [05] $2671C
    dc.l    script_26682                                ; [06] $26682
tabela_de_golpes_esqueleto_2:            ; 2617E
    dc.l    esqueleto_2_golpe_0                         ; [00] $25BAC
    dc.l    esqueleto_2_golpe_1                         ; [01] $25BD4
    dc.l    esqueleto_2_golpe_2                         ; [02] $25BE0
    dc.l    esqueleto_2_golpe_3                         ; [03] $25BEC
    dc.l    esqueleto_2_golpe_4                         ; [04] $25BF8
    dc.l    esqueleto_2_golpe_5                         ; [05] $25C04
    dc.l    esqueleto_2_golpe_4                         ; [06] $25BF8
    dc.w    $0005,$0800,$0000,$0010,$0359,$0800,$0000,$0010; 2619A
    dc.w    $0355,$0800,$0000,$0010,$0356,$0800,$0000,$0010; 261AA
    dc.w    $0357,$0800,$0000,$0010,$0358,$0000,$00FF,$0000; 261BA
    dc.w    $0000                                       ; 261CA

script_261CC:                    ; 261CC  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   8  flags 0  dx   -4  dy    2  quadro  780   caixa [4, 4, -2, -2]
    ; dur   8  flags 0  dx    0  dy   -3  quadro  846   caixa [0, 0, 3, 3]
    ; dur   8  flags 0  dx    4  dy    0  quadro  847   caixa [-4, -4, 0, 0]
    ; dur   8  flags 0  dx    0  dy    0  quadro  848   caixa [0, 0, 0, 0]
    ; dur   8  flags 0  dx   -6  dy    0  quadro  849   caixa [6, 6, 0, 0]
    ; dur   8  flags 0  dx   -7  dy   -1  quadro  850   caixa [7, 7, 1, 1]
    dc.b    $08,$00,$FF,$FC,$00,$02,$04,$04,$FE,$FE,$03,$0C
    dc.b    $08,$00,$00,$00,$FF,$FD,$00,$00,$03,$03,$03,$4E
    dc.b    $08,$00,$00,$04,$00,$00,$FC,$FC,$00,$00,$03,$4F
    dc.b    $08,$00,$00,$00,$00,$00,$00,$00,$00,$00,$03,$50
    dc.b    $08,$00,$FF,$FA,$00,$00,$06,$06,$00,$00,$03,$51
    dc.b    $08,$00,$FF,$F9,$FF,$FF,$07,$07,$01,$01,$03,$52
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 26216

script_26220:                    ; 26220  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur  16  flags 1  dx    8  dy    0  quadro  791   caixa [-18, 2, -50, 0]
    dc.b    $10,$01,$00,$08,$00,$00,$EE,$02,$CE,$00,$03,$17
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2622E

script_26238:                    ; 26238  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   5  flags 1  dx    8  dy    0  quadro  791   caixa [-18, 2, -50, 0]
    ; dur   4  flags 1  dx    9  dy    0  quadro  792   caixa [-19, 1, -50, 0]
    ; dur   4  flags 1  dx    8  dy    3  quadro  793   caixa [-18, 2, -53, -3]
    ; dur   5  flags 1  dx    8  dy    7  quadro  794   caixa [-18, 2, -57, -7]
    ; dur   4  flags 1  dx    9  dy    5  quadro  795   caixa [-19, 1, -55, -5]
    ; dur   4  flags 1  dx    8  dy    2  quadro  796   caixa [-18, 2, -52, -2]
    dc.b    $05,$01,$00,$08,$00,$00,$EE,$02,$CE,$00,$03,$17
    dc.b    $04,$01,$00,$09,$00,$00,$ED,$01,$CE,$00,$03,$18
    dc.b    $04,$01,$00,$08,$00,$03,$EE,$02,$CB,$FD,$03,$19
    dc.b    $05,$01,$00,$08,$00,$07,$EE,$02,$C7,$F9,$03,$1A
    dc.b    $04,$01,$00,$09,$00,$05,$ED,$01,$C9,$FB,$03,$1B
    dc.b    $04,$01,$00,$08,$00,$02,$EE,$02,$CC,$FE,$03,$1C
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 26282

script_2628C:                    ; 2628C  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   4  flags 1  dx    8  dy    2  quadro  796   caixa [-18, 2, -52, -2]
    ; dur   4  flags 1  dx    9  dy    5  quadro  795   caixa [-19, 1, -55, -5]
    ; dur   5  flags 1  dx    8  dy    7  quadro  794   caixa [-18, 2, -57, -7]
    ; dur   4  flags 1  dx    8  dy    3  quadro  793   caixa [-18, 2, -53, -3]
    ; dur   4  flags 1  dx    9  dy    0  quadro  792   caixa [-19, 1, -50, 0]
    ; dur   5  flags 1  dx    8  dy    0  quadro  791   caixa [-18, 2, -50, 0]
    dc.b    $04,$01,$00,$08,$00,$02,$EE,$02,$CC,$FE,$03,$1C
    dc.b    $04,$01,$00,$09,$00,$05,$ED,$01,$C9,$FB,$03,$1B
    dc.b    $05,$01,$00,$08,$00,$07,$EE,$02,$C7,$F9,$03,$1A
    dc.b    $04,$01,$00,$08,$00,$03,$EE,$02,$CB,$FD,$03,$19
    dc.b    $04,$01,$00,$09,$00,$00,$ED,$01,$CE,$00,$03,$18
    dc.b    $05,$01,$00,$08,$00,$00,$EE,$02,$CE,$00,$03,$17
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 262D6

script_262E0:                    ; 262E0  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   5  flags 1  dx    0  dy    7  quadro  779   caixa [-10, 10, -57, -7]
    ; dur   4  flags 1  dx    0  dy    2  quadro  774   caixa [-10, 10, -52, -2]
    ; dur   4  flags 1  dx    1  dy    3  quadro  775   caixa [-11, 9, -53, -3]
    ; dur   5  flags 1  dx   -2  dy    6  quadro  776   caixa [-8, 12, -56, -6]
    ; dur   4  flags 1  dx    0  dy    4  quadro  777   caixa [-10, 10, -54, -4]
    ; dur   4  flags 1  dx    1  dy    5  quadro  778   caixa [-11, 9, -55, -5]
    dc.b    $05,$01,$00,$00,$00,$07,$F6,$0A,$C7,$F9,$03,$0B
    dc.b    $04,$01,$00,$00,$00,$02,$F6,$0A,$CC,$FE,$03,$06
    dc.b    $04,$01,$00,$01,$00,$03,$F5,$09,$CB,$FD,$03,$07
    dc.b    $05,$01,$FF,$FE,$00,$06,$F8,$0C,$C8,$FA,$03,$08
    dc.b    $04,$01,$00,$00,$00,$04,$F6,$0A,$CA,$FC,$03,$09
    dc.b    $04,$01,$00,$01,$00,$05,$F5,$09,$C9,$FB,$03,$0A
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2632A

script_26334:                    ; 26334  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   4  flags 1  dx    1  dy    5  quadro  778   caixa [-11, 9, -55, -5]
    ; dur   4  flags 1  dx    0  dy    4  quadro  777   caixa [-10, 10, -54, -4]
    ; dur   5  flags 1  dx   -2  dy    6  quadro  776   caixa [-8, 12, -56, -6]
    ; dur   4  flags 1  dx    1  dy    3  quadro  775   caixa [-11, 9, -53, -3]
    ; dur   4  flags 1  dx    0  dy    2  quadro  774   caixa [-10, 10, -52, -2]
    ; dur   5  flags 1  dx    0  dy    7  quadro  779   caixa [-10, 10, -57, -7]
    dc.b    $04,$01,$00,$01,$00,$05,$F5,$09,$C9,$FB,$03,$0A
    dc.b    $04,$01,$00,$00,$00,$04,$F6,$0A,$CA,$FC,$03,$09
    dc.b    $05,$01,$FF,$FE,$00,$06,$F8,$0C,$C8,$FA,$03,$08
    dc.b    $04,$01,$00,$01,$00,$03,$F5,$09,$CB,$FD,$03,$07
    dc.b    $04,$01,$00,$00,$00,$02,$F6,$0A,$CC,$FE,$03,$06
    dc.b    $05,$01,$00,$00,$00,$07,$F6,$0A,$C7,$F9,$03,$0B
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2637E

script_26388:                    ; 26388  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   3  flags 1  dx    0  dy    0  quadro  797   caixa [-10, 10, -50, 0]
    ; dur   3  flags 1  dx    0  dy    0  quadro  798   caixa [-10, 10, -50, 0]
    ; dur   6  flags 1  dx    0  dy    0  quadro  799   caixa [-10, 10, -50, 0]
    ; dur   3  flags 1  dx    0  dy    0  quadro  800   caixa [-10, 10, -50, 0]
    ; dur   3  flags 1  dx    0  dy    0  quadro  801   caixa [-10, 10, -50, 0]
    ; dur   6  flags 1  dx    0  dy    0  quadro  802   caixa [-10, 10, -50, 0]
    dc.b    $03,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$1D
    dc.b    $03,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$1E
    dc.b    $06,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$1F
    dc.b    $03,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$20
    dc.b    $03,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$21
    dc.b    $06,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$22
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 263D2

script_263DC:                    ; 263DC  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   2  flags 1  dx    0  dy    0  quadro  797   caixa [-10, 10, -50, 0]
    ; dur   2  flags 1  dx    0  dy    0  quadro  798   caixa [-10, 10, -50, 0]
    ; dur   5  flags 1  dx    0  dy    0  quadro  799   caixa [-10, 10, -50, 0]
    ; dur   2  flags 1  dx    0  dy    0  quadro  800   caixa [-10, 10, -50, 0]
    ; dur   2  flags 1  dx    0  dy    0  quadro  801   caixa [-10, 10, -50, 0]
    ; dur   5  flags 1  dx    0  dy    0  quadro  802   caixa [-10, 10, -50, 0]
    dc.b    $02,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$1D
    dc.b    $02,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$1E
    dc.b    $05,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$1F
    dc.b    $02,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$20
    dc.b    $02,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$21
    dc.b    $05,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$22
    dc.w    $FFFF,$0104,$0003,$0030,$C4E0               ; 26426

script_26430:                    ; 26430  script de 12 bytes por passo, 8 passos
    dc.w    8
    ; dur  10  flags 1  dx    4  dy    2  quadro  780   caixa [-14, 6, -52, -2]
    ; dur  12  flags 1  dx    4  dy    2  quadro  780   caixa [-14, 6, -52, -2]
    ; dur   4  flags 1  dx   17  dy    2  quadro  781   caixa [-27, -7, -52, -2]
    ; dur   1  flags 1  dx    1  dy    2  quadro  782   caixa [-11, 9, -52, -2]
    ; dur   3  flags 1  dx    1  dy    2  quadro  782   caixa [-11, 9, -52, -2]
    ; dur   4  flags 1  dx    1  dy    2  quadro  782   caixa [-11, 9, -52, -2]
    ; dur   4  flags 1  dx   17  dy    2  quadro  781   caixa [-27, -7, -52, -2]
    ; dur   2  flags 1  dx    4  dy    2  quadro  780   caixa [-14, 6, -52, -2]
    dc.b    $0A,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$0C
    dc.b    $0C,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$0C
    dc.b    $04,$01,$00,$11,$00,$02,$E5,$F9,$CC,$FE,$03,$0D
    dc.b    $01,$01,$00,$01,$00,$02,$F5,$09,$CC,$FE,$03,$0E
    dc.b    $03,$01,$00,$01,$00,$02,$F5,$09,$CC,$FE,$03,$0E
    dc.b    $04,$01,$00,$01,$00,$02,$F5,$09,$CC,$FE,$03,$0E
    dc.b    $04,$01,$00,$11,$00,$02,$E5,$F9,$CC,$FE,$03,$0D
    dc.b    $02,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$0C
    dc.w    $8000,$0000,$8000,$0000,$835A,$07D8,$835B,$1BEA; 26492
    dc.w    $835B,$1BEA,$8000,$0000,$8000,$0000,$8000,$0000; 264A2
    dc.w    $0104,$0003,$002D,$C4E0                     ; 264B2

script_264BA:                    ; 264BA  script de 12 bytes por passo, 7 passos
    dc.w    7
    ; dur  30  flags 1  dx   -9  dy    2  quadro  783   caixa [-1, 19, -52, -2]
    ; dur  12  flags 1  dx    4  dy    2  quadro  780   caixa [-14, 6, -52, -2]
    ; dur   4  flags 1  dx   17  dy    2  quadro  781   caixa [-27, -7, -52, -2]
    ; dur   1  flags 1  dx    1  dy    2  quadro  782   caixa [-11, 9, -52, -2]
    ; dur   3  flags 1  dx    1  dy    2  quadro  782   caixa [-11, 9, -52, -2]
    ; dur   4  flags 1  dx   -9  dy    2  quadro  783   caixa [-1, 19, -52, -2]
    ; dur   6  flags 1  dx   -9  dy    2  quadro  783   caixa [-1, 19, -52, -2]
    dc.b    $1E,$01,$FF,$F7,$00,$02,$FF,$13,$CC,$FE,$03,$0F
    dc.b    $0C,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$0C
    dc.b    $04,$01,$00,$11,$00,$02,$E5,$F9,$CC,$FE,$03,$0D
    dc.b    $01,$01,$00,$01,$00,$02,$F5,$09,$CC,$FE,$03,$0E
    dc.b    $03,$01,$00,$01,$00,$02,$F5,$09,$CC,$FE,$03,$0E
    dc.b    $04,$01,$FF,$F7,$00,$02,$FF,$13,$CC,$FE,$03,$0F
    dc.b    $06,$01,$FF,$F7,$00,$02,$FF,$13,$CC,$FE,$03,$0F
    dc.w    $8000,$0000,$8000,$0000,$835A,$07D8,$835B,$1BEA; 26510
    dc.w    $835B,$1BEA,$835C,$02E8,$8000,$0000,$0204,$0002; 26520
    dc.w    $0033,$C4E0                                 ; 26530

script_26534:                    ; 26534  script de 12 bytes por passo, 9 passos
    dc.w    9
    ; dur  30  flags 1  dx    4  dy    2  quadro  780   caixa [-14, 6, -52, -2]
    ; dur   4  flags 1  dx    0  dy    2  quadro  784   caixa [-10, 10, -52, -2]
    ; dur   1  flags 1  dx   21  dy    2  quadro  785   caixa [-31, -11, -52, -2]
    ; dur   3  flags 1  dx   21  dy    2  quadro  785   caixa [-31, -11, -52, -2]
    ; dur   4  flags 1  dx    4  dy    2  quadro  786   caixa [-14, 6, -52, -2]
    ; dur   4  flags 1  dx  -12  dy    2  quadro  787   caixa [2, 22, -52, -2]
    ; dur   4  flags 1  dx  -12  dy    2  quadro  788   caixa [2, 22, -52, -2]
    ; dur   4  flags 1  dx    4  dy    2  quadro  780   caixa [-14, 6, -52, -2]
    ; dur   4  flags 1  dx    4  dy    2  quadro  780   caixa [-14, 6, -52, -2]
    dc.b    $1E,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$0C
    dc.b    $04,$01,$00,$00,$00,$02,$F6,$0A,$CC,$FE,$03,$10
    dc.b    $01,$01,$00,$15,$00,$02,$E1,$F5,$CC,$FE,$03,$11
    dc.b    $03,$01,$00,$15,$00,$02,$E1,$F5,$CC,$FE,$03,$11
    dc.b    $04,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$12
    dc.b    $04,$01,$FF,$F4,$00,$02,$02,$16,$CC,$FE,$03,$13
    dc.b    $04,$01,$FF,$F4,$00,$02,$02,$16,$CC,$FE,$03,$14
    dc.b    $04,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$0C
    dc.b    $04,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$0C
    dc.w    $8000,$0000,$835D,$F2E1,$835E,$00EF,$835E,$00EF; 265A2
    dc.w    $835F,$22E1,$8360,$FED8,$8361,$EBD6,$8362,$E8CB; 265B2
    dc.w    $8000,$0000,$0304,$0003,$0026,$C4E0         ; 265C2

script_265CE:                    ; 265CE  script de 12 bytes por passo, 7 passos
    dc.w    7
    ; dur  60  flags 1  dx   -5  dy    2  quadro  823   caixa [-5, 15, -52, -2]
    ; dur   4  flags 1  dx   -5  dy    2  quadro  823   caixa [-5, 15, -52, -2]
    ; dur   2  flags 1  dx    4  dy    2  quadro  824   caixa [-14, 6, -52, -2]
    ; dur   1  flags 1  dx    6  dy    2  quadro  825   caixa [-16, 4, -52, -2]
    ; dur   7  flags 1  dx    6  dy    2  quadro  825   caixa [-16, 4, -52, -2]
    ; dur   4  flags 1  dx    4  dy    2  quadro  824   caixa [-14, 6, -52, -2]
    ; dur   4  flags 1  dx   -5  dy    2  quadro  823   caixa [-5, 15, -52, -2]
    dc.b    $3C,$01,$FF,$FB,$00,$02,$FB,$0F,$CC,$FE,$03,$37
    dc.b    $04,$01,$FF,$FB,$00,$02,$FB,$0F,$CC,$FE,$03,$37
    dc.b    $02,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$38
    dc.b    $01,$01,$00,$06,$00,$02,$F0,$04,$CC,$FE,$03,$39
    dc.b    $07,$01,$00,$06,$00,$02,$F0,$04,$CC,$FE,$03,$39
    dc.b    $04,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$38
    dc.b    $04,$01,$FF,$FB,$00,$02,$FB,$0F,$CC,$FE,$03,$37
    dc.w    $FFFF,$0404,$0002,$0026,$C4E0               ; 26624

script_2662E:                    ; 2662E  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur  60  flags 1  dx   -5  dy    2  quadro  823   caixa [-5, 15, -52, -2]
    ; dur   2  flags 1  dx    4  dy    2  quadro  824   caixa [-14, 6, -52, -2]
    ; dur   1  flags 1  dx    6  dy    2  quadro  825   caixa [-16, 4, -52, -2]
    ; dur   7  flags 1  dx    6  dy    2  quadro  825   caixa [-16, 4, -52, -2]
    ; dur   4  flags 1  dx    4  dy    2  quadro  824   caixa [-14, 6, -52, -2]
    ; dur   4  flags 1  dx   -5  dy    2  quadro  823   caixa [-5, 15, -52, -2]
    dc.b    $3C,$01,$FF,$FB,$00,$02,$FB,$0F,$CC,$FE,$03,$37
    dc.b    $02,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$38
    dc.b    $01,$01,$00,$06,$00,$02,$F0,$04,$CC,$FE,$03,$39
    dc.b    $07,$01,$00,$06,$00,$02,$F0,$04,$CC,$FE,$03,$39
    dc.b    $04,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$38
    dc.b    $04,$01,$FF,$FB,$00,$02,$FB,$0F,$CC,$FE,$03,$37
    dc.w    $FFFF,$0508,$0004,$0034,$C4F0               ; 26678

script_26682:                    ; 26682  script de 12 bytes por passo, 9 passos
    dc.w    9
    ; dur  10  flags 1  dx    4  dy    2  quadro  780   caixa [-14, 6, -52, -2]
    ; dur  12  flags 1  dx   -4  dy    2  quadro  804   caixa [-6, 14, -52, -2]
    ; dur   4  flags 1  dx    0  dy    2  quadro  805   caixa [-10, 10, -52, -2]
    ; dur   4  flags 1  dx   13  dy    2  quadro  806   caixa [-23, -3, -52, -2]
    ; dur   1  flags 1  dx   17  dy    2  quadro  807   caixa [-27, -7, -52, -2]
    ; dur   3  flags 1  dx   17  dy    2  quadro  807   caixa [-27, -7, -52, -2]
    ; dur   4  flags 1  dx   -1  dy    2  quadro  808   caixa [-9, 11, -52, -2]
    ; dur   4  flags 1  dx    4  dy    2  quadro  780   caixa [-14, 6, -52, -2]
    ; dur   4  flags 1  dx    4  dy    2  quadro  780   caixa [-14, 6, -52, -2]
    dc.b    $0A,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$0C
    dc.b    $0C,$01,$FF,$FC,$00,$02,$FA,$0E,$CC,$FE,$03,$24
    dc.b    $04,$01,$00,$00,$00,$02,$F6,$0A,$CC,$FE,$03,$25
    dc.b    $04,$01,$00,$0D,$00,$02,$E9,$FD,$CC,$FE,$03,$26
    dc.b    $01,$01,$00,$11,$00,$02,$E5,$F9,$CC,$FE,$03,$27
    dc.b    $03,$01,$00,$11,$00,$02,$E5,$F9,$CC,$FE,$03,$27
    dc.b    $04,$01,$FF,$FF,$00,$02,$F7,$0B,$CC,$FE,$03,$28
    dc.b    $04,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$0C
    dc.b    $04,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$0C
    dc.w    $8000,$0000,$8000,$0000,$8363,$F3EB,$8364,$FEF4; 266F0
    dc.w    $8365,$13EC,$8365,$13EC,$8366,$13C2,$8367,$EFC8; 26700
    dc.w    $8000,$0000,$0508,$0004,$0028,$C4F0         ; 26710

script_2671C:                    ; 2671C  script de 12 bytes por passo, 8 passos
    dc.w    8
    ; dur  10  flags 1  dx    8  dy    0  quadro  791   caixa [-18, 2, -50, 0]
    ; dur   4  flags 1  dx    1  dy   -1  quadro  826   caixa [-11, 9, -49, 1]
    ; dur   4  flags 1  dx    3  dy   -1  quadro  827   caixa [-13, 7, -49, 1]
    ; dur   4  flags 1  dx    6  dy   -1  quadro  828   caixa [-16, 4, -49, 1]
    ; dur   1  flags 1  dx    7  dy   -1  quadro  829   caixa [-17, 3, -49, 1]
    ; dur  15  flags 1  dx    7  dy   -1  quadro  829   caixa [-17, 3, -49, 1]
    ; dur   8  flags 1  dx    6  dy   -1  quadro  828   caixa [-16, 4, -49, 1]
    ; dur   8  flags 1  dx    3  dy   -1  quadro  827   caixa [-13, 7, -49, 1]
    dc.b    $0A,$01,$00,$08,$00,$00,$EE,$02,$CE,$00,$03,$17
    dc.b    $04,$01,$00,$01,$FF,$FF,$F5,$09,$CF,$01,$03,$3A
    dc.b    $04,$01,$00,$03,$FF,$FF,$F3,$07,$CF,$01,$03,$3B
    dc.b    $04,$01,$00,$06,$FF,$FF,$F0,$04,$CF,$01,$03,$3C
    dc.b    $01,$01,$00,$07,$FF,$FF,$EF,$03,$CF,$01,$03,$3D
    dc.b    $0F,$01,$00,$07,$FF,$FF,$EF,$03,$CF,$01,$03,$3D
    dc.b    $08,$01,$00,$06,$FF,$FF,$F0,$04,$CF,$01,$03,$3C
    dc.b    $08,$01,$00,$03,$FF,$FF,$F3,$07,$CF,$01,$03,$3B
    dc.w    $FFFF,$0510,$0006,$F820,$CEEC               ; 2677E

script_26788:                    ; 26788  script de 12 bytes por passo, 11 passos
    dc.w    11
    ; dur  10  flags 1  dx    4  dy    2  quadro  780   caixa [-14, 6, -52, -2]
    ; dur   4  flags 0  dx   -4  dy    2  quadro  780   caixa [-6, 14, -52, -2]
    ; dur   4  flags 0  dx    2  dy    2  quadro  835   caixa [-12, 8, -52, -2]
    ; dur   4  flags 0  dx    2  dy    1  quadro  836   caixa [-12, 8, -51, -1]
    ; dur   4  flags 0  dx   14  dy    1  quadro  837   caixa [-24, -4, -51, -1]
    ; dur   4  flags 0  dx   22  dy    0  quadro  838   caixa [-32, -12, -50, 0]
    ; dur   1  flags 0  dx   38  dy    0  quadro  839   caixa [-48, -28, -50, 0]
    ; dur   5  flags 0  dx   38  dy    0  quadro  839   caixa [-48, -28, -50, 0]
    ; dur   8  flags 0  dx   38  dy    0  quadro  839   caixa [-48, -28, -50, 0]
    ; dur   8  flags 0  dx   24  dy   -1  quadro  840   caixa [-34, -14, -49, 1]
    ; dur   8  flags 0  dx   14  dy   -1  quadro  841   caixa [-24, -4, -49, 1]
    dc.b    $0A,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$0C
    dc.b    $04,$00,$FF,$FC,$00,$02,$FA,$0E,$CC,$FE,$03,$0C
    dc.b    $04,$00,$00,$02,$00,$02,$F4,$08,$CC,$FE,$03,$43
    dc.b    $04,$00,$00,$02,$00,$01,$F4,$08,$CD,$FF,$03,$44
    dc.b    $04,$00,$00,$0E,$00,$01,$E8,$FC,$CD,$FF,$03,$45
    dc.b    $04,$00,$00,$16,$00,$00,$E0,$F4,$CE,$00,$03,$46
    dc.b    $01,$00,$00,$26,$00,$00,$D0,$E4,$CE,$00,$03,$47
    dc.b    $05,$00,$00,$26,$00,$00,$D0,$E4,$CE,$00,$03,$47
    dc.b    $08,$00,$00,$26,$00,$00,$D0,$E4,$CE,$00,$03,$47
    dc.b    $08,$00,$00,$18,$FF,$FF,$DE,$F2,$CF,$01,$03,$48
    dc.b    $08,$00,$00,$0E,$FF,$FF,$E8,$FC,$CF,$01,$03,$49
    dc.w    $8000,$0000,$0000,$0000,$030C,$FA00,$0343,$FE00; 2680E
    dc.w    $0344,$F500,$0345,$F4FF,$0346,$F000,$0346,$F000; 2681E
    dc.w    $0000,$0000,$0000,$0000,$0000,$0000,$0508,$0000; 2682E
    dc.w    $0010,$D0F0                                 ; 2683E

script_26842:                    ; 26842  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur   8  flags 1  dx    0  dy    0  quadro  803   caixa [-10, 10, -50, 0]
    dc.b    $08,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$23
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 26850

script_2685A:                    ; 2685A  script de 12 bytes por passo, 5 passos
    dc.w    5
    ; dur   8  flags 1  dx    4  dy    0  quadro  809   caixa [-14, 6, -50, 0]
    ; dur   4  flags 1  dx    4  dy    0  quadro  810   caixa [-14, 6, -50, 0]
    ; dur  60  flags 1  dx    0  dy    0  quadro  811   caixa [-10, 10, -50, 0]
    ; dur  60  flags 1  dx    8  dy    0  quadro  812   caixa [-18, 2, -50, 0]
    ; dur   8  flags 1  dx    4  dy    0  quadro  809   caixa [-14, 6, -50, 0]
    dc.b    $08,$01,$00,$04,$00,$00,$F2,$06,$CE,$00,$03,$29
    dc.b    $04,$01,$00,$04,$00,$00,$F2,$06,$CE,$00,$03,$2A
    dc.b    $3C,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$2B
    dc.b    $3C,$01,$00,$08,$00,$00,$EE,$02,$CE,$00,$03,$2C
    dc.b    $08,$01,$00,$04,$00,$00,$F2,$06,$CE,$00,$03,$29
    dc.w    $FFFF,$0508,$0004,$002C,$C8F8               ; 26898

script_268A2:                    ; 268A2  script de 12 bytes por passo, 7 passos
    dc.w    7
    ; dur   8  flags 1  dx    4  dy    0  quadro  809   caixa [-14, 6, -50, 0]
    ; dur   4  flags 1  dx    4  dy    0  quadro  810   caixa [-14, 6, -50, 0]
    ; dur  16  flags 1  dx    0  dy    0  quadro  811   caixa [-10, 10, -50, 0]
    ; dur   4  flags 1  dx    8  dy    0  quadro  812   caixa [-18, 2, -50, 0]
    ; dur   4  flags 1  dx   16  dy    0  quadro  813   caixa [-26, -6, -50, 0]
    ; dur 255  flags 1  dx   16  dy    0  quadro  813   caixa [-26, -6, -50, 0]
    ; dur 255  flags 1  dx   16  dy    0  quadro  813   caixa [-26, -6, -50, 0]
    dc.b    $08,$01,$00,$04,$00,$00,$F2,$06,$CE,$00,$03,$29
    dc.b    $04,$01,$00,$04,$00,$00,$F2,$06,$CE,$00,$03,$2A
    dc.b    $10,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$2B
    dc.b    $04,$01,$00,$08,$00,$00,$EE,$02,$CE,$00,$03,$2C
    dc.b    $04,$01,$00,$10,$00,$00,$E6,$FA,$CE,$00,$03,$2D
    dc.b    $FF,$01,$00,$10,$00,$00,$E6,$FA,$CE,$00,$03,$2D
    dc.b    $FF,$01,$00,$10,$00,$00,$E6,$FA,$CE,$00,$03,$2D
    dc.w    $8000,$0000,$8000,$0000,$8000,$0000,$8315,$EFC3; 268F8
    dc.w    $8316,$08F2,$8000,$0000,$8000,$0000,$0510,$0005; 26908
    dc.w    $0014,$F000                                 ; 26918

script_2691C:                    ; 2691C  script de 12 bytes por passo, 7 passos
    dc.w    7
    ; dur   8  flags 1  dx    4  dy    0  quadro  809   caixa [-14, 6, -50, 0]
    ; dur   4  flags 1  dx    4  dy    0  quadro  810   caixa [-14, 6, -50, 0]
    ; dur  16  flags 1  dx    0  dy    0  quadro  811   caixa [-10, 10, -50, 0]
    ; dur   4  flags 1  dx    8  dy    0  quadro  812   caixa [-18, 2, -50, 0]
    ; dur   4  flags 1  dx   16  dy    0  quadro  813   caixa [-26, -6, -50, 0]
    ; dur 255  flags 1  dx    4  dy    0  quadro  814   caixa [-14, 6, -50, 0]
    ; dur 255  flags 1  dx    4  dy    0  quadro  814   caixa [-14, 6, -50, 0]
    dc.b    $08,$01,$00,$04,$00,$00,$F2,$06,$CE,$00,$03,$29
    dc.b    $04,$01,$00,$04,$00,$00,$F2,$06,$CE,$00,$03,$2A
    dc.b    $10,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$2B
    dc.b    $04,$01,$00,$08,$00,$00,$EE,$02,$CE,$00,$03,$2C
    dc.b    $04,$01,$00,$10,$00,$00,$E6,$FA,$CE,$00,$03,$2D
    dc.b    $FF,$01,$00,$04,$00,$00,$F2,$06,$CE,$00,$03,$2E
    dc.b    $FF,$01,$00,$04,$00,$00,$F2,$06,$CE,$00,$03,$2E
    dc.w    $8000,$0000,$8000,$0000,$8000,$0000,$8315,$EFC3; 26972
    dc.w    $8316,$08F2,$8000,$0000,$8000,$0000,$0000,$00FF; 26982
    dc.w    $0000,$0000                                 ; 26992

script_26996:                    ; 26996  script de 12 bytes por passo, 2 passos
    dc.w    2
    ; dur  60  flags 1  dx    4  dy    0  quadro  817   caixa [-14, 6, -50, 0]
    ; dur  16  flags 1  dx   -8  dy    0  quadro  816   caixa [-2, 18, -50, 0]
    dc.b    $3C,$01,$00,$04,$00,$00,$F2,$06,$CE,$00,$03,$31
    dc.b    $10,$01,$FF,$F8,$00,$00,$FE,$12,$CE,$00,$03,$30
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 269B0

script_269BA:                    ; 269BA  script de 12 bytes por passo, 3 passos
    dc.w    3
    ; dur  60  flags 1  dx    4  dy    0  quadro  818   caixa [-14, 6, -40, 0]
    ; dur  16  flags 1  dx   -8  dy    0  quadro  816   caixa [-2, 18, -50, 0]
    ; dur   6  flags 1  dx    4  dy    0  quadro  817   caixa [-14, 6, -50, 0]
    dc.b    $3C,$01,$00,$04,$00,$00,$F2,$06,$D8,$00,$03,$32
    dc.b    $10,$01,$FF,$F8,$00,$00,$FE,$12,$CE,$00,$03,$30
    dc.b    $06,$01,$00,$04,$00,$00,$F2,$06,$CE,$00,$03,$31
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 269E0

script_269EA:                    ; 269EA  script de 12 bytes por passo, 2 passos
    dc.w    2
    ; dur  60  flags 1  dx    4  dy    0  quadro  818   caixa [-14, 6, -40, 0]
    ; dur  16  flags 1  dx    4  dy    0  quadro  819   caixa [-14, 6, -40, 0]
    dc.b    $3C,$01,$00,$04,$00,$00,$F2,$06,$D8,$00,$03,$32
    dc.b    $10,$01,$00,$04,$00,$00,$F2,$06,$D8,$00,$03,$33
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 26A04

script_26A0E:                    ; 26A0E  script de 12 bytes por passo, 5 passos
    dc.w    5
    ; dur   8  flags 1  dx    0  dy   12  quadro  820   caixa [-10, 10, -62, -12]
    ; dur   8  flags 1  dx   -8  dy    0  quadro  816   caixa [-2, 18, -50, 0]
    ; dur  16  flags 1  dx    0  dy    0  quadro  851   caixa [-10, 10, -50, 0]
    ; dur 255  flags 1  dx  -10  dy    0  quadro  852   caixa [0, 20, -50, 0]
    ; dur 255  flags 1  dx  -10  dy    0  quadro  852   caixa [0, 20, -50, 0]
    dc.b    $08,$01,$00,$00,$00,$0C,$F6,$0A,$C2,$F4,$03,$34
    dc.b    $08,$01,$FF,$F8,$00,$00,$FE,$12,$CE,$00,$03,$30
    dc.b    $10,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$53
    dc.b    $FF,$01,$FF,$F6,$00,$00,$00,$14,$CE,$00,$03,$54
    dc.b    $FF,$01,$FF,$F6,$00,$00,$00,$14,$CE,$00,$03,$54
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 26A4C

script_26A56:                    ; 26A56  script de 12 bytes por passo, 7 passos
    dc.w    7
    ; dur  12  flags 1  dx  -36  dy    0  quadro  818   caixa [26, 46, -40, 0]
    ; dur  12  flags 0  dx    0  dy  -16  quadro  842   caixa [0, 0, 16, 16]
    ; dur  24  flags 0  dx   10  dy  -18  quadro  843   caixa [-10, -10, 18, 18]
    ; dur   8  flags 0  dx   -2  dy  -10  quadro  844   caixa [2, 2, 10, 10]
    ; dur   1  flags 0  dx  -32  dy  -48  quadro  845   caixa [32, 32, 48, 48]
    ; dur 255  flags 0  dx   10  dy    0  quadro  845   caixa [-10, -10, 0, 0]
    ; dur 255  flags 0  dx   10  dy    0  quadro  845   caixa [-10, -10, 0, 0]
    dc.b    $0C,$01,$FF,$DC,$00,$00,$1A,$2E,$D8,$00,$03,$32
    dc.b    $0C,$00,$00,$00,$FF,$F0,$00,$00,$10,$10,$03,$4A
    dc.b    $18,$00,$00,$0A,$FF,$EE,$F6,$F6,$12,$12,$03,$4B
    dc.b    $08,$00,$FF,$FE,$FF,$F6,$02,$02,$0A,$0A,$03,$4C
    dc.b    $01,$00,$FF,$E0,$FF,$D0,$20,$20,$30,$30,$03,$4D
    dc.b    $FF,$00,$00,$0A,$00,$00,$F6,$F6,$00,$00,$03,$4D
    dc.b    $FF,$00,$00,$0A,$00,$00,$F6,$F6,$00,$00,$03,$4D
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 26AAC

script_26AB6:                    ; 26AB6  script de 12 bytes por passo, 3 passos
    dc.w    3
    ; dur  16  flags 1  dx    0  dy    2  quadro  822   caixa [0, 0, -2, -2]
    ; dur  60  flags 1  dx  -24  dy   12  quadro  820   caixa [14, 34, -62, -12]
    ; dur  16  flags 1  dx  -17  dy    6  quadro  821   caixa [17, 17, -6, -6]
    dc.b    $10,$01,$00,$00,$00,$02,$00,$00,$FE,$FE,$03,$36
    dc.b    $3C,$01,$FF,$E8,$00,$0C,$0E,$22,$C2,$F4,$03,$34
    dc.b    $10,$01,$FF,$EF,$00,$06,$11,$11,$FA,$FA,$03,$35
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 26ADC

script_26AE6:                    ; 26AE6  script de 12 bytes por passo, 2 passos
    dc.w    2
    ; dur   1  flags 1  dx    0  dy   12  quadro  820   caixa [-10, 10, -62, -12]
    ; dur   1  flags 1  dx    0  dy   12  quadro  820   caixa [-10, 10, -62, -12]
    dc.b    $01,$01,$00,$00,$00,$0C,$F6,$0A,$C2,$F4,$03,$34
    dc.b    $01,$01,$00,$00,$00,$0C,$F6,$0A,$C2,$F4,$03,$34
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 26B00

script_26B0A:                    ; 26B0A  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur  60  flags 1  dx    0  dy   12  quadro  820   caixa [-10, 10, -62, -12]
    dc.b    $3C,$01,$00,$00,$00,$0C,$F6,$0A,$C2,$F4,$03,$34
    dc.w    $FFFF,$4E71,$4E71                           ; 26B18

; --------------------------------------------------------------------------------
sub_26B1E:
    move.b  #$10, $70(a6)                           ; 26B1E  1d7c00100070  energia
    move.b  #$73, $b(a6)                            ; 26B24  1d7c0073000b  paleta
    bsr.b   sub_26B46                               ; 26B2A  611a
    move.b  #$3c, $5c(a6)                           ; 26B2C  1d7c003c005c
    move.b  $a(a6), $5d(a6)                         ; 26B32  1d6e000a005d
    jsr     sub_0C174                               ; 26B38  4eb90000c174
    moveq   #$0, d0                                 ; 26B3E  7000
    jmp     cria_arma                               ; 26B40  4ef90000aeb0

; --------------------------------------------------------------------------------
sub_26B46:
    tst.w   $74(a6)                                 ; 26B46  4a6e0074  parametro_de_aparicao
    bne.b   loc_26B52                               ; 26B4A  6606
    move.w  #$1, $74(a6)                            ; 26B4C  3d7c00010074  parametro_de_aparicao
loc_26B52:
    lea.l   $26b86(pc), a0                          ; 26B52  41fa0032  esqueleto_de_reforco
    move.l  a0, $2(a6)                              ; 26B56  2d480002  manipulador
    lea.l   $2792a(pc), a0                          ; 26B5A  41fa0dce  script_2792A
    move.l  a0, $28(a6)                             ; 26B5E  2d480028  script
    move.w  #$f808, $52(a6)                         ; 26B62  3d7cf8080052
    move.b  #$1, $24(a6)                            ; 26B68  1d7c00010024  duracao_do_passo
    move.b  #$ff, $71(a6)                           ; 26B6E  1d7c00ff0071
    move.b  #$3f, $73(a6)                           ; 26B74  1d7c003f0073  golpes_que_da
    move.b  #$7f, $72(a6)                           ; 26B7A  1d7c007f0072  golpes_que_recebe
    jmp     aloca_paleta                            ; 26B80  4ef900003f6e

; --------------------------------------------------------------------------------
; Manipulador de objeto.
esqueleto_de_reforco:
    tst.b   $ec9f.w                                 ; 26B86  4a38ec9f  magia_em_curso
    beq.b   loc_26BA8                               ; 26B8A  671c
    cmpi.b  #$e, $22(a6)                            ; 26B8C  0c2e000e0022  estado
    beq.b   loc_26BA2                               ; 26B92  670e
    cmpi.b  #$f, $22(a6)                            ; 26B94  0c2e000f0022  estado
    beq.b   loc_26BA2                               ; 26B9A  6706
    jmp     sub_0A8A0                               ; 26B9C  4ef90000a8a0
loc_26BA2:
    jmp     desenha_base_centro                     ; 26BA2  4ef9000041fa
loc_26BA8:
    tst.b   $64(a6)                                 ; 26BA8  4a2e0064  espera
    beq.b   loc_26BCA                               ; 26BAC  671c
    subq.b  #$1, $64(a6)                            ; 26BAE  532e0064  espera
    move.b  $58(a6), d0                             ; 26BB2  102e0058  colisao
    andi.b  #$c0, d0                                ; 26BB6  020000c0
    bne.b   loc_26BCA                               ; 26BBA  660e
    cmpi.b  #$8, $64(a6)                            ; 26BBC  0c2e00080064  espera
    bcs.b   loc_26BCA                               ; 26BC2  6506
    move.b  #$7, $64(a6)                            ; 26BC4  1d7c00070064  espera
loc_26BCA:
    jsr     restaura_posicao                        ; 26BCA  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    move.b  $5d(a6), $a(a6)                         ; 26BD0  1d6e005d000a
    jsr     ia_sorteia_temperamento                 ; 26BD6  4eb900018c76  A cada 128 quadros troca +$3D.
    bclr.b  #$7, $d(a6)                             ; 26BDC  08ae0007000d
    tst.b   $79(a6)                                 ; 26BE2  4a2e0079  golpe_recebido
    beq.b   loc_26BFE                               ; 26BE6  6716
    lea.l   $27840(pc), a0                          ; 26BE8  41fa0c56  tabela_de_reacoes_esqueleto_3
    moveq   #$0, d0                                 ; 26BEC  7000
    move.b  $79(a6), d0                             ; 26BEE  102e0079  golpe_recebido
    subq.w  #$1, d0                                 ; 26BF2  5340
    add.w   d0, d0                                  ; 26BF4  d040
    add.w   d0, d0                                  ; 26BF6  d040
    movea.l (a0, d0.w), a0                          ; 26BF8  20700000
    jsr     (a0)                                    ; 26BFC  4e90
loc_26BFE:
    btst.b  #$3, $0(a6)                             ; 26BFE  082e00030000  flags
    bne.b   loc_26C2A                               ; 26C04  6624
    cmpi.b  #$e, $22(a6)                            ; 26C06  0c2e000e0022  estado
    beq.b   loc_26C2A                               ; 26C0C  671c
    cmpi.b  #$f, $22(a6)                            ; 26C0E  0c2e000f0022  estado
    beq.b   loc_26C2A                               ; 26C14  6714
    cmpi.w  #$1500, $54(a6)                         ; 26C16  0c6e15000054  altura_do_chao
    bcs.b   loc_26C2A                               ; 26C1C  650c
    cmpi.w  #$1400, $18(a6)                         ; 26C1E  0c6e14000018  y
    bcs.b   loc_26C2A                               ; 26C24  6504
    bsr.w   sub_2763E                               ; 26C26  61000a16
loc_26C2A:
    moveq   #$0, d6                                 ; 26C2A  7c00
    moveq   #$0, d7                                 ; 26C2C  7e00
    movea.w $38(a6), a4                             ; 26C2E  386e0038  registro_de_ia
    lea.l   $277d4(pc), a0                          ; 26C32  41fa0ba0  tabela_de_estados_esqueleto_3
    moveq   #$0, d0                                 ; 26C36  7000
    move.b  $22(a6), d0                             ; 26C38  102e0022  estado
    add.w   d0, d0                                  ; 26C3C  d040
    add.w   d0, d0                                  ; 26C3E  d040
    movea.l (a0, d0.w), a0                          ; 26C40  20700000
    jmp     (a0)                                    ; 26C44  4ed0
loc_26C46:
    move.b  #$0, $22(a6)                            ; 26C46  1d7c00000022  estado
    lea.l   $2792a(pc), a0                          ; 26C4C  41fa0cdc  script_2792A
    move.l  a0, $28(a6)                             ; 26C50  2d480028  script
    andi.b  #$1, $23(a6)                            ; 26C54  022e00010023  passo_do_script
    move.b  #$1, $24(a6)                            ; 26C5A  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 26C60  7000
    move.w  d0, $40(a6)                             ; 26C62  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 26C66  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 26C6A  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 26C6E  3d40004a  alvo_vel_z

; --------------------------------------------------------------------------------
esqueleto_3_estado_00_parado:
    tst.w   $74(a6)                                 ; 26C72  4a6e0074  parametro_de_aparicao
    beq.b   loc_26C9E                               ; 26C76  6726
    cmpi.w  #$1000, $74(a6)                         ; 26C78  0c6e10000074  parametro_de_aparicao
    bcs.b   loc_26C92                               ; 26C7E  6512
    move.w  $74(a6), d0                             ; 26C80  302e0074  parametro_de_aparicao
    andi.w  #$f, d0                                 ; 26C84  0240000f
    cmp.w   $ed5a.w, d0                             ; 26C88  b078ed5a  inimigos_vivos
    bcc.b   loc_26C9A                               ; 26C8C  640c
    bra.w   loc_27728                               ; 26C8E  60000a98
loc_26C92:
    subq.w  #$1, $74(a6)                            ; 26C92  536e0074  parametro_de_aparicao
    bra.w   loc_27728                               ; 26C96  60000a90
loc_26C9A:
    clr.w   $74(a6)                                 ; 26C9A  426e0074  parametro_de_aparicao
loc_26C9E:
    tst.b   $5c(a6)                                 ; 26C9E  4a2e005c
    beq.b   loc_26CBC                               ; 26CA2  6718
    subq.b  #$1, $5c(a6)                            ; 26CA4  532e005c
    btst.b  #$0, $5c(a6)                            ; 26CA8  082e0000005c
    bne.w   loc_27728                               ; 26CAE  66000a78
    move.b  #$3f, $a(a6)                            ; 26CB2  1d7c003f000a
    bra.w   loc_27728                               ; 26CB8  60000a6e
loc_26CBC:
    bsr.w   esqueleto_3_estado_26_sem_uso           ; 26CBC  610005c0
    tst.w   d3                                      ; 26CC0  4a43
    bpl.w   loc_272B0                               ; 26CC2  6a0005ec
    tst.b   $1(a4)                                  ; 26CC6  4a2c0001
    beq.w   loc_27728                               ; 26CCA  67000a5c
loc_26CCE:
    move.b  #$1, $22(a6)                            ; 26CCE  1d7c00010022  estado
    clr.b   $23(a6)                                 ; 26CD4  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 26CD8  1d7c00010024  duracao_do_passo
    move.w  #$1000, d0                              ; 26CDE  303c1000
    move.w  d0, $42(a6)                             ; 26CE2  3d400042  acel_x
    move.w  d0, $48(a6)                             ; 26CE6  3d400048  acel_z

; --------------------------------------------------------------------------------
esqueleto_3_estado_01_perseguindo:
    bsr.w   esqueleto_3_estado_26_sem_uso           ; 26CEA  61000592
    tst.w   d3                                      ; 26CEE  4a43
    bpl.w   loc_272B0                               ; 26CF0  6a0005be
    tst.b   $1(a4)                                  ; 26CF4  4a2c0001
    beq.w   loc_26C46                               ; 26CF8  6700ff4c
    cmpi.b  #$1, $24(a6)                            ; 26CFC  0c2e00010024  duracao_do_passo
    beq.b   loc_26D1C                               ; 26D02  6718
    cmpi.b  #$5, $24(a6)                            ; 26D04  0c2e00050024  duracao_do_passo
    bcs.w   loc_27728                               ; 26D0A  65000a1c
    moveq   #$0, d0                                 ; 26D0E  7000
    move.w  d0, $44(a6)                             ; 26D10  3d400044  alvo_vel_x
    move.w  d0, $4a(a6)                             ; 26D14  3d40004a  alvo_vel_z
    bra.w   loc_27728                               ; 26D18  60000a0e
loc_26D1C:
    move.b  $8(a6), d0                              ; 26D1C  102e0008  numero_do_slot
    lea.l   $c000.w, a5                             ; 26D20  4bf8c000  objetos
    move.w  #$ffd8, d7                              ; 26D24  3e3cffd8
    cmp.b   $ed5c.w, d0                             ; 26D28  b038ed5c  vaga_p1_esquerda
    beq.w   loc_26DE0                               ; 26D2C  670000b2
    move.w  #$28, d7                                ; 26D30  3e3c0028
    cmp.b   $ed5d.w, d0                             ; 26D34  b038ed5d  vaga_p1_direita
    beq.w   loc_26DE0                               ; 26D38  670000a6
    lea.l   $c200.w, a5                             ; 26D3C  4bf8c200  objeto_jogador2
    move.w  #$ffd8, d7                              ; 26D40  3e3cffd8
    cmp.b   $ed5e.w, d0                             ; 26D44  b038ed5e  vaga_p2_esquerda
    beq.w   loc_26DE0                               ; 26D48  67000096
    move.w  #$28, d7                                ; 26D4C  3e3c0028
    cmp.b   $ed5f.w, d0                             ; 26D50  b038ed5f  vaga_p2_direita
    beq.w   loc_26DE0                               ; 26D54  6700008a
    moveq   #$0, d7                                 ; 26D58  7e00
    move.w  #$2, d0                                 ; 26D5A  303c0002
    move.w  #$6, d3                                 ; 26D5E  363c0006
    lea.l   $ed5c.w, a0                             ; 26D62  41f8ed5c  vaga_p1_esquerda
    lea.l   $c200.w, a3                             ; 26D66  47f8c200  objeto_jogador2
    lea.l   $c000.w, a5                             ; 26D6A  4bf8c000  objetos
    cmpi.b  #$2, $1(a4)                             ; 26D6E  0c2c00020001
    beq.b   loc_26D8A                               ; 26D74  6714
    move.w  #$6, d0                                 ; 26D76  303c0006
    move.w  #$2, d3                                 ; 26D7A  363c0002
    lea.l   $ed5e.w, a0                             ; 26D7E  41f8ed5e  vaga_p2_esquerda
    lea.l   $c000.w, a3                             ; 26D82  47f8c000  objetos
    lea.l   $c200.w, a5                             ; 26D86  4bf8c200  objeto_jogador2
loc_26D8A:
    tst.w   (a4, d0.w)                              ; 26D8A  4a740000
    bmi.b   loc_26D98                               ; 26D8E  6b08
    tst.b   (a0)+                                   ; 26D90  4a18
    beq.b   loc_26DE0                               ; 26D92  674c
    tst.b   (a0)+                                   ; 26D94  4a18
    beq.b   loc_26DE0                               ; 26D96  6748
loc_26D98:
    movea.l a3, a5                                  ; 26D98  2a4b
    move.w  $2c(a5), d1                             ; 26D9A  322d002c
    sub.w   $2c(a6), d1                             ; 26D9E  926e002c  x_base
    move.w  $30(a5), d2                             ; 26DA2  342d0030
    sub.w   $30(a6), d2                             ; 26DA6  946e0030  z_base
    move.l  (a4, d3.w), d0                          ; 26DAA  20343000
    lea.l   $277c4(pc), a1                          ; 26DAE  43fa0a14
    moveq   #$0, d3                                 ; 26DB2  7600
    move.b  $3d(a6), d3                             ; 26DB4  162e003d  temperamento
    add.w   d3, d3                                  ; 26DB8  d643
    add.b   $8(a6), d3                              ; 26DBA  d62e0008  numero_do_slot
    andi.w  #$e, d3                                 ; 26DBE  0243000e
    move.w  (a1, d3.w), d3                          ; 26DC2  36313000
    sub.l   d0, d3                                  ; 26DC6  9680
    bcs.b   loc_26E3A                               ; 26DC8  6570
    neg.w   d1                                      ; 26DCA  4441
    neg.w   d2                                      ; 26DCC  4442
    cmpi.w  #$200, d3                               ; 26DCE  0c430200
    bcc.b   loc_26E3A                               ; 26DD2  6466
    clr.w   $44(a6)                                 ; 26DD4  426e0044  alvo_vel_x
    clr.w   $4a(a6)                                 ; 26DD8  426e004a  alvo_vel_z
    bra.w   loc_26EF6                               ; 26DDC  60000118
loc_26DE0:
    move.w  $2c(a5), d1                             ; 26DE0  322d002c
    add.w   d7, d1                                  ; 26DE4  d247
    sub.w   $2c(a6), d1                             ; 26DE6  926e002c  x_base
    move.w  $30(a5), d2                             ; 26DEA  342d0030
    tst.w   d7                                      ; 26DEE  4a47
    bne.b   loc_26DF4                               ; 26DF0  6602
    addq.w  #$1, d2                                 ; 26DF2  5242
loc_26DF4:
    sub.w   $30(a6), d2                             ; 26DF4  946e0030  z_base
    move.w  d2, d3                                  ; 26DF8  3602
    bpl.b   loc_26DFE                               ; 26DFA  6a02
    neg.w   d3                                      ; 26DFC  4443
loc_26DFE:
    cmpi.w  #$3, d3                                 ; 26DFE  0c430003
    bcc.b   loc_26E3A                               ; 26E02  6436
    tst.w   d7                                      ; 26E04  4a47
    beq.b   loc_26E3A                               ; 26E06  6732
    bpl.b   loc_26E10                               ; 26E08  6a06
    move.w  d1, d3                                  ; 26E0A  3601
    bmi.b   loc_26E3A                               ; 26E0C  6b2c
    bra.b   loc_26E16                               ; 26E0E  6006
loc_26E10:
    move.w  d1, d3                                  ; 26E10  3601
    bpl.b   loc_26E3A                               ; 26E12  6a26
    neg.w   d3                                      ; 26E14  4443
loc_26E16:
    cmpi.w  #$50, d3                                ; 26E16  0c430050
    bcs.b   loc_26E3A                               ; 26E1A  651e
    tst.b   $64(a6)                                 ; 26E1C  4a2e0064  espera
    bne.b   loc_26E3A                               ; 26E20  6618
    move.w  $ed32.w, d4                             ; 26E22  3838ed32  camera_x
    addi.w  #$a0, d4                                ; 26E26  064400a0
    sub.w   $2c(a6), d4                             ; 26E2A  986e002c  x_base
    bpl.b   loc_26E32                               ; 26E2E  6a02
    neg.w   d4                                      ; 26E30  4444
loc_26E32:
    cmpi.w  #$80, d4                                ; 26E32  0c440080
    bcs.w   loc_26FD2                               ; 26E36  6500019a
loc_26E3A:
    moveq   #$0, d6                                 ; 26E3A  7c00
    tst.w   d7                                      ; 26E3C  4a47
    bmi.b   loc_26E46                               ; 26E3E  6b06
    bne.b   loc_26E52                               ; 26E40  6610
    tst.w   d1                                      ; 26E42  4a41
    bpl.b   loc_26E52                               ; 26E44  6a0c
loc_26E46:
    bsr.b   sub_26E64                               ; 26E46  611c
    tst.w   d0                                      ; 26E48  4a40
    bmi.w   loc_26FBC                               ; 26E4A  6b000170
    bra.w   loc_26EF6                               ; 26E4E  600000a6
loc_26E52:
    neg.w   d1                                      ; 26E52  4441
    bsr.b   sub_26E64                               ; 26E54  610e
    tst.w   d0                                      ; 26E56  4a40
    bmi.w   loc_26FBC                               ; 26E58  6b000162
    neg.w   $44(a6)                                 ; 26E5C  446e0044  alvo_vel_x
    bra.w   loc_26EF6                               ; 26E60  60000094

; --------------------------------------------------------------------------------
sub_26E64:
    tst.w   d1                                      ; 26E64  4a41
    bpl.b   sub_26EAE                               ; 26E66  6a46
    tst.b   $64(a6)                                 ; 26E68  4a2e0064  espera
    beq.b   loc_26E78                               ; 26E6C  670a
    bsr.w   sub_26EAE                               ; 26E6E  6100003e
    neg.w   $44(a6)                                 ; 26E72  446e0044  alvo_vel_x
    rts                                             ; 26E76  4e75
loc_26E78:
    neg.w   d1                                      ; 26E78  4441
    cmpi.w  #$10, d1                                ; 26E7A  0c410010
    bcc.b   loc_26E8E                               ; 26E7E  640e
    tst.w   d7                                      ; 26E80  4a47
    beq.b   loc_26E8E                               ; 26E82  670a
    tst.w   d2                                      ; 26E84  4a42
    beq.b   sub_26EAE                               ; 26E86  6726
    bset.b  #$1, d6                                 ; 26E88  08c60001
    bra.b   loc_26EB2                               ; 26E8C  6024
loc_26E8E:
    bset.b  #$1, d6                                 ; 26E8E  08c60001
    move.w  d2, d3                                  ; 26E92  3602
    bpl.b   loc_26E98                               ; 26E94  6a02
    neg.w   d3                                      ; 26E96  4443
loc_26E98:
    tst.b   d7                                      ; 26E98  4a07
    beq.b   loc_26EB2                               ; 26E9A  6716
    cmpi.w  #$10, d3                                ; 26E9C  0c430010
    bcs.b   loc_26EAA                               ; 26EA0  6508
    cmpi.w  #$80, d1                                ; 26EA2  0c410080
    bcc.b   loc_26EF2                               ; 26EA6  644a
    bra.b   loc_26EC2                               ; 26EA8  6018
loc_26EAA:
    neg.w   d2                                      ; 26EAA  4442
    bra.b   loc_26EB6                               ; 26EAC  6008

; --------------------------------------------------------------------------------
sub_26EAE:
    bset.b  #$0, d6                                 ; 26EAE  08c60000
loc_26EB2:
    tst.w   d2                                      ; 26EB2  4a42
    beq.b   loc_26EC2                               ; 26EB4  670c
loc_26EB6:
    bpl.b   loc_26EBE                               ; 26EB6  6a06
    bset.b  #$2, d6                                 ; 26EB8  08c60002
    bra.b   loc_26EC2                               ; 26EBC  6004
loc_26EBE:
    bset.b  #$3, d6                                 ; 26EBE  08c60003
loc_26EC2:
    lea.l   $198a4.l, a0                            ; 26EC2  41f9000198a4
    andi.w  #$f, d6                                 ; 26EC8  0246000f
    add.w   d6, d6                                  ; 26ECC  dc46
    add.w   d6, d6                                  ; 26ECE  dc46
    adda.w  d6, a0                                  ; 26ED0  d0c6
    move.w  (a0)+, d0                               ; 26ED2  3018
    move.w  (a0)+, d6                               ; 26ED4  3c18
    btst.b  #$3, $0(a6)                             ; 26ED6  082e00030000  flags
    bne.b   loc_26EE2                               ; 26EDC  6604
    add.w   d0, d0                                  ; 26EDE  d040
    add.w   d6, d6                                  ; 26EE0  dc46
loc_26EE2:
    lsl.w   #$2, d0                                 ; 26EE2  e548
    lsl.w   #$2, d6                                 ; 26EE4  e54e
    move.w  d0, $44(a6)                             ; 26EE6  3d400044  alvo_vel_x
    move.w  d6, $4a(a6)                             ; 26EEA  3d46004a  alvo_vel_z
    moveq   #$0, d0                                 ; 26EEE  7000
    rts                                             ; 26EF0  4e75
loc_26EF2:
    moveq   #$ff, d0                                ; 26EF2  70ff
    rts                                             ; 26EF4  4e75
loc_26EF6:
    move.b  $58(a6), d0                             ; 26EF6  102e0058  colisao
    andi.w  #$c0, d0                                ; 26EFA  024000c0
    beq.b   loc_26F1A                               ; 26EFE  671a
    move.w  $40(a6), d1                             ; 26F00  322e0040  vel_x
    btst.b  #$6, d0                                 ; 26F04  08000006
    bne.b   loc_26F0C                               ; 26F08  6602
    neg.w   d1                                      ; 26F0A  4441
loc_26F0C:
    tst.w   d1                                      ; 26F0C  4a41
    bmi.b   loc_26F1A                               ; 26F0E  6b0a
    cmpi.w  #$41, $66(a6)                           ; 26F10  0c6e00410066  altura_do_degrau
    bcs.w   loc_27118                               ; 26F16  65000200
loc_26F1A:
    moveq   #$0, d1                                 ; 26F1A  7200
    move.w  $2c(a5), d0                             ; 26F1C  302d002c
    sub.w   $2c(a6), d0                             ; 26F20  906e002c  x_base
    beq.b   loc_26F48                               ; 26F24  6722
    tst.w   d0                                      ; 26F26  4a40
    bpl.b   loc_26F3A                               ; 26F28  6a10
    bset.b  #$7, $c(a6)                             ; 26F2A  08ee0007000c  direcao(b7)/costas(b4)
    tst.w   $44(a6)                                 ; 26F30  4a6e0044  alvo_vel_x
    bmi.b   loc_26F48                               ; 26F34  6b12
    moveq   #$1, d1                                 ; 26F36  7201
    bra.b   loc_26F48                               ; 26F38  600e
loc_26F3A:
    bclr.b  #$7, $c(a6)                             ; 26F3A  08ae0007000c  direcao(b7)/costas(b4)
    tst.w   $44(a6)                                 ; 26F40  4a6e0044  alvo_vel_x
    bpl.b   loc_26F48                               ; 26F44  6a02
    moveq   #$1, d1                                 ; 26F46  7201
loc_26F48:
    bset.b  #$4, $c(a6)                             ; 26F48  08ee0004000c  direcao(b7)/costas(b4)
    move.w  $30(a5), d0                             ; 26F4E  302d0030
    addq.w  #$4, d0                                 ; 26F52  5840
    sub.w   $30(a6), d0                             ; 26F54  906e0030  z_base
    bpl.b   loc_26F60                               ; 26F58  6a06
    bclr.b  #$4, $c(a6)                             ; 26F5A  08ae0004000c  direcao(b7)/costas(b4)
loc_26F60:
    btst.b  #$4, $c(a6)                             ; 26F60  082e0004000c  direcao(b7)/costas(b4)
    beq.b   loc_26F7C                               ; 26F66  6714
    lea.l   $27942(pc), a0                          ; 26F68  41fa09d8  script_27942
    tst.w   $4a(a6)                                 ; 26F6C  4a6e004a  alvo_vel_z
    bmi.b   loc_26F76                               ; 26F70  6b04
    tst.w   d1                                      ; 26F72  4a41
    beq.b   loc_26F8E                               ; 26F74  6718
loc_26F76:
    lea.l   $27996(pc), a0                          ; 26F76  41fa0a1e  script_27996
    bra.b   loc_26F8E                               ; 26F7A  6012
loc_26F7C:
    lea.l   $279ea(pc), a0                          ; 26F7C  41fa0a6c  script_279EA
    tst.w   $4a(a6)                                 ; 26F80  4a6e004a  alvo_vel_z
    bpl.b   loc_26F8A                               ; 26F84  6a04
    tst.w   d1                                      ; 26F86  4a41
    beq.b   loc_26F8E                               ; 26F88  6704
loc_26F8A:
    lea.l   $27a3e(pc), a0                          ; 26F8A  41fa0ab2  script_27A3E
loc_26F8E:
    cmp.b   $25(a6), d1                             ; 26F8E  b22e0025
    beq.b   loc_26F9C                               ; 26F92  6708
    neg.b   $23(a6)                                 ; 26F94  442e0023  passo_do_script
    addq.b  #$5, $23(a6)                            ; 26F98  5a2e0023  passo_do_script
loc_26F9C:
    move.b  d1, $25(a6)                             ; 26F9C  1d410025
    move.l  a0, $28(a6)                             ; 26FA0  2d480028  script
    tst.w   $44(a6)                                 ; 26FA4  4a6e0044  alvo_vel_x
    bne.w   loc_27728                               ; 26FA8  6600077e
    tst.w   $4a(a6)                                 ; 26FAC  4a6e004a  alvo_vel_z
    bne.w   loc_27728                               ; 26FB0  66000776
    addq.b  #$1, $24(a6)                            ; 26FB4  522e0024  duracao_do_passo
    bra.w   loc_27728                               ; 26FB8  6000076e
loc_26FBC:
    clr.b   $3c(a6)                                 ; 26FBC  422e003c
    move.w  #$40, d0                                ; 26FC0  303c0040
    neg.w   d7                                      ; 26FC4  4447
    move.w  #$c00, $44(a6)                          ; 26FC6  3d7c0c000044  alvo_vel_x
    lea.l   $27a92(pc), a0                          ; 26FCC  41fa0ac4  script_27A92
    bra.b   loc_26FE6                               ; 26FD0  6014
loc_26FD2:
    move.b  #$1, $3c(a6)                            ; 26FD2  1d7c0001003c
    move.w  #$ffa0, d0                              ; 26FD8  303cffa0
    move.w  #$c00, $44(a6)                          ; 26FDC  3d7c0c000044  alvo_vel_x
    lea.l   $27ae6(pc), a0                          ; 26FE2  41fa0b02  script_27AE6
loc_26FE6:
    move.l  a0, $28(a6)                             ; 26FE6  2d480028  script
    bclr.b  #$7, $c(a6)                             ; 26FEA  08ae0007000c  direcao(b7)/costas(b4)
    move.w  #$1000, $42(a6)                         ; 26FF0  3d7c10000042  acel_x
    tst.w   d7                                      ; 26FF6  4a47
    bmi.b   loc_27006                               ; 26FF8  6b0c
    bset.b  #$7, $c(a6)                             ; 26FFA  08ee0007000c  direcao(b7)/costas(b4)
    neg.w   $44(a6)                                 ; 27000  446e0044  alvo_vel_x
    neg.w   d0                                      ; 27004  4440
loc_27006:
    add.w   $2c(a5), d0                             ; 27006  d06d002c
    move.w  d0, $3a(a6)                             ; 2700A  3d40003a
    move.w  $44(a6), $26(a6)                        ; 2700E  3d6e00440026  alvo_vel_x; temporizador
    move.b  #$2, $22(a6)                            ; 27014  1d7c00020022  estado
    moveq   #$0, d0                                 ; 2701A  7000
    move.w  d0, $46(a6)                             ; 2701C  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 27020  3d40004a  alvo_vel_z
    move.b  d0, $23(a6)                             ; 27024  1d400023  passo_do_script
    move.b  #$1, $24(a6)                            ; 27028  1d7c00010024  duracao_do_passo

; --------------------------------------------------------------------------------
esqueleto_3_estado_02_investida:
    move.w  $3a(a6), d0                             ; 2702E  302e003a
    sub.w   $2c(a6), d0                             ; 27032  906e002c  x_base
    tst.w   $26(a6)                                 ; 27036  4a6e0026  temporizador
    bmi.b   loc_27042                               ; 2703A  6b06
    tst.w   d0                                      ; 2703C  4a40
    bpl.b   loc_27046                               ; 2703E  6a06
    bra.b   loc_27078                               ; 27040  6036
loc_27042:
    tst.w   d0                                      ; 27042  4a40
    bpl.b   loc_27078                               ; 27044  6a32
loc_27046:
    clr.w   $44(a6)                                 ; 27046  426e0044  alvo_vel_x
    cmpi.b  #$1, $24(a6)                            ; 2704A  0c2e00010024  duracao_do_passo
    bne.b   loc_27058                               ; 27050  6606
    move.w  $26(a6), $44(a6)                        ; 27052  3d6e00260044  temporizador; alvo_vel_x
loc_27058:
    move.b  $58(a6), d0                             ; 27058  102e0058  colisao
    andi.w  #$c0, d0                                ; 2705C  024000c0
    beq.w   loc_27728                               ; 27060  670006c6
    cmpi.w  #$41, $66(a6)                           ; 27064  0c6e00410066  altura_do_degrau
    bcs.w   loc_27118                               ; 2706A  650000ac
    move.b  #$1e, $64(a6)                           ; 2706E  1d7c001e0064  espera
    bra.w   loc_26CCE                               ; 27074  6000fc58
loc_27078:
    tst.b   $3c(a6)                                 ; 27078  4a2e003c
    bne.b   loc_27082                               ; 2707C  6604
    bra.w   loc_26CCE                               ; 2707E  6000fc4e
loc_27082:
    btst.b  #$2, $ec2b.w                            ; 27082  08380002ec2b  contador_de_quadros_baixo
    bne.w   loc_2710C                               ; 27088  66000082
    move.b  #$3, $22(a6)                            ; 2708C  1d7c00030022  estado
    move.w  #$fd00, $4c(a6)                         ; 27092  3d7cfd00004c  vel_y
    clr.b   $23(a6)                                 ; 27098  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 2709C  1d7c00010024  duracao_do_passo
    lea.l   $27f4c(pc), a0                          ; 270A2  41fa0ea8  script_27F4C
    move.l  a0, $28(a6)                             ; 270A6  2d480028  script
    bclr.b  #$4, $58(a6)                            ; 270AA  08ae00040058  colisao
    clr.b   $25(a6)                                 ; 270B0  422e0025
    move.w  #$400, $44(a6)                          ; 270B4  3d7c04000044  alvo_vel_x
    btst.b  #$7, $c(a6)                             ; 270BA  082e0007000c  direcao(b7)/costas(b4)
    beq.b   esqueleto_3_estado_03_salto_da_investida; 270C0  6704
    neg.w   $44(a6)                                 ; 270C2  446e0044  alvo_vel_x

; --------------------------------------------------------------------------------
esqueleto_3_estado_03_salto_da_investida:
    btst.b  #$4, $58(a6)                            ; 270C6  082e00040058  colisao
    bne.b   loc_270F6                               ; 270CC  6628
    tst.b   $25(a6)                                 ; 270CE  4a2e0025
    bne.b   loc_270EE                               ; 270D2  661a
    move.b  $58(a6), d0                             ; 270D4  102e0058  colisao
    andi.w  #$c0, d0                                ; 270D8  024000c0
    bne.b   loc_270EE                               ; 270DC  6610
    moveq   #$1, d5                                 ; 270DE  7a01
    move.l  a5, -(a7)                               ; 270E0  2f0d
    moveq   #$0, d0                                 ; 270E2  7000
    movea.l (a7)+, a5                               ; 270E4  2a5f
    tst.b   d0                                      ; 270E6  4a00
    beq.w   loc_27728                               ; 270E8  6700063e
    bra.b   loc_270F6                               ; 270EC  6008
loc_270EE:
    clr.w   $40(a6)                                 ; 270EE  426e0040  vel_x
    clr.w   $44(a6)                                 ; 270F2  426e0044  alvo_vel_x
loc_270F6:
    move.b  #$80, d6                                ; 270F6  1c3c0080
    moveq   #$0, d7                                 ; 270FA  7e00
    tst.w   $44(a6)                                 ; 270FC  4a6e0044  alvo_vel_x
    bmi.w   loc_26CCE                               ; 27100  6b00fbcc
    move.b  #$40, d6                                ; 27104  1c3c0040
    bra.w   loc_26CCE                               ; 27108  6000fbc4
loc_2710C:
    move.b  #$5, $22(a6)                            ; 2710C  1d7c00050022  estado
    lea.l   $28026(pc), a0                          ; 27112  41fa0f12  script_28026
    bra.b   loc_27122                               ; 27116  600a
loc_27118:
    move.b  #$4, $22(a6)                            ; 27118  1d7c00040022  estado
    lea.l   $27f64(pc), a0                          ; 2711E  41fa0e44  script_27F64
loc_27122:
    move.l  a0, $28(a6)                             ; 27122  2d480028  script
    move.b  #$7, $24(a6)                            ; 27126  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 2712C  7000
    move.b  d0, $23(a6)                             ; 2712E  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 27132  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 27136  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 2713A  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 2713E  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 27142  3d40004a  alvo_vel_z
    move.w  #$10, $42(a6)                           ; 27146  3d7c00100042  acel_x
    bclr.b  #$4, $58(a6)                            ; 2714C  08ae00040058  colisao

; --------------------------------------------------------------------------------
esqueleto_3_estado_04_salto_de_degrau:
    cmpi.b  #$1, $23(a6)                            ; 27152  0c2e00010023  passo_do_script
    bcs.w   loc_27728                               ; 27158  650005ce
    bne.b   loc_271A8                               ; 2715C  664a
    cmpi.b  #$1, $24(a6)                            ; 2715E  0c2e00010024  duracao_do_passo
    bne.w   loc_27728                               ; 27164  660005c2
    move.w  #$fa00, d0                              ; 27168  303cfa00
    cmpi.b  #$4, $22(a6)                            ; 2716C  0c2e00040022  estado
    beq.b   loc_2719E                               ; 27172  672a
    move.w  #$f800, $4c(a6)                         ; 27174  3d7cf800004c  vel_y
    bclr.b  #$4, $58(a6)                            ; 2717A  08ae00040058  colisao
    move.b  #$19, $22(a6)                           ; 27180  1d7c00190022  estado
    move.w  #$fe00, $44(a6)                         ; 27186  3d7cfe000044  alvo_vel_x
    btst.b  #$7, $c(a6)                             ; 2718C  082e0007000c  direcao(b7)/costas(b4)
    bne.w   loc_27728                               ; 27192  66000594
    neg.w   $44(a6)                                 ; 27196  446e0044  alvo_vel_x
    bra.w   loc_27728                               ; 2719A  6000058c
loc_2719E:
    move.w  d0, $4c(a6)                             ; 2719E  3d40004c  vel_y
    bclr.b  #$4, $58(a6)                            ; 271A2  08ae00040058  colisao
loc_271A8:
    btst.b  #$4, $58(a6)                            ; 271A8  082e00040058  colisao
    bne.b   loc_271DE                               ; 271AE  662e
    move.b  #$ff, $24(a6)                           ; 271B0  1d7c00ff0024  duracao_do_passo
    move.b  #$2, $23(a6)                            ; 271B6  1d7c00020023  passo_do_script
    tst.b   $4c(a6)                                 ; 271BC  4a2e004c  vel_y
    bmi.b   loc_271C8                               ; 271C0  6b06
    move.b  #$3, $23(a6)                            ; 271C2  1d7c00030023  passo_do_script
loc_271C8:
    move.w  #$ff00, d1                              ; 271C8  323cff00
    btst.b  #$7, $c(a6)                             ; 271CC  082e0007000c  direcao(b7)/costas(b4)
    bne.b   loc_271D6                               ; 271D2  6602
    neg.w   d1                                      ; 271D4  4441
loc_271D6:
    move.w  d1, $44(a6)                             ; 271D6  3d410044  alvo_vel_x
    bra.w   loc_27728                               ; 271DA  6000054c
loc_271DE:
    cmpi.b  #$4, $23(a6)                            ; 271DE  0c2e00040023  passo_do_script
    beq.b   loc_2720E                               ; 271E4  6728
    move.b  #$4, $22(a6)                            ; 271E6  1d7c00040022  estado
    lea.l   $27f64(pc), a0                          ; 271EC  41fa0d76  script_27F64
    move.l  a0, $28(a6)                             ; 271F0  2d480028  script
    move.b  #$4, $23(a6)                            ; 271F4  1d7c00040023  passo_do_script
    move.b  #$7, $24(a6)                            ; 271FA  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 27200  7000
    move.w  d0, $40(a6)                             ; 27202  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 27206  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 2720A  3d400044  alvo_vel_x
loc_2720E:
    cmpi.b  #$1, $24(a6)                            ; 2720E  0c2e00010024  duracao_do_passo
    beq.w   loc_26C46                               ; 27214  6700fa30
    bra.w   loc_27728                               ; 27218  6000050e
loc_2721C:
    move.b  #$19, $22(a6)                           ; 2721C  1d7c00190022  estado
    lea.l   $27fac(pc), a0                          ; 27222  41fa0d88  script_27FAC
    move.l  a0, $28(a6)                             ; 27226  2d480028  script
    move.b  #$1, $24(a6)                            ; 2722A  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 27230  7000
    move.b  d0, $23(a6)                             ; 27232  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 27236  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 2723A  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 2723E  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 27242  3d400046  vel_z
    move.w  d0, $48(a6)                             ; 27246  3d400048  acel_z
    move.w  d0, $4a(a6)                             ; 2724A  3d40004a  alvo_vel_z

; --------------------------------------------------------------------------------
esqueleto_3_estado_25_pulo_contra_montado:
    cmpi.b  #$1, $23(a6)                            ; 2724E  0c2e00010023  passo_do_script
    bcs.w   loc_27728                               ; 27254  650004d2
    bne.b   loc_27270                               ; 27258  6616
    cmpi.b  #$1, $24(a6)                            ; 2725A  0c2e00010024  duracao_do_passo
    bne.w   loc_27728                               ; 27260  660004c6
    move.w  #$fc00, $4c(a6)                         ; 27264  3d7cfc00004c  vel_y
    bclr.b  #$4, $58(a6)                            ; 2726A  08ae00040058  colisao
loc_27270:
    btst.b  #$4, $58(a6)                            ; 27270  082e00040058  colisao
    bne.w   loc_26C46                               ; 27276  6600f9ce
    bra.w   loc_27728                               ; 2727A  600004ac

; --------------------------------------------------------------------------------
esqueleto_3_estado_26_sem_uso:
    move.w  $ec2a.w, d0                             ; 2727E  3038ec2a  contador_de_quadros
    andi.w  #$3, d0                                 ; 27282  02400003
    move.b  $f(a6), d1                              ; 27286  122e000f  fase_de_decisao
    andi.w  #$3, d1                                 ; 2728A  02410003
    cmp.b   d0, d1                                  ; 2728E  b200
    beq.b   loc_27296                               ; 27290  6704
    moveq   #$ff, d3                                ; 27292  76ff
    rts                                             ; 27294  4e75
loc_27296:
    jsr     sub_0AC94                               ; 27296  4eb90000ac94
    tst.w   d3                                      ; 2729C  4a43
    bmi.b   loc_272A6                               ; 2729E  6b06
    move.w  #$10, d3                                ; 272A0  363c0010
    rts                                             ; 272A4  4e75
loc_272A6:
    lea.l   $2786c(pc), a1                          ; 272A6  43fa05c4  tabela_de_alcance_dos_golpes_esqueleto_3
    jmp     ia_escolhe_ataque                       ; 272AA  4ef90000a95a
loc_272B0:
    cmpi.w  #$10, d3                                ; 272B0  0c430010
    beq.w   loc_2732A                               ; 272B4  67000074
    lea.l   $27888(pc), a0                          ; 272B8  41fa05ce  tabela_de_golpes_esqueleto_3
    add.w   d3, d3                                  ; 272BC  d643
    add.w   d3, d3                                  ; 272BE  d643
    movea.l (a0, d3.w), a0                          ; 272C0  20703000
    jmp     (a0)                                    ; 272C4  4ed0

; --------------------------------------------------------------------------------
esqueleto_3_golpe_0:
    cmpi.b  #$11, $22(a6)                           ; 272C6  0c2e00110022  estado
    beq.b   esqueleto_3_golpe_1                     ; 272CC  6720
    btst.b  #$2, $ec2b.w                            ; 272CE  08380002ec2b  contador_de_quadros_baixo
    beq.b   loc_272E2                               ; 272D4  670c
    btst.b  #$3, $ec2b.w                            ; 272D6  08380003ec2b  contador_de_quadros_baixo
    bne.w   loc_2721C                               ; 272DC  6600ff3e
    bra.b   esqueleto_3_golpe_4                     ; 272E0  6030
loc_272E2:
    move.b  #$10, $22(a6)                           ; 272E2  1d7c00100022  estado
    lea.l   $27b3a(pc), a0                          ; 272E8  41fa0850  script_27B3A
    bra.b   loc_27354                               ; 272EC  6066

; --------------------------------------------------------------------------------
esqueleto_3_golpe_1:
    move.b  #$12, $22(a6)                           ; 272EE  1d7c00120022  estado
    lea.l   $27c3e(pc), a0                          ; 272F4  41fa0948  script_27C3E
    bra.b   loc_27354                               ; 272F8  605a

; --------------------------------------------------------------------------------
esqueleto_3_golpe_2:
    move.b  #$13, $22(a6)                           ; 272FA  1d7c00130022  estado
    lea.l   $27cd8(pc), a0                          ; 27300  41fa09d6  script_27CD8
    bra.b   loc_27354                               ; 27304  604e

; --------------------------------------------------------------------------------
esqueleto_3_golpe_3:
    move.b  #$14, $22(a6)                           ; 27306  1d7c00140022  estado
    lea.l   $27d38(pc), a0                          ; 2730C  41fa0a2a  script_27D38
    bra.b   loc_27354                               ; 27310  6042

; --------------------------------------------------------------------------------
esqueleto_3_golpe_4:
    move.b  #$15, $22(a6)                           ; 27312  1d7c00150022  estado
    lea.l   $27d8c(pc), a0                          ; 27318  41fa0a72  script_27D8C
    bra.b   loc_27354                               ; 2731C  6036

; --------------------------------------------------------------------------------
esqueleto_3_golpe_5:
    move.b  #$16, $22(a6)                           ; 2731E  1d7c00160022  estado
    lea.l   $27e26(pc), a0                          ; 27324  41fa0b00  script_27E26
    bra.b   loc_27354                               ; 27328  602a
loc_2732A:
    move.w  a6, -(a7)                               ; 2732A  3f0e
    lea.l   $80(a6), a6                             ; 2732C  4dee0080  objeto_acoplado
    move.b  #$73, $b(a6)                            ; 27330  1d7c0073000b  paleta
    jsr     libera_paleta                           ; 27336  4eb90000400e  Libera a linha de paleta do objeto.
    jsr     aloca_paleta                            ; 2733C  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    movea.w (a7)+, a6                               ; 27342  3c5f
    move.b  #$18, $22(a6)                           ; 27344  1d7c00180022  estado
    bchg.b  #$7, $c(a6)                             ; 2734A  086e0007000c  direcao(b7)/costas(b4)
    lea.l   $27e92(pc), a0                          ; 27350  41fa0b40  script_27E92
loc_27354:
    move.l  a0, $28(a6)                             ; 27354  2d480028  script
    move.b  #$1, $24(a6)                            ; 27358  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 2735E  7000
    move.b  d0, $23(a6)                             ; 27360  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 27364  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 27368  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 2736C  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 27370  3d400046  vel_z
    move.w  d0, $48(a6)                             ; 27374  3d400048  acel_z
    move.w  d0, $4a(a6)                             ; 27378  3d40004a  alvo_vel_z
    move.b  #$98, $3e(a6)                           ; 2737C  1d7c0098003e  som_do_golpe

; --------------------------------------------------------------------------------
esqueleto_3_estado_16_ataque_1:
    tst.b   $23(a6)                                 ; 27382  4a2e0023  passo_do_script
    bne.w   loc_27728                               ; 27386  660003a0
    cmpi.b  #$2, $24(a6)                            ; 2738A  0c2e00020024  duracao_do_passo
    bcs.w   loc_27728                               ; 27390  65000396
    beq.w   loc_26C46                               ; 27394  6700f8b0
    bsr.w   esqueleto_3_estado_26_sem_uso           ; 27398  6100fee4
    tst.w   d3                                      ; 2739C  4a43
    bpl.w   loc_272B0                               ; 2739E  6a00ff10
    bra.w   loc_27728                               ; 273A2  60000384

; --------------------------------------------------------------------------------
esqueleto_3_estado_24_ataque_giratorio:
    bset.b  #$7, $d(a6)                             ; 273A6  08ee0007000d
    tst.b   $23(a6)                                 ; 273AC  4a2e0023  passo_do_script
    bne.b   loc_273CE                               ; 273B0  661c
    cmpi.b  #$2, $24(a6)                            ; 273B2  0c2e00020024  duracao_do_passo
    bcs.w   loc_27728                               ; 273B8  6500036e
    beq.w   loc_26C46                               ; 273BC  6700f888
    bsr.w   esqueleto_3_estado_26_sem_uso           ; 273C0  6100febc
    tst.w   d3                                      ; 273C4  4a43
    bpl.w   loc_272B0                               ; 273C6  6a00fee8
    bra.w   loc_27728                               ; 273CA  6000035c
loc_273CE:
    cmpi.b  #$a, $23(a6)                            ; 273CE  0c2e000a0023  passo_do_script
    bne.w   loc_27728                               ; 273D4  66000352
    cmpi.b  #$2, $24(a6)                            ; 273D8  0c2e00020024  duracao_do_passo
    bcc.w   loc_27728                               ; 273DE  64000348
    move.w  a6, -(a7)                               ; 273E2  3f0e
    lea.l   $80(a6), a6                             ; 273E4  4dee0080  objeto_acoplado
    move.b  #$0, $b(a6)                             ; 273E8  1d7c0000000b  paleta
    jsr     libera_paleta                           ; 273EE  4eb90000400e  Libera a linha de paleta do objeto.
    jsr     aloca_paleta                            ; 273F4  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    movea.w (a7)+, a6                               ; 273FA  3c5f
    bra.w   loc_27728                               ; 273FC  6000032a

; --------------------------------------------------------------------------------
esqueleto_3_reacao_00:
    cmpi.b  #$2, $7b(a6)                            ; 27400  0c2e0002007b  vulnerabilidade
    bcc.w   esqueleto_3_reacao_04                   ; 27406  640000a0
    tst.b   $70(a6)                                 ; 2740A  4a2e0070  energia
    beq.w   esqueleto_3_reacao_04                   ; 2740E  67000098
    moveq   #$a6, d0                                ; 27412  70a6
    tst.b   $7b(a6)                                 ; 27414  4a2e007b  vulnerabilidade
    bne.b   esqueleto_3_reacao_01                   ; 27418  660c
    move.b  #$6, $22(a6)                            ; 2741A  1d7c00060022  estado
    lea.l   $280a0(pc), a0                          ; 27420  41fa0c7e  script_280A0
    bra.b   loc_27454                               ; 27424  602e

; --------------------------------------------------------------------------------
esqueleto_3_reacao_01:
    moveq   #$a6, d0                                ; 27426  70a6
    move.b  #$2, $79(a6)                            ; 27428  1d7c00020079  golpe_recebido
    move.b  #$7, $22(a6)                            ; 2742E  1d7c00070022  estado
    lea.l   $280c4(pc), a0                          ; 27434  41fa0c8e  script_280C4
    bra.b   loc_27454                               ; 27438  601a

; --------------------------------------------------------------------------------
esqueleto_3_reacao_02:
    moveq   #$94, d0                                ; 2743A  7094
    move.b  #$8, $22(a6)                            ; 2743C  1d7c00080022  estado
    lea.l   $280f4(pc), a0                          ; 27442  41fa0cb0  script_280F4
    bra.b   loc_27454                               ; 27446  600c

; --------------------------------------------------------------------------------
esqueleto_3_reacao_03:
    moveq   #$94, d0                                ; 27448  7094
    move.b  #$9, $22(a6)                            ; 2744A  1d7c00090022  estado
    lea.l   $280f4(pc), a0                          ; 27450  41fa0ca2  script_280F4
loc_27454:
    move.b  $79(a6), $7b(a6)                        ; 27454  1d6e0079007b  golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                 ; 2745A  422e0079  golpe_recebido
    move.l  a0, $28(a6)                             ; 2745E  2d480028  script
    jsr     toca_som                                ; 27462  4eb900003616  Poe o comando D0 na fila $EC40.
    clr.b   $23(a6)                                 ; 27468  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 2746C  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 27472  7000
    move.w  d0, $40(a6)                             ; 27474  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 27478  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 2747C  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 27480  3d40004a  alvo_vel_z
    move.b  $7a(a6), d0                             ; 27484  102e007a
    jmp     desconta_energia                        ; 27488  4ef90000c726

; --------------------------------------------------------------------------------
esqueleto_3_estado_06_atingido_1:
    tst.b   $23(a6)                                 ; 2748E  4a2e0023  passo_do_script
    bne.w   loc_27728                               ; 27492  66000294
    cmpi.b  #$2, $24(a6)                            ; 27496  0c2e00020024  duracao_do_passo
    bne.w   loc_27728                               ; 2749C  6600028a
    clr.b   $7b(a6)                                 ; 274A0  422e007b  vulnerabilidade
    bra.w   loc_26C46                               ; 274A4  6000f7a0

; --------------------------------------------------------------------------------
esqueleto_3_reacao_04:
    move.b  #$ff, $79(a6)                           ; 274A8  1d7c00ff0079  golpe_recebido
    move.b  #$a, $22(a6)                            ; 274AE  1d7c000a0022  estado
    lea.l   $28118(pc), a0                          ; 274B4  41fa0c62  script_28118
    bra.b   loc_274CA                               ; 274B8  6010

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_274BA:
    move.b  #$ff, $79(a6)                           ; 274BA  1d7c00ff0079  golpe_recebido
    move.b  #$b, $22(a6)                            ; 274C0  1d7c000b0022  estado
    lea.l   $28118(pc), a0                          ; 274C6  41fa0c50  script_28118
loc_274CA:
    move.b  $79(a6), $7b(a6)                        ; 274CA  1d6e0079007b  golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                 ; 274D0  422e0079  golpe_recebido
    move.l  a0, $28(a6)                             ; 274D4  2d480028  script
    clr.b   $23(a6)                                 ; 274D8  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 274DC  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 274E2  7000
    move.w  d0, $46(a6)                             ; 274E4  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 274E8  3d40004a  alvo_vel_z
    move.w  #$fd00, d1                              ; 274EC  323cfd00
    btst.b  #$7, $c(a6)                             ; 274F0  082e0007000c  direcao(b7)/costas(b4)
    beq.b   loc_274FA                               ; 274F6  6702
    neg.w   d1                                      ; 274F8  4441
loc_274FA:
    move.w  #$fc00, $4c(a6)                         ; 274FA  3d7cfc00004c  vel_y
    move.w  d1, $40(a6)                             ; 27500  3d410040  vel_x
    move.w  d1, $44(a6)                             ; 27504  3d410044  alvo_vel_x
    bclr.b  #$4, $58(a6)                            ; 27508  08ae00040058  colisao
    move.b  $7a(a6), d0                             ; 2750E  102e007a
    jsr     desconta_energia                        ; 27512  4eb90000c726  Desconta D0 da energia +$70.
    moveq   #$a6, d0                                ; 27518  70a6
    jsr     toca_som                                ; 2751A  4eb900003616  Poe o comando D0 na fila $EC40.
    tst.b   $70(a6)                                 ; 27520  4a2e0070  energia
    bne.b   loc_27528                               ; 27524  6602
    moveq   #$4a, d0                                ; 27526  704a
loc_27528:
    jmp     toca_som                                ; 27528  4ef900003616

; --------------------------------------------------------------------------------
esqueleto_3_estado_10_derrubado_1:
    btst.b  #$4, $58(a6)                            ; 2752E  082e00040058  colisao
    bne.w   loc_275DA                               ; 27534  660000a4
    bra.w   loc_27728                               ; 27538  600001ee

; --------------------------------------------------------------------------------
esqueleto_3_reacao_06:
    move.b  #$ff, $7b(a6)                           ; 2753C  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 27542  422e0079  golpe_recebido
    move.b  #$c, $22(a6)                            ; 27546  1d7c000c0022  estado
    lea.l   $28160(pc), a0                          ; 2754C  41fa0c12  script_28160
    move.l  a0, $28(a6)                             ; 27550  2d480028  script
    clr.b   $23(a6)                                 ; 27554  422e0023  passo_do_script
    move.b  #$d, $24(a6)                            ; 27558  1d7c000d0024  duracao_do_passo
    moveq   #$0, d0                                 ; 2755E  7000
    move.w  d0, $40(a6)                             ; 27560  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 27564  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 27568  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 2756C  3d40004a  alvo_vel_z
    rts                                             ; 27570  4e75

; --------------------------------------------------------------------------------
esqueleto_3_estado_12_arremessado:
    cmpi.b  #$4, $23(a6)                            ; 27572  0c2e00040023  passo_do_script
    beq.b   loc_275AA                               ; 27578  6730
    bcs.w   loc_27728                               ; 2757A  650001ac
    btst.b  #$4, $58(a6)                            ; 2757E  082e00040058  colisao
    beq.w   loc_27728                               ; 27584  670001a2
    moveq   #$4, d0                                 ; 27588  7004
    jsr     desconta_energia                        ; 2758A  4eb90000c726  Desconta D0 da energia +$70.
    bchg.b  #$7, $c(a6)                             ; 27590  086e0007000c  direcao(b7)/costas(b4)
    tst.b   $70(a6)                                 ; 27596  4a2e0070  energia
    bne.w   loc_275DA                               ; 2759A  6600003e
    moveq   #$4a, d0                                ; 2759E  704a
    jsr     toca_som                                ; 275A0  4eb900003616  Poe o comando D0 na fila $EC40.
    bra.w   loc_275DA                               ; 275A6  60000032
loc_275AA:
    move.w  #$ffe0, d0                              ; 275AA  303cffe0
    move.w  #$fd00, d1                              ; 275AE  323cfd00
    btst.b  #$7, $c(a6)                             ; 275B2  082e0007000c  direcao(b7)/costas(b4)
    beq.b   loc_275BE                               ; 275B8  6704
    neg.w   d0                                      ; 275BA  4440
    neg.w   d1                                      ; 275BC  4441
loc_275BE:
    add.w   d0, $10(a6)                             ; 275BE  d16e0010  x
    subi.w  #$30, $18(a6)                           ; 275C2  046e00300018  y
    move.w  #$fe00, $4c(a6)                         ; 275C8  3d7cfe00004c  vel_y
    move.w  d1, $40(a6)                             ; 275CE  3d410040  vel_x
    move.w  d1, $44(a6)                             ; 275D2  3d410044  alvo_vel_x
    bra.w   loc_27728                               ; 275D6  60000150
loc_275DA:
    move.b  #$1, $eca5.w                            ; 275DA  11fc0001eca5
    tst.b   $70(a6)                                 ; 275E0  4a2e0070  energia
    beq.w   sub_2763E                               ; 275E4  67000058
    move.b  #$ff, $7b(a6)                           ; 275E8  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 275EE  422e0079  golpe_recebido
    move.b  #$d, $22(a6)                            ; 275F2  1d7c000d0022  estado
    lea.l   $281c0(pc), a0                          ; 275F8  41fa0bc6  script_281C0
    move.l  a0, $28(a6)                             ; 275FC  2d480028  script
    clr.b   $23(a6)                                 ; 27600  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 27604  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 2760A  7000
    move.w  d0, $40(a6)                             ; 2760C  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 27610  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 27614  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 27618  3d40004a  alvo_vel_z
    moveq   #$97, d0                                ; 2761C  7097
    jmp     toca_som                                ; 2761E  4ef900003616

; --------------------------------------------------------------------------------
esqueleto_3_estado_13_levantando:
    tst.b   $23(a6)                                 ; 27624  4a2e0023  passo_do_script
    bne.w   loc_27728                               ; 27628  660000fe
    cmpi.b  #$2, $24(a6)                            ; 2762C  0c2e00020024  duracao_do_passo
    bne.w   loc_27728                               ; 27632  660000f4
    clr.b   $7b(a6)                                 ; 27636  422e007b  vulnerabilidade
    bra.w   loc_26C46                               ; 2763A  6000f60a

; --------------------------------------------------------------------------------
sub_2763E:
    move.b  #$ff, $7b(a6)                           ; 2763E  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 27644  422e0079  golpe_recebido
    move.b  #$e, $22(a6)                            ; 27648  1d7c000e0022  estado
    lea.l   $281f0(pc), a0                          ; 2764E  41fa0ba0  script_281F0
    move.l  a0, $28(a6)                             ; 27652  2d480028  script
    clr.b   $23(a6)                                 ; 27656  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 2765A  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 27660  7000
    move.w  d0, $40(a6)                             ; 27662  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 27666  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 2766A  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 2766E  3d40004a  alvo_vel_z
    subq.w  #$1, $ed5a.w                            ; 27672  5378ed5a  inimigos_vivos
    moveq   #$97, d0                                ; 27676  7097
    jmp     toca_som                                ; 27678  4ef900003616

; --------------------------------------------------------------------------------
esqueleto_3_estado_14_morrendo:
    cmpi.b  #$2, $24(a6)                            ; 2767E  0c2e00020024  duracao_do_passo
    bne.w   loc_27728                               ; 27684  660000a2
    bra.w   loc_27714                               ; 27688  6000008a

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_2768C:
    move.b  #$ff, $7b(a6)                           ; 2768C  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 27692  422e0079  golpe_recebido
    move.b  #$f, $22(a6)                            ; 27696  1d7c000f0022  estado
    lea.l   $28208(pc), a0                          ; 2769C  41fa0b6a  script_28208
    move.l  a0, $28(a6)                             ; 276A0  2d480028  script
    clr.b   $23(a6)                                 ; 276A4  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 276A8  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 276AE  7000
    move.w  d0, $40(a6)                             ; 276B0  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 276B4  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 276B8  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 276BC  3d40004a  alvo_vel_z
    subq.w  #$1, $ed5a.w                            ; 276C0  5378ed5a  inimigos_vivos
    move.b  $b(a6), $3f(a6)                         ; 276C4  1d6e000b003f  paleta; variante
    move.b  #$1e, $26(a6)                           ; 276CA  1d7c001e0026  temporizador
    rts                                             ; 276D0  4e75

; --------------------------------------------------------------------------------
esqueleto_3_estado_15_sumindo:
    btst.b  #$3, $0(a6)                             ; 276D2  082e00030000  flags
    beq.b   loc_27714                               ; 276D8  673a
    tst.b   $26(a6)                                 ; 276DA  4a2e0026  temporizador
    beq.w   loc_27728                               ; 276DE  67000048
    subq.b  #$1, $26(a6)                            ; 276E2  532e0026  temporizador
    bne.b   loc_276F0                               ; 276E6  6608
    move.b  #$72, $b(a6)                            ; 276E8  1d7c0072000b  paleta
    bra.b   loc_27704                               ; 276EE  6014
loc_276F0:
    move.b  $3f(a6), $b(a6)                         ; 276F0  1d6e003f000b  variante; paleta
    btst.b  #$0, $26(a6)                            ; 276F6  082e00000026  temporizador
    bne.b   loc_27704                               ; 276FC  6606
    move.b  #$0, $b(a6)                             ; 276FE  1d7c0000000b  paleta
loc_27704:
    jsr     libera_paleta                           ; 27704  4eb90000400e  Libera a linha de paleta do objeto.
    jsr     aloca_paleta                            ; 2770A  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    bra.w   loc_27728                               ; 27710  60000016
loc_27714:
    clr.b   $7b(a6)                                 ; 27714  422e007b  vulnerabilidade
    clr.w   $0(a6)                                  ; 27718  426e0000  flags
    jsr     libera_paleta                           ; 2771C  4eb90000400e  Libera a linha de paleta do objeto.
    jmp     oculta_sprite                           ; 27722  4ef900004400
loc_27728:
    jsr     acelera_x                               ; 27728  4eb9000045c4  Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z                               ; 2772E  4eb9000045d8  Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade                               ; 27734  4eb900004626  Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao                         ; 2773A  4eb90000458e  Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     colisao_cenario                         ; 27740  4eb90000c42c  Compara com o mapa de alturas.
    jsr     ia_distancias                           ; 27746  4eb90000ca6e  Distancia ao quadrado ate cada jogador e escolha do alvo.
    jsr     script_com_caixa_salvando               ; 2774C  4eb90000bd54  Salva a posicao base e cai em $BD66.
    jsr     toca_som_do_golpe                       ; 27752  4eb90000a938  Toca +$3E no segundo passo do script.
    cmpi.b  #$17, $22(a6)                           ; 27758  0c2e00170022  estado
    beq.b   loc_27782                               ; 2775E  6722
    jsr     sub_0ADB2                               ; 27760  4eb90000adb2
    tst.b   d0                                      ; 27766  4a00
    beq.b   loc_27790                               ; 27768  6726
    cmpi.b  #$10, $22(a6)                           ; 2776A  0c2e00100022  estado
    bne.b   loc_27782                               ; 27770  6610
    move.b  #$11, $22(a6)                           ; 27772  1d7c00110022  estado
    lea.l   $27bc4(pc), a0                          ; 27778  41fa044a  script_27BC4
    move.l  a0, $28(a6)                             ; 2777C  2d480028  script
    bra.b   loc_27790                               ; 27780  600e
loc_27782:
    cmpi.b  #$3, $22(a6)                            ; 27782  0c2e00030022  estado
    bne.b   loc_27790                               ; 27788  6606
    move.b  #$1, $25(a6)                            ; 2778A  1d7c00010025
loc_27790:
    cmpi.b  #$e, $22(a6)                            ; 27790  0c2e000e0022  estado
    bne.b   loc_277A6                               ; 27796  660e
    btst.b  #$0, $24(a6)                            ; 27798  082e00000024  duracao_do_passo
    beq.b   loc_277A6                               ; 2779E  6706
    jmp     oculta_sprite                           ; 277A0  4ef900004400
loc_277A6:
    jmp     desenha_base_centro                     ; 277A6  4ef9000041fa
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 277AC
    dc.w    $4E71,$4E71,$4E71,$4E71,$5100,$3100,$4100,$2100; 277BC
    dc.w    $0400,$3900,$2900,$4900                     ; 277CC

tabela_de_estados_esqueleto_3:            ; 277D4
    dc.l    esqueleto_3_estado_00_parado                ; [00] $26C72
    dc.l    esqueleto_3_estado_01_perseguindo           ; [01] $26CEA
    dc.l    esqueleto_3_estado_02_investida             ; [02] $2702E
    dc.l    esqueleto_3_estado_03_salto_da_investida    ; [03] $270C6
    dc.l    esqueleto_3_estado_04_salto_de_degrau       ; [04] $27152
    dc.l    esqueleto_3_estado_04_salto_de_degrau       ; [05] $27152
    dc.l    esqueleto_3_estado_06_atingido_1            ; [06] $2748E
    dc.l    esqueleto_3_estado_06_atingido_1            ; [07] $2748E
    dc.l    esqueleto_3_estado_06_atingido_1            ; [08] $2748E
    dc.l    esqueleto_3_estado_06_atingido_1            ; [09] $2748E
    dc.l    esqueleto_3_estado_10_derrubado_1           ; [10] $2752E
    dc.l    esqueleto_3_estado_10_derrubado_1           ; [11] $2752E
    dc.l    esqueleto_3_estado_12_arremessado           ; [12] $27572
    dc.l    esqueleto_3_estado_13_levantando            ; [13] $27624
    dc.l    esqueleto_3_estado_14_morrendo              ; [14] $2767E
    dc.l    esqueleto_3_estado_15_sumindo               ; [15] $276D2
    dc.l    esqueleto_3_estado_16_ataque_1              ; [16] $27382
    dc.l    esqueleto_3_estado_16_ataque_1              ; [17] $27382
    dc.l    esqueleto_3_estado_16_ataque_1              ; [18] $27382
    dc.l    esqueleto_3_estado_16_ataque_1              ; [19] $27382
    dc.l    esqueleto_3_estado_16_ataque_1              ; [20] $27382
    dc.l    esqueleto_3_estado_16_ataque_1              ; [21] $27382
    dc.l    esqueleto_3_estado_16_ataque_1              ; [22] $27382
    dc.l    esqueleto_3_estado_16_ataque_1              ; [23] $27382
    dc.l    esqueleto_3_estado_24_ataque_giratorio      ; [24] $273A6
    dc.l    esqueleto_3_estado_25_pulo_contra_montado   ; [25] $2724E
    dc.l    esqueleto_3_estado_26_sem_uso               ; [26] $2727E

tabela_de_reacoes_esqueleto_3:            ; 27840
    dc.l    esqueleto_3_reacao_00                       ; [00] $27400
    dc.l    esqueleto_3_reacao_01                       ; [01] $27426
    dc.l    esqueleto_3_reacao_02                       ; [02] $2743A
    dc.l    esqueleto_3_reacao_03                       ; [03] $27448
    dc.l    esqueleto_3_reacao_04                       ; [04] $274A8
    dc.l    esqueleto_3_reacao_04                       ; [05] $274A8
    dc.l    esqueleto_3_reacao_06                       ; [06] $2753C
    dc.l    esqueleto_3_reacao_06                       ; [07] $2753C
    dc.l    esqueleto_3_reacao_06                       ; [08] $2753C
    dc.l    esqueleto_3_reacao_06                       ; [09] $2753C
    dc.l    esqueleto_3_reacao_06                       ; [10] $2753C
tabela_de_alcance_dos_golpes_esqueleto_3:            ; 2786C
    dc.l    script_27B3A                                ; [00] $27B3A
    dc.l    script_27C3E                                ; [01] $27C3E
    dc.l    script_27CD8                                ; [02] $27CD8
    dc.l    script_27D38                                ; [03] $27D38
    dc.l    script_27D8C                                ; [04] $27D8C
    dc.l    script_27E26                                ; [05] $27E26
    dc.l    script_27D8C                                ; [06] $27D8C
tabela_de_golpes_esqueleto_3:            ; 27888
    dc.l    esqueleto_3_golpe_0                         ; [00] $272C6
    dc.l    esqueleto_3_golpe_1                         ; [01] $272EE
    dc.l    esqueleto_3_golpe_2                         ; [02] $272FA
    dc.l    esqueleto_3_golpe_3                         ; [03] $27306
    dc.l    esqueleto_3_golpe_4                         ; [04] $27312
    dc.l    esqueleto_3_golpe_5                         ; [05] $2731E
    dc.l    esqueleto_3_golpe_4                         ; [06] $27312
    dc.w    $0005,$0800,$0000,$0010,$0359,$0800,$0000,$0010; 278A4
    dc.w    $0355,$0800,$0000,$0010,$0356,$0800,$0000,$0010; 278B4
    dc.w    $0357,$0800,$0000,$0010,$0358,$0000,$00FF,$0000; 278C4
    dc.w    $0000                                       ; 278D4

script_278D6:                    ; 278D6  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   8  flags 0  dx   -4  dy    2  quadro  780   caixa [4, 4, -2, -2]
    ; dur   8  flags 0  dx    0  dy   -3  quadro  846   caixa [0, 0, 3, 3]
    ; dur   8  flags 0  dx    4  dy    0  quadro  847   caixa [-4, -4, 0, 0]
    ; dur   8  flags 0  dx    0  dy    0  quadro  848   caixa [0, 0, 0, 0]
    ; dur   8  flags 0  dx   -6  dy    0  quadro  849   caixa [6, 6, 0, 0]
    ; dur   8  flags 0  dx   -7  dy   -1  quadro  850   caixa [7, 7, 1, 1]
    dc.b    $08,$00,$FF,$FC,$00,$02,$04,$04,$FE,$FE,$03,$0C
    dc.b    $08,$00,$00,$00,$FF,$FD,$00,$00,$03,$03,$03,$4E
    dc.b    $08,$00,$00,$04,$00,$00,$FC,$FC,$00,$00,$03,$4F
    dc.b    $08,$00,$00,$00,$00,$00,$00,$00,$00,$00,$03,$50
    dc.b    $08,$00,$FF,$FA,$00,$00,$06,$06,$00,$00,$03,$51
    dc.b    $08,$00,$FF,$F9,$FF,$FF,$07,$07,$01,$01,$03,$52
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 27920

script_2792A:                    ; 2792A  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur  16  flags 1  dx    8  dy    0  quadro  791   caixa [-18, 2, -50, 0]
    dc.b    $10,$01,$00,$08,$00,$00,$EE,$02,$CE,$00,$03,$17
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 27938

script_27942:                    ; 27942  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   5  flags 1  dx    8  dy    0  quadro  791   caixa [-18, 2, -50, 0]
    ; dur   4  flags 1  dx    9  dy    0  quadro  792   caixa [-19, 1, -50, 0]
    ; dur   4  flags 1  dx    8  dy    3  quadro  793   caixa [-18, 2, -53, -3]
    ; dur   5  flags 1  dx    8  dy    7  quadro  794   caixa [-18, 2, -57, -7]
    ; dur   4  flags 1  dx    9  dy    5  quadro  795   caixa [-19, 1, -55, -5]
    ; dur   4  flags 1  dx    8  dy    2  quadro  796   caixa [-18, 2, -52, -2]
    dc.b    $05,$01,$00,$08,$00,$00,$EE,$02,$CE,$00,$03,$17
    dc.b    $04,$01,$00,$09,$00,$00,$ED,$01,$CE,$00,$03,$18
    dc.b    $04,$01,$00,$08,$00,$03,$EE,$02,$CB,$FD,$03,$19
    dc.b    $05,$01,$00,$08,$00,$07,$EE,$02,$C7,$F9,$03,$1A
    dc.b    $04,$01,$00,$09,$00,$05,$ED,$01,$C9,$FB,$03,$1B
    dc.b    $04,$01,$00,$08,$00,$02,$EE,$02,$CC,$FE,$03,$1C
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2798C

script_27996:                    ; 27996  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   4  flags 1  dx    8  dy    2  quadro  796   caixa [-18, 2, -52, -2]
    ; dur   4  flags 1  dx    9  dy    5  quadro  795   caixa [-19, 1, -55, -5]
    ; dur   5  flags 1  dx    8  dy    7  quadro  794   caixa [-18, 2, -57, -7]
    ; dur   4  flags 1  dx    8  dy    3  quadro  793   caixa [-18, 2, -53, -3]
    ; dur   4  flags 1  dx    9  dy    0  quadro  792   caixa [-19, 1, -50, 0]
    ; dur   5  flags 1  dx    8  dy    0  quadro  791   caixa [-18, 2, -50, 0]
    dc.b    $04,$01,$00,$08,$00,$02,$EE,$02,$CC,$FE,$03,$1C
    dc.b    $04,$01,$00,$09,$00,$05,$ED,$01,$C9,$FB,$03,$1B
    dc.b    $05,$01,$00,$08,$00,$07,$EE,$02,$C7,$F9,$03,$1A
    dc.b    $04,$01,$00,$08,$00,$03,$EE,$02,$CB,$FD,$03,$19
    dc.b    $04,$01,$00,$09,$00,$00,$ED,$01,$CE,$00,$03,$18
    dc.b    $05,$01,$00,$08,$00,$00,$EE,$02,$CE,$00,$03,$17
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 279E0

script_279EA:                    ; 279EA  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   5  flags 1  dx    0  dy    7  quadro  779   caixa [-10, 10, -57, -7]
    ; dur   4  flags 1  dx    0  dy    2  quadro  774   caixa [-10, 10, -52, -2]
    ; dur   4  flags 1  dx    1  dy    3  quadro  775   caixa [-11, 9, -53, -3]
    ; dur   5  flags 1  dx   -2  dy    6  quadro  776   caixa [-8, 12, -56, -6]
    ; dur   4  flags 1  dx    0  dy    4  quadro  777   caixa [-10, 10, -54, -4]
    ; dur   4  flags 1  dx    1  dy    5  quadro  778   caixa [-11, 9, -55, -5]
    dc.b    $05,$01,$00,$00,$00,$07,$F6,$0A,$C7,$F9,$03,$0B
    dc.b    $04,$01,$00,$00,$00,$02,$F6,$0A,$CC,$FE,$03,$06
    dc.b    $04,$01,$00,$01,$00,$03,$F5,$09,$CB,$FD,$03,$07
    dc.b    $05,$01,$FF,$FE,$00,$06,$F8,$0C,$C8,$FA,$03,$08
    dc.b    $04,$01,$00,$00,$00,$04,$F6,$0A,$CA,$FC,$03,$09
    dc.b    $04,$01,$00,$01,$00,$05,$F5,$09,$C9,$FB,$03,$0A
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 27A34

script_27A3E:                    ; 27A3E  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   4  flags 1  dx    1  dy    5  quadro  778   caixa [-11, 9, -55, -5]
    ; dur   4  flags 1  dx    0  dy    4  quadro  777   caixa [-10, 10, -54, -4]
    ; dur   5  flags 1  dx   -2  dy    6  quadro  776   caixa [-8, 12, -56, -6]
    ; dur   4  flags 1  dx    1  dy    3  quadro  775   caixa [-11, 9, -53, -3]
    ; dur   4  flags 1  dx    0  dy    2  quadro  774   caixa [-10, 10, -52, -2]
    ; dur   5  flags 1  dx    0  dy    7  quadro  779   caixa [-10, 10, -57, -7]
    dc.b    $04,$01,$00,$01,$00,$05,$F5,$09,$C9,$FB,$03,$0A
    dc.b    $04,$01,$00,$00,$00,$04,$F6,$0A,$CA,$FC,$03,$09
    dc.b    $05,$01,$FF,$FE,$00,$06,$F8,$0C,$C8,$FA,$03,$08
    dc.b    $04,$01,$00,$01,$00,$03,$F5,$09,$CB,$FD,$03,$07
    dc.b    $04,$01,$00,$00,$00,$02,$F6,$0A,$CC,$FE,$03,$06
    dc.b    $05,$01,$00,$00,$00,$07,$F6,$0A,$C7,$F9,$03,$0B
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 27A88

script_27A92:                    ; 27A92  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   3  flags 1  dx    0  dy    0  quadro  797   caixa [-10, 10, -50, 0]
    ; dur   3  flags 1  dx    0  dy    0  quadro  798   caixa [-10, 10, -50, 0]
    ; dur   6  flags 1  dx    0  dy    0  quadro  799   caixa [-10, 10, -50, 0]
    ; dur   3  flags 1  dx    0  dy    0  quadro  800   caixa [-10, 10, -50, 0]
    ; dur   3  flags 1  dx    0  dy    0  quadro  801   caixa [-10, 10, -50, 0]
    ; dur   6  flags 1  dx    0  dy    0  quadro  802   caixa [-10, 10, -50, 0]
    dc.b    $03,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$1D
    dc.b    $03,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$1E
    dc.b    $06,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$1F
    dc.b    $03,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$20
    dc.b    $03,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$21
    dc.b    $06,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$22
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 27ADC

script_27AE6:                    ; 27AE6  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   2  flags 1  dx    0  dy    0  quadro  797   caixa [-10, 10, -50, 0]
    ; dur   2  flags 1  dx    0  dy    0  quadro  798   caixa [-10, 10, -50, 0]
    ; dur   5  flags 1  dx    0  dy    0  quadro  799   caixa [-10, 10, -50, 0]
    ; dur   2  flags 1  dx    0  dy    0  quadro  800   caixa [-10, 10, -50, 0]
    ; dur   2  flags 1  dx    0  dy    0  quadro  801   caixa [-10, 10, -50, 0]
    ; dur   5  flags 1  dx    0  dy    0  quadro  802   caixa [-10, 10, -50, 0]
    dc.b    $02,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$1D
    dc.b    $02,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$1E
    dc.b    $05,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$1F
    dc.b    $02,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$20
    dc.b    $02,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$21
    dc.b    $05,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$22
    dc.w    $FFFF,$0104,$0003,$0030,$C4E0               ; 27B30

script_27B3A:                    ; 27B3A  script de 12 bytes por passo, 8 passos
    dc.w    8
    ; dur  10  flags 1  dx    4  dy    2  quadro  780   caixa [-14, 6, -52, -2]
    ; dur   4  flags 1  dx    4  dy    2  quadro  780   caixa [-14, 6, -52, -2]
    ; dur   4  flags 1  dx   17  dy    2  quadro  781   caixa [-27, -7, -52, -2]
    ; dur   1  flags 1  dx    1  dy    2  quadro  782   caixa [-11, 9, -52, -2]
    ; dur   3  flags 1  dx    1  dy    2  quadro  782   caixa [-11, 9, -52, -2]
    ; dur   4  flags 1  dx    1  dy    2  quadro  782   caixa [-11, 9, -52, -2]
    ; dur   4  flags 1  dx   17  dy    2  quadro  781   caixa [-27, -7, -52, -2]
    ; dur   2  flags 1  dx    4  dy    2  quadro  780   caixa [-14, 6, -52, -2]
    dc.b    $0A,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$0C
    dc.b    $04,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$0C
    dc.b    $04,$01,$00,$11,$00,$02,$E5,$F9,$CC,$FE,$03,$0D
    dc.b    $01,$01,$00,$01,$00,$02,$F5,$09,$CC,$FE,$03,$0E
    dc.b    $03,$01,$00,$01,$00,$02,$F5,$09,$CC,$FE,$03,$0E
    dc.b    $04,$01,$00,$01,$00,$02,$F5,$09,$CC,$FE,$03,$0E
    dc.b    $04,$01,$00,$11,$00,$02,$E5,$F9,$CC,$FE,$03,$0D
    dc.b    $02,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$0C
    dc.w    $8000,$0000,$8000,$0000,$835A,$07D8,$835B,$1BEA; 27B9C
    dc.w    $835B,$1BEA,$8000,$0000,$8000,$0000,$8000,$0000; 27BAC
    dc.w    $0104,$0003,$002D,$C4E0                     ; 27BBC

script_27BC4:                    ; 27BC4  script de 12 bytes por passo, 7 passos
    dc.w    7
    ; dur  30  flags 1  dx   -9  dy    2  quadro  783   caixa [-1, 19, -52, -2]
    ; dur   4  flags 1  dx    4  dy    2  quadro  780   caixa [-14, 6, -52, -2]
    ; dur   4  flags 1  dx   17  dy    2  quadro  781   caixa [-27, -7, -52, -2]
    ; dur   1  flags 1  dx    1  dy    2  quadro  782   caixa [-11, 9, -52, -2]
    ; dur   3  flags 1  dx    1  dy    2  quadro  782   caixa [-11, 9, -52, -2]
    ; dur   4  flags 1  dx   -9  dy    2  quadro  783   caixa [-1, 19, -52, -2]
    ; dur   2  flags 1  dx   -9  dy    2  quadro  783   caixa [-1, 19, -52, -2]
    dc.b    $1E,$01,$FF,$F7,$00,$02,$FF,$13,$CC,$FE,$03,$0F
    dc.b    $04,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$0C
    dc.b    $04,$01,$00,$11,$00,$02,$E5,$F9,$CC,$FE,$03,$0D
    dc.b    $01,$01,$00,$01,$00,$02,$F5,$09,$CC,$FE,$03,$0E
    dc.b    $03,$01,$00,$01,$00,$02,$F5,$09,$CC,$FE,$03,$0E
    dc.b    $04,$01,$FF,$F7,$00,$02,$FF,$13,$CC,$FE,$03,$0F
    dc.b    $02,$01,$FF,$F7,$00,$02,$FF,$13,$CC,$FE,$03,$0F
    dc.w    $8000,$0000,$8000,$0000,$835A,$07D8,$835B,$1BEA; 27C1A
    dc.w    $835B,$1BEA,$835C,$02E8,$8000,$0000,$0204,$0002; 27C2A
    dc.w    $0033,$C4E0                                 ; 27C3A

script_27C3E:                    ; 27C3E  script de 12 bytes por passo, 9 passos
    dc.w    9
    ; dur  30  flags 1  dx    4  dy    2  quadro  780   caixa [-14, 6, -52, -2]
    ; dur   4  flags 1  dx    0  dy    2  quadro  784   caixa [-10, 10, -52, -2]
    ; dur   1  flags 1  dx   21  dy    2  quadro  785   caixa [-31, -11, -52, -2]
    ; dur   3  flags 1  dx   21  dy    2  quadro  785   caixa [-31, -11, -52, -2]
    ; dur   4  flags 1  dx    4  dy    2  quadro  786   caixa [-14, 6, -52, -2]
    ; dur   4  flags 1  dx  -12  dy    2  quadro  787   caixa [2, 22, -52, -2]
    ; dur   4  flags 1  dx  -12  dy    2  quadro  788   caixa [2, 22, -52, -2]
    ; dur   4  flags 1  dx    4  dy    2  quadro  780   caixa [-14, 6, -52, -2]
    ; dur   2  flags 1  dx    4  dy    2  quadro  780   caixa [-14, 6, -52, -2]
    dc.b    $1E,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$0C
    dc.b    $04,$01,$00,$00,$00,$02,$F6,$0A,$CC,$FE,$03,$10
    dc.b    $01,$01,$00,$15,$00,$02,$E1,$F5,$CC,$FE,$03,$11
    dc.b    $03,$01,$00,$15,$00,$02,$E1,$F5,$CC,$FE,$03,$11
    dc.b    $04,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$12
    dc.b    $04,$01,$FF,$F4,$00,$02,$02,$16,$CC,$FE,$03,$13
    dc.b    $04,$01,$FF,$F4,$00,$02,$02,$16,$CC,$FE,$03,$14
    dc.b    $04,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$0C
    dc.b    $02,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$0C
    dc.w    $8000,$0000,$835D,$F2E1,$835E,$00EF,$835E,$00EF; 27CAC
    dc.w    $835F,$22E1,$8360,$FED8,$8361,$EBD6,$8362,$E8CB; 27CBC
    dc.w    $8000,$0000,$0304,$0003,$0026,$C4E0         ; 27CCC

script_27CD8:                    ; 27CD8  script de 12 bytes por passo, 7 passos
    dc.w    7
    ; dur  60  flags 1  dx   -5  dy    2  quadro  823   caixa [-5, 15, -52, -2]
    ; dur   4  flags 1  dx   -5  dy    2  quadro  823   caixa [-5, 15, -52, -2]
    ; dur   2  flags 1  dx    4  dy    2  quadro  824   caixa [-14, 6, -52, -2]
    ; dur   1  flags 1  dx    6  dy    2  quadro  825   caixa [-16, 4, -52, -2]
    ; dur   7  flags 1  dx    6  dy    2  quadro  825   caixa [-16, 4, -52, -2]
    ; dur   4  flags 1  dx    4  dy    2  quadro  824   caixa [-14, 6, -52, -2]
    ; dur   4  flags 1  dx   -5  dy    2  quadro  823   caixa [-5, 15, -52, -2]
    dc.b    $3C,$01,$FF,$FB,$00,$02,$FB,$0F,$CC,$FE,$03,$37
    dc.b    $04,$01,$FF,$FB,$00,$02,$FB,$0F,$CC,$FE,$03,$37
    dc.b    $02,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$38
    dc.b    $01,$01,$00,$06,$00,$02,$F0,$04,$CC,$FE,$03,$39
    dc.b    $07,$01,$00,$06,$00,$02,$F0,$04,$CC,$FE,$03,$39
    dc.b    $04,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$38
    dc.b    $04,$01,$FF,$FB,$00,$02,$FB,$0F,$CC,$FE,$03,$37
    dc.w    $FFFF,$0404,$0002,$0026,$C4E0               ; 27D2E

script_27D38:                    ; 27D38  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur  60  flags 1  dx   -5  dy    2  quadro  823   caixa [-5, 15, -52, -2]
    ; dur   2  flags 1  dx    4  dy    2  quadro  824   caixa [-14, 6, -52, -2]
    ; dur   1  flags 1  dx    6  dy    2  quadro  825   caixa [-16, 4, -52, -2]
    ; dur   7  flags 1  dx    6  dy    2  quadro  825   caixa [-16, 4, -52, -2]
    ; dur   4  flags 1  dx    4  dy    2  quadro  824   caixa [-14, 6, -52, -2]
    ; dur   4  flags 1  dx   -5  dy    2  quadro  823   caixa [-5, 15, -52, -2]
    dc.b    $3C,$01,$FF,$FB,$00,$02,$FB,$0F,$CC,$FE,$03,$37
    dc.b    $02,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$38
    dc.b    $01,$01,$00,$06,$00,$02,$F0,$04,$CC,$FE,$03,$39
    dc.b    $07,$01,$00,$06,$00,$02,$F0,$04,$CC,$FE,$03,$39
    dc.b    $04,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$38
    dc.b    $04,$01,$FF,$FB,$00,$02,$FB,$0F,$CC,$FE,$03,$37
    dc.w    $FFFF,$0508,$0004,$0034,$C4F0               ; 27D82

script_27D8C:                    ; 27D8C  script de 12 bytes por passo, 9 passos
    dc.w    9
    ; dur  10  flags 1  dx    4  dy    2  quadro  780   caixa [-14, 6, -52, -2]
    ; dur   4  flags 1  dx   -4  dy    2  quadro  804   caixa [-6, 14, -52, -2]
    ; dur   4  flags 1  dx    0  dy    2  quadro  805   caixa [-10, 10, -52, -2]
    ; dur   4  flags 1  dx   13  dy    2  quadro  806   caixa [-23, -3, -52, -2]
    ; dur   1  flags 1  dx   17  dy    2  quadro  807   caixa [-27, -7, -52, -2]
    ; dur   3  flags 1  dx   17  dy    2  quadro  807   caixa [-27, -7, -52, -2]
    ; dur   4  flags 1  dx   -1  dy    2  quadro  808   caixa [-9, 11, -52, -2]
    ; dur   4  flags 1  dx    4  dy    2  quadro  780   caixa [-14, 6, -52, -2]
    ; dur   4  flags 1  dx    4  dy    2  quadro  780   caixa [-14, 6, -52, -2]
    dc.b    $0A,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$0C
    dc.b    $04,$01,$FF,$FC,$00,$02,$FA,$0E,$CC,$FE,$03,$24
    dc.b    $04,$01,$00,$00,$00,$02,$F6,$0A,$CC,$FE,$03,$25
    dc.b    $04,$01,$00,$0D,$00,$02,$E9,$FD,$CC,$FE,$03,$26
    dc.b    $01,$01,$00,$11,$00,$02,$E5,$F9,$CC,$FE,$03,$27
    dc.b    $03,$01,$00,$11,$00,$02,$E5,$F9,$CC,$FE,$03,$27
    dc.b    $04,$01,$FF,$FF,$00,$02,$F7,$0B,$CC,$FE,$03,$28
    dc.b    $04,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$0C
    dc.b    $04,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$0C
    dc.w    $8000,$0000,$8000,$0000,$8363,$F3EB,$8364,$FEF4; 27DFA
    dc.w    $8365,$13EC,$8365,$13EC,$8366,$13C2,$8367,$EFC8; 27E0A
    dc.w    $8000,$0000,$0508,$0004,$0028,$C4F0         ; 27E1A

script_27E26:                    ; 27E26  script de 12 bytes por passo, 8 passos
    dc.w    8
    ; dur  10  flags 1  dx    8  dy    0  quadro  791   caixa [-18, 2, -50, 0]
    ; dur   4  flags 1  dx    1  dy   -1  quadro  826   caixa [-11, 9, -49, 1]
    ; dur   4  flags 1  dx    3  dy   -1  quadro  827   caixa [-13, 7, -49, 1]
    ; dur   4  flags 1  dx    6  dy   -1  quadro  828   caixa [-16, 4, -49, 1]
    ; dur   1  flags 1  dx    7  dy   -1  quadro  829   caixa [-17, 3, -49, 1]
    ; dur  15  flags 1  dx    7  dy   -1  quadro  829   caixa [-17, 3, -49, 1]
    ; dur   8  flags 1  dx    6  dy   -1  quadro  828   caixa [-16, 4, -49, 1]
    ; dur   8  flags 1  dx    3  dy   -1  quadro  827   caixa [-13, 7, -49, 1]
    dc.b    $0A,$01,$00,$08,$00,$00,$EE,$02,$CE,$00,$03,$17
    dc.b    $04,$01,$00,$01,$FF,$FF,$F5,$09,$CF,$01,$03,$3A
    dc.b    $04,$01,$00,$03,$FF,$FF,$F3,$07,$CF,$01,$03,$3B
    dc.b    $04,$01,$00,$06,$FF,$FF,$F0,$04,$CF,$01,$03,$3C
    dc.b    $01,$01,$00,$07,$FF,$FF,$EF,$03,$CF,$01,$03,$3D
    dc.b    $0F,$01,$00,$07,$FF,$FF,$EF,$03,$CF,$01,$03,$3D
    dc.b    $08,$01,$00,$06,$FF,$FF,$F0,$04,$CF,$01,$03,$3C
    dc.b    $08,$01,$00,$03,$FF,$FF,$F3,$07,$CF,$01,$03,$3B
    dc.w    $FFFF,$0510,$0006,$F820,$CEEC               ; 27E88

script_27E92:                    ; 27E92  script de 12 bytes por passo, 11 passos
    dc.w    11
    ; dur  10  flags 1  dx    4  dy    2  quadro  780   caixa [-14, 6, -52, -2]
    ; dur   4  flags 0  dx   -4  dy    2  quadro  780   caixa [-6, 14, -52, -2]
    ; dur   4  flags 0  dx    2  dy    2  quadro  835   caixa [-12, 8, -52, -2]
    ; dur   4  flags 0  dx    2  dy    1  quadro  836   caixa [-12, 8, -51, -1]
    ; dur   4  flags 0  dx   14  dy    1  quadro  837   caixa [-24, -4, -51, -1]
    ; dur   4  flags 0  dx   22  dy    0  quadro  838   caixa [-32, -12, -50, 0]
    ; dur   1  flags 0  dx   38  dy    0  quadro  839   caixa [-48, -28, -50, 0]
    ; dur   5  flags 0  dx   38  dy    0  quadro  839   caixa [-48, -28, -50, 0]
    ; dur   8  flags 0  dx   38  dy    0  quadro  839   caixa [-48, -28, -50, 0]
    ; dur   8  flags 0  dx   24  dy   -1  quadro  840   caixa [-34, -14, -49, 1]
    ; dur   8  flags 0  dx   14  dy   -1  quadro  841   caixa [-24, -4, -49, 1]
    dc.b    $0A,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$03,$0C
    dc.b    $04,$00,$FF,$FC,$00,$02,$FA,$0E,$CC,$FE,$03,$0C
    dc.b    $04,$00,$00,$02,$00,$02,$F4,$08,$CC,$FE,$03,$43
    dc.b    $04,$00,$00,$02,$00,$01,$F4,$08,$CD,$FF,$03,$44
    dc.b    $04,$00,$00,$0E,$00,$01,$E8,$FC,$CD,$FF,$03,$45
    dc.b    $04,$00,$00,$16,$00,$00,$E0,$F4,$CE,$00,$03,$46
    dc.b    $01,$00,$00,$26,$00,$00,$D0,$E4,$CE,$00,$03,$47
    dc.b    $05,$00,$00,$26,$00,$00,$D0,$E4,$CE,$00,$03,$47
    dc.b    $08,$00,$00,$26,$00,$00,$D0,$E4,$CE,$00,$03,$47
    dc.b    $08,$00,$00,$18,$FF,$FF,$DE,$F2,$CF,$01,$03,$48
    dc.b    $08,$00,$00,$0E,$FF,$FF,$E8,$FC,$CF,$01,$03,$49
    dc.w    $8000,$0000,$0000,$0000,$030C,$FA00,$0343,$FE00; 27F18
    dc.w    $0344,$F500,$0345,$F4FF,$0346,$F000,$0346,$F000; 27F28
    dc.w    $0000,$0000,$0000,$0000,$0000,$0000,$0508,$0000; 27F38
    dc.w    $0010,$D0F0                                 ; 27F48

script_27F4C:                    ; 27F4C  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur   8  flags 1  dx    0  dy    0  quadro  803   caixa [-10, 10, -50, 0]
    dc.b    $08,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$23
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 27F5A

script_27F64:                    ; 27F64  script de 12 bytes por passo, 5 passos
    dc.w    5
    ; dur   8  flags 1  dx    4  dy    0  quadro  809   caixa [-14, 6, -50, 0]
    ; dur   4  flags 1  dx    4  dy    0  quadro  810   caixa [-14, 6, -50, 0]
    ; dur  60  flags 1  dx    0  dy    0  quadro  811   caixa [-10, 10, -50, 0]
    ; dur  60  flags 1  dx    8  dy    0  quadro  812   caixa [-18, 2, -50, 0]
    ; dur   8  flags 1  dx    4  dy    0  quadro  809   caixa [-14, 6, -50, 0]
    dc.b    $08,$01,$00,$04,$00,$00,$F2,$06,$CE,$00,$03,$29
    dc.b    $04,$01,$00,$04,$00,$00,$F2,$06,$CE,$00,$03,$2A
    dc.b    $3C,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$2B
    dc.b    $3C,$01,$00,$08,$00,$00,$EE,$02,$CE,$00,$03,$2C
    dc.b    $08,$01,$00,$04,$00,$00,$F2,$06,$CE,$00,$03,$29
    dc.w    $FFFF,$0508,$0004,$002C,$C8F8               ; 27FA2

script_27FAC:                    ; 27FAC  script de 12 bytes por passo, 7 passos
    dc.w    7
    ; dur   8  flags 1  dx    4  dy    0  quadro  809   caixa [-14, 6, -50, 0]
    ; dur   4  flags 1  dx    4  dy    0  quadro  810   caixa [-14, 6, -50, 0]
    ; dur  16  flags 1  dx    0  dy    0  quadro  811   caixa [-10, 10, -50, 0]
    ; dur   4  flags 1  dx    8  dy    0  quadro  812   caixa [-18, 2, -50, 0]
    ; dur   4  flags 1  dx   16  dy    0  quadro  813   caixa [-26, -6, -50, 0]
    ; dur 255  flags 1  dx   16  dy    0  quadro  813   caixa [-26, -6, -50, 0]
    ; dur 255  flags 1  dx   16  dy    0  quadro  813   caixa [-26, -6, -50, 0]
    dc.b    $08,$01,$00,$04,$00,$00,$F2,$06,$CE,$00,$03,$29
    dc.b    $04,$01,$00,$04,$00,$00,$F2,$06,$CE,$00,$03,$2A
    dc.b    $10,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$2B
    dc.b    $04,$01,$00,$08,$00,$00,$EE,$02,$CE,$00,$03,$2C
    dc.b    $04,$01,$00,$10,$00,$00,$E6,$FA,$CE,$00,$03,$2D
    dc.b    $FF,$01,$00,$10,$00,$00,$E6,$FA,$CE,$00,$03,$2D
    dc.b    $FF,$01,$00,$10,$00,$00,$E6,$FA,$CE,$00,$03,$2D
    dc.w    $8000,$0000,$8000,$0000,$8000,$0000,$8315,$EFC3; 28002
    dc.w    $8316,$08F2,$8000,$0000,$8000,$0000,$0510,$0005; 28012
    dc.w    $0014,$F000                                 ; 28022

script_28026:                    ; 28026  script de 12 bytes por passo, 7 passos
    dc.w    7
    ; dur   8  flags 1  dx    4  dy    0  quadro  809   caixa [-14, 6, -50, 0]
    ; dur   4  flags 1  dx    4  dy    0  quadro  810   caixa [-14, 6, -50, 0]
    ; dur  16  flags 1  dx    0  dy    0  quadro  811   caixa [-10, 10, -50, 0]
    ; dur   4  flags 1  dx    8  dy    0  quadro  812   caixa [-18, 2, -50, 0]
    ; dur   4  flags 1  dx   16  dy    0  quadro  813   caixa [-26, -6, -50, 0]
    ; dur 255  flags 1  dx    4  dy    0  quadro  814   caixa [-14, 6, -50, 0]
    ; dur 255  flags 1  dx    4  dy    0  quadro  814   caixa [-14, 6, -50, 0]
    dc.b    $08,$01,$00,$04,$00,$00,$F2,$06,$CE,$00,$03,$29
    dc.b    $04,$01,$00,$04,$00,$00,$F2,$06,$CE,$00,$03,$2A
    dc.b    $10,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$2B
    dc.b    $04,$01,$00,$08,$00,$00,$EE,$02,$CE,$00,$03,$2C
    dc.b    $04,$01,$00,$10,$00,$00,$E6,$FA,$CE,$00,$03,$2D
    dc.b    $FF,$01,$00,$04,$00,$00,$F2,$06,$CE,$00,$03,$2E
    dc.b    $FF,$01,$00,$04,$00,$00,$F2,$06,$CE,$00,$03,$2E
    dc.w    $8000,$0000,$8000,$0000,$8000,$0000,$8315,$EFC3; 2807C
    dc.w    $8316,$08F2,$8000,$0000,$8000,$0000,$0000,$00FF; 2808C
    dc.w    $0000,$0000                                 ; 2809C

script_280A0:                    ; 280A0  script de 12 bytes por passo, 2 passos
    dc.w    2
    ; dur  60  flags 1  dx    4  dy    0  quadro  817   caixa [-14, 6, -50, 0]
    ; dur  16  flags 1  dx   -8  dy    0  quadro  816   caixa [-2, 18, -50, 0]
    dc.b    $3C,$01,$00,$04,$00,$00,$F2,$06,$CE,$00,$03,$31
    dc.b    $10,$01,$FF,$F8,$00,$00,$FE,$12,$CE,$00,$03,$30
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 280BA

script_280C4:                    ; 280C4  script de 12 bytes por passo, 3 passos
    dc.w    3
    ; dur  60  flags 1  dx    4  dy    0  quadro  818   caixa [-14, 6, -40, 0]
    ; dur  16  flags 1  dx   -8  dy    0  quadro  816   caixa [-2, 18, -50, 0]
    ; dur   6  flags 1  dx    4  dy    0  quadro  817   caixa [-14, 6, -50, 0]
    dc.b    $3C,$01,$00,$04,$00,$00,$F2,$06,$D8,$00,$03,$32
    dc.b    $10,$01,$FF,$F8,$00,$00,$FE,$12,$CE,$00,$03,$30
    dc.b    $06,$01,$00,$04,$00,$00,$F2,$06,$CE,$00,$03,$31
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 280EA

script_280F4:                    ; 280F4  script de 12 bytes por passo, 2 passos
    dc.w    2
    ; dur  60  flags 1  dx    4  dy    0  quadro  818   caixa [-14, 6, -40, 0]
    ; dur  16  flags 1  dx    4  dy    0  quadro  819   caixa [-14, 6, -40, 0]
    dc.b    $3C,$01,$00,$04,$00,$00,$F2,$06,$D8,$00,$03,$32
    dc.b    $10,$01,$00,$04,$00,$00,$F2,$06,$D8,$00,$03,$33
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2810E

script_28118:                    ; 28118  script de 12 bytes por passo, 5 passos
    dc.w    5
    ; dur   8  flags 1  dx    0  dy   12  quadro  820   caixa [-10, 10, -62, -12]
    ; dur   8  flags 1  dx   -8  dy    0  quadro  816   caixa [-2, 18, -50, 0]
    ; dur  16  flags 1  dx    0  dy    0  quadro  851   caixa [-10, 10, -50, 0]
    ; dur 255  flags 1  dx  -10  dy    0  quadro  852   caixa [0, 20, -50, 0]
    ; dur 255  flags 1  dx  -10  dy    0  quadro  852   caixa [0, 20, -50, 0]
    dc.b    $08,$01,$00,$00,$00,$0C,$F6,$0A,$C2,$F4,$03,$34
    dc.b    $08,$01,$FF,$F8,$00,$00,$FE,$12,$CE,$00,$03,$30
    dc.b    $10,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$03,$53
    dc.b    $FF,$01,$FF,$F6,$00,$00,$00,$14,$CE,$00,$03,$54
    dc.b    $FF,$01,$FF,$F6,$00,$00,$00,$14,$CE,$00,$03,$54
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 28156

script_28160:                    ; 28160  script de 12 bytes por passo, 7 passos
    dc.w    7
    ; dur  12  flags 1  dx  -36  dy    0  quadro  818   caixa [26, 46, -40, 0]
    ; dur  12  flags 0  dx    0  dy  -16  quadro  842   caixa [0, 0, 16, 16]
    ; dur  24  flags 0  dx   10  dy  -18  quadro  843   caixa [-10, -10, 18, 18]
    ; dur   8  flags 0  dx   -2  dy  -10  quadro  844   caixa [2, 2, 10, 10]
    ; dur   1  flags 0  dx  -32  dy  -48  quadro  845   caixa [32, 32, 48, 48]
    ; dur 255  flags 0  dx   10  dy    0  quadro  845   caixa [-10, -10, 0, 0]
    ; dur 255  flags 0  dx   10  dy    0  quadro  845   caixa [-10, -10, 0, 0]
    dc.b    $0C,$01,$FF,$DC,$00,$00,$1A,$2E,$D8,$00,$03,$32
    dc.b    $0C,$00,$00,$00,$FF,$F0,$00,$00,$10,$10,$03,$4A
    dc.b    $18,$00,$00,$0A,$FF,$EE,$F6,$F6,$12,$12,$03,$4B
    dc.b    $08,$00,$FF,$FE,$FF,$F6,$02,$02,$0A,$0A,$03,$4C
    dc.b    $01,$00,$FF,$E0,$FF,$D0,$20,$20,$30,$30,$03,$4D
    dc.b    $FF,$00,$00,$0A,$00,$00,$F6,$F6,$00,$00,$03,$4D
    dc.b    $FF,$00,$00,$0A,$00,$00,$F6,$F6,$00,$00,$03,$4D
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 281B6

script_281C0:                    ; 281C0  script de 12 bytes por passo, 3 passos
    dc.w    3
    ; dur  16  flags 1  dx    0  dy    2  quadro  822   caixa [0, 0, -2, -2]
    ; dur  60  flags 1  dx  -24  dy   12  quadro  820   caixa [14, 34, -62, -12]
    ; dur  16  flags 1  dx  -17  dy    6  quadro  821   caixa [17, 17, -6, -6]
    dc.b    $10,$01,$00,$00,$00,$02,$00,$00,$FE,$FE,$03,$36
    dc.b    $3C,$01,$FF,$E8,$00,$0C,$0E,$22,$C2,$F4,$03,$34
    dc.b    $10,$01,$FF,$EF,$00,$06,$11,$11,$FA,$FA,$03,$35
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 281E6

script_281F0:                    ; 281F0  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur  60  flags 1  dx    0  dy   12  quadro  820   caixa [-10, 10, -62, -12]
    dc.b    $3C,$01,$00,$00,$00,$0C,$F6,$0A,$C2,$F4,$03,$34
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 281FE

script_28208:                    ; 28208  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur  60  flags 1  dx    0  dy   12  quadro  820   caixa [-10, 10, -62, -12]
    dc.b    $3C,$01,$00,$00,$00,$0C,$F6,$0A,$C2,$F4,$03,$34
    dc.w    $FFFF,$4E71,$4E71                           ; 28216
