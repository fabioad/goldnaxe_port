; ====================================================================================================
; Golden Axe (Sega System 16B) - Ranking: calculo da forca, letras e personagem
; ROM do 68000: $0480A a $053D7
; A6 = objeto em execucao; campos e variaveis identificados aparecem nos comentarios.
; ====================================================================================================

; --------------------------------------------------------------------------------
sub_0480A:
    move.b  #$1, d5                                 ; 0480A  1a3c0001
    lea.l   $fc12.w, a0                             ; 0480E  41f8fc12
    moveq   #$0, d6                                 ; 04812  7c00
    move.b  $e037.w, d6                             ; 04814  1c38e037
    add.w   d6, d6                                  ; 04818  dc46
    move.w  (a0, d6.w), d6                          ; 0481A  3c306000
    lea.l   $1101cb.l, a1                           ; 0481E  43f9001101cb
    lea.l   $522d(pc), a0                           ; 04824  41fa0a07
loc_04828:
    move.b  (a0)+, (a1)                             ; 04828  1298
    beq.b   loc_04830                               ; 0482A  6704
    addq.l  #$2, a1                                 ; 0482C  5489
    bra.b   loc_04828                               ; 0482E  60f8
loc_04830:
    moveq   #$1, d4                                 ; 04830  7801
    bsr.w   sub_04F2E                               ; 04832  610006fa
    addq.l  #$2, a1                                 ; 04836  5489
    lea.l   $5231(pc), a0                           ; 04838  41fa09f7
    move.w  #$8200, d0                              ; 0483C  303c8200
loc_04840:
    move.b  (a0)+, (a1)                             ; 04840  1298
    beq.b   loc_04848                               ; 04842  6704
    addq.l  #$2, a1                                 ; 04844  5489
    bra.b   loc_04840                               ; 04846  60f8
loc_04848:
    rts                                             ; 04848  4e75

; --------------------------------------------------------------------------------
; Ranking.
tela_ranking:
    move.b  #$ca, d0                                ; 0484A  103c00ca
    jsr     toca_som                                ; 0484E  4eb900003616  Poe o comando D0 na fila $EC40.
    bclr.b  #$5, $ec18.w                            ; 04854  08b80005ec18  controle_de_video
    moveq   #$0, d0                                 ; 0485A  7000
    jsr     espera_quadro                           ; 0485C  4eb900003c90  Espera a interrupcao de quadro.
    jsr     sub_03962                               ; 04862  4eb900003962
    jsr     sub_0399E                               ; 04868  4eb90000399e
    jsr     sub_039B2                               ; 0486E  4eb9000039b2
    clr.l   $ec2a.w                                 ; 04874  42b8ec2a  contador_de_quadros
    move.b  #$1, $ec95.w                            ; 04878  11fc0001ec95  banco_de_tiles
    jsr     sub_03C64                               ; 0487E  4eb900003c64
    bsr.w   sub_0502E                               ; 04884  610007a8
    lea.l   $50fa(pc), a0                           ; 04888  41fa0870
    lea.l   $140000.l, a1                           ; 0488C  43f900140000
    moveq   #$13, d0                                ; 04892  7013
loc_04894:
    move.l  (a0)+, (a1)+                            ; 04894  22d8
    dbra    d0, loc_04894                           ; 04896  51c8fffc
    jsr     sub_03F48                               ; 0489A  4eb900003f48
    jsr     sub_039E4                               ; 048A0  4eb9000039e4
    jsr     sub_03A0A                               ; 048A6  4eb900003a0a
    jsr     sub_01C4C                               ; 048AC  4eb900001c4c
    move.w  #$1000, $ed32.w                         ; 048B2  31fc1000ed32  camera_x
    lea.l   $ccfc.l, a0                             ; 048B8  41f90000ccfc
    move.w  (a0), $ed36.w                           ; 048BE  31d0ed36
    clr.w   $ed48.w                                 ; 048C2  4278ed48
    jsr     sub_03D3A                               ; 048C6  4eb900003d3a
    move.w  #$0, $ece8.w                            ; 048CC  31fc0000ece8
    lea.l   $6395e.l, a0                            ; 048D2  41f90006395e
    moveq   #$7, d0                                 ; 048D8  7007
loc_048DA:
    bsr.w   sub_050B4                               ; 048DA  610007d8
    dbra    d0, loc_048DA                           ; 048DE  51c8fffa
    lea.l   $102000.l, a0                           ; 048E2  41f900102000
    lea.l   $5236(pc), a1                           ; 048E8  43fa094c
    moveq   #$0, d0                                 ; 048EC  7000
loc_048EE:
    move.l  #$110000, d1                            ; 048EE  223c00110000
    clr.w   d2                                      ; 048F4  4242
    move.b  (a1)+, d2                               ; 048F6  1419
    move.b  d2, (a0)+                               ; 048F8  10c2
    move.b  (a1)+, d1                               ; 048FA  1219
    move.b  d1, (a0)+                               ; 048FC  10c1
    add.w   d1, d1                                  ; 048FE  d241
    cmpi.b  #$1c, d2                                ; 04900  0c02001c
    bcs.b   loc_0490E                               ; 04904  6508
    subi.b  #$1c, d2                                ; 04906  0402001c
    subi.b  #$48, d1                                ; 0490A  04010048
loc_0490E:
    lsl.w   #$7, d2                                 ; 0490E  ef4a
    add.w   d2, d1                                  ; 04910  d242
    addq.w  #$1, d1                                 ; 04912  5241
    movea.l d1, a3                                  ; 04914  2641
    move.b  (a1)+, (a0)+                            ; 04916  10d9
    move.b  (a1)+, (a0)+                            ; 04918  10d9
loc_0491A:
    move.b  (a1)+, d1                               ; 0491A  1219
    beq.b   loc_04924                               ; 0491C  6706
    move.b  d1, (a3)                                ; 0491E  1681
    addq.w  #$2, a3                                 ; 04920  544b
    bra.b   loc_0491A                               ; 04922  60f6
loc_04924:
    addq.w  #$2, d0                                 ; 04924  5440
    cmpi.w  #$2e, d0                                ; 04926  0c40002e
    bcs.b   loc_048EE                               ; 0492A  65c2
    lea.l   $c000.w, a6                             ; 0492C  4df8c000  objetos
    move.w  #$8000, $0(a6)                          ; 04930  3d7c80000000  flags
    lea.l   $4c32(pc), a0                           ; 04936  41fa02fa
    move.l  a0, $2(a6)                              ; 0493A  2d480002  manipulador
    lea.l   $80(a6), a6                             ; 0493E  4dee0080  objeto_acoplado
    move.b  #$1, d5                                 ; 04942  1a3c0001
    bsr.w   sub_04DFC                               ; 04946  610004b4
    tst.w   d3                                      ; 0494A  4a43
    bmi.b   loc_04972                               ; 0494C  6b24
    move.w  d0, $46(a6)                             ; 0494E  3d400046  vel_z
    move.l  #$110635, $42(a6)                       ; 04952  2d7c001106350042  acel_x
    bsr.w   sub_04D06                               ; 0495A  610003aa
    lea.l   $e000.w, a1                             ; 0495E  43f8e000  jogador1
    move.w  d2, $40(a6)                             ; 04962  3d420040  vel_x
    move.w  #$1045, d0                              ; 04966  303c1045
    bsr.w   sub_04B30                               ; 0496A  610001c4
    lea.l   $100(a6), a6                            ; 0496E  4dee0100  acoplado.objeto_acoplado
loc_04972:
    move.b  #$2, d5                                 ; 04972  1a3c0002
    bsr.w   sub_04E0C                               ; 04976  61000494
    tst.w   d3                                      ; 0497A  4a43
    bmi.b   loc_049A4                               ; 0497C  6b26
    move.w  d0, $46(a6)                             ; 0497E  3d400046  vel_z
    move.l  #$110669, $42(a6)                       ; 04982  2d7c001106690042  acel_x
    bsr.w   sub_04D06                               ; 0498A  6100037a
    lea.l   $e080.w, a1                             ; 0498E  43f8e080  jogador2
    move.w  d2, $40(a6)                             ; 04992  3d420040  vel_x
    move.w  #$10f8, d0                              ; 04996  303c10f8
    move.b  #$80, $c(a6)                            ; 0499A  1d7c0080000c  direcao(b7)/costas(b4)
    bsr.w   sub_04B30                               ; 049A0  6100018e
loc_049A4:
    lea.l   $fc00.w, a5                             ; 049A4  4bf8fc00
    lea.l   $51b0(pc), a2                           ; 049A8  45fa0806
    lea.l   $110197.l, a0                           ; 049AC  41f900110197
    move.w  (a5)+, d1                               ; 049B2  321d
    moveq   #$64, d2                                ; 049B4  7464
    moveq   #$6, d7                                 ; 049B6  7e06
loc_049B8:
    lea.l   $100(a0), a1                            ; 049B8  43e80100
    move.w  (a5)+, d0                               ; 049BC  301d
    bsr.w   sub_04AA8                               ; 049BE  610000e8
    lea.l   (a1), a0                                ; 049C2  41d1
    dbra    d7, loc_049B8                           ; 049C4  51cffff2
    move.w  d2, d0                                  ; 049C8  3002
    bsr.w   sub_04AC2                               ; 049CA  610000f6
    bset.b  #$5, $ec18.w                            ; 049CE  08f80005ec18  controle_de_video
    moveq   #$0, d0                                 ; 049D4  7000
    jsr     espera_quadro                           ; 049D6  4eb900003c90  Espera a interrupcao de quadro.
    lea.l   $10f531.l, a0                           ; 049DC  41f90010f531
    lea.l   $110531.l, a1                           ; 049E2  43f900110531
    moveq   #$0, d3                                 ; 049E8  7600
loc_049EA:
    moveq   #$13, d2                                ; 049EA  7413
loc_049EC:
    move.b  (a0), (a1)                              ; 049EC  1290
    move.b  $28(a0), $28(a1)                        ; 049EE  136800280028
    cmpi.w  #$3, d3                                 ; 049F4  0c430003
    bne.b   loc_04A06                               ; 049F8  660c
    move.b  $80(a0), $80(a1)                        ; 049FA  136800800080
    move.b  $a8(a0), $a8(a1)                        ; 04A00  136800a800a8
loc_04A06:
    addq.l  #$2, a0                                 ; 04A06  5488
    addq.l  #$2, a1                                 ; 04A08  5489
    moveq   #$0, d1                                 ; 04A0A  7200
    bsr.b   sub_04A7A                               ; 04A0C  616c
    dbra    d2, loc_049EC                           ; 04A0E  51caffdc
    moveq   #$27, d1                                ; 04A12  7227
    bsr.b   sub_04A7A                               ; 04A14  6164
    lea.l   $d8(a0), a0                             ; 04A16  41e800d8
    lea.l   $d8(a1), a1                             ; 04A1A  43e900d8
    addq.w  #$1, d3                                 ; 04A1E  5243
    cmpi.w  #$2, d3                                 ; 04A20  0c430002
    bne.b   loc_04A2E                               ; 04A24  6608
    lea.l   $100(a0), a0                            ; 04A26  41e80100
    lea.l   $100(a1), a1                            ; 04A2A  43e90100
loc_04A2E:
    cmpi.w  #$4, d3                                 ; 04A2E  0c430004
    bcs.b   loc_049EA                               ; 04A32  65b6
loc_04A34:
    bsr.b   sub_04A90                               ; 04A34  615a
    bne.b   loc_04A78                               ; 04A36  6640
    move.w  #$0, d0                                 ; 04A38  303c0000
    jsr     espera_quadro                           ; 04A3C  4eb900003c90  Espera a interrupcao de quadro.
    addq.w  #$1, $ec2a.w                            ; 04A42  5278ec2a  contador_de_quadros
    cmpi.w  #$b4, $ec2a.w                           ; 04A46  0c7800b4ec2a  contador_de_quadros
    bcs.b   loc_04A34                               ; 04A4C  65e6
    clr.l   $ec2a.w                                 ; 04A4E  42b8ec2a  contador_de_quadros
loc_04A52:
    jsr     laco_dos_objetos                        ; 04A52  4eb900003cc8  64 objetos de $80 bytes em $C000 e 16 de $40 em $E100.
    move.w  #$0, d0                                 ; 04A58  303c0000
    jsr     espera_quadro                           ; 04A5C  4eb900003c90  Espera a interrupcao de quadro.
    bsr.b   sub_04A90                               ; 04A62  612c
    bne.b   loc_04A78                               ; 04A64  6612
    tst.b   $ec2c.w                                 ; 04A66  4a38ec2c
    beq.b   loc_04A52                               ; 04A6A  67e6
    addq.w  #$1, $ec2a.w                            ; 04A6C  5278ec2a  contador_de_quadros
    cmpi.w  #$258, $ec2a.w                          ; 04A70  0c780258ec2a  contador_de_quadros
    bcs.b   loc_04A52                               ; 04A76  65da
loc_04A78:
    rts                                             ; 04A78  4e75

; --------------------------------------------------------------------------------
sub_04A7A:
    move.w  #$0, d0                                 ; 04A7A  303c0000
    jsr     espera_quadro                           ; 04A7E  4eb900003c90  Espera a interrupcao de quadro.
    bsr.w   sub_04A90                               ; 04A84  6100000a
    bne.b   loc_04A78                               ; 04A88  66ee
    dbra    d1, sub_04A7A                           ; 04A8A  51c9ffee
    rts                                             ; 04A8E  4e75

; --------------------------------------------------------------------------------
sub_04A90:
    tst.b   $ec1a.w                                 ; 04A90  4a38ec1a
    beq.b   loc_04A9C                               ; 04A94  6706
    tst.b   $ec00.w                                 ; 04A96  4a38ec00
    beq.b   loc_04AA6                               ; 04A9A  670a
loc_04A9C:
    move.b  $ec96.w, d0                             ; 04A9C  1038ec96
    not.b   d0                                      ; 04AA0  4600
    andi.b  #$30, d0                                ; 04AA2  02000030
loc_04AA6:
    rts                                             ; 04AA6  4e75

; --------------------------------------------------------------------------------
sub_04AA8:
    moveq   #$0, d4                                 ; 04AA8  7800
    mulu.w  #$64, d0                                ; 04AAA  c0fc0064
    divu.w  d1, d0                                  ; 04AAE  80c1
    swap    d0                                      ; 04AB0  4840
    add.w   d0, d0                                  ; 04AB2  d040
    cmp.w   d1, d0                                  ; 04AB4  b041
    bcs.b   loc_04ABE                               ; 04AB6  6506
    addi.l  #$10000, d0                             ; 04AB8  068000010000
loc_04ABE:
    swap    d0                                      ; 04ABE  4840
    sub.w   d0, d2                                  ; 04AC0  9440

; --------------------------------------------------------------------------------
sub_04AC2:
    ext.l   d0                                      ; 04AC2  48c0
    divu.w  #$64, d0                                ; 04AC4  80fc0064
    bne.b   loc_04AD0                               ; 04AC8  6606
    btst.b  #$0, d4                                 ; 04ACA  08040000
    beq.b   loc_04ADE                               ; 04ACE  670e
loc_04AD0:
    move.b  (a2, d0.w), (a0)                        ; 04AD0  10b20000
    move.b  $a(a2, d0.w), $80(a0)                   ; 04AD4  1172000a0080
    bset.b  #$0, d4                                 ; 04ADA  08c40000
loc_04ADE:
    addq.l  #$2, a0                                 ; 04ADE  5488
    swap    d0                                      ; 04AE0  4840
    ext.l   d0                                      ; 04AE2  48c0
    divu.w  #$a, d0                                 ; 04AE4  80fc000a
    bne.b   loc_04AF0                               ; 04AE8  6606
    btst.b  #$0, d4                                 ; 04AEA  08040000
    beq.b   loc_04AFA                               ; 04AEE  670a
loc_04AF0:
    move.b  (a2, d0.w), (a0)                        ; 04AF0  10b20000
    move.b  $a(a2, d0.w), $80(a0)                   ; 04AF4  1172000a0080
loc_04AFA:
    addq.l  #$2, a0                                 ; 04AFA  5488
    swap    d0                                      ; 04AFC  4840
    move.b  (a2, d0.w), (a0)                        ; 04AFE  10b20000
    move.b  $a(a2, d0.w), $80(a0)                   ; 04B02  1172000a0080
loc_04B08:
    rts                                             ; 04B08  4e75

; --------------------------------------------------------------------------------
sub_04B0A:
    cmpi.w  #$3e8, d0                               ; 04B0A  0c4003e8
    bcs.b   loc_04B08                               ; 04B0E  65f8
    lea.l   $520c(pc), a0                           ; 04B10  41fa06fa
    cmpi.w  #$5dc, d0                               ; 04B14  0c4005dc
    bcs.w   sub_04DCE                               ; 04B18  650002b4
    lea.l   $5217(pc), a0                           ; 04B1C  41fa06f9
    cmpi.w  #$7d0, d0                               ; 04B20  0c4007d0
    bcs.w   sub_04DCE                               ; 04B24  650002a8
    lea.l   $5222(pc), a0                           ; 04B28  41fa06f8
    bra.w   sub_04DCE                               ; 04B2C  600002a0

; --------------------------------------------------------------------------------
sub_04B30:
    move.w  #$8000, $0(a6)                          ; 04B30  3d7c80000000  flags
    lea.l   $4b80(pc), a0                           ; 04B36  41fa0048  personagem_do_ranking
    move.l  a0, $2(a6)                              ; 04B3A  2d480002  manipulador
    move.b  #$2, $9(a6)                             ; 04B3E  1d7c00020009  ordem_de_desenho
    move.b  #$81, $d(a6)                            ; 04B44  1d7c0081000d
    move.b  #$1, $24(a6)                            ; 04B4A  1d7c00010024  duracao_do_passo
    lea.l   $5176(pc), a0                           ; 04B50  41fa0624
    moveq   #$0, d1                                 ; 04B54  7200
    move.b  $37(a1), d1                             ; 04B56  12290037
    add.w   d1, d1                                  ; 04B5A  d241
    adda.w  d1, a0                                  ; 04B5C  d0c1
    add.w   d1, d1                                  ; 04B5E  d241
    adda.w  d1, a0                                  ; 04B60  d0c1
    move.l  (a0)+, $28(a6)                          ; 04B62  2d580028  script
    move.b  (a0), $b(a6)                            ; 04B66  1d50000b  paleta
    move.w  d0, $2c(a6)                             ; 04B6A  3d40002c  x_base
    move.w  #$14a8, $30(a6)                         ; 04B6E  3d7c14a80030  z_base
    move.w  #$10c0, $34(a6)                         ; 04B74  3d7c10c00034  y_base
    jmp     aloca_paleta                            ; 04B7A  4ef900003f6e

; --------------------------------------------------------------------------------
; Manipulador de objeto.
personagem_do_ranking:
    tst.b   $ec2c.w                                 ; 04B80  4a38ec2c
    beq.b   loc_04B9A                               ; 04B84  6714
    tas.b   $48(a6)                                 ; 04B86  4aee0048  acel_z
    bne.b   loc_04B9A                               ; 04B8A  660e
    movea.l $42(a6), a1                             ; 04B8C  226e0042  acel_x
    move.w  $46(a6), d0                             ; 04B90  302e0046  vel_z
    bsr.w   sub_04B0A                               ; 04B94  6100ff74
    bsr.b   sub_04BAC                               ; 04B98  6112
loc_04B9A:
    jsr     restaura_posicao                        ; 04B9A  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    jsr     script_simples_salvando                 ; 04BA0  4eb90000be22  Salva a posicao base e cai em $BE34.
    jmp     desenha_base_centro                     ; 04BA6  4ef9000041fa

; --------------------------------------------------------------------------------
sub_04BAC:
    lea.l   $80(a6), a5                             ; 04BAC  4bee0080  objeto_acoplado
    exg.l   a5, a6                                  ; 04BB0  cb4e
    move.w  #$8000, $0(a6)                          ; 04BB2  3d7c80000000  flags
    lea.l   $4c00(pc), a0                           ; 04BB8  41fa0046  espada_do_ranking
    move.l  a0, $2(a6)                              ; 04BBC  2d480002  manipulador
    move.b  $c(a5), $c(a6)                          ; 04BC0  1d6d000c000c  direcao(b7)/costas(b4)
    move.b  #$12, $b(a6)                            ; 04BC6  1d7c0012000b  paleta
    lea.l   $51a6(pc), a0                           ; 04BCC  41fa05d8  script_051A6
    move.l  a0, $28(a6)                             ; 04BD0  2d480028  script
    move.b  #$1, $24(a6)                            ; 04BD4  1d7c00010024  duracao_do_passo
    move.w  $2c(a5), $2c(a6)                        ; 04BDA  3d6d002c002c  x_base
    move.w  $30(a5), $30(a6)                        ; 04BE0  3d6d00300030  z_base
    move.w  $34(a5), d0                             ; 04BE6  302d0034
    add.w   $40(a5), d0                             ; 04BEA  d06d0040
    subi.w  #$7e, d0                                ; 04BEE  0440007e
    move.w  d0, $34(a6)                             ; 04BF2  3d400034  y_base
    jsr     aloca_paleta                            ; 04BF6  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    exg.l   a5, a6                                  ; 04BFC  cb4e
    rts                                             ; 04BFE  4e75

; --------------------------------------------------------------------------------
; Manipulador de objeto.
espada_do_ranking:
    jsr     restaura_posicao                        ; 04C00  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    move.b  #$82, d0                                ; 04C06  103c0082
    cmpi.b  #$3, $24(a6)                            ; 04C0A  0c2e00030024  duracao_do_passo
    bcc.b   loc_04C16                               ; 04C10  6404
    move.b  #$12, d0                                ; 04C12  103c0012
loc_04C16:
    move.b  d0, $b(a6)                              ; 04C16  1d40000b  paleta
    jsr     aloca_paleta                            ; 04C1A  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    jsr     libera_paleta                           ; 04C20  4eb90000400e  Libera a linha de paleta do objeto.
    jsr     script_simples_salvando                 ; 04C26  4eb90000be22  Salva a posicao base e cai em $BE34.
    jmp     desenha_centro                          ; 04C2C  4ef9000042c6

; --------------------------------------------------------------------------------
sub_04C32:
    tst.b   $ec2d.w                                 ; 04C32  4a38ec2d
    beq.b   loc_04C50                               ; 04C36  6718
    cmpi.w  #$c0, $ece8.w                           ; 04C38  0c7800c0ece8
    beq.b   loc_04C50                               ; 04C3E  6710
    move.w  #$4, d0                                 ; 04C40  303c0004
    add.w   d0, $ece8.w                             ; 04C44  d178ece8
    sub.w   d0, $c0b4.w                             ; 04C48  9178c0b4
    sub.w   d0, $c1b4.w                             ; 04C4C  9178c1b4
loc_04C50:
    tst.b   $ec2c.w                                 ; 04C50  4a38ec2c
    beq.b   loc_04C58                               ; 04C54  6702
    rts                                             ; 04C56  4e75
loc_04C58:
    bchg.b  #$0, $22(a6)                            ; 04C58  086e00000022  estado
    beq.b   loc_04C62                               ; 04C5E  6702
    rts                                             ; 04C60  4e75
loc_04C62:
    lea.l   $102000.l, a0                           ; 04C62  41f900102000
    moveq   #$0, d0                                 ; 04C68  7000
    move.w  d0, d4                                  ; 04C6A  3800
loc_04C6C:
    move.l  #$110000, d1                            ; 04C6C  223c00110000
    clr.w   d2                                      ; 04C72  4242
    move.b  (a0), d2                                ; 04C74  1410
    move.b  d2, d3                                  ; 04C76  1602
    subq.b  #$1, (a0)+                              ; 04C78  5318
    move.b  (a0)+, d1                               ; 04C7A  1218
    tst.b   (a0)                                    ; 04C7C  4a10
    bpl.b   loc_04C92                               ; 04C7E  6a12
    addq.l  #$2, a0                                 ; 04C80  5488
    addq.w  #$1, d4                                 ; 04C82  5244
    cmpi.w  #$17, d4                                ; 04C84  0c440017
    bcs.b   loc_04CCA                               ; 04C88  6540
    move.b  #$ff, $ec2c.w                           ; 04C8A  11fc00ffec2c
    rts                                             ; 04C90  4e75
loc_04C92:
    subq.b  #$1, (a0)+                              ; 04C92  5318
    add.w   d1, d1                                  ; 04C94  d241
    cmpi.b  #$1c, d2                                ; 04C96  0c02001c
    bcs.b   loc_04CA4                               ; 04C9A  6508
    subi.b  #$1c, d2                                ; 04C9C  0402001c
    subi.b  #$48, d1                                ; 04CA0  04010048
loc_04CA4:
    lsl.w   #$7, d2                                 ; 04CA4  ef4a
    add.w   d2, d1                                  ; 04CA6  d242
    movea.l d1, a1                                  ; 04CA8  2241
    clr.w   d1                                      ; 04CAA  4241
    move.b  (a0)+, d1                               ; 04CAC  1218
loc_04CAE:
    tst.b   d3                                      ; 04CAE  4a03
    beq.b   loc_04CC2                               ; 04CB0  6710
    cmpi.b  #$1c, d3                                ; 04CB2  0c03001c
    bne.b   loc_04CBE                               ; 04CB6  6606
    move.w  (a1), $dc8(a1)                          ; 04CB8  33510dc8
    bra.b   loc_04CC2                               ; 04CBC  6004
loc_04CBE:
    move.w  (a1), -$80(a1)                          ; 04CBE  3351ff80
loc_04CC2:
    andi.w  #$fe00, (a1)+                           ; 04CC2  0259fe00
    dbra    d1, loc_04CAE                           ; 04CC6  51c9ffe6
loc_04CCA:
    addq.w  #$1, d4                                 ; 04CCA  5244
    cmpi.w  #$c, d4                                 ; 04CCC  0c44000c
    bne.b   loc_04CD8                               ; 04CD0  6606
    move.b  #$ff, $ec2d.w                           ; 04CD2  11fc00ffec2d
loc_04CD8:
    addq.w  #$1, d0                                 ; 04CD8  5240
    cmpi.w  #$17, d0                                ; 04CDA  0c400017
    bcs.b   loc_04C6C                               ; 04CDE  658c
    rts                                             ; 04CE0  4e75

; --------------------------------------------------------------------------------
sub_04CE2:
    move.b  #$0, d5                                 ; 04CE2  1a3c0000
    bsr.w   sub_04DFC                               ; 04CE6  61000114
    tst.w   d3                                      ; 04CEA  4a43
    bmi.b   loc_04CF4                               ; 04CEC  6b06
    move.b  #$1, d5                                 ; 04CEE  1a3c0001
    bra.b   sub_04D06                               ; 04CF2  6012
loc_04CF4:
    rts                                             ; 04CF4  4e75

; --------------------------------------------------------------------------------
sub_04CF6:
    move.b  #$0, d5                                 ; 04CF6  1a3c0000
    bsr.w   sub_04E0C                               ; 04CFA  61000110
    tst.w   d3                                      ; 04CFE  4a43
    bmi.b   loc_04CF4                               ; 04D00  6bf2
    move.b  #$2, d5                                 ; 04D02  1a3c0002

; --------------------------------------------------------------------------------
sub_04D06:
    move.w  d0, -(a7)                               ; 04D06  3f00
    bsr.b   sub_04D76                               ; 04D08  616c
    move.w  (a7)+, d0                               ; 04D0A  301f
    bsr.w   sub_04DDA                               ; 04D0C  610000cc
    lea.l   $fc00.w, a5                             ; 04D10  4bf8fc00
    cmpi.w  #$ffff, (a5)                            ; 04D14  0c55ffff
    bne.b   loc_04D1E                               ; 04D18  6604
    bsr.w   sub_04DBC                               ; 04D1A  610000a0
loc_04D1E:
    addq.w  #$1, (a5)+                              ; 04D1E  525d
    lea.l   $514a(pc), a0                           ; 04D20  41fa0428
    moveq   #$0, d2                                 ; 04D24  7400
loc_04D26:
    cmp.w   (a0)+, d0                               ; 04D26  b058
    bcc.b   loc_04D32                               ; 04D28  6408
    addq.l  #$2, a5                                 ; 04D2A  548d
    addi.w  #$10, d2                                ; 04D2C  06420010
    bra.b   loc_04D26                               ; 04D30  60f4
loc_04D32:
    addq.w  #$1, (a5)                               ; 04D32  5255
    lea.l   $fc00.w, a4                             ; 04D34  49f8fc00
    bsr.w   sub_04D50                               ; 04D38  61000016
    move.w  d0, $1a(a4)                             ; 04D3C  3940001a
    lea.l   $fc1c.w, a5                             ; 04D40  4bf8fc1c
loc_04D44:
    move.w  #$6, d1                                 ; 04D44  323c0006
loc_04D48:
    move.l  (a4)+, (a5)+                            ; 04D48  2adc
    dbra    d1, loc_04D48                           ; 04D4A  51c9fffc
    rts                                             ; 04D4E  4e75

; --------------------------------------------------------------------------------
sub_04D50:
    lea.l   $0(a4), a0                              ; 04D50  41ec0000
    bsr.b   sub_04D5C                               ; 04D54  6106
    cmp.w   $1a(a4), d0                             ; 04D56  b06c001a
    rts                                             ; 04D5A  4e75

; --------------------------------------------------------------------------------
sub_04D5C:
    moveq   #$0, d0                                 ; 04D5C  7000
    move.w  #$c, d1                                 ; 04D5E  323c000c
loc_04D62:
    move.w  (a0)+, d3                               ; 04D62  3618
    eor.w   d3, d0                                  ; 04D64  b740
    lsr.w   #$1, d0                                 ; 04D66  e248
    bcc.w   loc_04D70                               ; 04D68  64000006
    eori.w  #$8810, d0                              ; 04D6C  0a408810
loc_04D70:
    dbra    d1, loc_04D62                           ; 04D70  51c9fff0
    rts                                             ; 04D74  4e75

; --------------------------------------------------------------------------------
sub_04D76:
    lea.l   $fc00.w, a5                             ; 04D76  4bf8fc00
    lea.l   $fc1c.w, a4                             ; 04D7A  49f8fc1c
    bsr.b   sub_04D50                               ; 04D7E  61d0
    bsr.b   sub_04D96                               ; 04D80  6114
    bcs.b   loc_04D44                               ; 04D82  65c0
    lea.l   $fc00.w, a4                             ; 04D84  49f8fc00
    lea.l   $fc1c.w, a5                             ; 04D88  4bf8fc1c
    bsr.b   sub_04D50                               ; 04D8C  61c2
    bsr.b   sub_04D96                               ; 04D8E  6106
    bcs.b   loc_04D44                               ; 04D90  65b2
    bra.w   sub_04DBC                               ; 04D92  60000028

; --------------------------------------------------------------------------------
sub_04D96:
    bne.b   loc_04DB6                               ; 04D96  661e
    tst.w   d0                                      ; 04D98  4a40
    bne.b   loc_04DB0                               ; 04D9A  6614
    lea.l   $0(a4), a0                              ; 04D9C  41ec0000
    moveq   #$0, d2                                 ; 04DA0  7400
    move.w  #$5, d1                                 ; 04DA2  323c0005
loc_04DA6:
    or.l    (a0)+, d2                               ; 04DA6  8498
    dbra    d1, loc_04DA6                           ; 04DA8  51c9fffc
    tst.l   d2                                      ; 04DAC  4a82
    beq.b   loc_04DB6                               ; 04DAE  6706
loc_04DB0:
    move.w  #$1, ccr                                ; 04DB0  44fc0001
    rts                                             ; 04DB4  4e75
loc_04DB6:
    move.w  #$0, ccr                                ; 04DB6  44fc0000
    rts                                             ; 04DBA  4e75

; --------------------------------------------------------------------------------
sub_04DBC:
    lea.l   $515a(pc), a0                           ; 04DBC  41fa039c
    lea.l   $fc00.w, a1                             ; 04DC0  43f8fc00
    moveq   #$d, d1                                 ; 04DC4  720d
loc_04DC6:
    move.w  (a0)+, (a1)+                            ; 04DC6  32d8
    dbra    d1, loc_04DC6                           ; 04DC8  51c9fffc
    rts                                             ; 04DCC  4e75

; --------------------------------------------------------------------------------
sub_04DCE:
    move.b  (a0)+, d2                               ; 04DCE  1418
    beq.b   loc_04DD8                               ; 04DD0  6706
    move.b  d2, (a1)                                ; 04DD2  1282
    addq.w  #$2, a1                                 ; 04DD4  5449
    bra.b   sub_04DCE                               ; 04DD6  60f6
loc_04DD8:
    rts                                             ; 04DD8  4e75

; --------------------------------------------------------------------------------
sub_04DDA:
    move.b  $e037.w, d1                             ; 04DDA  1238e037
    cmpi.b  #$1, d5                                 ; 04DDE  0c050001
    beq.b   loc_04DE8                               ; 04DE2  6704
    move.b  $e0b7.w, d1                             ; 04DE4  1238e0b7
loc_04DE8:
    andi.w  #$ff, d1                                ; 04DE8  024100ff
    lea.l   $fc12.w, a0                             ; 04DEC  41f8fc12
    add.w   d1, d1                                  ; 04DF0  d241
    adda.w  d1, a0                                  ; 04DF2  d0c1
    cmp.w   (a0), d0                                ; 04DF4  b050
    bcs.b   loc_04DFA                               ; 04DF6  6502
    move.w  d0, (a0)                                ; 04DF8  3080
loc_04DFA:
    rts                                             ; 04DFA  4e75

; --------------------------------------------------------------------------------
sub_04DFC:
    lea.l   $e03a.w, a5                             ; 04DFC  4bf8e03a
    lea.l   $1100b5.l, a1                           ; 04E00  43f9001100b5
    move.b  $ecce.w, d1                             ; 04E06  1238ecce
    bra.b   loc_04E1A                               ; 04E0A  600e

; --------------------------------------------------------------------------------
sub_04E0C:
    lea.l   $e0ba.w, a5                             ; 04E0C  4bf8e0ba
    lea.l   $1100db.l, a1                           ; 04E10  43f9001100db
    move.b  $eccf.w, d1                             ; 04E16  1238eccf
loc_04E1A:
    ext.w   d1                                      ; 04E1A  4881
    lea.l   $51b0(pc), a3                           ; 04E1C  47fa0392
    lea.l   $a(a5), a0                              ; 04E20  41ed000a
    moveq   #$4, d3                                 ; 04E24  7604
loc_04E26:
    tst.w   -(a0)                                   ; 04E26  4a60
    bne.b   loc_04E30                               ; 04E28  6606
    dbra    d3, loc_04E26                           ; 04E2A  51cbfffa
    rts                                             ; 04E2E  4e75
loc_04E30:
    addq.w  #$1, d3                                 ; 04E30  5243
    tst.b   d5                                      ; 04E32  4a05
    beq.b   loc_04E42                               ; 04E34  670c
    lea.l   $51c4(pc), a0                           ; 04E36  41fa038c
    bsr.w   sub_04DCE                               ; 04E3A  6100ff92
    lea.l   $5e(a1), a1                             ; 04E3E  43e9005e
loc_04E42:
    moveq   #$0, d0                                 ; 04E42  7000
    moveq   #$1, d7                                 ; 04E44  7e01
loc_04E46:
    lea.l   $80(a1), a2                             ; 04E46  45e90080
    cmp.w   d3, d7                                  ; 04E4A  be43
    bhi.w   loc_04E86                               ; 04E4C  62000038
    moveq   #$0, d6                                 ; 04E50  7c00
    move.b  d7, d6                                  ; 04E52  1c07
    moveq   #$0, d4                                 ; 04E54  7800
    bsr.w   sub_04FEE                               ; 04E56  61000196
    lea.l   $6(a1), a1                              ; 04E5A  43e90006
    moveq   #$0, d6                                 ; 04E5E  7c00
    move.b  (a5), d6                                ; 04E60  1c15
    addq.w  #$1, d7                                 ; 04E62  5247
    mulu.w  d7, d6                                  ; 04E64  ccc7
    subq.w  #$1, d7                                 ; 04E66  5347
    mulu.w  #$5, d6                                 ; 04E68  ccfc0005
    add.w   d6, d0                                  ; 04E6C  d046
    moveq   #$1, d4                                 ; 04E6E  7801
    bsr.w   sub_04F2E                               ; 04E70  610000bc
    lea.l   $2(a1), a1                              ; 04E74  43e90002
    moveq   #$0, d6                                 ; 04E78  7c00
    move.b  $1(a5), d6                              ; 04E7A  1c2d0001
    add.w   d6, d1                                  ; 04E7E  d246
    moveq   #$0, d4                                 ; 04E80  7800
    bsr.w   sub_04F2E                               ; 04E82  610000aa
loc_04E86:
    lea.l   (a2), a1                                ; 04E86  43d2
    addq.l  #$2, a5                                 ; 04E88  548d
    addq.w  #$1, d7                                 ; 04E8A  5247
    cmpi.w  #$6, d7                                 ; 04E8C  0c470006
    bcs.b   loc_04E46                               ; 04E90  65b4
    tst.b   d5                                      ; 04E92  4a05
    beq.w   loc_04F0A                               ; 04E94  67000074
    move.l  a2, d2                                  ; 04E98  240a
    andi.l  #$100fff, d2                            ; 04E9A  028200100fff
    addi.w  #$f000, d2                              ; 04EA0  0642f000
    movea.l d2, a2                                  ; 04EA4  2442
    lea.l   $180(a2), a1                            ; 04EA6  43ea0180
    lea.l   $51d6(pc), a0                           ; 04EAA  41fa032a
    bsr.w   sub_04DCE                               ; 04EAE  6100ff1e
    move.w  d0, d6                                  ; 04EB2  3c00
    moveq   #$1, d4                                 ; 04EB4  7801
    bsr.w   sub_04F2E                               ; 04EB6  61000076
    lea.l   $280(a2), a1                            ; 04EBA  43ea0280
    lea.l   $51e3(pc), a0                           ; 04EBE  41fa0323
    bsr.w   sub_04DCE                               ; 04EC2  6100ff0a
    move.w  d1, d6                                  ; 04EC6  3c01
    moveq   #$0, d4                                 ; 04EC8  7800
    bsr.w   sub_04F2E                               ; 04ECA  61000062
    lea.l   $51f2(pc), a0                           ; 04ECE  41fa0322
    lea.l   $d33a.l, a1                             ; 04ED2  43f90000d33a
    move.w  (a1), d6                                ; 04ED8  3c11
    lea.l   $d343.l, a1                             ; 04EDA  43f90000d343
    btst.l  d6, (a1)                                ; 04EE0  0d11
    beq.b   loc_04EE8                               ; 04EE2  6704
    lea.l   $5200(pc), a0                           ; 04EE4  41fa031a
loc_04EE8:
    lea.l   $480(a2), a1                            ; 04EE8  43ea0480
    cmpi.b  #$1, d5                                 ; 04EEC  0c050001
    beq.b   loc_04EF6                               ; 04EF0  6704
    lea.l   $488(a2), a1                            ; 04EF2  43ea0488
loc_04EF6:
    bsr.w   sub_04DCE                               ; 04EF6  6100fed6
    moveq   #$2, d4                                 ; 04EFA  7802
    lea.l   $590(a2), a1                            ; 04EFC  43ea0590
    cmpi.b  #$2, d5                                 ; 04F00  0c050002
    beq.b   loc_04F0A                               ; 04F04  6704
    lea.l   $588(a2), a1                            ; 04F06  43ea0588
loc_04F0A:
    ext.l   d0                                      ; 04F0A  48c0
    divu.w  d1, d0                                  ; 04F0C  80c1
    swap    d0                                      ; 04F0E  4840
    add.w   d0, d0                                  ; 04F10  d040
    cmp.w   d1, d0                                  ; 04F12  b041
    bcs.b   loc_04F1C                               ; 04F14  6506
    addi.l  #$10000, d0                             ; 04F16  068000010000
loc_04F1C:
    swap    d0                                      ; 04F1C  4840
    cmpi.w  #$2, d4                                 ; 04F1E  0c440002
    bne.b   loc_04F28                               ; 04F22  6604
    addi.w  #$12c, d0                               ; 04F24  0640012c
loc_04F28:
    add.w   d0, d2                                  ; 04F28  d440
    move.w  d0, d6                                  ; 04F2A  3c00
    ext.l   d6                                      ; 04F2C  48c6

; --------------------------------------------------------------------------------
sub_04F2E:
    tst.b   d5                                      ; 04F2E  4a05
    bne.b   loc_04F34                               ; 04F30  6602
    rts                                             ; 04F32  4e75
loc_04F34:
    ext.l   d6                                      ; 04F34  48c6
    tst.w   d4                                      ; 04F36  4a44
    beq.b   loc_04F64                               ; 04F38  672a
    divu.w  #$3e8, d6                               ; 04F3A  8cfc03e8
    beq.w   loc_04F5E                               ; 04F3E  6700001e
    cmpi.w  #$2, d4                                 ; 04F42  0c440002
    bne.b   loc_04F54                               ; 04F46  660c
    move.b  (a3, d6.w), (a1)                        ; 04F48  12b36000
    move.b  $a(a3, d6.w), $80(a1)                   ; 04F4C  1373600a0080
    bra.b   loc_04F5A                               ; 04F52  6006
loc_04F54:
    addi.b  #$30, d6                                ; 04F54  06060030
    move.b  d6, (a1)                                ; 04F58  1286
loc_04F5A:
    bset.b  #$1f, d4                                ; 04F5A  08c4001f
loc_04F5E:
    addq.l  #$2, a1                                 ; 04F5E  5489
    swap    d6                                      ; 04F60  4846
    ext.l   d6                                      ; 04F62  48c6
loc_04F64:
    divu.w  #$64, d6                                ; 04F64  8cfc0064
    bne.b   loc_04F70                               ; 04F68  6606
    btst.b  #$1f, d4                                ; 04F6A  0804001f
    beq.b   loc_04F8C                               ; 04F6E  671c
loc_04F70:
    cmpi.w  #$2, d4                                 ; 04F70  0c440002
    bne.b   loc_04F82                               ; 04F74  660c
    move.b  (a3, d6.w), (a1)                        ; 04F76  12b36000
    move.b  $a(a3, d6.w), $80(a1)                   ; 04F7A  1373600a0080
    bra.b   loc_04F88                               ; 04F80  6006
loc_04F82:
    addi.b  #$30, d6                                ; 04F82  06060030
    move.b  d6, (a1)                                ; 04F86  1286
loc_04F88:
    bset.b  #$1f, d4                                ; 04F88  08c4001f
loc_04F8C:
    addq.l  #$2, a1                                 ; 04F8C  5489
    swap    d6                                      ; 04F8E  4846
    ext.l   d6                                      ; 04F90  48c6
    divu.w  #$a, d6                                 ; 04F92  8cfc000a
    cmpi.w  #$1, d4                                 ; 04F96  0c440001
    bhi.b   loc_04FB0                               ; 04F9A  6214
    beq.b   loc_04FA8                               ; 04F9C  670a
    tst.w   d6                                      ; 04F9E  4a46
    bne.b   loc_04FA8                               ; 04FA0  6606
    btst.b  #$1f, d4                                ; 04FA2  0804001f
    beq.b   loc_04FBA                               ; 04FA6  6712
loc_04FA8:
    addi.b  #$30, d6                                ; 04FA8  06060030
    move.b  d6, (a1)                                ; 04FAC  1286
    bra.b   loc_04FBA                               ; 04FAE  600a
loc_04FB0:
    move.b  (a3, d6.w), (a1)                        ; 04FB0  12b36000
    move.b  $a(a3, d6.w), $80(a1)                   ; 04FB4  1373600a0080
loc_04FBA:
    addq.l  #$2, a1                                 ; 04FBA  5489
    swap    d6                                      ; 04FBC  4846
    cmpi.w  #$1, d4                                 ; 04FBE  0c440001
    bcs.b   loc_04FE0                               ; 04FC2  651c
    beq.b   loc_04FDA                               ; 04FC4  6714
    move.b  #$2e, $80(a1)                           ; 04FC6  137c002e0080
    addq.l  #$2, a1                                 ; 04FCC  5489
    move.b  (a3, d6.w), (a1)                        ; 04FCE  12b36000
    move.b  $a(a3, d6.w), $80(a1)                   ; 04FD2  1373600a0080
    bra.b   loc_04FE6                               ; 04FD8  600c
loc_04FDA:
    move.b  #$2e, (a1)                              ; 04FDA  12bc002e
    addq.l  #$2, a1                                 ; 04FDE  5489
loc_04FE0:
    addi.b  #$30, d6                                ; 04FE0  06060030
    move.b  d6, (a1)                                ; 04FE4  1286
loc_04FE6:
    addq.l  #$2, a1                                 ; 04FE6  5489
    bclr.b  #$1f, d4                                ; 04FE8  0884001f
loc_04FEC:
    rts                                             ; 04FEC  4e75

; --------------------------------------------------------------------------------
sub_04FEE:
    tst.b   d5                                      ; 04FEE  4a05
    beq.b   loc_04FEC                               ; 04FF0  67fa
    move.w  d6, -(a7)                               ; 04FF2  3f06
    lea.l   $d33a.l, a0                             ; 04FF4  41f90000d33a
    move.w  (a0), d6                                ; 04FFA  3c10
    lea.l   $d343.l, a0                             ; 04FFC  41f90000d343
    btst.l  d6, (a0)                                ; 05002  0d10
    beq.b   loc_0500C                               ; 05004  6706
    move.w  (a7)+, d6                               ; 05006  3c1f
    addq.l  #$4, a1                                 ; 05008  5889
    bra.b   loc_04FE0                               ; 0500A  60d4
loc_0500C:
    move.w  (a7)+, d6                               ; 0500C  3c1f
    addq.l  #$2, a1                                 ; 0500E  5489
    add.b   d6, d6                                  ; 05010  dc06
    subq.b  #$1, d6                                 ; 05012  5306
    addi.b  #$30, d6                                ; 05014  06060030
    move.b  d6, (a1)                                ; 05018  1286
    addq.l  #$4, a1                                 ; 0501A  5889
    cmpi.b  #$39, d6                                ; 0501C  0c060039
    beq.b   loc_0502C                               ; 05020  670a
    move.b  #$2d, -$2(a1)                           ; 05022  137c002dfffe
    addq.b  #$1, d6                                 ; 05028  5206
    move.b  d6, (a1)                                ; 0502A  1286
loc_0502C:
    rts                                             ; 0502C  4e75

; --------------------------------------------------------------------------------
sub_0502E:
    move.b  $e037.w, d7                             ; 0502E  1e38e037
    move.b  $e0b7.w, d6                             ; 05032  1c38e0b7
    lea.l   $110030.l, a0                           ; 05036  41f900110030
    move.l  #$1b0013, d0                            ; 0503C  203c001b0013
    move.b  d7, d1                                  ; 05042  1207
    bsr.b   sub_05094                               ; 05044  614e
    lea.l   $110058.l, a0                           ; 05046  41f900110058
    move.l  #$1b0013, d0                            ; 0504C  203c001b0013
    move.b  d6, d1                                  ; 05052  1206
    bsr.b   sub_05094                               ; 05054  613e
    lea.l   $110000.l, a0                           ; 05056  41f900110000
    move.l  #$13000f, d0                            ; 0505C  203c0013000f
    moveq   #$4, d1                                 ; 05062  7204
    bsr.b   sub_05094                               ; 05064  612e
    lea.l   $110196.l, a0                           ; 05066  41f900110196
    move.l  #$f0002, d0                             ; 0506C  203c000f0002
    moveq   #$3, d1                                 ; 05072  7203
    bsr.b   sub_05094                               ; 05074  611e
    lea.l   $110182.l, a0                           ; 05076  41f900110182
    move.l  #$10002, d0                             ; 0507C  203c00010002
    moveq   #$3, d1                                 ; 05082  7203
    bsr.b   sub_05094                               ; 05084  610e
    lea.l   $110286.l, a0                           ; 05086  41f900110286
    move.l  #$d0002, d0                             ; 0508C  203c000d0002
    moveq   #$3, d1                                 ; 05092  7203

; --------------------------------------------------------------------------------
sub_05094:
    add.b   d1, d1                                  ; 05094  d201
    lsl.w   #$8, d1                                 ; 05096  e149
    swap    d0                                      ; 05098  4840
loc_0509A:
    swap    d0                                      ; 0509A  4840
    move.w  d0, d2                                  ; 0509C  3400
    movea.l a0, a1                                  ; 0509E  2248
loc_050A0:
    move.w  d1, (a0)+                               ; 050A0  30c1
    dbra    d0, loc_050A0                           ; 050A2  51c8fffc
    move.w  d2, d0                                  ; 050A6  3002
    lea.l   $80(a1), a0                             ; 050A8  41e90080
    swap    d0                                      ; 050AC  4840
    dbra    d0, loc_0509A                           ; 050AE  51c8ffea
    rts                                             ; 050B2  4e75

; --------------------------------------------------------------------------------
sub_050B4:
    lea.l   $100c00.l, a1                           ; 050B4  43f900100c00
    adda.w  (a0)+, a1                               ; 050BA  d2d8
    move.l  (a0)+, d7                               ; 050BC  2e18
    movea.l (a0)+, a2                               ; 050BE  2458
    move.w  d7, d6                                  ; 050C0  3c07
    swap    d7                                      ; 050C2  4847
loc_050C4:
    swap    d7                                      ; 050C4  4847
    lea.l   (a1), a3                                ; 050C6  47d1
loc_050C8:
    move.w  (a2)+, (a1)+                            ; 050C8  32da
    dbra    d7, loc_050C8                           ; 050CA  51cffffc
    lea.l   $80(a3), a1                             ; 050CE  43eb0080
    move.w  d6, d7                                  ; 050D2  3e06
    swap    d7                                      ; 050D4  4847
    dbra    d7, loc_050C4                           ; 050D6  51cfffec
    rts                                             ; 050DA  4e75
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 050DC
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$0035; 050EC
    dc.w    $0FFF,$0F00,$0F00,$0F00,$0F00,$0F00,$0000,$0000; 050FC
    dc.w    $0FFF,$000F,$000F,$000F,$000F,$000F,$0000,$0000; 0510C
    dc.w    $0FFF,$00F0,$00F0,$00F0,$00F0,$00F0,$0000,$0000; 0511C
    dc.w    $0FFF,$0EEE,$0000,$0000,$0000,$0000,$0000,$0000; 0512C
    dc.w    $5AEF,$17BC,$659B,$648A,$1378,$6157,$1045,$03E8; 0513C
    dc.w    $0258,$0226,$01F4,$01C2,$0190,$015E,$012C,$0256; 0514C
    dc.w    $0002,$0021,$0018,$001A,$0037,$0052,$00B0,$00C8; 0515C
    dc.w    $01F4,$01F4,$01F4,$0000,$0000,$0000,$5188,$1300; 0516C
    dc.w    $0000,$5192,$1400,$0000,$519C,$1500         ; 0517C

script_05188:                    ; 05188  script de 8 bytes por passo, 1 passos
    dc.w    1
    ; dur   1  flags 1  dx   -6  dy    0  quadro  450
    dc.b    $01,$01,$FF,$FA,$00,$00,$01,$C2

script_05192:                    ; 05192  script de 8 bytes por passo, 1 passos
    dc.w    1
    ; dur   1  flags 1  dx   -5  dy    0  quadro  451
    dc.b    $01,$01,$FF,$FB,$00,$00,$01,$C3

script_0519C:                    ; 0519C  script de 8 bytes por passo, 1 passos
    dc.w    1
    ; dur   1  flags 1  dx   -5  dy    0  quadro  452
    dc.b    $01,$01,$FF,$FB,$00,$00,$01,$C4

script_051A6:                    ; 051A6  script de 8 bytes por passo, 1 passos
    dc.w    1
    ; dur  16  flags 0  dx    3  dy    0  quadro 1056
    dc.b    $10,$00,$00,$03,$00,$00,$04,$20
    dc.w    $6061,$6263,$6465,$6667,$6860,$696A,$6B6C,$6D6E; 051B0
    dc.w    $6F70,$7172,$5354,$4147,$4520,$5343,$4F52,$4520; 051C0
    dc.w    $4445,$4154,$4800,$544F,$5441,$4C20,$5343,$4F52; 051D0
    dc.w    $4520,$0055,$5345,$4420,$504C,$4159,$4552,$2020; 051E0
    dc.w    $2000,$594F,$5552,$2053,$5452,$454E,$4754,$4800; 051F0
    dc.w    $2020,$2048,$454E,$5341,$4348,$4900,$2020,$4752; 05200
    dc.w    $4541,$5421,$2020,$0057,$4F4E,$4445,$5246,$554C; 05210
    dc.w    $2100,$2050,$4552,$4645,$4354,$2120,$0054,$4F50; 05220
    dc.w    $0050,$5453,$2E00,$101A,$0823,$0012,$1E09,$1B00; 05230
    dc.w    $131E,$091B,$001C,$2914,$0476,$7778,$797A,$001D; 05240
    dc.w    $2914,$047B,$7C7D,$7E7F,$001E,$2414,$0F80,$8182; 05250
    dc.w    $8384,$8586,$8788,$898A,$8A8A,$8B8C,$8D00,$1F24; 05260
    dc.w    $140F,$8E61,$6060,$8F75,$7590,$9192,$9394,$7575; 05270
    dc.w    $9596,$0020,$2414,$0F97,$6A69,$6998,$7575,$999A; 05280
    dc.w    $7575,$7575,$759B,$9C00,$2124,$140F,$9D75,$8F61; 05290
    dc.w    $6060,$7590,$9E9F,$9F75,$7575,$95A0,$0022,$2414; 052A0
    dc.w    $0FA1,$7598,$6A69,$6975,$999A,$7575,$7575,$759B; 052B0
    dc.w    $A200,$2324,$140F,$A375,$8F75,$6660,$7590,$9E9F; 052C0
    dc.w    $7575,$7575,$95A2,$0024,$2414,$0FA4,$7598,$756F; 052D0
    dc.w    $6975,$999A,$7575,$7575,$759B,$A500,$2524,$140F; 052E0
    dc.w    $A675,$8F75,$6565,$7590,$9E75,$7575,$7575,$95A7; 052F0
    dc.w    $0026,$2414,$0FA8,$7598,$756E,$6E75,$999A,$7575; 05300
    dc.w    $7575,$759B,$A900,$2724,$140F,$AA75,$8F75,$6560; 05310
    dc.w    $75AB,$AC75,$7575,$7575,$95AD,$0028,$2414,$0FAE; 05320
    dc.w    $7598,$756E,$6975,$AFB0,$7575,$7575,$759B,$B100; 05330
    dc.w    $2924,$140F,$B275,$8F75,$6465,$75B3,$B475,$7575; 05340
    dc.w    $7575,$95A2,$002A,$2414,$0FB5,$7598,$756D,$6E75; 05350
    dc.w    $B6B7,$7575,$7575,$759B,$B800,$2B24,$140F,$A475; 05360
    dc.w    $8F75,$6460,$75B9,$BA75,$7575,$7575,$95B8,$002C; 05370
    dc.w    $2414,$0FBB,$7598,$756D,$6975,$BCBD,$7575,$7575; 05380
    dc.w    $759B,$BE00,$2D24,$140F,$BF75,$8F75,$6365,$75C0; 05390
    dc.w    $C175,$7575,$7575,$95C2,$002E,$2414,$0FC3,$7598; 053A0
    dc.w    $756C,$6E75,$C4C5,$7575,$7575,$759B,$C600,$2F24; 053B0
    dc.w    $140F,$C7C8,$8283,$8485,$8687,$8889,$8A8A,$8AC9; 053C0
    dc.w    $CACB,$0000,$4E71,$4E71                     ; 053D0
