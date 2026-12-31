; ====================================================================================================
; Golden Axe (Sega System 16B) - Soldado de elmo e clava, todas as cores
; ROM do 68000: $18B28 a $1C845
; A6 = objeto em execucao; campos e variaveis identificados aparecem nos comentarios.
; ====================================================================================================

; --------------------------------------------------------------------------------
cria_objeto_18B28:
    move.b  #$8, $70(a6)                            ; 18B28  1d7c00080070  energia
    move.b  #$1b, $b(a6)                            ; 18B2E  1d7c001b000b  paleta
    move.b  #$0, $3f(a6)                            ; 18B34  1d7c0000003f  variante
    bra.b   loc_18B62                               ; 18B3A  6026

; --------------------------------------------------------------------------------
cria_objeto_18B3C:
    move.b  #$10, $70(a6)                           ; 18B3C  1d7c00100070  energia
    move.b  #$18, $b(a6)                            ; 18B42  1d7c0018000b  paleta
    move.b  #$1, $3f(a6)                            ; 18B48  1d7c0001003f  variante
    bra.b   loc_18B62                               ; 18B4E  6012

; --------------------------------------------------------------------------------
cria_objeto_18B50:
    move.b  #$10, $70(a6)                           ; 18B50  1d7c00100070  energia
    move.b  #$1d, $b(a6)                            ; 18B56  1d7c001d000b  paleta
    move.b  #$2, $3f(a6)                            ; 18B5C  1d7c0002003f  variante
loc_18B62:
    bsr.b   sub_18B72                               ; 18B62  610e
    jsr     sub_0C174                               ; 18B64  4eb90000c174
    moveq   #$20, d0                                ; 18B6A  7020
    jmp     cria_arma                               ; 18B6C  4ef90000aeb0

; --------------------------------------------------------------------------------
sub_18B72:
    lea.l   $18c98(pc), a0                          ; 18B72  41fa0124  soldado_de_elmo
    move.l  a0, $2(a6)                              ; 18B76  2d480002  manipulador
    lea.l   $199e0(pc), a0                          ; 18B7A  41fa0e64  script_199E0
    move.l  a0, $28(a6)                             ; 18B7E  2d480028  script
    move.w  #$f808, $52(a6)                         ; 18B82  3d7cf8080052
    move.b  #$1, $24(a6)                            ; 18B88  1d7c00010024  duracao_do_passo
    move.b  #$ff, $71(a6)                           ; 18B8E  1d7c00ff0071
    move.b  #$13, $73(a6)                           ; 18B94  1d7c00130073  golpes_que_da
    move.b  #$7f, $72(a6)                           ; 18B9A  1d7c007f0072  golpes_que_recebe
    jmp     aloca_paleta                            ; 18BA0  4ef900003f6e

; --------------------------------------------------------------------------------
cria_objeto_18BA6:
    move.b  #$10, $70(a6)                           ; 18BA6  1d7c00100070  energia
    move.b  #$18, $b(a6)                            ; 18BAC  1d7c0018000b  paleta
    move.b  #$1, $3f(a6)                            ; 18BB2  1d7c0001003f  variante
    bsr.b   sub_18B72                               ; 18BB8  61b8
    addi.w  #$1c, $10(a6)                           ; 18BBA  066e001c0010  x
    lea.l   $18bfc(pc), a0                          ; 18BC0  41fa003a  soldado_de_elmo_de_costas
    move.l  a0, $2(a6)                              ; 18BC4  2d480002  manipulador
    lea.l   $199bc(pc), a0                          ; 18BC8  41fa0df2  script_199BC
    move.l  a0, $28(a6)                             ; 18BCC  2d480028  script
    move.b  #$80, $c(a6)                            ; 18BD0  1d7c0080000c  direcao(b7)/costas(b4)
    move.w  #$1e0, $26(a6)                          ; 18BD6  3d7c01e00026  temporizador
    lea.l   $eca8.w, a0                             ; 18BDC  41f8eca8
    move.w  $74(a6), d0                             ; 18BE0  302e0074  parametro_de_aparicao
    andi.w  #$7, d0                                 ; 18BE4  02400007
    move.b  #$ff, (a0, d0.w)                        ; 18BE8  11bc00ff0000
    jsr     sub_0C174                               ; 18BEE  4eb90000c174
    moveq   #$20, d0                                ; 18BF4  7020
    jmp     cria_arma                               ; 18BF6  4ef90000aeb0

; --------------------------------------------------------------------------------
; Manipulador de objeto.
soldado_de_elmo_de_costas:
    tst.b   $ec9f.w                                 ; 18BFC  4a38ec9f  magia_em_curso
    beq.b   loc_18C08                               ; 18C00  6706
    jmp     sub_0A8A0                               ; 18C02  4ef90000a8a0
loc_18C08:
    jsr     restaura_posicao                        ; 18C08  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    jsr     ia_sorteia_temperamento                 ; 18C0E  4eb900018c76  A cada 128 quadros troca +$3D.
    bclr.b  #$7, $d(a6)                             ; 18C14  08ae0007000d
    subq.w  #$1, $26(a6)                            ; 18C1A  536e0026  temporizador
    tst.b   $79(a6)                                 ; 18C1E  4a2e0079  golpe_recebido
    bne.b   loc_18C42                               ; 18C22  661e
    tst.b   $23(a6)                                 ; 18C24  4a2e0023  passo_do_script
    bne.w   inimigo_atualiza                        ; 18C28  66000bc2
    tst.w   $26(a6)                                 ; 18C2C  4a6e0026  temporizador
    bmi.b   loc_18C42                               ; 18C30  6b10
    move.w  $ed32.w, d0                             ; 18C32  3038ed32  camera_x
    addi.w  #$bc, d0                                ; 18C36  064000bc
    cmp.w   $10(a6), d0                             ; 18C3A  b06e0010  x
    bcs.w   inimigo_atualiza                        ; 18C3E  65000bac
loc_18C42:
    lea.l   $eca8.w, a0                             ; 18C42  41f8eca8
    move.w  $74(a6), d0                             ; 18C46  302e0074  parametro_de_aparicao
    andi.w  #$7, d0                                 ; 18C4A  02400007
    clr.b   (a0, d0.w)                              ; 18C4E  42300000
    lea.l   $18c98(pc), a0                          ; 18C52  41fa0044  soldado_de_elmo
    move.l  a0, $2(a6)                              ; 18C56  2d480002  manipulador
    move.b  #$0, $22(a6)                            ; 18C5A  1d7c00000022  estado
    lea.l   $199e0(pc), a0                          ; 18C60  41fa0d7e  script_199E0
    move.l  a0, $28(a6)                             ; 18C64  2d480028  script
    clr.b   $23(a6)                                 ; 18C68  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 18C6C  1d7c00010024  duracao_do_passo
    bra.w   soldado_de_elmo                         ; 18C72  60000024

; --------------------------------------------------------------------------------
; A cada 128 quadros troca +$3D.
ia_sorteia_temperamento:
    move.b  $8(a6), d0                              ; 18C76  102e0008  numero_do_slot
    rol.w   #$3, d0                                 ; 18C7A  e758
    andi.w  #$70, d0                                ; 18C7C  02400070
    move.b  $ec2b.w, d1                             ; 18C80  1238ec2b  contador_de_quadros_baixo
    andi.w  #$7f, d1                                ; 18C84  0241007f
    cmp.b   d0, d1                                  ; 18C88  b200
    bne.b   loc_18C96                               ; 18C8A  660a
    move.w  $ec2a.w, d0                             ; 18C8C  3038ec2a  contador_de_quadros
    ror.w   #$7, d0                                 ; 18C90  ee58
    move.b  d0, $3d(a6)                             ; 18C92  1d40003d  temperamento
loc_18C96:
    rts                                             ; 18C96  4e75

; --------------------------------------------------------------------------------
; Manipulador: dano, estado e IA.
soldado_de_elmo:
    tst.b   $eccc.w                                 ; 18C98  4a38eccc
    beq.b   loc_18CB4                               ; 18C9C  6716
    cmpi.b  #$e, $22(a6)                            ; 18C9E  0c2e000e0022  estado
    beq.b   loc_18CB4                               ; 18CA4  670e
    cmpi.b  #$f, $22(a6)                            ; 18CA6  0c2e000f0022  estado
    beq.b   loc_18CB4                               ; 18CAC  6706
    jmp     sub_0A83A                               ; 18CAE  4ef90000a83a
loc_18CB4:
    tst.b   $ec9f.w                                 ; 18CB4  4a38ec9f  magia_em_curso
    beq.b   loc_18CD6                               ; 18CB8  671c
    cmpi.b  #$e, $22(a6)                            ; 18CBA  0c2e000e0022  estado
    beq.b   loc_18CD0                               ; 18CC0  670e
    cmpi.b  #$f, $22(a6)                            ; 18CC2  0c2e000f0022  estado
    beq.b   loc_18CD0                               ; 18CC8  6706
    jmp     sub_0A8A0                               ; 18CCA  4ef90000a8a0
loc_18CD0:
    jmp     desenha_base_centro                     ; 18CD0  4ef9000041fa
loc_18CD6:
    tst.b   $64(a6)                                 ; 18CD6  4a2e0064  espera
    beq.b   loc_18CF8                               ; 18CDA  671c
    subq.b  #$1, $64(a6)                            ; 18CDC  532e0064  espera
    move.b  $58(a6), d0                             ; 18CE0  102e0058  colisao
    andi.b  #$c0, d0                                ; 18CE4  020000c0
    bne.b   loc_18CF8                               ; 18CE8  660e
    cmpi.b  #$8, $64(a6)                            ; 18CEA  0c2e00080064  espera
    bcs.b   loc_18CF8                               ; 18CF0  6506
    move.b  #$7, $64(a6)                            ; 18CF2  1d7c00070064  espera
loc_18CF8:
    jsr     restaura_posicao                        ; 18CF8  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    jsr     ia_sorteia_temperamento                 ; 18CFE  4eb900018c76  A cada 128 quadros troca +$3D.
    bclr.b  #$7, $d(a6)                             ; 18D04  08ae0007000d
    tst.b   $79(a6)                                 ; 18D0A  4a2e0079  golpe_recebido
    beq.b   loc_18D26                               ; 18D0E  6716
    lea.l   $19950(pc), a0                          ; 18D10  41fa0c3e  tabela_de_reacoes_elmo_1
    moveq   #$0, d0                                 ; 18D14  7000
    move.b  $79(a6), d0                             ; 18D16  102e0079  golpe_recebido
    subq.w  #$1, d0                                 ; 18D1A  5340
    add.w   d0, d0                                  ; 18D1C  d040
    add.w   d0, d0                                  ; 18D1E  d040
    movea.l (a0, d0.w), a0                          ; 18D20  20700000
    jsr     (a0)                                    ; 18D24  4e90
loc_18D26:
    btst.b  #$3, $0(a6)                             ; 18D26  082e00030000  flags
    bne.b   loc_18D5A                               ; 18D2C  662c
    cmpi.b  #$e, $22(a6)                            ; 18D2E  0c2e000e0022  estado
    beq.b   loc_18D5A                               ; 18D34  6724
    cmpi.b  #$f, $22(a6)                            ; 18D36  0c2e000f0022  estado
    beq.b   loc_18D5A                               ; 18D3C  671c
    cmpi.w  #$1500, $54(a6)                         ; 18D3E  0c6e15000054  altura_do_chao
    bcs.b   loc_18D5A                               ; 18D44  6514
    cmpi.w  #$1400, $18(a6)                         ; 18D46  0c6e14000018  y
    bcs.b   loc_18D5A                               ; 18D4C  650c
    moveq   #$2, d1                                 ; 18D4E  7202
    jsr     ia_perde_registro                       ; 18D50  4eb9000195b2  Libera o registro e conta a derrota.
    bsr.w   soldado_morre                           ; 18D56  610009b0  Estado de morte.
loc_18D5A:
    moveq   #$0, d6                                 ; 18D5A  7c00
    moveq   #$0, d7                                 ; 18D5C  7e00
    movea.w $38(a6), a4                             ; 18D5E  386e0038  registro_de_ia
    lea.l   $198e4(pc), a0                          ; 18D62  41fa0b80  tabela_de_estados_elmo_1
    moveq   #$0, d0                                 ; 18D66  7000
    move.b  $22(a6), d0                             ; 18D68  102e0022  estado
    add.w   d0, d0                                  ; 18D6C  d040
    add.w   d0, d0                                  ; 18D6E  d040
    movea.l (a0, d0.w), a0                          ; 18D70  20700000
    jmp     (a0)                                    ; 18D74  4ed0
loc_18D76:
    move.b  #$0, $22(a6)                            ; 18D76  1d7c00000022  estado
    lea.l   $199e0(pc), a0                          ; 18D7C  41fa0c62  script_199E0
    move.l  a0, $28(a6)                             ; 18D80  2d480028  script
    andi.b  #$1, $23(a6)                            ; 18D84  022e00010023  passo_do_script
    move.b  #$1, $24(a6)                            ; 18D8A  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 18D90  7000
    move.w  d0, $40(a6)                             ; 18D92  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 18D96  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 18D9A  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 18D9E  3d40004a  alvo_vel_z

; --------------------------------------------------------------------------------
elmo_1_estado_00_parado:
    tst.w   $74(a6)                                 ; 18DA2  4a6e0074  parametro_de_aparicao
    beq.b   loc_18DCE                               ; 18DA6  6726
    cmpi.w  #$1000, $74(a6)                         ; 18DA8  0c6e10000074  parametro_de_aparicao
    bcs.b   loc_18DC2                               ; 18DAE  6512
    move.w  $74(a6), d0                             ; 18DB0  302e0074  parametro_de_aparicao
    andi.w  #$f, d0                                 ; 18DB4  0240000f
    cmp.w   $ed5a.w, d0                             ; 18DB8  b078ed5a  inimigos_vivos
    bcc.b   loc_18DCA                               ; 18DBC  640c
    bra.w   inimigo_atualiza                        ; 18DBE  60000a2c
loc_18DC2:
    subq.w  #$1, $74(a6)                            ; 18DC2  536e0074  parametro_de_aparicao
    bra.w   inimigo_atualiza                        ; 18DC6  60000a24
loc_18DCA:
    clr.w   $74(a6)                                 ; 18DCA  426e0074  parametro_de_aparicao
loc_18DCE:
    bsr.w   ia_pode_atacar                          ; 18DCE  610005bc  So no quadro (contador & 7) = +$0F e para dono de vaga.
    tst.w   d3                                      ; 18DD2  4a43
    bpl.w   loc_193C4                               ; 18DD4  6a0005ee
    tst.b   $1(a4)                                  ; 18DD8  4a2c0001
    bne.w   loc_18DEA                               ; 18DDC  6600000c
    jsr     ia_montaria_livre                       ; 18DE0  4eb90000c924  Procura montaria sem dono mais proxima que o jogador.
    bcc.w   inimigo_atualiza                        ; 18DE6  64000a04
loc_18DEA:
    move.b  #$1, $22(a6)                            ; 18DEA  1d7c00010022  estado
    clr.b   $23(a6)                                 ; 18DF0  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 18DF4  1d7c00010024  duracao_do_passo
    moveq   #$20, d0                                ; 18DFA  7020
    move.w  d0, $42(a6)                             ; 18DFC  3d400042  acel_x
    move.w  d0, $48(a6)                             ; 18E00  3d400048  acel_z

; --------------------------------------------------------------------------------
elmo_1_estado_01_perseguindo:
    bsr.w   ia_pode_atacar                          ; 18E04  61000586  So no quadro (contador & 7) = +$0F e para dono de vaga.
    tst.w   d3                                      ; 18E08  4a43
    bpl.w   loc_193C4                               ; 18E0A  6a0005b8
    tst.b   $1(a4)                                  ; 18E0E  4a2c0001
    bne.b   loc_18E7A                               ; 18E12  6666
    jsr     ia_montaria_livre                       ; 18E14  4eb90000c924  Procura montaria sem dono mais proxima que o jogador.
    bcc.w   loc_18D76                               ; 18E1A  6400ff5a
    movea.l a3, a5                                  ; 18E1E  2a4b
    moveq   #$0, d7                                 ; 18E20  7e00
    move.w  $2c(a5), d0                             ; 18E22  302d002c
    addq.w  #$4, d0                                 ; 18E26  5840
    sub.w   $2c(a6), d0                             ; 18E28  906e002c  x_base
    bcs.w   loc_18F48                               ; 18E2C  6500011a
    cmpi.w  #$8, d0                                 ; 18E30  0c400008
    bcc.w   loc_18F48                               ; 18E34  64000112
    move.w  $30(a5), d0                             ; 18E38  302d0030
    addq.w  #$2, d0                                 ; 18E3C  5440
    sub.w   $30(a6), d0                             ; 18E3E  906e0030  z_base
    bcs.w   loc_18F48                               ; 18E42  65000104
    cmpi.w  #$4, d0                                 ; 18E46  0c400004
    bcc.w   loc_18F48                               ; 18E4A  640000fc
    bset.b  #$2, $0(a5)                             ; 18E4E  08ed00020000
    move.b  $70(a6), $f0(a5)                        ; 18E54  1b6e007000f0  energia
    move.b  $3f(a6), $bf(a5)                        ; 18E5A  1b6e003f00bf  variante
    move.b  $b(a6), $8b(a5)                         ; 18E60  1b6e000b008b  paleta
    clr.b   $7b(a6)                                 ; 18E66  422e007b  vulnerabilidade
    clr.w   $0(a6)                                  ; 18E6A  426e0000  flags
    jsr     libera_paleta                           ; 18E6E  4eb90000400e  Libera a linha de paleta do objeto.
    jmp     oculta_sprite                           ; 18E74  4ef900004400
loc_18E7A:
    cmpi.b  #$1, $24(a6)                            ; 18E7A  0c2e00010024  duracao_do_passo
    bne.w   inimigo_atualiza                        ; 18E80  6600096a
    move.b  $8(a6), d0                              ; 18E84  102e0008  numero_do_slot
    lea.l   $c000.w, a5                             ; 18E88  4bf8c000  objetos
    move.w  #$ffd8, d7                              ; 18E8C  3e3cffd8
    cmp.b   $ed5c.w, d0                             ; 18E90  b038ed5c  vaga_p1_esquerda
    beq.w   loc_18F48                               ; 18E94  670000b2
    move.w  #$28, d7                                ; 18E98  3e3c0028
    cmp.b   $ed5d.w, d0                             ; 18E9C  b038ed5d  vaga_p1_direita
    beq.w   loc_18F48                               ; 18EA0  670000a6
    lea.l   $c200.w, a5                             ; 18EA4  4bf8c200  objeto_jogador2
    move.w  #$ffd8, d7                              ; 18EA8  3e3cffd8
    cmp.b   $ed5e.w, d0                             ; 18EAC  b038ed5e  vaga_p2_esquerda
    beq.w   loc_18F48                               ; 18EB0  67000096
    move.w  #$28, d7                                ; 18EB4  3e3c0028
    cmp.b   $ed5f.w, d0                             ; 18EB8  b038ed5f  vaga_p2_direita
    beq.w   loc_18F48                               ; 18EBC  6700008a
    moveq   #$0, d7                                 ; 18EC0  7e00
    move.w  #$2, d0                                 ; 18EC2  303c0002
    move.w  #$6, d3                                 ; 18EC6  363c0006
    lea.l   $ed5c.w, a0                             ; 18ECA  41f8ed5c  vaga_p1_esquerda
    lea.l   $c200.w, a3                             ; 18ECE  47f8c200  objeto_jogador2
    lea.l   $c000.w, a5                             ; 18ED2  4bf8c000  objetos
    cmpi.b  #$2, $1(a4)                             ; 18ED6  0c2c00020001
    beq.b   loc_18EF2                               ; 18EDC  6714
    move.w  #$6, d0                                 ; 18EDE  303c0006
    move.w  #$2, d3                                 ; 18EE2  363c0002
    lea.l   $ed5e.w, a0                             ; 18EE6  41f8ed5e  vaga_p2_esquerda
    lea.l   $c000.w, a3                             ; 18EEA  47f8c000  objetos
    lea.l   $c200.w, a5                             ; 18EEE  4bf8c200  objeto_jogador2
loc_18EF2:
    tst.w   (a4, d0.w)                              ; 18EF2  4a740000
    bmi.b   loc_18F00                               ; 18EF6  6b08
    tst.b   (a0)+                                   ; 18EF8  4a18
    beq.b   loc_18F48                               ; 18EFA  674c
    tst.b   (a0)+                                   ; 18EFC  4a18
    beq.b   loc_18F48                               ; 18EFE  6748
loc_18F00:
    movea.l a3, a5                                  ; 18F00  2a4b
    move.w  $2c(a5), d1                             ; 18F02  322d002c
    sub.w   $2c(a6), d1                             ; 18F06  926e002c  x_base
    move.w  $30(a5), d2                             ; 18F0A  342d0030
    sub.w   $30(a6), d2                             ; 18F0E  946e0030  z_base
    move.l  (a4, d3.w), d0                          ; 18F12  20343000
    lea.l   $19894(pc), a1                          ; 18F16  43fa097c
    moveq   #$0, d3                                 ; 18F1A  7600
    move.b  $3d(a6), d3                             ; 18F1C  162e003d  temperamento
    add.w   d3, d3                                  ; 18F20  d643
    add.b   $8(a6), d3                              ; 18F22  d62e0008  numero_do_slot
    andi.w  #$e, d3                                 ; 18F26  0243000e
    move.w  (a1, d3.w), d3                          ; 18F2A  36313000
    sub.l   d0, d3                                  ; 18F2E  9680
    bcs.b   loc_18FA6                               ; 18F30  6574
    neg.w   d1                                      ; 18F32  4441
    neg.w   d2                                      ; 18F34  4442
    cmpi.w  #$200, d3                               ; 18F36  0c430200
    bcc.b   loc_18FA6                               ; 18F3A  646a
    clr.w   $44(a6)                                 ; 18F3C  426e0044  alvo_vel_x
    clr.w   $4a(a6)                                 ; 18F40  426e004a  alvo_vel_z
    bra.w   loc_19062                               ; 18F44  6000011c
loc_18F48:
    move.w  $2c(a5), d1                             ; 18F48  322d002c
    add.w   d7, d1                                  ; 18F4C  d247
    sub.w   $2c(a6), d1                             ; 18F4E  926e002c  x_base
    move.w  $30(a5), d2                             ; 18F52  342d0030
    tst.w   d7                                      ; 18F56  4a47
    bne.b   loc_18F60                               ; 18F58  6606
    bset.b  #$7, $d(a6)                             ; 18F5A  08ee0007000d
loc_18F60:
    sub.w   $30(a6), d2                             ; 18F60  946e0030  z_base
    move.w  d2, d3                                  ; 18F64  3602
    bpl.b   loc_18F6A                               ; 18F66  6a02
    neg.w   d3                                      ; 18F68  4443
loc_18F6A:
    cmpi.w  #$3, d3                                 ; 18F6A  0c430003
    bcc.b   loc_18FA6                               ; 18F6E  6436
    tst.w   d7                                      ; 18F70  4a47
    beq.b   loc_18FA6                               ; 18F72  6732
    bpl.b   loc_18F7C                               ; 18F74  6a06
    move.w  d1, d3                                  ; 18F76  3601
    bmi.b   loc_18FA6                               ; 18F78  6b2c
    bra.b   loc_18F82                               ; 18F7A  6006
loc_18F7C:
    move.w  d1, d3                                  ; 18F7C  3601
    bpl.b   loc_18FA6                               ; 18F7E  6a26
    neg.w   d3                                      ; 18F80  4443
loc_18F82:
    cmpi.w  #$60, d3                                ; 18F82  0c430060
    bcs.b   loc_18FA6                               ; 18F86  651e
    tst.b   $64(a6)                                 ; 18F88  4a2e0064  espera
    bne.b   loc_18FA6                               ; 18F8C  6618
    move.w  $ed32.w, d4                             ; 18F8E  3838ed32  camera_x
    addi.w  #$a0, d4                                ; 18F92  064400a0
    sub.w   $2c(a6), d4                             ; 18F96  986e002c  x_base
    bpl.b   loc_18F9E                               ; 18F9A  6a02
    neg.w   d4                                      ; 18F9C  4444
loc_18F9E:
    cmpi.w  #$80, d4                                ; 18F9E  0c440080
    bcs.w   loc_1913E                               ; 18FA2  6500019a
loc_18FA6:
    moveq   #$0, d6                                 ; 18FA6  7c00
    tst.w   d7                                      ; 18FA8  4a47
    bmi.b   loc_18FB2                               ; 18FAA  6b06
    bne.b   loc_18FBE                               ; 18FAC  6610
    tst.w   d1                                      ; 18FAE  4a41
    bpl.b   loc_18FBE                               ; 18FB0  6a0c
loc_18FB2:
    bsr.b   ia_direcao                              ; 18FB2  611c  Direcao de perseguicao em 16 combinacoes ($198A4).
    tst.w   d0                                      ; 18FB4  4a40
    bmi.w   loc_19128                               ; 18FB6  6b000170
    bra.w   loc_19062                               ; 18FBA  600000a6
loc_18FBE:
    neg.w   d1                                      ; 18FBE  4441
    bsr.b   ia_direcao                              ; 18FC0  610e  Direcao de perseguicao em 16 combinacoes ($198A4).
    tst.w   d0                                      ; 18FC2  4a40
    bmi.w   loc_19128                               ; 18FC4  6b000162
    neg.w   $44(a6)                                 ; 18FC8  446e0044  alvo_vel_x
    bra.w   loc_19062                               ; 18FCC  60000094

; --------------------------------------------------------------------------------
; Direcao de perseguicao em 16 combinacoes ($198A4).
ia_direcao:
    tst.w   d1                                      ; 18FD0  4a41
    bpl.b   sub_1901A                               ; 18FD2  6a46
    tst.b   $64(a6)                                 ; 18FD4  4a2e0064  espera
    beq.b   loc_18FE4                               ; 18FD8  670a
    bsr.w   sub_1901A                               ; 18FDA  6100003e
    neg.w   $44(a6)                                 ; 18FDE  446e0044  alvo_vel_x
    rts                                             ; 18FE2  4e75
loc_18FE4:
    neg.w   d1                                      ; 18FE4  4441
    cmpi.w  #$10, d1                                ; 18FE6  0c410010
    bcc.b   loc_18FFA                               ; 18FEA  640e
    tst.w   d7                                      ; 18FEC  4a47
    beq.b   loc_18FFA                               ; 18FEE  670a
    tst.w   d2                                      ; 18FF0  4a42
    beq.b   sub_1901A                               ; 18FF2  6726
    bset.b  #$1, d6                                 ; 18FF4  08c60001
    bra.b   loc_1901E                               ; 18FF8  6024
loc_18FFA:
    bset.b  #$1, d6                                 ; 18FFA  08c60001
    move.w  d2, d3                                  ; 18FFE  3602
    bpl.b   loc_19004                               ; 19000  6a02
    neg.w   d3                                      ; 19002  4443
loc_19004:
    tst.b   d7                                      ; 19004  4a07
    beq.b   loc_1901E                               ; 19006  6716
    cmpi.w  #$10, d3                                ; 19008  0c430010
    bcs.b   loc_19016                               ; 1900C  6508
    cmpi.w  #$80, d1                                ; 1900E  0c410080
    bcc.b   loc_1905E                               ; 19012  644a
    bra.b   loc_1902E                               ; 19014  6018
loc_19016:
    neg.w   d2                                      ; 19016  4442
    bra.b   loc_19022                               ; 19018  6008

; --------------------------------------------------------------------------------
sub_1901A:
    bset.b  #$0, d6                                 ; 1901A  08c60000
loc_1901E:
    tst.w   d2                                      ; 1901E  4a42
    beq.b   loc_1902E                               ; 19020  670c
loc_19022:
    bpl.b   loc_1902A                               ; 19022  6a06
    bset.b  #$2, d6                                 ; 19024  08c60002
    bra.b   loc_1902E                               ; 19028  6004
loc_1902A:
    bset.b  #$3, d6                                 ; 1902A  08c60003
loc_1902E:
    lea.l   $198a4.l, a0                            ; 1902E  41f9000198a4
    andi.w  #$f, d6                                 ; 19034  0246000f
    add.w   d6, d6                                  ; 19038  dc46
    add.w   d6, d6                                  ; 1903A  dc46
    adda.w  d6, a0                                  ; 1903C  d0c6
    move.w  (a0)+, d0                               ; 1903E  3018
    move.w  (a0)+, d6                               ; 19040  3c18
    btst.b  #$3, $0(a6)                             ; 19042  082e00030000  flags
    bne.b   loc_19052                               ; 19048  6608
    add.w   d0, d0                                  ; 1904A  d040
    add.w   d0, d0                                  ; 1904C  d040
    add.w   d6, d6                                  ; 1904E  dc46
    add.w   d6, d6                                  ; 19050  dc46
loc_19052:
    move.w  d0, $44(a6)                             ; 19052  3d400044  alvo_vel_x
    move.w  d6, $4a(a6)                             ; 19056  3d46004a  alvo_vel_z
    moveq   #$0, d0                                 ; 1905A  7000
    rts                                             ; 1905C  4e75
loc_1905E:
    moveq   #$ff, d0                                ; 1905E  70ff
    rts                                             ; 19060  4e75
loc_19062:
    move.b  $58(a6), d0                             ; 19062  102e0058  colisao
    andi.w  #$c0, d0                                ; 19066  024000c0
    beq.b   loc_19086                               ; 1906A  671a
    move.w  $40(a6), d1                             ; 1906C  322e0040  vel_x
    btst.b  #$6, d0                                 ; 19070  08000006
    bne.b   loc_19078                               ; 19074  6602
    neg.w   d1                                      ; 19076  4441
loc_19078:
    tst.w   d1                                      ; 19078  4a41
    bmi.b   loc_19086                               ; 1907A  6b0a
    cmpi.w  #$41, $66(a6)                           ; 1907C  0c6e00410066  altura_do_degrau
    bcs.w   loc_1924C                               ; 19082  650001c8
loc_19086:
    moveq   #$0, d1                                 ; 19086  7200
    move.w  $2c(a5), d0                             ; 19088  302d002c
    sub.w   $2c(a6), d0                             ; 1908C  906e002c  x_base
    beq.b   loc_190B4                               ; 19090  6722
    tst.w   d0                                      ; 19092  4a40
    bpl.b   loc_190A6                               ; 19094  6a10
    bset.b  #$7, $c(a6)                             ; 19096  08ee0007000c  direcao(b7)/costas(b4)
    tst.w   $44(a6)                                 ; 1909C  4a6e0044  alvo_vel_x
    bmi.b   loc_190B4                               ; 190A0  6b12
    moveq   #$1, d1                                 ; 190A2  7201
    bra.b   loc_190B4                               ; 190A4  600e
loc_190A6:
    bclr.b  #$7, $c(a6)                             ; 190A6  08ae0007000c  direcao(b7)/costas(b4)
    tst.w   $44(a6)                                 ; 190AC  4a6e0044  alvo_vel_x
    bpl.b   loc_190B4                               ; 190B0  6a02
    moveq   #$1, d1                                 ; 190B2  7201
loc_190B4:
    bset.b  #$4, $c(a6)                             ; 190B4  08ee0004000c  direcao(b7)/costas(b4)
    move.w  $30(a5), d0                             ; 190BA  302d0030
    addq.w  #$4, d0                                 ; 190BE  5840
    sub.w   $30(a6), d0                             ; 190C0  906e0030  z_base
    bpl.b   loc_190CC                               ; 190C4  6a06
    bclr.b  #$4, $c(a6)                             ; 190C6  08ae0004000c  direcao(b7)/costas(b4)
loc_190CC:
    btst.b  #$4, $c(a6)                             ; 190CC  082e0004000c  direcao(b7)/costas(b4)
    beq.b   loc_190E8                               ; 190D2  6714
    lea.l   $19a04(pc), a0                          ; 190D4  41fa092e  script_19A04
    tst.w   $4a(a6)                                 ; 190D8  4a6e004a  alvo_vel_z
    bmi.b   loc_190E2                               ; 190DC  6b04
    tst.w   d1                                      ; 190DE  4a41
    beq.b   loc_190FA                               ; 190E0  6718
loc_190E2:
    lea.l   $19a58(pc), a0                          ; 190E2  41fa0974  script_19A58
    bra.b   loc_190FA                               ; 190E6  6012
loc_190E8:
    lea.l   $19aac(pc), a0                          ; 190E8  41fa09c2  script_19AAC
    tst.w   $4a(a6)                                 ; 190EC  4a6e004a  alvo_vel_z
    bpl.b   loc_190F6                               ; 190F0  6a04
    tst.w   d1                                      ; 190F2  4a41
    beq.b   loc_190FA                               ; 190F4  6704
loc_190F6:
    lea.l   $19b00(pc), a0                          ; 190F6  41fa0a08  script_19B00
loc_190FA:
    cmp.b   $25(a6), d1                             ; 190FA  b22e0025
    beq.b   loc_19108                               ; 190FE  6708
    neg.b   $23(a6)                                 ; 19100  442e0023  passo_do_script
    addq.b  #$5, $23(a6)                            ; 19104  5a2e0023  passo_do_script
loc_19108:
    move.b  d1, $25(a6)                             ; 19108  1d410025
    move.l  a0, $28(a6)                             ; 1910C  2d480028  script
    tst.w   $44(a6)                                 ; 19110  4a6e0044  alvo_vel_x
    bne.w   inimigo_atualiza                        ; 19114  660006d6
    tst.w   $4a(a6)                                 ; 19118  4a6e004a  alvo_vel_z
    bne.w   inimigo_atualiza                        ; 1911C  660006ce
    addq.b  #$1, $24(a6)                            ; 19120  522e0024  duracao_do_passo
    bra.w   inimigo_atualiza                        ; 19124  600006c6
loc_19128:
    clr.b   $3c(a6)                                 ; 19128  422e003c
    move.w  #$40, d0                                ; 1912C  303c0040
    neg.w   d7                                      ; 19130  4447
    move.w  #$300, $44(a6)                          ; 19132  3d7c03000044  alvo_vel_x
    lea.l   $19b54(pc), a0                          ; 19138  41fa0a1a  script_19B54
    bra.b   loc_19152                               ; 1913C  6014
loc_1913E:
    move.b  #$1, $3c(a6)                            ; 1913E  1d7c0001003c
    move.w  #$ffa0, d0                              ; 19144  303cffa0
    move.w  #$400, $44(a6)                          ; 19148  3d7c04000044  alvo_vel_x
    lea.l   $19ba8(pc), a0                          ; 1914E  41fa0a58  script_19BA8
loc_19152:
    move.l  a0, $28(a6)                             ; 19152  2d480028  script
    bclr.b  #$7, $c(a6)                             ; 19156  08ae0007000c  direcao(b7)/costas(b4)
    move.w  #$80, $42(a6)                           ; 1915C  3d7c00800042  acel_x
    tst.w   d7                                      ; 19162  4a47
    bmi.b   loc_19172                               ; 19164  6b0c
    bset.b  #$7, $c(a6)                             ; 19166  08ee0007000c  direcao(b7)/costas(b4)
    neg.w   $44(a6)                                 ; 1916C  446e0044  alvo_vel_x
    neg.w   d0                                      ; 19170  4440
loc_19172:
    add.w   $2c(a5), d0                             ; 19172  d06d002c
    move.w  d0, $3a(a6)                             ; 19176  3d40003a
    move.b  #$2, $22(a6)                            ; 1917A  1d7c00020022  estado
    moveq   #$0, d0                                 ; 19180  7000
    move.w  d0, $46(a6)                             ; 19182  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 19186  3d40004a  alvo_vel_z
    move.b  d0, $23(a6)                             ; 1918A  1d400023  passo_do_script
    move.b  #$1, $24(a6)                            ; 1918E  1d7c00010024  duracao_do_passo

; --------------------------------------------------------------------------------
elmo_1_estado_02_investida:
    move.w  $3a(a6), d0                             ; 19194  302e003a
    sub.w   $2c(a6), d0                             ; 19198  906e002c  x_base
    tst.w   $44(a6)                                 ; 1919C  4a6e0044  alvo_vel_x
    bmi.b   loc_191A8                               ; 191A0  6b06
    tst.w   d0                                      ; 191A2  4a40
    bpl.b   loc_191AC                               ; 191A4  6a06
    bra.b   loc_191CC                               ; 191A6  6024
loc_191A8:
    tst.w   d0                                      ; 191A8  4a40
    bpl.b   loc_191CC                               ; 191AA  6a20
loc_191AC:
    move.b  $58(a6), d0                             ; 191AC  102e0058  colisao
    andi.w  #$c0, d0                                ; 191B0  024000c0
    beq.w   inimigo_atualiza                        ; 191B4  67000636
    cmpi.w  #$41, $66(a6)                           ; 191B8  0c6e00410066  altura_do_degrau
    bcs.w   loc_1924C                               ; 191BE  6500008c
    move.b  #$1e, $64(a6)                           ; 191C2  1d7c001e0064  espera
    bra.w   loc_18DEA                               ; 191C8  6000fc20
loc_191CC:
    tst.b   $3c(a6)                                 ; 191CC  4a2e003c
    bne.b   loc_191D6                               ; 191D0  6604
    bra.w   loc_18DEA                               ; 191D2  6000fc16
loc_191D6:
    move.b  #$3, $22(a6)                            ; 191D6  1d7c00030022  estado
    move.w  #$fd00, $4c(a6)                         ; 191DC  3d7cfd00004c  vel_y
    clr.b   $23(a6)                                 ; 191E2  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 191E6  1d7c00010024  duracao_do_passo
    lea.l   $19e24(pc), a0                          ; 191EC  41fa0c36  script_19E24
    move.l  a0, $28(a6)                             ; 191F0  2d480028  script
    bclr.b  #$4, $58(a6)                            ; 191F4  08ae00040058  colisao
    clr.b   $25(a6)                                 ; 191FA  422e0025

; --------------------------------------------------------------------------------
elmo_1_estado_03_salto_da_investida:
    btst.b  #$4, $58(a6)                            ; 191FE  082e00040058  colisao
    bne.b   loc_1922E                               ; 19204  6628
    tst.b   $25(a6)                                 ; 19206  4a2e0025
    bne.b   loc_19226                               ; 1920A  661a
    move.b  $58(a6), d0                             ; 1920C  102e0058  colisao
    andi.w  #$c0, d0                                ; 19210  024000c0
    bne.b   loc_19226                               ; 19214  6610
    moveq   #$1, d5                                 ; 19216  7a01
    move.l  a5, -(a7)                               ; 19218  2f0d
    moveq   #$0, d0                                 ; 1921A  7000
    movea.l (a7)+, a5                               ; 1921C  2a5f
    tst.b   d0                                      ; 1921E  4a00
    beq.w   inimigo_atualiza                        ; 19220  670005ca
    bra.b   loc_1922E                               ; 19224  6008
loc_19226:
    clr.w   $40(a6)                                 ; 19226  426e0040  vel_x
    clr.w   $44(a6)                                 ; 1922A  426e0044  alvo_vel_x
loc_1922E:
    move.b  #$80, d6                                ; 1922E  1c3c0080
    moveq   #$0, d7                                 ; 19232  7e00
    tst.w   $44(a6)                                 ; 19234  4a6e0044  alvo_vel_x
    bmi.w   loc_18DEA                               ; 19238  6b00fbb0
    move.b  #$40, d6                                ; 1923C  1c3c0040
    bra.w   loc_18DEA                               ; 19240  6000fba8

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_19244:
    move.b  #$5, $22(a6)                            ; 19244  1d7c00050022  estado
    bra.b   loc_19252                               ; 1924A  6006
loc_1924C:
    move.b  #$4, $22(a6)                            ; 1924C  1d7c00040022  estado
loc_19252:
    lea.l   $19e3c(pc), a0                          ; 19252  41fa0be8  script_19E3C
    move.l  a0, $28(a6)                             ; 19256  2d480028  script
    move.b  #$7, $24(a6)                            ; 1925A  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 19260  7000
    move.b  d0, $23(a6)                             ; 19262  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 19266  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 1926A  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 1926E  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 19272  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 19276  3d40004a  alvo_vel_z
    move.w  #$10, $42(a6)                           ; 1927A  3d7c00100042  acel_x
    bclr.b  #$4, $58(a6)                            ; 19280  08ae00040058  colisao

; --------------------------------------------------------------------------------
elmo_1_estado_04_salto_de_degrau:
    cmpi.b  #$1, $23(a6)                            ; 19286  0c2e00010023  passo_do_script
    bcs.w   inimigo_atualiza                        ; 1928C  6500055e
    bne.b   loc_192B6                               ; 19290  6624
    cmpi.b  #$1, $24(a6)                            ; 19292  0c2e00010024  duracao_do_passo
    bne.w   inimigo_atualiza                        ; 19298  66000552
    move.w  #$fa00, d0                              ; 1929C  303cfa00
    cmpi.b  #$4, $22(a6)                            ; 192A0  0c2e00040022  estado
    beq.b   loc_192AC                               ; 192A6  6704
    move.w  #$f800, d0                              ; 192A8  303cf800
loc_192AC:
    move.w  d0, $4c(a6)                             ; 192AC  3d40004c  vel_y
    bclr.b  #$4, $58(a6)                            ; 192B0  08ae00040058  colisao
loc_192B6:
    btst.b  #$4, $58(a6)                            ; 192B6  082e00040058  colisao
    bne.b   loc_192EC                               ; 192BC  662e
    move.b  #$ff, $24(a6)                           ; 192BE  1d7c00ff0024  duracao_do_passo
    move.b  #$2, $23(a6)                            ; 192C4  1d7c00020023  passo_do_script
    tst.b   $4c(a6)                                 ; 192CA  4a2e004c  vel_y
    bmi.b   loc_192D6                               ; 192CE  6b06
    move.b  #$3, $23(a6)                            ; 192D0  1d7c00030023  passo_do_script
loc_192D6:
    move.w  #$ff00, d1                              ; 192D6  323cff00
    btst.b  #$7, $c(a6)                             ; 192DA  082e0007000c  direcao(b7)/costas(b4)
    bne.b   loc_192E4                               ; 192E0  6602
    neg.w   d1                                      ; 192E2  4441
loc_192E4:
    move.w  d1, $44(a6)                             ; 192E4  3d410044  alvo_vel_x
    bra.w   inimigo_atualiza                        ; 192E8  60000502
loc_192EC:
    cmpi.b  #$4, $23(a6)                            ; 192EC  0c2e00040023  passo_do_script
    beq.b   loc_1931C                               ; 192F2  6728
    move.b  #$4, $22(a6)                            ; 192F4  1d7c00040022  estado
    lea.l   $19e3c(pc), a0                          ; 192FA  41fa0b40  script_19E3C
    move.l  a0, $28(a6)                             ; 192FE  2d480028  script
    move.b  #$4, $23(a6)                            ; 19302  1d7c00040023  passo_do_script
    move.b  #$7, $24(a6)                            ; 19308  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 1930E  7000
    move.w  d0, $40(a6)                             ; 19310  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 19314  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 19318  3d400044  alvo_vel_x
loc_1931C:
    cmpi.b  #$1, $24(a6)                            ; 1931C  0c2e00010024  duracao_do_passo
    beq.w   loc_18D76                               ; 19322  6700fa52
    bra.w   inimigo_atualiza                        ; 19326  600004c4
loc_1932A:
    move.b  #$19, $22(a6)                           ; 1932A  1d7c00190022  estado
    lea.l   $19e84(pc), a0                          ; 19330  41fa0b52  script_19E84
    move.l  a0, $28(a6)                             ; 19334  2d480028  script
    move.b  #$1, $24(a6)                            ; 19338  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 1933E  7000
    move.b  d0, $23(a6)                             ; 19340  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 19344  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 19348  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 1934C  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 19350  3d400046  vel_z
    move.w  d0, $48(a6)                             ; 19354  3d400048  acel_z
    move.w  d0, $4a(a6)                             ; 19358  3d40004a  alvo_vel_z

; --------------------------------------------------------------------------------
elmo_1_estado_25_pulo_contra_montado:
    cmpi.b  #$1, $23(a6)                            ; 1935C  0c2e00010023  passo_do_script
    bcs.w   inimigo_atualiza                        ; 19362  65000488
    bne.b   loc_1937E                               ; 19366  6616
    cmpi.b  #$1, $24(a6)                            ; 19368  0c2e00010024  duracao_do_passo
    bne.w   inimigo_atualiza                        ; 1936E  6600047c
    move.w  #$fc00, $4c(a6)                         ; 19372  3d7cfc00004c  vel_y
    bclr.b  #$4, $58(a6)                            ; 19378  08ae00040058  colisao
loc_1937E:
    btst.b  #$4, $58(a6)                            ; 1937E  082e00040058  colisao
    bne.w   loc_18D76                               ; 19384  6600f9f0
    bra.w   inimigo_atualiza                        ; 19388  60000462

; --------------------------------------------------------------------------------
; So no quadro (contador & 7) = +$0F e para dono de vaga.
ia_pode_atacar:
    move.w  $ec2a.w, d0                             ; 1938C  3038ec2a  contador_de_quadros
    andi.w  #$7, d0                                 ; 19390  02400007
    cmp.b   $f(a6), d0                              ; 19394  b02e000f  fase_de_decisao
    bne.b   loc_193B6                               ; 19398  661c
    move.b  $8(a6), d0                              ; 1939A  102e0008  numero_do_slot
    cmp.b   $ed5c.w, d0                             ; 1939E  b038ed5c  vaga_p1_esquerda
    beq.b   loc_193BA                               ; 193A2  6716
    cmp.b   $ed5d.w, d0                             ; 193A4  b038ed5d  vaga_p1_direita
    beq.b   loc_193BA                               ; 193A8  6710
    cmp.b   $ed5e.w, d0                             ; 193AA  b038ed5e  vaga_p2_esquerda
    beq.b   loc_193BA                               ; 193AE  670a
    cmp.b   $ed5f.w, d0                             ; 193B0  b038ed5f  vaga_p2_direita
    beq.b   loc_193BA                               ; 193B4  6704
loc_193B6:
    moveq   #$ff, d3                                ; 193B6  76ff
    rts                                             ; 193B8  4e75
loc_193BA:
    lea.l   $1997c(pc), a1                          ; 193BA  43fa05c0  tabela_de_alcance_dos_golpes_elmo_1
    jmp     ia_escolhe_ataque                       ; 193BE  4ef90000a95a
loc_193C4:
    move.b  $3d(a6), d0                             ; 193C4  102e003d  temperamento
    andi.b  #$3, d0                                 ; 193C8  02000003
    bne.b   loc_193D6                               ; 193CC  6608
    tst.b   $1(a5)                                  ; 193CE  4a2d0001
    bne.w   loc_1932A                               ; 193D2  6600ff56
loc_193D6:
    lea.l   $19998(pc), a0                          ; 193D6  41fa05c0  tabela_de_golpes_elmo_1
    add.w   d3, d3                                  ; 193DA  d643
    add.w   d3, d3                                  ; 193DC  d643
    movea.l (a0, d3.w), a0                          ; 193DE  20703000
    jmp     (a0)                                    ; 193E2  4ed0

; --------------------------------------------------------------------------------
elmo_1_golpe_0:
    cmpi.b  #$11, $22(a6)                           ; 193E4  0c2e00110022  estado
    beq.b   elmo_1_golpe_1                          ; 193EA  670c
    move.b  #$10, $22(a6)                           ; 193EC  1d7c00100022  estado
    lea.l   $19bfc(pc), a0                          ; 193F2  41fa0808  script_19BFC
    bra.b   loc_19420                               ; 193F6  6028

; --------------------------------------------------------------------------------
elmo_1_golpe_1:
    move.b  #$12, $22(a6)                           ; 193F8  1d7c00120022  estado
    lea.l   $19d20(pc), a0                          ; 193FE  41fa0920  script_19D20
    bra.b   loc_19420                               ; 19402  601c

; --------------------------------------------------------------------------------
elmo_1_golpe_2:
    move.b  #$15, $22(a6)                           ; 19404  1d7c00150022  estado
    lea.l   $19d9a(pc), a0                          ; 1940A  41fa098e  script_19D9A
    bra.b   loc_19420                               ; 1940E  6010

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_19410:
    move.b  #$18, $22(a6)                           ; 19410  1d7c00180022  estado
    bchg.b  #$7, $c(a6)                             ; 19416  086e0007000c  direcao(b7)/costas(b4)
    lea.l   $19e1c(pc), a0                          ; 1941C  41fa09fe
loc_19420:
    move.l  a0, $28(a6)                             ; 19420  2d480028  script
    move.b  #$1, $24(a6)                            ; 19424  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 1942A  7000
    move.b  d0, $23(a6)                             ; 1942C  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 19430  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 19434  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 19438  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 1943C  3d400046  vel_z
    move.w  d0, $48(a6)                             ; 19440  3d400048  acel_z
    move.w  d0, $4a(a6)                             ; 19444  3d40004a  alvo_vel_z
    move.b  #$98, $3e(a6)                           ; 19448  1d7c0098003e  som_do_golpe

; --------------------------------------------------------------------------------
elmo_1_estado_16_ataque_1:
    tst.b   $23(a6)                                 ; 1944E  4a2e0023  passo_do_script
    bne.w   inimigo_atualiza                        ; 19452  66000398
    cmpi.b  #$2, $24(a6)                            ; 19456  0c2e00020024  duracao_do_passo
    bcs.w   inimigo_atualiza                        ; 1945C  6500038e
    beq.w   loc_18D76                               ; 19460  6700f914
    bsr.w   ia_pode_atacar                          ; 19464  6100ff26  So no quadro (contador & 7) = +$0F e para dono de vaga.
    tst.w   d3                                      ; 19468  4a43
    bpl.w   loc_193C4                               ; 1946A  6a00ff58
    bra.w   inimigo_atualiza                        ; 1946E  6000037c

; --------------------------------------------------------------------------------
elmo_1_reacao_00:
    cmpi.b  #$2, $7b(a6)                            ; 19472  0c2e0002007b  vulnerabilidade
    bcc.w   elmo_1_reacao_04                        ; 19478  640000a0
    tst.b   $70(a6)                                 ; 1947C  4a2e0070  energia
    beq.w   elmo_1_reacao_04                        ; 19480  67000098
    moveq   #$93, d0                                ; 19484  7093
    tst.b   $7b(a6)                                 ; 19486  4a2e007b  vulnerabilidade
    bne.b   elmo_1_reacao_01                        ; 1948A  660c
    move.b  #$6, $22(a6)                            ; 1948C  1d7c00060022  estado
    lea.l   $19efe(pc), a0                          ; 19492  41fa0a6a  script_19EFE
    bra.b   loc_194C6                               ; 19496  602e

; --------------------------------------------------------------------------------
elmo_1_reacao_01:
    moveq   #$93, d0                                ; 19498  7093
    move.b  #$2, $79(a6)                            ; 1949A  1d7c00020079  golpe_recebido
    move.b  #$7, $22(a6)                            ; 194A0  1d7c00070022  estado
    lea.l   $19f2e(pc), a0                          ; 194A6  41fa0a86  script_19F2E
    bra.b   loc_194C6                               ; 194AA  601a

; --------------------------------------------------------------------------------
elmo_1_reacao_02:
    moveq   #$94, d0                                ; 194AC  7094
    move.b  #$8, $22(a6)                            ; 194AE  1d7c00080022  estado
    lea.l   $19f5e(pc), a0                          ; 194B4  41fa0aa8  script_19F5E
    bra.b   loc_194C6                               ; 194B8  600c

; --------------------------------------------------------------------------------
elmo_1_reacao_03:
    moveq   #$94, d0                                ; 194BA  7094
    move.b  #$9, $22(a6)                            ; 194BC  1d7c00090022  estado
    lea.l   $19f5e(pc), a0                          ; 194C2  41fa0a9a  script_19F5E
loc_194C6:
    move.b  $79(a6), $7b(a6)                        ; 194C6  1d6e0079007b  golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                 ; 194CC  422e0079  golpe_recebido
    move.l  a0, $28(a6)                             ; 194D0  2d480028  script
    jsr     toca_som                                ; 194D4  4eb900003616  Poe o comando D0 na fila $EC40.
    clr.b   $23(a6)                                 ; 194DA  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 194DE  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 194E4  7000
    move.w  d0, $40(a6)                             ; 194E6  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 194EA  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 194EE  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 194F2  3d40004a  alvo_vel_z
    move.b  $7a(a6), d0                             ; 194F6  102e007a
    jmp     desconta_energia                        ; 194FA  4ef90000c726

; --------------------------------------------------------------------------------
elmo_1_estado_06_atingido_1:
    tst.b   $23(a6)                                 ; 19500  4a2e0023  passo_do_script
    bne.w   inimigo_atualiza                        ; 19504  660002e6
    cmpi.b  #$2, $24(a6)                            ; 19508  0c2e00020024  duracao_do_passo
    bne.w   inimigo_atualiza                        ; 1950E  660002dc
    clr.b   $7b(a6)                                 ; 19512  422e007b  vulnerabilidade
    bra.w   loc_18D76                               ; 19516  6000f85e

; --------------------------------------------------------------------------------
elmo_1_reacao_04:
    move.b  #$ff, $79(a6)                           ; 1951A  1d7c00ff0079  golpe_recebido
    move.b  #$a, $22(a6)                            ; 19520  1d7c000a0022  estado
    lea.l   $19f82(pc), a0                          ; 19526  41fa0a5a  script_19F82
    bra.b   loc_1953C                               ; 1952A  6010

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_1952C:
    move.b  #$ff, $79(a6)                           ; 1952C  1d7c00ff0079  golpe_recebido
    move.b  #$b, $22(a6)                            ; 19532  1d7c000b0022  estado
    lea.l   $19f82(pc), a0                          ; 19538  41fa0a48  script_19F82
loc_1953C:
    move.b  $79(a6), $7b(a6)                        ; 1953C  1d6e0079007b  golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                 ; 19542  422e0079  golpe_recebido
    move.l  a0, $28(a6)                             ; 19546  2d480028  script
    clr.b   $23(a6)                                 ; 1954A  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 1954E  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 19554  7000
    move.w  d0, $46(a6)                             ; 19556  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 1955A  3d40004a  alvo_vel_z
    move.w  #$fe80, d1                              ; 1955E  323cfe80
    btst.b  #$7, $c(a6)                             ; 19562  082e0007000c  direcao(b7)/costas(b4)
    beq.b   loc_1956C                               ; 19568  6702
    neg.w   d1                                      ; 1956A  4441
loc_1956C:
    move.w  #$fc00, $4c(a6)                         ; 1956C  3d7cfc00004c  vel_y
    move.w  d1, $40(a6)                             ; 19572  3d410040  vel_x
    move.w  d1, $44(a6)                             ; 19576  3d410044  alvo_vel_x
    bclr.b  #$4, $58(a6)                            ; 1957A  08ae00040058  colisao
    move.b  $7a(a6), d0                             ; 19580  102e007a
    jsr     desconta_energia                        ; 19584  4eb90000c726  Desconta D0 da energia +$70.
    moveq   #$95, d0                                ; 1958A  7095
    jsr     toca_som                                ; 1958C  4eb900003616  Poe o comando D0 na fila $EC40.
    tst.b   $70(a6)                                 ; 19592  4a2e0070  energia
    bne.b   loc_1959E                               ; 19596  6606
    moveq   #$1, d1                                 ; 19598  7201
    bsr.b   sub_195E2                               ; 1959A  6146
    moveq   #$54, d0                                ; 1959C  7054
loc_1959E:
    jmp     toca_som                                ; 1959E  4ef900003616

; --------------------------------------------------------------------------------
elmo_1_estado_10_derrubado_1:
    btst.b  #$4, $58(a6)                            ; 195A4  082e00040058  colisao
    bne.w   loc_196A4                               ; 195AA  660000f8
    bra.w   inimigo_atualiza                        ; 195AE  6000023c

; --------------------------------------------------------------------------------
; Libera o registro e conta a derrota.
ia_perde_registro:
    movea.w $38(a6), a0                             ; 195B2  306e0038  registro_de_ia
    clr.b   $1(a0)                                  ; 195B6  42280001
    moveq   #$ff, d0                                ; 195BA  70ff
    move.l  d0, $2(a0)                              ; 195BC  21400002
    move.l  d0, $6(a0)                              ; 195C0  21400006
    clr.b   $5b(a6)                                 ; 195C4  422e005b
    cmpi.b  #$1, $ec28.w                            ; 195C8  0c380001ec28
    bne.b   loc_195D2                               ; 195CE  6602
    bsr.b   sub_195E2                               ; 195D0  6110
loc_195D2:
    move.b  #$1, $5b(a6)                            ; 195D2  1d7c0001005b
    cmpi.b  #$1, $ec29.w                            ; 195D8  0c380001ec29
    beq.b   sub_195E2                               ; 195DE  6702
    rts                                             ; 195E0  4e75

; --------------------------------------------------------------------------------
sub_195E2:
    lea.l   $e03a.w, a0                             ; 195E2  41f8e03a
    tst.b   $5b(a6)                                 ; 195E6  4a2e005b
    beq.b   loc_195F0                               ; 195EA  6704
    lea.l   $e0ba.w, a0                             ; 195EC  41f8e0ba
loc_195F0:
    moveq   #$0, d0                                 ; 195F0  7000
    move.b  $ed4a.w, d0                             ; 195F2  1038ed4a  fase
    add.w   d0, d0                                  ; 195F6  d040
    add.b   d1, (a0, d0.w)                          ; 195F8  d3300000
    rts                                             ; 195FC  4e75

; --------------------------------------------------------------------------------
elmo_1_reacao_06:
    move.b  #$ff, $7b(a6)                           ; 195FE  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 19604  422e0079  golpe_recebido
    move.b  #$c, $22(a6)                            ; 19608  1d7c000c0022  estado
    lea.l   $19fca(pc), a0                          ; 1960E  41fa09ba  script_19FCA
    move.l  a0, $28(a6)                             ; 19612  2d480028  script
    clr.b   $23(a6)                                 ; 19616  422e0023  passo_do_script
    move.b  #$d, $24(a6)                            ; 1961A  1d7c000d0024  duracao_do_passo
    moveq   #$0, d0                                 ; 19620  7000
    move.w  d0, $40(a6)                             ; 19622  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 19626  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 1962A  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 1962E  3d40004a  alvo_vel_z
    rts                                             ; 19632  4e75

; --------------------------------------------------------------------------------
elmo_1_estado_12_arremessado:
    cmpi.b  #$4, $23(a6)                            ; 19634  0c2e00040023  passo_do_script
    beq.b   loc_19674                               ; 1963A  6738
    bcs.w   inimigo_atualiza                        ; 1963C  650001ae
    btst.b  #$4, $58(a6)                            ; 19640  082e00040058  colisao
    beq.w   inimigo_atualiza                        ; 19646  670001a4
    moveq   #$4, d0                                 ; 1964A  7004
    jsr     desconta_energia                        ; 1964C  4eb90000c726  Desconta D0 da energia +$70.
    bchg.b  #$7, $c(a6)                             ; 19652  086e0007000c  direcao(b7)/costas(b4)
    tst.b   $70(a6)                                 ; 19658  4a2e0070  energia
    bne.w   loc_196A4                               ; 1965C  66000046
    moveq   #$1, d1                                 ; 19660  7201
    jsr     sub_195E2                               ; 19662  4eb9000195e2
    moveq   #$54, d0                                ; 19668  7054
    jsr     toca_som                                ; 1966A  4eb900003616  Poe o comando D0 na fila $EC40.
    bra.w   loc_196A4                               ; 19670  60000032
loc_19674:
    move.w  #$ffe0, d0                              ; 19674  303cffe0
    move.w  #$fd00, d1                              ; 19678  323cfd00
    btst.b  #$7, $c(a6)                             ; 1967C  082e0007000c  direcao(b7)/costas(b4)
    beq.b   loc_19688                               ; 19682  6704
    neg.w   d0                                      ; 19684  4440
    neg.w   d1                                      ; 19686  4441
loc_19688:
    add.w   d0, $10(a6)                             ; 19688  d16e0010  x
    subi.w  #$30, $18(a6)                           ; 1968C  046e00300018  y
    move.w  #$fe00, $4c(a6)                         ; 19692  3d7cfe00004c  vel_y
    move.w  d1, $40(a6)                             ; 19698  3d410040  vel_x
    move.w  d1, $44(a6)                             ; 1969C  3d410044  alvo_vel_x
    bra.w   inimigo_atualiza                        ; 196A0  6000014a
loc_196A4:
    move.b  #$1, $eca5.w                            ; 196A4  11fc0001eca5
    tst.b   $70(a6)                                 ; 196AA  4a2e0070  energia
    beq.w   soldado_morre                           ; 196AE  67000058
    move.b  #$ff, $7b(a6)                           ; 196B2  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 196B8  422e0079  golpe_recebido
    move.b  #$d, $22(a6)                            ; 196BC  1d7c000d0022  estado
    lea.l   $1a02a(pc), a0                          ; 196C2  41fa0966  script_1A02A
    move.l  a0, $28(a6)                             ; 196C6  2d480028  script
    clr.b   $23(a6)                                 ; 196CA  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 196CE  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 196D4  7000
    move.w  d0, $40(a6)                             ; 196D6  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 196DA  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 196DE  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 196E2  3d40004a  alvo_vel_z
    moveq   #$97, d0                                ; 196E6  7097
    jmp     toca_som                                ; 196E8  4ef900003616

; --------------------------------------------------------------------------------
elmo_1_estado_13_levantando:
    tst.b   $23(a6)                                 ; 196EE  4a2e0023  passo_do_script
    bne.w   inimigo_atualiza                        ; 196F2  660000f8
    cmpi.b  #$2, $24(a6)                            ; 196F6  0c2e00020024  duracao_do_passo
    bne.w   inimigo_atualiza                        ; 196FC  660000ee
    clr.b   $7b(a6)                                 ; 19700  422e007b  vulnerabilidade
    bra.w   loc_18D76                               ; 19704  6000f670

; --------------------------------------------------------------------------------
; Estado de morte.
soldado_morre:
    move.b  #$ff, $7b(a6)                           ; 19708  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 1970E  422e0079  golpe_recebido
    move.b  #$e, $22(a6)                            ; 19712  1d7c000e0022  estado
    lea.l   $1a05a(pc), a0                          ; 19718  41fa0940  script_1A05A
    move.l  a0, $28(a6)                             ; 1971C  2d480028  script
    clr.b   $23(a6)                                 ; 19720  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 19724  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 1972A  7000
    move.w  d0, $40(a6)                             ; 1972C  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 19730  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 19734  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 19738  3d40004a  alvo_vel_z
    moveq   #$97, d0                                ; 1973C  7097
    jmp     toca_som                                ; 1973E  4ef900003616

; --------------------------------------------------------------------------------
elmo_1_estado_14_morrendo:
    tst.b   $23(a6)                                 ; 19744  4a2e0023  passo_do_script
    beq.w   inimigo_atualiza                        ; 19748  670000a2
    bsr.b   sub_19750                               ; 1974C  6102
    bra.b   elmo_1_estado_15_sumindo                ; 1974E  6046

; --------------------------------------------------------------------------------
sub_19750:
    move.b  #$ff, $7b(a6)                           ; 19750  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 19756  422e0079  golpe_recebido
    move.b  #$f, $22(a6)                            ; 1975A  1d7c000f0022  estado
    lea.l   $1a07e(pc), a0                          ; 19760  41fa091c  script_1A07E
    move.l  a0, $28(a6)                             ; 19764  2d480028  script
    clr.b   $23(a6)                                 ; 19768  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 1976C  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 19772  7000
    move.w  d0, $40(a6)                             ; 19774  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 19778  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 1977C  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 19780  3d40004a  alvo_vel_z
    subq.w  #$1, $ed5a.w                            ; 19784  5378ed5a  inimigos_vivos
    move.b  $b(a6), $3f(a6)                         ; 19788  1d6e000b003f  paleta; variante
    move.b  #$1e, $26(a6)                           ; 1978E  1d7c001e0026  temporizador
    rts                                             ; 19794  4e75

; --------------------------------------------------------------------------------
elmo_1_estado_15_sumindo:
    btst.b  #$3, $0(a6)                             ; 19796  082e00030000  flags
    beq.b   loc_197D8                               ; 1979C  673a
    tst.b   $26(a6)                                 ; 1979E  4a2e0026  temporizador
    beq.w   inimigo_atualiza                        ; 197A2  67000048
    subq.b  #$1, $26(a6)                            ; 197A6  532e0026  temporizador
    bne.b   loc_197B4                               ; 197AA  6608
    move.b  #$97, $b(a6)                            ; 197AC  1d7c0097000b  paleta
    bra.b   loc_197C8                               ; 197B2  6014
loc_197B4:
    move.b  $3f(a6), $b(a6)                         ; 197B4  1d6e003f000b  variante; paleta
    btst.b  #$0, $26(a6)                            ; 197BA  082e00000026  temporizador
    bne.b   loc_197C8                               ; 197C0  6606
    move.b  #$0, $b(a6)                             ; 197C2  1d7c0000000b  paleta
loc_197C8:
    jsr     libera_paleta                           ; 197C8  4eb90000400e  Libera a linha de paleta do objeto.
    jsr     aloca_paleta                            ; 197CE  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    bra.w   inimigo_atualiza                        ; 197D4  60000016
loc_197D8:
    clr.b   $7b(a6)                                 ; 197D8  422e007b  vulnerabilidade
    clr.w   $0(a6)                                  ; 197DC  426e0000  flags
    jsr     libera_paleta                           ; 197E0  4eb90000400e  Libera a linha de paleta do objeto.
    jmp     oculta_sprite                           ; 197E6  4ef900004400

; --------------------------------------------------------------------------------
; Fisica, cenario, script, golpe e desenho.
inimigo_atualiza:
    jsr     acelera_x                               ; 197EC  4eb9000045c4  Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z                               ; 197F2  4eb9000045d8  Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade                               ; 197F8  4eb900004626  Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao                         ; 197FE  4eb90000458e  Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     colisao_cenario                         ; 19804  4eb90000c42c  Compara com o mapa de alturas.
    jsr     ia_distancias                           ; 1980A  4eb90000ca6e  Distancia ao quadrado ate cada jogador e escolha do alvo.
    jsr     ia_montaria_livre                       ; 19810  4eb90000c924  Procura montaria sem dono mais proxima que o jogador.
    jsr     script_com_caixa_salvando               ; 19816  4eb90000bd54  Salva a posicao base e cai em $BD66.
    jsr     toca_som_do_golpe                       ; 1981C  4eb90000a938  Toca +$3E no segundo passo do script.
    cmpi.b  #$17, $22(a6)                           ; 19822  0c2e00170022  estado
    beq.b   loc_1984C                               ; 19828  6722
    jsr     sub_0ADB2                               ; 1982A  4eb90000adb2
    tst.b   d0                                      ; 19830  4a00
    beq.b   loc_1985A                               ; 19832  6726
    cmpi.b  #$10, $22(a6)                           ; 19834  0c2e00100022  estado
    bne.b   loc_1984C                               ; 1983A  6610
    move.b  #$11, $22(a6)                           ; 1983C  1d7c00110022  estado
    lea.l   $19ca6(pc), a0                          ; 19842  41fa0462  script_19CA6
    move.l  a0, $28(a6)                             ; 19846  2d480028  script
    bra.b   loc_1985A                               ; 1984A  600e
loc_1984C:
    cmpi.b  #$3, $22(a6)                            ; 1984C  0c2e00030022  estado
    bne.b   loc_1985A                               ; 19852  6606
    move.b  #$1, $25(a6)                            ; 19854  1d7c00010025
loc_1985A:
    jmp     desenha_base_centro                     ; 1985A  4ef9000041fa

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_19860:
    cmpi.b  #$e, $22(a6)                            ; 19860  0c2e000e0022  estado
    bne.b   loc_19876                               ; 19866  660e
    btst.b  #$0, $24(a6)                            ; 19868  082e00000024  duracao_do_passo
    beq.b   loc_19876                               ; 1986E  6706
    jmp     oculta_sprite                           ; 19870  4ef900004400
loc_19876:
    jmp     desenha_base_centro                     ; 19876  4ef9000041fa
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 1987C
    dc.w    $4E71,$4E71,$4E71,$4E71,$5100,$3100,$4100,$2100; 1988C
    dc.w    $1900,$3900,$2900,$4900,$0000,$0000,$0080,$0000; 1989C
    dc.w    $FF80,$0000,$0000,$0000,$0000,$FF80,$005A,$FFA6; 198AC
    dc.w    $FFA6,$FFA6,$0000,$0000,$0000,$0080,$005A,$005A; 198BC
    dc.w    $FFA6,$005A,$0000,$0000,$0000,$0000,$0000,$0000; 198CC
    dc.w    $0000,$0000,$0000,$0000                     ; 198DC

tabela_de_estados_elmo_1:            ; 198E4
    dc.l    elmo_1_estado_00_parado                     ; [00] $18DA2
    dc.l    elmo_1_estado_01_perseguindo                ; [01] $18E04
    dc.l    elmo_1_estado_02_investida                  ; [02] $19194
    dc.l    elmo_1_estado_03_salto_da_investida         ; [03] $191FE
    dc.l    elmo_1_estado_04_salto_de_degrau            ; [04] $19286
    dc.l    elmo_1_estado_04_salto_de_degrau            ; [05] $19286
    dc.l    elmo_1_estado_06_atingido_1                 ; [06] $19500
    dc.l    elmo_1_estado_06_atingido_1                 ; [07] $19500
    dc.l    elmo_1_estado_06_atingido_1                 ; [08] $19500
    dc.l    elmo_1_estado_06_atingido_1                 ; [09] $19500
    dc.l    elmo_1_estado_10_derrubado_1                ; [10] $195A4
    dc.l    elmo_1_estado_10_derrubado_1                ; [11] $195A4
    dc.l    elmo_1_estado_12_arremessado                ; [12] $19634
    dc.l    elmo_1_estado_13_levantando                 ; [13] $196EE
    dc.l    elmo_1_estado_14_morrendo                   ; [14] $19744
    dc.l    elmo_1_estado_15_sumindo                    ; [15] $19796
    dc.l    elmo_1_estado_16_ataque_1                   ; [16] $1944E
    dc.l    elmo_1_estado_16_ataque_1                   ; [17] $1944E
    dc.l    elmo_1_estado_16_ataque_1                   ; [18] $1944E
    dc.l    elmo_1_estado_16_ataque_1                   ; [19] $1944E
    dc.l    elmo_1_estado_16_ataque_1                   ; [20] $1944E
    dc.l    elmo_1_estado_16_ataque_1                   ; [21] $1944E
    dc.l    elmo_1_estado_16_ataque_1                   ; [22] $1944E
    dc.l    elmo_1_estado_16_ataque_1                   ; [23] $1944E
    dc.l    elmo_1_estado_16_ataque_1                   ; [24] $1944E
    dc.l    elmo_1_estado_25_pulo_contra_montado        ; [25] $1935C
    dc.l    ia_pode_atacar                              ; [26] $1938C

tabela_de_reacoes_elmo_1:            ; 19950
    dc.l    elmo_1_reacao_00                            ; [00] $19472
    dc.l    elmo_1_reacao_01                            ; [01] $19498
    dc.l    elmo_1_reacao_02                            ; [02] $194AC
    dc.l    elmo_1_reacao_03                            ; [03] $194BA
    dc.l    elmo_1_reacao_04                            ; [04] $1951A
    dc.l    elmo_1_reacao_04                            ; [05] $1951A
    dc.l    elmo_1_reacao_06                            ; [06] $195FE
    dc.l    elmo_1_reacao_06                            ; [07] $195FE
    dc.l    elmo_1_reacao_06                            ; [08] $195FE
    dc.l    elmo_1_reacao_06                            ; [09] $195FE
    dc.l    elmo_1_reacao_06                            ; [10] $195FE
tabela_de_alcance_dos_golpes_elmo_1:            ; 1997C
    dc.l    script_19BFC                                ; [00] $19BFC
    dc.l    script_19D20                                ; [01] $19D20
    dc.l    script_19D9A                                ; [02] $19D9A
    dc.l    script_19D9A                                ; [03] $19D9A
    dc.l    script_19D9A                                ; [04] $19D9A
    dc.l    script_19D9A                                ; [05] $19D9A
    dc.l    script_19D9A                                ; [06] $19D9A
tabela_de_golpes_elmo_1:            ; 19998
    dc.l    elmo_1_golpe_0                              ; [00] $193E4
    dc.l    elmo_1_golpe_1                              ; [01] $193F8
    dc.l    elmo_1_golpe_2                              ; [02] $19404
    dc.l    elmo_1_golpe_2                              ; [03] $19404
    dc.l    elmo_1_golpe_2                              ; [04] $19404
    dc.l    elmo_1_golpe_2                              ; [05] $19404
    dc.l    elmo_1_golpe_2                              ; [06] $19404
    dc.w    $0000,$00FF,$0000,$0000                     ; 199B4

script_199BC:                    ; 199BC  script de 12 bytes por passo, 2 passos
    dc.w    2
    ; dur  30  flags 1  dx    0  dy    0  quadro  164   caixa [-10, 10, -50, 0]
    ; dur   8  flags 1  dx    0  dy    0  quadro  165   caixa [-10, 10, -50, 0]
    dc.b    $1E,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$00,$A4
    dc.b    $08,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$00,$A5
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 199D6

script_199E0:                    ; 199E0  script de 12 bytes por passo, 2 passos
    dc.w    2
    ; dur  16  flags 1  dx   -8  dy    2  quadro  123   caixa [-2, 18, -52, -2]
    ; dur  32  flags 1  dx   -2  dy    5  quadro  163   caixa [-8, 12, -55, -5]
    dc.b    $10,$01,$FF,$F8,$00,$02,$FE,$12,$CC,$FE,$00,$7B
    dc.b    $20,$01,$FF,$FE,$00,$05,$F8,$0C,$C9,$FB,$00,$A3
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 199FA

script_19A04:                    ; 19A04  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   8  flags 1  dx   10  dy    0  quadro  111   caixa [-20, 0, -50, 0]
    ; dur   8  flags 1  dx   10  dy    1  quadro  112   caixa [-20, 0, -51, -1]
    ; dur   8  flags 1  dx   11  dy    4  quadro  113   caixa [-21, -1, -54, -4]
    ; dur   8  flags 1  dx   11  dy    7  quadro  114   caixa [-21, -1, -57, -7]
    ; dur   8  flags 1  dx   10  dy    4  quadro  115   caixa [-20, 0, -54, -4]
    ; dur   8  flags 1  dx   10  dy    1  quadro  116   caixa [-20, 0, -51, -1]
    dc.b    $08,$01,$00,$0A,$00,$00,$EC,$00,$CE,$00,$00,$6F
    dc.b    $08,$01,$00,$0A,$00,$01,$EC,$00,$CD,$FF,$00,$70
    dc.b    $08,$01,$00,$0B,$00,$04,$EB,$FF,$CA,$FC,$00,$71
    dc.b    $08,$01,$00,$0B,$00,$07,$EB,$FF,$C7,$F9,$00,$72
    dc.b    $08,$01,$00,$0A,$00,$04,$EC,$00,$CA,$FC,$00,$73
    dc.b    $08,$01,$00,$0A,$00,$01,$EC,$00,$CD,$FF,$00,$74
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 19A4E

script_19A58:                    ; 19A58  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   8  flags 1  dx   10  dy    1  quadro  116   caixa [-20, 0, -51, -1]
    ; dur   8  flags 1  dx   10  dy    4  quadro  115   caixa [-20, 0, -54, -4]
    ; dur   8  flags 1  dx   11  dy    7  quadro  114   caixa [-21, -1, -57, -7]
    ; dur   8  flags 1  dx   11  dy    4  quadro  113   caixa [-21, -1, -54, -4]
    ; dur   8  flags 1  dx   10  dy    1  quadro  112   caixa [-20, 0, -51, -1]
    ; dur   8  flags 1  dx   10  dy    0  quadro  111   caixa [-20, 0, -50, 0]
    dc.b    $08,$01,$00,$0A,$00,$01,$EC,$00,$CD,$FF,$00,$74
    dc.b    $08,$01,$00,$0A,$00,$04,$EC,$00,$CA,$FC,$00,$73
    dc.b    $08,$01,$00,$0B,$00,$07,$EB,$FF,$C7,$F9,$00,$72
    dc.b    $08,$01,$00,$0B,$00,$04,$EB,$FF,$CA,$FC,$00,$71
    dc.b    $08,$01,$00,$0A,$00,$01,$EC,$00,$CD,$FF,$00,$70
    dc.b    $08,$01,$00,$0A,$00,$00,$EC,$00,$CE,$00,$00,$6F
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 19AA2

script_19AAC:                    ; 19AAC  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   8  flags 1  dx    1  dy    4  quadro  117   caixa [-11, 9, -54, -4]
    ; dur   8  flags 1  dx    0  dy    0  quadro  118   caixa [-10, 10, -50, 0]
    ; dur   8  flags 1  dx    2  dy    5  quadro  119   caixa [-12, 8, -55, -5]
    ; dur   8  flags 1  dx    1  dy    4  quadro  120   caixa [-11, 9, -54, -4]
    ; dur   8  flags 1  dx    3  dy    4  quadro  121   caixa [-13, 7, -54, -4]
    ; dur   8  flags 1  dx    2  dy    5  quadro  122   caixa [-12, 8, -55, -5]
    dc.b    $08,$01,$00,$01,$00,$04,$F5,$09,$CA,$FC,$00,$75
    dc.b    $08,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$00,$76
    dc.b    $08,$01,$00,$02,$00,$05,$F4,$08,$C9,$FB,$00,$77
    dc.b    $08,$01,$00,$01,$00,$04,$F5,$09,$CA,$FC,$00,$78
    dc.b    $08,$01,$00,$03,$00,$04,$F3,$07,$CA,$FC,$00,$79
    dc.b    $08,$01,$00,$02,$00,$05,$F4,$08,$C9,$FB,$00,$7A
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 19AF6

script_19B00:                    ; 19B00  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   8  flags 1  dx    2  dy    5  quadro  122   caixa [-12, 8, -55, -5]
    ; dur   8  flags 1  dx    3  dy    4  quadro  121   caixa [-13, 7, -54, -4]
    ; dur   8  flags 1  dx    1  dy    4  quadro  120   caixa [-11, 9, -54, -4]
    ; dur   8  flags 1  dx    2  dy    5  quadro  119   caixa [-12, 8, -55, -5]
    ; dur   8  flags 1  dx    0  dy    0  quadro  118   caixa [-10, 10, -50, 0]
    ; dur   8  flags 1  dx    1  dy    4  quadro  117   caixa [-11, 9, -54, -4]
    dc.b    $08,$01,$00,$02,$00,$05,$F4,$08,$C9,$FB,$00,$7A
    dc.b    $08,$01,$00,$03,$00,$04,$F3,$07,$CA,$FC,$00,$79
    dc.b    $08,$01,$00,$01,$00,$04,$F5,$09,$CA,$FC,$00,$78
    dc.b    $08,$01,$00,$02,$00,$05,$F4,$08,$C9,$FB,$00,$77
    dc.b    $08,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$00,$76
    dc.b    $08,$01,$00,$01,$00,$04,$F5,$09,$CA,$FC,$00,$75
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 19B4A

script_19B54:                    ; 19B54  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   6  flags 1  dx    0  dy    0  quadro  137   caixa [-10, 10, -50, 0]
    ; dur   6  flags 1  dx   -6  dy    0  quadro  138   caixa [-4, 16, -50, 0]
    ; dur   6  flags 1  dx   -3  dy    0  quadro  139   caixa [-7, 13, -50, 0]
    ; dur   6  flags 1  dx    0  dy    0  quadro  140   caixa [-10, 10, -50, 0]
    ; dur   6  flags 1  dx   -8  dy    0  quadro  141   caixa [-2, 18, -50, 0]
    ; dur   6  flags 1  dx   -5  dy    0  quadro  142   caixa [-5, 15, -50, 0]
    dc.b    $06,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$00,$89
    dc.b    $06,$01,$FF,$FA,$00,$00,$FC,$10,$CE,$00,$00,$8A
    dc.b    $06,$01,$FF,$FD,$00,$00,$F9,$0D,$CE,$00,$00,$8B
    dc.b    $06,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$00,$8C
    dc.b    $06,$01,$FF,$F8,$00,$00,$FE,$12,$CE,$00,$00,$8D
    dc.b    $06,$01,$FF,$FB,$00,$00,$FB,$0F,$CE,$00,$00,$8E
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 19B9E

script_19BA8:                    ; 19BA8  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   4  flags 1  dx    0  dy    0  quadro  137   caixa [-10, 10, -50, 0]
    ; dur   4  flags 1  dx   -6  dy    0  quadro  138   caixa [-4, 16, -50, 0]
    ; dur   4  flags 1  dx   -3  dy    0  quadro  139   caixa [-7, 13, -50, 0]
    ; dur   4  flags 1  dx    0  dy    0  quadro  140   caixa [-10, 10, -50, 0]
    ; dur   4  flags 1  dx   -8  dy    0  quadro  141   caixa [-2, 18, -50, 0]
    ; dur   4  flags 1  dx   -5  dy    0  quadro  142   caixa [-5, 15, -50, 0]
    dc.b    $04,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$00,$89
    dc.b    $04,$01,$FF,$FA,$00,$00,$FC,$10,$CE,$00,$00,$8A
    dc.b    $04,$01,$FF,$FD,$00,$00,$F9,$0D,$CE,$00,$00,$8B
    dc.b    $04,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$00,$8C
    dc.b    $04,$01,$FF,$F8,$00,$00,$FE,$12,$CE,$00,$00,$8D
    dc.b    $04,$01,$FF,$FB,$00,$00,$FB,$0F,$CE,$00,$00,$8E
    dc.w    $FFFF,$0102,$0003,$001E,$C4E0               ; 19BF2

script_19BFC:                    ; 19BFC  script de 12 bytes por passo, 10 passos
    dc.w    10
    ; dur  10  flags 1  dx  -13  dy    2  quadro  124   caixa [3, 23, -52, -2]
    ; dur  24  flags 1  dx  -13  dy    2  quadro  124   caixa [3, 23, -52, -2]
    ; dur   6  flags 1  dx   -5  dy    2  quadro  125   caixa [-5, 15, -52, -2]
    ; dur   1  flags 1  dx    4  dy    2  quadro  126   caixa [-14, 6, -52, -2]
    ; dur   3  flags 1  dx    4  dy    2  quadro  126   caixa [-14, 6, -52, -2]
    ; dur   6  flags 1  dx   -5  dy    2  quadro  127   caixa [-5, 15, -52, -2]
    ; dur   6  flags 1  dx   -5  dy    2  quadro  127   caixa [-5, 15, -52, -2]
    ; dur   6  flags 1  dx    4  dy    2  quadro  126   caixa [-14, 6, -52, -2]
    ; dur  10  flags 1  dx   -5  dy    2  quadro  125   caixa [-5, 15, -52, -2]
    ; dur   5  flags 1  dx  -13  dy    2  quadro  124   caixa [3, 23, -52, -2]
    dc.b    $0A,$01,$FF,$F3,$00,$02,$03,$17,$CC,$FE,$00,$7C
    dc.b    $18,$01,$FF,$F3,$00,$02,$03,$17,$CC,$FE,$00,$7C
    dc.b    $06,$01,$FF,$FB,$00,$02,$FB,$0F,$CC,$FE,$00,$7D
    dc.b    $01,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$00,$7E
    dc.b    $03,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$00,$7E
    dc.b    $06,$01,$FF,$FB,$00,$02,$FB,$0F,$CC,$FE,$00,$7F
    dc.b    $06,$01,$FF,$FB,$00,$02,$FB,$0F,$CC,$FE,$00,$7F
    dc.b    $06,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$00,$7E
    dc.b    $0A,$01,$FF,$FB,$00,$02,$FB,$0F,$CC,$FE,$00,$7D
    dc.b    $05,$01,$FF,$F3,$00,$02,$03,$17,$CC,$FE,$00,$7C
    dc.w    $8000,$0000,$8000,$0000,$80A6,$EFDD,$80A7,$0CCF; 19C76
    dc.w    $80A7,$0CCF,$80A8,$1AE4,$8000,$0000,$8000,$0000; 19C86
    dc.w    $8000,$0000,$8000,$0000,$0102,$0003,$001E,$C4E0; 19C96

script_19CA6:                    ; 19CA6  script de 12 bytes por passo, 7 passos
    dc.w    7
    ; dur  30  flags 1  dx   -9  dy    2  quadro  128   caixa [-1, 19, -52, -2]
    ; dur  24  flags 1  dx  -13  dy    2  quadro  124   caixa [3, 23, -52, -2]
    ; dur   6  flags 1  dx   -5  dy    2  quadro  125   caixa [-5, 15, -52, -2]
    ; dur   1  flags 1  dx    4  dy    2  quadro  126   caixa [-14, 6, -52, -2]
    ; dur   3  flags 1  dx    4  dy    2  quadro  126   caixa [-14, 6, -52, -2]
    ; dur   6  flags 1  dx   -5  dy    2  quadro  127   caixa [-5, 15, -52, -2]
    ; dur   6  flags 1  dx   -9  dy    2  quadro  128   caixa [-1, 19, -52, -2]
    dc.b    $1E,$01,$FF,$F7,$00,$02,$FF,$13,$CC,$FE,$00,$80
    dc.b    $18,$01,$FF,$F3,$00,$02,$03,$17,$CC,$FE,$00,$7C
    dc.b    $06,$01,$FF,$FB,$00,$02,$FB,$0F,$CC,$FE,$00,$7D
    dc.b    $01,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$00,$7E
    dc.b    $03,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$00,$7E
    dc.b    $06,$01,$FF,$FB,$00,$02,$FB,$0F,$CC,$FE,$00,$7F
    dc.b    $06,$01,$FF,$F7,$00,$02,$FF,$13,$CC,$FE,$00,$80
    dc.w    $8000,$0000,$8000,$0000,$80A6,$EFDD,$80A7,$0CCF; 19CFC
    dc.w    $80A7,$0CCF,$80A8,$1AE4,$80A9,$01E5,$0202,$0003; 19D0C
    dc.w    $0018,$C4E0                                 ; 19D1C

script_19D20:                    ; 19D20  script de 12 bytes por passo, 7 passos
    dc.w    7
    ; dur  30  flags 1  dx   -8  dy    2  quadro  123   caixa [-2, 18, -52, -2]
    ; dur  10  flags 1  dx   -8  dy    2  quadro  129   caixa [-2, 18, -52, -2]
    ; dur   6  flags 1  dx   -2  dy    2  quadro  130   caixa [-8, 12, -52, -2]
    ; dur   1  flags 1  dx   10  dy    2  quadro  131   caixa [-20, 0, -52, -2]
    ; dur   3  flags 1  dx   10  dy    2  quadro  131   caixa [-20, 0, -52, -2]
    ; dur   6  flags 1  dx   -4  dy    2  quadro  132   caixa [-6, 14, -52, -2]
    ; dur   6  flags 1  dx   -8  dy    2  quadro  123   caixa [-2, 18, -52, -2]
    dc.b    $1E,$01,$FF,$F8,$00,$02,$FE,$12,$CC,$FE,$00,$7B
    dc.b    $0A,$01,$FF,$F8,$00,$02,$FE,$12,$CC,$FE,$00,$81
    dc.b    $06,$01,$FF,$FE,$00,$02,$F8,$0C,$CC,$FE,$00,$82
    dc.b    $01,$01,$00,$0A,$00,$02,$EC,$00,$CC,$FE,$00,$83
    dc.b    $03,$01,$00,$0A,$00,$02,$EC,$00,$CC,$FE,$00,$83
    dc.b    $06,$01,$FF,$FC,$00,$02,$FA,$0E,$CC,$FE,$00,$84
    dc.b    $06,$01,$FF,$F8,$00,$02,$FE,$12,$CC,$FE,$00,$7B
    dc.w    $8000,$0000,$8000,$0000,$80AA,$03E6,$80AB,$17E3; 19D76
    dc.w    $80AB,$17E3,$80AC,$19C0,$80AD,$F9D9,$0504,$0004; 19D86
    dc.w    $0021,$C4F0                                 ; 19D96

script_19D9A:                    ; 19D9A  script de 12 bytes por passo, 8 passos
    dc.w    8
    ; dur   4  flags 1  dx   -8  dy    2  quadro  123   caixa [-2, 18, -52, -2]
    ; dur   6  flags 1  dx  -13  dy    2  quadro  133   caixa [3, 23, -52, -2]
    ; dur   4  flags 1  dx  -11  dy    2  quadro  134   caixa [1, 21, -52, -2]
    ; dur   3  flags 1  dx   -2  dy    2  quadro  135   caixa [-8, 12, -52, -2]
    ; dur   1  flags 1  dx    1  dy    2  quadro  136   caixa [-11, 9, -52, -2]
    ; dur   6  flags 1  dx    1  dy    2  quadro  136   caixa [-11, 9, -52, -2]
    ; dur   6  flags 1  dx   -4  dy    2  quadro  132   caixa [-6, 14, -52, -2]
    ; dur   6  flags 1  dx   -8  dy    2  quadro  123   caixa [-2, 18, -52, -2]
    dc.b    $04,$01,$FF,$F8,$00,$02,$FE,$12,$CC,$FE,$00,$7B
    dc.b    $06,$01,$FF,$F3,$00,$02,$03,$17,$CC,$FE,$00,$85
    dc.b    $04,$01,$FF,$F5,$00,$02,$01,$15,$CC,$FE,$00,$86
    dc.b    $03,$01,$FF,$FE,$00,$02,$F8,$0C,$CC,$FE,$00,$87
    dc.b    $01,$01,$00,$01,$00,$02,$F5,$09,$CC,$FE,$00,$88
    dc.b    $06,$01,$00,$01,$00,$02,$F5,$09,$CC,$FE,$00,$88
    dc.b    $06,$01,$FF,$FC,$00,$02,$FA,$0E,$CC,$FE,$00,$84
    dc.b    $06,$01,$FF,$F8,$00,$02,$FE,$12,$CC,$FE,$00,$7B
    dc.w    $8000,$0000,$8000,$0000,$80AE,$EFE7,$80AF,$F7F2; 19DFC
    dc.w    $80B0,$16E8,$80B0,$16E8,$80B1,$10C9,$80B2,$F8D6; 19E0C
    dc.w    $0504,$0000,$0010,$D0F0                     ; 19E1C

script_19E24:                    ; 19E24  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur   8  flags 1  dx    0  dy    0  quadro  148   caixa [-10, 10, -50, 0]
    dc.b    $08,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$00,$94
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 19E32

script_19E3C:                    ; 19E3C  script de 12 bytes por passo, 5 passos
    dc.w    5
    ; dur   8  flags 1  dx   -4  dy    2  quadro  143   caixa [-6, 14, -52, -2]
    ; dur   4  flags 1  dx   -7  dy    2  quadro  144   caixa [-3, 17, -52, -2]
    ; dur  60  flags 1  dx  -11  dy    2  quadro  145   caixa [1, 21, -52, -2]
    ; dur  60  flags 1  dx    0  dy    0  quadro  146   caixa [-10, 10, -50, 0]
    ; dur   8  flags 1  dx   -4  dy    2  quadro  143   caixa [-6, 14, -52, -2]
    dc.b    $08,$01,$FF,$FC,$00,$02,$FA,$0E,$CC,$FE,$00,$8F
    dc.b    $04,$01,$FF,$F9,$00,$02,$FD,$11,$CC,$FE,$00,$90
    dc.b    $3C,$01,$FF,$F5,$00,$02,$01,$15,$CC,$FE,$00,$91
    dc.b    $3C,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$00,$92
    dc.b    $08,$01,$FF,$FC,$00,$02,$FA,$0E,$CC,$FE,$00,$8F
    dc.w    $FFFF,$0504,$0004,$0024,$BA00               ; 19E7A

script_19E84:                    ; 19E84  script de 12 bytes por passo, 7 passos
    dc.w    7
    ; dur   8  flags 1  dx   -4  dy    2  quadro  143   caixa [-6, 14, -52, -2]
    ; dur   4  flags 1  dx   -7  dy    2  quadro  144   caixa [-3, 17, -52, -2]
    ; dur  16  flags 1  dx  -11  dy    2  quadro  145   caixa [1, 21, -52, -2]
    ; dur   4  flags 1  dx    0  dy    0  quadro  146   caixa [-10, 10, -50, 0]
    ; dur   4  flags 1  dx    9  dy    0  quadro  147   caixa [-19, 1, -50, 0]
    ; dur 255  flags 1  dx    9  dy    0  quadro  147   caixa [-19, 1, -50, 0]
    ; dur 255  flags 1  dx    9  dy    0  quadro  147   caixa [-19, 1, -50, 0]
    dc.b    $08,$01,$FF,$FC,$00,$02,$FA,$0E,$CC,$FE,$00,$8F
    dc.b    $04,$01,$FF,$F9,$00,$02,$FD,$11,$CC,$FE,$00,$90
    dc.b    $10,$01,$FF,$F5,$00,$02,$01,$15,$CC,$FE,$00,$91
    dc.b    $04,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$00,$92
    dc.b    $04,$01,$00,$09,$00,$00,$ED,$01,$CE,$00,$00,$93
    dc.b    $FF,$01,$00,$09,$00,$00,$ED,$01,$CE,$00,$00,$93
    dc.b    $FF,$01,$00,$09,$00,$00,$ED,$01,$CE,$00,$00,$93
    dc.w    $8000,$0000,$8000,$0000,$8000,$0000,$805C,$EFCE; 19EDA
    dc.w    $805D,$11FE,$8000,$0000,$8000,$0000,$0000,$00FF; 19EEA
    dc.w    $0000,$0000                                 ; 19EFA

script_19EFE:                    ; 19EFE  script de 12 bytes por passo, 3 passos
    dc.w    3
    ; dur  60  flags 1  dx    5  dy    0  quadro  151   caixa [-15, 5, -50, 0]
    ; dur   6  flags 1  dx   -1  dy    0  quadro  149   caixa [-9, 11, -50, 0]
    ; dur  16  flags 1  dx   -3  dy    0  quadro  150   caixa [-7, 13, -50, 0]
    dc.b    $3C,$01,$00,$05,$00,$00,$F1,$05,$CE,$00,$00,$97
    dc.b    $06,$01,$FF,$FF,$00,$00,$F7,$0B,$CE,$00,$00,$95
    dc.b    $10,$01,$FF,$FD,$00,$00,$F9,$0D,$CE,$00,$00,$96
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 19F24

script_19F2E:                    ; 19F2E  script de 12 bytes por passo, 3 passos
    dc.w    3
    ; dur  60  flags 1  dx    1  dy   -2  quadro  152   caixa [-11, 9, -38, 2]
    ; dur  16  flags 1  dx   -4  dy    0  quadro  150   caixa [-6, 14, -50, 0]
    ; dur   6  flags 1  dx    5  dy    0  quadro  151   caixa [-15, 5, -50, 0]
    dc.b    $3C,$01,$00,$01,$FF,$FE,$F5,$09,$DA,$02,$00,$98
    dc.b    $10,$01,$FF,$FC,$00,$00,$FA,$0E,$CE,$00,$00,$96
    dc.b    $06,$01,$00,$05,$00,$00,$F1,$05,$CE,$00,$00,$97
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 19F54

script_19F5E:                    ; 19F5E  script de 12 bytes por passo, 2 passos
    dc.w    2
    ; dur  60  flags 1  dx    1  dy   -2  quadro  152   caixa [-11, 9, -38, 2]
    ; dur  16  flags 1  dx    7  dy   -2  quadro  153   caixa [-17, 3, -38, 2]
    dc.b    $3C,$01,$00,$01,$FF,$FE,$F5,$09,$DA,$02,$00,$98
    dc.b    $10,$01,$00,$07,$FF,$FE,$EF,$03,$DA,$02,$00,$99
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 19F78

script_19F82:                    ; 19F82  script de 12 bytes por passo, 5 passos
    dc.w    5
    ; dur  12  flags 1  dx    8  dy    0  quadro  158   caixa [-8, -8, 0, 0]
    ; dur   8  flags 1  dx   -8  dy    0  quadro  150   caixa [8, 8, 0, 0]
    ; dur  16  flags 1  dx    0  dy    0  quadro  161   caixa [0, 0, 0, 0]
    ; dur 255  flags 1  dx    0  dy    0  quadro  162   caixa [0, 0, 0, 0]
    ; dur 255  flags 1  dx    0  dy    0  quadro  162   caixa [0, 0, 0, 0]
    dc.b    $0C,$01,$00,$08,$00,$00,$F8,$F8,$00,$00,$00,$9E
    dc.b    $08,$01,$FF,$F8,$00,$00,$08,$08,$00,$00,$00,$96
    dc.b    $10,$01,$00,$00,$00,$00,$00,$00,$00,$00,$00,$A1
    dc.b    $FF,$01,$00,$00,$00,$00,$00,$00,$00,$00,$00,$A2
    dc.b    $FF,$01,$00,$00,$00,$00,$00,$00,$00,$00,$00,$A2
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 19FC0

script_19FCA:                    ; 19FCA  script de 12 bytes por passo, 7 passos
    dc.w    7
    ; dur  12  flags 1  dx  -36  dy   -2  quadro  152   caixa [26, 46, -38, 2]
    ; dur  12  flags 0  dx    0  dy  -16  quadro  154   caixa [0, 0, 16, 16]
    ; dur  24  flags 0  dx   10  dy  -18  quadro  155   caixa [-10, -10, 18, 18]
    ; dur   8  flags 0  dx   -2  dy  -10  quadro  156   caixa [2, 2, 10, 10]
    ; dur   1  flags 0  dx  -32  dy  -48  quadro  157   caixa [32, 32, 48, 48]
    ; dur 255  flags 0  dx    0  dy    0  quadro  157   caixa [0, 0, 0, 0]
    ; dur 255  flags 0  dx    0  dy    0  quadro  157   caixa [0, 0, 0, 0]
    dc.b    $0C,$01,$FF,$DC,$FF,$FE,$1A,$2E,$DA,$02,$00,$98
    dc.b    $0C,$00,$00,$00,$FF,$F0,$00,$00,$10,$10,$00,$9A
    dc.b    $18,$00,$00,$0A,$FF,$EE,$F6,$F6,$12,$12,$00,$9B
    dc.b    $08,$00,$FF,$FE,$FF,$F6,$02,$02,$0A,$0A,$00,$9C
    dc.b    $01,$00,$FF,$E0,$FF,$D0,$20,$20,$30,$30,$00,$9D
    dc.b    $FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$9D
    dc.b    $FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$9D
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1A020

script_1A02A:                    ; 1A02A  script de 12 bytes por passo, 3 passos
    dc.w    3
    ; dur   8  flags 1  dx    0  dy    4  quadro  160   caixa [0, 0, -4, -4]
    ; dur  60  flags 1  dx    0  dy    4  quadro  158   caixa [0, 0, -4, -4]
    ; dur   8  flags 1  dx    0  dy    4  quadro  159   caixa [0, 0, -4, -4]
    dc.b    $08,$01,$00,$00,$00,$04,$00,$00,$FC,$FC,$00,$A0
    dc.b    $3C,$01,$00,$00,$00,$04,$00,$00,$FC,$FC,$00,$9E
    dc.b    $08,$01,$00,$00,$00,$04,$00,$00,$FC,$FC,$00,$9F
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1A050

script_1A05A:                    ; 1A05A  script de 12 bytes por passo, 2 passos
    dc.w    2
    ; dur   1  flags 1  dx    0  dy    4  quadro  158   caixa [0, 0, -4, -4]
    ; dur   1  flags 1  dx    0  dy    4  quadro  158   caixa [0, 0, -4, -4]
    dc.b    $01,$01,$00,$00,$00,$04,$00,$00,$FC,$FC,$00,$9E
    dc.b    $01,$01,$00,$00,$00,$04,$00,$00,$FC,$FC,$00,$9E
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1A074

script_1A07E:                    ; 1A07E  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur  60  flags 1  dx    0  dy    4  quadro  158   caixa [0, 0, -4, -4]
    dc.b    $3C,$01,$00,$00,$00,$04,$00,$00,$FC,$FC,$00,$9E
    dc.w    $FFFF,$4E71,$4E71                           ; 1A08C

; --------------------------------------------------------------------------------
sub_1A092:
    move.b  #$1a, $b(a6)                            ; 1A092  1d7c001a000b  paleta
    bsr.b   sub_1A0C4                               ; 1A098  612a
    move.b  #$5, $79(a6)                            ; 1A09A  1d7c00050079  golpe_recebido
    moveq   #$20, d0                                ; 1A0A0  7020
    jmp     cria_arma                               ; 1A0A2  4ef90000aeb0

; --------------------------------------------------------------------------------
cria_objeto_1A0A8:
    move.b  #$10, $70(a6)                           ; 1A0A8  1d7c00100070  energia
    move.b  #$1a, $b(a6)                            ; 1A0AE  1d7c001a000b  paleta
    bsr.b   sub_1A0C4                               ; 1A0B4  610e
    jsr     sub_0C174                               ; 1A0B6  4eb90000c174
    moveq   #$20, d0                                ; 1A0BC  7020
    jmp     cria_arma                               ; 1A0BE  4ef90000aeb0

; --------------------------------------------------------------------------------
sub_1A0C4:
    move.b  #$3, $3f(a6)                            ; 1A0C4  1d7c0003003f  variante
    lea.l   $1a0fe(pc), a0                          ; 1A0CA  41fa0032  soldado_de_elmo_2
    move.l  a0, $2(a6)                              ; 1A0CE  2d480002  manipulador
    lea.l   $1ad82(pc), a0                          ; 1A0D2  41fa0cae  script_1AD82
    move.l  a0, $28(a6)                             ; 1A0D6  2d480028  script
    move.w  #$f808, $52(a6)                         ; 1A0DA  3d7cf8080052
    move.b  #$1, $24(a6)                            ; 1A0E0  1d7c00010024  duracao_do_passo
    move.b  #$ff, $71(a6)                           ; 1A0E6  1d7c00ff0071
    move.b  #$13, $73(a6)                           ; 1A0EC  1d7c00130073  golpes_que_da
    move.b  #$7f, $72(a6)                           ; 1A0F2  1d7c007f0072  golpes_que_recebe
    jmp     aloca_paleta                            ; 1A0F8  4ef900003f6e

; --------------------------------------------------------------------------------
; Manipulador de objeto.
soldado_de_elmo_2:
    tst.b   $eccc.w                                 ; 1A0FE  4a38eccc
    beq.b   loc_1A11A                               ; 1A102  6716
    cmpi.b  #$e, $22(a6)                            ; 1A104  0c2e000e0022  estado
    beq.b   loc_1A11A                               ; 1A10A  670e
    cmpi.b  #$f, $22(a6)                            ; 1A10C  0c2e000f0022  estado
    beq.b   loc_1A11A                               ; 1A112  6706
    jmp     sub_0A83A                               ; 1A114  4ef90000a83a
loc_1A11A:
    tst.b   $ec9f.w                                 ; 1A11A  4a38ec9f  magia_em_curso
    beq.b   loc_1A13C                               ; 1A11E  671c
    cmpi.b  #$e, $22(a6)                            ; 1A120  0c2e000e0022  estado
    beq.b   loc_1A136                               ; 1A126  670e
    cmpi.b  #$f, $22(a6)                            ; 1A128  0c2e000f0022  estado
    beq.b   loc_1A136                               ; 1A12E  6706
    jmp     sub_0A8A0                               ; 1A130  4ef90000a8a0
loc_1A136:
    jmp     desenha_base_centro                     ; 1A136  4ef9000041fa
loc_1A13C:
    tst.b   $64(a6)                                 ; 1A13C  4a2e0064  espera
    beq.b   loc_1A15E                               ; 1A140  671c
    subq.b  #$1, $64(a6)                            ; 1A142  532e0064  espera
    move.b  $58(a6), d0                             ; 1A146  102e0058  colisao
    andi.b  #$c0, d0                                ; 1A14A  020000c0
    bne.b   loc_1A15E                               ; 1A14E  660e
    cmpi.b  #$8, $64(a6)                            ; 1A150  0c2e00080064  espera
    bcs.b   loc_1A15E                               ; 1A156  6506
    move.b  #$7, $64(a6)                            ; 1A158  1d7c00070064  espera
loc_1A15E:
    jsr     restaura_posicao                        ; 1A15E  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    jsr     ia_sorteia_temperamento                 ; 1A164  4eb900018c76  A cada 128 quadros troca +$3D.
    bclr.b  #$7, $d(a6)                             ; 1A16A  08ae0007000d
    tst.b   $79(a6)                                 ; 1A170  4a2e0079  golpe_recebido
    beq.b   loc_1A18C                               ; 1A174  6716
    lea.l   $1ad16(pc), a0                          ; 1A176  41fa0b9e  tabela_de_reacoes_elmo_2
    moveq   #$0, d0                                 ; 1A17A  7000
    move.b  $79(a6), d0                             ; 1A17C  102e0079  golpe_recebido
    subq.w  #$1, d0                                 ; 1A180  5340
    add.w   d0, d0                                  ; 1A182  d040
    add.w   d0, d0                                  ; 1A184  d040
    movea.l (a0, d0.w), a0                          ; 1A186  20700000
    jsr     (a0)                                    ; 1A18A  4e90
loc_1A18C:
    btst.b  #$3, $0(a6)                             ; 1A18C  082e00030000  flags
    bne.b   loc_1A1C0                               ; 1A192  662c
    cmpi.b  #$e, $22(a6)                            ; 1A194  0c2e000e0022  estado
    beq.b   loc_1A1C0                               ; 1A19A  6724
    cmpi.b  #$f, $22(a6)                            ; 1A19C  0c2e000f0022  estado
    beq.b   loc_1A1C0                               ; 1A1A2  671c
    cmpi.w  #$1500, $54(a6)                         ; 1A1A4  0c6e15000054  altura_do_chao
    bcs.b   loc_1A1C0                               ; 1A1AA  6514
    cmpi.w  #$1400, $18(a6)                         ; 1A1AC  0c6e14000018  y
    bcs.b   loc_1A1C0                               ; 1A1B2  650c
    moveq   #$2, d1                                 ; 1A1B4  7202
    jsr     ia_perde_registro                       ; 1A1B6  4eb9000195b2  Libera o registro e conta a derrota.
    bsr.w   sub_1AB0E                               ; 1A1BC  61000950
loc_1A1C0:
    moveq   #$0, d6                                 ; 1A1C0  7c00
    moveq   #$0, d7                                 ; 1A1C2  7e00
    movea.w $38(a6), a4                             ; 1A1C4  386e0038  registro_de_ia
    lea.l   $1acaa(pc), a0                          ; 1A1C8  41fa0ae0  tabela_de_estados_elmo_2
    moveq   #$0, d0                                 ; 1A1CC  7000
    move.b  $22(a6), d0                             ; 1A1CE  102e0022  estado
    add.w   d0, d0                                  ; 1A1D2  d040
    add.w   d0, d0                                  ; 1A1D4  d040
    movea.l (a0, d0.w), a0                          ; 1A1D6  20700000
    jmp     (a0)                                    ; 1A1DA  4ed0
loc_1A1DC:
    move.b  #$0, $22(a6)                            ; 1A1DC  1d7c00000022  estado
    lea.l   $1ad82(pc), a0                          ; 1A1E2  41fa0b9e  script_1AD82
    move.l  a0, $28(a6)                             ; 1A1E6  2d480028  script
    andi.b  #$1, $23(a6)                            ; 1A1EA  022e00010023  passo_do_script
    move.b  #$1, $24(a6)                            ; 1A1F0  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 1A1F6  7000
    move.w  d0, $40(a6)                             ; 1A1F8  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 1A1FC  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 1A200  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 1A204  3d40004a  alvo_vel_z

; --------------------------------------------------------------------------------
elmo_2_estado_00_parado:
    tst.w   $74(a6)                                 ; 1A208  4a6e0074  parametro_de_aparicao
    beq.b   loc_1A234                               ; 1A20C  6726
    cmpi.w  #$1000, $74(a6)                         ; 1A20E  0c6e10000074  parametro_de_aparicao
    bcs.b   loc_1A228                               ; 1A214  6512
    move.w  $74(a6), d0                             ; 1A216  302e0074  parametro_de_aparicao
    andi.w  #$f, d0                                 ; 1A21A  0240000f
    cmp.w   $ed5a.w, d0                             ; 1A21E  b078ed5a  inimigos_vivos
    bcc.b   loc_1A230                               ; 1A222  640c
    bra.w   loc_1ABF2                               ; 1A224  600009cc
loc_1A228:
    subq.w  #$1, $74(a6)                            ; 1A228  536e0074  parametro_de_aparicao
    bra.w   loc_1ABF2                               ; 1A22C  600009c4
loc_1A230:
    clr.w   $74(a6)                                 ; 1A230  426e0074  parametro_de_aparicao
loc_1A234:
    bsr.w   elmo_2_estado_26_sem_uso                ; 1A234  610005c0
    tst.w   d3                                      ; 1A238  4a43
    bpl.w   loc_1A812                               ; 1A23A  6a0005d6
    tst.b   $1(a4)                                  ; 1A23E  4a2c0001
    bne.w   loc_1A250                               ; 1A242  6600000c
    jsr     ia_montaria_livre                       ; 1A246  4eb90000c924  Procura montaria sem dono mais proxima que o jogador.
    bcc.w   loc_1ABF2                               ; 1A24C  640009a4
loc_1A250:
    move.b  #$1, $22(a6)                            ; 1A250  1d7c00010022  estado
    clr.b   $23(a6)                                 ; 1A256  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 1A25A  1d7c00010024  duracao_do_passo
    moveq   #$20, d0                                ; 1A260  7020
    move.w  d0, $42(a6)                             ; 1A262  3d400042  acel_x
    move.w  d0, $48(a6)                             ; 1A266  3d400048  acel_z

; --------------------------------------------------------------------------------
elmo_2_estado_01_perseguindo:
    bsr.w   elmo_2_estado_26_sem_uso                ; 1A26A  6100058a
    tst.w   d3                                      ; 1A26E  4a43
    bpl.w   loc_1A812                               ; 1A270  6a0005a0
    tst.b   $1(a4)                                  ; 1A274  4a2c0001
    bne.b   loc_1A2E0                               ; 1A278  6666
    jsr     ia_montaria_livre                       ; 1A27A  4eb90000c924  Procura montaria sem dono mais proxima que o jogador.
    bcc.w   loc_1A1DC                               ; 1A280  6400ff5a
    movea.l a3, a5                                  ; 1A284  2a4b
    moveq   #$0, d7                                 ; 1A286  7e00
    move.w  $2c(a5), d0                             ; 1A288  302d002c
    addq.w  #$4, d0                                 ; 1A28C  5840
    sub.w   $2c(a6), d0                             ; 1A28E  906e002c  x_base
    bcs.w   loc_1A3AE                               ; 1A292  6500011a
    cmpi.w  #$8, d0                                 ; 1A296  0c400008
    bcc.w   loc_1A3AE                               ; 1A29A  64000112
    move.w  $30(a5), d0                             ; 1A29E  302d0030
    addq.w  #$2, d0                                 ; 1A2A2  5440
    sub.w   $30(a6), d0                             ; 1A2A4  906e0030  z_base
    bcs.w   loc_1A3AE                               ; 1A2A8  65000104
    cmpi.w  #$4, d0                                 ; 1A2AC  0c400004
    bcc.w   loc_1A3AE                               ; 1A2B0  640000fc
    bset.b  #$2, $0(a5)                             ; 1A2B4  08ed00020000
    move.b  $70(a6), $f0(a5)                        ; 1A2BA  1b6e007000f0  energia
    move.b  $3f(a6), $bf(a5)                        ; 1A2C0  1b6e003f00bf  variante
    move.b  $b(a6), $8b(a5)                         ; 1A2C6  1b6e000b008b  paleta
    clr.b   $7b(a6)                                 ; 1A2CC  422e007b  vulnerabilidade
    clr.w   $0(a6)                                  ; 1A2D0  426e0000  flags
    jsr     libera_paleta                           ; 1A2D4  4eb90000400e  Libera a linha de paleta do objeto.
    jmp     oculta_sprite                           ; 1A2DA  4ef900004400
loc_1A2E0:
    cmpi.b  #$1, $24(a6)                            ; 1A2E0  0c2e00010024  duracao_do_passo
    bne.w   loc_1ABF2                               ; 1A2E6  6600090a
    move.b  $8(a6), d0                              ; 1A2EA  102e0008  numero_do_slot
    lea.l   $c000.w, a5                             ; 1A2EE  4bf8c000  objetos
    move.w  #$ffd8, d7                              ; 1A2F2  3e3cffd8
    cmp.b   $ed5c.w, d0                             ; 1A2F6  b038ed5c  vaga_p1_esquerda
    beq.w   loc_1A3AE                               ; 1A2FA  670000b2
    move.w  #$28, d7                                ; 1A2FE  3e3c0028
    cmp.b   $ed5d.w, d0                             ; 1A302  b038ed5d  vaga_p1_direita
    beq.w   loc_1A3AE                               ; 1A306  670000a6
    lea.l   $c200.w, a5                             ; 1A30A  4bf8c200  objeto_jogador2
    move.w  #$ffd8, d7                              ; 1A30E  3e3cffd8
    cmp.b   $ed5e.w, d0                             ; 1A312  b038ed5e  vaga_p2_esquerda
    beq.w   loc_1A3AE                               ; 1A316  67000096
    move.w  #$28, d7                                ; 1A31A  3e3c0028
    cmp.b   $ed5f.w, d0                             ; 1A31E  b038ed5f  vaga_p2_direita
    beq.w   loc_1A3AE                               ; 1A322  6700008a
    moveq   #$0, d7                                 ; 1A326  7e00
    move.w  #$2, d0                                 ; 1A328  303c0002
    move.w  #$6, d3                                 ; 1A32C  363c0006
    lea.l   $ed5c.w, a0                             ; 1A330  41f8ed5c  vaga_p1_esquerda
    lea.l   $c200.w, a3                             ; 1A334  47f8c200  objeto_jogador2
    lea.l   $c000.w, a5                             ; 1A338  4bf8c000  objetos
    cmpi.b  #$2, $1(a4)                             ; 1A33C  0c2c00020001
    beq.b   loc_1A358                               ; 1A342  6714
    move.w  #$6, d0                                 ; 1A344  303c0006
    move.w  #$2, d3                                 ; 1A348  363c0002
    lea.l   $ed5e.w, a0                             ; 1A34C  41f8ed5e  vaga_p2_esquerda
    lea.l   $c000.w, a3                             ; 1A350  47f8c000  objetos
    lea.l   $c200.w, a5                             ; 1A354  4bf8c200  objeto_jogador2
loc_1A358:
    tst.w   (a4, d0.w)                              ; 1A358  4a740000
    bmi.b   loc_1A366                               ; 1A35C  6b08
    tst.b   (a0)+                                   ; 1A35E  4a18
    beq.b   loc_1A3AE                               ; 1A360  674c
    tst.b   (a0)+                                   ; 1A362  4a18
    beq.b   loc_1A3AE                               ; 1A364  6748
loc_1A366:
    movea.l a3, a5                                  ; 1A366  2a4b
    move.w  $2c(a5), d1                             ; 1A368  322d002c
    sub.w   $2c(a6), d1                             ; 1A36C  926e002c  x_base
    move.w  $30(a5), d2                             ; 1A370  342d0030
    sub.w   $30(a6), d2                             ; 1A374  946e0030  z_base
    move.l  (a4, d3.w), d0                          ; 1A378  20343000
    lea.l   $1ac9a(pc), a1                          ; 1A37C  43fa091c
    moveq   #$0, d3                                 ; 1A380  7600
    move.b  $3d(a6), d3                             ; 1A382  162e003d  temperamento
    add.w   d3, d3                                  ; 1A386  d643
    add.b   $8(a6), d3                              ; 1A388  d62e0008  numero_do_slot
    andi.w  #$e, d3                                 ; 1A38C  0243000e
    move.w  (a1, d3.w), d3                          ; 1A390  36313000
    sub.l   d0, d3                                  ; 1A394  9680
    bcs.b   loc_1A40C                               ; 1A396  6574
    neg.w   d1                                      ; 1A398  4441
    neg.w   d2                                      ; 1A39A  4442
    cmpi.w  #$200, d3                               ; 1A39C  0c430200
    bcc.b   loc_1A40C                               ; 1A3A0  646a
    clr.w   $44(a6)                                 ; 1A3A2  426e0044  alvo_vel_x
    clr.w   $4a(a6)                                 ; 1A3A6  426e004a  alvo_vel_z
    bra.w   loc_1A4CC                               ; 1A3AA  60000120
loc_1A3AE:
    move.w  $2c(a5), d1                             ; 1A3AE  322d002c
    add.w   d7, d1                                  ; 1A3B2  d247
    sub.w   $2c(a6), d1                             ; 1A3B4  926e002c  x_base
    move.w  $30(a5), d2                             ; 1A3B8  342d0030
    tst.w   d7                                      ; 1A3BC  4a47
    bne.b   loc_1A3C6                               ; 1A3BE  6606
    bset.b  #$7, $d(a6)                             ; 1A3C0  08ee0007000d
loc_1A3C6:
    sub.w   $30(a6), d2                             ; 1A3C6  946e0030  z_base
    move.w  d2, d3                                  ; 1A3CA  3602
    bpl.b   loc_1A3D0                               ; 1A3CC  6a02
    neg.w   d3                                      ; 1A3CE  4443
loc_1A3D0:
    cmpi.w  #$3, d3                                 ; 1A3D0  0c430003
    bcc.b   loc_1A40C                               ; 1A3D4  6436
    tst.w   d7                                      ; 1A3D6  4a47
    beq.b   loc_1A40C                               ; 1A3D8  6732
    bpl.b   loc_1A3E2                               ; 1A3DA  6a06
    move.w  d1, d3                                  ; 1A3DC  3601
    bmi.b   loc_1A40C                               ; 1A3DE  6b2c
    bra.b   loc_1A3E8                               ; 1A3E0  6006
loc_1A3E2:
    move.w  d1, d3                                  ; 1A3E2  3601
    bpl.b   loc_1A40C                               ; 1A3E4  6a26
    neg.w   d3                                      ; 1A3E6  4443
loc_1A3E8:
    cmpi.w  #$60, d3                                ; 1A3E8  0c430060
    bcs.b   loc_1A40C                               ; 1A3EC  651e
    tst.b   $64(a6)                                 ; 1A3EE  4a2e0064  espera
    bne.b   loc_1A40C                               ; 1A3F2  6618
    move.w  $ed32.w, d4                             ; 1A3F4  3838ed32  camera_x
    addi.w  #$a0, d4                                ; 1A3F8  064400a0
    sub.w   $2c(a6), d4                             ; 1A3FC  986e002c  x_base
    bpl.b   loc_1A404                               ; 1A400  6a02
    neg.w   d4                                      ; 1A402  4444
loc_1A404:
    cmpi.w  #$80, d4                                ; 1A404  0c440080
    bcs.w   loc_1A5A8                               ; 1A408  6500019e
loc_1A40C:
    moveq   #$0, d6                                 ; 1A40C  7c00
    tst.w   d7                                      ; 1A40E  4a47
    bmi.b   loc_1A418                               ; 1A410  6b06
    bne.b   loc_1A424                               ; 1A412  6610
    tst.w   d1                                      ; 1A414  4a41
    bpl.b   loc_1A424                               ; 1A416  6a0c
loc_1A418:
    bsr.b   sub_1A436                               ; 1A418  611c
    tst.w   d0                                      ; 1A41A  4a40
    bmi.w   loc_1A592                               ; 1A41C  6b000174
    bra.w   loc_1A4CC                               ; 1A420  600000aa
loc_1A424:
    neg.w   d1                                      ; 1A424  4441
    bsr.b   sub_1A436                               ; 1A426  610e
    tst.w   d0                                      ; 1A428  4a40
    bmi.w   loc_1A592                               ; 1A42A  6b000166
    neg.w   $44(a6)                                 ; 1A42E  446e0044  alvo_vel_x
    bra.w   loc_1A4CC                               ; 1A432  60000098

; --------------------------------------------------------------------------------
sub_1A436:
    tst.w   d1                                      ; 1A436  4a41
    bpl.b   sub_1A480                               ; 1A438  6a46
    tst.b   $64(a6)                                 ; 1A43A  4a2e0064  espera
    beq.b   loc_1A44A                               ; 1A43E  670a
    bsr.w   sub_1A480                               ; 1A440  6100003e
    neg.w   $44(a6)                                 ; 1A444  446e0044  alvo_vel_x
    rts                                             ; 1A448  4e75
loc_1A44A:
    neg.w   d1                                      ; 1A44A  4441
    cmpi.w  #$10, d1                                ; 1A44C  0c410010
    bcc.b   loc_1A460                               ; 1A450  640e
    tst.w   d7                                      ; 1A452  4a47
    beq.b   loc_1A460                               ; 1A454  670a
    tst.w   d2                                      ; 1A456  4a42
    beq.b   sub_1A480                               ; 1A458  6726
    bset.b  #$1, d6                                 ; 1A45A  08c60001
    bra.b   loc_1A484                               ; 1A45E  6024
loc_1A460:
    bset.b  #$1, d6                                 ; 1A460  08c60001
    move.w  d2, d3                                  ; 1A464  3602
    bpl.b   loc_1A46A                               ; 1A466  6a02
    neg.w   d3                                      ; 1A468  4443
loc_1A46A:
    tst.b   d7                                      ; 1A46A  4a07
    beq.b   loc_1A484                               ; 1A46C  6716
    cmpi.w  #$10, d3                                ; 1A46E  0c430010
    bcs.b   loc_1A47C                               ; 1A472  6508
    cmpi.w  #$80, d1                                ; 1A474  0c410080
    bcc.b   loc_1A4C8                               ; 1A478  644e
    bra.b   loc_1A494                               ; 1A47A  6018
loc_1A47C:
    neg.w   d2                                      ; 1A47C  4442
    bra.b   loc_1A488                               ; 1A47E  6008

; --------------------------------------------------------------------------------
sub_1A480:
    bset.b  #$0, d6                                 ; 1A480  08c60000
loc_1A484:
    tst.w   d2                                      ; 1A484  4a42
    beq.b   loc_1A494                               ; 1A486  670c
loc_1A488:
    bpl.b   loc_1A490                               ; 1A488  6a06
    bset.b  #$2, d6                                 ; 1A48A  08c60002
    bra.b   loc_1A494                               ; 1A48E  6004
loc_1A490:
    bset.b  #$3, d6                                 ; 1A490  08c60003
loc_1A494:
    lea.l   $198a4.l, a0                            ; 1A494  41f9000198a4
    andi.w  #$f, d6                                 ; 1A49A  0246000f
    add.w   d6, d6                                  ; 1A49E  dc46
    add.w   d6, d6                                  ; 1A4A0  dc46
    adda.w  d6, a0                                  ; 1A4A2  d0c6
    move.w  (a0)+, d0                               ; 1A4A4  3018
    move.w  (a0)+, d6                               ; 1A4A6  3c18
    btst.b  #$3, $0(a6)                             ; 1A4A8  082e00030000  flags
    bne.b   loc_1A4B8                               ; 1A4AE  6608
    add.w   d0, d0                                  ; 1A4B0  d040
    add.w   d0, d0                                  ; 1A4B2  d040
    add.w   d6, d6                                  ; 1A4B4  dc46
    add.w   d6, d6                                  ; 1A4B6  dc46
loc_1A4B8:
    add.w   d0, d0                                  ; 1A4B8  d040
    add.w   d6, d6                                  ; 1A4BA  dc46
    move.w  d0, $44(a6)                             ; 1A4BC  3d400044  alvo_vel_x
    move.w  d6, $4a(a6)                             ; 1A4C0  3d46004a  alvo_vel_z
    moveq   #$0, d0                                 ; 1A4C4  7000
    rts                                             ; 1A4C6  4e75
loc_1A4C8:
    moveq   #$ff, d0                                ; 1A4C8  70ff
    rts                                             ; 1A4CA  4e75
loc_1A4CC:
    move.b  $58(a6), d0                             ; 1A4CC  102e0058  colisao
    andi.w  #$c0, d0                                ; 1A4D0  024000c0
    beq.b   loc_1A4F0                               ; 1A4D4  671a
    move.w  $40(a6), d1                             ; 1A4D6  322e0040  vel_x
    btst.b  #$6, d0                                 ; 1A4DA  08000006
    bne.b   loc_1A4E2                               ; 1A4DE  6602
    neg.w   d1                                      ; 1A4E0  4441
loc_1A4E2:
    tst.w   d1                                      ; 1A4E2  4a41
    bmi.b   loc_1A4F0                               ; 1A4E4  6b0a
    cmpi.w  #$41, $66(a6)                           ; 1A4E6  0c6e00410066  altura_do_degrau
    bcs.w   loc_1A6B6                               ; 1A4EC  650001c8
loc_1A4F0:
    moveq   #$0, d1                                 ; 1A4F0  7200
    move.w  $2c(a5), d0                             ; 1A4F2  302d002c
    sub.w   $2c(a6), d0                             ; 1A4F6  906e002c  x_base
    beq.b   loc_1A51E                               ; 1A4FA  6722
    tst.w   d0                                      ; 1A4FC  4a40
    bpl.b   loc_1A510                               ; 1A4FE  6a10
    bset.b  #$7, $c(a6)                             ; 1A500  08ee0007000c  direcao(b7)/costas(b4)
    tst.w   $44(a6)                                 ; 1A506  4a6e0044  alvo_vel_x
    bmi.b   loc_1A51E                               ; 1A50A  6b12
    moveq   #$1, d1                                 ; 1A50C  7201
    bra.b   loc_1A51E                               ; 1A50E  600e
loc_1A510:
    bclr.b  #$7, $c(a6)                             ; 1A510  08ae0007000c  direcao(b7)/costas(b4)
    tst.w   $44(a6)                                 ; 1A516  4a6e0044  alvo_vel_x
    bpl.b   loc_1A51E                               ; 1A51A  6a02
    moveq   #$1, d1                                 ; 1A51C  7201
loc_1A51E:
    bset.b  #$4, $c(a6)                             ; 1A51E  08ee0004000c  direcao(b7)/costas(b4)
    move.w  $30(a5), d0                             ; 1A524  302d0030
    addq.w  #$4, d0                                 ; 1A528  5840
    sub.w   $30(a6), d0                             ; 1A52A  906e0030  z_base
    bpl.b   loc_1A536                               ; 1A52E  6a06
    bclr.b  #$4, $c(a6)                             ; 1A530  08ae0004000c  direcao(b7)/costas(b4)
loc_1A536:
    btst.b  #$4, $c(a6)                             ; 1A536  082e0004000c  direcao(b7)/costas(b4)
    beq.b   loc_1A552                               ; 1A53C  6714
    lea.l   $1ada6(pc), a0                          ; 1A53E  41fa0866  script_1ADA6
    tst.w   $4a(a6)                                 ; 1A542  4a6e004a  alvo_vel_z
    bmi.b   loc_1A54C                               ; 1A546  6b04
    tst.w   d1                                      ; 1A548  4a41
    beq.b   loc_1A564                               ; 1A54A  6718
loc_1A54C:
    lea.l   $1adfa(pc), a0                          ; 1A54C  41fa08ac  script_1ADFA
    bra.b   loc_1A564                               ; 1A550  6012
loc_1A552:
    lea.l   $1ae4e(pc), a0                          ; 1A552  41fa08fa  script_1AE4E
    tst.w   $4a(a6)                                 ; 1A556  4a6e004a  alvo_vel_z
    bpl.b   loc_1A560                               ; 1A55A  6a04
    tst.w   d1                                      ; 1A55C  4a41
    beq.b   loc_1A564                               ; 1A55E  6704
loc_1A560:
    lea.l   $1aea2(pc), a0                          ; 1A560  41fa0940  script_1AEA2
loc_1A564:
    cmp.b   $25(a6), d1                             ; 1A564  b22e0025
    beq.b   loc_1A572                               ; 1A568  6708
    neg.b   $23(a6)                                 ; 1A56A  442e0023  passo_do_script
    addq.b  #$5, $23(a6)                            ; 1A56E  5a2e0023  passo_do_script
loc_1A572:
    move.b  d1, $25(a6)                             ; 1A572  1d410025
    move.l  a0, $28(a6)                             ; 1A576  2d480028  script
    tst.w   $44(a6)                                 ; 1A57A  4a6e0044  alvo_vel_x
    bne.w   loc_1ABF2                               ; 1A57E  66000672
    tst.w   $4a(a6)                                 ; 1A582  4a6e004a  alvo_vel_z
    bne.w   loc_1ABF2                               ; 1A586  6600066a
    addq.b  #$1, $24(a6)                            ; 1A58A  522e0024  duracao_do_passo
    bra.w   loc_1ABF2                               ; 1A58E  60000662
loc_1A592:
    clr.b   $3c(a6)                                 ; 1A592  422e003c
    move.w  #$20, d0                                ; 1A596  303c0020
    neg.w   d7                                      ; 1A59A  4447
    move.w  #$300, $44(a6)                          ; 1A59C  3d7c03000044  alvo_vel_x
    lea.l   $1aef6(pc), a0                          ; 1A5A2  41fa0952  script_1AEF6
    bra.b   loc_1A5BC                               ; 1A5A6  6014
loc_1A5A8:
    move.b  #$1, $3c(a6)                            ; 1A5A8  1d7c0001003c
    move.w  #$ffa0, d0                              ; 1A5AE  303cffa0
    move.w  #$400, $44(a6)                          ; 1A5B2  3d7c04000044  alvo_vel_x
    lea.l   $1af4a(pc), a0                          ; 1A5B8  41fa0990  script_1AF4A
loc_1A5BC:
    move.l  a0, $28(a6)                             ; 1A5BC  2d480028  script
    bclr.b  #$7, $c(a6)                             ; 1A5C0  08ae0007000c  direcao(b7)/costas(b4)
    move.w  #$80, $42(a6)                           ; 1A5C6  3d7c00800042  acel_x
    tst.w   d7                                      ; 1A5CC  4a47
    bmi.b   loc_1A5DC                               ; 1A5CE  6b0c
    bset.b  #$7, $c(a6)                             ; 1A5D0  08ee0007000c  direcao(b7)/costas(b4)
    neg.w   $44(a6)                                 ; 1A5D6  446e0044  alvo_vel_x
    neg.w   d0                                      ; 1A5DA  4440
loc_1A5DC:
    add.w   $2c(a5), d0                             ; 1A5DC  d06d002c
    move.w  d0, $3a(a6)                             ; 1A5E0  3d40003a
    move.b  #$2, $22(a6)                            ; 1A5E4  1d7c00020022  estado
    moveq   #$0, d0                                 ; 1A5EA  7000
    move.w  d0, $46(a6)                             ; 1A5EC  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 1A5F0  3d40004a  alvo_vel_z
    move.b  d0, $23(a6)                             ; 1A5F4  1d400023  passo_do_script
    move.b  #$1, $24(a6)                            ; 1A5F8  1d7c00010024  duracao_do_passo

; --------------------------------------------------------------------------------
elmo_2_estado_02_investida:
    move.w  $3a(a6), d0                             ; 1A5FE  302e003a
    sub.w   $2c(a6), d0                             ; 1A602  906e002c  x_base
    tst.w   $44(a6)                                 ; 1A606  4a6e0044  alvo_vel_x
    bmi.b   loc_1A612                               ; 1A60A  6b06
    tst.w   d0                                      ; 1A60C  4a40
    bpl.b   loc_1A616                               ; 1A60E  6a06
    bra.b   loc_1A636                               ; 1A610  6024
loc_1A612:
    tst.w   d0                                      ; 1A612  4a40
    bpl.b   loc_1A636                               ; 1A614  6a20
loc_1A616:
    move.b  $58(a6), d0                             ; 1A616  102e0058  colisao
    andi.w  #$c0, d0                                ; 1A61A  024000c0
    beq.w   loc_1ABF2                               ; 1A61E  670005d2
    cmpi.w  #$41, $66(a6)                           ; 1A622  0c6e00410066  altura_do_degrau
    bcs.w   loc_1A6B6                               ; 1A628  6500008c
    move.b  #$1e, $64(a6)                           ; 1A62C  1d7c001e0064  espera
    bra.w   loc_1A250                               ; 1A632  6000fc1c
loc_1A636:
    tst.b   $3c(a6)                                 ; 1A636  4a2e003c
    bne.b   loc_1A640                               ; 1A63A  6604
    bra.w   loc_1A250                               ; 1A63C  6000fc12
loc_1A640:
    move.b  #$3, $22(a6)                            ; 1A640  1d7c00030022  estado
    move.w  #$fd00, $4c(a6)                         ; 1A646  3d7cfd00004c  vel_y
    clr.b   $23(a6)                                 ; 1A64C  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 1A650  1d7c00010024  duracao_do_passo
    lea.l   $1b1c6(pc), a0                          ; 1A656  41fa0b6e  script_1B1C6
    move.l  a0, $28(a6)                             ; 1A65A  2d480028  script
    bclr.b  #$4, $58(a6)                            ; 1A65E  08ae00040058  colisao
    clr.b   $25(a6)                                 ; 1A664  422e0025

; --------------------------------------------------------------------------------
elmo_2_estado_03_salto_da_investida:
    btst.b  #$4, $58(a6)                            ; 1A668  082e00040058  colisao
    bne.b   loc_1A698                               ; 1A66E  6628
    tst.b   $25(a6)                                 ; 1A670  4a2e0025
    bne.b   loc_1A690                               ; 1A674  661a
    move.b  $58(a6), d0                             ; 1A676  102e0058  colisao
    andi.w  #$c0, d0                                ; 1A67A  024000c0
    bne.b   loc_1A690                               ; 1A67E  6610
    moveq   #$1, d5                                 ; 1A680  7a01
    move.l  a5, -(a7)                               ; 1A682  2f0d
    moveq   #$0, d0                                 ; 1A684  7000
    movea.l (a7)+, a5                               ; 1A686  2a5f
    tst.b   d0                                      ; 1A688  4a00
    beq.w   loc_1ABF2                               ; 1A68A  67000566
    bra.b   loc_1A698                               ; 1A68E  6008
loc_1A690:
    clr.w   $40(a6)                                 ; 1A690  426e0040  vel_x
    clr.w   $44(a6)                                 ; 1A694  426e0044  alvo_vel_x
loc_1A698:
    move.b  #$80, d6                                ; 1A698  1c3c0080
    moveq   #$0, d7                                 ; 1A69C  7e00
    tst.w   $44(a6)                                 ; 1A69E  4a6e0044  alvo_vel_x
    bmi.w   loc_1A250                               ; 1A6A2  6b00fbac
    move.b  #$40, d6                                ; 1A6A6  1c3c0040
    bra.w   loc_1A250                               ; 1A6AA  6000fba4

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_1A6AE:
    move.b  #$5, $22(a6)                            ; 1A6AE  1d7c00050022  estado
    bra.b   loc_1A6BC                               ; 1A6B4  6006
loc_1A6B6:
    move.b  #$4, $22(a6)                            ; 1A6B6  1d7c00040022  estado
loc_1A6BC:
    lea.l   $1b1de(pc), a0                          ; 1A6BC  41fa0b20  script_1B1DE
    move.l  a0, $28(a6)                             ; 1A6C0  2d480028  script
    move.b  #$7, $24(a6)                            ; 1A6C4  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 1A6CA  7000
    move.b  d0, $23(a6)                             ; 1A6CC  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 1A6D0  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 1A6D4  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 1A6D8  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 1A6DC  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 1A6E0  3d40004a  alvo_vel_z
    move.w  #$10, $42(a6)                           ; 1A6E4  3d7c00100042  acel_x
    bclr.b  #$4, $58(a6)                            ; 1A6EA  08ae00040058  colisao

; --------------------------------------------------------------------------------
elmo_2_estado_04_salto_de_degrau:
    cmpi.b  #$1, $23(a6)                            ; 1A6F0  0c2e00010023  passo_do_script
    bcs.w   loc_1ABF2                               ; 1A6F6  650004fa
    bne.b   loc_1A720                               ; 1A6FA  6624
    cmpi.b  #$1, $24(a6)                            ; 1A6FC  0c2e00010024  duracao_do_passo
    bne.w   loc_1ABF2                               ; 1A702  660004ee
    move.w  #$fa00, d0                              ; 1A706  303cfa00
    cmpi.b  #$4, $22(a6)                            ; 1A70A  0c2e00040022  estado
    beq.b   loc_1A716                               ; 1A710  6704
    move.w  #$f800, d0                              ; 1A712  303cf800
loc_1A716:
    move.w  d0, $4c(a6)                             ; 1A716  3d40004c  vel_y
    bclr.b  #$4, $58(a6)                            ; 1A71A  08ae00040058  colisao
loc_1A720:
    btst.b  #$4, $58(a6)                            ; 1A720  082e00040058  colisao
    bne.b   loc_1A756                               ; 1A726  662e
    move.b  #$ff, $24(a6)                           ; 1A728  1d7c00ff0024  duracao_do_passo
    move.b  #$2, $23(a6)                            ; 1A72E  1d7c00020023  passo_do_script
    tst.b   $4c(a6)                                 ; 1A734  4a2e004c  vel_y
    bmi.b   loc_1A740                               ; 1A738  6b06
    move.b  #$3, $23(a6)                            ; 1A73A  1d7c00030023  passo_do_script
loc_1A740:
    move.w  #$ff00, d1                              ; 1A740  323cff00
    btst.b  #$7, $c(a6)                             ; 1A744  082e0007000c  direcao(b7)/costas(b4)
    bne.b   loc_1A74E                               ; 1A74A  6602
    neg.w   d1                                      ; 1A74C  4441
loc_1A74E:
    move.w  d1, $44(a6)                             ; 1A74E  3d410044  alvo_vel_x
    bra.w   loc_1ABF2                               ; 1A752  6000049e
loc_1A756:
    cmpi.b  #$4, $23(a6)                            ; 1A756  0c2e00040023  passo_do_script
    beq.b   loc_1A786                               ; 1A75C  6728
    move.b  #$4, $22(a6)                            ; 1A75E  1d7c00040022  estado
    lea.l   $1b1de(pc), a0                          ; 1A764  41fa0a78  script_1B1DE
    move.l  a0, $28(a6)                             ; 1A768  2d480028  script
    move.b  #$4, $23(a6)                            ; 1A76C  1d7c00040023  passo_do_script
    move.b  #$7, $24(a6)                            ; 1A772  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 1A778  7000
    move.w  d0, $40(a6)                             ; 1A77A  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 1A77E  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 1A782  3d400044  alvo_vel_x
loc_1A786:
    cmpi.b  #$1, $24(a6)                            ; 1A786  0c2e00010024  duracao_do_passo
    beq.w   loc_1A1DC                               ; 1A78C  6700fa4e
    bra.w   loc_1ABF2                               ; 1A790  60000460
loc_1A794:
    move.b  #$19, $22(a6)                           ; 1A794  1d7c00190022  estado
    lea.l   $1b226(pc), a0                          ; 1A79A  41fa0a8a  script_1B226
    move.l  a0, $28(a6)                             ; 1A79E  2d480028  script
    move.b  #$1, $24(a6)                            ; 1A7A2  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 1A7A8  7000
    move.b  d0, $23(a6)                             ; 1A7AA  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 1A7AE  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 1A7B2  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 1A7B6  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 1A7BA  3d400046  vel_z
    move.w  d0, $48(a6)                             ; 1A7BE  3d400048  acel_z
    move.w  d0, $4a(a6)                             ; 1A7C2  3d40004a  alvo_vel_z

; --------------------------------------------------------------------------------
elmo_2_estado_25_pulo_contra_montado:
    cmpi.b  #$1, $23(a6)                            ; 1A7C6  0c2e00010023  passo_do_script
    bcs.w   loc_1ABF2                               ; 1A7CC  65000424
    bne.b   loc_1A7E8                               ; 1A7D0  6616
    cmpi.b  #$1, $24(a6)                            ; 1A7D2  0c2e00010024  duracao_do_passo
    bne.w   loc_1ABF2                               ; 1A7D8  66000418
    move.w  #$fc00, $4c(a6)                         ; 1A7DC  3d7cfc00004c  vel_y
    bclr.b  #$4, $58(a6)                            ; 1A7E2  08ae00040058  colisao
loc_1A7E8:
    btst.b  #$4, $58(a6)                            ; 1A7E8  082e00040058  colisao
    bne.w   loc_1A1DC                               ; 1A7EE  6600f9ec
    bra.w   loc_1ABF2                               ; 1A7F2  600003fe

; --------------------------------------------------------------------------------
elmo_2_estado_26_sem_uso:
    move.w  $ec2a.w, d0                             ; 1A7F6  3038ec2a  contador_de_quadros
    andi.w  #$7, d0                                 ; 1A7FA  02400007
    cmp.b   $f(a6), d0                              ; 1A7FE  b02e000f  fase_de_decisao
    beq.b   loc_1A808                               ; 1A802  6704
    moveq   #$ff, d3                                ; 1A804  76ff
    rts                                             ; 1A806  4e75
loc_1A808:
    lea.l   $1ad42(pc), a1                          ; 1A808  43fa0538  tabela_de_alcance_dos_golpes_elmo_2
    jmp     ia_escolhe_ataque                       ; 1A80C  4ef90000a95a
loc_1A812:
    move.b  $3d(a6), d0                             ; 1A812  102e003d  temperamento
    andi.b  #$3, d0                                 ; 1A816  02000003
    bne.b   loc_1A824                               ; 1A81A  6608
    tst.b   $1(a5)                                  ; 1A81C  4a2d0001
    bne.w   loc_1A794                               ; 1A820  6600ff72
loc_1A824:
    lea.l   $1ad5e(pc), a0                          ; 1A824  41fa0538  tabela_de_golpes_elmo_2
    add.w   d3, d3                                  ; 1A828  d643
    add.w   d3, d3                                  ; 1A82A  d643
    movea.l (a0, d3.w), a0                          ; 1A82C  20703000
    jmp     (a0)                                    ; 1A830  4ed0

; --------------------------------------------------------------------------------
elmo_2_golpe_0:
    cmpi.b  #$11, $22(a6)                           ; 1A832  0c2e00110022  estado
    beq.b   elmo_2_golpe_1                          ; 1A838  670c
    move.b  #$10, $22(a6)                           ; 1A83A  1d7c00100022  estado
    lea.l   $1af9e(pc), a0                          ; 1A840  41fa075c  script_1AF9E
    bra.b   loc_1A86E                               ; 1A844  6028

; --------------------------------------------------------------------------------
elmo_2_golpe_1:
    move.b  #$12, $22(a6)                           ; 1A846  1d7c00120022  estado
    lea.l   $1b0c2(pc), a0                          ; 1A84C  41fa0874  script_1B0C2
    bra.b   loc_1A86E                               ; 1A850  601c

; --------------------------------------------------------------------------------
elmo_2_golpe_2:
    move.b  #$15, $22(a6)                           ; 1A852  1d7c00150022  estado
    lea.l   $1b13c(pc), a0                          ; 1A858  41fa08e2  script_1B13C
    bra.b   loc_1A86E                               ; 1A85C  6010

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_1A85E:
    move.b  #$18, $22(a6)                           ; 1A85E  1d7c00180022  estado
    bchg.b  #$7, $c(a6)                             ; 1A864  086e0007000c  direcao(b7)/costas(b4)
    lea.l   $1b1be(pc), a0                          ; 1A86A  41fa0952
loc_1A86E:
    move.l  a0, $28(a6)                             ; 1A86E  2d480028  script
    move.b  #$1, $24(a6)                            ; 1A872  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 1A878  7000
    move.b  d0, $23(a6)                             ; 1A87A  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 1A87E  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 1A882  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 1A886  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 1A88A  3d400046  vel_z
    move.w  d0, $48(a6)                             ; 1A88E  3d400048  acel_z
    move.w  d0, $4a(a6)                             ; 1A892  3d40004a  alvo_vel_z
    move.b  #$98, $3e(a6)                           ; 1A896  1d7c0098003e  som_do_golpe

; --------------------------------------------------------------------------------
elmo_2_estado_16_ataque_1:
    tst.b   $23(a6)                                 ; 1A89C  4a2e0023  passo_do_script
    bne.w   loc_1ABF2                               ; 1A8A0  66000350
    cmpi.b  #$2, $24(a6)                            ; 1A8A4  0c2e00020024  duracao_do_passo
    bcs.w   loc_1ABF2                               ; 1A8AA  65000346
    beq.w   loc_1A1DC                               ; 1A8AE  6700f92c
    bsr.w   elmo_2_estado_26_sem_uso                ; 1A8B2  6100ff42
    tst.w   d3                                      ; 1A8B6  4a43
    bpl.w   loc_1A812                               ; 1A8B8  6a00ff58
    bra.w   loc_1ABF2                               ; 1A8BC  60000334

; --------------------------------------------------------------------------------
elmo_2_reacao_00:
    cmpi.b  #$2, $7b(a6)                            ; 1A8C0  0c2e0002007b  vulnerabilidade
    bcc.w   elmo_2_reacao_04                        ; 1A8C6  640000a0
    tst.b   $70(a6)                                 ; 1A8CA  4a2e0070  energia
    beq.w   elmo_2_reacao_04                        ; 1A8CE  67000098
    moveq   #$93, d0                                ; 1A8D2  7093
    tst.b   $7b(a6)                                 ; 1A8D4  4a2e007b  vulnerabilidade
    bne.b   elmo_2_reacao_01                        ; 1A8D8  660c
    move.b  #$6, $22(a6)                            ; 1A8DA  1d7c00060022  estado
    lea.l   $1b2a0(pc), a0                          ; 1A8E0  41fa09be  script_1B2A0
    bra.b   loc_1A914                               ; 1A8E4  602e

; --------------------------------------------------------------------------------
elmo_2_reacao_01:
    moveq   #$93, d0                                ; 1A8E6  7093
    move.b  #$2, $79(a6)                            ; 1A8E8  1d7c00020079  golpe_recebido
    move.b  #$7, $22(a6)                            ; 1A8EE  1d7c00070022  estado
    lea.l   $1b2d0(pc), a0                          ; 1A8F4  41fa09da  script_1B2D0
    bra.b   loc_1A914                               ; 1A8F8  601a

; --------------------------------------------------------------------------------
elmo_2_reacao_02:
    moveq   #$94, d0                                ; 1A8FA  7094
    move.b  #$8, $22(a6)                            ; 1A8FC  1d7c00080022  estado
    lea.l   $1b300(pc), a0                          ; 1A902  41fa09fc  script_1B300
    bra.b   loc_1A914                               ; 1A906  600c

; --------------------------------------------------------------------------------
elmo_2_reacao_03:
    moveq   #$94, d0                                ; 1A908  7094
    move.b  #$9, $22(a6)                            ; 1A90A  1d7c00090022  estado
    lea.l   $1b300(pc), a0                          ; 1A910  41fa09ee  script_1B300
loc_1A914:
    move.b  $79(a6), $7b(a6)                        ; 1A914  1d6e0079007b  golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                 ; 1A91A  422e0079  golpe_recebido
    move.l  a0, $28(a6)                             ; 1A91E  2d480028  script
    jsr     toca_som                                ; 1A922  4eb900003616  Poe o comando D0 na fila $EC40.
    clr.b   $23(a6)                                 ; 1A928  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 1A92C  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 1A932  7000
    move.w  d0, $40(a6)                             ; 1A934  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 1A938  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 1A93C  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 1A940  3d40004a  alvo_vel_z
    move.b  $7a(a6), d0                             ; 1A944  102e007a
    jmp     desconta_energia                        ; 1A948  4ef90000c726

; --------------------------------------------------------------------------------
elmo_2_estado_06_atingido_1:
    tst.b   $23(a6)                                 ; 1A94E  4a2e0023  passo_do_script
    bne.w   loc_1ABF2                               ; 1A952  6600029e
    cmpi.b  #$2, $24(a6)                            ; 1A956  0c2e00020024  duracao_do_passo
    bne.w   loc_1ABF2                               ; 1A95C  66000294
    clr.b   $7b(a6)                                 ; 1A960  422e007b  vulnerabilidade
    bra.w   loc_1A1DC                               ; 1A964  6000f876

; --------------------------------------------------------------------------------
elmo_2_reacao_04:
    move.b  #$ff, $79(a6)                           ; 1A968  1d7c00ff0079  golpe_recebido
    move.b  #$a, $22(a6)                            ; 1A96E  1d7c000a0022  estado
    lea.l   $1b324(pc), a0                          ; 1A974  41fa09ae  script_1B324
    bra.b   loc_1A98A                               ; 1A978  6010

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_1A97A:
    move.b  #$ff, $79(a6)                           ; 1A97A  1d7c00ff0079  golpe_recebido
    move.b  #$b, $22(a6)                            ; 1A980  1d7c000b0022  estado
    lea.l   $1b324(pc), a0                          ; 1A986  41fa099c  script_1B324
loc_1A98A:
    move.b  $79(a6), $7b(a6)                        ; 1A98A  1d6e0079007b  golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                 ; 1A990  422e0079  golpe_recebido
    move.l  a0, $28(a6)                             ; 1A994  2d480028  script
    clr.b   $23(a6)                                 ; 1A998  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 1A99C  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 1A9A2  7000
    move.w  d0, $46(a6)                             ; 1A9A4  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 1A9A8  3d40004a  alvo_vel_z
    move.w  #$fd00, d1                              ; 1A9AC  323cfd00
    btst.b  #$7, $c(a6)                             ; 1A9B0  082e0007000c  direcao(b7)/costas(b4)
    beq.b   loc_1A9BA                               ; 1A9B6  6702
    neg.w   d1                                      ; 1A9B8  4441
loc_1A9BA:
    move.w  #$fc00, $4c(a6)                         ; 1A9BA  3d7cfc00004c  vel_y
    move.w  d1, $40(a6)                             ; 1A9C0  3d410040  vel_x
    move.w  d1, $44(a6)                             ; 1A9C4  3d410044  alvo_vel_x
    bclr.b  #$4, $58(a6)                            ; 1A9C8  08ae00040058  colisao
    move.b  $7a(a6), d0                             ; 1A9CE  102e007a
    jsr     desconta_energia                        ; 1A9D2  4eb90000c726  Desconta D0 da energia +$70.
    moveq   #$95, d0                                ; 1A9D8  7095
    jsr     toca_som                                ; 1A9DA  4eb900003616  Poe o comando D0 na fila $EC40.
    tst.b   $70(a6)                                 ; 1A9E0  4a2e0070  energia
    bne.b   loc_1A9F0                               ; 1A9E4  660a
    moveq   #$1, d1                                 ; 1A9E6  7201
    jsr     sub_195E2                               ; 1A9E8  4eb9000195e2
    moveq   #$54, d0                                ; 1A9EE  7054
loc_1A9F0:
    jmp     toca_som                                ; 1A9F0  4ef900003616

; --------------------------------------------------------------------------------
elmo_2_estado_10_derrubado_1:
    btst.b  #$4, $58(a6)                            ; 1A9F6  082e00040058  colisao
    bne.w   loc_1AAAA                               ; 1A9FC  660000ac
    bra.w   loc_1ABF2                               ; 1AA00  600001f0

; --------------------------------------------------------------------------------
elmo_2_reacao_06:
    move.b  #$ff, $7b(a6)                           ; 1AA04  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 1AA0A  422e0079  golpe_recebido
    move.b  #$c, $22(a6)                            ; 1AA0E  1d7c000c0022  estado
    lea.l   $1b36c(pc), a0                          ; 1AA14  41fa0956  script_1B36C
    move.l  a0, $28(a6)                             ; 1AA18  2d480028  script
    clr.b   $23(a6)                                 ; 1AA1C  422e0023  passo_do_script
    move.b  #$d, $24(a6)                            ; 1AA20  1d7c000d0024  duracao_do_passo
    moveq   #$0, d0                                 ; 1AA26  7000
    move.w  d0, $40(a6)                             ; 1AA28  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 1AA2C  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 1AA30  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 1AA34  3d40004a  alvo_vel_z
    rts                                             ; 1AA38  4e75

; --------------------------------------------------------------------------------
elmo_2_estado_12_arremessado:
    cmpi.b  #$4, $23(a6)                            ; 1AA3A  0c2e00040023  passo_do_script
    beq.b   loc_1AA7A                               ; 1AA40  6738
    bcs.w   loc_1ABF2                               ; 1AA42  650001ae
    btst.b  #$4, $58(a6)                            ; 1AA46  082e00040058  colisao
    beq.w   loc_1ABF2                               ; 1AA4C  670001a4
    moveq   #$4, d0                                 ; 1AA50  7004
    jsr     desconta_energia                        ; 1AA52  4eb90000c726  Desconta D0 da energia +$70.
    bchg.b  #$7, $c(a6)                             ; 1AA58  086e0007000c  direcao(b7)/costas(b4)
    tst.b   $70(a6)                                 ; 1AA5E  4a2e0070  energia
    bne.w   loc_1AAAA                               ; 1AA62  66000046
    moveq   #$1, d1                                 ; 1AA66  7201
    jsr     sub_195E2                               ; 1AA68  4eb9000195e2
    moveq   #$54, d0                                ; 1AA6E  7054
    jsr     toca_som                                ; 1AA70  4eb900003616  Poe o comando D0 na fila $EC40.
    bra.w   loc_1AAAA                               ; 1AA76  60000032
loc_1AA7A:
    move.w  #$ffe0, d0                              ; 1AA7A  303cffe0
    move.w  #$fd00, d1                              ; 1AA7E  323cfd00
    btst.b  #$7, $c(a6)                             ; 1AA82  082e0007000c  direcao(b7)/costas(b4)
    beq.b   loc_1AA8E                               ; 1AA88  6704
    neg.w   d0                                      ; 1AA8A  4440
    neg.w   d1                                      ; 1AA8C  4441
loc_1AA8E:
    add.w   d0, $10(a6)                             ; 1AA8E  d16e0010  x
    subi.w  #$30, $18(a6)                           ; 1AA92  046e00300018  y
    move.w  #$fe00, $4c(a6)                         ; 1AA98  3d7cfe00004c  vel_y
    move.w  d1, $40(a6)                             ; 1AA9E  3d410040  vel_x
    move.w  d1, $44(a6)                             ; 1AAA2  3d410044  alvo_vel_x
    bra.w   loc_1ABF2                               ; 1AAA6  6000014a
loc_1AAAA:
    move.b  #$1, $eca5.w                            ; 1AAAA  11fc0001eca5
    tst.b   $70(a6)                                 ; 1AAB0  4a2e0070  energia
    beq.w   sub_1AB0E                               ; 1AAB4  67000058
    move.b  #$ff, $7b(a6)                           ; 1AAB8  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 1AABE  422e0079  golpe_recebido
    move.b  #$d, $22(a6)                            ; 1AAC2  1d7c000d0022  estado
    lea.l   $1b3cc(pc), a0                          ; 1AAC8  41fa0902  script_1B3CC
    move.l  a0, $28(a6)                             ; 1AACC  2d480028  script
    clr.b   $23(a6)                                 ; 1AAD0  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 1AAD4  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 1AADA  7000
    move.w  d0, $40(a6)                             ; 1AADC  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 1AAE0  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 1AAE4  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 1AAE8  3d40004a  alvo_vel_z
    moveq   #$97, d0                                ; 1AAEC  7097
    jmp     toca_som                                ; 1AAEE  4ef900003616

; --------------------------------------------------------------------------------
elmo_2_estado_13_levantando:
    tst.b   $23(a6)                                 ; 1AAF4  4a2e0023  passo_do_script
    bne.w   loc_1ABF2                               ; 1AAF8  660000f8
    cmpi.b  #$2, $24(a6)                            ; 1AAFC  0c2e00020024  duracao_do_passo
    bne.w   loc_1ABF2                               ; 1AB02  660000ee
    clr.b   $7b(a6)                                 ; 1AB06  422e007b  vulnerabilidade
    bra.w   loc_1A1DC                               ; 1AB0A  6000f6d0

; --------------------------------------------------------------------------------
sub_1AB0E:
    move.b  #$ff, $7b(a6)                           ; 1AB0E  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 1AB14  422e0079  golpe_recebido
    move.b  #$e, $22(a6)                            ; 1AB18  1d7c000e0022  estado
    lea.l   $1b3fc(pc), a0                          ; 1AB1E  41fa08dc  script_1B3FC
    move.l  a0, $28(a6)                             ; 1AB22  2d480028  script
    clr.b   $23(a6)                                 ; 1AB26  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 1AB2A  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 1AB30  7000
    move.w  d0, $40(a6)                             ; 1AB32  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 1AB36  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 1AB3A  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 1AB3E  3d40004a  alvo_vel_z
    moveq   #$97, d0                                ; 1AB42  7097
    jmp     toca_som                                ; 1AB44  4ef900003616

; --------------------------------------------------------------------------------
elmo_2_estado_14_morrendo:
    tst.b   $23(a6)                                 ; 1AB4A  4a2e0023  passo_do_script
    beq.w   loc_1ABF2                               ; 1AB4E  670000a2
    bsr.b   sub_1AB56                               ; 1AB52  6102
    bra.b   elmo_2_estado_15_sumindo                ; 1AB54  6046

; --------------------------------------------------------------------------------
sub_1AB56:
    move.b  #$ff, $7b(a6)                           ; 1AB56  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 1AB5C  422e0079  golpe_recebido
    move.b  #$f, $22(a6)                            ; 1AB60  1d7c000f0022  estado
    lea.l   $1b420(pc), a0                          ; 1AB66  41fa08b8  script_1B420
    move.l  a0, $28(a6)                             ; 1AB6A  2d480028  script
    clr.b   $23(a6)                                 ; 1AB6E  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 1AB72  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 1AB78  7000
    move.w  d0, $40(a6)                             ; 1AB7A  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 1AB7E  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 1AB82  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 1AB86  3d40004a  alvo_vel_z
    subq.w  #$1, $ed5a.w                            ; 1AB8A  5378ed5a  inimigos_vivos
    move.b  $b(a6), $3f(a6)                         ; 1AB8E  1d6e000b003f  paleta; variante
    move.b  #$1e, $26(a6)                           ; 1AB94  1d7c001e0026  temporizador
    rts                                             ; 1AB9A  4e75

; --------------------------------------------------------------------------------
elmo_2_estado_15_sumindo:
    btst.b  #$3, $0(a6)                             ; 1AB9C  082e00030000  flags
    beq.b   loc_1ABDE                               ; 1ABA2  673a
    tst.b   $26(a6)                                 ; 1ABA4  4a2e0026  temporizador
    beq.w   loc_1ABF2                               ; 1ABA8  67000048
    subq.b  #$1, $26(a6)                            ; 1ABAC  532e0026  temporizador
    bne.b   loc_1ABBA                               ; 1ABB0  6608
    move.b  #$97, $b(a6)                            ; 1ABB2  1d7c0097000b  paleta
    bra.b   loc_1ABCE                               ; 1ABB8  6014
loc_1ABBA:
    move.b  $3f(a6), $b(a6)                         ; 1ABBA  1d6e003f000b  variante; paleta
    btst.b  #$0, $26(a6)                            ; 1ABC0  082e00000026  temporizador
    bne.b   loc_1ABCE                               ; 1ABC6  6606
    move.b  #$0, $b(a6)                             ; 1ABC8  1d7c0000000b  paleta
loc_1ABCE:
    jsr     libera_paleta                           ; 1ABCE  4eb90000400e  Libera a linha de paleta do objeto.
    jsr     aloca_paleta                            ; 1ABD4  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    bra.w   loc_1ABF2                               ; 1ABDA  60000016
loc_1ABDE:
    clr.b   $7b(a6)                                 ; 1ABDE  422e007b  vulnerabilidade
    clr.w   $0(a6)                                  ; 1ABE2  426e0000  flags
    jsr     libera_paleta                           ; 1ABE6  4eb90000400e  Libera a linha de paleta do objeto.
    jmp     oculta_sprite                           ; 1ABEC  4ef900004400
loc_1ABF2:
    jsr     acelera_x                               ; 1ABF2  4eb9000045c4  Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z                               ; 1ABF8  4eb9000045d8  Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade                               ; 1ABFE  4eb900004626  Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao                         ; 1AC04  4eb90000458e  Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     colisao_cenario                         ; 1AC0A  4eb90000c42c  Compara com o mapa de alturas.
    jsr     ia_distancias                           ; 1AC10  4eb90000ca6e  Distancia ao quadrado ate cada jogador e escolha do alvo.
    jsr     ia_montaria_livre                       ; 1AC16  4eb90000c924  Procura montaria sem dono mais proxima que o jogador.
    jsr     script_com_caixa_salvando               ; 1AC1C  4eb90000bd54  Salva a posicao base e cai em $BD66.
    jsr     toca_som_do_golpe                       ; 1AC22  4eb90000a938  Toca +$3E no segundo passo do script.
    cmpi.b  #$17, $22(a6)                           ; 1AC28  0c2e00170022  estado
    beq.b   loc_1AC52                               ; 1AC2E  6722
    jsr     sub_0ADB2                               ; 1AC30  4eb90000adb2
    tst.b   d0                                      ; 1AC36  4a00
    beq.b   loc_1AC60                               ; 1AC38  6726
    cmpi.b  #$10, $22(a6)                           ; 1AC3A  0c2e00100022  estado
    bne.b   loc_1AC52                               ; 1AC40  6610
    move.b  #$11, $22(a6)                           ; 1AC42  1d7c00110022  estado
    lea.l   $1b048(pc), a0                          ; 1AC48  41fa03fe  script_1B048
    move.l  a0, $28(a6)                             ; 1AC4C  2d480028  script
    bra.b   loc_1AC60                               ; 1AC50  600e
loc_1AC52:
    cmpi.b  #$3, $22(a6)                            ; 1AC52  0c2e00030022  estado
    bne.b   loc_1AC60                               ; 1AC58  6606
    move.b  #$1, $25(a6)                            ; 1AC5A  1d7c00010025
loc_1AC60:
    jmp     desenha_base_centro                     ; 1AC60  4ef9000041fa

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_1AC66:
    cmpi.b  #$e, $22(a6)                            ; 1AC66  0c2e000e0022  estado
    bne.b   loc_1AC7C                               ; 1AC6C  660e
    btst.b  #$0, $24(a6)                            ; 1AC6E  082e00000024  duracao_do_passo
    beq.b   loc_1AC7C                               ; 1AC74  6706
    jmp     oculta_sprite                           ; 1AC76  4ef900004400
loc_1AC7C:
    jmp     desenha_base_centro                     ; 1AC7C  4ef9000041fa
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 1AC82
    dc.w    $4E71,$4E71,$4E71,$4E71,$5100,$3100,$4100,$2100; 1AC92
    dc.w    $0400,$3900,$2900,$4900                     ; 1ACA2

tabela_de_estados_elmo_2:            ; 1ACAA
    dc.l    elmo_2_estado_00_parado                     ; [00] $1A208
    dc.l    elmo_2_estado_01_perseguindo                ; [01] $1A26A
    dc.l    elmo_2_estado_02_investida                  ; [02] $1A5FE
    dc.l    elmo_2_estado_03_salto_da_investida         ; [03] $1A668
    dc.l    elmo_2_estado_04_salto_de_degrau            ; [04] $1A6F0
    dc.l    elmo_2_estado_04_salto_de_degrau            ; [05] $1A6F0
    dc.l    elmo_2_estado_06_atingido_1                 ; [06] $1A94E
    dc.l    elmo_2_estado_06_atingido_1                 ; [07] $1A94E
    dc.l    elmo_2_estado_06_atingido_1                 ; [08] $1A94E
    dc.l    elmo_2_estado_06_atingido_1                 ; [09] $1A94E
    dc.l    elmo_2_estado_10_derrubado_1                ; [10] $1A9F6
    dc.l    elmo_2_estado_10_derrubado_1                ; [11] $1A9F6
    dc.l    elmo_2_estado_12_arremessado                ; [12] $1AA3A
    dc.l    elmo_2_estado_13_levantando                 ; [13] $1AAF4
    dc.l    elmo_2_estado_14_morrendo                   ; [14] $1AB4A
    dc.l    elmo_2_estado_15_sumindo                    ; [15] $1AB9C
    dc.l    elmo_2_estado_16_ataque_1                   ; [16] $1A89C
    dc.l    elmo_2_estado_16_ataque_1                   ; [17] $1A89C
    dc.l    elmo_2_estado_16_ataque_1                   ; [18] $1A89C
    dc.l    elmo_2_estado_16_ataque_1                   ; [19] $1A89C
    dc.l    elmo_2_estado_16_ataque_1                   ; [20] $1A89C
    dc.l    elmo_2_estado_16_ataque_1                   ; [21] $1A89C
    dc.l    elmo_2_estado_16_ataque_1                   ; [22] $1A89C
    dc.l    elmo_2_estado_16_ataque_1                   ; [23] $1A89C
    dc.l    elmo_2_estado_16_ataque_1                   ; [24] $1A89C
    dc.l    elmo_2_estado_25_pulo_contra_montado        ; [25] $1A7C6
    dc.l    elmo_2_estado_26_sem_uso                    ; [26] $1A7F6

tabela_de_reacoes_elmo_2:            ; 1AD16
    dc.l    elmo_2_reacao_00                            ; [00] $1A8C0
    dc.l    elmo_2_reacao_01                            ; [01] $1A8E6
    dc.l    elmo_2_reacao_02                            ; [02] $1A8FA
    dc.l    elmo_2_reacao_03                            ; [03] $1A908
    dc.l    elmo_2_reacao_04                            ; [04] $1A968
    dc.l    elmo_2_reacao_04                            ; [05] $1A968
    dc.l    elmo_2_reacao_06                            ; [06] $1AA04
    dc.l    elmo_2_reacao_06                            ; [07] $1AA04
    dc.l    elmo_2_reacao_06                            ; [08] $1AA04
    dc.l    elmo_2_reacao_06                            ; [09] $1AA04
    dc.l    elmo_2_reacao_06                            ; [10] $1AA04
tabela_de_alcance_dos_golpes_elmo_2:            ; 1AD42
    dc.l    script_1AF9E                                ; [00] $1AF9E
    dc.l    script_1B0C2                                ; [01] $1B0C2
    dc.l    script_1B13C                                ; [02] $1B13C
    dc.l    script_1B13C                                ; [03] $1B13C
    dc.l    script_1B13C                                ; [04] $1B13C
    dc.l    script_1B13C                                ; [05] $1B13C
    dc.l    script_1B13C                                ; [06] $1B13C
tabela_de_golpes_elmo_2:            ; 1AD5E
    dc.l    elmo_2_golpe_0                              ; [00] $1A832
    dc.l    elmo_2_golpe_1                              ; [01] $1A846
    dc.l    elmo_2_golpe_2                              ; [02] $1A852
    dc.l    elmo_2_golpe_2                              ; [03] $1A852
    dc.l    elmo_2_golpe_2                              ; [04] $1A852
    dc.l    elmo_2_golpe_2                              ; [05] $1A852
    dc.l    elmo_2_golpe_2                              ; [06] $1A852
    dc.w    $0000,$00FF,$0000,$0000                     ; 1AD7A

script_1AD82:                    ; 1AD82  script de 12 bytes por passo, 2 passos
    dc.w    2
    ; dur  16  flags 1  dx   -8  dy    2  quadro  123   caixa [-2, 18, -52, -2]
    ; dur  32  flags 1  dx   -2  dy    5  quadro  163   caixa [-8, 12, -55, -5]
    dc.b    $10,$01,$FF,$F8,$00,$02,$FE,$12,$CC,$FE,$00,$7B
    dc.b    $20,$01,$FF,$FE,$00,$05,$F8,$0C,$C9,$FB,$00,$A3
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1AD9C

script_1ADA6:                    ; 1ADA6  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   6  flags 1  dx   10  dy    0  quadro  111   caixa [-20, 0, -50, 0]
    ; dur   6  flags 1  dx   10  dy    1  quadro  112   caixa [-20, 0, -51, -1]
    ; dur   6  flags 1  dx   11  dy    4  quadro  113   caixa [-21, -1, -54, -4]
    ; dur   6  flags 1  dx   11  dy    7  quadro  114   caixa [-21, -1, -57, -7]
    ; dur   6  flags 1  dx   10  dy    4  quadro  115   caixa [-20, 0, -54, -4]
    ; dur   6  flags 1  dx   10  dy    1  quadro  116   caixa [-20, 0, -51, -1]
    dc.b    $06,$01,$00,$0A,$00,$00,$EC,$00,$CE,$00,$00,$6F
    dc.b    $06,$01,$00,$0A,$00,$01,$EC,$00,$CD,$FF,$00,$70
    dc.b    $06,$01,$00,$0B,$00,$04,$EB,$FF,$CA,$FC,$00,$71
    dc.b    $06,$01,$00,$0B,$00,$07,$EB,$FF,$C7,$F9,$00,$72
    dc.b    $06,$01,$00,$0A,$00,$04,$EC,$00,$CA,$FC,$00,$73
    dc.b    $06,$01,$00,$0A,$00,$01,$EC,$00,$CD,$FF,$00,$74
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1ADF0

script_1ADFA:                    ; 1ADFA  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   6  flags 1  dx   10  dy    1  quadro  116   caixa [-20, 0, -51, -1]
    ; dur   6  flags 1  dx   10  dy    4  quadro  115   caixa [-20, 0, -54, -4]
    ; dur   6  flags 1  dx   11  dy    7  quadro  114   caixa [-21, -1, -57, -7]
    ; dur   6  flags 1  dx   11  dy    4  quadro  113   caixa [-21, -1, -54, -4]
    ; dur   6  flags 1  dx   10  dy    1  quadro  112   caixa [-20, 0, -51, -1]
    ; dur   6  flags 1  dx   10  dy    0  quadro  111   caixa [-20, 0, -50, 0]
    dc.b    $06,$01,$00,$0A,$00,$01,$EC,$00,$CD,$FF,$00,$74
    dc.b    $06,$01,$00,$0A,$00,$04,$EC,$00,$CA,$FC,$00,$73
    dc.b    $06,$01,$00,$0B,$00,$07,$EB,$FF,$C7,$F9,$00,$72
    dc.b    $06,$01,$00,$0B,$00,$04,$EB,$FF,$CA,$FC,$00,$71
    dc.b    $06,$01,$00,$0A,$00,$01,$EC,$00,$CD,$FF,$00,$70
    dc.b    $06,$01,$00,$0A,$00,$00,$EC,$00,$CE,$00,$00,$6F
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1AE44

script_1AE4E:                    ; 1AE4E  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   6  flags 1  dx    1  dy    4  quadro  117   caixa [-11, 9, -54, -4]
    ; dur   6  flags 1  dx    0  dy    0  quadro  118   caixa [-10, 10, -50, 0]
    ; dur   6  flags 1  dx    2  dy    5  quadro  119   caixa [-12, 8, -55, -5]
    ; dur   6  flags 1  dx    1  dy    4  quadro  120   caixa [-11, 9, -54, -4]
    ; dur   6  flags 1  dx    3  dy    4  quadro  121   caixa [-13, 7, -54, -4]
    ; dur   6  flags 1  dx    2  dy    5  quadro  122   caixa [-12, 8, -55, -5]
    dc.b    $06,$01,$00,$01,$00,$04,$F5,$09,$CA,$FC,$00,$75
    dc.b    $06,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$00,$76
    dc.b    $06,$01,$00,$02,$00,$05,$F4,$08,$C9,$FB,$00,$77
    dc.b    $06,$01,$00,$01,$00,$04,$F5,$09,$CA,$FC,$00,$78
    dc.b    $06,$01,$00,$03,$00,$04,$F3,$07,$CA,$FC,$00,$79
    dc.b    $06,$01,$00,$02,$00,$05,$F4,$08,$C9,$FB,$00,$7A
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1AE98

script_1AEA2:                    ; 1AEA2  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   6  flags 1  dx    2  dy    5  quadro  122   caixa [-12, 8, -55, -5]
    ; dur   6  flags 1  dx    3  dy    4  quadro  121   caixa [-13, 7, -54, -4]
    ; dur   6  flags 1  dx    1  dy    4  quadro  120   caixa [-11, 9, -54, -4]
    ; dur   6  flags 1  dx    2  dy    5  quadro  119   caixa [-12, 8, -55, -5]
    ; dur   6  flags 1  dx    0  dy    0  quadro  118   caixa [-10, 10, -50, 0]
    ; dur   6  flags 1  dx    1  dy    4  quadro  117   caixa [-11, 9, -54, -4]
    dc.b    $06,$01,$00,$02,$00,$05,$F4,$08,$C9,$FB,$00,$7A
    dc.b    $06,$01,$00,$03,$00,$04,$F3,$07,$CA,$FC,$00,$79
    dc.b    $06,$01,$00,$01,$00,$04,$F5,$09,$CA,$FC,$00,$78
    dc.b    $06,$01,$00,$02,$00,$05,$F4,$08,$C9,$FB,$00,$77
    dc.b    $06,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$00,$76
    dc.b    $06,$01,$00,$01,$00,$04,$F5,$09,$CA,$FC,$00,$75
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1AEEC

script_1AEF6:                    ; 1AEF6  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   6  flags 1  dx    0  dy    0  quadro  137   caixa [-10, 10, -50, 0]
    ; dur   6  flags 1  dx   -6  dy    0  quadro  138   caixa [-4, 16, -50, 0]
    ; dur   6  flags 1  dx   -3  dy    0  quadro  139   caixa [-7, 13, -50, 0]
    ; dur   6  flags 1  dx    0  dy    0  quadro  140   caixa [-10, 10, -50, 0]
    ; dur   6  flags 1  dx   -8  dy    0  quadro  141   caixa [-2, 18, -50, 0]
    ; dur   6  flags 1  dx   -5  dy    0  quadro  142   caixa [-5, 15, -50, 0]
    dc.b    $06,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$00,$89
    dc.b    $06,$01,$FF,$FA,$00,$00,$FC,$10,$CE,$00,$00,$8A
    dc.b    $06,$01,$FF,$FD,$00,$00,$F9,$0D,$CE,$00,$00,$8B
    dc.b    $06,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$00,$8C
    dc.b    $06,$01,$FF,$F8,$00,$00,$FE,$12,$CE,$00,$00,$8D
    dc.b    $06,$01,$FF,$FB,$00,$00,$FB,$0F,$CE,$00,$00,$8E
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1AF40

script_1AF4A:                    ; 1AF4A  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   4  flags 1  dx    0  dy    0  quadro  137   caixa [-10, 10, -50, 0]
    ; dur   4  flags 1  dx   -6  dy    0  quadro  138   caixa [-4, 16, -50, 0]
    ; dur   4  flags 1  dx   -3  dy    0  quadro  139   caixa [-7, 13, -50, 0]
    ; dur   4  flags 1  dx    0  dy    0  quadro  140   caixa [-10, 10, -50, 0]
    ; dur   4  flags 1  dx   -8  dy    0  quadro  141   caixa [-2, 18, -50, 0]
    ; dur   4  flags 1  dx   -5  dy    0  quadro  142   caixa [-5, 15, -50, 0]
    dc.b    $04,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$00,$89
    dc.b    $04,$01,$FF,$FA,$00,$00,$FC,$10,$CE,$00,$00,$8A
    dc.b    $04,$01,$FF,$FD,$00,$00,$F9,$0D,$CE,$00,$00,$8B
    dc.b    $04,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$00,$8C
    dc.b    $04,$01,$FF,$F8,$00,$00,$FE,$12,$CE,$00,$00,$8D
    dc.b    $04,$01,$FF,$FB,$00,$00,$FB,$0F,$CE,$00,$00,$8E
    dc.w    $FFFF,$0102,$0003,$001E,$C4E0               ; 1AF94

script_1AF9E:                    ; 1AF9E  script de 12 bytes por passo, 10 passos
    dc.w    10
    ; dur  10  flags 1  dx  -13  dy    2  quadro  124   caixa [3, 23, -52, -2]
    ; dur  12  flags 1  dx  -13  dy    2  quadro  124   caixa [3, 23, -52, -2]
    ; dur   2  flags 1  dx   -5  dy    2  quadro  125   caixa [-5, 15, -52, -2]
    ; dur   1  flags 1  dx    4  dy    2  quadro  126   caixa [-14, 6, -52, -2]
    ; dur   1  flags 1  dx    4  dy    2  quadro  126   caixa [-14, 6, -52, -2]
    ; dur   2  flags 1  dx   -5  dy    2  quadro  127   caixa [-5, 15, -52, -2]
    ; dur   2  flags 1  dx   -5  dy    2  quadro  127   caixa [-5, 15, -52, -2]
    ; dur   4  flags 1  dx    4  dy    2  quadro  126   caixa [-14, 6, -52, -2]
    ; dur   4  flags 1  dx   -5  dy    2  quadro  125   caixa [-5, 15, -52, -2]
    ; dur   4  flags 1  dx  -13  dy    2  quadro  124   caixa [3, 23, -52, -2]
    dc.b    $0A,$01,$FF,$F3,$00,$02,$03,$17,$CC,$FE,$00,$7C
    dc.b    $0C,$01,$FF,$F3,$00,$02,$03,$17,$CC,$FE,$00,$7C
    dc.b    $02,$01,$FF,$FB,$00,$02,$FB,$0F,$CC,$FE,$00,$7D
    dc.b    $01,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$00,$7E
    dc.b    $01,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$00,$7E
    dc.b    $02,$01,$FF,$FB,$00,$02,$FB,$0F,$CC,$FE,$00,$7F
    dc.b    $02,$01,$FF,$FB,$00,$02,$FB,$0F,$CC,$FE,$00,$7F
    dc.b    $04,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$00,$7E
    dc.b    $04,$01,$FF,$FB,$00,$02,$FB,$0F,$CC,$FE,$00,$7D
    dc.b    $04,$01,$FF,$F3,$00,$02,$03,$17,$CC,$FE,$00,$7C
    dc.w    $8000,$0000,$8000,$0000,$80A6,$EFDD,$80A7,$0CCF; 1B018
    dc.w    $80A7,$0CCF,$80A8,$1AE4,$8000,$0000,$8000,$0000; 1B028
    dc.w    $8000,$0000,$8000,$0000,$0102,$0003,$001E,$C4E0; 1B038

script_1B048:                    ; 1B048  script de 12 bytes por passo, 7 passos
    dc.w    7
    ; dur  30  flags 1  dx   -9  dy    2  quadro  128   caixa [-1, 19, -52, -2]
    ; dur   4  flags 1  dx  -13  dy    2  quadro  124   caixa [3, 23, -52, -2]
    ; dur   2  flags 1  dx   -5  dy    2  quadro  125   caixa [-5, 15, -52, -2]
    ; dur   1  flags 1  dx    4  dy    2  quadro  126   caixa [-14, 6, -52, -2]
    ; dur   1  flags 1  dx    4  dy    2  quadro  126   caixa [-14, 6, -52, -2]
    ; dur   2  flags 1  dx   -5  dy    2  quadro  127   caixa [-5, 15, -52, -2]
    ; dur   1  flags 1  dx   -9  dy    2  quadro  128   caixa [-1, 19, -52, -2]
    dc.b    $1E,$01,$FF,$F7,$00,$02,$FF,$13,$CC,$FE,$00,$80
    dc.b    $04,$01,$FF,$F3,$00,$02,$03,$17,$CC,$FE,$00,$7C
    dc.b    $02,$01,$FF,$FB,$00,$02,$FB,$0F,$CC,$FE,$00,$7D
    dc.b    $01,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$00,$7E
    dc.b    $01,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$00,$7E
    dc.b    $02,$01,$FF,$FB,$00,$02,$FB,$0F,$CC,$FE,$00,$7F
    dc.b    $01,$01,$FF,$F7,$00,$02,$FF,$13,$CC,$FE,$00,$80
    dc.w    $8000,$0000,$8000,$0000,$80A6,$EFDD,$80A7,$0CCF; 1B09E
    dc.w    $80A7,$0CCF,$80A8,$1AE4,$80A9,$01E5,$0202,$0003; 1B0AE
    dc.w    $0018,$C4E0                                 ; 1B0BE

script_1B0C2:                    ; 1B0C2  script de 12 bytes por passo, 7 passos
    dc.w    7
    ; dur  30  flags 1  dx   -8  dy    2  quadro  123   caixa [-2, 18, -52, -2]
    ; dur   4  flags 1  dx   -8  dy    2  quadro  129   caixa [-2, 18, -52, -2]
    ; dur   2  flags 1  dx   -2  dy    2  quadro  130   caixa [-8, 12, -52, -2]
    ; dur   1  flags 1  dx   10  dy    2  quadro  131   caixa [-20, 0, -52, -2]
    ; dur   1  flags 1  dx   10  dy    2  quadro  131   caixa [-20, 0, -52, -2]
    ; dur   2  flags 1  dx   -4  dy    2  quadro  132   caixa [-6, 14, -52, -2]
    ; dur   1  flags 1  dx   -8  dy    2  quadro  123   caixa [-2, 18, -52, -2]
    dc.b    $1E,$01,$FF,$F8,$00,$02,$FE,$12,$CC,$FE,$00,$7B
    dc.b    $04,$01,$FF,$F8,$00,$02,$FE,$12,$CC,$FE,$00,$81
    dc.b    $02,$01,$FF,$FE,$00,$02,$F8,$0C,$CC,$FE,$00,$82
    dc.b    $01,$01,$00,$0A,$00,$02,$EC,$00,$CC,$FE,$00,$83
    dc.b    $01,$01,$00,$0A,$00,$02,$EC,$00,$CC,$FE,$00,$83
    dc.b    $02,$01,$FF,$FC,$00,$02,$FA,$0E,$CC,$FE,$00,$84
    dc.b    $01,$01,$FF,$F8,$00,$02,$FE,$12,$CC,$FE,$00,$7B
    dc.w    $8000,$0000,$8000,$0000,$80AA,$03E6,$80AB,$17E3; 1B118
    dc.w    $80AB,$17E3,$80AC,$19C0,$80AD,$F9D9,$0504,$0004; 1B128
    dc.w    $0021,$C4F0                                 ; 1B138

script_1B13C:                    ; 1B13C  script de 12 bytes por passo, 8 passos
    dc.w    8
    ; dur   4  flags 1  dx   -8  dy    2  quadro  123   caixa [-2, 18, -52, -2]
    ; dur   4  flags 1  dx  -13  dy    2  quadro  133   caixa [3, 23, -52, -2]
    ; dur   2  flags 1  dx  -11  dy    2  quadro  134   caixa [1, 21, -52, -2]
    ; dur   2  flags 1  dx   -2  dy    2  quadro  135   caixa [-8, 12, -52, -2]
    ; dur   1  flags 1  dx    1  dy    2  quadro  136   caixa [-11, 9, -52, -2]
    ; dur   1  flags 1  dx    1  dy    2  quadro  136   caixa [-11, 9, -52, -2]
    ; dur   2  flags 1  dx   -4  dy    2  quadro  132   caixa [-6, 14, -52, -2]
    ; dur   2  flags 1  dx   -8  dy    2  quadro  123   caixa [-2, 18, -52, -2]
    dc.b    $04,$01,$FF,$F8,$00,$02,$FE,$12,$CC,$FE,$00,$7B
    dc.b    $04,$01,$FF,$F3,$00,$02,$03,$17,$CC,$FE,$00,$85
    dc.b    $02,$01,$FF,$F5,$00,$02,$01,$15,$CC,$FE,$00,$86
    dc.b    $02,$01,$FF,$FE,$00,$02,$F8,$0C,$CC,$FE,$00,$87
    dc.b    $01,$01,$00,$01,$00,$02,$F5,$09,$CC,$FE,$00,$88
    dc.b    $01,$01,$00,$01,$00,$02,$F5,$09,$CC,$FE,$00,$88
    dc.b    $02,$01,$FF,$FC,$00,$02,$FA,$0E,$CC,$FE,$00,$84
    dc.b    $02,$01,$FF,$F8,$00,$02,$FE,$12,$CC,$FE,$00,$7B
    dc.w    $8000,$0000,$8000,$0000,$80AE,$EFE7,$80AF,$F7F2; 1B19E
    dc.w    $80B0,$16E8,$80B0,$16E8,$80B1,$10C9,$80B2,$F8D6; 1B1AE
    dc.w    $0504,$0000,$0010,$D0F0                     ; 1B1BE

script_1B1C6:                    ; 1B1C6  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur   8  flags 1  dx    0  dy    0  quadro  148   caixa [-10, 10, -50, 0]
    dc.b    $08,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$00,$94
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1B1D4

script_1B1DE:                    ; 1B1DE  script de 12 bytes por passo, 5 passos
    dc.w    5
    ; dur   8  flags 1  dx   -4  dy    2  quadro  143   caixa [-6, 14, -52, -2]
    ; dur   4  flags 1  dx   -7  dy    2  quadro  144   caixa [-3, 17, -52, -2]
    ; dur  60  flags 1  dx  -11  dy    2  quadro  145   caixa [1, 21, -52, -2]
    ; dur  60  flags 1  dx    0  dy    0  quadro  146   caixa [-10, 10, -50, 0]
    ; dur   8  flags 1  dx   -4  dy    2  quadro  143   caixa [-6, 14, -52, -2]
    dc.b    $08,$01,$FF,$FC,$00,$02,$FA,$0E,$CC,$FE,$00,$8F
    dc.b    $04,$01,$FF,$F9,$00,$02,$FD,$11,$CC,$FE,$00,$90
    dc.b    $3C,$01,$FF,$F5,$00,$02,$01,$15,$CC,$FE,$00,$91
    dc.b    $3C,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$00,$92
    dc.b    $08,$01,$FF,$FC,$00,$02,$FA,$0E,$CC,$FE,$00,$8F
    dc.w    $FFFF,$0504,$0004,$0024,$BA00               ; 1B21C

script_1B226:                    ; 1B226  script de 12 bytes por passo, 7 passos
    dc.w    7
    ; dur   8  flags 1  dx   -4  dy    2  quadro  143   caixa [-6, 14, -52, -2]
    ; dur   4  flags 1  dx   -7  dy    2  quadro  144   caixa [-3, 17, -52, -2]
    ; dur  16  flags 1  dx  -11  dy    2  quadro  145   caixa [1, 21, -52, -2]
    ; dur   4  flags 1  dx    0  dy    0  quadro  146   caixa [-10, 10, -50, 0]
    ; dur   4  flags 1  dx    9  dy    0  quadro  147   caixa [-19, 1, -50, 0]
    ; dur 255  flags 1  dx    9  dy    0  quadro  147   caixa [-19, 1, -50, 0]
    ; dur 255  flags 1  dx    9  dy    0  quadro  147   caixa [-19, 1, -50, 0]
    dc.b    $08,$01,$FF,$FC,$00,$02,$FA,$0E,$CC,$FE,$00,$8F
    dc.b    $04,$01,$FF,$F9,$00,$02,$FD,$11,$CC,$FE,$00,$90
    dc.b    $10,$01,$FF,$F5,$00,$02,$01,$15,$CC,$FE,$00,$91
    dc.b    $04,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$00,$92
    dc.b    $04,$01,$00,$09,$00,$00,$ED,$01,$CE,$00,$00,$93
    dc.b    $FF,$01,$00,$09,$00,$00,$ED,$01,$CE,$00,$00,$93
    dc.b    $FF,$01,$00,$09,$00,$00,$ED,$01,$CE,$00,$00,$93
    dc.w    $8000,$0000,$8000,$0000,$8000,$0000,$805C,$EFCE; 1B27C
    dc.w    $805D,$11FE,$8000,$0000,$8000,$0000,$0000,$00FF; 1B28C
    dc.w    $0000,$0000                                 ; 1B29C

script_1B2A0:                    ; 1B2A0  script de 12 bytes por passo, 3 passos
    dc.w    3
    ; dur  60  flags 1  dx    5  dy    0  quadro  151   caixa [-15, 5, -50, 0]
    ; dur   6  flags 1  dx   -1  dy    0  quadro  149   caixa [-9, 11, -50, 0]
    ; dur  16  flags 1  dx   -3  dy    0  quadro  150   caixa [-7, 13, -50, 0]
    dc.b    $3C,$01,$00,$05,$00,$00,$F1,$05,$CE,$00,$00,$97
    dc.b    $06,$01,$FF,$FF,$00,$00,$F7,$0B,$CE,$00,$00,$95
    dc.b    $10,$01,$FF,$FD,$00,$00,$F9,$0D,$CE,$00,$00,$96
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1B2C6

script_1B2D0:                    ; 1B2D0  script de 12 bytes por passo, 3 passos
    dc.w    3
    ; dur  60  flags 1  dx    1  dy   -2  quadro  152   caixa [-11, 9, -38, 2]
    ; dur  16  flags 1  dx   -4  dy    0  quadro  150   caixa [-6, 14, -50, 0]
    ; dur   6  flags 1  dx    5  dy    0  quadro  151   caixa [-15, 5, -50, 0]
    dc.b    $3C,$01,$00,$01,$FF,$FE,$F5,$09,$DA,$02,$00,$98
    dc.b    $10,$01,$FF,$FC,$00,$00,$FA,$0E,$CE,$00,$00,$96
    dc.b    $06,$01,$00,$05,$00,$00,$F1,$05,$CE,$00,$00,$97
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1B2F6

script_1B300:                    ; 1B300  script de 12 bytes por passo, 2 passos
    dc.w    2
    ; dur  60  flags 1  dx    1  dy   -2  quadro  152   caixa [-11, 9, -38, 2]
    ; dur  16  flags 1  dx    7  dy   -2  quadro  153   caixa [-17, 3, -38, 2]
    dc.b    $3C,$01,$00,$01,$FF,$FE,$F5,$09,$DA,$02,$00,$98
    dc.b    $10,$01,$00,$07,$FF,$FE,$EF,$03,$DA,$02,$00,$99
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1B31A

script_1B324:                    ; 1B324  script de 12 bytes por passo, 5 passos
    dc.w    5
    ; dur  12  flags 1  dx    8  dy    0  quadro  158   caixa [-8, -8, 0, 0]
    ; dur   8  flags 1  dx   -8  dy    0  quadro  150   caixa [8, 8, 0, 0]
    ; dur  16  flags 1  dx    0  dy    0  quadro  161   caixa [0, 0, 0, 0]
    ; dur 255  flags 1  dx    0  dy    0  quadro  162   caixa [0, 0, 0, 0]
    ; dur 255  flags 1  dx    0  dy    0  quadro  162   caixa [0, 0, 0, 0]
    dc.b    $0C,$01,$00,$08,$00,$00,$F8,$F8,$00,$00,$00,$9E
    dc.b    $08,$01,$FF,$F8,$00,$00,$08,$08,$00,$00,$00,$96
    dc.b    $10,$01,$00,$00,$00,$00,$00,$00,$00,$00,$00,$A1
    dc.b    $FF,$01,$00,$00,$00,$00,$00,$00,$00,$00,$00,$A2
    dc.b    $FF,$01,$00,$00,$00,$00,$00,$00,$00,$00,$00,$A2
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1B362

script_1B36C:                    ; 1B36C  script de 12 bytes por passo, 7 passos
    dc.w    7
    ; dur  12  flags 1  dx  -36  dy   -2  quadro  152   caixa [26, 46, -38, 2]
    ; dur  12  flags 0  dx    0  dy  -16  quadro  154   caixa [0, 0, 16, 16]
    ; dur  24  flags 0  dx   10  dy  -18  quadro  155   caixa [-10, -10, 18, 18]
    ; dur   8  flags 0  dx   -2  dy  -10  quadro  156   caixa [2, 2, 10, 10]
    ; dur   1  flags 0  dx  -32  dy  -48  quadro  157   caixa [32, 32, 48, 48]
    ; dur 255  flags 0  dx    0  dy    0  quadro  157   caixa [0, 0, 0, 0]
    ; dur 255  flags 0  dx    0  dy    0  quadro  157   caixa [0, 0, 0, 0]
    dc.b    $0C,$01,$FF,$DC,$FF,$FE,$1A,$2E,$DA,$02,$00,$98
    dc.b    $0C,$00,$00,$00,$FF,$F0,$00,$00,$10,$10,$00,$9A
    dc.b    $18,$00,$00,$0A,$FF,$EE,$F6,$F6,$12,$12,$00,$9B
    dc.b    $08,$00,$FF,$FE,$FF,$F6,$02,$02,$0A,$0A,$00,$9C
    dc.b    $01,$00,$FF,$E0,$FF,$D0,$20,$20,$30,$30,$00,$9D
    dc.b    $FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$9D
    dc.b    $FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$9D
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1B3C2

script_1B3CC:                    ; 1B3CC  script de 12 bytes por passo, 3 passos
    dc.w    3
    ; dur   8  flags 1  dx    0  dy    4  quadro  160   caixa [0, 0, -4, -4]
    ; dur  60  flags 1  dx    0  dy    4  quadro  158   caixa [0, 0, -4, -4]
    ; dur   8  flags 1  dx    0  dy    4  quadro  159   caixa [0, 0, -4, -4]
    dc.b    $08,$01,$00,$00,$00,$04,$00,$00,$FC,$FC,$00,$A0
    dc.b    $3C,$01,$00,$00,$00,$04,$00,$00,$FC,$FC,$00,$9E
    dc.b    $08,$01,$00,$00,$00,$04,$00,$00,$FC,$FC,$00,$9F
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1B3F2

script_1B3FC:                    ; 1B3FC  script de 12 bytes por passo, 2 passos
    dc.w    2
    ; dur   1  flags 1  dx    0  dy    4  quadro  158   caixa [0, 0, -4, -4]
    ; dur   1  flags 1  dx    0  dy    4  quadro  158   caixa [0, 0, -4, -4]
    dc.b    $01,$01,$00,$00,$00,$04,$00,$00,$FC,$FC,$00,$9E
    dc.b    $01,$01,$00,$00,$00,$04,$00,$00,$FC,$FC,$00,$9E
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1B416

script_1B420:                    ; 1B420  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur  60  flags 1  dx    0  dy    4  quadro  158   caixa [0, 0, -4, -4]
    dc.b    $3C,$01,$00,$00,$00,$04,$00,$00,$FC,$FC,$00,$9E
    dc.w    $FFFF,$4E71,$4E71                           ; 1B42E

; --------------------------------------------------------------------------------
sub_1B434:
    move.b  #$1f, $b(a6)                            ; 1B434  1d7c001f000b  paleta
    bsr.b   sub_1B47C                               ; 1B43A  6140
    clr.b   $5c(a6)                                 ; 1B43C  422e005c
    move.b  $a(a6), $5d(a6)                         ; 1B440  1d6e000a005d
    move.b  #$5, $79(a6)                            ; 1B446  1d7c00050079  golpe_recebido
    moveq   #$20, d0                                ; 1B44C  7020
    jmp     cria_arma                               ; 1B44E  4ef90000aeb0

; --------------------------------------------------------------------------------
cria_objeto_1B454:
    move.b  #$18, $70(a6)                           ; 1B454  1d7c00180070  energia
    move.b  #$1f, $b(a6)                            ; 1B45A  1d7c001f000b  paleta
    bsr.b   sub_1B47C                               ; 1B460  611a
    move.b  #$3c, $5c(a6)                           ; 1B462  1d7c003c005c
    move.b  $a(a6), $5d(a6)                         ; 1B468  1d6e000a005d
    jsr     sub_0C174                               ; 1B46E  4eb90000c174
    moveq   #$20, d0                                ; 1B474  7020
    jmp     cria_arma                               ; 1B476  4ef90000aeb0

; --------------------------------------------------------------------------------
sub_1B47C:
    move.b  #$4, $3f(a6)                            ; 1B47C  1d7c0004003f  variante
    lea.l   $1b4b6(pc), a0                          ; 1B482  41fa0032  soldado_de_elmo_3
    move.l  a0, $2(a6)                              ; 1B486  2d480002  manipulador
    lea.l   $1c164(pc), a0                          ; 1B48A  41fa0cd8  script_1C164
    move.l  a0, $28(a6)                             ; 1B48E  2d480028  script
    move.w  #$f808, $52(a6)                         ; 1B492  3d7cf8080052
    move.b  #$1, $24(a6)                            ; 1B498  1d7c00010024  duracao_do_passo
    move.b  #$ff, $71(a6)                           ; 1B49E  1d7c00ff0071
    move.b  #$13, $73(a6)                           ; 1B4A4  1d7c00130073  golpes_que_da
    move.b  #$7f, $72(a6)                           ; 1B4AA  1d7c007f0072  golpes_que_recebe
    jmp     aloca_paleta                            ; 1B4B0  4ef900003f6e

; --------------------------------------------------------------------------------
; Manipulador de objeto.
soldado_de_elmo_3:
    tst.b   $ec9f.w                                 ; 1B4B6  4a38ec9f  magia_em_curso
    beq.b   loc_1B4D8                               ; 1B4BA  671c
    cmpi.b  #$e, $22(a6)                            ; 1B4BC  0c2e000e0022  estado
    beq.b   loc_1B4D2                               ; 1B4C2  670e
    cmpi.b  #$f, $22(a6)                            ; 1B4C4  0c2e000f0022  estado
    beq.b   loc_1B4D2                               ; 1B4CA  6706
    jmp     sub_0A8A0                               ; 1B4CC  4ef90000a8a0
loc_1B4D2:
    jmp     desenha_base_centro                     ; 1B4D2  4ef9000041fa
loc_1B4D8:
    tst.b   $64(a6)                                 ; 1B4D8  4a2e0064  espera
    beq.b   loc_1B4FA                               ; 1B4DC  671c
    subq.b  #$1, $64(a6)                            ; 1B4DE  532e0064  espera
    move.b  $58(a6), d0                             ; 1B4E2  102e0058  colisao
    andi.b  #$c0, d0                                ; 1B4E6  020000c0
    bne.b   loc_1B4FA                               ; 1B4EA  660e
    cmpi.b  #$8, $64(a6)                            ; 1B4EC  0c2e00080064  espera
    bcs.b   loc_1B4FA                               ; 1B4F2  6506
    move.b  #$7, $64(a6)                            ; 1B4F4  1d7c00070064  espera
loc_1B4FA:
    jsr     restaura_posicao                        ; 1B4FA  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    move.b  $5d(a6), $a(a6)                         ; 1B500  1d6e005d000a
    jsr     ia_sorteia_temperamento                 ; 1B506  4eb900018c76  A cada 128 quadros troca +$3D.
    bclr.b  #$7, $d(a6)                             ; 1B50C  08ae0007000d
    tst.b   $79(a6)                                 ; 1B512  4a2e0079  golpe_recebido
    beq.b   loc_1B52E                               ; 1B516  6716
    lea.l   $1c0d4(pc), a0                          ; 1B518  41fa0bba  tabela_de_reacoes_elmo_3
    moveq   #$0, d0                                 ; 1B51C  7000
    move.b  $79(a6), d0                             ; 1B51E  102e0079  golpe_recebido
    subq.w  #$1, d0                                 ; 1B522  5340
    add.w   d0, d0                                  ; 1B524  d040
    add.w   d0, d0                                  ; 1B526  d040
    movea.l (a0, d0.w), a0                          ; 1B528  20700000
    jsr     (a0)                                    ; 1B52C  4e90
loc_1B52E:
    btst.b  #$3, $0(a6)                             ; 1B52E  082e00030000  flags
    bne.b   loc_1B562                               ; 1B534  662c
    cmpi.b  #$e, $22(a6)                            ; 1B536  0c2e000e0022  estado
    beq.b   loc_1B562                               ; 1B53C  6724
    cmpi.b  #$f, $22(a6)                            ; 1B53E  0c2e000f0022  estado
    beq.b   loc_1B562                               ; 1B544  671c
    cmpi.w  #$1500, $54(a6)                         ; 1B546  0c6e15000054  altura_do_chao
    bcs.b   loc_1B562                               ; 1B54C  6514
    cmpi.w  #$1400, $18(a6)                         ; 1B54E  0c6e14000018  y
    bcs.b   loc_1B562                               ; 1B554  650c
    moveq   #$2, d1                                 ; 1B556  7202
    jsr     ia_perde_registro                       ; 1B558  4eb9000195b2  Libera o registro e conta a derrota.
    bsr.w   sub_1BED4                               ; 1B55E  61000974
loc_1B562:
    moveq   #$0, d6                                 ; 1B562  7c00
    moveq   #$0, d7                                 ; 1B564  7e00
    movea.w $38(a6), a4                             ; 1B566  386e0038  registro_de_ia
    lea.l   $1c068(pc), a0                          ; 1B56A  41fa0afc  tabela_de_estados_elmo_3
    moveq   #$0, d0                                 ; 1B56E  7000
    move.b  $22(a6), d0                             ; 1B570  102e0022  estado
    add.w   d0, d0                                  ; 1B574  d040
    add.w   d0, d0                                  ; 1B576  d040
    movea.l (a0, d0.w), a0                          ; 1B578  20700000
    jmp     (a0)                                    ; 1B57C  4ed0
loc_1B57E:
    move.b  #$0, $22(a6)                            ; 1B57E  1d7c00000022  estado
    lea.l   $1c140(pc), a0                          ; 1B584  41fa0bba  script_1C140
    move.l  a0, $28(a6)                             ; 1B588  2d480028  script
    andi.b  #$1, $23(a6)                            ; 1B58C  022e00010023  passo_do_script
    move.b  #$1, $24(a6)                            ; 1B592  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 1B598  7000
    move.w  d0, $40(a6)                             ; 1B59A  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 1B59E  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 1B5A2  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 1B5A6  3d40004a  alvo_vel_z

; --------------------------------------------------------------------------------
elmo_3_estado_00_parado:
    tst.w   $74(a6)                                 ; 1B5AA  4a6e0074  parametro_de_aparicao
    beq.b   loc_1B5D6                               ; 1B5AE  6726
    cmpi.w  #$1000, $74(a6)                         ; 1B5B0  0c6e10000074  parametro_de_aparicao
    bcs.b   loc_1B5CA                               ; 1B5B6  6512
    move.w  $74(a6), d0                             ; 1B5B8  302e0074  parametro_de_aparicao
    andi.w  #$f, d0                                 ; 1B5BC  0240000f
    cmp.w   $ed5a.w, d0                             ; 1B5C0  b078ed5a  inimigos_vivos
    bcc.b   loc_1B5D2                               ; 1B5C4  640c
    bra.w   loc_1BFC0                               ; 1B5C6  600009f8
loc_1B5CA:
    subq.w  #$1, $74(a6)                            ; 1B5CA  536e0074  parametro_de_aparicao
    bra.w   loc_1BFC0                               ; 1B5CE  600009f0
loc_1B5D2:
    clr.w   $74(a6)                                 ; 1B5D2  426e0074  parametro_de_aparicao
loc_1B5D6:
    tst.b   $5c(a6)                                 ; 1B5D6  4a2e005c
    beq.b   loc_1B5F4                               ; 1B5DA  6718
    subq.b  #$1, $5c(a6)                            ; 1B5DC  532e005c
    btst.b  #$0, $5c(a6)                            ; 1B5E0  082e0000005c
    bne.w   loc_1BFC0                               ; 1B5E6  660009d8
    move.b  #$3f, $a(a6)                            ; 1B5EA  1d7c003f000a
    bra.w   loc_1BFC0                               ; 1B5F0  600009ce
loc_1B5F4:
    bsr.w   elmo_3_estado_26_sem_uso                ; 1B5F4  610005c0
    tst.w   d3                                      ; 1B5F8  4a43
    bpl.w   loc_1BBD8                               ; 1B5FA  6a0005dc
    tst.b   $1(a4)                                  ; 1B5FE  4a2c0001
    bne.w   loc_1B610                               ; 1B602  6600000c
    jsr     ia_montaria_livre                       ; 1B606  4eb90000c924  Procura montaria sem dono mais proxima que o jogador.
    bcc.w   loc_1BFC0                               ; 1B60C  640009b2
loc_1B610:
    move.b  #$1, $22(a6)                            ; 1B610  1d7c00010022  estado
    clr.b   $23(a6)                                 ; 1B616  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 1B61A  1d7c00010024  duracao_do_passo
    moveq   #$20, d0                                ; 1B620  7020
    move.w  d0, $42(a6)                             ; 1B622  3d400042  acel_x
    move.w  d0, $48(a6)                             ; 1B626  3d400048  acel_z

; --------------------------------------------------------------------------------
elmo_3_estado_01_perseguindo:
    bsr.w   elmo_3_estado_26_sem_uso                ; 1B62A  6100058a
    tst.w   d3                                      ; 1B62E  4a43
    bpl.w   loc_1BBD8                               ; 1B630  6a0005a6
    tst.b   $1(a4)                                  ; 1B634  4a2c0001
    bne.b   loc_1B6A0                               ; 1B638  6666
    jsr     ia_montaria_livre                       ; 1B63A  4eb90000c924  Procura montaria sem dono mais proxima que o jogador.
    bcc.w   loc_1B57E                               ; 1B640  6400ff3c
    movea.l a3, a5                                  ; 1B644  2a4b
    moveq   #$0, d7                                 ; 1B646  7e00
    move.w  $2c(a5), d0                             ; 1B648  302d002c
    addq.w  #$4, d0                                 ; 1B64C  5840
    sub.w   $2c(a6), d0                             ; 1B64E  906e002c  x_base
    bcs.w   loc_1B76E                               ; 1B652  6500011a
    cmpi.w  #$8, d0                                 ; 1B656  0c400008
    bcc.w   loc_1B76E                               ; 1B65A  64000112
    move.w  $30(a5), d0                             ; 1B65E  302d0030
    addq.w  #$2, d0                                 ; 1B662  5440
    sub.w   $30(a6), d0                             ; 1B664  906e0030  z_base
    bcs.w   loc_1B76E                               ; 1B668  65000104
    cmpi.w  #$4, d0                                 ; 1B66C  0c400004
    bcc.w   loc_1B76E                               ; 1B670  640000fc
    bset.b  #$2, $0(a5)                             ; 1B674  08ed00020000
    move.b  $70(a6), $f0(a5)                        ; 1B67A  1b6e007000f0  energia
    move.b  $3f(a6), $bf(a5)                        ; 1B680  1b6e003f00bf  variante
    move.b  $b(a6), $8b(a5)                         ; 1B686  1b6e000b008b  paleta
    clr.b   $7b(a6)                                 ; 1B68C  422e007b  vulnerabilidade
    clr.w   $0(a6)                                  ; 1B690  426e0000  flags
    jsr     libera_paleta                           ; 1B694  4eb90000400e  Libera a linha de paleta do objeto.
    jmp     oculta_sprite                           ; 1B69A  4ef900004400
loc_1B6A0:
    cmpi.b  #$1, $24(a6)                            ; 1B6A0  0c2e00010024  duracao_do_passo
    bne.w   loc_1BFC0                               ; 1B6A6  66000918
    move.b  $8(a6), d0                              ; 1B6AA  102e0008  numero_do_slot
    lea.l   $c000.w, a5                             ; 1B6AE  4bf8c000  objetos
    move.w  #$ffd8, d7                              ; 1B6B2  3e3cffd8
    cmp.b   $ed5c.w, d0                             ; 1B6B6  b038ed5c  vaga_p1_esquerda
    beq.w   loc_1B76E                               ; 1B6BA  670000b2
    move.w  #$28, d7                                ; 1B6BE  3e3c0028
    cmp.b   $ed5d.w, d0                             ; 1B6C2  b038ed5d  vaga_p1_direita
    beq.w   loc_1B76E                               ; 1B6C6  670000a6
    lea.l   $c200.w, a5                             ; 1B6CA  4bf8c200  objeto_jogador2
    move.w  #$ffd8, d7                              ; 1B6CE  3e3cffd8
    cmp.b   $ed5e.w, d0                             ; 1B6D2  b038ed5e  vaga_p2_esquerda
    beq.w   loc_1B76E                               ; 1B6D6  67000096
    move.w  #$28, d7                                ; 1B6DA  3e3c0028
    cmp.b   $ed5f.w, d0                             ; 1B6DE  b038ed5f  vaga_p2_direita
    beq.w   loc_1B76E                               ; 1B6E2  6700008a
    moveq   #$0, d7                                 ; 1B6E6  7e00
    move.w  #$2, d0                                 ; 1B6E8  303c0002
    move.w  #$6, d3                                 ; 1B6EC  363c0006
    lea.l   $ed5c.w, a0                             ; 1B6F0  41f8ed5c  vaga_p1_esquerda
    lea.l   $c200.w, a3                             ; 1B6F4  47f8c200  objeto_jogador2
    lea.l   $c000.w, a5                             ; 1B6F8  4bf8c000  objetos
    cmpi.b  #$2, $1(a4)                             ; 1B6FC  0c2c00020001
    beq.b   loc_1B718                               ; 1B702  6714
    move.w  #$6, d0                                 ; 1B704  303c0006
    move.w  #$2, d3                                 ; 1B708  363c0002
    lea.l   $ed5e.w, a0                             ; 1B70C  41f8ed5e  vaga_p2_esquerda
    lea.l   $c000.w, a3                             ; 1B710  47f8c000  objetos
    lea.l   $c200.w, a5                             ; 1B714  4bf8c200  objeto_jogador2
loc_1B718:
    tst.w   (a4, d0.w)                              ; 1B718  4a740000
    bmi.b   loc_1B726                               ; 1B71C  6b08
    tst.b   (a0)+                                   ; 1B71E  4a18
    beq.b   loc_1B76E                               ; 1B720  674c
    tst.b   (a0)+                                   ; 1B722  4a18
    beq.b   loc_1B76E                               ; 1B724  6748
loc_1B726:
    movea.l a3, a5                                  ; 1B726  2a4b
    move.w  $2c(a5), d1                             ; 1B728  322d002c
    sub.w   $2c(a6), d1                             ; 1B72C  926e002c  x_base
    move.w  $30(a5), d2                             ; 1B730  342d0030
    sub.w   $30(a6), d2                             ; 1B734  946e0030  z_base
    move.l  (a4, d3.w), d0                          ; 1B738  20343000
    lea.l   $1c058(pc), a1                          ; 1B73C  43fa091a
    moveq   #$0, d3                                 ; 1B740  7600
    move.b  $3d(a6), d3                             ; 1B742  162e003d  temperamento
    add.w   d3, d3                                  ; 1B746  d643
    add.b   $8(a6), d3                              ; 1B748  d62e0008  numero_do_slot
    andi.w  #$e, d3                                 ; 1B74C  0243000e
    move.w  (a1, d3.w), d3                          ; 1B750  36313000
    sub.l   d0, d3                                  ; 1B754  9680
    bcs.b   loc_1B7CC                               ; 1B756  6574
    neg.w   d1                                      ; 1B758  4441
    neg.w   d2                                      ; 1B75A  4442
    cmpi.w  #$200, d3                               ; 1B75C  0c430200
    bcc.b   loc_1B7CC                               ; 1B760  646a
    clr.w   $44(a6)                                 ; 1B762  426e0044  alvo_vel_x
    clr.w   $4a(a6)                                 ; 1B766  426e004a  alvo_vel_z
    bra.w   loc_1B88C                               ; 1B76A  60000120
loc_1B76E:
    move.w  $2c(a5), d1                             ; 1B76E  322d002c
    add.w   d7, d1                                  ; 1B772  d247
    sub.w   $2c(a6), d1                             ; 1B774  926e002c  x_base
    move.w  $30(a5), d2                             ; 1B778  342d0030
    tst.w   d7                                      ; 1B77C  4a47
    bne.b   loc_1B786                               ; 1B77E  6606
    bset.b  #$7, $d(a6)                             ; 1B780  08ee0007000d
loc_1B786:
    sub.w   $30(a6), d2                             ; 1B786  946e0030  z_base
    move.w  d2, d3                                  ; 1B78A  3602
    bpl.b   loc_1B790                               ; 1B78C  6a02
    neg.w   d3                                      ; 1B78E  4443
loc_1B790:
    cmpi.w  #$3, d3                                 ; 1B790  0c430003
    bcc.b   loc_1B7CC                               ; 1B794  6436
    tst.w   d7                                      ; 1B796  4a47
    beq.b   loc_1B7CC                               ; 1B798  6732
    bpl.b   loc_1B7A2                               ; 1B79A  6a06
    move.w  d1, d3                                  ; 1B79C  3601
    bmi.b   loc_1B7CC                               ; 1B79E  6b2c
    bra.b   loc_1B7A8                               ; 1B7A0  6006
loc_1B7A2:
    move.w  d1, d3                                  ; 1B7A2  3601
    bpl.b   loc_1B7CC                               ; 1B7A4  6a26
    neg.w   d3                                      ; 1B7A6  4443
loc_1B7A8:
    cmpi.w  #$60, d3                                ; 1B7A8  0c430060
    bcs.b   loc_1B7CC                               ; 1B7AC  651e
    tst.b   $64(a6)                                 ; 1B7AE  4a2e0064  espera
    bne.b   loc_1B7CC                               ; 1B7B2  6618
    move.w  $ed32.w, d4                             ; 1B7B4  3838ed32  camera_x
    addi.w  #$a0, d4                                ; 1B7B8  064400a0
    sub.w   $2c(a6), d4                             ; 1B7BC  986e002c  x_base
    bpl.b   loc_1B7C4                               ; 1B7C0  6a02
    neg.w   d4                                      ; 1B7C2  4444
loc_1B7C4:
    cmpi.w  #$80, d4                                ; 1B7C4  0c440080
    bcs.w   loc_1B968                               ; 1B7C8  6500019e
loc_1B7CC:
    moveq   #$0, d6                                 ; 1B7CC  7c00
    tst.w   d7                                      ; 1B7CE  4a47
    bmi.b   loc_1B7D8                               ; 1B7D0  6b06
    bne.b   loc_1B7E4                               ; 1B7D2  6610
    tst.w   d1                                      ; 1B7D4  4a41
    bpl.b   loc_1B7E4                               ; 1B7D6  6a0c
loc_1B7D8:
    bsr.b   sub_1B7F6                               ; 1B7D8  611c
    tst.w   d0                                      ; 1B7DA  4a40
    bmi.w   loc_1B952                               ; 1B7DC  6b000174
    bra.w   loc_1B88C                               ; 1B7E0  600000aa
loc_1B7E4:
    neg.w   d1                                      ; 1B7E4  4441
    bsr.b   sub_1B7F6                               ; 1B7E6  610e
    tst.w   d0                                      ; 1B7E8  4a40
    bmi.w   loc_1B952                               ; 1B7EA  6b000166
    neg.w   $44(a6)                                 ; 1B7EE  446e0044  alvo_vel_x
    bra.w   loc_1B88C                               ; 1B7F2  60000098

; --------------------------------------------------------------------------------
sub_1B7F6:
    tst.w   d1                                      ; 1B7F6  4a41
    bpl.b   sub_1B840                               ; 1B7F8  6a46
    tst.b   $64(a6)                                 ; 1B7FA  4a2e0064  espera
    beq.b   loc_1B80A                               ; 1B7FE  670a
    bsr.w   sub_1B840                               ; 1B800  6100003e
    neg.w   $44(a6)                                 ; 1B804  446e0044  alvo_vel_x
    rts                                             ; 1B808  4e75
loc_1B80A:
    neg.w   d1                                      ; 1B80A  4441
    cmpi.w  #$10, d1                                ; 1B80C  0c410010
    bcc.b   loc_1B820                               ; 1B810  640e
    tst.w   d7                                      ; 1B812  4a47
    beq.b   loc_1B820                               ; 1B814  670a
    tst.w   d2                                      ; 1B816  4a42
    beq.b   sub_1B840                               ; 1B818  6726
    bset.b  #$1, d6                                 ; 1B81A  08c60001
    bra.b   loc_1B844                               ; 1B81E  6024
loc_1B820:
    bset.b  #$1, d6                                 ; 1B820  08c60001
    move.w  d2, d3                                  ; 1B824  3602
    bpl.b   loc_1B82A                               ; 1B826  6a02
    neg.w   d3                                      ; 1B828  4443
loc_1B82A:
    tst.b   d7                                      ; 1B82A  4a07
    beq.b   loc_1B844                               ; 1B82C  6716
    cmpi.w  #$10, d3                                ; 1B82E  0c430010
    bcs.b   loc_1B83C                               ; 1B832  6508
    cmpi.w  #$80, d1                                ; 1B834  0c410080
    bcc.b   loc_1B888                               ; 1B838  644e
    bra.b   loc_1B854                               ; 1B83A  6018
loc_1B83C:
    neg.w   d2                                      ; 1B83C  4442
    bra.b   loc_1B848                               ; 1B83E  6008

; --------------------------------------------------------------------------------
sub_1B840:
    bset.b  #$0, d6                                 ; 1B840  08c60000
loc_1B844:
    tst.w   d2                                      ; 1B844  4a42
    beq.b   loc_1B854                               ; 1B846  670c
loc_1B848:
    bpl.b   loc_1B850                               ; 1B848  6a06
    bset.b  #$2, d6                                 ; 1B84A  08c60002
    bra.b   loc_1B854                               ; 1B84E  6004
loc_1B850:
    bset.b  #$3, d6                                 ; 1B850  08c60003
loc_1B854:
    lea.l   $198a4.l, a0                            ; 1B854  41f9000198a4
    andi.w  #$f, d6                                 ; 1B85A  0246000f
    add.w   d6, d6                                  ; 1B85E  dc46
    add.w   d6, d6                                  ; 1B860  dc46
    adda.w  d6, a0                                  ; 1B862  d0c6
    move.w  (a0)+, d0                               ; 1B864  3018
    move.w  (a0)+, d6                               ; 1B866  3c18
    btst.b  #$3, $0(a6)                             ; 1B868  082e00030000  flags
    bne.b   loc_1B878                               ; 1B86E  6608
    add.w   d0, d0                                  ; 1B870  d040
    add.w   d0, d0                                  ; 1B872  d040
    add.w   d6, d6                                  ; 1B874  dc46
    add.w   d6, d6                                  ; 1B876  dc46
loc_1B878:
    add.w   d0, d0                                  ; 1B878  d040
    add.w   d6, d6                                  ; 1B87A  dc46
    move.w  d0, $44(a6)                             ; 1B87C  3d400044  alvo_vel_x
    move.w  d6, $4a(a6)                             ; 1B880  3d46004a  alvo_vel_z
    moveq   #$0, d0                                 ; 1B884  7000
    rts                                             ; 1B886  4e75
loc_1B888:
    moveq   #$ff, d0                                ; 1B888  70ff
    rts                                             ; 1B88A  4e75
loc_1B88C:
    move.b  $58(a6), d0                             ; 1B88C  102e0058  colisao
    andi.w  #$c0, d0                                ; 1B890  024000c0
    beq.b   loc_1B8B0                               ; 1B894  671a
    move.w  $40(a6), d1                             ; 1B896  322e0040  vel_x
    btst.b  #$6, d0                                 ; 1B89A  08000006
    bne.b   loc_1B8A2                               ; 1B89E  6602
    neg.w   d1                                      ; 1B8A0  4441
loc_1B8A2:
    tst.w   d1                                      ; 1B8A2  4a41
    bmi.b   loc_1B8B0                               ; 1B8A4  6b0a
    cmpi.w  #$41, $66(a6)                           ; 1B8A6  0c6e00410066  altura_do_degrau
    bcs.w   loc_1BA76                               ; 1B8AC  650001c8
loc_1B8B0:
    moveq   #$0, d1                                 ; 1B8B0  7200
    move.w  $2c(a5), d0                             ; 1B8B2  302d002c
    sub.w   $2c(a6), d0                             ; 1B8B6  906e002c  x_base
    beq.b   loc_1B8DE                               ; 1B8BA  6722
    tst.w   d0                                      ; 1B8BC  4a40
    bpl.b   loc_1B8D0                               ; 1B8BE  6a10
    bset.b  #$7, $c(a6)                             ; 1B8C0  08ee0007000c  direcao(b7)/costas(b4)
    tst.w   $44(a6)                                 ; 1B8C6  4a6e0044  alvo_vel_x
    bmi.b   loc_1B8DE                               ; 1B8CA  6b12
    moveq   #$1, d1                                 ; 1B8CC  7201
    bra.b   loc_1B8DE                               ; 1B8CE  600e
loc_1B8D0:
    bclr.b  #$7, $c(a6)                             ; 1B8D0  08ae0007000c  direcao(b7)/costas(b4)
    tst.w   $44(a6)                                 ; 1B8D6  4a6e0044  alvo_vel_x
    bpl.b   loc_1B8DE                               ; 1B8DA  6a02
    moveq   #$1, d1                                 ; 1B8DC  7201
loc_1B8DE:
    bset.b  #$4, $c(a6)                             ; 1B8DE  08ee0004000c  direcao(b7)/costas(b4)
    move.w  $30(a5), d0                             ; 1B8E4  302d0030
    addq.w  #$4, d0                                 ; 1B8E8  5840
    sub.w   $30(a6), d0                             ; 1B8EA  906e0030  z_base
    bpl.b   loc_1B8F6                               ; 1B8EE  6a06
    bclr.b  #$4, $c(a6)                             ; 1B8F0  08ae0004000c  direcao(b7)/costas(b4)
loc_1B8F6:
    btst.b  #$4, $c(a6)                             ; 1B8F6  082e0004000c  direcao(b7)/costas(b4)
    beq.b   loc_1B912                               ; 1B8FC  6714
    lea.l   $1c17c(pc), a0                          ; 1B8FE  41fa087c  script_1C17C
    tst.w   $4a(a6)                                 ; 1B902  4a6e004a  alvo_vel_z
    bmi.b   loc_1B90C                               ; 1B906  6b04
    tst.w   d1                                      ; 1B908  4a41
    beq.b   loc_1B924                               ; 1B90A  6718
loc_1B90C:
    lea.l   $1c1d0(pc), a0                          ; 1B90C  41fa08c2  script_1C1D0
    bra.b   loc_1B924                               ; 1B910  6012
loc_1B912:
    lea.l   $1c224(pc), a0                          ; 1B912  41fa0910  script_1C224
    tst.w   $4a(a6)                                 ; 1B916  4a6e004a  alvo_vel_z
    bpl.b   loc_1B920                               ; 1B91A  6a04
    tst.w   d1                                      ; 1B91C  4a41
    beq.b   loc_1B924                               ; 1B91E  6704
loc_1B920:
    lea.l   $1c278(pc), a0                          ; 1B920  41fa0956  script_1C278
loc_1B924:
    cmp.b   $25(a6), d1                             ; 1B924  b22e0025
    beq.b   loc_1B932                               ; 1B928  6708
    neg.b   $23(a6)                                 ; 1B92A  442e0023  passo_do_script
    addq.b  #$5, $23(a6)                            ; 1B92E  5a2e0023  passo_do_script
loc_1B932:
    move.b  d1, $25(a6)                             ; 1B932  1d410025
    move.l  a0, $28(a6)                             ; 1B936  2d480028  script
    tst.w   $44(a6)                                 ; 1B93A  4a6e0044  alvo_vel_x
    bne.w   loc_1BFC0                               ; 1B93E  66000680
    tst.w   $4a(a6)                                 ; 1B942  4a6e004a  alvo_vel_z
    bne.w   loc_1BFC0                               ; 1B946  66000678
    addq.b  #$1, $24(a6)                            ; 1B94A  522e0024  duracao_do_passo
    bra.w   loc_1BFC0                               ; 1B94E  60000670
loc_1B952:
    clr.b   $3c(a6)                                 ; 1B952  422e003c
    move.w  #$20, d0                                ; 1B956  303c0020
    neg.w   d7                                      ; 1B95A  4447
    move.w  #$300, $44(a6)                          ; 1B95C  3d7c03000044  alvo_vel_x
    lea.l   $1c2cc(pc), a0                          ; 1B962  41fa0968  script_1C2CC
    bra.b   loc_1B97C                               ; 1B966  6014
loc_1B968:
    move.b  #$1, $3c(a6)                            ; 1B968  1d7c0001003c
    move.w  #$ffa0, d0                              ; 1B96E  303cffa0
    move.w  #$400, $44(a6)                          ; 1B972  3d7c04000044  alvo_vel_x
    lea.l   $1c320(pc), a0                          ; 1B978  41fa09a6  script_1C320
loc_1B97C:
    move.l  a0, $28(a6)                             ; 1B97C  2d480028  script
    bclr.b  #$7, $c(a6)                             ; 1B980  08ae0007000c  direcao(b7)/costas(b4)
    move.w  #$80, $42(a6)                           ; 1B986  3d7c00800042  acel_x
    tst.w   d7                                      ; 1B98C  4a47
    bmi.b   loc_1B99C                               ; 1B98E  6b0c
    bset.b  #$7, $c(a6)                             ; 1B990  08ee0007000c  direcao(b7)/costas(b4)
    neg.w   $44(a6)                                 ; 1B996  446e0044  alvo_vel_x
    neg.w   d0                                      ; 1B99A  4440
loc_1B99C:
    add.w   $2c(a5), d0                             ; 1B99C  d06d002c
    move.w  d0, $3a(a6)                             ; 1B9A0  3d40003a
    move.b  #$2, $22(a6)                            ; 1B9A4  1d7c00020022  estado
    moveq   #$0, d0                                 ; 1B9AA  7000
    move.w  d0, $46(a6)                             ; 1B9AC  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 1B9B0  3d40004a  alvo_vel_z
    move.b  d0, $23(a6)                             ; 1B9B4  1d400023  passo_do_script
    move.b  #$1, $24(a6)                            ; 1B9B8  1d7c00010024  duracao_do_passo

; --------------------------------------------------------------------------------
elmo_3_estado_02_investida:
    move.w  $3a(a6), d0                             ; 1B9BE  302e003a
    sub.w   $2c(a6), d0                             ; 1B9C2  906e002c  x_base
    tst.w   $44(a6)                                 ; 1B9C6  4a6e0044  alvo_vel_x
    bmi.b   loc_1B9D2                               ; 1B9CA  6b06
    tst.w   d0                                      ; 1B9CC  4a40
    bpl.b   loc_1B9D6                               ; 1B9CE  6a06
    bra.b   loc_1B9F6                               ; 1B9D0  6024
loc_1B9D2:
    tst.w   d0                                      ; 1B9D2  4a40
    bpl.b   loc_1B9F6                               ; 1B9D4  6a20
loc_1B9D6:
    move.b  $58(a6), d0                             ; 1B9D6  102e0058  colisao
    andi.w  #$c0, d0                                ; 1B9DA  024000c0
    beq.w   loc_1BFC0                               ; 1B9DE  670005e0
    cmpi.w  #$41, $66(a6)                           ; 1B9E2  0c6e00410066  altura_do_degrau
    bcs.w   loc_1BA76                               ; 1B9E8  6500008c
    move.b  #$1e, $64(a6)                           ; 1B9EC  1d7c001e0064  espera
    bra.w   loc_1B610                               ; 1B9F2  6000fc1c
loc_1B9F6:
    tst.b   $3c(a6)                                 ; 1B9F6  4a2e003c
    bne.b   loc_1BA00                               ; 1B9FA  6604
    bra.w   loc_1B610                               ; 1B9FC  6000fc12
loc_1BA00:
    move.b  #$3, $22(a6)                            ; 1BA00  1d7c00030022  estado
    move.w  #$fd00, $4c(a6)                         ; 1BA06  3d7cfd00004c  vel_y
    clr.b   $23(a6)                                 ; 1BA0C  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 1BA10  1d7c00010024  duracao_do_passo
    lea.l   $1c59c(pc), a0                          ; 1BA16  41fa0b84  script_1C59C
    move.l  a0, $28(a6)                             ; 1BA1A  2d480028  script
    bclr.b  #$4, $58(a6)                            ; 1BA1E  08ae00040058  colisao
    clr.b   $25(a6)                                 ; 1BA24  422e0025

; --------------------------------------------------------------------------------
elmo_3_estado_03_salto_da_investida:
    btst.b  #$4, $58(a6)                            ; 1BA28  082e00040058  colisao
    bne.b   loc_1BA58                               ; 1BA2E  6628
    tst.b   $25(a6)                                 ; 1BA30  4a2e0025
    bne.b   loc_1BA50                               ; 1BA34  661a
    move.b  $58(a6), d0                             ; 1BA36  102e0058  colisao
    andi.w  #$c0, d0                                ; 1BA3A  024000c0
    bne.b   loc_1BA50                               ; 1BA3E  6610
    moveq   #$1, d5                                 ; 1BA40  7a01
    move.l  a5, -(a7)                               ; 1BA42  2f0d
    moveq   #$0, d0                                 ; 1BA44  7000
    movea.l (a7)+, a5                               ; 1BA46  2a5f
    tst.b   d0                                      ; 1BA48  4a00
    beq.w   loc_1BFC0                               ; 1BA4A  67000574
    bra.b   loc_1BA58                               ; 1BA4E  6008
loc_1BA50:
    clr.w   $40(a6)                                 ; 1BA50  426e0040  vel_x
    clr.w   $44(a6)                                 ; 1BA54  426e0044  alvo_vel_x
loc_1BA58:
    move.b  #$80, d6                                ; 1BA58  1c3c0080
    moveq   #$0, d7                                 ; 1BA5C  7e00
    tst.w   $44(a6)                                 ; 1BA5E  4a6e0044  alvo_vel_x
    bmi.w   loc_1B610                               ; 1BA62  6b00fbac
    move.b  #$40, d6                                ; 1BA66  1c3c0040
    bra.w   loc_1B610                               ; 1BA6A  6000fba4

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_1BA6E:
    move.b  #$5, $22(a6)                            ; 1BA6E  1d7c00050022  estado
    bra.b   loc_1BA7C                               ; 1BA74  6006
loc_1BA76:
    move.b  #$4, $22(a6)                            ; 1BA76  1d7c00040022  estado
loc_1BA7C:
    lea.l   $1c5b4(pc), a0                          ; 1BA7C  41fa0b36  script_1C5B4
    move.l  a0, $28(a6)                             ; 1BA80  2d480028  script
    move.b  #$7, $24(a6)                            ; 1BA84  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 1BA8A  7000
    move.b  d0, $23(a6)                             ; 1BA8C  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 1BA90  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 1BA94  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 1BA98  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 1BA9C  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 1BAA0  3d40004a  alvo_vel_z
    move.w  #$10, $42(a6)                           ; 1BAA4  3d7c00100042  acel_x
    bclr.b  #$4, $58(a6)                            ; 1BAAA  08ae00040058  colisao

; --------------------------------------------------------------------------------
elmo_3_estado_04_salto_de_degrau:
    cmpi.b  #$1, $23(a6)                            ; 1BAB0  0c2e00010023  passo_do_script
    bcs.w   loc_1BFC0                               ; 1BAB6  65000508
    bne.b   loc_1BAE0                               ; 1BABA  6624
    cmpi.b  #$1, $24(a6)                            ; 1BABC  0c2e00010024  duracao_do_passo
    bne.w   loc_1BFC0                               ; 1BAC2  660004fc
    move.w  #$fa00, d0                              ; 1BAC6  303cfa00
    cmpi.b  #$4, $22(a6)                            ; 1BACA  0c2e00040022  estado
    beq.b   loc_1BAD6                               ; 1BAD0  6704
    move.w  #$f800, d0                              ; 1BAD2  303cf800
loc_1BAD6:
    move.w  d0, $4c(a6)                             ; 1BAD6  3d40004c  vel_y
    bclr.b  #$4, $58(a6)                            ; 1BADA  08ae00040058  colisao
loc_1BAE0:
    btst.b  #$4, $58(a6)                            ; 1BAE0  082e00040058  colisao
    bne.b   loc_1BB16                               ; 1BAE6  662e
    move.b  #$ff, $24(a6)                           ; 1BAE8  1d7c00ff0024  duracao_do_passo
    move.b  #$2, $23(a6)                            ; 1BAEE  1d7c00020023  passo_do_script
    tst.b   $4c(a6)                                 ; 1BAF4  4a2e004c  vel_y
    bmi.b   loc_1BB00                               ; 1BAF8  6b06
    move.b  #$3, $23(a6)                            ; 1BAFA  1d7c00030023  passo_do_script
loc_1BB00:
    move.w  #$ff00, d1                              ; 1BB00  323cff00
    btst.b  #$7, $c(a6)                             ; 1BB04  082e0007000c  direcao(b7)/costas(b4)
    bne.b   loc_1BB0E                               ; 1BB0A  6602
    neg.w   d1                                      ; 1BB0C  4441
loc_1BB0E:
    move.w  d1, $44(a6)                             ; 1BB0E  3d410044  alvo_vel_x
    bra.w   loc_1BFC0                               ; 1BB12  600004ac
loc_1BB16:
    cmpi.b  #$4, $23(a6)                            ; 1BB16  0c2e00040023  passo_do_script
    beq.b   loc_1BB46                               ; 1BB1C  6728
    move.b  #$4, $22(a6)                            ; 1BB1E  1d7c00040022  estado
    lea.l   $1c5b4(pc), a0                          ; 1BB24  41fa0a8e  script_1C5B4
    move.l  a0, $28(a6)                             ; 1BB28  2d480028  script
    move.b  #$4, $23(a6)                            ; 1BB2C  1d7c00040023  passo_do_script
    move.b  #$7, $24(a6)                            ; 1BB32  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 1BB38  7000
    move.w  d0, $40(a6)                             ; 1BB3A  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 1BB3E  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 1BB42  3d400044  alvo_vel_x
loc_1BB46:
    cmpi.b  #$1, $24(a6)                            ; 1BB46  0c2e00010024  duracao_do_passo
    beq.w   loc_1B57E                               ; 1BB4C  6700fa30
    bra.w   loc_1BFC0                               ; 1BB50  6000046e
loc_1BB54:
    move.b  #$19, $22(a6)                           ; 1BB54  1d7c00190022  estado
    lea.l   $1c5fc(pc), a0                          ; 1BB5A  41fa0aa0  script_1C5FC
    move.l  a0, $28(a6)                             ; 1BB5E  2d480028  script
    move.b  #$1, $24(a6)                            ; 1BB62  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 1BB68  7000
    move.b  d0, $23(a6)                             ; 1BB6A  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 1BB6E  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 1BB72  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 1BB76  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 1BB7A  3d400046  vel_z
    move.w  d0, $48(a6)                             ; 1BB7E  3d400048  acel_z
    move.w  d0, $4a(a6)                             ; 1BB82  3d40004a  alvo_vel_z

; --------------------------------------------------------------------------------
elmo_3_estado_25_pulo_contra_montado:
    cmpi.b  #$1, $23(a6)                            ; 1BB86  0c2e00010023  passo_do_script
    bcs.w   loc_1BFC0                               ; 1BB8C  65000432
    bne.b   loc_1BBA8                               ; 1BB90  6616
    cmpi.b  #$1, $24(a6)                            ; 1BB92  0c2e00010024  duracao_do_passo
    bne.w   loc_1BFC0                               ; 1BB98  66000426
    move.w  #$fc00, $4c(a6)                         ; 1BB9C  3d7cfc00004c  vel_y
    bclr.b  #$4, $58(a6)                            ; 1BBA2  08ae00040058  colisao
loc_1BBA8:
    btst.b  #$4, $58(a6)                            ; 1BBA8  082e00040058  colisao
    bne.w   loc_1B57E                               ; 1BBAE  6600f9ce
    bra.w   loc_1BFC0                               ; 1BBB2  6000040c

; --------------------------------------------------------------------------------
elmo_3_estado_26_sem_uso:
    move.w  $ec2a.w, d0                             ; 1BBB6  3038ec2a  contador_de_quadros
    andi.w  #$3, d0                                 ; 1BBBA  02400003
    move.b  $f(a6), d1                              ; 1BBBE  122e000f  fase_de_decisao
    andi.w  #$3, d1                                 ; 1BBC2  02410003
    cmp.b   d0, d1                                  ; 1BBC6  b200
    beq.b   loc_1BBCE                               ; 1BBC8  6704
    moveq   #$ff, d3                                ; 1BBCA  76ff
    rts                                             ; 1BBCC  4e75
loc_1BBCE:
    lea.l   $1c100(pc), a1                          ; 1BBCE  43fa0530  tabela_de_alcance_dos_golpes_elmo_3
    jmp     ia_escolhe_ataque                       ; 1BBD2  4ef90000a95a
loc_1BBD8:
    move.b  $3d(a6), d0                             ; 1BBD8  102e003d  temperamento
    andi.b  #$3, d0                                 ; 1BBDC  02000003
    bne.b   loc_1BBEA                               ; 1BBE0  6608
    tst.b   $1(a5)                                  ; 1BBE2  4a2d0001
    bne.w   loc_1BB54                               ; 1BBE6  6600ff6c
loc_1BBEA:
    lea.l   $1c11c(pc), a0                          ; 1BBEA  41fa0530  tabela_de_golpes_elmo_3
    add.w   d3, d3                                  ; 1BBEE  d643
    add.w   d3, d3                                  ; 1BBF0  d643
    movea.l (a0, d3.w), a0                          ; 1BBF2  20703000
    jmp     (a0)                                    ; 1BBF6  4ed0

; --------------------------------------------------------------------------------
elmo_3_golpe_0:
    cmpi.b  #$11, $22(a6)                           ; 1BBF8  0c2e00110022  estado
    beq.b   elmo_3_golpe_1                          ; 1BBFE  670c
    move.b  #$10, $22(a6)                           ; 1BC00  1d7c00100022  estado
    lea.l   $1c374(pc), a0                          ; 1BC06  41fa076c  script_1C374
    bra.b   loc_1BC34                               ; 1BC0A  6028

; --------------------------------------------------------------------------------
elmo_3_golpe_1:
    move.b  #$12, $22(a6)                           ; 1BC0C  1d7c00120022  estado
    lea.l   $1c498(pc), a0                          ; 1BC12  41fa0884  script_1C498
    bra.b   loc_1BC34                               ; 1BC16  601c

; --------------------------------------------------------------------------------
elmo_3_golpe_2:
    move.b  #$15, $22(a6)                           ; 1BC18  1d7c00150022  estado
    lea.l   $1c512(pc), a0                          ; 1BC1E  41fa08f2  script_1C512
    bra.b   loc_1BC34                               ; 1BC22  6010

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_1BC24:
    move.b  #$18, $22(a6)                           ; 1BC24  1d7c00180022  estado
    bchg.b  #$7, $c(a6)                             ; 1BC2A  086e0007000c  direcao(b7)/costas(b4)
    lea.l   $1c594(pc), a0                          ; 1BC30  41fa0962
loc_1BC34:
    move.l  a0, $28(a6)                             ; 1BC34  2d480028  script
    move.b  #$1, $24(a6)                            ; 1BC38  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 1BC3E  7000
    move.b  d0, $23(a6)                             ; 1BC40  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 1BC44  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 1BC48  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 1BC4C  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 1BC50  3d400046  vel_z
    move.w  d0, $48(a6)                             ; 1BC54  3d400048  acel_z
    move.w  d0, $4a(a6)                             ; 1BC58  3d40004a  alvo_vel_z
    move.b  #$98, $3e(a6)                           ; 1BC5C  1d7c0098003e  som_do_golpe

; --------------------------------------------------------------------------------
elmo_3_estado_16_ataque_1:
    tst.b   $23(a6)                                 ; 1BC62  4a2e0023  passo_do_script
    bne.w   loc_1BFC0                               ; 1BC66  66000358
    cmpi.b  #$2, $24(a6)                            ; 1BC6A  0c2e00020024  duracao_do_passo
    bcs.w   loc_1BFC0                               ; 1BC70  6500034e
    beq.w   loc_1B57E                               ; 1BC74  6700f908
    bsr.w   elmo_3_estado_26_sem_uso                ; 1BC78  6100ff3c
    tst.w   d3                                      ; 1BC7C  4a43
    bpl.w   loc_1BBD8                               ; 1BC7E  6a00ff58
    bra.w   loc_1BFC0                               ; 1BC82  6000033c

; --------------------------------------------------------------------------------
elmo_3_reacao_00:
    cmpi.b  #$2, $7b(a6)                            ; 1BC86  0c2e0002007b  vulnerabilidade
    bcc.w   elmo_3_reacao_04                        ; 1BC8C  640000a0
    tst.b   $70(a6)                                 ; 1BC90  4a2e0070  energia
    beq.w   elmo_3_reacao_04                        ; 1BC94  67000098
    moveq   #$93, d0                                ; 1BC98  7093
    tst.b   $7b(a6)                                 ; 1BC9A  4a2e007b  vulnerabilidade
    bne.b   elmo_3_reacao_01                        ; 1BC9E  660c
    move.b  #$6, $22(a6)                            ; 1BCA0  1d7c00060022  estado
    lea.l   $1c676(pc), a0                          ; 1BCA6  41fa09ce  script_1C676
    bra.b   loc_1BCDA                               ; 1BCAA  602e

; --------------------------------------------------------------------------------
elmo_3_reacao_01:
    moveq   #$93, d0                                ; 1BCAC  7093
    move.b  #$2, $79(a6)                            ; 1BCAE  1d7c00020079  golpe_recebido
    move.b  #$7, $22(a6)                            ; 1BCB4  1d7c00070022  estado
    lea.l   $1c6a6(pc), a0                          ; 1BCBA  41fa09ea  script_1C6A6
    bra.b   loc_1BCDA                               ; 1BCBE  601a

; --------------------------------------------------------------------------------
elmo_3_reacao_02:
    moveq   #$94, d0                                ; 1BCC0  7094
    move.b  #$8, $22(a6)                            ; 1BCC2  1d7c00080022  estado
    lea.l   $1c6d6(pc), a0                          ; 1BCC8  41fa0a0c  script_1C6D6
    bra.b   loc_1BCDA                               ; 1BCCC  600c

; --------------------------------------------------------------------------------
elmo_3_reacao_03:
    moveq   #$94, d0                                ; 1BCCE  7094
    move.b  #$9, $22(a6)                            ; 1BCD0  1d7c00090022  estado
    lea.l   $1c6d6(pc), a0                          ; 1BCD6  41fa09fe  script_1C6D6
loc_1BCDA:
    move.b  $79(a6), $7b(a6)                        ; 1BCDA  1d6e0079007b  golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                 ; 1BCE0  422e0079  golpe_recebido
    move.l  a0, $28(a6)                             ; 1BCE4  2d480028  script
    jsr     toca_som                                ; 1BCE8  4eb900003616  Poe o comando D0 na fila $EC40.
    clr.b   $23(a6)                                 ; 1BCEE  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 1BCF2  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 1BCF8  7000
    move.w  d0, $40(a6)                             ; 1BCFA  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 1BCFE  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 1BD02  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 1BD06  3d40004a  alvo_vel_z
    move.b  $7a(a6), d0                             ; 1BD0A  102e007a
    jmp     desconta_energia                        ; 1BD0E  4ef90000c726

; --------------------------------------------------------------------------------
elmo_3_estado_06_atingido_1:
    tst.b   $23(a6)                                 ; 1BD14  4a2e0023  passo_do_script
    bne.w   loc_1BFC0                               ; 1BD18  660002a6
    cmpi.b  #$2, $24(a6)                            ; 1BD1C  0c2e00020024  duracao_do_passo
    bne.w   loc_1BFC0                               ; 1BD22  6600029c
    clr.b   $7b(a6)                                 ; 1BD26  422e007b  vulnerabilidade
    bra.w   loc_1B57E                               ; 1BD2A  6000f852

; --------------------------------------------------------------------------------
elmo_3_reacao_04:
    move.b  #$ff, $79(a6)                           ; 1BD2E  1d7c00ff0079  golpe_recebido
    move.b  #$a, $22(a6)                            ; 1BD34  1d7c000a0022  estado
    lea.l   $1c6fa(pc), a0                          ; 1BD3A  41fa09be  script_1C6FA
    bra.b   loc_1BD50                               ; 1BD3E  6010

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_1BD40:
    move.b  #$ff, $79(a6)                           ; 1BD40  1d7c00ff0079  golpe_recebido
    move.b  #$b, $22(a6)                            ; 1BD46  1d7c000b0022  estado
    lea.l   $1c6fa(pc), a0                          ; 1BD4C  41fa09ac  script_1C6FA
loc_1BD50:
    move.b  $79(a6), $7b(a6)                        ; 1BD50  1d6e0079007b  golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                 ; 1BD56  422e0079  golpe_recebido
    move.l  a0, $28(a6)                             ; 1BD5A  2d480028  script
    clr.b   $23(a6)                                 ; 1BD5E  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 1BD62  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 1BD68  7000
    move.w  d0, $46(a6)                             ; 1BD6A  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 1BD6E  3d40004a  alvo_vel_z
    move.w  #$fd00, d1                              ; 1BD72  323cfd00
    btst.b  #$7, $c(a6)                             ; 1BD76  082e0007000c  direcao(b7)/costas(b4)
    beq.b   loc_1BD80                               ; 1BD7C  6702
    neg.w   d1                                      ; 1BD7E  4441
loc_1BD80:
    move.w  #$fc00, $4c(a6)                         ; 1BD80  3d7cfc00004c  vel_y
    move.w  d1, $40(a6)                             ; 1BD86  3d410040  vel_x
    move.w  d1, $44(a6)                             ; 1BD8A  3d410044  alvo_vel_x
    bclr.b  #$4, $58(a6)                            ; 1BD8E  08ae00040058  colisao
    move.b  $7a(a6), d0                             ; 1BD94  102e007a
    jsr     desconta_energia                        ; 1BD98  4eb90000c726  Desconta D0 da energia +$70.
    moveq   #$95, d0                                ; 1BD9E  7095
    jsr     toca_som                                ; 1BDA0  4eb900003616  Poe o comando D0 na fila $EC40.
    tst.b   $70(a6)                                 ; 1BDA6  4a2e0070  energia
    bne.b   loc_1BDB6                               ; 1BDAA  660a
    moveq   #$1, d1                                 ; 1BDAC  7201
    jsr     sub_195E2                               ; 1BDAE  4eb9000195e2
    moveq   #$54, d0                                ; 1BDB4  7054
loc_1BDB6:
    jmp     toca_som                                ; 1BDB6  4ef900003616

; --------------------------------------------------------------------------------
elmo_3_estado_10_derrubado_1:
    btst.b  #$4, $58(a6)                            ; 1BDBC  082e00040058  colisao
    bne.w   loc_1BE70                               ; 1BDC2  660000ac
    bra.w   loc_1BFC0                               ; 1BDC6  600001f8

; --------------------------------------------------------------------------------
elmo_3_reacao_06:
    move.b  #$ff, $7b(a6)                           ; 1BDCA  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 1BDD0  422e0079  golpe_recebido
    move.b  #$c, $22(a6)                            ; 1BDD4  1d7c000c0022  estado
    lea.l   $1c742(pc), a0                          ; 1BDDA  41fa0966  script_1C742
    move.l  a0, $28(a6)                             ; 1BDDE  2d480028  script
    clr.b   $23(a6)                                 ; 1BDE2  422e0023  passo_do_script
    move.b  #$d, $24(a6)                            ; 1BDE6  1d7c000d0024  duracao_do_passo
    moveq   #$0, d0                                 ; 1BDEC  7000
    move.w  d0, $40(a6)                             ; 1BDEE  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 1BDF2  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 1BDF6  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 1BDFA  3d40004a  alvo_vel_z
    rts                                             ; 1BDFE  4e75

; --------------------------------------------------------------------------------
elmo_3_estado_12_arremessado:
    cmpi.b  #$4, $23(a6)                            ; 1BE00  0c2e00040023  passo_do_script
    beq.b   loc_1BE40                               ; 1BE06  6738
    bcs.w   loc_1BFC0                               ; 1BE08  650001b6
    btst.b  #$4, $58(a6)                            ; 1BE0C  082e00040058  colisao
    beq.w   loc_1BFC0                               ; 1BE12  670001ac
    moveq   #$4, d0                                 ; 1BE16  7004
    jsr     desconta_energia                        ; 1BE18  4eb90000c726  Desconta D0 da energia +$70.
    bchg.b  #$7, $c(a6)                             ; 1BE1E  086e0007000c  direcao(b7)/costas(b4)
    tst.b   $70(a6)                                 ; 1BE24  4a2e0070  energia
    bne.w   loc_1BE70                               ; 1BE28  66000046
    moveq   #$1, d1                                 ; 1BE2C  7201
    jsr     sub_195E2                               ; 1BE2E  4eb9000195e2
    moveq   #$54, d0                                ; 1BE34  7054
    jsr     toca_som                                ; 1BE36  4eb900003616  Poe o comando D0 na fila $EC40.
    bra.w   loc_1BE70                               ; 1BE3C  60000032
loc_1BE40:
    move.w  #$ffe0, d0                              ; 1BE40  303cffe0
    move.w  #$fd00, d1                              ; 1BE44  323cfd00
    btst.b  #$7, $c(a6)                             ; 1BE48  082e0007000c  direcao(b7)/costas(b4)
    beq.b   loc_1BE54                               ; 1BE4E  6704
    neg.w   d0                                      ; 1BE50  4440
    neg.w   d1                                      ; 1BE52  4441
loc_1BE54:
    add.w   d0, $10(a6)                             ; 1BE54  d16e0010  x
    subi.w  #$30, $18(a6)                           ; 1BE58  046e00300018  y
    move.w  #$fe00, $4c(a6)                         ; 1BE5E  3d7cfe00004c  vel_y
    move.w  d1, $40(a6)                             ; 1BE64  3d410040  vel_x
    move.w  d1, $44(a6)                             ; 1BE68  3d410044  alvo_vel_x
    bra.w   loc_1BFC0                               ; 1BE6C  60000152
loc_1BE70:
    move.b  #$1, $eca5.w                            ; 1BE70  11fc0001eca5
    tst.b   $70(a6)                                 ; 1BE76  4a2e0070  energia
    beq.w   sub_1BED4                               ; 1BE7A  67000058
    move.b  #$ff, $7b(a6)                           ; 1BE7E  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 1BE84  422e0079  golpe_recebido
    move.b  #$d, $22(a6)                            ; 1BE88  1d7c000d0022  estado
    lea.l   $1c7a2(pc), a0                          ; 1BE8E  41fa0912  script_1C7A2
    move.l  a0, $28(a6)                             ; 1BE92  2d480028  script
    clr.b   $23(a6)                                 ; 1BE96  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 1BE9A  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 1BEA0  7000
    move.w  d0, $40(a6)                             ; 1BEA2  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 1BEA6  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 1BEAA  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 1BEAE  3d40004a  alvo_vel_z
    moveq   #$97, d0                                ; 1BEB2  7097
    jmp     toca_som                                ; 1BEB4  4ef900003616

; --------------------------------------------------------------------------------
elmo_3_estado_13_levantando:
    tst.b   $23(a6)                                 ; 1BEBA  4a2e0023  passo_do_script
    bne.w   loc_1BFC0                               ; 1BEBE  66000100
    cmpi.b  #$2, $24(a6)                            ; 1BEC2  0c2e00020024  duracao_do_passo
    bne.w   loc_1BFC0                               ; 1BEC8  660000f6
    clr.b   $7b(a6)                                 ; 1BECC  422e007b  vulnerabilidade
    bra.w   loc_1B57E                               ; 1BED0  6000f6ac

; --------------------------------------------------------------------------------
sub_1BED4:
    move.b  #$ff, $7b(a6)                           ; 1BED4  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 1BEDA  422e0079  golpe_recebido
    move.b  #$e, $22(a6)                            ; 1BEDE  1d7c000e0022  estado
    lea.l   $1c7d2(pc), a0                          ; 1BEE4  41fa08ec  script_1C7D2
    move.l  a0, $28(a6)                             ; 1BEE8  2d480028  script
    clr.b   $23(a6)                                 ; 1BEEC  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 1BEF0  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 1BEF6  7000
    move.w  d0, $40(a6)                             ; 1BEF8  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 1BEFC  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 1BF00  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 1BF04  3d40004a  alvo_vel_z
    moveq   #$97, d0                                ; 1BF08  7097
    jmp     toca_som                                ; 1BF0A  4ef900003616

; --------------------------------------------------------------------------------
elmo_3_estado_14_morrendo:
    tst.b   $23(a6)                                 ; 1BF10  4a2e0023  passo_do_script
    beq.w   loc_1BFC0                               ; 1BF14  670000aa
    bsr.b   sub_1BF1C                               ; 1BF18  6102
    bra.b   elmo_3_estado_15_sumindo                ; 1BF1A  6046

; --------------------------------------------------------------------------------
sub_1BF1C:
    move.b  #$ff, $7b(a6)                           ; 1BF1C  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 1BF22  422e0079  golpe_recebido
    move.b  #$f, $22(a6)                            ; 1BF26  1d7c000f0022  estado
    lea.l   $1c7f6(pc), a0                          ; 1BF2C  41fa08c8  script_1C7F6
    move.l  a0, $28(a6)                             ; 1BF30  2d480028  script
    clr.b   $23(a6)                                 ; 1BF34  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 1BF38  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 1BF3E  7000
    move.w  d0, $40(a6)                             ; 1BF40  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 1BF44  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 1BF48  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 1BF4C  3d40004a  alvo_vel_z
    subq.w  #$1, $ed5a.w                            ; 1BF50  5378ed5a  inimigos_vivos
    move.b  $b(a6), $3f(a6)                         ; 1BF54  1d6e000b003f  paleta; variante
    move.b  #$1e, $26(a6)                           ; 1BF5A  1d7c001e0026  temporizador
    rts                                             ; 1BF60  4e75

; --------------------------------------------------------------------------------
elmo_3_estado_15_sumindo:
    btst.b  #$3, $0(a6)                             ; 1BF62  082e00030000  flags
    beq.b   loc_1BFAC                               ; 1BF68  6742
    tst.b   $26(a6)                                 ; 1BF6A  4a2e0026  temporizador
    beq.w   loc_1BFC0                               ; 1BF6E  67000050
    subq.b  #$1, $26(a6)                            ; 1BF72  532e0026  temporizador
    bne.b   loc_1BF88                               ; 1BF76  6610
    move.b  #$97, $b(a6)                            ; 1BF78  1d7c0097000b  paleta
    bsr.b   sub_1BF9C                               ; 1BF7E  611c
    move.b  $a(a6), $5d(a6)                         ; 1BF80  1d6e000a005d
    rts                                             ; 1BF86  4e75
loc_1BF88:
    move.b  $3f(a6), $b(a6)                         ; 1BF88  1d6e003f000b  variante; paleta
    btst.b  #$0, $26(a6)                            ; 1BF8E  082e00000026  temporizador
    bne.b   sub_1BF9C                               ; 1BF94  6606
    move.b  #$0, $b(a6)                             ; 1BF96  1d7c0000000b  paleta

; --------------------------------------------------------------------------------
sub_1BF9C:
    jsr     libera_paleta                           ; 1BF9C  4eb90000400e  Libera a linha de paleta do objeto.
    jsr     aloca_paleta                            ; 1BFA2  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    bra.w   loc_1BFC0                               ; 1BFA8  60000016
loc_1BFAC:
    clr.b   $7b(a6)                                 ; 1BFAC  422e007b  vulnerabilidade
    clr.w   $0(a6)                                  ; 1BFB0  426e0000  flags
    jsr     libera_paleta                           ; 1BFB4  4eb90000400e  Libera a linha de paleta do objeto.
    jmp     oculta_sprite                           ; 1BFBA  4ef900004400
loc_1BFC0:
    jsr     acelera_x                               ; 1BFC0  4eb9000045c4  Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z                               ; 1BFC6  4eb9000045d8  Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade                               ; 1BFCC  4eb900004626  Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao                         ; 1BFD2  4eb90000458e  Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     colisao_cenario                         ; 1BFD8  4eb90000c42c  Compara com o mapa de alturas.
    jsr     ia_distancias                           ; 1BFDE  4eb90000ca6e  Distancia ao quadrado ate cada jogador e escolha do alvo.
    jsr     ia_montaria_livre                       ; 1BFE4  4eb90000c924  Procura montaria sem dono mais proxima que o jogador.
    jsr     script_com_caixa_salvando               ; 1BFEA  4eb90000bd54  Salva a posicao base e cai em $BD66.
    jsr     toca_som_do_golpe                       ; 1BFF0  4eb90000a938  Toca +$3E no segundo passo do script.
    cmpi.b  #$17, $22(a6)                           ; 1BFF6  0c2e00170022  estado
    beq.b   loc_1C020                               ; 1BFFC  6722
    jsr     sub_0ADB2                               ; 1BFFE  4eb90000adb2
    tst.b   d0                                      ; 1C004  4a00
    beq.b   loc_1C02E                               ; 1C006  6726
    cmpi.b  #$10, $22(a6)                           ; 1C008  0c2e00100022  estado
    bne.b   loc_1C020                               ; 1C00E  6610
    move.b  #$11, $22(a6)                           ; 1C010  1d7c00110022  estado
    lea.l   $1c41e(pc), a0                          ; 1C016  41fa0406  script_1C41E
    move.l  a0, $28(a6)                             ; 1C01A  2d480028  script
    bra.b   loc_1C02E                               ; 1C01E  600e
loc_1C020:
    cmpi.b  #$3, $22(a6)                            ; 1C020  0c2e00030022  estado
    bne.b   loc_1C02E                               ; 1C026  6606
    move.b  #$1, $25(a6)                            ; 1C028  1d7c00010025
loc_1C02E:
    tst.w   $74(a6)                                 ; 1C02E  4a6e0074  parametro_de_aparicao
    beq.b   loc_1C03A                               ; 1C032  6706
    jmp     oculta_sprite                           ; 1C034  4ef900004400
loc_1C03A:
    jmp     desenha_base_centro                     ; 1C03A  4ef9000041fa
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 1C040
    dc.w    $4E71,$4E71,$4E71,$4E71,$5100,$3100,$4100,$2100; 1C050
    dc.w    $0400,$3900,$2900,$4900                     ; 1C060

tabela_de_estados_elmo_3:            ; 1C068
    dc.l    elmo_3_estado_00_parado                     ; [00] $1B5AA
    dc.l    elmo_3_estado_01_perseguindo                ; [01] $1B62A
    dc.l    elmo_3_estado_02_investida                  ; [02] $1B9BE
    dc.l    elmo_3_estado_03_salto_da_investida         ; [03] $1BA28
    dc.l    elmo_3_estado_04_salto_de_degrau            ; [04] $1BAB0
    dc.l    elmo_3_estado_04_salto_de_degrau            ; [05] $1BAB0
    dc.l    elmo_3_estado_06_atingido_1                 ; [06] $1BD14
    dc.l    elmo_3_estado_06_atingido_1                 ; [07] $1BD14
    dc.l    elmo_3_estado_06_atingido_1                 ; [08] $1BD14
    dc.l    elmo_3_estado_06_atingido_1                 ; [09] $1BD14
    dc.l    elmo_3_estado_10_derrubado_1                ; [10] $1BDBC
    dc.l    elmo_3_estado_10_derrubado_1                ; [11] $1BDBC
    dc.l    elmo_3_estado_12_arremessado                ; [12] $1BE00
    dc.l    elmo_3_estado_13_levantando                 ; [13] $1BEBA
    dc.l    elmo_3_estado_14_morrendo                   ; [14] $1BF10
    dc.l    elmo_3_estado_15_sumindo                    ; [15] $1BF62
    dc.l    elmo_3_estado_16_ataque_1                   ; [16] $1BC62
    dc.l    elmo_3_estado_16_ataque_1                   ; [17] $1BC62
    dc.l    elmo_3_estado_16_ataque_1                   ; [18] $1BC62
    dc.l    elmo_3_estado_16_ataque_1                   ; [19] $1BC62
    dc.l    elmo_3_estado_16_ataque_1                   ; [20] $1BC62
    dc.l    elmo_3_estado_16_ataque_1                   ; [21] $1BC62
    dc.l    elmo_3_estado_16_ataque_1                   ; [22] $1BC62
    dc.l    elmo_3_estado_16_ataque_1                   ; [23] $1BC62
    dc.l    elmo_3_estado_16_ataque_1                   ; [24] $1BC62
    dc.l    elmo_3_estado_25_pulo_contra_montado        ; [25] $1BB86
    dc.l    elmo_3_estado_26_sem_uso                    ; [26] $1BBB6

tabela_de_reacoes_elmo_3:            ; 1C0D4
    dc.l    elmo_3_reacao_00                            ; [00] $1BC86
    dc.l    elmo_3_reacao_01                            ; [01] $1BCAC
    dc.l    elmo_3_reacao_02                            ; [02] $1BCC0
    dc.l    elmo_3_reacao_03                            ; [03] $1BCCE
    dc.l    elmo_3_reacao_04                            ; [04] $1BD2E
    dc.l    elmo_3_reacao_04                            ; [05] $1BD2E
    dc.l    elmo_3_reacao_06                            ; [06] $1BDCA
    dc.l    elmo_3_reacao_06                            ; [07] $1BDCA
    dc.l    elmo_3_reacao_06                            ; [08] $1BDCA
    dc.l    elmo_3_reacao_06                            ; [09] $1BDCA
    dc.l    elmo_3_reacao_06                            ; [10] $1BDCA
tabela_de_alcance_dos_golpes_elmo_3:            ; 1C100
    dc.l    script_1C374                                ; [00] $1C374
    dc.l    script_1C498                                ; [01] $1C498
    dc.l    script_1C512                                ; [02] $1C512
    dc.l    script_1C512                                ; [03] $1C512
    dc.l    script_1C512                                ; [04] $1C512
    dc.l    script_1C512                                ; [05] $1C512
    dc.l    script_1C512                                ; [06] $1C512
tabela_de_golpes_elmo_3:            ; 1C11C
    dc.l    elmo_3_golpe_0                              ; [00] $1BBF8
    dc.l    elmo_3_golpe_1                              ; [01] $1BC0C
    dc.l    elmo_3_golpe_2                              ; [02] $1BC18
    dc.l    elmo_3_golpe_2                              ; [03] $1BC18
    dc.l    elmo_3_golpe_2                              ; [04] $1BC18
    dc.l    elmo_3_golpe_2                              ; [05] $1BC18
    dc.l    elmo_3_golpe_2                              ; [06] $1BC18
    dc.w    $0000,$00FF,$0000,$0000                     ; 1C138

script_1C140:                    ; 1C140  script de 12 bytes por passo, 2 passos
    dc.w    2
    ; dur  16  flags 1  dx   -8  dy    2  quadro  123   caixa [-2, 18, -52, -2]
    ; dur  32  flags 1  dx   -2  dy    5  quadro  163   caixa [-8, 12, -55, -5]
    dc.b    $10,$01,$FF,$F8,$00,$02,$FE,$12,$CC,$FE,$00,$7B
    dc.b    $20,$01,$FF,$FE,$00,$05,$F8,$0C,$C9,$FB,$00,$A3
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1C15A

script_1C164:                    ; 1C164  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur  16  flags 1  dx   -8  dy    2  quadro  123   caixa [8, 8, -4, -4]
    dc.b    $10,$01,$FF,$F8,$00,$02,$08,$08,$FC,$FC,$00,$7B
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1C172

script_1C17C:                    ; 1C17C  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   6  flags 1  dx   10  dy    0  quadro  111   caixa [-20, 0, -50, 0]
    ; dur   6  flags 1  dx   10  dy    1  quadro  112   caixa [-20, 0, -51, -1]
    ; dur   6  flags 1  dx   11  dy    4  quadro  113   caixa [-21, -1, -54, -4]
    ; dur   6  flags 1  dx   11  dy    7  quadro  114   caixa [-21, -1, -57, -7]
    ; dur   6  flags 1  dx   10  dy    4  quadro  115   caixa [-20, 0, -54, -4]
    ; dur   6  flags 1  dx   10  dy    1  quadro  116   caixa [-20, 0, -51, -1]
    dc.b    $06,$01,$00,$0A,$00,$00,$EC,$00,$CE,$00,$00,$6F
    dc.b    $06,$01,$00,$0A,$00,$01,$EC,$00,$CD,$FF,$00,$70
    dc.b    $06,$01,$00,$0B,$00,$04,$EB,$FF,$CA,$FC,$00,$71
    dc.b    $06,$01,$00,$0B,$00,$07,$EB,$FF,$C7,$F9,$00,$72
    dc.b    $06,$01,$00,$0A,$00,$04,$EC,$00,$CA,$FC,$00,$73
    dc.b    $06,$01,$00,$0A,$00,$01,$EC,$00,$CD,$FF,$00,$74
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1C1C6

script_1C1D0:                    ; 1C1D0  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   6  flags 1  dx   10  dy    1  quadro  116   caixa [-20, 0, -51, -1]
    ; dur   6  flags 1  dx   10  dy    4  quadro  115   caixa [-20, 0, -54, -4]
    ; dur   6  flags 1  dx   11  dy    7  quadro  114   caixa [-21, -1, -57, -7]
    ; dur   6  flags 1  dx   11  dy    4  quadro  113   caixa [-21, -1, -54, -4]
    ; dur   6  flags 1  dx   10  dy    1  quadro  112   caixa [-20, 0, -51, -1]
    ; dur   6  flags 1  dx   10  dy    0  quadro  111   caixa [-20, 0, -50, 0]
    dc.b    $06,$01,$00,$0A,$00,$01,$EC,$00,$CD,$FF,$00,$74
    dc.b    $06,$01,$00,$0A,$00,$04,$EC,$00,$CA,$FC,$00,$73
    dc.b    $06,$01,$00,$0B,$00,$07,$EB,$FF,$C7,$F9,$00,$72
    dc.b    $06,$01,$00,$0B,$00,$04,$EB,$FF,$CA,$FC,$00,$71
    dc.b    $06,$01,$00,$0A,$00,$01,$EC,$00,$CD,$FF,$00,$70
    dc.b    $06,$01,$00,$0A,$00,$00,$EC,$00,$CE,$00,$00,$6F
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1C21A

script_1C224:                    ; 1C224  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   6  flags 1  dx    1  dy    4  quadro  117   caixa [-11, 9, -54, -4]
    ; dur   6  flags 1  dx    0  dy    0  quadro  118   caixa [-10, 10, -50, 0]
    ; dur   6  flags 1  dx    2  dy    5  quadro  119   caixa [-12, 8, -55, -5]
    ; dur   6  flags 1  dx    1  dy    4  quadro  120   caixa [-11, 9, -54, -4]
    ; dur   6  flags 1  dx    3  dy    4  quadro  121   caixa [-13, 7, -54, -4]
    ; dur   6  flags 1  dx    2  dy    5  quadro  122   caixa [-12, 8, -55, -5]
    dc.b    $06,$01,$00,$01,$00,$04,$F5,$09,$CA,$FC,$00,$75
    dc.b    $06,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$00,$76
    dc.b    $06,$01,$00,$02,$00,$05,$F4,$08,$C9,$FB,$00,$77
    dc.b    $06,$01,$00,$01,$00,$04,$F5,$09,$CA,$FC,$00,$78
    dc.b    $06,$01,$00,$03,$00,$04,$F3,$07,$CA,$FC,$00,$79
    dc.b    $06,$01,$00,$02,$00,$05,$F4,$08,$C9,$FB,$00,$7A
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1C26E

script_1C278:                    ; 1C278  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   6  flags 1  dx    2  dy    5  quadro  122   caixa [-12, 8, -55, -5]
    ; dur   6  flags 1  dx    3  dy    4  quadro  121   caixa [-13, 7, -54, -4]
    ; dur   6  flags 1  dx    1  dy    4  quadro  120   caixa [-11, 9, -54, -4]
    ; dur   6  flags 1  dx    2  dy    5  quadro  119   caixa [-12, 8, -55, -5]
    ; dur   6  flags 1  dx    0  dy    0  quadro  118   caixa [-10, 10, -50, 0]
    ; dur   6  flags 1  dx    1  dy    4  quadro  117   caixa [-11, 9, -54, -4]
    dc.b    $06,$01,$00,$02,$00,$05,$F4,$08,$C9,$FB,$00,$7A
    dc.b    $06,$01,$00,$03,$00,$04,$F3,$07,$CA,$FC,$00,$79
    dc.b    $06,$01,$00,$01,$00,$04,$F5,$09,$CA,$FC,$00,$78
    dc.b    $06,$01,$00,$02,$00,$05,$F4,$08,$C9,$FB,$00,$77
    dc.b    $06,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$00,$76
    dc.b    $06,$01,$00,$01,$00,$04,$F5,$09,$CA,$FC,$00,$75
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1C2C2

script_1C2CC:                    ; 1C2CC  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   6  flags 1  dx    0  dy    0  quadro  137   caixa [-10, 10, -50, 0]
    ; dur   6  flags 1  dx   -6  dy    0  quadro  138   caixa [-4, 16, -50, 0]
    ; dur   6  flags 1  dx   -3  dy    0  quadro  139   caixa [-7, 13, -50, 0]
    ; dur   6  flags 1  dx    0  dy    0  quadro  140   caixa [-10, 10, -50, 0]
    ; dur   6  flags 1  dx   -8  dy    0  quadro  141   caixa [-2, 18, -50, 0]
    ; dur   6  flags 1  dx   -5  dy    0  quadro  142   caixa [-5, 15, -50, 0]
    dc.b    $06,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$00,$89
    dc.b    $06,$01,$FF,$FA,$00,$00,$FC,$10,$CE,$00,$00,$8A
    dc.b    $06,$01,$FF,$FD,$00,$00,$F9,$0D,$CE,$00,$00,$8B
    dc.b    $06,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$00,$8C
    dc.b    $06,$01,$FF,$F8,$00,$00,$FE,$12,$CE,$00,$00,$8D
    dc.b    $06,$01,$FF,$FB,$00,$00,$FB,$0F,$CE,$00,$00,$8E
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1C316

script_1C320:                    ; 1C320  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   4  flags 1  dx    0  dy    0  quadro  137   caixa [-10, 10, -50, 0]
    ; dur   4  flags 1  dx   -6  dy    0  quadro  138   caixa [-4, 16, -50, 0]
    ; dur   4  flags 1  dx   -3  dy    0  quadro  139   caixa [-7, 13, -50, 0]
    ; dur   4  flags 1  dx    0  dy    0  quadro  140   caixa [-10, 10, -50, 0]
    ; dur   4  flags 1  dx   -8  dy    0  quadro  141   caixa [-2, 18, -50, 0]
    ; dur   4  flags 1  dx   -5  dy    0  quadro  142   caixa [-5, 15, -50, 0]
    dc.b    $04,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$00,$89
    dc.b    $04,$01,$FF,$FA,$00,$00,$FC,$10,$CE,$00,$00,$8A
    dc.b    $04,$01,$FF,$FD,$00,$00,$F9,$0D,$CE,$00,$00,$8B
    dc.b    $04,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$00,$8C
    dc.b    $04,$01,$FF,$F8,$00,$00,$FE,$12,$CE,$00,$00,$8D
    dc.b    $04,$01,$FF,$FB,$00,$00,$FB,$0F,$CE,$00,$00,$8E
    dc.w    $FFFF,$0102,$0003,$001E,$C4E0               ; 1C36A

script_1C374:                    ; 1C374  script de 12 bytes por passo, 10 passos
    dc.w    10
    ; dur  10  flags 1  dx  -13  dy    2  quadro  124   caixa [3, 23, -52, -2]
    ; dur  12  flags 1  dx  -13  dy    2  quadro  124   caixa [3, 23, -52, -2]
    ; dur   2  flags 1  dx   -5  dy    2  quadro  125   caixa [-5, 15, -52, -2]
    ; dur   1  flags 1  dx    4  dy    2  quadro  126   caixa [-14, 6, -52, -2]
    ; dur   1  flags 1  dx    4  dy    2  quadro  126   caixa [-14, 6, -52, -2]
    ; dur   2  flags 1  dx   -5  dy    2  quadro  127   caixa [-5, 15, -52, -2]
    ; dur   2  flags 1  dx   -5  dy    2  quadro  127   caixa [-5, 15, -52, -2]
    ; dur   4  flags 1  dx    4  dy    2  quadro  126   caixa [-14, 6, -52, -2]
    ; dur   4  flags 1  dx   -5  dy    2  quadro  125   caixa [-5, 15, -52, -2]
    ; dur   4  flags 1  dx  -13  dy    2  quadro  124   caixa [3, 23, -52, -2]
    dc.b    $0A,$01,$FF,$F3,$00,$02,$03,$17,$CC,$FE,$00,$7C
    dc.b    $0C,$01,$FF,$F3,$00,$02,$03,$17,$CC,$FE,$00,$7C
    dc.b    $02,$01,$FF,$FB,$00,$02,$FB,$0F,$CC,$FE,$00,$7D
    dc.b    $01,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$00,$7E
    dc.b    $01,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$00,$7E
    dc.b    $02,$01,$FF,$FB,$00,$02,$FB,$0F,$CC,$FE,$00,$7F
    dc.b    $02,$01,$FF,$FB,$00,$02,$FB,$0F,$CC,$FE,$00,$7F
    dc.b    $04,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$00,$7E
    dc.b    $04,$01,$FF,$FB,$00,$02,$FB,$0F,$CC,$FE,$00,$7D
    dc.b    $04,$01,$FF,$F3,$00,$02,$03,$17,$CC,$FE,$00,$7C
    dc.w    $8000,$0000,$8000,$0000,$80A6,$EFDD,$80A7,$0CCF; 1C3EE
    dc.w    $80A7,$0CCF,$80A8,$1AE4,$8000,$0000,$8000,$0000; 1C3FE
    dc.w    $8000,$0000,$8000,$0000,$0102,$0003,$001E,$C4E0; 1C40E

script_1C41E:                    ; 1C41E  script de 12 bytes por passo, 7 passos
    dc.w    7
    ; dur  30  flags 1  dx   -9  dy    2  quadro  128   caixa [-1, 19, -52, -2]
    ; dur   4  flags 1  dx  -13  dy    2  quadro  124   caixa [3, 23, -52, -2]
    ; dur   2  flags 1  dx   -5  dy    2  quadro  125   caixa [-5, 15, -52, -2]
    ; dur   1  flags 1  dx    4  dy    2  quadro  126   caixa [-14, 6, -52, -2]
    ; dur   1  flags 1  dx    4  dy    2  quadro  126   caixa [-14, 6, -52, -2]
    ; dur   2  flags 1  dx   -5  dy    2  quadro  127   caixa [-5, 15, -52, -2]
    ; dur   1  flags 1  dx   -9  dy    2  quadro  128   caixa [-1, 19, -52, -2]
    dc.b    $1E,$01,$FF,$F7,$00,$02,$FF,$13,$CC,$FE,$00,$80
    dc.b    $04,$01,$FF,$F3,$00,$02,$03,$17,$CC,$FE,$00,$7C
    dc.b    $02,$01,$FF,$FB,$00,$02,$FB,$0F,$CC,$FE,$00,$7D
    dc.b    $01,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$00,$7E
    dc.b    $01,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$00,$7E
    dc.b    $02,$01,$FF,$FB,$00,$02,$FB,$0F,$CC,$FE,$00,$7F
    dc.b    $01,$01,$FF,$F7,$00,$02,$FF,$13,$CC,$FE,$00,$80
    dc.w    $8000,$0000,$8000,$0000,$80A6,$EFDD,$80A7,$0CCF; 1C474
    dc.w    $80A7,$0CCF,$80A8,$1AE4,$80A9,$01E5,$0202,$0003; 1C484
    dc.w    $0018,$C4E0                                 ; 1C494

script_1C498:                    ; 1C498  script de 12 bytes por passo, 7 passos
    dc.w    7
    ; dur  30  flags 1  dx   -8  dy    2  quadro  123   caixa [-2, 18, -52, -2]
    ; dur   4  flags 1  dx   -8  dy    2  quadro  129   caixa [-2, 18, -52, -2]
    ; dur   2  flags 1  dx   -2  dy    2  quadro  130   caixa [-8, 12, -52, -2]
    ; dur   1  flags 1  dx   10  dy    2  quadro  131   caixa [-20, 0, -52, -2]
    ; dur   1  flags 1  dx   10  dy    2  quadro  131   caixa [-20, 0, -52, -2]
    ; dur   2  flags 1  dx   -4  dy    2  quadro  132   caixa [-6, 14, -52, -2]
    ; dur   1  flags 1  dx   -8  dy    2  quadro  123   caixa [-2, 18, -52, -2]
    dc.b    $1E,$01,$FF,$F8,$00,$02,$FE,$12,$CC,$FE,$00,$7B
    dc.b    $04,$01,$FF,$F8,$00,$02,$FE,$12,$CC,$FE,$00,$81
    dc.b    $02,$01,$FF,$FE,$00,$02,$F8,$0C,$CC,$FE,$00,$82
    dc.b    $01,$01,$00,$0A,$00,$02,$EC,$00,$CC,$FE,$00,$83
    dc.b    $01,$01,$00,$0A,$00,$02,$EC,$00,$CC,$FE,$00,$83
    dc.b    $02,$01,$FF,$FC,$00,$02,$FA,$0E,$CC,$FE,$00,$84
    dc.b    $01,$01,$FF,$F8,$00,$02,$FE,$12,$CC,$FE,$00,$7B
    dc.w    $8000,$0000,$8000,$0000,$80AA,$03E6,$80AB,$17E3; 1C4EE
    dc.w    $80AB,$17E3,$80AC,$19C0,$80AD,$F9D9,$0504,$0004; 1C4FE
    dc.w    $0021,$C4F0                                 ; 1C50E

script_1C512:                    ; 1C512  script de 12 bytes por passo, 8 passos
    dc.w    8
    ; dur   4  flags 1  dx   -8  dy    2  quadro  123   caixa [-2, 18, -52, -2]
    ; dur   4  flags 1  dx  -13  dy    2  quadro  133   caixa [3, 23, -52, -2]
    ; dur   2  flags 1  dx  -11  dy    2  quadro  134   caixa [1, 21, -52, -2]
    ; dur   2  flags 1  dx   -2  dy    2  quadro  135   caixa [-8, 12, -52, -2]
    ; dur   1  flags 1  dx    1  dy    2  quadro  136   caixa [-11, 9, -52, -2]
    ; dur   1  flags 1  dx    1  dy    2  quadro  136   caixa [-11, 9, -52, -2]
    ; dur   2  flags 1  dx   -4  dy    2  quadro  132   caixa [-6, 14, -52, -2]
    ; dur   2  flags 1  dx   -8  dy    2  quadro  123   caixa [-2, 18, -52, -2]
    dc.b    $04,$01,$FF,$F8,$00,$02,$FE,$12,$CC,$FE,$00,$7B
    dc.b    $04,$01,$FF,$F3,$00,$02,$03,$17,$CC,$FE,$00,$85
    dc.b    $02,$01,$FF,$F5,$00,$02,$01,$15,$CC,$FE,$00,$86
    dc.b    $02,$01,$FF,$FE,$00,$02,$F8,$0C,$CC,$FE,$00,$87
    dc.b    $01,$01,$00,$01,$00,$02,$F5,$09,$CC,$FE,$00,$88
    dc.b    $01,$01,$00,$01,$00,$02,$F5,$09,$CC,$FE,$00,$88
    dc.b    $02,$01,$FF,$FC,$00,$02,$FA,$0E,$CC,$FE,$00,$84
    dc.b    $02,$01,$FF,$F8,$00,$02,$FE,$12,$CC,$FE,$00,$7B
    dc.w    $8000,$0000,$8000,$0000,$80AE,$EFE7,$80AF,$F7F2; 1C574
    dc.w    $80B0,$16E8,$80B0,$16E8,$80B1,$10C9,$80B2,$F8D6; 1C584
    dc.w    $0504,$0000,$0010,$D0F0                     ; 1C594

script_1C59C:                    ; 1C59C  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur   8  flags 1  dx    0  dy    0  quadro  148   caixa [-10, 10, -50, 0]
    dc.b    $08,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$00,$94
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1C5AA

script_1C5B4:                    ; 1C5B4  script de 12 bytes por passo, 5 passos
    dc.w    5
    ; dur   8  flags 1  dx   -4  dy    2  quadro  143   caixa [-6, 14, -52, -2]
    ; dur   4  flags 1  dx   -7  dy    2  quadro  144   caixa [-3, 17, -52, -2]
    ; dur  60  flags 1  dx  -11  dy    2  quadro  145   caixa [1, 21, -52, -2]
    ; dur  60  flags 1  dx    0  dy    0  quadro  146   caixa [-10, 10, -50, 0]
    ; dur   8  flags 1  dx   -4  dy    2  quadro  143   caixa [-6, 14, -52, -2]
    dc.b    $08,$01,$FF,$FC,$00,$02,$FA,$0E,$CC,$FE,$00,$8F
    dc.b    $04,$01,$FF,$F9,$00,$02,$FD,$11,$CC,$FE,$00,$90
    dc.b    $3C,$01,$FF,$F5,$00,$02,$01,$15,$CC,$FE,$00,$91
    dc.b    $3C,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$00,$92
    dc.b    $08,$01,$FF,$FC,$00,$02,$FA,$0E,$CC,$FE,$00,$8F
    dc.w    $FFFF,$0504,$0004,$0024,$BA00               ; 1C5F2

script_1C5FC:                    ; 1C5FC  script de 12 bytes por passo, 7 passos
    dc.w    7
    ; dur   8  flags 1  dx   -4  dy    2  quadro  143   caixa [-6, 14, -52, -2]
    ; dur   4  flags 1  dx   -7  dy    2  quadro  144   caixa [-3, 17, -52, -2]
    ; dur  16  flags 1  dx  -11  dy    2  quadro  145   caixa [1, 21, -52, -2]
    ; dur   4  flags 1  dx    0  dy    0  quadro  146   caixa [-10, 10, -50, 0]
    ; dur   4  flags 1  dx    9  dy    0  quadro  147   caixa [-19, 1, -50, 0]
    ; dur 255  flags 1  dx    9  dy    0  quadro  147   caixa [-19, 1, -50, 0]
    ; dur 255  flags 1  dx    9  dy    0  quadro  147   caixa [-19, 1, -50, 0]
    dc.b    $08,$01,$FF,$FC,$00,$02,$FA,$0E,$CC,$FE,$00,$8F
    dc.b    $04,$01,$FF,$F9,$00,$02,$FD,$11,$CC,$FE,$00,$90
    dc.b    $10,$01,$FF,$F5,$00,$02,$01,$15,$CC,$FE,$00,$91
    dc.b    $04,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$00,$92
    dc.b    $04,$01,$00,$09,$00,$00,$ED,$01,$CE,$00,$00,$93
    dc.b    $FF,$01,$00,$09,$00,$00,$ED,$01,$CE,$00,$00,$93
    dc.b    $FF,$01,$00,$09,$00,$00,$ED,$01,$CE,$00,$00,$93
    dc.w    $8000,$0000,$8000,$0000,$8000,$0000,$805C,$EFCE; 1C652
    dc.w    $805D,$11FE,$8000,$0000,$8000,$0000,$0000,$00FF; 1C662
    dc.w    $0000,$0000                                 ; 1C672

script_1C676:                    ; 1C676  script de 12 bytes por passo, 3 passos
    dc.w    3
    ; dur  60  flags 1  dx    5  dy    0  quadro  151   caixa [-15, 5, -50, 0]
    ; dur   6  flags 1  dx   -1  dy    0  quadro  149   caixa [-9, 11, -50, 0]
    ; dur  16  flags 1  dx   -3  dy    0  quadro  150   caixa [-7, 13, -50, 0]
    dc.b    $3C,$01,$00,$05,$00,$00,$F1,$05,$CE,$00,$00,$97
    dc.b    $06,$01,$FF,$FF,$00,$00,$F7,$0B,$CE,$00,$00,$95
    dc.b    $10,$01,$FF,$FD,$00,$00,$F9,$0D,$CE,$00,$00,$96
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1C69C

script_1C6A6:                    ; 1C6A6  script de 12 bytes por passo, 3 passos
    dc.w    3
    ; dur  60  flags 1  dx    1  dy   -2  quadro  152   caixa [-11, 9, -38, 2]
    ; dur  16  flags 1  dx   -4  dy    0  quadro  150   caixa [-6, 14, -50, 0]
    ; dur   6  flags 1  dx    5  dy    0  quadro  151   caixa [-15, 5, -50, 0]
    dc.b    $3C,$01,$00,$01,$FF,$FE,$F5,$09,$DA,$02,$00,$98
    dc.b    $10,$01,$FF,$FC,$00,$00,$FA,$0E,$CE,$00,$00,$96
    dc.b    $06,$01,$00,$05,$00,$00,$F1,$05,$CE,$00,$00,$97
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1C6CC

script_1C6D6:                    ; 1C6D6  script de 12 bytes por passo, 2 passos
    dc.w    2
    ; dur  60  flags 1  dx    1  dy   -2  quadro  152   caixa [-11, 9, -38, 2]
    ; dur  16  flags 1  dx    7  dy   -2  quadro  153   caixa [-17, 3, -38, 2]
    dc.b    $3C,$01,$00,$01,$FF,$FE,$F5,$09,$DA,$02,$00,$98
    dc.b    $10,$01,$00,$07,$FF,$FE,$EF,$03,$DA,$02,$00,$99
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1C6F0

script_1C6FA:                    ; 1C6FA  script de 12 bytes por passo, 5 passos
    dc.w    5
    ; dur  12  flags 1  dx    8  dy    0  quadro  158   caixa [-8, -8, 0, 0]
    ; dur   8  flags 1  dx   -8  dy    0  quadro  150   caixa [8, 8, 0, 0]
    ; dur  16  flags 1  dx    0  dy    0  quadro  161   caixa [0, 0, 0, 0]
    ; dur 255  flags 1  dx    0  dy    0  quadro  162   caixa [0, 0, 0, 0]
    ; dur 255  flags 1  dx    0  dy    0  quadro  162   caixa [0, 0, 0, 0]
    dc.b    $0C,$01,$00,$08,$00,$00,$F8,$F8,$00,$00,$00,$9E
    dc.b    $08,$01,$FF,$F8,$00,$00,$08,$08,$00,$00,$00,$96
    dc.b    $10,$01,$00,$00,$00,$00,$00,$00,$00,$00,$00,$A1
    dc.b    $FF,$01,$00,$00,$00,$00,$00,$00,$00,$00,$00,$A2
    dc.b    $FF,$01,$00,$00,$00,$00,$00,$00,$00,$00,$00,$A2
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1C738

script_1C742:                    ; 1C742  script de 12 bytes por passo, 7 passos
    dc.w    7
    ; dur  12  flags 1  dx  -36  dy   -2  quadro  152   caixa [26, 46, -38, 2]
    ; dur  12  flags 0  dx    0  dy  -16  quadro  154   caixa [0, 0, 16, 16]
    ; dur  24  flags 0  dx   10  dy  -18  quadro  155   caixa [-10, -10, 18, 18]
    ; dur   8  flags 0  dx   -2  dy  -10  quadro  156   caixa [2, 2, 10, 10]
    ; dur   1  flags 0  dx  -32  dy  -48  quadro  157   caixa [32, 32, 48, 48]
    ; dur 255  flags 0  dx    0  dy    0  quadro  157   caixa [0, 0, 0, 0]
    ; dur 255  flags 0  dx    0  dy    0  quadro  157   caixa [0, 0, 0, 0]
    dc.b    $0C,$01,$FF,$DC,$FF,$FE,$1A,$2E,$DA,$02,$00,$98
    dc.b    $0C,$00,$00,$00,$FF,$F0,$00,$00,$10,$10,$00,$9A
    dc.b    $18,$00,$00,$0A,$FF,$EE,$F6,$F6,$12,$12,$00,$9B
    dc.b    $08,$00,$FF,$FE,$FF,$F6,$02,$02,$0A,$0A,$00,$9C
    dc.b    $01,$00,$FF,$E0,$FF,$D0,$20,$20,$30,$30,$00,$9D
    dc.b    $FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$9D
    dc.b    $FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$9D
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1C798

script_1C7A2:                    ; 1C7A2  script de 12 bytes por passo, 3 passos
    dc.w    3
    ; dur   8  flags 1  dx    0  dy    4  quadro  160   caixa [0, 0, -4, -4]
    ; dur  60  flags 1  dx    0  dy    4  quadro  158   caixa [0, 0, -4, -4]
    ; dur   8  flags 1  dx    0  dy    4  quadro  159   caixa [0, 0, -4, -4]
    dc.b    $08,$01,$00,$00,$00,$04,$00,$00,$FC,$FC,$00,$A0
    dc.b    $3C,$01,$00,$00,$00,$04,$00,$00,$FC,$FC,$00,$9E
    dc.b    $08,$01,$00,$00,$00,$04,$00,$00,$FC,$FC,$00,$9F
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1C7C8

script_1C7D2:                    ; 1C7D2  script de 12 bytes por passo, 2 passos
    dc.w    2
    ; dur   1  flags 1  dx    0  dy    4  quadro  158   caixa [0, 0, -4, -4]
    ; dur   1  flags 1  dx    0  dy    4  quadro  158   caixa [0, 0, -4, -4]
    dc.b    $01,$01,$00,$00,$00,$04,$00,$00,$FC,$FC,$00,$9E
    dc.b    $01,$01,$00,$00,$00,$04,$00,$00,$FC,$FC,$00,$9E
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1C7EC

script_1C7F6:                    ; 1C7F6  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur  60  flags 1  dx    0  dy    4  quadro  158   caixa [0, 0, -4, -4]
    dc.b    $3C,$01,$00,$00,$00,$04,$00,$00,$FC,$FC,$00,$9E
    dc.w    $FFFF,$4E71,$4E71                           ; 1C804

; --------------------------------------------------------------------------------
sub_1C80A:
    move.b  #$79, $b(a6)                            ; 1C80A  1d7c0079000b  paleta
    bsr.w   sub_1C88A                               ; 1C810  61000078
    move.b  #$20, $3f(a6)                           ; 1C814  1d7c0020003f  variante
    move.b  #$5, $79(a6)                            ; 1C81A  1d7c00050079  golpe_recebido
    moveq   #$7e, d0                                ; 1C820  707e
    jmp     cria_arma                               ; 1C822  4ef90000aeb0

; --------------------------------------------------------------------------------
sub_1C828:
    move.b  #$78, $b(a6)                            ; 1C828  1d7c0078000b  paleta
    bsr.w   sub_1C88A                               ; 1C82E  6100005a
    move.b  #$21, $3f(a6)                           ; 1C832  1d7c0021003f  variante
    move.b  #$5, $79(a6)                            ; 1C838  1d7c00050079  golpe_recebido
    moveq   #$7e, d0                                ; 1C83E  707e
    jmp     cria_arma                               ; 1C840  4ef90000aeb0
