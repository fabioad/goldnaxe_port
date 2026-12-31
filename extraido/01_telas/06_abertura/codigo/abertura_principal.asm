; ====================================================================================================
; Golden Axe (Sega System 16B) - Abertura: decapitacao do soldado
; ROM do 68000: $370B8 a $37D35
; A6 = objeto em execucao; campos e variaveis identificados aparecem nos comentarios.
; ====================================================================================================

; --------------------------------------------------------------------------------
tela_abertura:
    lea.l   $ff00.w, a7                             ; 370B8  4ff8ff00
    move.w  #$2300, sr                              ; 370BC  46fc2300
    jsr     sub_01C1A                               ; 370C0  4eb900001c1a
    clr.w   $ed4a.w                                 ; 370C6  4278ed4a  fase
    bclr.b  #$5, $ec18.w                            ; 370CA  08b80005ec18  controle_de_video
    moveq   #$0, d0                                 ; 370D0  7000
    jsr     espera_quadro                           ; 370D2  4eb900003c90  Espera a interrupcao de quadro.
    clr.b   $ec3c.w                                 ; 370D8  4238ec3c
    move.w  #$ec40, $ec3e.w                         ; 370DC  31fcec40ec3e
    move.b  #$1, $ec95.w                            ; 370E2  11fc0001ec95  banco_de_tiles
    jsr     sub_03962                               ; 370E8  4eb900003962
    jsr     sub_0399E                               ; 370EE  4eb90000399e
    jsr     sub_039B2                               ; 370F4  4eb9000039b2
    jsr     sub_03C64                               ; 370FA  4eb900003c64
    jsr     sub_03F48                               ; 37100  4eb900003f48
    jsr     sub_039E4                               ; 37106  4eb9000039e4
    jsr     sub_03A0A                               ; 3710C  4eb900003a0a
    jsr     sub_01C4C                               ; 37112  4eb900001c4c
    lea.l   $379f0(pc), a0                          ; 37118  41fa08d6
    lea.l   $140020.l, a1                           ; 3711C  43f900140020
    move.l  (a0)+, (a1)+                            ; 37122  22d8
    move.l  (a0)+, (a1)+                            ; 37124  22d8
    move.l  (a0)+, (a1)+                            ; 37126  22d8
    move.l  (a0), (a1)                              ; 37128  2290
    move.w  #$c51, $ec24.w                          ; 3712A  31fc0c51ec24
    moveq   #$0, d0                                 ; 37130  7000
    move.w  d0, $ec2a.w                             ; 37132  31c0ec2a  contador_de_quadros
    move.w  d0, $ec2c.w                             ; 37136  31c0ec2c
    move.b  d0, $e01e.w                             ; 3713A  11c0e01e
    move.b  d0, $e020.w                             ; 3713E  11c0e020
    move.b  d0, $e01f.w                             ; 37142  11c0e01f
    move.b  d0, $e09e.w                             ; 37146  11c0e09e
    move.b  d0, $e0a0.w                             ; 3714A  11c0e0a0
    move.b  d0, $e09f.w                             ; 3714E  11c0e09f
    move.w  d0, $ed52.w                             ; 37152  31c0ed52
    move.b  d0, $ed44.w                             ; 37156  11c0ed44
    move.b  d0, $ec99.w                             ; 3715A  11c0ec99
    move.b  d0, $ec9f.w                             ; 3715E  11c0ec9f  magia_em_curso
    move.w  d0, $ed30.w                             ; 37162  31c0ed30
    move.w  d0, $ed38.w                             ; 37166  31c0ed38
    move.w  d0, $ed3a.w                             ; 3716A  31c0ed3a
    move.w  d0, $ee00.w                             ; 3716E  31c0ee00
    move.w  d0, $ed48.w                             ; 37172  31c0ed48
    move.w  #$1000, $ed32.w                         ; 37176  31fc1000ed32  camera_x
    move.w  #$1000, $ed3c.w                         ; 3717C  31fc1000ed3c
    lea.l   $ccfc.l, a0                             ; 37182  41f90000ccfc
    move.w  (a0), $ed36.w                           ; 37188  31d0ed36
    jsr     sub_03D3A                               ; 3718C  4eb900003d3a
    jsr     sub_00A78                               ; 37192  4eb900000a78
    move.w  #$1490, $ed32.w                         ; 37198  31fc1490ed32  camera_x
    move.b  #$ff, $ecc9.w                           ; 3719E  11fc00ffecc9  magia_pedida
    jsr     camera                                  ; 371A4  4eb90000bf42  Rolagem e trechos travados.
    jsr     carrega_cenario                         ; 371AA  4eb900001fce  Descomprime as duas camadas (0x3000 palavras cada) e o mapa de alturas.
    move.w  #$14c0, $ed3c.w                         ; 371B0  31fc14c0ed3c
    move.w  #$200, $ee00.w                          ; 371B6  31fc0200ee00
    move.b  #$1, $ecc0.w                            ; 371BC  11fc0001ecc0  bonus_dos_gnomos
    jsr     ciclos_de_paleta                        ; 371C2  4eb900037d36  Tres ciclos por fase, indice em $67E90.
    clr.b   $ecc0.w                                 ; 371C8  4238ecc0  bonus_dos_gnomos
    move.b  #$0, $e037.w                            ; 371CC  11fc0000e037
    jsr     cria_jogador_1                          ; 371D2  4eb90000a700
    move.w  #$1078, $c030.w                         ; 371D8  31fc1078c030
    jsr     sub_00942                               ; 371DE  4eb900000942
    lea.l   $37a94(pc), a0                          ; 371E4  41fa08ae
    move.l  a0, $ed56.w                             ; 371E8  21c8ed56
    jsr     aparicao_le_tabela                      ; 371EC  4eb90000c274  Cria objetos cujo X de camera ja foi atingido.
    jsr     laco_dos_objetos                        ; 371F2  4eb900003cc8  64 objetos de $80 bytes em $C000 e 16 de $40 em $E100.
    jsr     transicao_preenche                      ; 371F8  4eb9000019ac  Cobre a tela com o tile 1 na camada de texto.
    bset.b  #$5, $ec18.w                            ; 371FE  08f80005ec18  controle_de_video
    moveq   #$0, d0                                 ; 37204  7000
    jsr     espera_quadro                           ; 37206  4eb900003c90  Espera a interrupcao de quadro.
    jsr     transicao_abre                          ; 3720C  4eb900001a08  Abre a janela retangular.
loc_37212:
    addq.w  #$1, $ec2a.w                            ; 37212  5278ec2a  contador_de_quadros
    bsr.w   sub_37266                               ; 37216  6100004e
    jsr     sub_03F04                               ; 3721A  4eb900003f04
    jsr     sub_01E7C                               ; 37220  4eb900001e7c
    jsr     camera                                  ; 37226  4eb90000bf42  Rolagem e trechos travados.
    jsr     laco_dos_objetos                        ; 3722C  4eb900003cc8  64 objetos de $80 bytes em $C000 e 16 de $40 em $E100.
    moveq   #$0, d0                                 ; 37232  7000
    jsr     espera_quadro                           ; 37234  4eb900003c90  Espera a interrupcao de quadro.
    bsr.b   sub_3724E                               ; 3723A  6112
    tst.b   $ec2c.w                                 ; 3723C  4a38ec2c
    beq.b   loc_37212                               ; 37240  67d0
    jsr     transicao_fecha                         ; 37242  4eb9000019cc  Fecha a janela retangular.
    jmp     sub_00650                               ; 37248  4ef900000650

; --------------------------------------------------------------------------------
sub_3724E:
    lea.l   $37a00(pc), a0                          ; 3724E  41fa07b0
    move.w  $ec2a.w, d0                             ; 37252  3038ec2a  contador_de_quadros
    andi.w  #$f, d0                                 ; 37256  0240000f
    add.w   d0, d0                                  ; 3725A  d040
    move.w  (a0, d0.w), $14001e.l                   ; 3725C  33f000000014001e
    rts                                             ; 37264  4e75

; --------------------------------------------------------------------------------
sub_37266:
    move.b  $e01e.w, $e020.w                        ; 37266  11f8e01ee020
    move.b  $e01f.w, $e01e.w                        ; 3726C  11f8e01fe01e
    moveq   #$0, d0                                 ; 37272  7000
    cmpi.w  #$54, $ec2a.w                           ; 37274  0c780054ec2a  contador_de_quadros
    bcs.b   loc_37290                               ; 3727A  6514
    beq.b   loc_372A8                               ; 3727C  672a
    cmpi.w  #$55, $ec2a.w                           ; 3727E  0c780055ec2a  contador_de_quadros
    beq.b   loc_372A4                               ; 37284  671e
    cmpi.w  #$72, $ec2a.w                           ; 37286  0c780072ec2a  contador_de_quadros
    beq.b   loc_372A4                               ; 3728C  6716
    bra.b   loc_372AC                               ; 3728E  601c
loc_37290:
    move.w  #$40, d0                                ; 37290  303c0040
    cmpi.w  #$3c, $ec2a.w                           ; 37294  0c78003cec2a  contador_de_quadros
    bne.b   loc_372AC                               ; 3729A  6610
    move.b  #$1, $e02d.w                            ; 3729C  11fc0001e02d
    bra.b   loc_372AC                               ; 372A2  6008
loc_372A4:
    move.w  #$2, d0                                 ; 372A4  303c0002
loc_372A8:
    clr.b   $e02d.w                                 ; 372A8  4238e02d
loc_372AC:
    move.b  d0, $e01f.w                             ; 372AC  11c0e01f
    rts                                             ; 372B0  4e75

; --------------------------------------------------------------------------------
cria_objeto_372B2:
    move.b  #$10, $70(a6)                           ; 372B2  1d7c00100070  energia
    move.b  #$18, $b(a6)                            ; 372B8  1d7c0018000b  paleta
    bsr.b   sub_372C6                               ; 372BE  6106
    jmp     sub_0C174                               ; 372C0  4ef90000c174

; --------------------------------------------------------------------------------
sub_372C6:
    lea.l   $372f4(pc), a0                          ; 372C6  41fa002c  soldado_da_abertura
    move.l  a0, $2(a6)                              ; 372CA  2d480002  manipulador
    lea.l   $37d32(pc), a0                          ; 372CE  41fa0a62
    move.l  a0, $28(a6)                             ; 372D2  2d480028  script
    move.w  #$f808, $52(a6)                         ; 372D6  3d7cf8080052
    move.b  #$1, $24(a6)                            ; 372DC  1d7c00010024  duracao_do_passo
    move.b  #$0, $73(a6)                            ; 372E2  1d7c00000073  golpes_que_da
    move.b  #$3, $72(a6)                            ; 372E8  1d7c00030072  golpes_que_recebe
    jmp     aloca_paleta                            ; 372EE  4ef900003f6e

; --------------------------------------------------------------------------------
; Manipulador de objeto.
soldado_da_abertura:
    jsr     restaura_posicao                        ; 372F4  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    jsr     ia_sorteia_temperamento                 ; 372FA  4eb900018c76  A cada 128 quadros troca +$3D.
    bclr.b  #$7, $d(a6)                             ; 37300  08ae0007000d
    tst.b   $79(a6)                                 ; 37306  4a2e0079  golpe_recebido
    beq.b   loc_37322                               ; 3730A  6716
    lea.l   $37ad2(pc), a0                          ; 3730C  41fa07c4  tabela_37AD2
    moveq   #$0, d0                                 ; 37310  7000
    move.b  $79(a6), d0                             ; 37312  102e0079  golpe_recebido
    subq.w  #$1, d0                                 ; 37316  5340
    add.w   d0, d0                                  ; 37318  d040
    add.w   d0, d0                                  ; 3731A  d040
    movea.l (a0, d0.w), a0                          ; 3731C  20700000
    jsr     (a0)                                    ; 37320  4e90
loc_37322:
    moveq   #$0, d6                                 ; 37322  7c00
    moveq   #$0, d7                                 ; 37324  7e00
    movea.w $38(a6), a4                             ; 37326  386e0038  registro_de_ia
    lea.l   $37ab2(pc), a0                          ; 3732A  41fa0786  tabela_37AB2
    moveq   #$0, d0                                 ; 3732E  7000
    move.b  $22(a6), d0                             ; 37330  102e0022  estado
    add.w   d0, d0                                  ; 37334  d040
    add.w   d0, d0                                  ; 37336  d040
    movea.l (a0, d0.w), a0                          ; 37338  20700000
    jmp     (a0)                                    ; 3733C  4ed0
loc_3733E:
    move.b  #$0, $22(a6)                            ; 3733E  1d7c00000022  estado
    lea.l   $37d32(pc), a0                          ; 37344  41fa09ec
    move.l  a0, $28(a6)                             ; 37348  2d480028  script
    andi.b  #$1, $23(a6)                            ; 3734C  022e00010023  passo_do_script
    move.b  #$1, $24(a6)                            ; 37352  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 37358  7000
    move.w  d0, $40(a6)                             ; 3735A  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 3735E  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 37362  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 37366  3d40004a  alvo_vel_z

; --------------------------------------------------------------------------------
sub_3736A:
    tst.w   $74(a6)                                 ; 3736A  4a6e0074  parametro_de_aparicao
    beq.b   loc_37396                               ; 3736E  6726
    cmpi.w  #$1000, $74(a6)                         ; 37370  0c6e10000074  parametro_de_aparicao
    bcs.b   loc_3738A                               ; 37376  6512
    move.w  $74(a6), d0                             ; 37378  302e0074  parametro_de_aparicao
    andi.w  #$f, d0                                 ; 3737C  0240000f
    cmp.w   $ed5a.w, d0                             ; 37380  b078ed5a  inimigos_vivos
    bcc.b   loc_37392                               ; 37384  640c
    bra.w   sub_377E0                               ; 37386  60000458
loc_3738A:
    subq.w  #$1, $74(a6)                            ; 3738A  536e0074  parametro_de_aparicao
    bra.w   sub_377E0                               ; 3738E  60000450
loc_37392:
    clr.w   $74(a6)                                 ; 37392  426e0074  parametro_de_aparicao
loc_37396:
    bsr.w   sub_37752                               ; 37396  610003ba
    tst.w   d3                                      ; 3739A  4a43
    bpl.w   sub_377E0                               ; 3739C  6a000442
    tst.b   $1(a4)                                  ; 373A0  4a2c0001
    bne.w   loc_373B2                               ; 373A4  6600000c
    jsr     ia_montaria_livre                       ; 373A8  4eb90000c924  Procura montaria sem dono mais proxima que o jogador.
    bcc.w   sub_377E0                               ; 373AE  64000430
loc_373B2:
    move.b  #$1, $22(a6)                            ; 373B2  1d7c00010022  estado
    clr.b   $23(a6)                                 ; 373B8  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 373BC  1d7c00010024  duracao_do_passo
    moveq   #$20, d0                                ; 373C2  7020
    move.w  d0, $42(a6)                             ; 373C4  3d400042  acel_x
    move.w  d0, $48(a6)                             ; 373C8  3d400048  acel_z

; --------------------------------------------------------------------------------
sub_373CC:
    bsr.w   sub_37752                               ; 373CC  61000384
    tst.w   d3                                      ; 373D0  4a43
    bpl.w   sub_377E0                               ; 373D2  6a00040c
    tst.b   $1(a4)                                  ; 373D6  4a2c0001
    bne.b   loc_37442                               ; 373DA  6666
    jsr     ia_montaria_livre                       ; 373DC  4eb90000c924  Procura montaria sem dono mais proxima que o jogador.
    bcc.w   loc_3733E                               ; 373E2  6400ff5a
    movea.l a3, a5                                  ; 373E6  2a4b
    moveq   #$0, d7                                 ; 373E8  7e00
    move.w  $2c(a5), d0                             ; 373EA  302d002c
    addq.w  #$4, d0                                 ; 373EE  5840
    sub.w   $2c(a6), d0                             ; 373F0  906e002c  x_base
    bcs.w   loc_37510                               ; 373F4  6500011a
    cmpi.w  #$8, d0                                 ; 373F8  0c400008
    bcc.w   loc_37510                               ; 373FC  64000112
    move.w  $30(a5), d0                             ; 37400  302d0030
    addq.w  #$2, d0                                 ; 37404  5440
    sub.w   $30(a6), d0                             ; 37406  906e0030  z_base
    bcs.w   loc_37510                               ; 3740A  65000104
    cmpi.w  #$4, d0                                 ; 3740E  0c400004
    bcc.w   loc_37510                               ; 37412  640000fc
    bset.b  #$2, $0(a5)                             ; 37416  08ed00020000
    move.b  $70(a6), $f0(a5)                        ; 3741C  1b6e007000f0  energia
    move.b  $3f(a6), $bf(a5)                        ; 37422  1b6e003f00bf  variante
    move.b  $b(a6), $8b(a5)                         ; 37428  1b6e000b008b  paleta
    clr.b   $7b(a6)                                 ; 3742E  422e007b  vulnerabilidade
    clr.w   $0(a6)                                  ; 37432  426e0000  flags
    jsr     libera_paleta                           ; 37436  4eb90000400e  Libera a linha de paleta do objeto.
    jmp     oculta_sprite                           ; 3743C  4ef900004400
loc_37442:
    cmpi.b  #$1, $24(a6)                            ; 37442  0c2e00010024  duracao_do_passo
    bne.w   sub_377E0                               ; 37448  66000396
    move.b  $8(a6), d0                              ; 3744C  102e0008  numero_do_slot
    lea.l   $c000.w, a5                             ; 37450  4bf8c000  objetos
    move.w  #$ffe0, d7                              ; 37454  3e3cffe0
    cmp.b   $ed5c.w, d0                             ; 37458  b038ed5c  vaga_p1_esquerda
    beq.w   loc_37510                               ; 3745C  670000b2
    move.w  #$20, d7                                ; 37460  3e3c0020
    cmp.b   $ed5d.w, d0                             ; 37464  b038ed5d  vaga_p1_direita
    beq.w   loc_37510                               ; 37468  670000a6
    lea.l   $c200.w, a5                             ; 3746C  4bf8c200  objeto_jogador2
    move.w  #$ffe0, d7                              ; 37470  3e3cffe0
    cmp.b   $ed5e.w, d0                             ; 37474  b038ed5e  vaga_p2_esquerda
    beq.w   loc_37510                               ; 37478  67000096
    move.w  #$20, d7                                ; 3747C  3e3c0020
    cmp.b   $ed5f.w, d0                             ; 37480  b038ed5f  vaga_p2_direita
    beq.w   loc_37510                               ; 37484  6700008a
    moveq   #$0, d7                                 ; 37488  7e00
    move.w  #$2, d0                                 ; 3748A  303c0002
    move.w  #$6, d3                                 ; 3748E  363c0006
    lea.l   $ed5c.w, a0                             ; 37492  41f8ed5c  vaga_p1_esquerda
    lea.l   $c200.w, a3                             ; 37496  47f8c200  objeto_jogador2
    lea.l   $c000.w, a5                             ; 3749A  4bf8c000  objetos
    cmpi.b  #$2, $1(a4)                             ; 3749E  0c2c00020001
    beq.b   loc_374BA                               ; 374A4  6714
    move.w  #$6, d0                                 ; 374A6  303c0006
    move.w  #$2, d3                                 ; 374AA  363c0002
    lea.l   $ed5e.w, a0                             ; 374AE  41f8ed5e  vaga_p2_esquerda
    lea.l   $c000.w, a3                             ; 374B2  47f8c000  objetos
    lea.l   $c200.w, a5                             ; 374B6  4bf8c200  objeto_jogador2
loc_374BA:
    tst.w   (a4, d0.w)                              ; 374BA  4a740000
    bmi.b   loc_374C8                               ; 374BE  6b08
    tst.b   (a0)+                                   ; 374C0  4a18
    beq.b   loc_37510                               ; 374C2  674c
    tst.b   (a0)+                                   ; 374C4  4a18
    beq.b   loc_37510                               ; 374C6  6748
loc_374C8:
    movea.l a3, a5                                  ; 374C8  2a4b
    move.w  $2c(a5), d1                             ; 374CA  322d002c
    sub.w   $2c(a6), d1                             ; 374CE  926e002c  x_base
    move.w  $30(a5), d2                             ; 374D2  342d0030
    sub.w   $30(a6), d2                             ; 374D6  946e0030  z_base
    move.l  (a4, d3.w), d0                          ; 374DA  20343000
    lea.l   $37aa2(pc), a1                          ; 374DE  43fa05c2
    moveq   #$0, d3                                 ; 374E2  7600
    move.b  $3d(a6), d3                             ; 374E4  162e003d  temperamento
    add.w   d3, d3                                  ; 374E8  d643
    add.b   $8(a6), d3                              ; 374EA  d62e0008  numero_do_slot
    andi.w  #$e, d3                                 ; 374EE  0243000e
    move.w  (a1, d3.w), d3                          ; 374F2  36313000
    sub.l   d0, d3                                  ; 374F6  9680
    bcs.b   loc_37564                               ; 374F8  656a
    neg.w   d1                                      ; 374FA  4441
    neg.w   d2                                      ; 374FC  4442
    cmpi.w  #$200, d3                               ; 374FE  0c430200
    bcc.b   loc_37564                               ; 37502  6460
    clr.w   $44(a6)                                 ; 37504  426e0044  alvo_vel_x
    clr.w   $4a(a6)                                 ; 37508  426e004a  alvo_vel_z
    bra.w   loc_37610                               ; 3750C  60000102
loc_37510:
    move.w  $2c(a5), d1                             ; 37510  322d002c
    add.w   d7, d1                                  ; 37514  d247
    sub.w   $2c(a6), d1                             ; 37516  926e002c  x_base
    move.w  $30(a5), d2                             ; 3751A  342d0030
    tst.w   d7                                      ; 3751E  4a47
    bne.b   loc_37524                               ; 37520  6602
    addq.w  #$1, d2                                 ; 37522  5242
loc_37524:
    sub.w   $30(a6), d2                             ; 37524  946e0030  z_base
    move.w  d2, d3                                  ; 37528  3602
    bpl.b   loc_3752E                               ; 3752A  6a02
    neg.w   d3                                      ; 3752C  4443
loc_3752E:
    cmpi.w  #$3, d3                                 ; 3752E  0c430003
    bcc.b   loc_37564                               ; 37532  6430
    tst.w   d7                                      ; 37534  4a47
    beq.b   loc_37564                               ; 37536  672c
    bpl.b   loc_37540                               ; 37538  6a06
    move.w  d1, d3                                  ; 3753A  3601
    bmi.b   loc_37564                               ; 3753C  6b26
    bra.b   loc_37546                               ; 3753E  6006
loc_37540:
    move.w  d1, d3                                  ; 37540  3601
    bpl.b   loc_37564                               ; 37542  6a20
    neg.w   d3                                      ; 37544  4443
loc_37546:
    cmpi.w  #$60, d3                                ; 37546  0c430060
    bcs.b   loc_37564                               ; 3754A  6518
    move.w  $ed32.w, d4                             ; 3754C  3838ed32  camera_x
    addi.w  #$a0, d4                                ; 37550  064400a0
    sub.w   $2c(a6), d4                             ; 37554  986e002c  x_base
    bpl.b   loc_3755C                               ; 37558  6a02
    neg.w   d4                                      ; 3755A  4444
loc_3755C:
    cmpi.w  #$80, d4                                ; 3755C  0c440080
    bcs.w   loc_376C8                               ; 37560  65000166
loc_37564:
    moveq   #$0, d6                                 ; 37564  7c00
    tst.w   d7                                      ; 37566  4a47
    bmi.b   loc_37570                               ; 37568  6b06
    bne.b   loc_3757C                               ; 3756A  6610
    tst.w   d1                                      ; 3756C  4a41
    bpl.b   loc_3757C                               ; 3756E  6a0c
loc_37570:
    bsr.b   sub_3758E                               ; 37570  611c
    tst.w   d0                                      ; 37572  4a40
    bmi.w   loc_376B2                               ; 37574  6b00013c
    bra.w   loc_37610                               ; 37578  60000096
loc_3757C:
    neg.w   d1                                      ; 3757C  4441
    bsr.b   sub_3758E                               ; 3757E  610e
    tst.w   d0                                      ; 37580  4a40
    bmi.w   loc_376B2                               ; 37582  6b00012e
    neg.w   $44(a6)                                 ; 37586  446e0044  alvo_vel_x
    bra.w   loc_37610                               ; 3758A  60000084

; --------------------------------------------------------------------------------
sub_3758E:
    tst.w   d1                                      ; 3758E  4a41
    bpl.b   loc_375C8                               ; 37590  6a36
    neg.w   d1                                      ; 37592  4441
    cmpi.w  #$10, d1                                ; 37594  0c410010
    bcc.b   loc_375A8                               ; 37598  640e
    tst.w   d7                                      ; 3759A  4a47
    beq.b   loc_375A8                               ; 3759C  670a
    tst.w   d2                                      ; 3759E  4a42
    beq.b   loc_375C8                               ; 375A0  6726
    bset.b  #$1, d6                                 ; 375A2  08c60001
    bra.b   loc_375CC                               ; 375A6  6024
loc_375A8:
    bset.b  #$1, d6                                 ; 375A8  08c60001
    move.w  d2, d3                                  ; 375AC  3602
    bpl.b   loc_375B2                               ; 375AE  6a02
    neg.w   d3                                      ; 375B0  4443
loc_375B2:
    tst.b   d7                                      ; 375B2  4a07
    beq.b   loc_375CC                               ; 375B4  6716
    cmpi.w  #$10, d3                                ; 375B6  0c430010
    bcs.b   loc_375C4                               ; 375BA  6508
    cmpi.w  #$80, d1                                ; 375BC  0c410080
    bcc.b   loc_3760C                               ; 375C0  644a
    bra.b   loc_375DC                               ; 375C2  6018
loc_375C4:
    neg.w   d2                                      ; 375C4  4442
    bra.b   loc_375D0                               ; 375C6  6008
loc_375C8:
    bset.b  #$0, d6                                 ; 375C8  08c60000
loc_375CC:
    tst.w   d2                                      ; 375CC  4a42
    beq.b   loc_375DC                               ; 375CE  670c
loc_375D0:
    bpl.b   loc_375D8                               ; 375D0  6a06
    bset.b  #$2, d6                                 ; 375D2  08c60002
    bra.b   loc_375DC                               ; 375D6  6004
loc_375D8:
    bset.b  #$3, d6                                 ; 375D8  08c60003
loc_375DC:
    lea.l   $198a4.l, a0                            ; 375DC  41f9000198a4
    andi.w  #$f, d6                                 ; 375E2  0246000f
    add.w   d6, d6                                  ; 375E6  dc46
    add.w   d6, d6                                  ; 375E8  dc46
    adda.w  d6, a0                                  ; 375EA  d0c6
    move.w  (a0)+, d0                               ; 375EC  3018
    move.w  (a0)+, d6                               ; 375EE  3c18
    btst.b  #$3, $0(a6)                             ; 375F0  082e00030000  flags
    bne.b   loc_37600                               ; 375F6  6608
    add.w   d0, d0                                  ; 375F8  d040
    add.w   d0, d0                                  ; 375FA  d040
    add.w   d6, d6                                  ; 375FC  dc46
    add.w   d6, d6                                  ; 375FE  dc46
loc_37600:
    move.w  d0, $44(a6)                             ; 37600  3d400044  alvo_vel_x
    move.w  d6, $4a(a6)                             ; 37604  3d46004a  alvo_vel_z
    moveq   #$0, d0                                 ; 37608  7000
    rts                                             ; 3760A  4e75
loc_3760C:
    moveq   #$ff, d0                                ; 3760C  70ff
    rts                                             ; 3760E  4e75
loc_37610:
    moveq   #$0, d1                                 ; 37610  7200
    move.w  $2c(a5), d0                             ; 37612  302d002c
    sub.w   $2c(a6), d0                             ; 37616  906e002c  x_base
    beq.b   loc_3763E                               ; 3761A  6722
    tst.w   d0                                      ; 3761C  4a40
    bpl.b   loc_37630                               ; 3761E  6a10
    bset.b  #$7, $c(a6)                             ; 37620  08ee0007000c  direcao(b7)/costas(b4)
    tst.w   $44(a6)                                 ; 37626  4a6e0044  alvo_vel_x
    bmi.b   loc_3763E                               ; 3762A  6b12
    moveq   #$1, d1                                 ; 3762C  7201
    bra.b   loc_3763E                               ; 3762E  600e
loc_37630:
    bclr.b  #$7, $c(a6)                             ; 37630  08ae0007000c  direcao(b7)/costas(b4)
    tst.w   $44(a6)                                 ; 37636  4a6e0044  alvo_vel_x
    bpl.b   loc_3763E                               ; 3763A  6a02
    moveq   #$1, d1                                 ; 3763C  7201
loc_3763E:
    bset.b  #$4, $c(a6)                             ; 3763E  08ee0004000c  direcao(b7)/costas(b4)
    move.w  $30(a5), d0                             ; 37644  302d0030
    addq.w  #$4, d0                                 ; 37648  5840
    sub.w   $30(a6), d0                             ; 3764A  906e0030  z_base
    bpl.b   loc_37656                               ; 3764E  6a06
    bclr.b  #$4, $c(a6)                             ; 37650  08ae0004000c  direcao(b7)/costas(b4)
loc_37656:
    btst.b  #$4, $c(a6)                             ; 37656  082e0004000c  direcao(b7)/costas(b4)
    beq.b   loc_37672                               ; 3765C  6714
    lea.l   $37ae2(pc), a0                          ; 3765E  41fa0482  script_37AE2
    tst.w   $4a(a6)                                 ; 37662  4a6e004a  alvo_vel_z
    bmi.b   loc_3766C                               ; 37666  6b04
    tst.w   d1                                      ; 37668  4a41
    beq.b   loc_37684                               ; 3766A  6718
loc_3766C:
    lea.l   $37b36(pc), a0                          ; 3766C  41fa04c8  script_37B36
    bra.b   loc_37684                               ; 37670  6012
loc_37672:
    lea.l   $37b8a(pc), a0                          ; 37672  41fa0516  script_37B8A
    tst.w   $4a(a6)                                 ; 37676  4a6e004a  alvo_vel_z
    bpl.b   loc_37680                               ; 3767A  6a04
    tst.w   d1                                      ; 3767C  4a41
    beq.b   loc_37684                               ; 3767E  6704
loc_37680:
    lea.l   $37bde(pc), a0                          ; 37680  41fa055c  script_37BDE
loc_37684:
    cmp.b   $25(a6), d1                             ; 37684  b22e0025
    beq.b   loc_37692                               ; 37688  6708
    neg.b   $23(a6)                                 ; 3768A  442e0023  passo_do_script
    addq.b  #$5, $23(a6)                            ; 3768E  5a2e0023  passo_do_script
loc_37692:
    move.b  d1, $25(a6)                             ; 37692  1d410025
    move.l  a0, $28(a6)                             ; 37696  2d480028  script
    tst.w   $44(a6)                                 ; 3769A  4a6e0044  alvo_vel_x
    bne.w   sub_377E0                               ; 3769E  66000140
    tst.w   $4a(a6)                                 ; 376A2  4a6e004a  alvo_vel_z
    bne.w   sub_377E0                               ; 376A6  66000138
    addq.b  #$1, $24(a6)                            ; 376AA  522e0024  duracao_do_passo
    bra.w   sub_377E0                               ; 376AE  60000130
loc_376B2:
    clr.b   $3c(a6)                                 ; 376B2  422e003c
    move.w  #$40, d0                                ; 376B6  303c0040
    neg.w   d7                                      ; 376BA  4447
    move.w  #$300, $44(a6)                          ; 376BC  3d7c03000044  alvo_vel_x
    lea.l   $37c32(pc), a0                          ; 376C2  41fa056e  script_37C32
    bra.b   loc_376DC                               ; 376C6  6014
loc_376C8:
    move.b  #$1, $3c(a6)                            ; 376C8  1d7c0001003c
    move.w  #$ffa0, d0                              ; 376CE  303cffa0
    move.w  #$400, $44(a6)                          ; 376D2  3d7c04000044  alvo_vel_x
    lea.l   $37c86(pc), a0                          ; 376D8  41fa05ac  script_37C86
loc_376DC:
    move.l  a0, $28(a6)                             ; 376DC  2d480028  script
    bclr.b  #$7, $c(a6)                             ; 376E0  08ae0007000c  direcao(b7)/costas(b4)
    move.w  #$80, $42(a6)                           ; 376E6  3d7c00800042  acel_x
    tst.w   d7                                      ; 376EC  4a47
    bmi.b   loc_376FC                               ; 376EE  6b0c
    bset.b  #$7, $c(a6)                             ; 376F0  08ee0007000c  direcao(b7)/costas(b4)
    neg.w   $44(a6)                                 ; 376F6  446e0044  alvo_vel_x
    neg.w   d0                                      ; 376FA  4440
loc_376FC:
    add.w   $2c(a5), d0                             ; 376FC  d06d002c
    move.w  d0, $3a(a6)                             ; 37700  3d40003a
    move.b  #$2, $22(a6)                            ; 37704  1d7c00020022  estado
    moveq   #$0, d0                                 ; 3770A  7000
    move.w  d0, $46(a6)                             ; 3770C  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 37710  3d40004a  alvo_vel_z
    move.b  d0, $23(a6)                             ; 37714  1d400023  passo_do_script
    move.b  #$1, $24(a6)                            ; 37718  1d7c00010024  duracao_do_passo

; --------------------------------------------------------------------------------
sub_3771E:
    move.w  $3a(a6), d0                             ; 3771E  302e003a
    sub.w   $2c(a6), d0                             ; 37722  906e002c  x_base
    tst.w   $44(a6)                                 ; 37726  4a6e0044  alvo_vel_x
    bmi.b   loc_37732                               ; 3772A  6b06
    tst.w   d0                                      ; 3772C  4a40
    bpl.b   loc_37736                               ; 3772E  6a06
    bra.b   loc_37746                               ; 37730  6014
loc_37732:
    tst.w   d0                                      ; 37732  4a40
    bpl.b   loc_37746                               ; 37734  6a10
loc_37736:
    move.b  $58(a6), d0                             ; 37736  102e0058  colisao
    andi.w  #$c0, d0                                ; 3773A  024000c0
    beq.w   sub_377E0                               ; 3773E  670000a0
    bra.w   sub_377E0                               ; 37742  6000009c
loc_37746:
    tst.b   $3c(a6)                                 ; 37746  4a2e003c
    bne.w   sub_377E0                               ; 3774A  66000094
    bra.w   loc_373B2                               ; 3774E  6000fc62

; --------------------------------------------------------------------------------
sub_37752:
    moveq   #$ff, d3                                ; 37752  76ff
    rts                                             ; 37754  4e75

; --------------------------------------------------------------------------------
sub_37756:
    moveq   #$93, d0                                ; 37756  7093
    tst.b   $7b(a6)                                 ; 37758  4a2e007b  vulnerabilidade
    bne.b   sub_3776A                               ; 3775C  660c
    move.b  #$6, $22(a6)                            ; 3775E  1d7c00060022  estado
    lea.l   $37cda(pc), a0                          ; 37764  41fa0574  script_37CDA
    bra.b   loc_3777C                               ; 37768  6012

; --------------------------------------------------------------------------------
sub_3776A:
    moveq   #$93, d0                                ; 3776A  7093
    move.b  #$2, $79(a6)                            ; 3776C  1d7c00020079  golpe_recebido
    move.b  #$7, $22(a6)                            ; 37772  1d7c00070022  estado
    lea.l   $37d0a(pc), a0                          ; 37778  41fa0590  script_37D0A
loc_3777C:
    move.b  $79(a6), $7b(a6)                        ; 3777C  1d6e0079007b  golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                 ; 37782  422e0079  golpe_recebido
    move.l  a0, $28(a6)                             ; 37786  2d480028  script
    jsr     toca_som                                ; 3778A  4eb900003616  Poe o comando D0 na fila $EC40.
    clr.b   $23(a6)                                 ; 37790  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 37794  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 3779A  7000
    move.w  d0, $40(a6)                             ; 3779C  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 377A0  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 377A4  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 377A8  3d40004a  alvo_vel_z
    move.b  $7a(a6), d0                             ; 377AC  102e007a
    jmp     desconta_energia                        ; 377B0  4ef90000c726

; --------------------------------------------------------------------------------
sub_377B6:
    cmpi.b  #$1, $23(a6)                            ; 377B6  0c2e00010023  passo_do_script
    bne.b   sub_377E0                               ; 377BC  6622
    cmpi.b  #$1, $24(a6)                            ; 377BE  0c2e00010024  duracao_do_passo
    bne.b   sub_377E0                               ; 377C4  661a
    bsr.w   sub_37822                               ; 377C6  6100005a

; --------------------------------------------------------------------------------
sub_377CA:
    tst.b   $23(a6)                                 ; 377CA  4a2e0023  passo_do_script
    bne.b   sub_377E0                               ; 377CE  6610
    cmpi.b  #$2, $24(a6)                            ; 377D0  0c2e00020024  duracao_do_passo
    bne.b   sub_377E0                               ; 377D6  6608
    clr.b   $7b(a6)                                 ; 377D8  422e007b  vulnerabilidade
    bra.w   loc_3733E                               ; 377DC  6000fb60

; --------------------------------------------------------------------------------
sub_377E0:
    jsr     acelera_x                               ; 377E0  4eb9000045c4  Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z                               ; 377E6  4eb9000045d8  Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade                               ; 377EC  4eb900004626  Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao                         ; 377F2  4eb90000458e  Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     colisao_cenario                         ; 377F8  4eb90000c42c  Compara com o mapa de alturas.
    jsr     ia_distancias                           ; 377FE  4eb90000ca6e  Distancia ao quadrado ate cada jogador e escolha do alvo.
    jsr     ia_montaria_livre                       ; 37804  4eb90000c924  Procura montaria sem dono mais proxima que o jogador.
    jsr     script_com_caixa_salvando               ; 3780A  4eb90000bd54  Salva a posicao base e cai em $BD66.
    jsr     toca_som_do_golpe                       ; 37810  4eb90000a938  Toca +$3E no segundo passo do script.
    jsr     sub_0ADB2                               ; 37816  4eb90000adb2
    jmp     desenha_base_centro                     ; 3781C  4ef9000041fa

; --------------------------------------------------------------------------------
sub_37822:
    lea.l   $80(a6), a5                             ; 37822  4bee0080  objeto_acoplado
    exg.l   a5, a6                                  ; 37826  cb4e
    move.w  #$8000, $0(a6)                          ; 37828  3d7c80000000  flags
    lea.l   $3788a(pc), a0                          ; 3782E  41fa005a  cabeca_cortada
    move.l  a0, $2(a6)                              ; 37832  2d480002  manipulador
    move.b  #$3, $d(a6)                             ; 37836  1d7c0003000d
    move.b  #$2, $9(a6)                             ; 3783C  1d7c00020009  ordem_de_desenho
    move.b  #$83, $b(a6)                            ; 37842  1d7c0083000b  paleta
    move.b  #$40, $e(a6)                            ; 37848  1d7c0040000e
    movea.w a5, a4                                  ; 3784E  384d
    move.w  #$0, d0                                 ; 37850  303c0000
    move.w  #$140, d1                               ; 37854  323c0140
    move.w  $10(a4), d2                             ; 37858  342c0010
    addi.w  #$c, d2                                 ; 3785C  0642000c
    move.w  $14(a4), d3                             ; 37860  362c0014
    move.w  $18(a4), d4                             ; 37864  382c0018
    subi.w  #$33, d4                                ; 37868  04440033
    jsr     sub_0799A                               ; 3786C  4eb90000799a
    move.w  $64(a6), d2                             ; 37872  342e0064  espera
    sub.w   $2c(a6), d2                             ; 37876  946e002c  x_base
    asl.w   #$3, d2                                 ; 3787A  e742
    move.w  d2, $40(a6)                             ; 3787C  3d420040  vel_x
    jsr     aloca_paleta                            ; 37880  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    exg.l   a5, a6                                  ; 37886  cb4e
    rts                                             ; 37888  4e75

; --------------------------------------------------------------------------------
; Manipulador de objeto.
cabeca_cortada:
    move.w  #$464, $6(a6)                           ; 3788A  3d7c04640006  quadro
    subq.b  #$3, $e(a6)                             ; 37890  572e000e
    bpl.b   loc_378C6                               ; 37894  6a30
    clr.b   $e(a6)                                  ; 37896  422e000e
    tas.b   $46(a6)                                 ; 3789A  4aee0046  vel_z
    bne.b   loc_378A4                               ; 3789E  6604
    bsr.b   sub_37900                               ; 378A0  615e
    bra.b   loc_378D4                               ; 378A2  6030
loc_378A4:
    addq.w  #$1, $48(a6)                            ; 378A4  526e0048  acel_z
    cmpi.w  #$32, $48(a6)                           ; 378A8  0c6e00320048  acel_z
    bcs.b   loc_378D4                               ; 378AE  6524
    bne.b   loc_378B6                               ; 378B0  6604
    bsr.w   sub_3798E                               ; 378B2  610000da
loc_378B6:
    cmpi.w  #$aa, $48(a6)                           ; 378B6  0c6e00aa0048  acel_z
    bcs.b   loc_378D4                               ; 378BC  6516
    move.b  #$ff, $ec2c.w                           ; 378BE  11fc00ffec2c
    bra.b   loc_378D4                               ; 378C4  600e
loc_378C6:
    cmpi.b  #$20, $e(a6)                            ; 378C6  0c2e0020000e
    bcs.b   loc_378D4                               ; 378CC  6506
    move.w  #$465, $6(a6)                           ; 378CE  3d7c04650006  quadro
loc_378D4:
    cmpi.b  #$3c, $e(a6)                            ; 378D4  0c2e003c000e
    beq.b   loc_378FA                               ; 378DA  671e
    move.w  #$4, d0                                 ; 378DC  303c0004
    move.w  #$ff84, d2                              ; 378E0  343cff84
    move.w  #$0, d3                                 ; 378E4  363c0000
    move.w  $6e(a6), d4                             ; 378E8  382e006e
    jsr     sub_0796C                               ; 378EC  4eb90000796c
    beq.b   loc_378FA                               ; 378F2  6706
    jmp     oculta_sprite                           ; 378F4  4ef900004400
loc_378FA:
    jmp     desenha_centro                          ; 378FA  4ef9000042c6

; --------------------------------------------------------------------------------
sub_37900:
    lea.l   $80(a6), a5                             ; 37900  4bee0080  objeto_acoplado
    exg.l   a5, a6                                  ; 37904  cb4e
    lea.l   $37a70(pc), a2                          ; 37906  45fa0168
    moveq   #$5, d7                                 ; 3790A  7e05
loc_3790C:
    move.w  #$8000, $0(a6)                          ; 3790C  3d7c80000000  flags
    lea.l   $3796e(pc), a0                          ; 37912  41fa005a  sangue_da_abertura
    move.l  a0, $2(a6)                              ; 37916  2d480002  manipulador
    move.b  #$2, $d(a6)                             ; 3791A  1d7c0002000d
    move.b  #$2, $9(a6)                             ; 37920  1d7c00020009  ordem_de_desenho
    move.b  #$85, $b(a6)                            ; 37926  1d7c0085000b  paleta
    move.w  #$433, $6(a6)                           ; 3792C  3d7c04330006  quadro
    move.w  (a2)+, $10(a6)                          ; 37932  3d5a0010  x
    move.w  #$1078, $14(a6)                         ; 37936  3d7c10780014  z
    move.w  (a2)+, $18(a6)                          ; 3793C  3d5a0018  y
    move.b  (a2)+, $24(a6)                          ; 37940  1d5a0024  duracao_do_passo
    move.b  (a2)+, $23(a6)                          ; 37944  1d5a0023  passo_do_script
    move.b  #$20, $e(a6)                            ; 37948  1d7c0020000e
    btst.b  #$0, $8(a6)                             ; 3794E  082e00000008  numero_do_slot
    beq.b   loc_3795C                               ; 37954  6706
    bset.b  #$1, $0(a6)                             ; 37956  08ee00010000  flags
loc_3795C:
    jsr     aloca_paleta                            ; 3795C  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    lea.l   $80(a6), a6                             ; 37962  4dee0080  objeto_acoplado
    dbra    d7, loc_3790C                           ; 37966  51cfffa4
    exg.l   a5, a6                                  ; 3796A  cb4e
    rts                                             ; 3796C  4e75

; --------------------------------------------------------------------------------
; Manipulador de objeto.
sangue_da_abertura:
    tst.b   $24(a6)                                 ; 3796E  4a2e0024  duracao_do_passo
    beq.b   loc_3797A                               ; 37972  6706
    subq.b  #$1, $24(a6)                            ; 37974  532e0024  duracao_do_passo
    rts                                             ; 37978  4e75
loc_3797A:
    move.b  $e(a6), d0                              ; 3797A  102e000e
    cmp.b   $23(a6), d0                             ; 3797E  b02e0023  passo_do_script
    beq.b   loc_37988                               ; 37982  6704
    subq.b  #$4, $e(a6)                             ; 37984  592e000e
loc_37988:
    jmp     desenha_centro                          ; 37988  4ef9000042c6

; --------------------------------------------------------------------------------
sub_3798E:
    lea.l   $37a20(pc), a0                          ; 3798E  41fa0090
    lea.l   $110c66.l, a1                           ; 37992  43f900110c66
    moveq   #$3, d7                                 ; 37998  7e03
loc_3799A:
    moveq   #$9, d6                                 ; 3799A  7c09
loc_3799C:
    move.w  (a0)+, d0                               ; 3799C  3018
    addi.w  #$84cc, d0                              ; 3799E  064084cc
    move.w  d0, (a1)+                               ; 379A2  32c0
    dbra    d6, loc_3799C                           ; 379A4  51cefff6
    lea.l   $6c(a1), a1                             ; 379A8  43e9006c
    dbra    d7, loc_3799A                           ; 379AC  51cfffec
    lea.l   $110cb4.l, a1                           ; 379B0  43f900110cb4
loc_379B6:
    move.w  #$83b8, d0                              ; 379B6  303c83b8
    moveq   #$1, d7                                 ; 379BA  7e01
loc_379BC:
    moveq   #$d, d6                                 ; 379BC  7c0d
loc_379BE:
    move.w  d0, (a1)+                               ; 379BE  32c0
    addq.w  #$1, d0                                 ; 379C0  5240
    dbra    d6, loc_379BE                           ; 379C2  51cefffa
    lea.l   $64(a1), a1                             ; 379C6  43e90064
    dbra    d7, loc_379BC                           ; 379CA  51cffff0
    rts                                             ; 379CE  4e75

; --------------------------------------------------------------------------------
sub_379D0:
    lea.l   $11054a.l, a1                           ; 379D0  43f90011054a
    bra.b   loc_379B6                               ; 379D6  60de
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 379D8
    dc.w    $4E71,$4E71,$4E71,$4E71,$FFFF,$0F00,$0F77,$0F99; 379E8
    dc.w    $0FBB,$0FDD,$0FEE,$0FFF,$100F,$000E,$000D,$000C; 379F8
    dc.w    $000B,$000A,$0009,$0008,$0007,$0006,$0005,$0004; 37A08
    dc.w    $7FFF,$7FFF,$7FFF,$7FFF,$0000,$0001,$0002,$0003; 37A18
    dc.w    $0004,$0005,$0006,$0007,$0008,$0009,$000A,$000B; 37A28
    dc.w    $000C,$000D,$000E,$000F,$0010,$0011,$0012,$0013; 37A38
    dc.w    $0014,$0015,$0016,$0017,$0018,$0019,$001A,$001B; 37A48
    dc.w    $001C,$001D,$001E,$001F,$0020,$0021,$0022,$0023; 37A58
    dc.w    $0024,$0025,$0024,$0026,$1570,$1290,$000C,$1568; 37A68
    dc.w    $12A8,$0100,$1540,$12D0,$0410,$1568,$12E0,$061C; 37A78
    dc.w    $1550,$12F8,$0814,$1518,$1300,$0A04,$1490,$15D0; 37A88
    dc.w    $1078,$0000,$0003,$72B2,$FFFF,$5100,$3100,$4100; 37A98
    dc.w    $2100,$1900,$3900,$2900,$4900               ; 37AA8

tabela_37AB2:            ; 37AB2
    dc.l    sub_3736A                                   ; [00] $3736A
    dc.l    sub_373CC                                   ; [01] $373CC
    dc.l    sub_3771E                                   ; [02] $3771E
    dc.l    sub_377E0                                   ; [03] $377E0
    dc.l    sub_377E0                                   ; [04] $377E0
    dc.l    sub_377E0                                   ; [05] $377E0
    dc.l    sub_377CA                                   ; [06] $377CA
    dc.l    sub_377B6                                   ; [07] $377B6

tabela_37AD2:            ; 37AD2
    dc.l    sub_37756                                   ; [00] $37756
    dc.l    sub_3776A                                   ; [01] $3776A
    dc.w    $0000,$00FF,$0000,$0000                     ; 37ADA

script_37AE2:                    ; 37AE2  script de 12 bytes por passo, 6 passos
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
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 37B2C

script_37B36:                    ; 37B36  script de 12 bytes por passo, 6 passos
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
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 37B80

script_37B8A:                    ; 37B8A  script de 12 bytes por passo, 6 passos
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
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 37BD4

script_37BDE:                    ; 37BDE  script de 12 bytes por passo, 6 passos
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
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 37C28

script_37C32:                    ; 37C32  script de 12 bytes por passo, 6 passos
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
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 37C7C

script_37C86:                    ; 37C86  script de 12 bytes por passo, 6 passos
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
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 37CD0

script_37CDA:                    ; 37CDA  script de 12 bytes por passo, 3 passos
    dc.w    3
    ; dur  60  flags 1  dx    5  dy    0  quadro  151   caixa [-15, 5, -50, 0]
    ; dur   6  flags 1  dx   -1  dy    0  quadro  149   caixa [-9, 11, -50, 0]
    ; dur  16  flags 1  dx   -3  dy    0  quadro  150   caixa [-7, 13, -50, 0]
    dc.b    $3C,$01,$00,$05,$00,$00,$F1,$05,$CE,$00,$00,$97
    dc.b    $06,$01,$FF,$FF,$00,$00,$F7,$0B,$CE,$00,$00,$95
    dc.b    $10,$01,$FF,$FD,$00,$00,$F9,$0D,$CE,$00,$00,$96
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 37D00

script_37D0A:                    ; 37D0A  script de 12 bytes por passo, 3 passos
    dc.w    3
    ; dur 255  flags 1  dx   -3  dy    0  quadro 1126   caixa [-7, 13, -50, 0]
    ; dur   4  flags 1  dx   -3  dy    0  quadro  150   caixa [-7, 13, -50, 0]
    ; dur 255  flags 1  dx   -3  dy    0  quadro 1126   caixa [-7, 13, -50, 0]
    dc.b    $FF,$01,$FF,$FD,$00,$00,$F9,$0D,$CE,$00,$04,$66
    dc.b    $04,$01,$FF,$FD,$00,$00,$F9,$0D,$CE,$00,$00,$96
    dc.b    $FF,$01,$FF,$FD,$00,$00,$F9,$0D,$CE,$00,$04,$66
    dc.w    $FFFF,$4E71,$4E71                           ; 37D30
