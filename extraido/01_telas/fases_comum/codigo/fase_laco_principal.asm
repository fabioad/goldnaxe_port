; ====================================================================================================
; Golden Axe (Sega System 16B) - Fase: preparacao e laco principal
; ROM do 68000: $00F56 a $01805
; A6 = objeto em execucao; campos e variaveis identificados aparecem nos comentarios.
; ====================================================================================================

; --------------------------------------------------------------------------------
; Prepara a fase $ED4A e entra no laco principal.
tela_fase:
    lea.l   $ff00.w, a7                             ; 00F56  4ff8ff00
    move.w  #$2300, sr                              ; 00F5A  46fc2300
    bclr.b  #$5, $ec18.w                            ; 00F5E  08b80005ec18  controle_de_video
    moveq   #$0, d0                                 ; 00F64  7000
    jsr     espera_quadro                           ; 00F66  4eb900003c90  Espera a interrupcao de quadro.
    tst.b   $ed4a.w                                 ; 00F6C  4a38ed4a  fase
    beq.b   loc_00F78                               ; 00F70  6706
    bclr.b  #$6, $ec26.w                            ; 00F72  08b80006ec26
loc_00F78:
    btst.b  #$0, $ec26.w                            ; 00F78  08380000ec26
    bne.b   loc_00F96                               ; 00F7E  6616
    move.b  #$14, d0                                ; 00F80  103c0014
    btst.b  #$0, $ed4a.w                            ; 00F84  08380000ed4a  fase
    beq.b   loc_00F90                               ; 00F8A  6704
    move.b  #$15, d0                                ; 00F8C  103c0015
loc_00F90:
    move.b  d0, $c43035.l                           ; 00F90  13c000c43035
loc_00F96:
    bsr.w   sub_00A78                               ; 00F96  6100fae0
    jsr     sub_03962                               ; 00F9A  4eb900003962
    jsr     sub_0399E                               ; 00FA0  4eb90000399e
    jsr     sub_039B2                               ; 00FA6  4eb9000039b2
    jsr     sub_03C64                               ; 00FAC  4eb900003c64
    jsr     sub_03F48                               ; 00FB2  4eb900003f48
    jsr     sub_039E4                               ; 00FB8  4eb9000039e4
    jsr     sub_03A0A                               ; 00FBE  4eb900003a0a
    bsr.w   sub_01C4C                               ; 00FC4  61000c86
    btst.b  #$6, $ec26.w                            ; 00FC8  08380006ec26
    beq.b   loc_00FD6                               ; 00FCE  6706
    move.w  #$1040, $ed32.w                         ; 00FD0  31fc1040ed32  camera_x
loc_00FD6:
    jsr     camera                                  ; 00FD6  4eb90000bf42  Rolagem e trechos travados.
    jsr     carrega_cenario                         ; 00FDC  4eb900001fce  Descomprime as duas camadas (0x3000 palavras cada) e o mapa de alturas.
    bclr.b  #$4, $ec28.w                            ; 00FE2  08b80004ec28
    beq.b   loc_00FF8                               ; 00FE8  670e
    cmpi.b  #$5, $ed4a.w                            ; 00FEA  0c380005ed4a  fase
    bcc.b   loc_00FF8                               ; 00FF0  6406
    bset.b  #$3, $ec28.w                            ; 00FF2  08f80003ec28
loc_00FF8:
    bclr.b  #$4, $ec29.w                            ; 00FF8  08b80004ec29
    beq.b   loc_0100E                               ; 00FFE  670e
    cmpi.b  #$5, $ed4a.w                            ; 01000  0c380005ed4a  fase
    bcc.b   loc_0100E                               ; 01006  6406
    bset.b  #$3, $ec29.w                            ; 01008  08f80003ec29
loc_0100E:
    lea.l   $c000.w, a6                             ; 0100E  4df8c000  objetos
    move.b  #$12, $b(a6)                            ; 01012  1d7c0012000b  paleta
    jsr     aloca_paleta                            ; 01018  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    move.b  #$1, $b(a6)                             ; 0101E  1d7c0001000b  paleta
    jsr     aloca_paleta                            ; 01024  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    btst.b  #$0, $ec28.w                            ; 0102A  08380000ec28
    beq.b   loc_01038                               ; 01030  6706
    jsr     cria_jogador_1                          ; 01032  4eb90000a700
loc_01038:
    btst.b  #$0, $ec29.w                            ; 01038  08380000ec29
    beq.b   loc_01046                               ; 0103E  6706
    jsr     cria_jogador_2                          ; 01040  4eb90000a738
loc_01046:
    clr.b   $e038.w                                 ; 01046  4238e038
    clr.b   $e0b8.w                                 ; 0104A  4238e0b8
    btst.b  #$1, $ec28.w                            ; 0104E  08380001ec28
    beq.b   loc_0105C                               ; 01054  6706
    jsr     sub_025FC                               ; 01056  4eb9000025fc
loc_0105C:
    btst.b  #$1, $ec29.w                            ; 0105C  08380001ec29
    beq.b   loc_0106A                               ; 01062  6706
    jsr     sub_025E4                               ; 01064  4eb9000025e4
loc_0106A:
    jsr     sub_0B014                               ; 0106A  4eb90000b014
    jsr     camera                                  ; 01070  4eb90000bf42  Rolagem e trechos travados.
    jsr     aparicao_le_tabela                      ; 01076  4eb90000c274  Cria objetos cujo X de camera ja foi atingido.
    jsr     laco_dos_objetos                        ; 0107C  4eb900003cc8  64 objetos de $80 bytes em $C000 e 16 de $40 em $E100.
    lea.l   $140000.l, a0                           ; 01082  41f900140000
    move.w  #$ff, $8(a0)                            ; 01088  317c00ff0008
    move.w  #$ff, $a(a0)                            ; 0108E  317c00ff000a
    move.w  #$100f, $c(a0)                          ; 01094  317c100f000c
    jsr     ciclos_de_paleta                        ; 0109A  4eb900037d36  Tres ciclos por fase, indice em $67E90.
    bsr.w   transicao_preenche                      ; 010A0  6100090a  Cobre a tela com o tile 1 na camada de texto.
    bset.b  #$5, $ec18.w                            ; 010A4  08f80005ec18  controle_de_video
    moveq   #$0, d0                                 ; 010AA  7000
    jsr     espera_quadro                           ; 010AC  4eb900003c90  Espera a interrupcao de quadro.
    btst.b  #$0, $ec26.w                            ; 010B2  08380000ec26
    bne.b   loc_010CE                               ; 010B8  6614
    lea.l   $2a30(pc), a0                           ; 010BA  41fa1974
    moveq   #$0, d0                                 ; 010BE  7000
    move.b  $ed4a.w, d0                             ; 010C0  1038ed4a  fase
    move.b  (a0, d0.w), d0                          ; 010C4  10300000
    jsr     toca_som                                ; 010C8  4eb900003616  Poe o comando D0 na fila $EC40.
loc_010CE:
    bsr.w   transicao_abre                          ; 010CE  61000938  Abre a janela retangular.
    jsr     sub_0C736                               ; 010D2  4eb90000c736
    move.w  #$60, $eca6.w                           ; 010D8  31fc0060eca6
    btst.b  #$0, $ec26.w                            ; 010DE  08380000ec26
    beq.b   loc_010FA                               ; 010E4  6714
    cmpi.b  #$2, $eccd.w                            ; 010E6  0c380002eccd  numero_da_demo
    bcc.b   loc_010FA                               ; 010EC  640c
    jsr     sub_01F1A                               ; 010EE  4eb900001f1a
    jsr     sub_379D0                               ; 010F4  4eb9000379d0
loc_010FA:
    move.w  #$40, $ec9c.w                           ; 010FA  31fc0040ec9c
    moveq   #$0, d0                                 ; 01100  7000
    move.w  d0, $ec2a.w                             ; 01102  31c0ec2a  contador_de_quadros
    move.w  d0, $ec2c.w                             ; 01106  31c0ec2c
    move.b  #$ff, $ecca.w                           ; 0110A  11fc00ffecca
    clr.b   $eccb.w                                 ; 01110  4238eccb
    clr.b   $eccc.w                                 ; 01114  4238eccc
    clr.b   $ecc9.w                                 ; 01118  4238ecc9  magia_pedida
    clr.w   $ec9a.w                                 ; 0111C  4278ec9a
    bsr.w   sub_01C90                               ; 01120  61000b6e
loc_01124:
    lea.l   $140000.l, a0                           ; 01124  41f900140000
    move.w  $ec2a.w, d0                             ; 0112A  3038ec2a  contador_de_quadros
    ror.w   #$2, d0                                 ; 0112E  e458
    andi.w  #$7, d0                                 ; 01130  02400007
    cmpi.w  #$5, d0                                 ; 01134  0c400005
    bcs.b   loc_01140                               ; 01138  6506
    neg.w   d0                                      ; 0113A  4440
    andi.w  #$3, d0                                 ; 0113C  02400003
loc_01140:
    addi.w  #$b, d0                                 ; 01140  0640000b
    move.w  d0, d1                                  ; 01144  3200
    lsl.w   #$8, d1                                 ; 01146  e149
    move.w  d1, $8(a0)                              ; 01148  31410008
    move.w  d1, $a(a0)                              ; 0114C  3141000a
    move.w  #$fff, $c(a0)                           ; 01150  317c0fff000c
    move.w  d0, $2c(a0)                             ; 01156  3140002c
    lea.l   $140050.l, a0                           ; 0115A  41f900140050
    lea.l   $2dcc(pc), a1                           ; 01160  43fa1c6a
    moveq   #$0, d0                                 ; 01164  7000
    move.b  $e037.w, d0                             ; 01166  1038e037
    lsl.w   #$4, d0                                 ; 0116A  e948
    adda.w  d0, a1                                  ; 0116C  d2c0
    move.l  (a1)+, (a0)+                            ; 0116E  20d9
    move.l  (a1)+, (a0)+                            ; 01170  20d9
    move.l  (a1)+, (a0)+                            ; 01172  20d9
    move.l  (a1)+, (a0)+                            ; 01174  20d9
    lea.l   $140060.l, a0                           ; 01176  41f900140060
    lea.l   $2dcc(pc), a1                           ; 0117C  43fa1c4e
    moveq   #$0, d0                                 ; 01180  7000
    move.b  $e0b7.w, d0                             ; 01182  1038e0b7
    lsl.w   #$4, d0                                 ; 01186  e948
    adda.w  d0, a1                                  ; 01188  d2c0
    move.l  (a1)+, (a0)+                            ; 0118A  20d9
    move.l  (a1)+, (a0)+                            ; 0118C  20d9
    move.l  (a1)+, (a0)+                            ; 0118E  20d9
    move.l  (a1)+, (a0)+                            ; 01190  20d9
    btst.b  #$6, $ec26.w                            ; 01192  08380006ec26
    bne.b   loc_011A4                               ; 01198  660a
    moveq   #$ff, d0                                ; 0119A  70ff
    move.l  d0, (a0)+                               ; 0119C  20c0
    move.l  d0, (a0)+                               ; 0119E  20c0
    move.l  d0, (a0)+                               ; 011A0  20c0
    move.l  d0, (a0)+                               ; 011A2  20c0
loc_011A4:
    btst.b  #$0, $ec26.w                            ; 011A4  08380000ec26
    beq.b   loc_011BA                               ; 011AA  670e
    cmpi.b  #$2, $eccd.w                            ; 011AC  0c380002eccd  numero_da_demo
    bcc.b   loc_011BA                               ; 011B2  6406
    jsr     sub_3724E                               ; 011B4  4eb90003724e
loc_011BA:
    bsr.w   sub_01B9C                               ; 011BA  610009e0
    cmpi.b  #$2, $ecc0.w                            ; 011BE  0c380002ecc0  bonus_dos_gnomos
    bcs.b   loc_011D2                               ; 011C4  650c
    cmpi.b  #$ff, $ecc0.w                           ; 011C6  0c38ffffecc0  bonus_dos_gnomos
    beq.b   loc_011D2                               ; 011CC  6704
    addq.b  #$1, $ecc0.w                            ; 011CE  5238ecc0  bonus_dos_gnomos
loc_011D2:
    bsr.w   sub_01CCC                               ; 011D2  61000af8
    tst.b   $eccc.w                                 ; 011D6  4a38eccc
    bne.b   loc_011E2                               ; 011DA  6606
    jsr     sub_0C736                               ; 011DC  4eb90000c736
loc_011E2:
    tst.b   $ecc0.w                                 ; 011E2  4a38ecc0  bonus_dos_gnomos
    beq.b   loc_011F2                               ; 011E6  670a
    move.w  #$60, $eca6.w                           ; 011E8  31fc0060eca6
    bra.w   loc_01222                               ; 011EE  60000032
loc_011F2:
    btst.b  #$7, $ec1b.w                            ; 011F2  08380007ec1b
    bne.b   loc_01210                               ; 011F8  6616
    lea.l   $110272.l, a0                           ; 011FA  41f900110272
    move.w  $eca6.w, d0                             ; 01200  3038eca6
    bsr.w   sub_01B7C                               ; 01204  61000976
    lea.l   $2a56(pc), a0                           ; 01208  41fa184c
    bsr.w   imprime_texto                           ; 0120C  61000d9c  Texto: offset.w, atributo.w, caracteres; 0 = nova linha, $FF = fim.
loc_01210:
    tst.w   $eca6.w                                 ; 01210  4a78eca6
    bne.b   loc_01222                               ; 01214  660c
    jsr     aparicao_reforco                        ; 01216  4eb90000c20e  Dois esqueletos nos lados da tela.
    move.w  #$60, $eca6.w                           ; 0121C  31fc0060eca6
loc_01222:
    btst.b  #$0, $ec26.w                            ; 01222  08380000ec26
    beq.b   loc_01242                               ; 01228  6718
    jsr     sub_03F04                               ; 0122A  4eb900003f04
    bsr.w   sub_01E7C                               ; 01230  61000c4a
    cmpi.b  #$2, $eccd.w                            ; 01234  0c380002eccd  numero_da_demo
    bcs.b   loc_01242                               ; 0123A  6506
    jsr     sub_0480A                               ; 0123C  4eb90000480a
loc_01242:
    jsr     camera                                  ; 01242  4eb90000bf42  Rolagem e trechos travados.
    btst.b  #$5, $ec26.w                            ; 01248  08380005ec26
    beq.b   loc_01278                               ; 0124E  6728
    cmpi.b  #$4, $ed4a.w                            ; 01250  0c380004ed4a  fase
    bcs.w   fim_de_fase                             ; 01256  650005ae
    tst.b   $ecca.w                                 ; 0125A  4a38ecca
    beq.w   fim_de_fase                             ; 0125E  670005a6
    cmpi.b  #$10, $ecca.w                           ; 01262  0c380010ecca
    bcc.b   loc_01278                               ; 01268  640e
    move.b  #$10, $ecca.w                           ; 0126A  11fc0010ecca
    moveq   #$c9, d0                                ; 01270  70c9
    jsr     toca_som                                ; 01272  4eb900003616  Poe o comando D0 na fila $EC40.
loc_01278:
    tst.w   $ed5a.w                                 ; 01278  4a78ed5a  inimigos_vivos
    bpl.b   loc_01282                               ; 0127C  6a04
    clr.w   $ed5a.w                                 ; 0127E  4278ed5a  inimigos_vivos
loc_01282:
    jsr     cria_aviso_go                           ; 01282  4eb90000c390
    jsr     aparicao_le_tabela                      ; 01288  4eb90000c274  Cria objetos cujo X de camera ja foi atingido.
    jsr     laco_dos_objetos                        ; 0128E  4eb900003cc8  64 objetos de $80 bytes em $C000 e 16 de $40 em $E100.
    moveq   #$0, d0                                 ; 01294  7000
    tst.b   $ec9f.w                                 ; 01296  4a38ec9f  magia_em_curso
    beq.b   loc_012A2                               ; 0129A  6706
    move.w  $eca2.w, d0                             ; 0129C  3038eca2
    addq.w  #$1, d0                                 ; 012A0  5240
loc_012A2:
    move.w  d0, $eca2.w                             ; 012A2  31c0eca2
    btst.b  #$0, $ec26.w                            ; 012A6  08380000ec26
    bne.w   loc_016AC                               ; 012AC  660003fe
    cmpi.w  #$900, $e02e.w                          ; 012B0  0c780900e02e
    bcc.b   loc_012D0                               ; 012B6  6418
    move.b  $e01e.w, d0                             ; 012B8  1038e01e
    andi.w  #$7, d0                                 ; 012BC  02400007
    beq.b   loc_012D0                               ; 012C0  670e
    move.b  $ec29.w, d0                             ; 012C2  1038ec29
    andi.b  #$6, d0                                 ; 012C6  02000006
    bne.b   loc_012D0                               ; 012CA  6604
    clr.w   $e02e.w                                 ; 012CC  4278e02e
loc_012D0:
    cmpi.w  #$900, $e0ae.w                          ; 012D0  0c780900e0ae
    bcc.b   loc_012F0                               ; 012D6  6418
    move.b  $e09e.w, d0                             ; 012D8  1038e09e
    andi.w  #$7, d0                                 ; 012DC  02400007
    beq.b   loc_012F0                               ; 012E0  670e
    move.b  $ec28.w, d0                             ; 012E2  1038ec28
    andi.b  #$6, d0                                 ; 012E6  02000006
    bne.b   loc_012F0                               ; 012EA  6604
    clr.w   $e0ae.w                                 ; 012EC  4278e0ae
loc_012F0:
    bclr.b  #$5, $ec28.w                            ; 012F0  08b80005ec28
    beq.b   loc_01334                               ; 012F6  673c
    subq.b  #$1, $e018.w                            ; 012F8  5338e018  frascos_p1
    bne.b   loc_0132E                               ; 012FC  6630
    btst.b  #$0, $ec26.w                            ; 012FE  08380000ec26
    bne.b   loc_01318                               ; 01304  6612
    lea.l   $e000.w, a4                             ; 01306  49f8e000  jogador1
    jsr     sub_06A58                               ; 0130A  4eb900006a58
    move.b  #$0, $c43035.l                          ; 01310  13fc000000c43035
loc_01318:
    bclr.b  #$0, $ec28.w                            ; 01318  08b80000ec28
    cmpi.b  #$5, $ed4a.w                            ; 0131E  0c380005ed4a  fase
    bcc.b   loc_01334                               ; 01324  640e
    bset.b  #$3, $ec28.w                            ; 01326  08f80003ec28
    bra.b   loc_01334                               ; 0132C  6006
loc_0132E:
    jsr     cria_jogador_1                          ; 0132E  4eb90000a700
loc_01334:
    bclr.b  #$5, $ec29.w                            ; 01334  08b80005ec29
    beq.b   loc_01378                               ; 0133A  673c
    subq.b  #$1, $e098.w                            ; 0133C  5338e098  frascos_p2
    bne.b   loc_01372                               ; 01340  6630
    btst.b  #$0, $ec26.w                            ; 01342  08380000ec26
    bne.b   loc_0135C                               ; 01348  6612
    lea.l   $e080.w, a4                             ; 0134A  49f8e080  jogador2
    jsr     sub_06A58                               ; 0134E  4eb900006a58
    move.b  #$2, $c43035.l                          ; 01354  13fc000200c43035
loc_0135C:
    bclr.b  #$0, $ec29.w                            ; 0135C  08b80000ec29
    cmpi.b  #$5, $ed4a.w                            ; 01362  0c380005ed4a  fase
    bcc.b   loc_01378                               ; 01368  640e
    bset.b  #$3, $ec29.w                            ; 0136A  08f80003ec29
    bra.b   loc_01378                               ; 01370  6006
loc_01372:
    jsr     cria_jogador_2                          ; 01372  4eb90000a738
loc_01378:
    move.b  $ec28.w, d0                             ; 01378  1038ec28
    andi.b  #$1f, d0                                ; 0137C  0200001f
    bne.b   loc_0138E                               ; 01380  660c
    move.b  $ec29.w, d0                             ; 01382  1038ec29
    andi.b  #$1f, d0                                ; 01386  0200001f
    beq.w   tela_game_over                          ; 0138A  67000744
loc_0138E:
    bclr.b  #$3, $ec28.w                            ; 0138E  08b80003ec28
    beq.b   loc_013AE                               ; 01394  6718
    bset.b  #$4, $ec28.w                            ; 01396  08f80004ec28
    lea.l   $110cb6.l, a1                           ; 0139C  43f900110cb6
    moveq   #$c, d0                                 ; 013A2  700c
    moveq   #$0, d1                                 ; 013A4  7200
    bsr.b   sub_013F6                               ; 013A6  614e
    move.w  #$978, $e02e.w                          ; 013A8  31fc0978e02e
loc_013AE:
    btst.b  #$4, $ec28.w                            ; 013AE  08380004ec28
    beq.w   loc_0146E                               ; 013B4  670000b8
    lea.l   $2c0d(pc), a0                           ; 013B8  41fa1853
    moveq   #$0, d0                                 ; 013BC  7000
    tst.b   $ec1a.w                                 ; 013BE  4a38ec1a
    beq.b   loc_013D2                               ; 013C2  670e
    moveq   #$1, d0                                 ; 013C4  7001
    tst.b   $ec00.w                                 ; 013C6  4a38ec00
    bne.b   loc_013D2                               ; 013CA  6606
    lea.l   $2b9a(pc), a0                           ; 013CC  41fa17cc
    bra.b   loc_01402                               ; 013D0  6030
loc_013D2:
    btst.b  #$4, $ec96.w                            ; 013D2  08380004ec96
    bne.b   loc_01402                               ; 013D8  6628
    sub.b   d0, $ec00.w                             ; 013DA  9138ec00
    bsr.w   sub_00F0C                               ; 013DE  6100fb2c
    tst.b   $e030.w                                 ; 013E2  4a38e030  nivel_da_magia
    bne.b   loc_013EE                               ; 013E6  6606
    move.b  #$1, $e030.w                            ; 013E8  11fc0001e030  nivel_da_magia
loc_013EE:
    jsr     cria_jogador_1                          ; 013EE  4eb90000a700
    bra.b   loc_0146E                               ; 013F4  6078

; --------------------------------------------------------------------------------
sub_013F6:
    move.w  d1, $80(a1)                             ; 013F6  33410080
    move.w  d1, (a1)+                               ; 013FA  32c1
    dbra    d0, sub_013F6                           ; 013FC  51c8fff8
    rts                                             ; 01400  4e75
loc_01402:
    lea.l   $110cb7.l, a1                           ; 01402  43f900110cb7
    moveq   #$c, d0                                 ; 01408  700c
    btst.b  #$0, $ec20.w                            ; 0140A  08380000ec20
    beq.b   loc_0141A                               ; 01410  6708
    jsr     sub_03EB0                               ; 01412  4eb900003eb0
    bra.b   loc_01420                               ; 01418  6006
loc_0141A:
    jsr     sub_03EBA                               ; 0141A  4eb900003eba
loc_01420:
    subq.b  #$1, $e02f.w                            ; 01420  5338e02f
    bcc.b   loc_01450                               ; 01424  642a
    move.b  #$78, $e02f.w                           ; 01426  11fc0078e02f
    subq.b  #$1, $e02e.w                            ; 0142C  5338e02e
    bcc.b   loc_01450                               ; 01430  641e
    bclr.b  #$4, $ec28.w                            ; 01432  08b80004ec28
    move.b  #$f0, $e02e.w                           ; 01438  11fc00f0e02e
    clr.b   $e030.w                                 ; 0143E  4238e030  nivel_da_magia
    lea.l   $110cb6.l, a1                           ; 01442  43f900110cb6
    moveq   #$f, d0                                 ; 01448  700f
    moveq   #$0, d1                                 ; 0144A  7200
    bsr.b   sub_013F6                               ; 0144C  61a8
    bra.b   loc_0146E                               ; 0144E  601e
loc_01450:
    lea.l   $2c34(pc), a0                           ; 01450  41fa17e2
    lea.l   $110d39.l, a1                           ; 01454  43f900110d39
    addq.l  #$2, a1                                 ; 0145A  5489
    moveq   #$9, d0                                 ; 0145C  7009
    jsr     sub_03EB0                               ; 0145E  4eb900003eb0
    move.b  $e02e.w, d0                             ; 01464  1038e02e
    addi.b  #$30, d0                                ; 01468  06000030
    move.b  d0, (a1)                                ; 0146C  1280
loc_0146E:
    cmpi.b  #$5, $ed4a.w                            ; 0146E  0c380005ed4a  fase
    bcc.w   loc_016AC                               ; 01474  64000236
    btst.b  #$6, $ec26.w                            ; 01478  08380006ec26
    bne.w   loc_016AC                               ; 0147E  6600022c
    tst.b   $eccc.w                                 ; 01482  4a38eccc
    beq.b   loc_01492                               ; 01486  670a
    jsr     sub_03980                               ; 01488  4eb900003980
    bra.w   loc_016AC                               ; 0148E  6000021c
loc_01492:
    bclr.b  #$3, $ec29.w                            ; 01492  08b80003ec29
    beq.b   loc_014B4                               ; 01498  671a
    bset.b  #$4, $ec29.w                            ; 0149A  08f80004ec29
    lea.l   $110ce0.l, a1                           ; 014A0  43f900110ce0
    moveq   #$c, d0                                 ; 014A6  700c
    moveq   #$0, d1                                 ; 014A8  7200
    bsr.w   sub_013F6                               ; 014AA  6100ff4a
    move.w  #$978, $e0ae.w                          ; 014AE  31fc0978e0ae
loc_014B4:
    btst.b  #$4, $ec29.w                            ; 014B4  08380004ec29
    beq.w   loc_01568                               ; 014BA  670000ac
    lea.l   $2c1a(pc), a0                           ; 014BE  41fa175a
    moveq   #$0, d0                                 ; 014C2  7000
    tst.b   $ec1a.w                                 ; 014C4  4a38ec1a
    beq.b   loc_014D8                               ; 014C8  670e
    moveq   #$1, d0                                 ; 014CA  7001
    tst.b   $ec00.w                                 ; 014CC  4a38ec00
    bne.b   loc_014D8                               ; 014D0  6606
    lea.l   $2b9c(pc), a0                           ; 014D2  41fa16c8
    bra.b   loc_014FC                               ; 014D6  6024
loc_014D8:
    btst.b  #$5, $ec96.w                            ; 014D8  08380005ec96
    bne.b   loc_014FC                               ; 014DE  661c
    sub.b   d0, $ec00.w                             ; 014E0  9138ec00
    bsr.w   sub_00ED4                               ; 014E4  6100f9ee
    tst.b   $e0b0.w                                 ; 014E8  4a38e0b0
    bne.b   loc_014F4                               ; 014EC  6606
    move.b  #$1, $e0b0.w                            ; 014EE  11fc0001e0b0
loc_014F4:
    jsr     cria_jogador_2                          ; 014F4  4eb90000a738
    bra.b   loc_01568                               ; 014FA  606c
loc_014FC:
    lea.l   $110ce1.l, a1                           ; 014FC  43f900110ce1
    moveq   #$c, d0                                 ; 01502  700c
    btst.b  #$0, $ec20.w                            ; 01504  08380000ec20
    beq.b   loc_01514                               ; 0150A  6708
    jsr     sub_03EB0                               ; 0150C  4eb900003eb0
    bra.b   loc_0151A                               ; 01512  6006
loc_01514:
    jsr     sub_03EBA                               ; 01514  4eb900003eba
loc_0151A:
    subq.b  #$1, $e0af.w                            ; 0151A  5338e0af
    bcc.b   loc_0154C                               ; 0151E  642c
    move.b  #$78, $e0af.w                           ; 01520  11fc0078e0af
    subq.b  #$1, $e0ae.w                            ; 01526  5338e0ae
    bcc.b   loc_0154C                               ; 0152A  6420
    bclr.b  #$4, $ec29.w                            ; 0152C  08b80004ec29
    move.b  #$f0, $e0ae.w                           ; 01532  11fc00f0e0ae
    clr.b   $e0b0.w                                 ; 01538  4238e0b0
    lea.l   $110cda.l, a1                           ; 0153C  43f900110cda
    moveq   #$f, d0                                 ; 01542  700f
    moveq   #$0, d1                                 ; 01544  7200
    bsr.w   sub_013F6                               ; 01546  6100feae
    bra.b   loc_01568                               ; 0154A  601c
loc_0154C:
    lea.l   $2c34(pc), a0                           ; 0154C  41fa16e6
    lea.l   $110d61.l, a1                           ; 01550  43f900110d61
    moveq   #$9, d0                                 ; 01556  7009
    jsr     sub_03EB0                               ; 01558  4eb900003eb0
    move.b  $e0ae.w, d0                             ; 0155E  1038e0ae
    addi.b  #$30, d0                                ; 01562  06000030
    move.b  d0, (a1)                                ; 01566  1280
loc_01568:
    move.b  $ec28.w, d0                             ; 01568  1038ec28
    andi.b  #$1f, d0                                ; 0156C  0200001f
    bne.w   loc_0160A                               ; 01570  66000098
    lea.l   $2b9a(pc), a0                           ; 01574  41fa1624
    bsr.w   sub_00EB8                               ; 01578  6100f93e
    bcs.b   loc_015DE                               ; 0157C  6560
    lea.l   $2c0d(pc), a0                           ; 0157E  41fa168d
    btst.b  #$4, $ec96.w                            ; 01582  08380004ec96
    bne.b   loc_015DE                               ; 01588  6654
    move.b  d1, $ec00.w                             ; 0158A  11c1ec00
    bsr.w   sub_00F0C                               ; 0158E  6100f97c
    jsr     sub_04CE2                               ; 01592  4eb900004ce2
    move.b  #$2, $ec28.w                            ; 01598  11fc0002ec28
    move.b  #$1, $e030.w                            ; 0159E  11fc0001e030  nivel_da_magia
    moveq   #$0, d0                                 ; 015A4  7000
    move.l  d0, $e03a.w                             ; 015A6  21c0e03a
    move.l  d0, $e03e.w                             ; 015AA  21c0e03e  script_0E03E
    move.w  d0, $e042.w                             ; 015AE  31c0e042
    move.l  d0, $e044.w                             ; 015B2  21c0e044
    move.l  d0, $e048.w                             ; 015B6  21c0e048
    move.l  d0, $e04c.w                             ; 015BA  21c0e04c
    jsr     sub_025FC                               ; 015BE  4eb9000025fc
    move.w  #$41, d0                                ; 015C4  303c0041
    jsr     toca_som                                ; 015C8  4eb900003616  Poe o comando D0 na fila $EC40.
    btst.b  #$4, $ec29.w                            ; 015CE  08380004ec29
    beq.b   loc_0160A                               ; 015D4  6734
    move.w  #$978, $e0ae.w                          ; 015D6  31fc0978e0ae
    bra.b   loc_0160A                               ; 015DC  602c
loc_015DE:
    tst.b   $e02e.w                                 ; 015DE  4a38e02e
    beq.b   loc_015EC                               ; 015E2  6708
    subq.b  #$1, $e02e.w                            ; 015E4  5338e02e
    lea.l   $2bef(pc), a0                           ; 015E8  41fa1605
loc_015EC:
    lea.l   $110cb7.l, a1                           ; 015EC  43f900110cb7
    moveq   #$c, d0                                 ; 015F2  700c
    btst.b  #$0, $ec20.w                            ; 015F4  08380000ec20
    beq.b   loc_01604                               ; 015FA  6708
    jsr     sub_03EB0                               ; 015FC  4eb900003eb0
    bra.b   loc_0160A                               ; 01602  6006
loc_01604:
    jsr     sub_03EBA                               ; 01604  4eb900003eba
loc_0160A:
    move.b  $ec29.w, d0                             ; 0160A  1038ec29
    andi.b  #$1f, d0                                ; 0160E  0200001f
    bne.w   loc_016AC                               ; 01612  66000098
    lea.l   $2b9c(pc), a0                           ; 01616  41fa1584
    bsr.w   sub_00EB8                               ; 0161A  6100f89c
    bcs.b   loc_01680                               ; 0161E  6560
    lea.l   $2c1a(pc), a0                           ; 01620  41fa15f8
    btst.b  #$5, $ec96.w                            ; 01624  08380005ec96
    bne.b   loc_01680                               ; 0162A  6654
    move.b  d1, $ec00.w                             ; 0162C  11c1ec00
    bsr.w   sub_00ED4                               ; 01630  6100f8a2
    jsr     sub_04CF6                               ; 01634  4eb900004cf6
    move.b  #$2, $ec29.w                            ; 0163A  11fc0002ec29
    move.b  #$1, $e0b0.w                            ; 01640  11fc0001e0b0
    moveq   #$0, d0                                 ; 01646  7000
    move.l  d0, $e0ba.w                             ; 01648  21c0e0ba
    move.l  d0, $e0be.w                             ; 0164C  21c0e0be
    move.w  d0, $e0c2.w                             ; 01650  31c0e0c2
    move.l  d0, $e044.w                             ; 01654  21c0e044
    move.l  d0, $e048.w                             ; 01658  21c0e048
    move.l  d0, $e04c.w                             ; 0165C  21c0e04c
    jsr     sub_025E4                               ; 01660  4eb9000025e4
    move.w  #$41, d0                                ; 01666  303c0041
    jsr     toca_som                                ; 0166A  4eb900003616  Poe o comando D0 na fila $EC40.
    btst.b  #$4, $ec28.w                            ; 01670  08380004ec28
    beq.b   loc_016AC                               ; 01676  6734
    move.w  #$978, $e02e.w                          ; 01678  31fc0978e02e
    bra.b   loc_016AC                               ; 0167E  602c
loc_01680:
    tst.b   $e0ae.w                                 ; 01680  4a38e0ae
    beq.b   loc_0168E                               ; 01684  6708
    subq.b  #$1, $e0ae.w                            ; 01686  5338e0ae
    lea.l   $2bf3(pc), a0                           ; 0168A  41fa1567
loc_0168E:
    lea.l   $110ce1.l, a1                           ; 0168E  43f900110ce1
    moveq   #$c, d0                                 ; 01694  700c
    btst.b  #$0, $ec20.w                            ; 01696  08380000ec20
    beq.b   loc_016A6                               ; 0169C  6708
    jsr     sub_03EB0                               ; 0169E  4eb900003eb0
    bra.b   loc_016AC                               ; 016A4  6006
loc_016A6:
    jsr     sub_03EBA                               ; 016A6  4eb900003eba
loc_016AC:
    btst.b  #$7, $ec1b.w                            ; 016AC  08380007ec1b
    bne.w   loc_017AE                               ; 016B2  660000fa
    jsr     sub_0A7F4                               ; 016B6  4eb90000a7f4
    lea.l   $110364.l, a0                           ; 016BC  41f900110364
    move.w  $ed5a.w, d0                             ; 016C2  3038ed5a  inimigos_vivos
    bsr.w   sub_01B7C                               ; 016C6  610004b4
    lea.l   $110464.l, a0                           ; 016CA  41f900110464
    move.w  $c02c.w, d0                             ; 016D0  3038c02c
    bsr.w   sub_01B7C                               ; 016D4  610004a6
    lea.l   $110564.l, a0                           ; 016D8  41f900110564
    move.w  $c030.w, d0                             ; 016DE  3038c030
    bsr.w   sub_01B7C                               ; 016E2  61000498
    lea.l   $110664.l, a0                           ; 016E6  41f900110664
    move.w  $c034.w, d0                             ; 016EC  3038c034
    bsr.w   sub_01B7C                               ; 016F0  6100048a
    lea.l   $110470.l, a0                           ; 016F4  41f900110470
    move.w  $ed32.w, d0                             ; 016FA  3038ed32  camera_x
    addi.w  #$a0, d0                                ; 016FE  064000a0
    bsr.w   sub_01B7C                               ; 01702  61000478
    lea.l   $110570.l, a0                           ; 01706  41f900110570
    move.w  $ed36.w, d0                             ; 0170C  3038ed36
    bsr.w   sub_01B7C                               ; 01710  6100046a
    lea.l   $110670.l, a0                           ; 01714  41f900110670
    move.w  $ed4c.w, d0                             ; 0171A  3038ed4c
    bsr.w   sub_01B7C                               ; 0171E  6100045c
    lea.l   $110238.l, a0                           ; 01722  41f900110238
    move.w  $e03a.w, d0                             ; 01728  3038e03a
    bsr.w   sub_01B7C                               ; 0172C  6100044e
    lea.l   $110338.l, a0                           ; 01730  41f900110338
    move.w  $e03c.w, d0                             ; 01736  3038e03c
    bsr.w   sub_01B7C                               ; 0173A  61000440
    lea.l   $110438.l, a0                           ; 0173E  41f900110438
    move.w  $e03e.w, d0                             ; 01744  3038e03e
    bsr.w   sub_01B7C                               ; 01748  61000432
    lea.l   $110538.l, a0                           ; 0174C  41f900110538
    move.w  $e040.w, d0                             ; 01752  3038e040
    bsr.w   sub_01B7C                               ; 01756  61000424
    lea.l   $110638.l, a0                           ; 0175A  41f900110638
    move.w  $e042.w, d0                             ; 01760  3038e042
    bsr.w   sub_01B7C                               ; 01764  61000416
    lea.l   $110244.l, a0                           ; 01768  41f900110244
    move.w  $e0ba.w, d0                             ; 0176E  3038e0ba
    bsr.w   sub_01B7C                               ; 01772  61000408
    lea.l   $110344.l, a0                           ; 01776  41f900110344
    move.w  $e0bc.w, d0                             ; 0177C  3038e0bc
    bsr.w   sub_01B7C                               ; 01780  610003fa
    lea.l   $110444.l, a0                           ; 01784  41f900110444
    move.w  $e0be.w, d0                             ; 0178A  3038e0be
    bsr.w   sub_01B7C                               ; 0178E  610003ec
    lea.l   $110544.l, a0                           ; 01792  41f900110544
    move.w  $e0c0.w, d0                             ; 01798  3038e0c0
    bsr.w   sub_01B7C                               ; 0179C  610003de
    lea.l   $110644.l, a0                           ; 017A0  41f900110644
    move.w  $e0c2.w, d0                             ; 017A6  3038e0c2
    bsr.w   sub_01B7C                               ; 017AA  610003d0
loc_017AE:
    jsr     ciclos_de_paleta                        ; 017AE  4eb900037d36  Tres ciclos por fase, indice em $67E90.
    jsr     sub_03EC4                               ; 017B4  4eb900003ec4
    bsr.w   sub_01A8E                               ; 017BA  610002d2
    moveq   #$0, d0                                 ; 017BE  7000
    jsr     espera_quadro                           ; 017C0  4eb900003c90  Espera a interrupcao de quadro.
    btst.b  #$0, $ec26.w                            ; 017C6  08380000ec26
    beq.w   loc_01124                               ; 017CC  6700f956
    moveq   #$0, d0                                 ; 017D0  7000
    move.b  $eccd.w, d0                             ; 017D2  1038eccd  numero_da_demo
    subq.b  #$2, d0                                 ; 017D6  5500
    bcs.b   loc_017F0                               ; 017D8  6516
    lea.l   $28fc(pc), a0                           ; 017DA  41fa1120
    add.w   d0, d0                                  ; 017DE  d040
    move.w  (a0, d0.w), d0                          ; 017E0  30300000
    cmp.w   $ec2a.w, d0                             ; 017E4  b078ec2a  contador_de_quadros
    bcc.w   loc_01124                               ; 017E8  6400f93a
    bra.w   sub_00650                               ; 017EC  6000ee62
loc_017F0:
    cmpi.w  #$708, $ec2a.w                          ; 017F0  0c780708ec2a  contador_de_quadros
    bcs.w   loc_01124                               ; 017F6  6500f92c
    clr.b   $eca4.w                                 ; 017FA  4238eca4
    bsr.w   transicao_fecha                         ; 017FE  610001cc  Fecha a janela retangular.
    bra.w   sub_00650                               ; 01802  6000ee4c
