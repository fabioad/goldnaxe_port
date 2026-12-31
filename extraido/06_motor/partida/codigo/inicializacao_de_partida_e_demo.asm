; ====================================================================================================
; Golden Axe (Sega System 16B) - Inicializacao de variaveis de jogo, partida e demonstracao
; ROM do 68000: $00942 a $00CE9
; A6 = objeto em execucao; campos e variaveis identificados aparecem nos comentarios.
; ====================================================================================================

; --------------------------------------------------------------------------------
sub_00942:
    moveq   #$0, d0                                 ; 00942  7000
    move.w  d0, $ed4e.w                             ; 00944  31c0ed4e
    move.l  d0, $ed56.w                             ; 00948  21c0ed56
    move.w  d0, $ed5a.w                             ; 0094C  31c0ed5a  inimigos_vivos
    move.b  d0, $ed5c.w                             ; 00950  11c0ed5c  vaga_p1_esquerda
    move.b  d0, $ed5d.w                             ; 00954  11c0ed5d  vaga_p1_direita
    move.b  d0, $ed5e.w                             ; 00958  11c0ed5e  vaga_p2_esquerda
    move.b  d0, $ed5f.w                             ; 0095C  11c0ed5f  vaga_p2_direita
    move.l  d0, $e500.w                             ; 00960  21c0e500  montarias_livres
    move.l  d0, $e504.w                             ; 00964  21c0e504
    move.l  d0, $e508.w                             ; 00968  21c0e508
    move.l  d0, $e50c.w                             ; 0096C  21c0e50c
    lea.l   $ed60.w, a0                             ; 00970  41f8ed60  registros_de_ia
    move.w  #$27, d1                                ; 00974  323c0027
loc_00978:
    move.l  d0, (a0)+                               ; 00978  20c0
    dbra    d1, loc_00978                           ; 0097A  51c9fffc
    rts                                             ; 0097E  4e75

; --------------------------------------------------------------------------------
sub_00980:
    clr.b   $ec3c.w                                 ; 00980  4238ec3c
    move.w  #$ec40, $ec3e.w                         ; 00984  31fcec40ec3e
    lea.l   $2a50(pc), a0                           ; 0098A  41fa20c4
    moveq   #$0, d0                                 ; 0098E  7000
    move.b  $ed4a.w, d0                             ; 00990  1038ed4a  fase
    move.b  (a0, d0.w), d0                          ; 00994  10300000
    move.b  d0, $ec95.w                             ; 00998  11c0ec95  banco_de_tiles
    jsr     sub_03962                               ; 0099C  4eb900003962
    jsr     sub_0399E                               ; 009A2  4eb90000399e
    jsr     sub_039B2                               ; 009A8  4eb9000039b2
    jsr     sub_03C64                               ; 009AE  4eb900003c64
    jsr     sub_03F48                               ; 009B4  4eb900003f48
    jsr     sub_039E4                               ; 009BA  4eb9000039e4
    jsr     sub_03A0A                               ; 009C0  4eb900003a0a
    bsr.w   sub_01C4C                               ; 009C6  61001284
    clr.b   $ec26.w                                 ; 009CA  4238ec26
    clr.w   $ed52.w                                 ; 009CE  4278ed52
    move.b  #$ff, $ecca.w                           ; 009D2  11fc00ffecca
    clr.b   $eccb.w                                 ; 009D8  4238eccb
    clr.b   $eccc.w                                 ; 009DC  4238eccc
    clr.b   $ecc9.w                                 ; 009E0  4238ecc9  magia_pedida
    clr.w   $ec9a.w                                 ; 009E4  4278ec9a
    clr.b   $ed44.w                                 ; 009E8  4238ed44
    clr.b   $ec99.w                                 ; 009EC  4238ec99
    move.w  #$c51, $ec24.w                          ; 009F0  31fc0c51ec24
    moveq   #$0, d0                                 ; 009F6  7000
    move.b  $ed4a.w, d0                             ; 009F8  1038ed4a  fase
    move.w  d0, d1                                  ; 009FC  3200
    add.w   d0, d0                                  ; 009FE  d040
    add.w   d1, d0                                  ; 00A00  d041
    lsl.w   #$8, d0                                 ; 00A02  e148
    move.w  d0, $ee00.w                             ; 00A04  31c0ee00
    moveq   #$0, d0                                 ; 00A08  7000
    move.b  d0, $ec9f.w                             ; 00A0A  11c0ec9f  magia_em_curso
    move.b  d0, $ecc0.w                             ; 00A0E  11c0ecc0  bonus_dos_gnomos
    move.w  d0, $ec2a.w                             ; 00A12  31c0ec2a  contador_de_quadros
    move.w  d0, $ec2c.w                             ; 00A16  31c0ec2c
    move.w  d0, $ed30.w                             ; 00A1A  31c0ed30
    move.w  d0, $ed38.w                             ; 00A1E  31c0ed38
    move.w  d0, $ed3a.w                             ; 00A22  31c0ed3a
    move.w  d0, $ed48.w                             ; 00A26  31c0ed48
    move.w  d0, $ed50.w                             ; 00A2A  31c0ed50
    move.w  d0, $ed52.w                             ; 00A2E  31c0ed52
    move.w  d0, $ed54.w                             ; 00A32  31c0ed54
    move.w  d0, $ecc2.w                             ; 00A36  31c0ecc2
    move.w  d0, $ed4c.w                             ; 00A3A  31c0ed4c
    move.b  d0, $ecce.w                             ; 00A3E  11c0ecce
    move.b  d0, $eccf.w                             ; 00A42  11c0eccf
    move.w  d0, $e032.w                             ; 00A46  31c0e032
    move.w  d0, $e0b2.w                             ; 00A4A  31c0e0b2
    move.w  #$1000, $ed32.w                         ; 00A4E  31fc1000ed32  camera_x
    move.w  #$1000, $ed3c.w                         ; 00A54  31fc1000ed3c
    bsr.w   sub_01C90                               ; 00A5A  61001234
    lea.l   $ccfc.l, a0                             ; 00A5E  41f90000ccfc
    move.w  (a0), $ed36.w                           ; 00A64  31d0ed36
    bsr.w   sub_00942                               ; 00A68  6100fed8
    jsr     sub_0C1D0                               ; 00A6C  4eb90000c1d0
    jmp     sub_03D3A                               ; 00A72  4ef900003d3a

; --------------------------------------------------------------------------------
sub_00A78:
    clr.b   $ec3c.w                                 ; 00A78  4238ec3c
    move.w  #$ec40, $ec3e.w                         ; 00A7C  31fcec40ec3e
    clr.w   $ed52.w                                 ; 00A82  4278ed52
    clr.b   $ed44.w                                 ; 00A86  4238ed44
    lea.l   $2a50(pc), a0                           ; 00A8A  41fa1fc4
    moveq   #$0, d0                                 ; 00A8E  7000
    move.b  $ed4a.w, d0                             ; 00A90  1038ed4a  fase
    move.b  (a0, d0.w), d0                          ; 00A94  10300000
    move.b  d0, $ec95.w                             ; 00A98  11c0ec95  banco_de_tiles
    moveq   #$0, d0                                 ; 00A9C  7000
    move.b  $ed4a.w, d0                             ; 00A9E  1038ed4a  fase
    move.w  d0, d1                                  ; 00AA2  3200
    add.w   d0, d0                                  ; 00AA4  d040
    add.w   d1, d0                                  ; 00AA6  d041
    lsl.w   #$8, d0                                 ; 00AA8  e148
    move.w  d0, $ee00.w                             ; 00AAA  31c0ee00
    moveq   #$0, d0                                 ; 00AAE  7000
    move.b  d0, $ec9f.w                             ; 00AB0  11c0ec9f  magia_em_curso
    move.b  d0, $ecc0.w                             ; 00AB4  11c0ecc0  bonus_dos_gnomos
    move.w  d0, $ec2a.w                             ; 00AB8  31c0ec2a  contador_de_quadros
    move.w  d0, $ec2c.w                             ; 00ABC  31c0ec2c
    move.w  d0, $ed30.w                             ; 00AC0  31c0ed30
    move.w  d0, $ed38.w                             ; 00AC4  31c0ed38
    move.w  d0, $ed3a.w                             ; 00AC8  31c0ed3a
    move.w  d0, $ed48.w                             ; 00ACC  31c0ed48
    move.w  d0, $ed50.w                             ; 00AD0  31c0ed50
    move.w  d0, $ed52.w                             ; 00AD4  31c0ed52
    move.b  #$ff, $ecca.w                           ; 00AD8  11fc00ffecca
    clr.b   $eccb.w                                 ; 00ADE  4238eccb
    clr.b   $eccc.w                                 ; 00AE2  4238eccc
    clr.b   $ecc9.w                                 ; 00AE6  4238ecc9  magia_pedida
    clr.w   $ec9a.w                                 ; 00AEA  4278ec9a
    move.w  d0, $e032.w                             ; 00AEE  31c0e032
    move.w  d0, $e0b2.w                             ; 00AF2  31c0e0b2
    move.w  d0, $ed54.w                             ; 00AF6  31c0ed54
    move.w  d0, $ecc2.w                             ; 00AFA  31c0ecc2
    move.w  d0, $ed4c.w                             ; 00AFE  31c0ed4c
    bsr.w   sub_01C90                               ; 00B02  6100118c
    move.w  #$1000, $ed32.w                         ; 00B06  31fc1000ed32  camera_x
    move.w  #$1000, $ed3c.w                         ; 00B0C  31fc1000ed3c
    bsr.w   sub_00942                               ; 00B12  6100fe2e
    jsr     sub_0C1D0                               ; 00B16  4eb90000c1d0
    jmp     sub_03D3A                               ; 00B1C  4ef900003d3a
loc_00B22:
    lea.l   $ff00.w, a7                             ; 00B22  4ff8ff00
    move.w  #$2300, sr                              ; 00B26  46fc2300
    bsr.w   sub_01C1A                               ; 00B2A  610010ee
    clr.w   $ed4a.w                                 ; 00B2E  4278ed4a  fase
    bclr.b  #$5, $ec18.w                            ; 00B32  08b80005ec18  controle_de_video
    moveq   #$0, d0                                 ; 00B38  7000
    jsr     espera_quadro                           ; 00B3A  4eb900003c90  Espera a interrupcao de quadro.
    clr.b   $ec3c.w                                 ; 00B40  4238ec3c
    move.w  #$ec40, $ec3e.w                         ; 00B44  31fcec40ec3e
    lea.l   $2a50(pc), a0                           ; 00B4A  41fa1f04
    moveq   #$0, d0                                 ; 00B4E  7000
    move.b  $ed4a.w, d0                             ; 00B50  1038ed4a  fase
    move.b  (a0, d0.w), d0                          ; 00B54  10300000
    move.b  d0, $ec95.w                             ; 00B58  11c0ec95  banco_de_tiles
    jsr     sub_03962                               ; 00B5C  4eb900003962
    jsr     sub_0399E                               ; 00B62  4eb90000399e
    jsr     sub_039B2                               ; 00B68  4eb9000039b2
    jsr     sub_03C64                               ; 00B6E  4eb900003c64
    jsr     sub_03F48                               ; 00B74  4eb900003f48
    jsr     sub_039E4                               ; 00B7A  4eb9000039e4
    jsr     sub_03A0A                               ; 00B80  4eb900003a0a
    bsr.w   sub_01C4C                               ; 00B86  610010c4
    clr.w   $ed52.w                                 ; 00B8A  4278ed52
    clr.b   $ed44.w                                 ; 00B8E  4238ed44
    clr.b   $ec99.w                                 ; 00B92  4238ec99
    move.w  #$c51, $ec24.w                          ; 00B96  31fc0c51ec24
    moveq   #$0, d0                                 ; 00B9C  7000
    move.b  d0, $ec9f.w                             ; 00B9E  11c0ec9f  magia_em_curso
    move.w  d0, $ec2a.w                             ; 00BA2  31c0ec2a  contador_de_quadros
    move.w  d0, $ec2c.w                             ; 00BA6  31c0ec2c
    move.w  d0, $ed30.w                             ; 00BAA  31c0ed30
    move.w  d0, $ed38.w                             ; 00BAE  31c0ed38
    move.w  d0, $ed3a.w                             ; 00BB2  31c0ed3a
    move.w  d0, $ee00.w                             ; 00BB6  31c0ee00
    move.w  d0, $ed48.w                             ; 00BBA  31c0ed48
    move.w  #$1000, $ed32.w                         ; 00BBE  31fc1000ed32  camera_x
    move.w  #$1000, $ed3c.w                         ; 00BC4  31fc1000ed3c
    lea.l   $ccfc.l, a0                             ; 00BCA  41f90000ccfc
    move.w  (a0), $ed36.w                           ; 00BD0  31d0ed36
    bsr.w   sub_00942                               ; 00BD4  6100fd6c
    jsr     sub_0C1D0                               ; 00BD8  4eb90000c1d0
    jsr     sub_03D3A                               ; 00BDE  4eb900003d3a
    lea.l   $2902(pc), a0                           ; 00BE4  41fa1d1c  tabela_02902
    moveq   #$0, d0                                 ; 00BE8  7000
    move.b  $eccd.w, d0                             ; 00BEA  1038eccd  numero_da_demo
    add.w   d0, d0                                  ; 00BEE  d040
    add.w   d0, d0                                  ; 00BF0  d040
    movea.l (a0, d0.w), a0                          ; 00BF2  20700000
    jmp     (a0)                                    ; 00BF6  4ed0

; --------------------------------------------------------------------------------
sub_00BF8:
    move.b  #$0, $ed4a.w                            ; 00BF8  11fc0000ed4a  fase
    move.b  #$1, $ec28.w                            ; 00BFE  11fc0001ec28
    move.b  #$1, $e018.w                            ; 00C04  11fc0001e018  frascos_p1
    move.b  #$1, $e030.w                            ; 00C0A  11fc0001e030  nivel_da_magia
    move.b  #$0, $e037.w                            ; 00C10  11fc0000e037
    clr.b   $ec29.w                                 ; 00C16  4238ec29
    bra.w   tela_fase                               ; 00C1A  6000033a

; --------------------------------------------------------------------------------
sub_00C1E:
    move.b  #$0, $ed4a.w                            ; 00C1E  11fc0000ed4a  fase
    move.b  #$1, $ec28.w                            ; 00C24  11fc0001ec28
    move.b  #$1, $e018.w                            ; 00C2A  11fc0001e018  frascos_p1
    move.b  #$1, $e030.w                            ; 00C30  11fc0001e030  nivel_da_magia
    move.b  #$1, $e037.w                            ; 00C36  11fc0001e037
    clr.b   $ec29.w                                 ; 00C3C  4238ec29
    bra.w   tela_fase                               ; 00C40  60000314

; --------------------------------------------------------------------------------
sub_00C44:
    move.b  #$0, $ed4a.w                            ; 00C44  11fc0000ed4a  fase
    move.b  #$1, $ec28.w                            ; 00C4A  11fc0001ec28
    move.b  #$1, $e018.w                            ; 00C50  11fc0001e018  frascos_p1
    move.b  #$1, $e030.w                            ; 00C56  11fc0001e030  nivel_da_magia
    move.b  #$2, $e037.w                            ; 00C5C  11fc0002e037
    clr.b   $ec29.w                                 ; 00C62  4238ec29
    bra.w   tela_fase                               ; 00C66  600002ee

; --------------------------------------------------------------------------------
sub_00C6A:
    move.b  #$2, $ed4a.w                            ; 00C6A  11fc0002ed4a  fase
    move.w  #$1310, $ed36.w                         ; 00C70  31fc1310ed36
    move.b  #$1, $ec28.w                            ; 00C76  11fc0001ec28
    move.b  #$1, $e018.w                            ; 00C7C  11fc0001e018  frascos_p1
    move.b  #$6, $e030.w                            ; 00C82  11fc0006e030  nivel_da_magia
    move.b  #$1, $e037.w                            ; 00C88  11fc0001e037
    move.b  #$1, $ec29.w                            ; 00C8E  11fc0001ec29
    move.b  #$1, $e098.w                            ; 00C94  11fc0001e098  frascos_p2
    move.b  #$1, $e0b0.w                            ; 00C9A  11fc0001e0b0
    move.b  #$2, $e0b7.w                            ; 00CA0  11fc0002e0b7
    bra.w   tela_fase                               ; 00CA6  600002ae

; --------------------------------------------------------------------------------
sub_00CAA:
    move.b  #$4, $ed4a.w                            ; 00CAA  11fc0004ed4a  fase
    move.w  #$1230, $ed36.w                         ; 00CB0  31fc1230ed36
    move.b  #$1, $ec28.w                            ; 00CB6  11fc0001ec28
    move.b  #$1, $e018.w                            ; 00CBC  11fc0001e018  frascos_p1
    move.b  #$5, $e030.w                            ; 00CC2  11fc0005e030  nivel_da_magia
    move.b  #$1, $e037.w                            ; 00CC8  11fc0001e037
    move.b  #$1, $ec29.w                            ; 00CCE  11fc0001ec29
    move.b  #$1, $e098.w                            ; 00CD4  11fc0001e098  frascos_p2
    move.b  #$3, $e0b0.w                            ; 00CDA  11fc0003e0b0
    move.b  #$0, $e0b7.w                            ; 00CE0  11fc0000e0b7
    bra.w   tela_fase                               ; 00CE6  6000026e
