; ====================================================================================================
; Golden Axe (Sega System 16B) - Gigantes de martelo (chefes) e portao
; ROM do 68000: $2821C a $2A337
; A6 = objeto em execucao; campos e variaveis identificados aparecem nos comentarios.
; ====================================================================================================

; --------------------------------------------------------------------------------
sub_2821C:
    lea.l   $e100.w, a5                             ; 2821C  4bf8e100  objetos_pequenos
    moveq   #$f, d7                                 ; 28220  7e0f
loc_28222:
    tst.w   $0(a5)                                  ; 28222  4a6d0000
    beq.b   loc_28232                               ; 28226  670a
    lea.l   $40(a5), a5                             ; 28228  4bed0040
    dbra    d7, loc_28222                           ; 2822C  51cffff4
    rts                                             ; 28230  4e75
loc_28232:
    move.l  a6, -(a7)                               ; 28232  2f0e
    exg.l   a5, a6                                  ; 28234  cb4e
    move.w  #$8000, $0(a6)                          ; 28236  3d7c80000000  flags
    lea.l   $282a4(pc), a0                          ; 2823C  41fa0066  portao
    move.l  a0, $2(a6)                              ; 28240  2d480002  manipulador
    move.b  #$2, $9(a6)                             ; 28244  1d7c00020009  ordem_de_desenho
    move.b  #$0, $d(a6)                             ; 2824A  1d7c0000000d
    lea.l   $2931a(pc), a0                          ; 28250  41fa10c8  script_2931A
    move.l  a0, $28(a6)                             ; 28254  2d480028  script
    moveq   #$0, d0                                 ; 28258  7000
    move.b  d0, $23(a6)                             ; 2825A  1d400023  passo_do_script
    move.b  #$1, $24(a6)                            ; 2825E  1d7c00010024  duracao_do_passo
    move.b  d0, $e(a6)                              ; 28264  1d40000e
    move.w  $2c(a5), $2c(a6)                        ; 28268  3d6d002c002c  x_base
    move.w  $30(a5), d0                             ; 2826E  302d0030
    addq.w  #$8, d0                                 ; 28272  5040
    move.w  d0, $30(a6)                             ; 28274  3d400030  z_base
    move.w  $34(a5), $34(a6)                        ; 28278  3d6d00340034  y_base
    move.b  #$68, $b(a6)                            ; 2827E  1d7c0068000b  paleta
    cmpi.w  #$1500, $2c(a6)                         ; 28284  0c6e1500002c  x_base
    bcs.b   loc_28292                               ; 2828A  6506
    move.b  #$6a, $b(a6)                            ; 2828C  1d7c006a000b  paleta
loc_28292:
    jsr     aloca_paleta                            ; 28292  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    moveq   #$a8, d0                                ; 28298  70a8
    jsr     toca_som                                ; 2829A  4eb900003616  Poe o comando D0 na fila $EC40.
    movea.l (a7)+, a6                               ; 282A0  2c5f
    rts                                             ; 282A2  4e75

; --------------------------------------------------------------------------------
; Manipulador de objeto.
portao:
    jsr     restaura_posicao                        ; 282A4  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    tst.b   $23(a6)                                 ; 282AA  4a2e0023  passo_do_script
    bne.b   loc_282C8                               ; 282AE  6618
    cmpi.b  #$2, $24(a6)                            ; 282B0  0c2e00020024  duracao_do_passo
    bne.b   loc_282C8                               ; 282B6  6610
    clr.w   $0(a6)                                  ; 282B8  426e0000  flags
    jsr     libera_paleta                           ; 282BC  4eb90000400e  Libera a linha de paleta do objeto.
    jmp     oculta_sprite                           ; 282C2  4ef900004400
loc_282C8:
    jsr     script_simples_salvando                 ; 282C8  4eb90000be22  Salva a posicao base e cai em $BE34.
    jmp     desenha_no_fundo                        ; 282CE  4ef900004458

; --------------------------------------------------------------------------------
cria_objeto_282D4:
    lea.l   $283bc(pc), a0                          ; 282D4  41fa00e6  gigante_verde
    move.l  a0, $2(a6)                              ; 282D8  2d480002  manipulador
    lea.l   $28daa(pc), a0                          ; 282DC  41fa0acc  script_28DAA
    move.l  a0, $28(a6)                             ; 282E0  2d480028  script
    move.b  #$38, $b(a6)                            ; 282E4  1d7c0038000b  paleta
    bra.b   loc_2830E                               ; 282EA  6022

; --------------------------------------------------------------------------------
cria_objeto_282EC:
    tst.w   $74(a6)                                 ; 282EC  4a6e0074  parametro_de_aparicao
    bne.b   loc_282F8                               ; 282F0  6606
    move.w  #$1, $74(a6)                            ; 282F2  3d7c00010074  parametro_de_aparicao
loc_282F8:
    lea.l   $28346(pc), a0                          ; 282F8  41fa004c  gigante_entrada
    move.l  a0, $2(a6)                              ; 282FC  2d480002  manipulador
    lea.l   $29344(pc), a0                          ; 28300  41fa1042  script_29344
    move.l  a0, $28(a6)                             ; 28304  2d480028  script
    move.b  #$38, $b(a6)                            ; 28308  1d7c0038000b  paleta
loc_2830E:
    move.w  #$f808, $52(a6)                         ; 2830E  3d7cf8080052
    move.b  #$1, $24(a6)                            ; 28314  1d7c00010024  duracao_do_passo
    move.b  #$20, $70(a6)                           ; 2831A  1d7c00200070  energia
    move.b  #$3, $71(a6)                            ; 28320  1d7c00030071
    move.b  #$70, $73(a6)                           ; 28326  1d7c00700073  golpes_que_da
    move.b  #$73, $72(a6)                           ; 2832C  1d7c00730072  golpes_que_recebe
    jsr     aloca_paleta                            ; 28332  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    jsr     sub_0C174                               ; 28338  4eb90000c174
    moveq   #$38, d0                                ; 2833E  7038
    jmp     cria_arma                               ; 28340  4ef90000aeb0

; --------------------------------------------------------------------------------
; Manipulador de objeto.
gigante_entrada:
    jsr     restaura_posicao                        ; 28346  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    move.b  #$ff, $79(a6)                           ; 2834C  1d7c00ff0079  golpe_recebido
    tst.w   $74(a6)                                 ; 28352  4a6e0074  parametro_de_aparicao
    beq.b   loc_28380                               ; 28356  6728
    cmpi.w  #$1000, $74(a6)                         ; 28358  0c6e10000074  parametro_de_aparicao
    bcs.b   loc_28370                               ; 2835E  6510
    move.w  $74(a6), d0                             ; 28360  302e0074  parametro_de_aparicao
    andi.w  #$f, d0                                 ; 28364  0240000f
    cmp.w   $ed5a.w, d0                             ; 28368  b078ed5a  inimigos_vivos
    bcc.b   loc_28378                               ; 2836C  640a
    rts                                             ; 2836E  4e75
loc_28370:
    subq.w  #$1, $74(a6)                            ; 28370  536e0074  parametro_de_aparicao
    beq.b   loc_28378                               ; 28374  6702
    rts                                             ; 28376  4e75
loc_28378:
    clr.w   $74(a6)                                 ; 28378  426e0074  parametro_de_aparicao
    bsr.w   sub_2821C                               ; 2837C  6100fe9e
loc_28380:
    tst.b   $23(a6)                                 ; 28380  4a2e0023  passo_do_script
    bne.w   loc_28C3E                               ; 28384  660008b8
    cmpi.b  #$2, $24(a6)                            ; 28388  0c2e00020024  duracao_do_passo
    bne.w   loc_28C3E                               ; 2838E  660008ae
    clr.b   $79(a6)                                 ; 28392  422e0079  golpe_recebido
    lea.l   $283bc(pc), a0                          ; 28396  41fa0024  gigante_verde
    move.l  a0, $2(a6)                              ; 2839A  2d480002  manipulador
    move.b  #$0, $22(a6)                            ; 2839E  1d7c00000022  estado
    lea.l   $28daa(pc), a0                          ; 283A4  41fa0a04  script_28DAA
    move.l  a0, $28(a6)                             ; 283A8  2d480028  script
    clr.b   $23(a6)                                 ; 283AC  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 283B0  1d7c00010024  duracao_do_passo
    move.b  #$80, $c(a6)                            ; 283B6  1d7c0080000c  direcao(b7)/costas(b4)

; --------------------------------------------------------------------------------
; Manipulador de objeto.
gigante_verde:
    tst.b   $ec9f.w                                 ; 283BC  4a38ec9f  magia_em_curso
    beq.b   loc_283DE                               ; 283C0  671c
    cmpi.b  #$e, $22(a6)                            ; 283C2  0c2e000e0022  estado
    beq.b   loc_283D8                               ; 283C8  670e
    cmpi.b  #$f, $22(a6)                            ; 283CA  0c2e000f0022  estado
    beq.b   loc_283D8                               ; 283D0  6706
    jmp     sub_0A8A0                               ; 283D2  4ef90000a8a0
loc_283D8:
    jmp     desenha_base_centro                     ; 283D8  4ef9000041fa
loc_283DE:
    jsr     restaura_posicao                        ; 283DE  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    jsr     ia_sorteia_temperamento                 ; 283E4  4eb900018c76  A cada 128 quadros troca +$3D.
    bclr.b  #$7, $d(a6)                             ; 283EA  08ae0007000d
    tst.b   $79(a6)                                 ; 283F0  4a2e0079  golpe_recebido
    beq.b   loc_28410                               ; 283F4  671a
    clr.w   $74(a6)                                 ; 283F6  426e0074  parametro_de_aparicao
    lea.l   $28d3e(pc), a0                          ; 283FA  41fa0942  tabela_de_reacoes_gigante_verde
    moveq   #$0, d0                                 ; 283FE  7000
    move.b  $79(a6), d0                             ; 28400  102e0079  golpe_recebido
    subq.w  #$1, d0                                 ; 28404  5340
    add.w   d0, d0                                  ; 28406  d040
    add.w   d0, d0                                  ; 28408  d040
    movea.l (a0, d0.w), a0                          ; 2840A  20700000
    jsr     (a0)                                    ; 2840E  4e90
loc_28410:
    btst.b  #$3, $0(a6)                             ; 28410  082e00030000  flags
    bne.b   loc_28444                               ; 28416  662c
    cmpi.b  #$e, $22(a6)                            ; 28418  0c2e000e0022  estado
    beq.b   loc_28444                               ; 2841E  6724
    cmpi.b  #$f, $22(a6)                            ; 28420  0c2e000f0022  estado
    beq.b   loc_28444                               ; 28426  671c
    cmpi.w  #$1500, $54(a6)                         ; 28428  0c6e15000054  altura_do_chao
    bcs.b   loc_28444                               ; 2842E  6514
    cmpi.w  #$1400, $18(a6)                         ; 28430  0c6e14000018  y
    bcs.b   loc_28444                               ; 28436  650c
    moveq   #$4, d1                                 ; 28438  7204
    jsr     ia_perde_registro                       ; 2843A  4eb9000195b2  Libera o registro e conta a derrota.
    bsr.w   sub_28B5A                               ; 28440  61000718
loc_28444:
    moveq   #$0, d6                                 ; 28444  7c00
    moveq   #$0, d7                                 ; 28446  7e00
    movea.w $38(a6), a4                             ; 28448  386e0038  registro_de_ia
    lea.l   $28cd2(pc), a0                          ; 2844C  41fa0884  tabela_de_estados_gigante_verde
    moveq   #$0, d0                                 ; 28450  7000
    move.b  $22(a6), d0                             ; 28452  102e0022  estado
    add.w   d0, d0                                  ; 28456  d040
    add.w   d0, d0                                  ; 28458  d040
    movea.l (a0, d0.w), a0                          ; 2845A  20700000
    jmp     (a0)                                    ; 2845E  4ed0
loc_28460:
    move.b  #$0, $22(a6)                            ; 28460  1d7c00000022  estado
    lea.l   $28daa(pc), a0                          ; 28466  41fa0942  script_28DAA
    move.l  a0, $28(a6)                             ; 2846A  2d480028  script
    clr.b   $23(a6)                                 ; 2846E  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 28472  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 28478  7000
    move.w  d0, $40(a6)                             ; 2847A  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 2847E  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 28482  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 28486  3d40004a  alvo_vel_z

; --------------------------------------------------------------------------------
gigante_verde_estado_00:
    tst.w   $74(a6)                                 ; 2848A  4a6e0074  parametro_de_aparicao
    beq.b   loc_284B6                               ; 2848E  6726
    cmpi.w  #$1000, $74(a6)                         ; 28490  0c6e10000074  parametro_de_aparicao
    bcs.b   loc_284AA                               ; 28496  6512
    move.w  $74(a6), d0                             ; 28498  302e0074  parametro_de_aparicao
    andi.w  #$f, d0                                 ; 2849C  0240000f
    cmp.w   $ed5a.w, d0                             ; 284A0  b078ed5a  inimigos_vivos
    bcc.b   loc_284B2                               ; 284A4  640c
    bra.w   loc_28C3E                               ; 284A6  60000796
loc_284AA:
    subq.w  #$1, $74(a6)                            ; 284AA  536e0074  parametro_de_aparicao
    bra.w   loc_28C3E                               ; 284AE  6000078e
loc_284B2:
    clr.w   $74(a6)                                 ; 284B2  426e0074  parametro_de_aparicao
loc_284B6:
    bsr.w   gigante_verde_estado_04                 ; 284B6  610003b2
    tst.w   d3                                      ; 284BA  4a43
    bpl.w   loc_28886                               ; 284BC  6a0003c8
    tst.b   $1(a4)                                  ; 284C0  4a2c0001
    beq.w   loc_28C3E                               ; 284C4  67000778
loc_284C8:
    move.b  #$1, $22(a6)                            ; 284C8  1d7c00010022  estado
    clr.b   $23(a6)                                 ; 284CE  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 284D2  1d7c00010024  duracao_do_passo
    moveq   #$20, d0                                ; 284D8  7020
    move.w  d0, $42(a6)                             ; 284DA  3d400042  acel_x
    move.w  d0, $48(a6)                             ; 284DE  3d400048  acel_z

; --------------------------------------------------------------------------------
gigante_verde_estado_01:
    bsr.w   gigante_verde_estado_04                 ; 284E2  61000386
    tst.w   d3                                      ; 284E6  4a43
    bpl.w   loc_28886                               ; 284E8  6a00039c
    cmpi.b  #$1, $24(a6)                            ; 284EC  0c2e00010024  duracao_do_passo
    bne.w   loc_28C3E                               ; 284F2  6600074a
    tst.b   $1(a4)                                  ; 284F6  4a2c0001
    beq.w   loc_28460                               ; 284FA  6700ff64
    move.b  $8(a6), d0                              ; 284FE  102e0008  numero_do_slot
    lea.l   $c000.w, a5                             ; 28502  4bf8c000  objetos
    move.w  #$ffd0, d7                              ; 28506  3e3cffd0
    cmp.b   $ed5c.w, d0                             ; 2850A  b038ed5c  vaga_p1_esquerda
    beq.w   loc_285C2                               ; 2850E  670000b2
    move.w  #$30, d7                                ; 28512  3e3c0030
    cmp.b   $ed5d.w, d0                             ; 28516  b038ed5d  vaga_p1_direita
    beq.w   loc_285C2                               ; 2851A  670000a6
    lea.l   $c200.w, a5                             ; 2851E  4bf8c200  objeto_jogador2
    move.w  #$ffd0, d7                              ; 28522  3e3cffd0
    cmp.b   $ed5e.w, d0                             ; 28526  b038ed5e  vaga_p2_esquerda
    beq.w   loc_285C2                               ; 2852A  67000096
    move.w  #$30, d7                                ; 2852E  3e3c0030
    cmp.b   $ed5f.w, d0                             ; 28532  b038ed5f  vaga_p2_direita
    beq.w   loc_285C2                               ; 28536  6700008a
    moveq   #$0, d7                                 ; 2853A  7e00
    move.w  #$2, d0                                 ; 2853C  303c0002
    move.w  #$6, d3                                 ; 28540  363c0006
    lea.l   $ed5c.w, a0                             ; 28544  41f8ed5c  vaga_p1_esquerda
    lea.l   $c200.w, a3                             ; 28548  47f8c200  objeto_jogador2
    lea.l   $c000.w, a5                             ; 2854C  4bf8c000  objetos
    cmpi.b  #$2, $1(a4)                             ; 28550  0c2c00020001
    beq.b   loc_2856C                               ; 28556  6714
    move.w  #$6, d0                                 ; 28558  303c0006
    move.w  #$2, d3                                 ; 2855C  363c0002
    lea.l   $ed5e.w, a0                             ; 28560  41f8ed5e  vaga_p2_esquerda
    lea.l   $c000.w, a3                             ; 28564  47f8c000  objetos
    lea.l   $c200.w, a5                             ; 28568  4bf8c200  objeto_jogador2
loc_2856C:
    tst.w   (a4, d0.w)                              ; 2856C  4a740000
    bmi.b   loc_2857A                               ; 28570  6b08
    tst.b   (a0)+                                   ; 28572  4a18
    beq.b   loc_285C2                               ; 28574  674c
    tst.b   (a0)+                                   ; 28576  4a18
    beq.b   loc_285C2                               ; 28578  6748
loc_2857A:
    movea.l a3, a5                                  ; 2857A  2a4b
    move.w  $2c(a5), d1                             ; 2857C  322d002c
    sub.w   $2c(a6), d1                             ; 28580  926e002c  x_base
    move.w  $30(a5), d2                             ; 28584  342d0030
    sub.w   $30(a6), d2                             ; 28588  946e0030  z_base
    move.l  (a4, d3.w), d0                          ; 2858C  20343000
    lea.l   $28cc2(pc), a1                          ; 28590  43fa0730
    moveq   #$0, d3                                 ; 28594  7600
    move.b  $3d(a6), d3                             ; 28596  162e003d  temperamento
    add.w   d3, d3                                  ; 2859A  d643
    add.b   $8(a6), d3                              ; 2859C  d62e0008  numero_do_slot
    andi.w  #$e, d3                                 ; 285A0  0243000e
    move.w  (a1, d3.w), d3                          ; 285A4  36313000
    sub.l   d0, d3                                  ; 285A8  9680
    bcs.b   loc_28610                               ; 285AA  6564
    neg.w   d1                                      ; 285AC  4441
    neg.w   d2                                      ; 285AE  4442
    cmpi.w  #$200, d3                               ; 285B0  0c430200
    bcc.b   loc_28610                               ; 285B4  645a
    clr.w   $44(a6)                                 ; 285B6  426e0044  alvo_vel_x
    clr.w   $4a(a6)                                 ; 285BA  426e004a  alvo_vel_z
    bra.w   loc_286B6                               ; 285BE  600000f6
loc_285C2:
    move.w  $2c(a5), d1                             ; 285C2  322d002c
    add.w   d7, d1                                  ; 285C6  d247
    sub.w   $2c(a6), d1                             ; 285C8  926e002c  x_base
    move.w  $30(a5), d2                             ; 285CC  342d0030
    sub.w   $30(a6), d2                             ; 285D0  946e0030  z_base
    move.w  d2, d3                                  ; 285D4  3602
    bpl.b   loc_285DA                               ; 285D6  6a02
    neg.w   d3                                      ; 285D8  4443
loc_285DA:
    cmpi.w  #$3, d3                                 ; 285DA  0c430003
    bcc.b   loc_28610                               ; 285DE  6430
    tst.w   d7                                      ; 285E0  4a47
    beq.b   loc_28610                               ; 285E2  672c
    bpl.b   loc_285EC                               ; 285E4  6a06
    move.w  d1, d3                                  ; 285E6  3601
    bmi.b   loc_28610                               ; 285E8  6b26
    bra.b   loc_285F2                               ; 285EA  6006
loc_285EC:
    move.w  d1, d3                                  ; 285EC  3601
    bpl.b   loc_28610                               ; 285EE  6a20
    neg.w   d3                                      ; 285F0  4443
loc_285F2:
    cmpi.w  #$50, d3                                ; 285F2  0c430050
    bcs.b   loc_28610                               ; 285F6  6518
    move.w  $ed32.w, d4                             ; 285F8  3838ed32  camera_x
    addi.w  #$a0, d4                                ; 285FC  064400a0
    sub.w   $2c(a6), d4                             ; 28600  986e002c  x_base
    bpl.b   loc_28608                               ; 28604  6a02
    neg.w   d4                                      ; 28606  4444
loc_28608:
    cmpi.w  #$80, d4                                ; 28608  0c440080
    bcs.w   loc_2876E                               ; 2860C  65000160
loc_28610:
    moveq   #$0, d6                                 ; 28610  7c00
    tst.w   d7                                      ; 28612  4a47
    bmi.b   loc_2861C                               ; 28614  6b06
    bne.b   loc_28628                               ; 28616  6610
    tst.w   d1                                      ; 28618  4a41
    bpl.b   loc_28628                               ; 2861A  6a0c
loc_2861C:
    bsr.b   sub_28638                               ; 2861C  611a
    tst.w   d0                                      ; 2861E  4a40
    bmi.w   loc_28758                               ; 28620  6b000136
    bra.w   loc_286B6                               ; 28624  60000090
loc_28628:
    neg.w   d1                                      ; 28628  4441
    bsr.b   sub_28638                               ; 2862A  610c
    tst.w   d0                                      ; 2862C  4a40
    bmi.w   loc_28758                               ; 2862E  6b000128
    neg.w   $44(a6)                                 ; 28632  446e0044  alvo_vel_x
    bra.b   loc_286B6                               ; 28636  607e

; --------------------------------------------------------------------------------
sub_28638:
    tst.w   d1                                      ; 28638  4a41
    bpl.b   loc_2866E                               ; 2863A  6a32
    neg.w   d1                                      ; 2863C  4441
    cmpi.w  #$10, d1                                ; 2863E  0c410010
    bcc.b   loc_2864E                               ; 28642  640a
    tst.w   d2                                      ; 28644  4a42
    beq.b   loc_2866E                               ; 28646  6726
    bset.b  #$1, d6                                 ; 28648  08c60001
    bra.b   loc_28672                               ; 2864C  6024
loc_2864E:
    bset.b  #$1, d6                                 ; 2864E  08c60001
    move.w  d2, d3                                  ; 28652  3602
    bpl.b   loc_28658                               ; 28654  6a02
    neg.w   d3                                      ; 28656  4443
loc_28658:
    cmpi.w  #$10, d3                                ; 28658  0c430010
    bcs.b   loc_2866A                               ; 2865C  650c
    tst.b   d7                                      ; 2865E  4a07
    beq.b   loc_28682                               ; 28660  6720
    cmpi.w  #$80, d1                                ; 28662  0c410080
    bcc.b   loc_286B2                               ; 28666  644a
    bra.b   loc_28682                               ; 28668  6018
loc_2866A:
    neg.w   d2                                      ; 2866A  4442
    bra.b   loc_28676                               ; 2866C  6008
loc_2866E:
    bset.b  #$0, d6                                 ; 2866E  08c60000
loc_28672:
    tst.w   d2                                      ; 28672  4a42
    beq.b   loc_28682                               ; 28674  670c
loc_28676:
    bpl.b   loc_2867E                               ; 28676  6a06
    bset.b  #$2, d6                                 ; 28678  08c60002
    bra.b   loc_28682                               ; 2867C  6004
loc_2867E:
    bset.b  #$3, d6                                 ; 2867E  08c60003
loc_28682:
    lea.l   $198a4.l, a0                            ; 28682  41f9000198a4
    andi.w  #$f, d6                                 ; 28688  0246000f
    add.w   d6, d6                                  ; 2868C  dc46
    add.w   d6, d6                                  ; 2868E  dc46
    adda.w  d6, a0                                  ; 28690  d0c6
    move.w  (a0)+, d0                               ; 28692  3018
    move.w  (a0)+, d6                               ; 28694  3c18
    btst.b  #$3, $0(a6)                             ; 28696  082e00030000  flags
    bne.b   loc_286A6                               ; 2869C  6608
    add.w   d0, d0                                  ; 2869E  d040
    add.w   d0, d0                                  ; 286A0  d040
    add.w   d6, d6                                  ; 286A2  dc46
    add.w   d6, d6                                  ; 286A4  dc46
loc_286A6:
    move.w  d0, $44(a6)                             ; 286A6  3d400044  alvo_vel_x
    move.w  d6, $4a(a6)                             ; 286AA  3d46004a  alvo_vel_z
    moveq   #$0, d0                                 ; 286AE  7000
    rts                                             ; 286B0  4e75
loc_286B2:
    moveq   #$ff, d0                                ; 286B2  70ff
    rts                                             ; 286B4  4e75
loc_286B6:
    moveq   #$0, d1                                 ; 286B6  7200
    move.w  $2c(a5), d0                             ; 286B8  302d002c
    sub.w   $2c(a6), d0                             ; 286BC  906e002c  x_base
    beq.b   loc_286E4                               ; 286C0  6722
    tst.w   d0                                      ; 286C2  4a40
    bpl.b   loc_286D6                               ; 286C4  6a10
    bset.b  #$7, $c(a6)                             ; 286C6  08ee0007000c  direcao(b7)/costas(b4)
    tst.w   $44(a6)                                 ; 286CC  4a6e0044  alvo_vel_x
    bmi.b   loc_286E4                               ; 286D0  6b12
    moveq   #$1, d1                                 ; 286D2  7201
    bra.b   loc_286E4                               ; 286D4  600e
loc_286D6:
    bclr.b  #$7, $c(a6)                             ; 286D6  08ae0007000c  direcao(b7)/costas(b4)
    tst.w   $44(a6)                                 ; 286DC  4a6e0044  alvo_vel_x
    bpl.b   loc_286E4                               ; 286E0  6a02
    moveq   #$1, d1                                 ; 286E2  7201
loc_286E4:
    bset.b  #$4, $c(a6)                             ; 286E4  08ee0004000c  direcao(b7)/costas(b4)
    move.w  $30(a5), d0                             ; 286EA  302d0030
    addq.w  #$4, d0                                 ; 286EE  5840
    sub.w   $30(a6), d0                             ; 286F0  906e0030  z_base
    bpl.b   loc_286FC                               ; 286F4  6a06
    bclr.b  #$4, $c(a6)                             ; 286F6  08ae0004000c  direcao(b7)/costas(b4)
loc_286FC:
    btst.b  #$4, $c(a6)                             ; 286FC  082e0004000c  direcao(b7)/costas(b4)
    beq.b   loc_28718                               ; 28702  6714
    lea.l   $28dce(pc), a0                          ; 28704  41fa06c8  script_28DCE
    tst.w   $4a(a6)                                 ; 28708  4a6e004a  alvo_vel_z
    bmi.b   loc_28712                               ; 2870C  6b04
    tst.w   d1                                      ; 2870E  4a41
    beq.b   loc_2872A                               ; 28710  6718
loc_28712:
    lea.l   $28e0a(pc), a0                          ; 28712  41fa06f6  script_28E0A
    bra.b   loc_2872A                               ; 28716  6012
loc_28718:
    lea.l   $28e46(pc), a0                          ; 28718  41fa072c  script_28E46
    tst.w   $4a(a6)                                 ; 2871C  4a6e004a  alvo_vel_z
    bpl.b   loc_28726                               ; 28720  6a04
    tst.w   d1                                      ; 28722  4a41
    beq.b   loc_2872A                               ; 28724  6704
loc_28726:
    lea.l   $28e82(pc), a0                          ; 28726  41fa075a  script_28E82
loc_2872A:
    cmp.b   $25(a6), d1                             ; 2872A  b22e0025
    beq.b   loc_28738                               ; 2872E  6708
    neg.b   $23(a6)                                 ; 28730  442e0023  passo_do_script
    addq.b  #$3, $23(a6)                            ; 28734  562e0023  passo_do_script
loc_28738:
    move.b  d1, $25(a6)                             ; 28738  1d410025
    move.l  a0, $28(a6)                             ; 2873C  2d480028  script
    tst.w   $44(a6)                                 ; 28740  4a6e0044  alvo_vel_x
    bne.w   loc_28C3E                               ; 28744  660004f8
    tst.w   $4a(a6)                                 ; 28748  4a6e004a  alvo_vel_z
    bne.w   loc_28C3E                               ; 2874C  660004f0
    addq.b  #$1, $24(a6)                            ; 28750  522e0024  duracao_do_passo
    bra.w   loc_28C3E                               ; 28754  600004e8
loc_28758:
    clr.b   $3c(a6)                                 ; 28758  422e003c
    move.w  #$20, d0                                ; 2875C  303c0020
    neg.w   d7                                      ; 28760  4447
    move.w  #$300, $44(a6)                          ; 28762  3d7c03000044  alvo_vel_x
    lea.l   $28ebe(pc), a0                          ; 28768  41fa0754  script_28EBE
    bra.b   loc_28782                               ; 2876C  6014
loc_2876E:
    move.b  #$1, $3c(a6)                            ; 2876E  1d7c0001003c
    move.w  #$ffa0, d0                              ; 28774  303cffa0
    move.w  #$400, $44(a6)                          ; 28778  3d7c04000044  alvo_vel_x
    lea.l   $28f12(pc), a0                          ; 2877E  41fa0792  script_28F12
loc_28782:
    move.l  a0, $28(a6)                             ; 28782  2d480028  script
    bclr.b  #$7, $c(a6)                             ; 28786  08ae0007000c  direcao(b7)/costas(b4)
    move.w  #$80, $42(a6)                           ; 2878C  3d7c00800042  acel_x
    tst.w   d7                                      ; 28792  4a47
    bmi.b   loc_287A2                               ; 28794  6b0c
    bset.b  #$7, $c(a6)                             ; 28796  08ee0007000c  direcao(b7)/costas(b4)
    neg.w   $44(a6)                                 ; 2879C  446e0044  alvo_vel_x
    neg.w   d0                                      ; 287A0  4440
loc_287A2:
    add.w   $2c(a5), d0                             ; 287A2  d06d002c
    move.w  d0, $3a(a6)                             ; 287A6  3d40003a
    move.b  #$2, $22(a6)                            ; 287AA  1d7c00020022  estado
    moveq   #$0, d0                                 ; 287B0  7000
    move.w  d0, $46(a6)                             ; 287B2  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 287B6  3d40004a  alvo_vel_z
    move.b  d0, $23(a6)                             ; 287BA  1d400023  passo_do_script
    move.b  #$1, $24(a6)                            ; 287BE  1d7c00010024  duracao_do_passo

; --------------------------------------------------------------------------------
gigante_verde_estado_02:
    move.w  $3a(a6), d0                             ; 287C4  302e003a
    sub.w   $2c(a6), d0                             ; 287C8  906e002c  x_base
    tst.w   $44(a6)                                 ; 287CC  4a6e0044  alvo_vel_x
    bmi.b   loc_287D8                               ; 287D0  6b06
    tst.w   d0                                      ; 287D2  4a40
    bpl.b   loc_287DC                               ; 287D4  6a06
    bra.b   loc_287F2                               ; 287D6  601a
loc_287D8:
    tst.w   d0                                      ; 287D8  4a40
    bpl.b   loc_287F2                               ; 287DA  6a16
loc_287DC:
    move.b  $58(a6), d0                             ; 287DC  102e0058  colisao
    andi.w  #$c0, d0                                ; 287E0  024000c0
    beq.w   loc_28C3E                               ; 287E4  67000458
    move.b  #$1, $22(a6)                            ; 287E8  1d7c00010022  estado
    bra.w   loc_28C3E                               ; 287EE  6000044e
loc_287F2:
    tst.b   $3c(a6)                                 ; 287F2  4a2e003c
    bne.b   loc_287FC                               ; 287F6  6604
    bra.w   loc_284C8                               ; 287F8  6000fcce
loc_287FC:
    move.b  #$3, $22(a6)                            ; 287FC  1d7c00030022  estado
    move.w  #$fd00, $4c(a6)                         ; 28802  3d7cfd00004c  vel_y
    clr.b   $23(a6)                                 ; 28808  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 2880C  1d7c00010024  duracao_do_passo
    lea.l   $291a2(pc), a0                          ; 28812  41fa098e  script_291A2
    move.l  a0, $28(a6)                             ; 28816  2d480028  script
    bclr.b  #$4, $58(a6)                            ; 2881A  08ae00040058  colisao
    clr.b   $25(a6)                                 ; 28820  422e0025

; --------------------------------------------------------------------------------
gigante_verde_estado_03:
    btst.b  #$4, $58(a6)                            ; 28824  082e00040058  colisao
    bne.b   loc_28854                               ; 2882A  6628
    tst.b   $25(a6)                                 ; 2882C  4a2e0025
    bne.b   loc_2884C                               ; 28830  661a
    move.b  $58(a6), d0                             ; 28832  102e0058  colisao
    andi.w  #$c0, d0                                ; 28836  024000c0
    bne.b   loc_2884C                               ; 2883A  6610
    moveq   #$1, d5                                 ; 2883C  7a01
    move.l  a5, -(a7)                               ; 2883E  2f0d
    moveq   #$0, d0                                 ; 28840  7000
    movea.l (a7)+, a5                               ; 28842  2a5f
    tst.b   d0                                      ; 28844  4a00
    beq.w   loc_28C3E                               ; 28846  670003f6
    bra.b   loc_28854                               ; 2884A  6008
loc_2884C:
    clr.w   $40(a6)                                 ; 2884C  426e0040  vel_x
    clr.w   $44(a6)                                 ; 28850  426e0044  alvo_vel_x
loc_28854:
    move.b  #$80, d6                                ; 28854  1c3c0080
    moveq   #$0, d7                                 ; 28858  7e00
    tst.w   $44(a6)                                 ; 2885A  4a6e0044  alvo_vel_x
    bmi.w   loc_284C8                               ; 2885E  6b00fc68
    move.b  #$40, d6                                ; 28862  1c3c0040
    bra.w   loc_284C8                               ; 28866  6000fc60

; --------------------------------------------------------------------------------
gigante_verde_estado_04:
    move.w  $ec2a.w, d0                             ; 2886A  3038ec2a  contador_de_quadros
    andi.w  #$7, d0                                 ; 2886E  02400007
    cmp.b   $f(a6), d0                              ; 28872  b02e000f  fase_de_decisao
    beq.b   loc_2887C                               ; 28876  6704
    moveq   #$ff, d3                                ; 28878  76ff
    rts                                             ; 2887A  4e75
loc_2887C:
    lea.l   $28d6a(pc), a1                          ; 2887C  43fa04ec  tabela_de_alcance_dos_golpes_gigante_verde
    jmp     ia_escolhe_ataque                       ; 28880  4ef90000a95a
loc_28886:
    lea.l   $28d86(pc), a0                          ; 28886  41fa04fe  tabela_de_golpes_gigante_verde
    add.w   d3, d3                                  ; 2888A  d643
    add.w   d3, d3                                  ; 2888C  d643
    movea.l (a0, d3.w), a0                          ; 2888E  20703000
    jmp     (a0)                                    ; 28892  4ed0

; --------------------------------------------------------------------------------
gigante_verde_golpe_5:
    move.b  #$16, $22(a6)                           ; 28894  1d7c00160022  estado
    lea.l   $28fc6(pc), a0                          ; 2889A  41fa072a  script_28FC6
    btst.b  #$0, $3d(a6)                            ; 2889E  082e0000003d  temperamento
    beq.b   loc_288D4                               ; 288A4  672e
    move.b  #$98, $3e(a6)                           ; 288A6  1d7c0098003e  som_do_golpe
    lea.l   $28f66(pc), a0                          ; 288AC  41fa06b8  script_28F66
    bra.b   loc_288D4                               ; 288B0  6022

; --------------------------------------------------------------------------------
gigante_verde_golpe_0:
    move.b  #$15, $22(a6)                           ; 288B2  1d7c00150022  estado
    move.b  #$98, $3e(a6)                           ; 288B8  1d7c0098003e  som_do_golpe
    lea.l   $29090(pc), a0                          ; 288BE  41fa07d0  script_29090
    bra.b   loc_288D4                               ; 288C2  6010

; --------------------------------------------------------------------------------
gigante_verde_golpe_6:
    move.b  #$17, $22(a6)                           ; 288C4  1d7c00170022  estado
    bset.b  #$7, $d(a6)                             ; 288CA  08ee0007000d
    lea.l   $2915a(pc), a0                          ; 288D0  41fa0888  script_2915A
loc_288D4:
    move.l  a0, $28(a6)                             ; 288D4  2d480028  script
    move.b  #$1, $24(a6)                            ; 288D8  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 288DE  7000
    move.b  d0, $23(a6)                             ; 288E0  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 288E4  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 288E8  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 288EC  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 288F0  3d400046  vel_z
    move.w  d0, $48(a6)                             ; 288F4  3d400048  acel_z
    move.w  d0, $4a(a6)                             ; 288F8  3d40004a  alvo_vel_z
    bra.b   gigante_verde_estado_16                 ; 288FC  6006

; --------------------------------------------------------------------------------
gigante_verde_estado_23:
    bset.b  #$7, $d(a6)                             ; 288FE  08ee0007000d

; --------------------------------------------------------------------------------
gigante_verde_estado_16:
    tst.b   $23(a6)                                 ; 28904  4a2e0023  passo_do_script
    bne.w   loc_28C3E                               ; 28908  66000334
    cmpi.b  #$2, $24(a6)                            ; 2890C  0c2e00020024  duracao_do_passo
    bcs.w   loc_28C3E                               ; 28912  6500032a
    beq.w   loc_28460                               ; 28916  6700fb48
    bsr.w   gigante_verde_estado_04                 ; 2891A  6100ff4e
    tst.w   d3                                      ; 2891E  4a43
    bpl.w   loc_28886                               ; 28920  6a00ff64
    bra.w   loc_28C3E                               ; 28924  60000318

; --------------------------------------------------------------------------------
gigante_verde_reacao_00:
    cmpi.b  #$2, $7b(a6)                            ; 28928  0c2e0002007b  vulnerabilidade
    bcc.w   gigante_verde_reacao_04                 ; 2892E  64000084
    tst.b   $70(a6)                                 ; 28932  4a2e0070  energia
    beq.w   gigante_verde_reacao_04                 ; 28936  6700007c
    moveq   #$93, d0                                ; 2893A  7093
    tst.b   $7b(a6)                                 ; 2893C  4a2e007b  vulnerabilidade
    bne.b   gigante_verde_reacao_01                 ; 28940  660c
    move.b  #$6, $22(a6)                            ; 28942  1d7c00060022  estado
    lea.l   $291ba(pc), a0                          ; 28948  41fa0870  script_291BA
    bra.b   loc_28960                               ; 2894C  6012

; --------------------------------------------------------------------------------
gigante_verde_reacao_01:
    moveq   #$93, d0                                ; 2894E  7093
    move.b  #$4, $79(a6)                            ; 28950  1d7c00040079  golpe_recebido
    move.b  #$9, $22(a6)                            ; 28956  1d7c00090022  estado
    lea.l   $291de(pc), a0                          ; 2895C  41fa0880  script_291DE
loc_28960:
    move.b  $79(a6), $7b(a6)                        ; 28960  1d6e0079007b  golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                 ; 28966  422e0079  golpe_recebido
    move.l  a0, $28(a6)                             ; 2896A  2d480028  script
    jsr     toca_som                                ; 2896E  4eb900003616  Poe o comando D0 na fila $EC40.
    clr.b   $23(a6)                                 ; 28974  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 28978  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 2897E  7000
    move.w  d0, $40(a6)                             ; 28980  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 28984  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 28988  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 2898C  3d40004a  alvo_vel_z
    move.b  $7a(a6), d0                             ; 28990  102e007a
    jmp     desconta_energia                        ; 28994  4ef90000c726

; --------------------------------------------------------------------------------
gigante_verde_estado_06:
    tst.b   $23(a6)                                 ; 2899A  4a2e0023  passo_do_script
    bne.w   loc_28C3E                               ; 2899E  6600029e
    cmpi.b  #$2, $24(a6)                            ; 289A2  0c2e00020024  duracao_do_passo
    bne.w   loc_28C3E                               ; 289A8  66000294
    clr.b   $7b(a6)                                 ; 289AC  422e007b  vulnerabilidade
    bra.w   loc_28460                               ; 289B0  6000faae

; --------------------------------------------------------------------------------
gigante_verde_reacao_04:
    move.b  #$ff, $79(a6)                           ; 289B4  1d7c00ff0079  golpe_recebido
    move.b  #$a, $22(a6)                            ; 289BA  1d7c000a0022  estado
    lea.l   $2920e(pc), a0                          ; 289C0  41fa084c  script_2920E
    bra.b   loc_289D6                               ; 289C4  6010

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_289C6:
    move.b  #$ff, $79(a6)                           ; 289C6  1d7c00ff0079  golpe_recebido
    move.b  #$b, $22(a6)                            ; 289CC  1d7c000b0022  estado
    lea.l   $2920e(pc), a0                          ; 289D2  41fa083a  script_2920E
loc_289D6:
    move.b  $79(a6), $7b(a6)                        ; 289D6  1d6e0079007b  golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                 ; 289DC  422e0079  golpe_recebido
    move.l  a0, $28(a6)                             ; 289E0  2d480028  script
    clr.b   $23(a6)                                 ; 289E4  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 289E8  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 289EE  7000
    move.w  d0, $46(a6)                             ; 289F0  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 289F4  3d40004a  alvo_vel_z
    move.w  #$fd00, d1                              ; 289F8  323cfd00
    btst.b  #$7, $c(a6)                             ; 289FC  082e0007000c  direcao(b7)/costas(b4)
    beq.b   loc_28A06                               ; 28A02  6702
    neg.w   d1                                      ; 28A04  4441
loc_28A06:
    move.w  #$fc00, $4c(a6)                         ; 28A06  3d7cfc00004c  vel_y
    move.w  d1, $40(a6)                             ; 28A0C  3d410040  vel_x
    move.w  d1, $44(a6)                             ; 28A10  3d410044  alvo_vel_x
    bclr.b  #$4, $58(a6)                            ; 28A14  08ae00040058  colisao
    move.b  $7a(a6), d0                             ; 28A1A  102e007a
    jsr     desconta_energia                        ; 28A1E  4eb90000c726  Desconta D0 da energia +$70.
    moveq   #$95, d0                                ; 28A24  7095
    jsr     toca_som                                ; 28A26  4eb900003616  Poe o comando D0 na fila $EC40.
    tst.b   $70(a6)                                 ; 28A2C  4a2e0070  energia
    bne.b   loc_28A3C                               ; 28A30  660a
    moveq   #$2, d1                                 ; 28A32  7202
    jsr     sub_195E2                               ; 28A34  4eb9000195e2
    moveq   #$4b, d0                                ; 28A3A  704b
loc_28A3C:
    jmp     toca_som                                ; 28A3C  4ef900003616

; --------------------------------------------------------------------------------
gigante_verde_estado_10:
    btst.b  #$4, $58(a6)                            ; 28A42  082e00040058  colisao
    bne.w   loc_28AF6                               ; 28A48  660000ac
    bra.w   loc_28C3E                               ; 28A4C  600001f0

; --------------------------------------------------------------------------------
gigante_verde_reacao_06:
    move.b  #$ff, $7b(a6)                           ; 28A50  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 28A56  422e0079  golpe_recebido
    move.b  #$c, $22(a6)                            ; 28A5A  1d7c000c0022  estado
    lea.l   $29256(pc), a0                          ; 28A60  41fa07f4  script_29256
    move.l  a0, $28(a6)                             ; 28A64  2d480028  script
    clr.b   $23(a6)                                 ; 28A68  422e0023  passo_do_script
    move.b  #$d, $24(a6)                            ; 28A6C  1d7c000d0024  duracao_do_passo
    moveq   #$0, d0                                 ; 28A72  7000
    move.w  d0, $40(a6)                             ; 28A74  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 28A78  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 28A7C  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 28A80  3d40004a  alvo_vel_z
    rts                                             ; 28A84  4e75

; --------------------------------------------------------------------------------
gigante_verde_estado_12:
    cmpi.b  #$4, $23(a6)                            ; 28A86  0c2e00040023  passo_do_script
    beq.b   loc_28AC6                               ; 28A8C  6738
    bcs.w   loc_28C3E                               ; 28A8E  650001ae
    btst.b  #$4, $58(a6)                            ; 28A92  082e00040058  colisao
    beq.w   loc_28C3E                               ; 28A98  670001a4
    moveq   #$4, d0                                 ; 28A9C  7004
    jsr     desconta_energia                        ; 28A9E  4eb90000c726  Desconta D0 da energia +$70.
    bchg.b  #$7, $c(a6)                             ; 28AA4  086e0007000c  direcao(b7)/costas(b4)
    tst.b   $70(a6)                                 ; 28AAA  4a2e0070  energia
    bne.w   loc_28AF6                               ; 28AAE  66000046
    moveq   #$1, d1                                 ; 28AB2  7201
    jsr     sub_195E2                               ; 28AB4  4eb9000195e2
    moveq   #$4b, d0                                ; 28ABA  704b
    jsr     toca_som                                ; 28ABC  4eb900003616  Poe o comando D0 na fila $EC40.
    bra.w   loc_28AF6                               ; 28AC2  60000032
loc_28AC6:
    move.w  #$ffe0, d0                              ; 28AC6  303cffe0
    move.w  #$fd00, d1                              ; 28ACA  323cfd00
    btst.b  #$7, $c(a6)                             ; 28ACE  082e0007000c  direcao(b7)/costas(b4)
    beq.b   loc_28ADA                               ; 28AD4  6704
    neg.w   d0                                      ; 28AD6  4440
    neg.w   d1                                      ; 28AD8  4441
loc_28ADA:
    add.w   d0, $10(a6)                             ; 28ADA  d16e0010  x
    subi.w  #$30, $18(a6)                           ; 28ADE  046e00300018  y
    move.w  #$fe00, $4c(a6)                         ; 28AE4  3d7cfe00004c  vel_y
    move.w  d1, $40(a6)                             ; 28AEA  3d410040  vel_x
    move.w  d1, $44(a6)                             ; 28AEE  3d410044  alvo_vel_x
    bra.w   loc_28C3E                               ; 28AF2  6000014a
loc_28AF6:
    move.b  #$1, $eca5.w                            ; 28AF6  11fc0001eca5
    tst.b   $70(a6)                                 ; 28AFC  4a2e0070  energia
    beq.w   sub_28B5A                               ; 28B00  67000058
    move.b  #$ff, $7b(a6)                           ; 28B04  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 28B0A  422e0079  golpe_recebido
    move.b  #$d, $22(a6)                            ; 28B0E  1d7c000d0022  estado
    lea.l   $292b6(pc), a0                          ; 28B14  41fa07a0  script_292B6
    move.l  a0, $28(a6)                             ; 28B18  2d480028  script
    clr.b   $23(a6)                                 ; 28B1C  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 28B20  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 28B26  7000
    move.w  d0, $40(a6)                             ; 28B28  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 28B2C  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 28B30  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 28B34  3d40004a  alvo_vel_z
    moveq   #$a0, d0                                ; 28B38  70a0
    jmp     toca_som                                ; 28B3A  4ef900003616

; --------------------------------------------------------------------------------
gigante_verde_estado_13:
    tst.b   $23(a6)                                 ; 28B40  4a2e0023  passo_do_script
    bne.w   loc_28C3E                               ; 28B44  660000f8
    cmpi.b  #$2, $24(a6)                            ; 28B48  0c2e00020024  duracao_do_passo
    bne.w   loc_28C3E                               ; 28B4E  660000ee
    clr.b   $7b(a6)                                 ; 28B52  422e007b  vulnerabilidade
    bra.w   loc_28460                               ; 28B56  6000f908

; --------------------------------------------------------------------------------
sub_28B5A:
    move.b  #$ff, $7b(a6)                           ; 28B5A  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 28B60  422e0079  golpe_recebido
    move.b  #$e, $22(a6)                            ; 28B64  1d7c000e0022  estado
    lea.l   $292e6(pc), a0                          ; 28B6A  41fa077a  script_292E6
    move.l  a0, $28(a6)                             ; 28B6E  2d480028  script
    clr.b   $23(a6)                                 ; 28B72  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 28B76  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 28B7C  7000
    move.w  d0, $40(a6)                             ; 28B7E  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 28B82  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 28B86  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 28B8A  3d40004a  alvo_vel_z
    moveq   #$a0, d0                                ; 28B8E  70a0
    jmp     toca_som                                ; 28B90  4ef900003616

; --------------------------------------------------------------------------------
gigante_verde_estado_14:
    tst.b   $23(a6)                                 ; 28B96  4a2e0023  passo_do_script
    beq.w   loc_28C3E                               ; 28B9A  670000a2
    bsr.b   sub_28BA2                               ; 28B9E  6102
    bra.b   gigante_verde_estado_15                 ; 28BA0  6046

; --------------------------------------------------------------------------------
sub_28BA2:
    move.b  #$ff, $7b(a6)                           ; 28BA2  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 28BA8  422e0079  golpe_recebido
    move.b  #$f, $22(a6)                            ; 28BAC  1d7c000f0022  estado
    lea.l   $2930a(pc), a0                          ; 28BB2  41fa0756  script_2930A
    move.l  a0, $28(a6)                             ; 28BB6  2d480028  script
    clr.b   $23(a6)                                 ; 28BBA  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 28BBE  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 28BC4  7000
    move.w  d0, $40(a6)                             ; 28BC6  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 28BCA  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 28BCE  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 28BD2  3d40004a  alvo_vel_z
    subq.w  #$1, $ed5a.w                            ; 28BD6  5378ed5a  inimigos_vivos
    move.b  $b(a6), $3f(a6)                         ; 28BDA  1d6e000b003f  paleta; variante
    move.b  #$1e, $26(a6)                           ; 28BE0  1d7c001e0026  temporizador
    rts                                             ; 28BE6  4e75

; --------------------------------------------------------------------------------
gigante_verde_estado_15:
    btst.b  #$3, $0(a6)                             ; 28BE8  082e00030000  flags
    beq.b   loc_28C2A                               ; 28BEE  673a
    tst.b   $26(a6)                                 ; 28BF0  4a2e0026  temporizador
    beq.w   loc_28C3E                               ; 28BF4  67000048
    subq.b  #$1, $26(a6)                            ; 28BF8  532e0026  temporizador
    bne.b   loc_28C06                               ; 28BFC  6608
    move.b  #$97, $b(a6)                            ; 28BFE  1d7c0097000b  paleta
    bra.b   loc_28C1A                               ; 28C04  6014
loc_28C06:
    move.b  $3f(a6), $b(a6)                         ; 28C06  1d6e003f000b  variante; paleta
    btst.b  #$0, $26(a6)                            ; 28C0C  082e00000026  temporizador
    bne.b   loc_28C1A                               ; 28C12  6606
    move.b  #$0, $b(a6)                             ; 28C14  1d7c0000000b  paleta
loc_28C1A:
    jsr     libera_paleta                           ; 28C1A  4eb90000400e  Libera a linha de paleta do objeto.
    jsr     aloca_paleta                            ; 28C20  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    bra.w   loc_28C3E                               ; 28C26  60000016
loc_28C2A:
    clr.b   $7b(a6)                                 ; 28C2A  422e007b  vulnerabilidade
    clr.w   $0(a6)                                  ; 28C2E  426e0000  flags
    jsr     libera_paleta                           ; 28C32  4eb90000400e  Libera a linha de paleta do objeto.
    jmp     oculta_sprite                           ; 28C38  4ef900004400
loc_28C3E:
    jsr     acelera_x                               ; 28C3E  4eb9000045c4  Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z                               ; 28C44  4eb9000045d8  Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade                               ; 28C4A  4eb900004626  Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao                         ; 28C50  4eb90000458e  Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     colisao_cenario                         ; 28C56  4eb90000c42c  Compara com o mapa de alturas.
    jsr     ia_distancias                           ; 28C5C  4eb90000ca6e  Distancia ao quadrado ate cada jogador e escolha do alvo.
    jsr     script_com_caixa_salvando               ; 28C62  4eb90000bd54  Salva a posicao base e cai em $BD66.
    jsr     toca_som_do_golpe                       ; 28C68  4eb90000a938  Toca +$3E no segundo passo do script.
    cmpi.b  #$17, $22(a6)                           ; 28C6E  0c2e00170022  estado
    beq.b   loc_28CA4                               ; 28C74  672e
    jsr     sub_0ADB2                               ; 28C76  4eb90000adb2
    tst.b   d0                                      ; 28C7C  4a00
    beq.b   loc_28C8E                               ; 28C7E  670e
    cmpi.b  #$3, $22(a6)                            ; 28C80  0c2e00030022  estado
    bne.b   loc_28C8E                               ; 28C86  6606
    move.b  #$1, $25(a6)                            ; 28C88  1d7c00010025
loc_28C8E:
    cmpi.b  #$e, $22(a6)                            ; 28C8E  0c2e000e0022  estado
    bne.b   loc_28CA4                               ; 28C94  660e
    btst.b  #$2, $24(a6)                            ; 28C96  082e00020024  duracao_do_passo
    beq.b   loc_28CA4                               ; 28C9C  6706
    jmp     oculta_sprite                           ; 28C9E  4ef900004400
loc_28CA4:
    jmp     desenha_base_centro                     ; 28CA4  4ef9000041fa
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 28CAA
    dc.w    $4E71,$4E71,$4E71,$4E71,$5C00,$3C00,$4C00,$2C00; 28CBA
    dc.w    $2400,$4400,$3400,$5400                     ; 28CCA

tabela_de_estados_gigante_verde:            ; 28CD2
    dc.l    gigante_verde_estado_00                     ; [00] $2848A
    dc.l    gigante_verde_estado_01                     ; [01] $284E2
    dc.l    gigante_verde_estado_02                     ; [02] $287C4
    dc.l    gigante_verde_estado_03                     ; [03] $28824
    dc.l    gigante_verde_estado_04                     ; [04] $2886A
    dc.l    gigante_verde_estado_04                     ; [05] $2886A
    dc.l    gigante_verde_estado_06                     ; [06] $2899A
    dc.l    gigante_verde_estado_06                     ; [07] $2899A
    dc.l    gigante_verde_estado_06                     ; [08] $2899A
    dc.l    gigante_verde_estado_06                     ; [09] $2899A
    dc.l    gigante_verde_estado_10                     ; [10] $28A42
    dc.l    gigante_verde_estado_10                     ; [11] $28A42
    dc.l    gigante_verde_estado_12                     ; [12] $28A86
    dc.l    gigante_verde_estado_13                     ; [13] $28B40
    dc.l    gigante_verde_estado_14                     ; [14] $28B96
    dc.l    gigante_verde_estado_15                     ; [15] $28BE8
    dc.l    gigante_verde_estado_16                     ; [16] $28904
    dc.l    gigante_verde_estado_16                     ; [17] $28904
    dc.l    gigante_verde_estado_16                     ; [18] $28904
    dc.l    gigante_verde_estado_16                     ; [19] $28904
    dc.l    gigante_verde_estado_16                     ; [20] $28904
    dc.l    gigante_verde_estado_16                     ; [21] $28904
    dc.l    gigante_verde_estado_16                     ; [22] $28904
    dc.l    gigante_verde_estado_23                     ; [23] $288FE
    dc.l    gigante_verde_estado_04                     ; [24] $2886A
    dc.l    gigante_verde_estado_04                     ; [25] $2886A
    dc.l    gigante_verde_estado_04                     ; [26] $2886A

tabela_de_reacoes_gigante_verde:            ; 28D3E
    dc.l    gigante_verde_reacao_00                     ; [00] $28928
    dc.l    gigante_verde_reacao_01                     ; [01] $2894E
    dc.l    gigante_verde_reacao_01                     ; [02] $2894E
    dc.l    gigante_verde_reacao_01                     ; [03] $2894E
    dc.l    gigante_verde_reacao_04                     ; [04] $289B4
    dc.l    gigante_verde_reacao_04                     ; [05] $289B4
    dc.l    gigante_verde_reacao_06                     ; [06] $28A50
    dc.l    gigante_verde_reacao_06                     ; [07] $28A50
    dc.l    gigante_verde_reacao_06                     ; [08] $28A50
    dc.l    gigante_verde_reacao_06                     ; [09] $28A50
    dc.l    gigante_verde_reacao_06                     ; [10] $28A50
tabela_de_alcance_dos_golpes_gigante_verde:            ; 28D6A
    dc.l    script_29090                                ; [00] $29090
    dc.l    script_29090                                ; [01] $29090
    dc.l    script_29090                                ; [02] $29090
    dc.l    script_29090                                ; [03] $29090
    dc.l    script_29090                                ; [04] $29090
    dc.l    script_28FC6                                ; [05] $28FC6
    dc.l    script_2915A                                ; [06] $2915A
tabela_de_golpes_gigante_verde:            ; 28D86
    dc.l    gigante_verde_golpe_0                       ; [00] $288B2
    dc.l    gigante_verde_golpe_0                       ; [01] $288B2
    dc.l    gigante_verde_golpe_0                       ; [02] $288B2
    dc.l    gigante_verde_golpe_0                       ; [03] $288B2
    dc.l    gigante_verde_golpe_0                       ; [04] $288B2
    dc.l    gigante_verde_golpe_5                       ; [05] $28894
    dc.l    gigante_verde_golpe_6                       ; [06] $288C4
    dc.w    $0000,$00FF,$0000,$0000                     ; 28DA2

script_28DAA:                    ; 28DAA  script de 12 bytes por passo, 2 passos
    dc.w    2
    ; dur  10  flags 1  dx   -7  dy    6  quadro  271   caixa [-8, 22, -78, -6]
    ; dur  10  flags 1  dx   -8  dy    6  quadro  270   caixa [-7, 23, -78, -6]
    dc.b    $0A,$01,$FF,$F9,$00,$06,$F8,$16,$B2,$FA,$01,$0F
    dc.b    $0A,$01,$FF,$F8,$00,$06,$F9,$17,$B2,$FA,$01,$0E
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 28DC4

script_28DCE:                    ; 28DCE  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur  12  flags 1  dx    8  dy    4  quadro  225   caixa [-23, 7, -76, -4]
    ; dur  12  flags 1  dx    9  dy    6  quadro  226   caixa [-24, 6, -78, -6]
    ; dur  12  flags 1  dx    5  dy   13  quadro  227   caixa [-20, 10, -85, -13]
    ; dur  12  flags 1  dx    8  dy   11  quadro  228   caixa [-23, 7, -83, -11]
    dc.b    $0C,$01,$00,$08,$00,$04,$E9,$07,$B4,$FC,$00,$E1
    dc.b    $0C,$01,$00,$09,$00,$06,$E8,$06,$B2,$FA,$00,$E2
    dc.b    $0C,$01,$00,$05,$00,$0D,$EC,$0A,$AB,$F3,$00,$E3
    dc.b    $0C,$01,$00,$08,$00,$0B,$E9,$07,$AD,$F5,$00,$E4
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 28E00

script_28E0A:                    ; 28E0A  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur  12  flags 1  dx    8  dy   11  quadro  228   caixa [-23, 7, -83, -11]
    ; dur  12  flags 1  dx    5  dy   13  quadro  227   caixa [-20, 10, -85, -13]
    ; dur  12  flags 1  dx    9  dy    6  quadro  226   caixa [-24, 6, -78, -6]
    ; dur  12  flags 1  dx    8  dy    4  quadro  225   caixa [-23, 7, -76, -4]
    dc.b    $0C,$01,$00,$08,$00,$0B,$E9,$07,$AD,$F5,$00,$E4
    dc.b    $0C,$01,$00,$05,$00,$0D,$EC,$0A,$AB,$F3,$00,$E3
    dc.b    $0C,$01,$00,$09,$00,$06,$E8,$06,$B2,$FA,$00,$E2
    dc.b    $0C,$01,$00,$08,$00,$04,$E9,$07,$B4,$FC,$00,$E1
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 28E3C

script_28E46:                    ; 28E46  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur  12  flags 1  dx    7  dy    3  quadro  229   caixa [-22, 8, -75, -3]
    ; dur  12  flags 1  dx    4  dy    0  quadro  230   caixa [-19, 11, -72, 0]
    ; dur  12  flags 1  dx    6  dy    4  quadro  231   caixa [-21, 9, -76, -4]
    ; dur  12  flags 1  dx    4  dy    0  quadro  232   caixa [-19, 11, -72, 0]
    dc.b    $0C,$01,$00,$07,$00,$03,$EA,$08,$B5,$FD,$00,$E5
    dc.b    $0C,$01,$00,$04,$00,$00,$ED,$0B,$B8,$00,$00,$E6
    dc.b    $0C,$01,$00,$06,$00,$04,$EB,$09,$B4,$FC,$00,$E7
    dc.b    $0C,$01,$00,$04,$00,$00,$ED,$0B,$B8,$00,$00,$E8
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 28E78

script_28E82:                    ; 28E82  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur  12  flags 1  dx    4  dy    0  quadro  232   caixa [-19, 11, -72, 0]
    ; dur  12  flags 1  dx    6  dy    4  quadro  231   caixa [-21, 9, -76, -4]
    ; dur  12  flags 1  dx    4  dy    0  quadro  230   caixa [-19, 11, -72, 0]
    ; dur  12  flags 1  dx    7  dy    3  quadro  229   caixa [-22, 8, -75, -3]
    dc.b    $0C,$01,$00,$04,$00,$00,$ED,$0B,$B8,$00,$00,$E8
    dc.b    $0C,$01,$00,$06,$00,$04,$EB,$09,$B4,$FC,$00,$E7
    dc.b    $0C,$01,$00,$04,$00,$00,$ED,$0B,$B8,$00,$00,$E6
    dc.b    $0C,$01,$00,$07,$00,$03,$EA,$08,$B5,$FD,$00,$E5
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 28EB4

script_28EBE:                    ; 28EBE  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   6  flags 1  dx    0  dy    0  quadro  247   caixa [-15, 15, -72, 0]
    ; dur   6  flags 1  dx    0  dy    0  quadro  248   caixa [-15, 15, -72, 0]
    ; dur   6  flags 1  dx    0  dy    0  quadro  249   caixa [-15, 15, -72, 0]
    ; dur   6  flags 1  dx    0  dy    0  quadro  250   caixa [-15, 15, -72, 0]
    ; dur   6  flags 1  dx    0  dy    0  quadro  251   caixa [-15, 15, -72, 0]
    ; dur   6  flags 1  dx    0  dy    0  quadro  252   caixa [-15, 15, -72, 0]
    dc.b    $06,$01,$00,$00,$00,$00,$F1,$0F,$B8,$00,$00,$F7
    dc.b    $06,$01,$00,$00,$00,$00,$F1,$0F,$B8,$00,$00,$F8
    dc.b    $06,$01,$00,$00,$00,$00,$F1,$0F,$B8,$00,$00,$F9
    dc.b    $06,$01,$00,$00,$00,$00,$F1,$0F,$B8,$00,$00,$FA
    dc.b    $06,$01,$00,$00,$00,$00,$F1,$0F,$B8,$00,$00,$FB
    dc.b    $06,$01,$00,$00,$00,$00,$F1,$0F,$B8,$00,$00,$FC
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 28F08

script_28F12:                    ; 28F12  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   4  flags 1  dx    0  dy    0  quadro  247   caixa [-15, 15, -72, 0]
    ; dur   4  flags 1  dx    0  dy    0  quadro  248   caixa [-15, 15, -72, 0]
    ; dur   4  flags 1  dx    0  dy    0  quadro  249   caixa [-15, 15, -72, 0]
    ; dur   4  flags 1  dx    0  dy    0  quadro  250   caixa [-15, 15, -72, 0]
    ; dur   4  flags 1  dx    0  dy    0  quadro  251   caixa [-15, 15, -72, 0]
    ; dur   4  flags 1  dx    0  dy    0  quadro  252   caixa [-15, 15, -72, 0]
    dc.b    $04,$01,$00,$00,$00,$00,$F1,$0F,$B8,$00,$00,$F7
    dc.b    $04,$01,$00,$00,$00,$00,$F1,$0F,$B8,$00,$00,$F8
    dc.b    $04,$01,$00,$00,$00,$00,$F1,$0F,$B8,$00,$00,$F9
    dc.b    $04,$01,$00,$00,$00,$00,$F1,$0F,$B8,$00,$00,$FA
    dc.b    $04,$01,$00,$00,$00,$00,$F1,$0F,$B8,$00,$00,$FB
    dc.b    $04,$01,$00,$00,$00,$00,$F1,$0F,$B8,$00,$00,$FC
    dc.w    $FFFF,$0510,$0004,$0024,$D0E8               ; 28F5C

script_28F66:                    ; 28F66  script de 12 bytes por passo, 7 passos
    dc.w    7
    ; dur   8  flags 1  dx    5  dy    0  quadro  244   caixa [-20, 10, -72, 0]
    ; dur   8  flags 1  dx  -16  dy    0  quadro  243   caixa [1, 31, -72, 0]
    ; dur   4  flags 1  dx    5  dy    0  quadro  244   caixa [-20, 10, -72, 0]
    ; dur   4  flags 1  dx    6  dy    0  quadro  245   caixa [-21, 9, -72, 0]
    ; dur   1  flags 1  dx   14  dy    0  quadro  246   caixa [-29, 1, -72, 0]
    ; dur  24  flags 1  dx   14  dy    0  quadro  246   caixa [-29, 1, -72, 0]
    ; dur   8  flags 1  dx    6  dy    0  quadro  245   caixa [-21, 9, -72, 0]
    dc.b    $08,$01,$00,$05,$00,$00,$EC,$0A,$B8,$00,$00,$F4
    dc.b    $08,$01,$FF,$F0,$00,$00,$01,$1F,$B8,$00,$00,$F3
    dc.b    $04,$01,$00,$05,$00,$00,$EC,$0A,$B8,$00,$00,$F4
    dc.b    $04,$01,$00,$06,$00,$00,$EB,$09,$B8,$00,$00,$F5
    dc.b    $01,$01,$00,$0E,$00,$00,$E3,$01,$B8,$00,$00,$F6
    dc.b    $18,$01,$00,$0E,$00,$00,$E3,$01,$B8,$00,$00,$F6
    dc.b    $08,$01,$00,$06,$00,$00,$EB,$09,$B8,$00,$00,$F5
    dc.w    $FFFF,$0510,$0005,$0024,$D0E8               ; 28FBC

script_28FC6:                    ; 28FC6  script de 12 bytes por passo, 12 passos
    dc.w    12
    ; dur  12  flags 1  dx    5  dy    0  quadro  244   caixa [-20, 10, -72, 0]
    ; dur   8  flags 1  dx    5  dy    0  quadro  244   caixa [-20, 10, -72, 0]
    ; dur   8  flags 1  dx   -6  dy    4  quadro  233   caixa [-9, 21, -76, -4]
    ; dur   4  flags 1  dx  -12  dy    4  quadro  239   caixa [-3, 27, -76, -4]
    ; dur   4  flags 1  dx    3  dy    4  quadro  240   caixa [-18, 12, -76, -4]
    ; dur   1  flags 1  dx   11  dy    4  quadro  241   caixa [-26, 4, -76, -4]
    ; dur   3  flags 1  dx   11  dy    4  quadro  241   caixa [-26, 4, -76, -4]
    ; dur   6  flags 1  dx   -7  dy    4  quadro  242   caixa [-8, 22, -76, -4]
    ; dur   6  flags 1  dx   -7  dy    4  quadro  242   caixa [-8, 22, -76, -4]
    ; dur   6  flags 1  dx   11  dy    4  quadro  241   caixa [-26, 4, -76, -4]
    ; dur   6  flags 1  dx    3  dy    4  quadro  240   caixa [-18, 12, -76, -4]
    ; dur  12  flags 1  dx    5  dy    0  quadro  244   caixa [-20, 10, -72, 0]
    dc.b    $0C,$01,$00,$05,$00,$00,$EC,$0A,$B8,$00,$00,$F4
    dc.b    $08,$01,$00,$05,$00,$00,$EC,$0A,$B8,$00,$00,$F4
    dc.b    $08,$01,$FF,$FA,$00,$04,$F7,$15,$B4,$FC,$00,$E9
    dc.b    $04,$01,$FF,$F4,$00,$04,$FD,$1B,$B4,$FC,$00,$EF
    dc.b    $04,$01,$00,$03,$00,$04,$EE,$0C,$B4,$FC,$00,$F0
    dc.b    $01,$01,$00,$0B,$00,$04,$E6,$04,$B4,$FC,$00,$F1
    dc.b    $03,$01,$00,$0B,$00,$04,$E6,$04,$B4,$FC,$00,$F1
    dc.b    $06,$01,$FF,$F9,$00,$04,$F8,$16,$B4,$FC,$00,$F2
    dc.b    $06,$01,$FF,$F9,$00,$04,$F8,$16,$B4,$FC,$00,$F2
    dc.b    $06,$01,$00,$0B,$00,$04,$E6,$04,$B4,$FC,$00,$F1
    dc.b    $06,$01,$00,$03,$00,$04,$EE,$0C,$B4,$FC,$00,$F0
    dc.b    $0C,$01,$00,$05,$00,$00,$EC,$0A,$B8,$00,$00,$F4
    dc.w    $8000,$0000,$8000,$0000,$8000,$0000,$80CC,$EBC6; 29058
    dc.w    $80CD,$F5D1,$80CE,$1CD9,$80CE,$1CD9,$80CF,$06F0; 29068
    dc.w    $8000,$0000,$8000,$0000,$8000,$0000,$8000,$0000; 29078
    dc.w    $0C10,$0007,$0028,$B0E4                     ; 29088

script_29090:                    ; 29090  script de 12 bytes por passo, 12 passos
    dc.w    12
    ; dur  10  flags 1  dx    5  dy    0  quadro  244   caixa [-20, 10, -72, 0]
    ; dur   4  flags 1  dx    5  dy    0  quadro  244   caixa [-20, 10, -72, 0]
    ; dur   4  flags 1  dx   -6  dy    4  quadro  233   caixa [-9, 21, -76, -4]
    ; dur   4  flags 1  dx    0  dy    4  quadro  234   caixa [-15, 15, -76, -4]
    ; dur   4  flags 1  dx   -2  dy    4  quadro  235   caixa [-13, 17, -76, -4]
    ; dur   4  flags 1  dx    3  dy    4  quadro  236   caixa [-18, 12, -76, -4]
    ; dur   4  flags 1  dx   14  dy    4  quadro  237   caixa [-29, 1, -76, -4]
    ; dur   1  flags 1  dx   18  dy    4  quadro  238   caixa [-33, -3, -76, -4]
    ; dur   5  flags 1  dx   18  dy    4  quadro  238   caixa [-33, -3, -76, -4]
    ; dur   6  flags 1  dx   18  dy    4  quadro  238   caixa [-33, -3, -76, -4]
    ; dur   6  flags 1  dx   14  dy    4  quadro  237   caixa [-29, 1, -76, -4]
    ; dur  12  flags 1  dx    5  dy    0  quadro  244   caixa [-20, 10, -72, 0]
    dc.b    $0A,$01,$00,$05,$00,$00,$EC,$0A,$B8,$00,$00,$F4
    dc.b    $04,$01,$00,$05,$00,$00,$EC,$0A,$B8,$00,$00,$F4
    dc.b    $04,$01,$FF,$FA,$00,$04,$F7,$15,$B4,$FC,$00,$E9
    dc.b    $04,$01,$00,$00,$00,$04,$F1,$0F,$B4,$FC,$00,$EA
    dc.b    $04,$01,$FF,$FE,$00,$04,$F3,$11,$B4,$FC,$00,$EB
    dc.b    $04,$01,$00,$03,$00,$04,$EE,$0C,$B4,$FC,$00,$EC
    dc.b    $04,$01,$00,$0E,$00,$04,$E3,$01,$B4,$FC,$00,$ED
    dc.b    $01,$01,$00,$12,$00,$04,$DF,$FD,$B4,$FC,$00,$EE
    dc.b    $05,$01,$00,$12,$00,$04,$DF,$FD,$B4,$FC,$00,$EE
    dc.b    $06,$01,$00,$12,$00,$04,$DF,$FD,$B4,$FC,$00,$EE
    dc.b    $06,$01,$00,$0E,$00,$04,$E3,$01,$B4,$FC,$00,$ED
    dc.b    $0C,$01,$00,$05,$00,$00,$EC,$0A,$B8,$00,$00,$F4
    dc.w    $8000,$0000,$8000,$0000,$8000,$0000,$8000,$0000; 29122
    dc.w    $8000,$0000,$8065,$F3AD,$8066,$14B0,$8067,$25EA; 29132
    dc.w    $8067,$25EA,$8000,$0000,$8000,$0000,$8000,$0000; 29142
    dc.w    $0110,$0001,$0020,$D800                     ; 29152

script_2915A:                    ; 2915A  script de 12 bytes por passo, 5 passos
    dc.w    5
    ; dur  30  flags 1  dx   -9  dy    0  quadro  256   caixa [9, 9, 0, 0]
    ; dur   6  flags 1  dx    0  dy    0  quadro  253   caixa [0, 0, 0, 0]
    ; dur   6  flags 1  dx    6  dy    0  quadro  254   caixa [-6, -6, 0, 0]
    ; dur   6  flags 1  dx    3  dy    0  quadro  255   caixa [-3, -3, 0, 0]
    ; dur   6  flags 1  dx   -9  dy    0  quadro  256   caixa [9, 9, 0, 0]
    dc.b    $1E,$01,$FF,$F7,$00,$00,$09,$09,$00,$00,$01,$00
    dc.b    $06,$01,$00,$00,$00,$00,$00,$00,$00,$00,$00,$FD
    dc.b    $06,$01,$00,$06,$00,$00,$FA,$FA,$00,$00,$00,$FE
    dc.b    $06,$01,$00,$03,$00,$00,$FD,$FD,$00,$00,$00,$FF
    dc.b    $06,$01,$FF,$F7,$00,$00,$09,$09,$00,$00,$01,$00
    dc.w    $FFFF,$0510,$0000,$0010,$BAE2               ; 29198

script_291A2:                    ; 291A2  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur   8  flags 1  dx    0  dy    0  quadro  257   caixa [-15, 15, -72, 0]
    dc.b    $08,$01,$00,$00,$00,$00,$F1,$0F,$B8,$00,$01,$01
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 291B0

script_291BA:                    ; 291BA  script de 12 bytes por passo, 2 passos
    dc.w    2
    ; dur  60  flags 1  dx    4  dy    4  quadro  259   caixa [-19, 11, -76, -4]
    ; dur   6  flags 1  dx   11  dy    4  quadro  258   caixa [-26, 4, -76, -4]
    dc.b    $3C,$01,$00,$04,$00,$04,$ED,$0B,$B4,$FC,$01,$03
    dc.b    $06,$01,$00,$0B,$00,$04,$E6,$04,$B4,$FC,$01,$02
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 291D4

script_291DE:                    ; 291DE  script de 12 bytes por passo, 3 passos
    dc.w    3
    ; dur  60  flags 1  dx    4  dy    0  quadro  260   caixa [-14, 6, -40, 0]
    ; dur  16  flags 1  dx   11  dy    4  quadro  258   caixa [-26, 4, -76, -4]
    ; dur   6  flags 1  dx    4  dy    4  quadro  259   caixa [-19, 11, -76, -4]
    dc.b    $3C,$01,$00,$04,$00,$00,$F2,$06,$D8,$00,$01,$04
    dc.b    $10,$01,$00,$0B,$00,$04,$E6,$04,$B4,$FC,$01,$02
    dc.b    $06,$01,$00,$04,$00,$04,$ED,$0B,$B4,$FC,$01,$03
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 29204

script_2920E:                    ; 2920E  script de 12 bytes por passo, 5 passos
    dc.w    5
    ; dur  12  flags 1  dx    0  dy    8  quadro  265   caixa [0, 0, -8, -8]
    ; dur   8  flags 1  dx   11  dy    4  quadro  258   caixa [-11, -11, -4, -4]
    ; dur  16  flags 1  dx    0  dy    0  quadro  268   caixa [0, 0, 0, 0]
    ; dur 255  flags 1  dx    0  dy    0  quadro  269   caixa [0, 0, 0, 0]
    ; dur 255  flags 1  dx    0  dy    0  quadro  269   caixa [0, 0, 0, 0]
    dc.b    $0C,$01,$00,$00,$00,$08,$00,$00,$F8,$F8,$01,$09
    dc.b    $08,$01,$00,$0B,$00,$04,$F5,$F5,$FC,$FC,$01,$02
    dc.b    $10,$01,$00,$00,$00,$00,$00,$00,$00,$00,$01,$0C
    dc.b    $FF,$01,$00,$00,$00,$00,$00,$00,$00,$00,$01,$0D
    dc.b    $FF,$01,$00,$00,$00,$00,$00,$00,$00,$00,$01,$0D
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2924C

script_29256:                    ; 29256  script de 12 bytes por passo, 7 passos
    dc.w    7
    ; dur  12  flags 1  dx  -33  dy    0  quadro  265   caixa [33, 33, 0, 0]
    ; dur  12  flags 0  dx   -2  dy  -10  quadro  261   caixa [2, 2, 10, 10]
    ; dur  24  flags 0  dx    4  dy   -2  quadro  262   caixa [-4, -4, 2, 2]
    ; dur   8  flags 0  dx  -12  dy   -2  quadro  263   caixa [12, 12, 2, 2]
    ; dur   1  flags 0  dx  -32  dy  -48  quadro  264   caixa [32, 32, 48, 48]
    ; dur 255  flags 0  dx    0  dy    0  quadro  264   caixa [0, 0, 0, 0]
    ; dur 255  flags 0  dx    0  dy    0  quadro  264   caixa [0, 0, 0, 0]
    dc.b    $0C,$01,$FF,$DF,$00,$00,$21,$21,$00,$00,$01,$09
    dc.b    $0C,$00,$FF,$FE,$FF,$F6,$02,$02,$0A,$0A,$01,$05
    dc.b    $18,$00,$00,$04,$FF,$FE,$FC,$FC,$02,$02,$01,$06
    dc.b    $08,$00,$FF,$F4,$FF,$FE,$0C,$0C,$02,$02,$01,$07
    dc.b    $01,$00,$FF,$E0,$FF,$D0,$20,$20,$30,$30,$01,$08
    dc.b    $FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$08
    dc.b    $FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$08
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 292AC

script_292B6:                    ; 292B6  script de 12 bytes por passo, 3 passos
    dc.w    3
    ; dur   8  flags 1  dx    0  dy    8  quadro  267   caixa [0, 0, -8, -8]
    ; dur  60  flags 1  dx    0  dy    8  quadro  265   caixa [0, 0, -8, -8]
    ; dur   8  flags 1  dx    0  dy    8  quadro  266   caixa [0, 0, -8, -8]
    dc.b    $08,$01,$00,$00,$00,$08,$00,$00,$F8,$F8,$01,$0B
    dc.b    $3C,$01,$00,$00,$00,$08,$00,$00,$F8,$F8,$01,$09
    dc.b    $08,$01,$00,$00,$00,$08,$00,$00,$F8,$F8,$01,$0A
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 292DC

script_292E6:                    ; 292E6  script de 12 bytes por passo, 2 passos
    dc.w    2
    ; dur   1  flags 1  dx    0  dy    8  quadro  265   caixa [0, 0, -8, -8]
    ; dur   1  flags 1  dx    0  dy    8  quadro  265   caixa [0, 0, -8, -8]
    dc.b    $01,$01,$00,$00,$00,$08,$00,$00,$F8,$F8,$01,$09
    dc.b    $01,$01,$00,$00,$00,$08,$00,$00,$F8,$F8,$01,$09
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 29300

script_2930A:                    ; 2930A  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur  60  flags 1  dx    0  dy    8  quadro  265   caixa [0, 0, -8, -8]
    dc.b    $3C,$01,$00,$00,$00,$08,$00,$00,$F8,$F8,$01,$09
    dc.w    $FFFF                                       ; 29318

script_2931A:                    ; 2931A  script de 8 bytes por passo, 4 passos
    dc.w    4
    ; dur   2  flags 0  dx    0  dy    0  quadro    0
    ; dur   8  flags 0  dx    0  dy   -9  quadro  770
    ; dur  16  flags 0  dx    0  dy   -4  quadro  771
    ; dur   8  flags 0  dx    0  dy   -9  quadro  770
    dc.b    $02,$00,$00,$00,$00,$00,$00,$00
    dc.b    $08,$00,$00,$00,$FF,$F7,$03,$02
    dc.b    $10,$00,$00,$00,$FF,$FC,$03,$03
    dc.b    $08,$00,$00,$00,$FF,$F7,$03,$02
    dc.w    $0000,$00FF,$0000,$0000                     ; 2933C

script_29344:                    ; 29344  script de 12 bytes por passo, 2 passos
    dc.w    2
    ; dur   2  flags 0  dx    0  dy    0  quadro    0   caixa [0, 0, 0, 0]
    ; dur   8  flags 0  dx    0  dy    0  quadro    0   caixa [0, 0, 0, 0]
    dc.b    $02,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    dc.b    $08,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    dc.w    $FFFF,$4E71,$4E71                           ; 2935E

; --------------------------------------------------------------------------------
cria_objeto_29364:
    move.b  #$39, $b(a6)                            ; 29364  1d7c0039000b  paleta
    lea.l   $293b2(pc), a0                          ; 2936A  41fa0046  gigante_vermelho
    move.l  a0, $2(a6)                              ; 2936E  2d480002  manipulador
    lea.l   $29dc4(pc), a0                          ; 29372  41fa0a50  script_29DC4
    move.l  a0, $28(a6)                             ; 29376  2d480028  script
    move.w  #$f808, $52(a6)                         ; 2937A  3d7cf8080052
    move.b  #$1, $24(a6)                            ; 29380  1d7c00010024  duracao_do_passo
    move.b  #$30, $70(a6)                           ; 29386  1d7c00300070  energia
    move.b  #$3, $71(a6)                            ; 2938C  1d7c00030071
    move.b  #$70, $73(a6)                           ; 29392  1d7c00700073  golpes_que_da
    move.b  #$73, $72(a6)                           ; 29398  1d7c00730072  golpes_que_recebe
    jsr     aloca_paleta                            ; 2939E  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    jsr     sub_0C174                               ; 293A4  4eb90000c174
    moveq   #$39, d0                                ; 293AA  7039
    jmp     cria_arma                               ; 293AC  4ef90000aeb0

; --------------------------------------------------------------------------------
; Manipulador de objeto.
gigante_vermelho:
    tst.b   $eccc.w                                 ; 293B2  4a38eccc
    beq.b   loc_293CE                               ; 293B6  6716
    cmpi.b  #$e, $22(a6)                            ; 293B8  0c2e000e0022  estado
    beq.b   loc_293CE                               ; 293BE  670e
    cmpi.b  #$f, $22(a6)                            ; 293C0  0c2e000f0022  estado
    beq.b   loc_293CE                               ; 293C6  6706
    jmp     sub_0A83A                               ; 293C8  4ef90000a83a
loc_293CE:
    tst.b   $ec9f.w                                 ; 293CE  4a38ec9f  magia_em_curso
    beq.b   loc_293F0                               ; 293D2  671c
    cmpi.b  #$e, $22(a6)                            ; 293D4  0c2e000e0022  estado
    beq.b   loc_293EA                               ; 293DA  670e
    cmpi.b  #$f, $22(a6)                            ; 293DC  0c2e000f0022  estado
    beq.b   loc_293EA                               ; 293E2  6706
    jmp     sub_0A8A0                               ; 293E4  4ef90000a8a0
loc_293EA:
    jmp     desenha_base_centro                     ; 293EA  4ef9000041fa
loc_293F0:
    jsr     restaura_posicao                        ; 293F0  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    jsr     ia_sorteia_temperamento                 ; 293F6  4eb900018c76  A cada 128 quadros troca +$3D.
    bclr.b  #$7, $d(a6)                             ; 293FC  08ae0007000d
    tst.b   $79(a6)                                 ; 29402  4a2e0079  golpe_recebido
    beq.b   loc_29422                               ; 29406  671a
    clr.w   $74(a6)                                 ; 29408  426e0074  parametro_de_aparicao
    lea.l   $29d58(pc), a0                          ; 2940C  41fa094a  tabela_de_reacoes_gigante_vermelho
    moveq   #$0, d0                                 ; 29410  7000
    move.b  $79(a6), d0                             ; 29412  102e0079  golpe_recebido
    subq.w  #$1, d0                                 ; 29416  5340
    add.w   d0, d0                                  ; 29418  d040
    add.w   d0, d0                                  ; 2941A  d040
    movea.l (a0, d0.w), a0                          ; 2941C  20700000
    jsr     (a0)                                    ; 29420  4e90
loc_29422:
    btst.b  #$3, $0(a6)                             ; 29422  082e00030000  flags
    bne.b   loc_29456                               ; 29428  662c
    cmpi.b  #$e, $22(a6)                            ; 2942A  0c2e000e0022  estado
    beq.b   loc_29456                               ; 29430  6724
    cmpi.b  #$f, $22(a6)                            ; 29432  0c2e000f0022  estado
    beq.b   loc_29456                               ; 29438  671c
    cmpi.w  #$1500, $54(a6)                         ; 2943A  0c6e15000054  altura_do_chao
    bcs.b   loc_29456                               ; 29440  6514
    cmpi.w  #$1400, $18(a6)                         ; 29442  0c6e14000018  y
    bcs.b   loc_29456                               ; 29448  650c
    moveq   #$4, d1                                 ; 2944A  7204
    jsr     ia_perde_registro                       ; 2944C  4eb9000195b2  Libera o registro e conta a derrota.
    bsr.w   sub_29B74                               ; 29452  61000720
loc_29456:
    moveq   #$0, d6                                 ; 29456  7c00
    moveq   #$0, d7                                 ; 29458  7e00
    movea.w $38(a6), a4                             ; 2945A  386e0038  registro_de_ia
    lea.l   $29cec(pc), a0                          ; 2945E  41fa088c  tabela_de_estados_gigante_vermelho
    moveq   #$0, d0                                 ; 29462  7000
    move.b  $22(a6), d0                             ; 29464  102e0022  estado
    add.w   d0, d0                                  ; 29468  d040
    add.w   d0, d0                                  ; 2946A  d040
    movea.l (a0, d0.w), a0                          ; 2946C  20700000
    jmp     (a0)                                    ; 29470  4ed0
loc_29472:
    move.b  #$0, $22(a6)                            ; 29472  1d7c00000022  estado
    lea.l   $29dc4(pc), a0                          ; 29478  41fa094a  script_29DC4
    move.l  a0, $28(a6)                             ; 2947C  2d480028  script
    clr.b   $23(a6)                                 ; 29480  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 29484  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 2948A  7000
    move.w  d0, $40(a6)                             ; 2948C  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 29490  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 29494  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 29498  3d40004a  alvo_vel_z

; --------------------------------------------------------------------------------
gigante_vermelho_estado_00:
    tst.w   $74(a6)                                 ; 2949C  4a6e0074  parametro_de_aparicao
    beq.b   loc_294C8                               ; 294A0  6726
    cmpi.w  #$1000, $74(a6)                         ; 294A2  0c6e10000074  parametro_de_aparicao
    bcs.b   loc_294BC                               ; 294A8  6512
    move.w  $74(a6), d0                             ; 294AA  302e0074  parametro_de_aparicao
    andi.w  #$f, d0                                 ; 294AE  0240000f
    cmp.w   $ed5a.w, d0                             ; 294B2  b078ed5a  inimigos_vivos
    bcc.b   loc_294C4                               ; 294B6  640c
    bra.w   loc_29C58                               ; 294B8  6000079e
loc_294BC:
    subq.w  #$1, $74(a6)                            ; 294BC  536e0074  parametro_de_aparicao
    bra.w   loc_29C58                               ; 294C0  60000796
loc_294C4:
    clr.w   $74(a6)                                 ; 294C4  426e0074  parametro_de_aparicao
loc_294C8:
    bsr.w   gigante_vermelho_estado_04              ; 294C8  610003b4
    tst.w   d3                                      ; 294CC  4a43
    bpl.w   loc_298A0                               ; 294CE  6a0003d0
    tst.b   $1(a4)                                  ; 294D2  4a2c0001
    beq.w   loc_29C58                               ; 294D6  67000780
loc_294DA:
    move.b  #$1, $22(a6)                            ; 294DA  1d7c00010022  estado
    clr.b   $23(a6)                                 ; 294E0  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 294E4  1d7c00010024  duracao_do_passo
    moveq   #$40, d0                                ; 294EA  7040
    move.w  d0, $42(a6)                             ; 294EC  3d400042  acel_x
    move.w  d0, $48(a6)                             ; 294F0  3d400048  acel_z

; --------------------------------------------------------------------------------
gigante_vermelho_estado_01:
    bsr.w   gigante_vermelho_estado_04              ; 294F4  61000388
    tst.w   d3                                      ; 294F8  4a43
    bpl.w   loc_298A0                               ; 294FA  6a0003a4
    cmpi.b  #$1, $24(a6)                            ; 294FE  0c2e00010024  duracao_do_passo
    bne.w   loc_29C58                               ; 29504  66000752
    tst.b   $1(a4)                                  ; 29508  4a2c0001
    beq.w   loc_29472                               ; 2950C  6700ff64
    move.b  $8(a6), d0                              ; 29510  102e0008  numero_do_slot
    lea.l   $c000.w, a5                             ; 29514  4bf8c000  objetos
    move.w  #$ffd0, d7                              ; 29518  3e3cffd0
    cmp.b   $ed5c.w, d0                             ; 2951C  b038ed5c  vaga_p1_esquerda
    beq.w   loc_295D4                               ; 29520  670000b2
    move.w  #$30, d7                                ; 29524  3e3c0030
    cmp.b   $ed5d.w, d0                             ; 29528  b038ed5d  vaga_p1_direita
    beq.w   loc_295D4                               ; 2952C  670000a6
    lea.l   $c200.w, a5                             ; 29530  4bf8c200  objeto_jogador2
    move.w  #$ffd0, d7                              ; 29534  3e3cffd0
    cmp.b   $ed5e.w, d0                             ; 29538  b038ed5e  vaga_p2_esquerda
    beq.w   loc_295D4                               ; 2953C  67000096
    move.w  #$30, d7                                ; 29540  3e3c0030
    cmp.b   $ed5f.w, d0                             ; 29544  b038ed5f  vaga_p2_direita
    beq.w   loc_295D4                               ; 29548  6700008a
    moveq   #$0, d7                                 ; 2954C  7e00
    move.w  #$2, d0                                 ; 2954E  303c0002
    move.w  #$6, d3                                 ; 29552  363c0006
    lea.l   $ed5c.w, a0                             ; 29556  41f8ed5c  vaga_p1_esquerda
    lea.l   $c200.w, a3                             ; 2955A  47f8c200  objeto_jogador2
    lea.l   $c000.w, a5                             ; 2955E  4bf8c000  objetos
    cmpi.b  #$2, $1(a4)                             ; 29562  0c2c00020001
    beq.b   loc_2957E                               ; 29568  6714
    move.w  #$6, d0                                 ; 2956A  303c0006
    move.w  #$2, d3                                 ; 2956E  363c0002
    lea.l   $ed5e.w, a0                             ; 29572  41f8ed5e  vaga_p2_esquerda
    lea.l   $c000.w, a3                             ; 29576  47f8c000  objetos
    lea.l   $c200.w, a5                             ; 2957A  4bf8c200  objeto_jogador2
loc_2957E:
    tst.w   (a4, d0.w)                              ; 2957E  4a740000
    bmi.b   loc_2958C                               ; 29582  6b08
    tst.b   (a0)+                                   ; 29584  4a18
    beq.b   loc_295D4                               ; 29586  674c
    tst.b   (a0)+                                   ; 29588  4a18
    beq.b   loc_295D4                               ; 2958A  6748
loc_2958C:
    movea.l a3, a5                                  ; 2958C  2a4b
    move.w  $2c(a5), d1                             ; 2958E  322d002c
    sub.w   $2c(a6), d1                             ; 29592  926e002c  x_base
    move.w  $30(a5), d2                             ; 29596  342d0030
    sub.w   $30(a6), d2                             ; 2959A  946e0030  z_base
    move.l  (a4, d3.w), d0                          ; 2959E  20343000
    lea.l   $29cdc(pc), a1                          ; 295A2  43fa0738
    moveq   #$0, d3                                 ; 295A6  7600
    move.b  $3d(a6), d3                             ; 295A8  162e003d  temperamento
    add.w   d3, d3                                  ; 295AC  d643
    add.b   $8(a6), d3                              ; 295AE  d62e0008  numero_do_slot
    andi.w  #$e, d3                                 ; 295B2  0243000e
    move.w  (a1, d3.w), d3                          ; 295B6  36313000
    sub.l   d0, d3                                  ; 295BA  9680
    bcs.b   loc_29622                               ; 295BC  6564
    neg.w   d1                                      ; 295BE  4441
    neg.w   d2                                      ; 295C0  4442
    cmpi.w  #$200, d3                               ; 295C2  0c430200
    bcc.b   loc_29622                               ; 295C6  645a
    clr.w   $44(a6)                                 ; 295C8  426e0044  alvo_vel_x
    clr.w   $4a(a6)                                 ; 295CC  426e004a  alvo_vel_z
    bra.w   loc_296CA                               ; 295D0  600000f8
loc_295D4:
    move.w  $2c(a5), d1                             ; 295D4  322d002c
    add.w   d7, d1                                  ; 295D8  d247
    sub.w   $2c(a6), d1                             ; 295DA  926e002c  x_base
    move.w  $30(a5), d2                             ; 295DE  342d0030
    sub.w   $30(a6), d2                             ; 295E2  946e0030  z_base
    move.w  d2, d3                                  ; 295E6  3602
    bpl.b   loc_295EC                               ; 295E8  6a02
    neg.w   d3                                      ; 295EA  4443
loc_295EC:
    cmpi.w  #$3, d3                                 ; 295EC  0c430003
    bcc.b   loc_29622                               ; 295F0  6430
    tst.w   d7                                      ; 295F2  4a47
    beq.b   loc_29622                               ; 295F4  672c
    bpl.b   loc_295FE                               ; 295F6  6a06
    move.w  d1, d3                                  ; 295F8  3601
    bmi.b   loc_29622                               ; 295FA  6b26
    bra.b   loc_29604                               ; 295FC  6006
loc_295FE:
    move.w  d1, d3                                  ; 295FE  3601
    bpl.b   loc_29622                               ; 29600  6a20
    neg.w   d3                                      ; 29602  4443
loc_29604:
    cmpi.w  #$50, d3                                ; 29604  0c430050
    bcs.b   loc_29622                               ; 29608  6518
    move.w  $ed32.w, d4                             ; 2960A  3838ed32  camera_x
    addi.w  #$a0, d4                                ; 2960E  064400a0
    sub.w   $2c(a6), d4                             ; 29612  986e002c  x_base
    bpl.b   loc_2961A                               ; 29616  6a02
    neg.w   d4                                      ; 29618  4444
loc_2961A:
    cmpi.w  #$80, d4                                ; 2961A  0c440080
    bcs.w   loc_29782                               ; 2961E  65000162
loc_29622:
    moveq   #$0, d6                                 ; 29622  7c00
    tst.w   d7                                      ; 29624  4a47
    bmi.b   loc_2962E                               ; 29626  6b06
    bne.b   loc_2963A                               ; 29628  6610
    tst.w   d1                                      ; 2962A  4a41
    bpl.b   loc_2963A                               ; 2962C  6a0c
loc_2962E:
    bsr.b   sub_2964C                               ; 2962E  611c
    tst.w   d0                                      ; 29630  4a40
    bmi.w   loc_2976C                               ; 29632  6b000138
    bra.w   loc_296CA                               ; 29636  60000092
loc_2963A:
    neg.w   d1                                      ; 2963A  4441
    bsr.b   sub_2964C                               ; 2963C  610e
    tst.w   d0                                      ; 2963E  4a40
    bmi.w   loc_2976C                               ; 29640  6b00012a
    neg.w   $44(a6)                                 ; 29644  446e0044  alvo_vel_x
    bra.w   loc_296CA                               ; 29648  60000080

; --------------------------------------------------------------------------------
sub_2964C:
    tst.w   d1                                      ; 2964C  4a41
    bpl.b   loc_29682                               ; 2964E  6a32
    neg.w   d1                                      ; 29650  4441
    cmpi.w  #$10, d1                                ; 29652  0c410010
    bcc.b   loc_29662                               ; 29656  640a
    tst.w   d2                                      ; 29658  4a42
    beq.b   loc_29682                               ; 2965A  6726
    bset.b  #$1, d6                                 ; 2965C  08c60001
    bra.b   loc_29686                               ; 29660  6024
loc_29662:
    bset.b  #$1, d6                                 ; 29662  08c60001
    move.w  d2, d3                                  ; 29666  3602
    bpl.b   loc_2966C                               ; 29668  6a02
    neg.w   d3                                      ; 2966A  4443
loc_2966C:
    cmpi.w  #$10, d3                                ; 2966C  0c430010
    bcs.b   loc_2967E                               ; 29670  650c
    tst.b   d7                                      ; 29672  4a07
    beq.b   loc_29696                               ; 29674  6720
    cmpi.w  #$80, d1                                ; 29676  0c410080
    bcc.b   loc_296C6                               ; 2967A  644a
    bra.b   loc_29696                               ; 2967C  6018
loc_2967E:
    neg.w   d2                                      ; 2967E  4442
    bra.b   loc_2968A                               ; 29680  6008
loc_29682:
    bset.b  #$0, d6                                 ; 29682  08c60000
loc_29686:
    tst.w   d2                                      ; 29686  4a42
    beq.b   loc_29696                               ; 29688  670c
loc_2968A:
    bpl.b   loc_29692                               ; 2968A  6a06
    bset.b  #$2, d6                                 ; 2968C  08c60002
    bra.b   loc_29696                               ; 29690  6004
loc_29692:
    bset.b  #$3, d6                                 ; 29692  08c60003
loc_29696:
    lea.l   $198a4.l, a0                            ; 29696  41f9000198a4
    andi.w  #$f, d6                                 ; 2969C  0246000f
    add.w   d6, d6                                  ; 296A0  dc46
    add.w   d6, d6                                  ; 296A2  dc46
    adda.w  d6, a0                                  ; 296A4  d0c6
    move.w  (a0)+, d0                               ; 296A6  3018
    move.w  (a0)+, d6                               ; 296A8  3c18
    btst.b  #$3, $0(a6)                             ; 296AA  082e00030000  flags
    bne.b   loc_296B6                               ; 296B0  6604
    add.w   d0, d0                                  ; 296B2  d040
    add.w   d6, d6                                  ; 296B4  dc46
loc_296B6:
    add.w   d0, d0                                  ; 296B6  d040
    add.w   d6, d6                                  ; 296B8  dc46
    move.w  d0, $44(a6)                             ; 296BA  3d400044  alvo_vel_x
    move.w  d6, $4a(a6)                             ; 296BE  3d46004a  alvo_vel_z
    moveq   #$0, d0                                 ; 296C2  7000
    rts                                             ; 296C4  4e75
loc_296C6:
    moveq   #$ff, d0                                ; 296C6  70ff
    rts                                             ; 296C8  4e75
loc_296CA:
    moveq   #$0, d1                                 ; 296CA  7200
    move.w  $2c(a5), d0                             ; 296CC  302d002c
    sub.w   $2c(a6), d0                             ; 296D0  906e002c  x_base
    beq.b   loc_296F8                               ; 296D4  6722
    tst.w   d0                                      ; 296D6  4a40
    bpl.b   loc_296EA                               ; 296D8  6a10
    bset.b  #$7, $c(a6)                             ; 296DA  08ee0007000c  direcao(b7)/costas(b4)
    tst.w   $44(a6)                                 ; 296E0  4a6e0044  alvo_vel_x
    bmi.b   loc_296F8                               ; 296E4  6b12
    moveq   #$1, d1                                 ; 296E6  7201
    bra.b   loc_296F8                               ; 296E8  600e
loc_296EA:
    bclr.b  #$7, $c(a6)                             ; 296EA  08ae0007000c  direcao(b7)/costas(b4)
    tst.w   $44(a6)                                 ; 296F0  4a6e0044  alvo_vel_x
    bpl.b   loc_296F8                               ; 296F4  6a02
    moveq   #$1, d1                                 ; 296F6  7201
loc_296F8:
    bset.b  #$4, $c(a6)                             ; 296F8  08ee0004000c  direcao(b7)/costas(b4)
    move.w  $30(a5), d0                             ; 296FE  302d0030
    addq.w  #$4, d0                                 ; 29702  5840
    sub.w   $30(a6), d0                             ; 29704  906e0030  z_base
    bpl.b   loc_29710                               ; 29708  6a06
    bclr.b  #$4, $c(a6)                             ; 2970A  08ae0004000c  direcao(b7)/costas(b4)
loc_29710:
    btst.b  #$4, $c(a6)                             ; 29710  082e0004000c  direcao(b7)/costas(b4)
    beq.b   loc_2972C                               ; 29716  6714
    lea.l   $29de8(pc), a0                          ; 29718  41fa06ce  script_29DE8
    tst.w   $4a(a6)                                 ; 2971C  4a6e004a  alvo_vel_z
    bmi.b   loc_29726                               ; 29720  6b04
    tst.w   d1                                      ; 29722  4a41
    beq.b   loc_2973E                               ; 29724  6718
loc_29726:
    lea.l   $29e24(pc), a0                          ; 29726  41fa06fc  script_29E24
    bra.b   loc_2973E                               ; 2972A  6012
loc_2972C:
    lea.l   $29e60(pc), a0                          ; 2972C  41fa0732  script_29E60
    tst.w   $4a(a6)                                 ; 29730  4a6e004a  alvo_vel_z
    bpl.b   loc_2973A                               ; 29734  6a04
    tst.w   d1                                      ; 29736  4a41
    beq.b   loc_2973E                               ; 29738  6704
loc_2973A:
    lea.l   $29e9c(pc), a0                          ; 2973A  41fa0760  script_29E9C
loc_2973E:
    cmp.b   $25(a6), d1                             ; 2973E  b22e0025
    beq.b   loc_2974C                               ; 29742  6708
    neg.b   $23(a6)                                 ; 29744  442e0023  passo_do_script
    addq.b  #$3, $23(a6)                            ; 29748  562e0023  passo_do_script
loc_2974C:
    move.b  d1, $25(a6)                             ; 2974C  1d410025
    move.l  a0, $28(a6)                             ; 29750  2d480028  script
    tst.w   $44(a6)                                 ; 29754  4a6e0044  alvo_vel_x
    bne.w   loc_29C58                               ; 29758  660004fe
    tst.w   $4a(a6)                                 ; 2975C  4a6e004a  alvo_vel_z
    bne.w   loc_29C58                               ; 29760  660004f6
    addq.b  #$1, $24(a6)                            ; 29764  522e0024  duracao_do_passo
    bra.w   loc_29C58                               ; 29768  600004ee
loc_2976C:
    clr.b   $3c(a6)                                 ; 2976C  422e003c
    move.w  #$20, d0                                ; 29770  303c0020
    neg.w   d7                                      ; 29774  4447
    move.w  #$300, $44(a6)                          ; 29776  3d7c03000044  alvo_vel_x
    lea.l   $29ed8(pc), a0                          ; 2977C  41fa075a  script_29ED8
    bra.b   loc_29796                               ; 29780  6014
loc_29782:
    move.b  #$1, $3c(a6)                            ; 29782  1d7c0001003c
    move.w  #$ffa0, d0                              ; 29788  303cffa0
    move.w  #$400, $44(a6)                          ; 2978C  3d7c04000044  alvo_vel_x
    lea.l   $29f2c(pc), a0                          ; 29792  41fa0798  script_29F2C
loc_29796:
    move.l  a0, $28(a6)                             ; 29796  2d480028  script
    bclr.b  #$7, $c(a6)                             ; 2979A  08ae0007000c  direcao(b7)/costas(b4)
    move.w  #$80, $42(a6)                           ; 297A0  3d7c00800042  acel_x
    tst.w   d7                                      ; 297A6  4a47
    bmi.b   loc_297B6                               ; 297A8  6b0c
    bset.b  #$7, $c(a6)                             ; 297AA  08ee0007000c  direcao(b7)/costas(b4)
    neg.w   $44(a6)                                 ; 297B0  446e0044  alvo_vel_x
    neg.w   d0                                      ; 297B4  4440
loc_297B6:
    add.w   $2c(a5), d0                             ; 297B6  d06d002c
    move.w  d0, $3a(a6)                             ; 297BA  3d40003a
    move.b  #$2, $22(a6)                            ; 297BE  1d7c00020022  estado
    moveq   #$0, d0                                 ; 297C4  7000
    move.w  d0, $46(a6)                             ; 297C6  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 297CA  3d40004a  alvo_vel_z
    move.b  d0, $23(a6)                             ; 297CE  1d400023  passo_do_script
    move.b  #$1, $24(a6)                            ; 297D2  1d7c00010024  duracao_do_passo

; --------------------------------------------------------------------------------
gigante_vermelho_estado_02:
    move.w  $3a(a6), d0                             ; 297D8  302e003a
    sub.w   $2c(a6), d0                             ; 297DC  906e002c  x_base
    tst.w   $44(a6)                                 ; 297E0  4a6e0044  alvo_vel_x
    bmi.b   loc_297EC                               ; 297E4  6b06
    tst.w   d0                                      ; 297E6  4a40
    bpl.b   loc_297F0                               ; 297E8  6a06
    bra.b   loc_29806                               ; 297EA  601a
loc_297EC:
    tst.w   d0                                      ; 297EC  4a40
    bpl.b   loc_29806                               ; 297EE  6a16
loc_297F0:
    move.b  $58(a6), d0                             ; 297F0  102e0058  colisao
    andi.w  #$c0, d0                                ; 297F4  024000c0
    beq.w   loc_29C58                               ; 297F8  6700045e
    move.b  #$1, $22(a6)                            ; 297FC  1d7c00010022  estado
    bra.w   loc_29C58                               ; 29802  60000454
loc_29806:
    tst.b   $3c(a6)                                 ; 29806  4a2e003c
    bne.b   loc_29810                               ; 2980A  6604
    bra.w   loc_294DA                               ; 2980C  6000fccc
loc_29810:
    move.b  #$3, $22(a6)                            ; 29810  1d7c00030022  estado
    move.w  #$fd00, $4c(a6)                         ; 29816  3d7cfd00004c  vel_y
    clr.b   $23(a6)                                 ; 2981C  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 29820  1d7c00010024  duracao_do_passo
    lea.l   $2a1bc(pc), a0                          ; 29826  41fa0994  script_2A1BC
    move.l  a0, $28(a6)                             ; 2982A  2d480028  script
    bclr.b  #$4, $58(a6)                            ; 2982E  08ae00040058  colisao
    clr.b   $25(a6)                                 ; 29834  422e0025

; --------------------------------------------------------------------------------
gigante_vermelho_estado_03:
    btst.b  #$4, $58(a6)                            ; 29838  082e00040058  colisao
    bne.b   loc_29868                               ; 2983E  6628
    tst.b   $25(a6)                                 ; 29840  4a2e0025
    bne.b   loc_29860                               ; 29844  661a
    move.b  $58(a6), d0                             ; 29846  102e0058  colisao
    andi.w  #$c0, d0                                ; 2984A  024000c0
    bne.b   loc_29860                               ; 2984E  6610
    moveq   #$1, d5                                 ; 29850  7a01
    move.l  a5, -(a7)                               ; 29852  2f0d
    moveq   #$0, d0                                 ; 29854  7000
    movea.l (a7)+, a5                               ; 29856  2a5f
    tst.b   d0                                      ; 29858  4a00
    beq.w   loc_29C58                               ; 2985A  670003fc
    bra.b   loc_29868                               ; 2985E  6008
loc_29860:
    clr.w   $40(a6)                                 ; 29860  426e0040  vel_x
    clr.w   $44(a6)                                 ; 29864  426e0044  alvo_vel_x
loc_29868:
    move.b  #$80, d6                                ; 29868  1c3c0080
    moveq   #$0, d7                                 ; 2986C  7e00
    tst.w   $44(a6)                                 ; 2986E  4a6e0044  alvo_vel_x
    bmi.w   loc_294DA                               ; 29872  6b00fc66
    move.b  #$40, d6                                ; 29876  1c3c0040
    bra.w   loc_294DA                               ; 2987A  6000fc5e

; --------------------------------------------------------------------------------
gigante_vermelho_estado_04:
    move.w  $ec2a.w, d0                             ; 2987E  3038ec2a  contador_de_quadros
    andi.w  #$3, d0                                 ; 29882  02400003
    move.b  $f(a6), d1                              ; 29886  122e000f  fase_de_decisao
    andi.w  #$3, d1                                 ; 2988A  02410003
    cmp.b   d0, d1                                  ; 2988E  b200
    beq.b   loc_29896                               ; 29890  6704
    moveq   #$ff, d3                                ; 29892  76ff
    rts                                             ; 29894  4e75
loc_29896:
    lea.l   $29d84(pc), a1                          ; 29896  43fa04ec  tabela_de_alcance_dos_golpes_gigante_vermelho
    jmp     ia_escolhe_ataque                       ; 2989A  4ef90000a95a
loc_298A0:
    lea.l   $29da0(pc), a0                          ; 298A0  41fa04fe  tabela_de_golpes_gigante_vermelho
    add.w   d3, d3                                  ; 298A4  d643
    add.w   d3, d3                                  ; 298A6  d643
    movea.l (a0, d3.w), a0                          ; 298A8  20703000
    jmp     (a0)                                    ; 298AC  4ed0

; --------------------------------------------------------------------------------
gigante_vermelho_golpe_5:
    move.b  #$16, $22(a6)                           ; 298AE  1d7c00160022  estado
    lea.l   $29fe0(pc), a0                          ; 298B4  41fa072a  script_29FE0
    btst.b  #$0, $3d(a6)                            ; 298B8  082e0000003d  temperamento
    beq.b   loc_298EE                               ; 298BE  672e
    move.b  #$98, $3e(a6)                           ; 298C0  1d7c0098003e  som_do_golpe
    lea.l   $29f80(pc), a0                          ; 298C6  41fa06b8  script_29F80
    bra.b   loc_298EE                               ; 298CA  6022

; --------------------------------------------------------------------------------
gigante_vermelho_golpe_0:
    move.b  #$15, $22(a6)                           ; 298CC  1d7c00150022  estado
    move.b  #$98, $3e(a6)                           ; 298D2  1d7c0098003e  som_do_golpe
    lea.l   $2a0aa(pc), a0                          ; 298D8  41fa07d0  script_2A0AA
    bra.b   loc_298EE                               ; 298DC  6010

; --------------------------------------------------------------------------------
gigante_vermelho_golpe_6:
    move.b  #$17, $22(a6)                           ; 298DE  1d7c00170022  estado
    bset.b  #$7, $d(a6)                             ; 298E4  08ee0007000d
    lea.l   $2a174(pc), a0                          ; 298EA  41fa0888  script_2A174
loc_298EE:
    move.l  a0, $28(a6)                             ; 298EE  2d480028  script
    move.b  #$1, $24(a6)                            ; 298F2  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 298F8  7000
    move.b  d0, $23(a6)                             ; 298FA  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 298FE  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 29902  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 29906  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 2990A  3d400046  vel_z
    move.w  d0, $48(a6)                             ; 2990E  3d400048  acel_z
    move.w  d0, $4a(a6)                             ; 29912  3d40004a  alvo_vel_z
    bra.b   gigante_vermelho_estado_16              ; 29916  6006

; --------------------------------------------------------------------------------
gigante_vermelho_estado_23:
    bset.b  #$7, $d(a6)                             ; 29918  08ee0007000d

; --------------------------------------------------------------------------------
gigante_vermelho_estado_16:
    tst.b   $23(a6)                                 ; 2991E  4a2e0023  passo_do_script
    bne.w   loc_29C58                               ; 29922  66000334
    cmpi.b  #$2, $24(a6)                            ; 29926  0c2e00020024  duracao_do_passo
    bcs.w   loc_29C58                               ; 2992C  6500032a
    beq.w   loc_29472                               ; 29930  6700fb40
    bsr.w   gigante_vermelho_estado_04              ; 29934  6100ff48
    tst.w   d3                                      ; 29938  4a43
    bpl.w   loc_298A0                               ; 2993A  6a00ff64
    bra.w   loc_29C58                               ; 2993E  60000318

; --------------------------------------------------------------------------------
gigante_vermelho_reacao_00:
    cmpi.b  #$2, $7b(a6)                            ; 29942  0c2e0002007b  vulnerabilidade
    bcc.w   gigante_vermelho_reacao_04              ; 29948  64000084
    tst.b   $70(a6)                                 ; 2994C  4a2e0070  energia
    beq.w   gigante_vermelho_reacao_04              ; 29950  6700007c
    moveq   #$93, d0                                ; 29954  7093
    tst.b   $7b(a6)                                 ; 29956  4a2e007b  vulnerabilidade
    bne.b   gigante_vermelho_reacao_01              ; 2995A  660c
    move.b  #$6, $22(a6)                            ; 2995C  1d7c00060022  estado
    lea.l   $2a1d4(pc), a0                          ; 29962  41fa0870  script_2A1D4
    bra.b   loc_2997A                               ; 29966  6012

; --------------------------------------------------------------------------------
gigante_vermelho_reacao_01:
    moveq   #$93, d0                                ; 29968  7093
    move.b  #$4, $79(a6)                            ; 2996A  1d7c00040079  golpe_recebido
    move.b  #$9, $22(a6)                            ; 29970  1d7c00090022  estado
    lea.l   $2a1f8(pc), a0                          ; 29976  41fa0880  script_2A1F8
loc_2997A:
    move.b  $79(a6), $7b(a6)                        ; 2997A  1d6e0079007b  golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                 ; 29980  422e0079  golpe_recebido
    move.l  a0, $28(a6)                             ; 29984  2d480028  script
    jsr     toca_som                                ; 29988  4eb900003616  Poe o comando D0 na fila $EC40.
    clr.b   $23(a6)                                 ; 2998E  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 29992  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 29998  7000
    move.w  d0, $40(a6)                             ; 2999A  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 2999E  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 299A2  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 299A6  3d40004a  alvo_vel_z
    move.b  $7a(a6), d0                             ; 299AA  102e007a
    jmp     desconta_energia                        ; 299AE  4ef90000c726

; --------------------------------------------------------------------------------
gigante_vermelho_estado_06:
    tst.b   $23(a6)                                 ; 299B4  4a2e0023  passo_do_script
    bne.w   loc_29C58                               ; 299B8  6600029e
    cmpi.b  #$2, $24(a6)                            ; 299BC  0c2e00020024  duracao_do_passo
    bne.w   loc_29C58                               ; 299C2  66000294
    clr.b   $7b(a6)                                 ; 299C6  422e007b  vulnerabilidade
    bra.w   loc_29472                               ; 299CA  6000faa6

; --------------------------------------------------------------------------------
gigante_vermelho_reacao_04:
    move.b  #$ff, $79(a6)                           ; 299CE  1d7c00ff0079  golpe_recebido
    move.b  #$a, $22(a6)                            ; 299D4  1d7c000a0022  estado
    lea.l   $2a228(pc), a0                          ; 299DA  41fa084c  script_2A228
    bra.b   loc_299F0                               ; 299DE  6010

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_299E0:
    move.b  #$ff, $79(a6)                           ; 299E0  1d7c00ff0079  golpe_recebido
    move.b  #$b, $22(a6)                            ; 299E6  1d7c000b0022  estado
    lea.l   $2a228(pc), a0                          ; 299EC  41fa083a  script_2A228
loc_299F0:
    move.b  $79(a6), $7b(a6)                        ; 299F0  1d6e0079007b  golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                 ; 299F6  422e0079  golpe_recebido
    move.l  a0, $28(a6)                             ; 299FA  2d480028  script
    clr.b   $23(a6)                                 ; 299FE  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 29A02  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 29A08  7000
    move.w  d0, $46(a6)                             ; 29A0A  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 29A0E  3d40004a  alvo_vel_z
    move.w  #$fd00, d1                              ; 29A12  323cfd00
    btst.b  #$7, $c(a6)                             ; 29A16  082e0007000c  direcao(b7)/costas(b4)
    beq.b   loc_29A20                               ; 29A1C  6702
    neg.w   d1                                      ; 29A1E  4441
loc_29A20:
    move.w  #$fc00, $4c(a6)                         ; 29A20  3d7cfc00004c  vel_y
    move.w  d1, $40(a6)                             ; 29A26  3d410040  vel_x
    move.w  d1, $44(a6)                             ; 29A2A  3d410044  alvo_vel_x
    bclr.b  #$4, $58(a6)                            ; 29A2E  08ae00040058  colisao
    move.b  $7a(a6), d0                             ; 29A34  102e007a
    jsr     desconta_energia                        ; 29A38  4eb90000c726  Desconta D0 da energia +$70.
    moveq   #$95, d0                                ; 29A3E  7095
    jsr     toca_som                                ; 29A40  4eb900003616  Poe o comando D0 na fila $EC40.
    tst.b   $70(a6)                                 ; 29A46  4a2e0070  energia
    bne.b   loc_29A56                               ; 29A4A  660a
    moveq   #$2, d1                                 ; 29A4C  7202
    jsr     sub_195E2                               ; 29A4E  4eb9000195e2
    moveq   #$4b, d0                                ; 29A54  704b
loc_29A56:
    jmp     toca_som                                ; 29A56  4ef900003616

; --------------------------------------------------------------------------------
gigante_vermelho_estado_10:
    btst.b  #$4, $58(a6)                            ; 29A5C  082e00040058  colisao
    bne.w   loc_29B10                               ; 29A62  660000ac
    bra.w   loc_29C58                               ; 29A66  600001f0

; --------------------------------------------------------------------------------
gigante_vermelho_reacao_06:
    move.b  #$ff, $7b(a6)                           ; 29A6A  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 29A70  422e0079  golpe_recebido
    move.b  #$c, $22(a6)                            ; 29A74  1d7c000c0022  estado
    lea.l   $2a270(pc), a0                          ; 29A7A  41fa07f4  script_2A270
    move.l  a0, $28(a6)                             ; 29A7E  2d480028  script
    clr.b   $23(a6)                                 ; 29A82  422e0023  passo_do_script
    move.b  #$d, $24(a6)                            ; 29A86  1d7c000d0024  duracao_do_passo
    moveq   #$0, d0                                 ; 29A8C  7000
    move.w  d0, $40(a6)                             ; 29A8E  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 29A92  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 29A96  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 29A9A  3d40004a  alvo_vel_z
    rts                                             ; 29A9E  4e75

; --------------------------------------------------------------------------------
gigante_vermelho_estado_12:
    cmpi.b  #$4, $23(a6)                            ; 29AA0  0c2e00040023  passo_do_script
    beq.b   loc_29AE0                               ; 29AA6  6738
    bcs.w   loc_29C58                               ; 29AA8  650001ae
    btst.b  #$4, $58(a6)                            ; 29AAC  082e00040058  colisao
    beq.w   loc_29C58                               ; 29AB2  670001a4
    moveq   #$4, d0                                 ; 29AB6  7004
    jsr     desconta_energia                        ; 29AB8  4eb90000c726  Desconta D0 da energia +$70.
    bchg.b  #$7, $c(a6)                             ; 29ABE  086e0007000c  direcao(b7)/costas(b4)
    tst.b   $70(a6)                                 ; 29AC4  4a2e0070  energia
    bne.w   loc_29B10                               ; 29AC8  66000046
    moveq   #$1, d1                                 ; 29ACC  7201
    jsr     sub_195E2                               ; 29ACE  4eb9000195e2
    moveq   #$4b, d0                                ; 29AD4  704b
    jsr     toca_som                                ; 29AD6  4eb900003616  Poe o comando D0 na fila $EC40.
    bra.w   loc_29B10                               ; 29ADC  60000032
loc_29AE0:
    move.w  #$ffe0, d0                              ; 29AE0  303cffe0
    move.w  #$fd00, d1                              ; 29AE4  323cfd00
    btst.b  #$7, $c(a6)                             ; 29AE8  082e0007000c  direcao(b7)/costas(b4)
    beq.b   loc_29AF4                               ; 29AEE  6704
    neg.w   d0                                      ; 29AF0  4440
    neg.w   d1                                      ; 29AF2  4441
loc_29AF4:
    add.w   d0, $10(a6)                             ; 29AF4  d16e0010  x
    subi.w  #$30, $18(a6)                           ; 29AF8  046e00300018  y
    move.w  #$fe00, $4c(a6)                         ; 29AFE  3d7cfe00004c  vel_y
    move.w  d1, $40(a6)                             ; 29B04  3d410040  vel_x
    move.w  d1, $44(a6)                             ; 29B08  3d410044  alvo_vel_x
    bra.w   loc_29C58                               ; 29B0C  6000014a
loc_29B10:
    move.b  #$1, $eca5.w                            ; 29B10  11fc0001eca5
    tst.b   $70(a6)                                 ; 29B16  4a2e0070  energia
    beq.w   sub_29B74                               ; 29B1A  67000058
    move.b  #$ff, $7b(a6)                           ; 29B1E  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 29B24  422e0079  golpe_recebido
    move.b  #$d, $22(a6)                            ; 29B28  1d7c000d0022  estado
    lea.l   $2a2d0(pc), a0                          ; 29B2E  41fa07a0  script_2A2D0
    move.l  a0, $28(a6)                             ; 29B32  2d480028  script
    clr.b   $23(a6)                                 ; 29B36  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 29B3A  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 29B40  7000
    move.w  d0, $40(a6)                             ; 29B42  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 29B46  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 29B4A  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 29B4E  3d40004a  alvo_vel_z
    moveq   #$a0, d0                                ; 29B52  70a0
    jmp     toca_som                                ; 29B54  4ef900003616

; --------------------------------------------------------------------------------
gigante_vermelho_estado_13:
    tst.b   $23(a6)                                 ; 29B5A  4a2e0023  passo_do_script
    bne.w   loc_29C58                               ; 29B5E  660000f8
    cmpi.b  #$2, $24(a6)                            ; 29B62  0c2e00020024  duracao_do_passo
    bne.w   loc_29C58                               ; 29B68  660000ee
    clr.b   $7b(a6)                                 ; 29B6C  422e007b  vulnerabilidade
    bra.w   loc_29472                               ; 29B70  6000f900

; --------------------------------------------------------------------------------
sub_29B74:
    move.b  #$ff, $7b(a6)                           ; 29B74  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 29B7A  422e0079  golpe_recebido
    move.b  #$e, $22(a6)                            ; 29B7E  1d7c000e0022  estado
    lea.l   $2a300(pc), a0                          ; 29B84  41fa077a  script_2A300
    move.l  a0, $28(a6)                             ; 29B88  2d480028  script
    clr.b   $23(a6)                                 ; 29B8C  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 29B90  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 29B96  7000
    move.w  d0, $40(a6)                             ; 29B98  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 29B9C  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 29BA0  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 29BA4  3d40004a  alvo_vel_z
    moveq   #$a0, d0                                ; 29BA8  70a0
    jmp     toca_som                                ; 29BAA  4ef900003616

; --------------------------------------------------------------------------------
gigante_vermelho_estado_14:
    tst.b   $23(a6)                                 ; 29BB0  4a2e0023  passo_do_script
    beq.w   loc_29C58                               ; 29BB4  670000a2
    bsr.b   sub_29BBC                               ; 29BB8  6102
    bra.b   gigante_vermelho_estado_15              ; 29BBA  6046

; --------------------------------------------------------------------------------
sub_29BBC:
    move.b  #$ff, $7b(a6)                           ; 29BBC  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 29BC2  422e0079  golpe_recebido
    move.b  #$f, $22(a6)                            ; 29BC6  1d7c000f0022  estado
    lea.l   $2a324(pc), a0                          ; 29BCC  41fa0756  script_2A324
    move.l  a0, $28(a6)                             ; 29BD0  2d480028  script
    clr.b   $23(a6)                                 ; 29BD4  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 29BD8  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 29BDE  7000
    move.w  d0, $40(a6)                             ; 29BE0  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 29BE4  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 29BE8  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 29BEC  3d40004a  alvo_vel_z
    subq.w  #$1, $ed5a.w                            ; 29BF0  5378ed5a  inimigos_vivos
    move.b  $b(a6), $3f(a6)                         ; 29BF4  1d6e000b003f  paleta; variante
    move.b  #$1e, $26(a6)                           ; 29BFA  1d7c001e0026  temporizador
    rts                                             ; 29C00  4e75

; --------------------------------------------------------------------------------
gigante_vermelho_estado_15:
    btst.b  #$3, $0(a6)                             ; 29C02  082e00030000  flags
    beq.b   loc_29C44                               ; 29C08  673a
    tst.b   $26(a6)                                 ; 29C0A  4a2e0026  temporizador
    beq.w   loc_29C58                               ; 29C0E  67000048
    subq.b  #$1, $26(a6)                            ; 29C12  532e0026  temporizador
    bne.b   loc_29C20                               ; 29C16  6608
    move.b  #$97, $b(a6)                            ; 29C18  1d7c0097000b  paleta
    bra.b   loc_29C34                               ; 29C1E  6014
loc_29C20:
    move.b  $3f(a6), $b(a6)                         ; 29C20  1d6e003f000b  variante; paleta
    btst.b  #$0, $26(a6)                            ; 29C26  082e00000026  temporizador
    bne.b   loc_29C34                               ; 29C2C  6606
    move.b  #$0, $b(a6)                             ; 29C2E  1d7c0000000b  paleta
loc_29C34:
    jsr     libera_paleta                           ; 29C34  4eb90000400e  Libera a linha de paleta do objeto.
    jsr     aloca_paleta                            ; 29C3A  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    bra.w   loc_29C58                               ; 29C40  60000016
loc_29C44:
    clr.b   $7b(a6)                                 ; 29C44  422e007b  vulnerabilidade
    clr.w   $0(a6)                                  ; 29C48  426e0000  flags
    jsr     libera_paleta                           ; 29C4C  4eb90000400e  Libera a linha de paleta do objeto.
    jmp     oculta_sprite                           ; 29C52  4ef900004400
loc_29C58:
    jsr     acelera_x                               ; 29C58  4eb9000045c4  Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z                               ; 29C5E  4eb9000045d8  Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade                               ; 29C64  4eb900004626  Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao                         ; 29C6A  4eb90000458e  Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     colisao_cenario                         ; 29C70  4eb90000c42c  Compara com o mapa de alturas.
    jsr     ia_distancias                           ; 29C76  4eb90000ca6e  Distancia ao quadrado ate cada jogador e escolha do alvo.
    jsr     script_com_caixa_salvando               ; 29C7C  4eb90000bd54  Salva a posicao base e cai em $BD66.
    jsr     toca_som_do_golpe                       ; 29C82  4eb90000a938  Toca +$3E no segundo passo do script.
    cmpi.b  #$17, $22(a6)                           ; 29C88  0c2e00170022  estado
    beq.b   loc_29CBE                               ; 29C8E  672e
    jsr     sub_0ADB2                               ; 29C90  4eb90000adb2
    tst.b   d0                                      ; 29C96  4a00
    beq.b   loc_29CA8                               ; 29C98  670e
    cmpi.b  #$3, $22(a6)                            ; 29C9A  0c2e00030022  estado
    bne.b   loc_29CA8                               ; 29CA0  6606
    move.b  #$1, $25(a6)                            ; 29CA2  1d7c00010025
loc_29CA8:
    cmpi.b  #$e, $22(a6)                            ; 29CA8  0c2e000e0022  estado
    bne.b   loc_29CBE                               ; 29CAE  660e
    btst.b  #$2, $24(a6)                            ; 29CB0  082e00020024  duracao_do_passo
    beq.b   loc_29CBE                               ; 29CB6  6706
    jmp     oculta_sprite                           ; 29CB8  4ef900004400
loc_29CBE:
    jmp     desenha_base_centro                     ; 29CBE  4ef9000041fa
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 29CC4
    dc.w    $4E71,$4E71,$4E71,$4E71,$5C00,$3C00,$4C00,$2C00; 29CD4
    dc.w    $2400,$4400,$3400,$5400                     ; 29CE4

tabela_de_estados_gigante_vermelho:            ; 29CEC
    dc.l    gigante_vermelho_estado_00                  ; [00] $2949C
    dc.l    gigante_vermelho_estado_01                  ; [01] $294F4
    dc.l    gigante_vermelho_estado_02                  ; [02] $297D8
    dc.l    gigante_vermelho_estado_03                  ; [03] $29838
    dc.l    gigante_vermelho_estado_04                  ; [04] $2987E
    dc.l    gigante_vermelho_estado_04                  ; [05] $2987E
    dc.l    gigante_vermelho_estado_06                  ; [06] $299B4
    dc.l    gigante_vermelho_estado_06                  ; [07] $299B4
    dc.l    gigante_vermelho_estado_06                  ; [08] $299B4
    dc.l    gigante_vermelho_estado_06                  ; [09] $299B4
    dc.l    gigante_vermelho_estado_10                  ; [10] $29A5C
    dc.l    gigante_vermelho_estado_10                  ; [11] $29A5C
    dc.l    gigante_vermelho_estado_12                  ; [12] $29AA0
    dc.l    gigante_vermelho_estado_13                  ; [13] $29B5A
    dc.l    gigante_vermelho_estado_14                  ; [14] $29BB0
    dc.l    gigante_vermelho_estado_15                  ; [15] $29C02
    dc.l    gigante_vermelho_estado_16                  ; [16] $2991E
    dc.l    gigante_vermelho_estado_16                  ; [17] $2991E
    dc.l    gigante_vermelho_estado_16                  ; [18] $2991E
    dc.l    gigante_vermelho_estado_16                  ; [19] $2991E
    dc.l    gigante_vermelho_estado_16                  ; [20] $2991E
    dc.l    gigante_vermelho_estado_16                  ; [21] $2991E
    dc.l    gigante_vermelho_estado_16                  ; [22] $2991E
    dc.l    gigante_vermelho_estado_23                  ; [23] $29918
    dc.l    gigante_vermelho_estado_04                  ; [24] $2987E
    dc.l    gigante_vermelho_estado_04                  ; [25] $2987E
    dc.l    gigante_vermelho_estado_04                  ; [26] $2987E

tabela_de_reacoes_gigante_vermelho:            ; 29D58
    dc.l    gigante_vermelho_reacao_00                  ; [00] $29942
    dc.l    gigante_vermelho_reacao_01                  ; [01] $29968
    dc.l    gigante_vermelho_reacao_01                  ; [02] $29968
    dc.l    gigante_vermelho_reacao_01                  ; [03] $29968
    dc.l    gigante_vermelho_reacao_04                  ; [04] $299CE
    dc.l    gigante_vermelho_reacao_04                  ; [05] $299CE
    dc.l    gigante_vermelho_reacao_06                  ; [06] $29A6A
    dc.l    gigante_vermelho_reacao_06                  ; [07] $29A6A
    dc.l    gigante_vermelho_reacao_06                  ; [08] $29A6A
    dc.l    gigante_vermelho_reacao_06                  ; [09] $29A6A
    dc.l    gigante_vermelho_reacao_06                  ; [10] $29A6A
tabela_de_alcance_dos_golpes_gigante_vermelho:            ; 29D84
    dc.l    script_2A0AA                                ; [00] $2A0AA
    dc.l    script_2A0AA                                ; [01] $2A0AA
    dc.l    script_2A0AA                                ; [02] $2A0AA
    dc.l    script_2A0AA                                ; [03] $2A0AA
    dc.l    script_2A0AA                                ; [04] $2A0AA
    dc.l    script_29FE0                                ; [05] $29FE0
    dc.l    script_2A174                                ; [06] $2A174
tabela_de_golpes_gigante_vermelho:            ; 29DA0
    dc.l    gigante_vermelho_golpe_0                    ; [00] $298CC
    dc.l    gigante_vermelho_golpe_0                    ; [01] $298CC
    dc.l    gigante_vermelho_golpe_0                    ; [02] $298CC
    dc.l    gigante_vermelho_golpe_0                    ; [03] $298CC
    dc.l    gigante_vermelho_golpe_0                    ; [04] $298CC
    dc.l    gigante_vermelho_golpe_5                    ; [05] $298AE
    dc.l    gigante_vermelho_golpe_6                    ; [06] $298DE
    dc.w    $0000,$00FF,$0000,$0000                     ; 29DBC

script_29DC4:                    ; 29DC4  script de 12 bytes por passo, 2 passos
    dc.w    2
    ; dur  10  flags 1  dx   -7  dy    6  quadro  271   caixa [-8, 22, -78, -6]
    ; dur  10  flags 1  dx   -8  dy    6  quadro  270   caixa [-7, 23, -78, -6]
    dc.b    $0A,$01,$FF,$F9,$00,$06,$F8,$16,$B2,$FA,$01,$0F
    dc.b    $0A,$01,$FF,$F8,$00,$06,$F9,$17,$B2,$FA,$01,$0E
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 29DDE

script_29DE8:                    ; 29DE8  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   6  flags 1  dx    8  dy    4  quadro  225   caixa [-23, 7, -76, -4]
    ; dur   6  flags 1  dx    9  dy    6  quadro  226   caixa [-24, 6, -78, -6]
    ; dur   6  flags 1  dx    5  dy   13  quadro  227   caixa [-20, 10, -85, -13]
    ; dur   6  flags 1  dx    8  dy   11  quadro  228   caixa [-23, 7, -83, -11]
    dc.b    $06,$01,$00,$08,$00,$04,$E9,$07,$B4,$FC,$00,$E1
    dc.b    $06,$01,$00,$09,$00,$06,$E8,$06,$B2,$FA,$00,$E2
    dc.b    $06,$01,$00,$05,$00,$0D,$EC,$0A,$AB,$F3,$00,$E3
    dc.b    $06,$01,$00,$08,$00,$0B,$E9,$07,$AD,$F5,$00,$E4
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 29E1A

script_29E24:                    ; 29E24  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   6  flags 1  dx    8  dy   11  quadro  228   caixa [-23, 7, -83, -11]
    ; dur   6  flags 1  dx    5  dy   13  quadro  227   caixa [-20, 10, -85, -13]
    ; dur   6  flags 1  dx    9  dy    6  quadro  226   caixa [-24, 6, -78, -6]
    ; dur   6  flags 1  dx    8  dy    4  quadro  225   caixa [-23, 7, -76, -4]
    dc.b    $06,$01,$00,$08,$00,$0B,$E9,$07,$AD,$F5,$00,$E4
    dc.b    $06,$01,$00,$05,$00,$0D,$EC,$0A,$AB,$F3,$00,$E3
    dc.b    $06,$01,$00,$09,$00,$06,$E8,$06,$B2,$FA,$00,$E2
    dc.b    $06,$01,$00,$08,$00,$04,$E9,$07,$B4,$FC,$00,$E1
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 29E56

script_29E60:                    ; 29E60  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   6  flags 1  dx    7  dy    3  quadro  229   caixa [-22, 8, -75, -3]
    ; dur   6  flags 1  dx    4  dy    0  quadro  230   caixa [-19, 11, -72, 0]
    ; dur   6  flags 1  dx    6  dy    4  quadro  231   caixa [-21, 9, -76, -4]
    ; dur   6  flags 1  dx    4  dy    0  quadro  232   caixa [-19, 11, -72, 0]
    dc.b    $06,$01,$00,$07,$00,$03,$EA,$08,$B5,$FD,$00,$E5
    dc.b    $06,$01,$00,$04,$00,$00,$ED,$0B,$B8,$00,$00,$E6
    dc.b    $06,$01,$00,$06,$00,$04,$EB,$09,$B4,$FC,$00,$E7
    dc.b    $06,$01,$00,$04,$00,$00,$ED,$0B,$B8,$00,$00,$E8
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 29E92

script_29E9C:                    ; 29E9C  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   6  flags 1  dx    4  dy    0  quadro  232   caixa [-19, 11, -72, 0]
    ; dur   6  flags 1  dx    6  dy    4  quadro  231   caixa [-21, 9, -76, -4]
    ; dur   6  flags 1  dx    4  dy    0  quadro  230   caixa [-19, 11, -72, 0]
    ; dur   6  flags 1  dx    7  dy    3  quadro  229   caixa [-22, 8, -75, -3]
    dc.b    $06,$01,$00,$04,$00,$00,$ED,$0B,$B8,$00,$00,$E8
    dc.b    $06,$01,$00,$06,$00,$04,$EB,$09,$B4,$FC,$00,$E7
    dc.b    $06,$01,$00,$04,$00,$00,$ED,$0B,$B8,$00,$00,$E6
    dc.b    $06,$01,$00,$07,$00,$03,$EA,$08,$B5,$FD,$00,$E5
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 29ECE

script_29ED8:                    ; 29ED8  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   6  flags 1  dx    0  dy    0  quadro  247   caixa [-15, 15, -72, 0]
    ; dur   6  flags 1  dx    0  dy    0  quadro  248   caixa [-15, 15, -72, 0]
    ; dur   6  flags 1  dx    0  dy    0  quadro  249   caixa [-15, 15, -72, 0]
    ; dur   6  flags 1  dx    0  dy    0  quadro  250   caixa [-15, 15, -72, 0]
    ; dur   6  flags 1  dx    0  dy    0  quadro  251   caixa [-15, 15, -72, 0]
    ; dur   6  flags 1  dx    0  dy    0  quadro  252   caixa [-15, 15, -72, 0]
    dc.b    $06,$01,$00,$00,$00,$00,$F1,$0F,$B8,$00,$00,$F7
    dc.b    $06,$01,$00,$00,$00,$00,$F1,$0F,$B8,$00,$00,$F8
    dc.b    $06,$01,$00,$00,$00,$00,$F1,$0F,$B8,$00,$00,$F9
    dc.b    $06,$01,$00,$00,$00,$00,$F1,$0F,$B8,$00,$00,$FA
    dc.b    $06,$01,$00,$00,$00,$00,$F1,$0F,$B8,$00,$00,$FB
    dc.b    $06,$01,$00,$00,$00,$00,$F1,$0F,$B8,$00,$00,$FC
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 29F22

script_29F2C:                    ; 29F2C  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   4  flags 1  dx    0  dy    0  quadro  247   caixa [-15, 15, -72, 0]
    ; dur   4  flags 1  dx    0  dy    0  quadro  248   caixa [-15, 15, -72, 0]
    ; dur   4  flags 1  dx    0  dy    0  quadro  249   caixa [-15, 15, -72, 0]
    ; dur   4  flags 1  dx    0  dy    0  quadro  250   caixa [-15, 15, -72, 0]
    ; dur   4  flags 1  dx    0  dy    0  quadro  251   caixa [-15, 15, -72, 0]
    ; dur   4  flags 1  dx    0  dy    0  quadro  252   caixa [-15, 15, -72, 0]
    dc.b    $04,$01,$00,$00,$00,$00,$F1,$0F,$B8,$00,$00,$F7
    dc.b    $04,$01,$00,$00,$00,$00,$F1,$0F,$B8,$00,$00,$F8
    dc.b    $04,$01,$00,$00,$00,$00,$F1,$0F,$B8,$00,$00,$F9
    dc.b    $04,$01,$00,$00,$00,$00,$F1,$0F,$B8,$00,$00,$FA
    dc.b    $04,$01,$00,$00,$00,$00,$F1,$0F,$B8,$00,$00,$FB
    dc.b    $04,$01,$00,$00,$00,$00,$F1,$0F,$B8,$00,$00,$FC
    dc.w    $FFFF,$0510,$0004,$0024,$D0E8               ; 29F76

script_29F80:                    ; 29F80  script de 12 bytes por passo, 7 passos
    dc.w    7
    ; dur   4  flags 1  dx    5  dy    0  quadro  244   caixa [-20, 10, -72, 0]
    ; dur   4  flags 1  dx  -16  dy    0  quadro  243   caixa [1, 31, -72, 0]
    ; dur   2  flags 1  dx    5  dy    0  quadro  244   caixa [-20, 10, -72, 0]
    ; dur   2  flags 1  dx    6  dy    0  quadro  245   caixa [-21, 9, -72, 0]
    ; dur   1  flags 1  dx   14  dy    0  quadro  246   caixa [-29, 1, -72, 0]
    ; dur  24  flags 1  dx   14  dy    0  quadro  246   caixa [-29, 1, -72, 0]
    ; dur   8  flags 1  dx    6  dy    0  quadro  245   caixa [-21, 9, -72, 0]
    dc.b    $04,$01,$00,$05,$00,$00,$EC,$0A,$B8,$00,$00,$F4
    dc.b    $04,$01,$FF,$F0,$00,$00,$01,$1F,$B8,$00,$00,$F3
    dc.b    $02,$01,$00,$05,$00,$00,$EC,$0A,$B8,$00,$00,$F4
    dc.b    $02,$01,$00,$06,$00,$00,$EB,$09,$B8,$00,$00,$F5
    dc.b    $01,$01,$00,$0E,$00,$00,$E3,$01,$B8,$00,$00,$F6
    dc.b    $18,$01,$00,$0E,$00,$00,$E3,$01,$B8,$00,$00,$F6
    dc.b    $08,$01,$00,$06,$00,$00,$EB,$09,$B8,$00,$00,$F5
    dc.w    $FFFF,$0510,$0005,$0024,$D0E8               ; 29FD6

script_29FE0:                    ; 29FE0  script de 12 bytes por passo, 12 passos
    dc.w    12
    ; dur  12  flags 1  dx    5  dy    0  quadro  244   caixa [-20, 10, -72, 0]
    ; dur   4  flags 1  dx    5  dy    0  quadro  244   caixa [-20, 10, -72, 0]
    ; dur   4  flags 1  dx   -6  dy    4  quadro  233   caixa [-9, 21, -76, -4]
    ; dur   2  flags 1  dx  -12  dy    4  quadro  239   caixa [-3, 27, -76, -4]
    ; dur   2  flags 1  dx    3  dy    4  quadro  240   caixa [-18, 12, -76, -4]
    ; dur   1  flags 1  dx   11  dy    4  quadro  241   caixa [-26, 4, -76, -4]
    ; dur   1  flags 1  dx   11  dy    4  quadro  241   caixa [-26, 4, -76, -4]
    ; dur   6  flags 1  dx   -7  dy    4  quadro  242   caixa [-8, 22, -76, -4]
    ; dur   6  flags 1  dx   -7  dy    4  quadro  242   caixa [-8, 22, -76, -4]
    ; dur   6  flags 1  dx   11  dy    4  quadro  241   caixa [-26, 4, -76, -4]
    ; dur   6  flags 1  dx    3  dy    4  quadro  240   caixa [-18, 12, -76, -4]
    ; dur  12  flags 1  dx    5  dy    0  quadro  244   caixa [-20, 10, -72, 0]
    dc.b    $0C,$01,$00,$05,$00,$00,$EC,$0A,$B8,$00,$00,$F4
    dc.b    $04,$01,$00,$05,$00,$00,$EC,$0A,$B8,$00,$00,$F4
    dc.b    $04,$01,$FF,$FA,$00,$04,$F7,$15,$B4,$FC,$00,$E9
    dc.b    $02,$01,$FF,$F4,$00,$04,$FD,$1B,$B4,$FC,$00,$EF
    dc.b    $02,$01,$00,$03,$00,$04,$EE,$0C,$B4,$FC,$00,$F0
    dc.b    $01,$01,$00,$0B,$00,$04,$E6,$04,$B4,$FC,$00,$F1
    dc.b    $01,$01,$00,$0B,$00,$04,$E6,$04,$B4,$FC,$00,$F1
    dc.b    $06,$01,$FF,$F9,$00,$04,$F8,$16,$B4,$FC,$00,$F2
    dc.b    $06,$01,$FF,$F9,$00,$04,$F8,$16,$B4,$FC,$00,$F2
    dc.b    $06,$01,$00,$0B,$00,$04,$E6,$04,$B4,$FC,$00,$F1
    dc.b    $06,$01,$00,$03,$00,$04,$EE,$0C,$B4,$FC,$00,$F0
    dc.b    $0C,$01,$00,$05,$00,$00,$EC,$0A,$B8,$00,$00,$F4
    dc.w    $8000,$0000,$8000,$0000,$8000,$0000,$80CC,$EBC6; 2A072
    dc.w    $80CD,$F5D1,$80CE,$1CD9,$80CE,$1CD9,$80CF,$06F0; 2A082
    dc.w    $8000,$0000,$8000,$0000,$8000,$0000,$8000,$0000; 2A092
    dc.w    $0C10,$0007,$0028,$B0E4                     ; 2A0A2

script_2A0AA:                    ; 2A0AA  script de 12 bytes por passo, 12 passos
    dc.w    12
    ; dur  10  flags 1  dx    5  dy    0  quadro  244   caixa [-20, 10, -72, 0]
    ; dur   4  flags 1  dx    5  dy    0  quadro  244   caixa [-20, 10, -72, 0]
    ; dur   4  flags 1  dx   -6  dy    4  quadro  233   caixa [-9, 21, -76, -4]
    ; dur   2  flags 1  dx    0  dy    4  quadro  234   caixa [-15, 15, -76, -4]
    ; dur   2  flags 1  dx   -2  dy    4  quadro  235   caixa [-13, 17, -76, -4]
    ; dur   2  flags 1  dx    3  dy    4  quadro  236   caixa [-18, 12, -76, -4]
    ; dur   2  flags 1  dx   14  dy    4  quadro  237   caixa [-29, 1, -76, -4]
    ; dur   1  flags 1  dx   18  dy    4  quadro  238   caixa [-33, -3, -76, -4]
    ; dur   5  flags 1  dx   18  dy    4  quadro  238   caixa [-33, -3, -76, -4]
    ; dur   6  flags 1  dx   18  dy    4  quadro  238   caixa [-33, -3, -76, -4]
    ; dur   6  flags 1  dx   14  dy    4  quadro  237   caixa [-29, 1, -76, -4]
    ; dur  12  flags 1  dx    5  dy    0  quadro  244   caixa [-20, 10, -72, 0]
    dc.b    $0A,$01,$00,$05,$00,$00,$EC,$0A,$B8,$00,$00,$F4
    dc.b    $04,$01,$00,$05,$00,$00,$EC,$0A,$B8,$00,$00,$F4
    dc.b    $04,$01,$FF,$FA,$00,$04,$F7,$15,$B4,$FC,$00,$E9
    dc.b    $02,$01,$00,$00,$00,$04,$F1,$0F,$B4,$FC,$00,$EA
    dc.b    $02,$01,$FF,$FE,$00,$04,$F3,$11,$B4,$FC,$00,$EB
    dc.b    $02,$01,$00,$03,$00,$04,$EE,$0C,$B4,$FC,$00,$EC
    dc.b    $02,$01,$00,$0E,$00,$04,$E3,$01,$B4,$FC,$00,$ED
    dc.b    $01,$01,$00,$12,$00,$04,$DF,$FD,$B4,$FC,$00,$EE
    dc.b    $05,$01,$00,$12,$00,$04,$DF,$FD,$B4,$FC,$00,$EE
    dc.b    $06,$01,$00,$12,$00,$04,$DF,$FD,$B4,$FC,$00,$EE
    dc.b    $06,$01,$00,$0E,$00,$04,$E3,$01,$B4,$FC,$00,$ED
    dc.b    $0C,$01,$00,$05,$00,$00,$EC,$0A,$B8,$00,$00,$F4
    dc.w    $8000,$0000,$8000,$0000,$8000,$0000,$8000,$0000; 2A13C
    dc.w    $8000,$0000,$8065,$F3AD,$8066,$14B0,$8067,$25EA; 2A14C
    dc.w    $8067,$25EA,$8000,$0000,$8000,$0000,$8000,$0000; 2A15C
    dc.w    $0110,$0001,$0020,$D800                     ; 2A16C

script_2A174:                    ; 2A174  script de 12 bytes por passo, 5 passos
    dc.w    5
    ; dur  30  flags 1  dx   -9  dy    0  quadro  256   caixa [9, 9, 0, 0]
    ; dur   6  flags 1  dx    0  dy    0  quadro  253   caixa [0, 0, 0, 0]
    ; dur   6  flags 1  dx    6  dy    0  quadro  254   caixa [-6, -6, 0, 0]
    ; dur   6  flags 1  dx    3  dy    0  quadro  255   caixa [-3, -3, 0, 0]
    ; dur   6  flags 1  dx   -9  dy    0  quadro  256   caixa [9, 9, 0, 0]
    dc.b    $1E,$01,$FF,$F7,$00,$00,$09,$09,$00,$00,$01,$00
    dc.b    $06,$01,$00,$00,$00,$00,$00,$00,$00,$00,$00,$FD
    dc.b    $06,$01,$00,$06,$00,$00,$FA,$FA,$00,$00,$00,$FE
    dc.b    $06,$01,$00,$03,$00,$00,$FD,$FD,$00,$00,$00,$FF
    dc.b    $06,$01,$FF,$F7,$00,$00,$09,$09,$00,$00,$01,$00
    dc.w    $FFFF,$0510,$0000,$0010,$BAE2               ; 2A1B2

script_2A1BC:                    ; 2A1BC  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur   8  flags 1  dx    0  dy    0  quadro  257   caixa [-15, 15, -72, 0]
    dc.b    $08,$01,$00,$00,$00,$00,$F1,$0F,$B8,$00,$01,$01
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2A1CA

script_2A1D4:                    ; 2A1D4  script de 12 bytes por passo, 2 passos
    dc.w    2
    ; dur  60  flags 1  dx    4  dy    4  quadro  259   caixa [-19, 11, -76, -4]
    ; dur   6  flags 1  dx   11  dy    4  quadro  258   caixa [-26, 4, -76, -4]
    dc.b    $3C,$01,$00,$04,$00,$04,$ED,$0B,$B4,$FC,$01,$03
    dc.b    $06,$01,$00,$0B,$00,$04,$E6,$04,$B4,$FC,$01,$02
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2A1EE

script_2A1F8:                    ; 2A1F8  script de 12 bytes por passo, 3 passos
    dc.w    3
    ; dur  60  flags 1  dx    4  dy    0  quadro  260   caixa [-14, 6, -40, 0]
    ; dur  16  flags 1  dx   11  dy    4  quadro  258   caixa [-26, 4, -76, -4]
    ; dur   6  flags 1  dx    4  dy    4  quadro  259   caixa [-19, 11, -76, -4]
    dc.b    $3C,$01,$00,$04,$00,$00,$F2,$06,$D8,$00,$01,$04
    dc.b    $10,$01,$00,$0B,$00,$04,$E6,$04,$B4,$FC,$01,$02
    dc.b    $06,$01,$00,$04,$00,$04,$ED,$0B,$B4,$FC,$01,$03
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2A21E

script_2A228:                    ; 2A228  script de 12 bytes por passo, 5 passos
    dc.w    5
    ; dur  12  flags 1  dx    0  dy    8  quadro  265   caixa [0, 0, -8, -8]
    ; dur   8  flags 1  dx   11  dy    4  quadro  258   caixa [-11, -11, -4, -4]
    ; dur  16  flags 1  dx    0  dy    0  quadro  268   caixa [0, 0, 0, 0]
    ; dur 255  flags 1  dx    0  dy    0  quadro  269   caixa [0, 0, 0, 0]
    ; dur 255  flags 1  dx    0  dy    0  quadro  269   caixa [0, 0, 0, 0]
    dc.b    $0C,$01,$00,$00,$00,$08,$00,$00,$F8,$F8,$01,$09
    dc.b    $08,$01,$00,$0B,$00,$04,$F5,$F5,$FC,$FC,$01,$02
    dc.b    $10,$01,$00,$00,$00,$00,$00,$00,$00,$00,$01,$0C
    dc.b    $FF,$01,$00,$00,$00,$00,$00,$00,$00,$00,$01,$0D
    dc.b    $FF,$01,$00,$00,$00,$00,$00,$00,$00,$00,$01,$0D
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2A266

script_2A270:                    ; 2A270  script de 12 bytes por passo, 7 passos
    dc.w    7
    ; dur  12  flags 1  dx  -33  dy    0  quadro  265   caixa [33, 33, 0, 0]
    ; dur  12  flags 0  dx   -2  dy  -10  quadro  261   caixa [2, 2, 10, 10]
    ; dur  24  flags 0  dx    4  dy   -2  quadro  262   caixa [-4, -4, 2, 2]
    ; dur   8  flags 0  dx  -12  dy   -2  quadro  263   caixa [12, 12, 2, 2]
    ; dur   1  flags 0  dx  -32  dy  -48  quadro  264   caixa [32, 32, 48, 48]
    ; dur 255  flags 0  dx    0  dy    0  quadro  264   caixa [0, 0, 0, 0]
    ; dur 255  flags 0  dx    0  dy    0  quadro  264   caixa [0, 0, 0, 0]
    dc.b    $0C,$01,$FF,$DF,$00,$00,$21,$21,$00,$00,$01,$09
    dc.b    $0C,$00,$FF,$FE,$FF,$F6,$02,$02,$0A,$0A,$01,$05
    dc.b    $18,$00,$00,$04,$FF,$FE,$FC,$FC,$02,$02,$01,$06
    dc.b    $08,$00,$FF,$F4,$FF,$FE,$0C,$0C,$02,$02,$01,$07
    dc.b    $01,$00,$FF,$E0,$FF,$D0,$20,$20,$30,$30,$01,$08
    dc.b    $FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$08
    dc.b    $FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$08
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2A2C6

script_2A2D0:                    ; 2A2D0  script de 12 bytes por passo, 3 passos
    dc.w    3
    ; dur   8  flags 1  dx    0  dy    8  quadro  267   caixa [0, 0, -8, -8]
    ; dur  60  flags 1  dx    0  dy    8  quadro  265   caixa [0, 0, -8, -8]
    ; dur   8  flags 1  dx    0  dy    8  quadro  266   caixa [0, 0, -8, -8]
    dc.b    $08,$01,$00,$00,$00,$08,$00,$00,$F8,$F8,$01,$0B
    dc.b    $3C,$01,$00,$00,$00,$08,$00,$00,$F8,$F8,$01,$09
    dc.b    $08,$01,$00,$00,$00,$08,$00,$00,$F8,$F8,$01,$0A
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2A2F6

script_2A300:                    ; 2A300  script de 12 bytes por passo, 2 passos
    dc.w    2
    ; dur   1  flags 1  dx    0  dy    8  quadro  265   caixa [0, 0, -8, -8]
    ; dur   1  flags 1  dx    0  dy    8  quadro  265   caixa [0, 0, -8, -8]
    dc.b    $01,$01,$00,$00,$00,$08,$00,$00,$F8,$F8,$01,$09
    dc.b    $01,$01,$00,$00,$00,$08,$00,$00,$F8,$F8,$01,$09
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2A31A

script_2A324:                    ; 2A324  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur  60  flags 1  dx    0  dy    8  quadro  265   caixa [0, 0, -8, -8]
    dc.b    $3C,$01,$00,$00,$00,$08,$00,$00,$F8,$F8,$01,$09
    dc.w    $FFFF,$4E71,$4E71                           ; 2A332
