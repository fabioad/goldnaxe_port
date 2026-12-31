; ====================================================================================================
; Golden Axe (Sega System 16B) - Decoracao animada: olhos, penas, nuvens e mar
; ROM do 68000: $0B098 a $0B64F
; A6 = objeto em execucao; campos e variaveis identificados aparecem nos comentarios.
; ====================================================================================================

; --------------------------------------------------------------------------------
; Manipulador de objeto.
olho_ou_pedra_do_cenario:
    cmpi.w  #$1260, $ed32.w                         ; 0B098  0c781260ed32  camera_x
    bcs.b   loc_0B0AA                               ; 0B09E  650a
    cmpi.b  #$3, $ed4a.w                            ; 0B0A0  0c380003ed4a  fase
    bne.b   loc_0B0AA                               ; 0B0A6  6602
    bsr.b   sub_0B0E2                               ; 0B0A8  6138
loc_0B0AA:
    jsr     restaura_posicao                        ; 0B0AA  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    cmpi.b  #$4, $ed4a.w                            ; 0B0B0  0c380004ed4a  fase
    bne.b   loc_0B0D6                               ; 0B0B6  661e
    tst.b   $23(a6)                                 ; 0B0B8  4a2e0023  passo_do_script
    bne.b   loc_0B0D6                               ; 0B0BC  6618
    cmpi.b  #$1, $24(a6)                            ; 0B0BE  0c2e00010024  duracao_do_passo
    bne.b   loc_0B0D6                               ; 0B0C4  6610
    jsr     aleatorio                               ; 0B0C6  4eb90000465a  Gerador pseudoaleatorio.
    andi.w  #$3f, d0                                ; 0B0CC  0240003f
    beq.b   loc_0B0D6                               ; 0B0D0  6704
    addq.b  #$1, $24(a6)                            ; 0B0D2  522e0024  duracao_do_passo
loc_0B0D6:
    jsr     script_simples_salvando                 ; 0B0D6  4eb90000be22  Salva a posicao base e cai em $BE34.
    jmp     desenha_no_fundo                        ; 0B0DC  4ef900004458

; --------------------------------------------------------------------------------
sub_0B0E2:
    cmpi.w  #$1300, $ed32.w                         ; 0B0E2  0c781300ed32  camera_x
    bcs.b   loc_0B112                               ; 0B0E8  6528
    addq.w  #$1, $3a(a6)                            ; 0B0EA  526e003a
    cmpi.w  #$78, $3a(a6)                           ; 0B0EE  0c6e0078003a
    bcs.b   loc_0B112                               ; 0B0F4  651c
    cmpi.w  #$30c, $3a(a6)                          ; 0B0F6  0c6e030c003a
    bcc.b   loc_0B114                               ; 0B0FC  6416
    move.w  $3a(a6), d0                             ; 0B0FE  302e003a
    andi.w  #$7, d0                                 ; 0B102  02400007
    bne.b   loc_0B112                               ; 0B106  660a
    lea.l   $40(a6), a5                             ; 0B108  4bee0040  vel_x
    exg.l   a5, a6                                  ; 0B10C  cb4e
    bsr.b   sub_0B156                               ; 0B10E  6146
    exg.l   a5, a6                                  ; 0B110  cb4e
loc_0B112:
    rts                                             ; 0B112  4e75
loc_0B114:
    subq.w  #$1, $3a(a6)                            ; 0B114  536e003a
    cmpi.w  #$13c0, $ed32.w                         ; 0B118  0c7813c0ed32  camera_x
    bcs.b   loc_0B146                               ; 0B11E  6526
    addq.w  #$1, $38(a6)                            ; 0B120  526e0038  registro_de_ia
    cmpi.w  #$5a, $38(a6)                           ; 0B124  0c6e005a0038  registro_de_ia
    bcs.b   loc_0B146                               ; 0B12A  651a
    cmpi.w  #$5dc, $38(a6)                          ; 0B12C  0c6e05dc0038  registro_de_ia
    bcs.b   loc_0B13A                               ; 0B132  6506
    subq.w  #$1, $38(a6)                            ; 0B134  536e0038  registro_de_ia
    bra.b   loc_0B146                               ; 0B138  600c
loc_0B13A:
    jsr     aleatorio                               ; 0B13A  4eb90000465a  Gerador pseudoaleatorio.
    andi.w  #$f, d0                                 ; 0B140  0240000f
    beq.b   loc_0B148                               ; 0B144  6702
loc_0B146:
    rts                                             ; 0B146  4e75
loc_0B148:
    lea.l   $40(a6), a5                             ; 0B148  4bee0040  vel_x
    exg.l   a5, a6                                  ; 0B14C  cb4e
    bsr.w   sub_0B1D2                               ; 0B14E  61000082
    exg.l   a5, a6                                  ; 0B152  cb4e
    rts                                             ; 0B154  4e75

; --------------------------------------------------------------------------------
sub_0B156:
    moveq   #$f, d7                                 ; 0B156  7e0f
loc_0B158:
    tst.w   $0(a6)                                  ; 0B158  4a6e0000  flags
    bpl.b   loc_0B168                               ; 0B15C  6a0a
    lea.l   $40(a6), a6                             ; 0B15E  4dee0040  vel_x
    dbra    d7, loc_0B158                           ; 0B162  51cffff4
    rts                                             ; 0B166  4e75
loc_0B168:
    move.w  #$8000, $0(a6)                          ; 0B168  3d7c80000000  flags
    lea.l   $b258(pc), a0                           ; 0B16E  41fa00e8  pena_caindo
    move.l  a0, $2(a6)                              ; 0B172  2d480002  manipulador
    move.b  #$2, $9(a6)                             ; 0B176  1d7c00020009  ordem_de_desenho
    move.b  #$3, $d(a6)                             ; 0B17C  1d7c0003000d
    lea.l   $cc60(pc), a0                           ; 0B182  41fa1adc  script_0CC60
    move.l  a0, $28(a6)                             ; 0B186  2d480028  script
    clr.b   $23(a6)                                 ; 0B18A  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 0B18E  1d7c00010024  duracao_do_passo
    move.b  #$6e, $b(a6)                            ; 0B194  1d7c006e000b  paleta
    move.w  $ed32.w, d0                             ; 0B19A  3038ed32  camera_x
    addi.w  #$180, d0                               ; 0B19E  06400180
    move.w  d0, $2c(a6)                             ; 0B1A2  3d40002c  x_base
    move.w  #$10a0, $30(a6)                         ; 0B1A6  3d7c10a00030  z_base
    jsr     aleatorio                               ; 0B1AC  4eb90000465a  Gerador pseudoaleatorio.
    andi.w  #$ff, d0                                ; 0B1B2  024000ff
    addi.w  #$11c0, d0                              ; 0B1B6  064011c0
    move.w  d0, $34(a6)                             ; 0B1BA  3d400034  y_base
    btst.b  #$0, $8(a6)                             ; 0B1BE  082e00000008  numero_do_slot
    beq.b   loc_0B1CC                               ; 0B1C4  6706
    move.b  #$20, $c(a6)                            ; 0B1C6  1d7c0020000c  direcao(b7)/costas(b4)
loc_0B1CC:
    jmp     aloca_paleta                            ; 0B1CC  4ef900003f6e

; --------------------------------------------------------------------------------
sub_0B1D2:
    moveq   #$7, d7                                 ; 0B1D2  7e07
loc_0B1D4:
    tst.w   $0(a6)                                  ; 0B1D4  4a6e0000  flags
    bpl.b   loc_0B1E4                               ; 0B1D8  6a0a
    lea.l   $40(a6), a6                             ; 0B1DA  4dee0040  vel_x
    dbra    d7, loc_0B1D4                           ; 0B1DE  51cffff4
    rts                                             ; 0B1E2  4e75
loc_0B1E4:
    move.w  #$8000, $0(a6)                          ; 0B1E4  3d7c80000000  flags
    lea.l   $b284(pc), a0                           ; 0B1EA  41fa0098  nuvem_rosa
    move.l  a0, $2(a6)                              ; 0B1EE  2d480002  manipulador
    move.b  #$2, $9(a6)                             ; 0B1F2  1d7c00020009  ordem_de_desenho
    move.b  #$3, $d(a6)                             ; 0B1F8  1d7c0003000d
    lea.l   $cc6a(pc), a0                           ; 0B1FE  41fa1a6a  script_0CC6A
    btst.b  #$0, $8(a6)                             ; 0B202  082e00000008  numero_do_slot
    beq.b   loc_0B20E                               ; 0B208  6704
    lea.l   $cc74(pc), a0                           ; 0B20A  41fa1a68  script_0CC74
loc_0B20E:
    move.l  a0, $28(a6)                             ; 0B20E  2d480028  script
    clr.b   $23(a6)                                 ; 0B212  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 0B216  1d7c00010024  duracao_do_passo
    move.b  #$76, $b(a6)                            ; 0B21C  1d7c0076000b  paleta
    move.w  $ed32.w, d0                             ; 0B222  3038ed32  camera_x
    addi.w  #$180, d0                               ; 0B226  06400180
    move.w  d0, $2c(a6)                             ; 0B22A  3d40002c  x_base
    move.w  #$10a0, $30(a6)                         ; 0B22E  3d7c10a00030  z_base
    jsr     aleatorio                               ; 0B234  4eb90000465a  Gerador pseudoaleatorio.
    andi.w  #$ff, d0                                ; 0B23A  024000ff
    addi.w  #$1180, d0                              ; 0B23E  06401180
    move.w  d0, $34(a6)                             ; 0B242  3d400034  y_base
    andi.b  #$1f, d1                                ; 0B246  0201001f
    move.b  d1, $e(a6)                              ; 0B24A  1d41000e
    clr.b   $c(a6)                                  ; 0B24E  422e000c  direcao(b7)/costas(b4)
    jmp     aloca_paleta                            ; 0B252  4ef900003f6e

; --------------------------------------------------------------------------------
; Manipulador de objeto.
pena_caindo:
    jsr     restaura_posicao                        ; 0B258  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    move.w  $ed32.w, d0                             ; 0B25E  3038ed32  camera_x
    subi.w  #$20, d0                                ; 0B262  04400020
    cmp.w   $10(a6), d0                             ; 0B266  b06e0010  x
    bcs.b   loc_0B276                               ; 0B26A  650a
    clr.w   $0(a6)                                  ; 0B26C  426e0000  flags
    jmp     libera_paleta                           ; 0B270  4ef90000400e
loc_0B276:
    move.l  #$fff40000, d0                          ; 0B276  203cfff40000
    move.l  #$30000, d1                             ; 0B27C  223c00030000
    bra.b   loc_0B2AE                               ; 0B282  602a

; --------------------------------------------------------------------------------
; Manipulador de objeto.
nuvem_rosa:
    jsr     restaura_posicao                        ; 0B284  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    move.w  $ed32.w, d0                             ; 0B28A  3038ed32  camera_x
    subi.w  #$30, d0                                ; 0B28E  04400030
    cmp.w   $10(a6), d0                             ; 0B292  b06e0010  x
    bcs.b   loc_0B2A2                               ; 0B296  650a
    clr.w   $0(a6)                                  ; 0B298  426e0000  flags
    jmp     libera_paleta                           ; 0B29C  4ef90000400e
loc_0B2A2:
    move.l  #$fff70000, d0                          ; 0B2A2  203cfff70000
    move.l  #$22000, d1                             ; 0B2A8  223c00022000
loc_0B2AE:
    add.l   d0, $10(a6)                             ; 0B2AE  d1ae0010  x
    add.l   d1, $18(a6)                             ; 0B2B2  d3ae0018  y
    jsr     script_simples_salvando                 ; 0B2B6  4eb90000be22  Salva a posicao base e cai em $BE34.
    tst.w   $ed48.w                                 ; 0B2BC  4a78ed48
    beq.b   loc_0B2CA                               ; 0B2C0  6708
    move.w  $d478.w, d0                             ; 0B2C2  3038d478
    add.w   d0, $18(a6)                             ; 0B2C6  d16e0018  y
loc_0B2CA:
    jmp     desenha_no_fundo                        ; 0B2CA  4ef900004458

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_0B2D0:
    lea.l   $e100.w, a6                             ; 0B2D0  4df8e100  objetos_pequenos
    moveq   #$0, d6                                 ; 0B2D4  7c00
    moveq   #$f, d7                                 ; 0B2D6  7e0f
loc_0B2D8:
    movem.w d6-d7, -(a7)                            ; 0B2D8  48a70300
    move.w  #$8000, $0(a6)                          ; 0B2DC  3d7c80000000  flags
    lea.l   $b32e(pc), a0                           ; 0B2E2  41fa004a  mar
    move.l  a0, $2(a6)                              ; 0B2E6  2d480002  manipulador
    move.b  #$2, $9(a6)                             ; 0B2EA  1d7c00020009  ordem_de_desenho
    move.b  #$21, $b(a6)                            ; 0B2F0  1d7c0021000b  paleta
    move.b  d6, $22(a6)                             ; 0B2F6  1d460022  estado
    move.w  #$1100, $30(a6)                         ; 0B2FA  3d7c11000030  z_base
    move.w  #$13d0, $34(a6)                         ; 0B300  3d7c13d00034  y_base
    lea.l   $ce4e(pc), a0                           ; 0B306  41fa1b46  script_0CE4E
    move.l  a0, $28(a6)                             ; 0B30A  2d480028  script
    clr.b   $23(a6)                                 ; 0B30E  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 0B312  1d7c00010024  duracao_do_passo
    jsr     aloca_paleta                            ; 0B318  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    movem.w (a7)+, d6-d7                            ; 0B31E  4c9f00c0
    lea.l   $40(a6), a6                             ; 0B322  4dee0040  vel_x
    addq.w  #$1, d6                                 ; 0B326  5246
    dbra    d7, loc_0B2D8                           ; 0B328  51cfffae
    rts                                             ; 0B32C  4e75

; --------------------------------------------------------------------------------
; Manipulador de objeto.
mar:
    jsr     restaura_posicao                        ; 0B32E  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    cmpi.w  #$25e0, $ed3c.w                         ; 0B334  0c7825e0ed3c
    bcs.b   loc_0B34A                               ; 0B33A  650e
    clr.w   $ed48.w                                 ; 0B33C  4278ed48
    clr.w   $0(a6)                                  ; 0B340  426e0000  flags
    jmp     libera_paleta                           ; 0B344  4ef90000400e
loc_0B34A:
    cmpi.w  #$1350, $ed32.w                         ; 0B34A  0c781350ed32  camera_x
    bcs.b   loc_0B3CA                               ; 0B350  6578
    tst.b   $ed09.w                                 ; 0B352  4a38ed09
    bne.b   loc_0B37C                               ; 0B356  6624
    addq.b  #$1, $f(a6)                             ; 0B358  522e000f  fase_de_decisao
    move.b  $f(a6), d1                              ; 0B35C  122e000f  fase_de_decisao
    andi.w  #$7f, d1                                ; 0B360  0241007f
    lsr.w   #$3, d1                                 ; 0B364  e649
    btst.b  #$3, d1                                 ; 0B366  08010003
    beq.b   loc_0B372                               ; 0B36A  6706
    neg.w   d1                                      ; 0B36C  4441
    addi.w  #$10, d1                                ; 0B36E  06410010
loc_0B372:
    tst.b   $ec9f.w                                 ; 0B372  4a38ec9f  magia_em_curso
    bne.b   loc_0B37C                               ; 0B376  6604
    move.w  d1, $ed48.w                             ; 0B378  31c1ed48
loc_0B37C:
    lea.l   $ce58(pc), a0                           ; 0B37C  41fa1ada  script_0CE58
    move.l  a0, $28(a6)                             ; 0B380  2d480028  script
    moveq   #$0, d0                                 ; 0B384  7000
    move.b  $22(a6), d0                             ; 0B386  102e0022  estado
    move.w  #$38, d1                                ; 0B38A  323c0038
    mulu.w  d1, d0                                  ; 0B38E  c0c1
    addi.w  #$1358, d0                              ; 0B390  06401358
    move.w  d0, $10(a6)                             ; 0B394  3d400010  x
    moveq   #$0, d0                                 ; 0B398  7000
    move.b  $38(a6), d0                             ; 0B39A  102e0038  registro_de_ia
    addq.w  #$2, d0                                 ; 0B39E  5440
    cmp.w   d1, d0                                  ; 0B3A0  b041
    bcs.b   loc_0B3A6                               ; 0B3A2  6502
    sub.w   d1, d0                                  ; 0B3A4  9041
loc_0B3A6:
    move.b  d0, $38(a6)                             ; 0B3A6  1d400038  registro_de_ia
    sub.w   d0, $10(a6)                             ; 0B3AA  916e0010  x
    move.w  $18(a6), d0                             ; 0B3AE  302e0018  y
    move.w  #$13a0, d1                              ; 0B3B2  323c13a0
    cmp.w   d1, d0                                  ; 0B3B6  b041
    bls.b   loc_0B3C8                               ; 0B3B8  630e
    move.w  $ec2a.w, d1                             ; 0B3BA  3238ec2a  contador_de_quadros
    andi.w  #$7, d1                                 ; 0B3BE  02410007
    bne.b   loc_0B3CA                               ; 0B3C2  6606
    subq.w  #$1, d0                                 ; 0B3C4  5340
    bra.b   loc_0B3CA                               ; 0B3C6  6002
loc_0B3C8:
    move.w  d1, d0                                  ; 0B3C8  3001
loc_0B3CA:
    move.w  d0, $18(a6)                             ; 0B3CA  3d400018  y
    jsr     script_simples_salvando                 ; 0B3CE  4eb90000be22  Salva a posicao base e cai em $BE34.
    move.w  $ed48.w, d0                             ; 0B3D4  3038ed48
    add.w   d0, d0                                  ; 0B3D8  d040
    add.w   d0, $18(a6)                             ; 0B3DA  d16e0018  y
    jmp     desenha_no_fundo                        ; 0B3DE  4ef900004458
loc_0B3E4:
    lea.l   $e100.w, a6                             ; 0B3E4  4df8e100  objetos_pequenos
    move.w  #$8000, $0(a6)                          ; 0B3E8  3d7c80000000  flags
    lea.l   $b650(pc), a0                           ; 0B3EE  41fa0260  rainha_presa
    move.l  a0, $2(a6)                              ; 0B3F2  2d480002  manipulador
    move.b  #$2, $9(a6)                             ; 0B3F6  1d7c00020009  ordem_de_desenho
    move.b  #$0, $d(a6)                             ; 0B3FC  1d7c0000000d
    move.b  #$5a, $b(a6)                            ; 0B402  1d7c005a000b  paleta
    move.w  #$1590, $2c(a6)                         ; 0B408  3d7c1590002c  x_base
    move.w  #$1008, $30(a6)                         ; 0B40E  3d7c10080030  z_base
    move.w  #$1244, $34(a6)                         ; 0B414  3d7c12440034  y_base
    lea.l   $d066(pc), a0                           ; 0B41A  41fa1c4a  script_0D066
    move.l  a0, $28(a6)                             ; 0B41E  2d480028  script
    clr.b   $23(a6)                                 ; 0B422  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 0B426  1d7c00010024  duracao_do_passo
    jsr     aloca_paleta                            ; 0B42C  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    lea.l   $40(a6), a6                             ; 0B432  4dee0040  vel_x
    move.w  #$8000, $0(a6)                          ; 0B436  3d7c80000000  flags
    lea.l   $b800(pc), a0                           ; 0B43C  41fa03c2  corrente_a
    move.l  a0, $2(a6)                              ; 0B440  2d480002  manipulador
    move.b  #$2, $9(a6)                             ; 0B444  1d7c00020009  ordem_de_desenho
    move.b  #$0, $d(a6)                             ; 0B44A  1d7c0000000d
    lea.l   $d16c(pc), a0                           ; 0B450  41fa1d1a  script_0D16C
    move.l  a0, $28(a6)                             ; 0B454  2d480028  script
    clr.b   $23(a6)                                 ; 0B458  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 0B45C  1d7c00010024  duracao_do_passo
    move.b  #$8d, $b(a6)                            ; 0B462  1d7c008d000b  paleta
    jsr     aloca_paleta                            ; 0B468  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    lea.l   $40(a6), a6                             ; 0B46E  4dee0040  vel_x
    move.w  #$8000, $0(a6)                          ; 0B472  3d7c80000000  flags
    lea.l   $b65a(pc), a0                           ; 0B478  41fa01e0  rei_preso
    move.l  a0, $2(a6)                              ; 0B47C  2d480002  manipulador
    move.b  #$2, $9(a6)                             ; 0B480  1d7c00020009  ordem_de_desenho
    move.b  #$0, $d(a6)                             ; 0B486  1d7c0000000d
    move.b  #$5c, $b(a6)                            ; 0B48C  1d7c005c000b  paleta
    move.w  #$1530, $2c(a6)                         ; 0B492  3d7c1530002c  x_base
    move.w  #$1008, $30(a6)                         ; 0B498  3d7c10080030  z_base
    move.w  #$1244, $34(a6)                         ; 0B49E  3d7c12440034  y_base
    lea.l   $d0c6(pc), a0                           ; 0B4A4  41fa1c20  script_0D0C6
    move.l  a0, $28(a6)                             ; 0B4A8  2d480028  script
    clr.b   $23(a6)                                 ; 0B4AC  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 0B4B0  1d7c00010024  duracao_do_passo
    jsr     aloca_paleta                            ; 0B4B6  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    lea.l   $40(a6), a6                             ; 0B4BC  4dee0040  vel_x
    move.w  #$8000, $0(a6)                          ; 0B4C0  3d7c80000000  flags
    lea.l   $b830(pc), a0                           ; 0B4C6  41fa0368  corrente_b
    move.l  a0, $2(a6)                              ; 0B4CA  2d480002  manipulador
    move.b  #$2, $9(a6)                             ; 0B4CE  1d7c00020009  ordem_de_desenho
    move.b  #$0, $d(a6)                             ; 0B4D4  1d7c0000000d
    lea.l   $d176(pc), a0                           ; 0B4DA  41fa1c9a  script_0D176
    move.l  a0, $28(a6)                             ; 0B4DE  2d480028  script
    clr.b   $23(a6)                                 ; 0B4E2  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 0B4E6  1d7c00010024  duracao_do_passo
    move.b  #$8d, $b(a6)                            ; 0B4EC  1d7c008d000b  paleta
    jsr     aloca_paleta                            ; 0B4F2  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    lea.l   $40(a6), a6                             ; 0B4F8  4dee0040  vel_x
    move.w  #$8000, $0(a6)                          ; 0B4FC  3d7c80000000  flags
    lea.l   $bb28(pc), a0                           ; 0B502  41fa0624  death_adder_surgindo_a
    move.l  a0, $2(a6)                              ; 0B506  2d480002  manipulador
    move.b  #$2, $9(a6)                             ; 0B50A  1d7c00020009  ordem_de_desenho
    move.b  #$1, $d(a6)                             ; 0B510  1d7c0001000d
    move.b  #$92, $b(a6)                            ; 0B516  1d7c0092000b  paleta
    move.w  #$1560, $2c(a6)                         ; 0B51C  3d7c1560002c  x_base
    move.w  #$1008, $30(a6)                         ; 0B522  3d7c10080030  z_base
    move.w  #$12f8, $34(a6)                         ; 0B528  3d7c12f80034  y_base
    lea.l   $d0fc(pc), a0                           ; 0B52E  41fa1bcc  script_0D0FC
    move.l  a0, $28(a6)                             ; 0B532  2d480028  script
    clr.b   $23(a6)                                 ; 0B536  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 0B53A  1d7c00010024  duracao_do_passo
    move.w  #$12c, $26(a6)                          ; 0B540  3d7c012c0026  temporizador
    jsr     aloca_paleta                            ; 0B546  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    lea.l   $40(a6), a6                             ; 0B54C  4dee0040  vel_x
    move.w  #$8000, $0(a6)                          ; 0B550  3d7c80000000  flags
    lea.l   $bcca(pc), a0                           ; 0B556  41fa0772  machado_de_death_adder
    move.l  a0, $2(a6)                              ; 0B55A  2d480002  manipulador
    move.b  #$2, $9(a6)                             ; 0B55E  1d7c00020009  ordem_de_desenho
    move.b  #$0, $d(a6)                             ; 0B564  1d7c0000000d
    move.b  #$50, $b(a6)                            ; 0B56A  1d7c0050000b  paleta
    move.w  #$1540, $2c(a6)                         ; 0B570  3d7c1540002c  x_base
    move.w  #$1008, $30(a6)                         ; 0B576  3d7c10080030  z_base
    move.w  #$12f8, $34(a6)                         ; 0B57C  3d7c12f80034  y_base
    lea.l   $d0f2(pc), a0                           ; 0B582  41fa1b6e  script_0D0F2
    move.l  a0, $28(a6)                             ; 0B586  2d480028  script
    clr.b   $23(a6)                                 ; 0B58A  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 0B58E  1d7c00010024  duracao_do_passo
    jsr     aloca_paleta                            ; 0B594  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    move.b  $a(a6), $25(a6)                         ; 0B59A  1d6e000a0025
    lea.l   $40(a6), a6                             ; 0B5A0  4dee0040  vel_x
    move.w  #$8000, $0(a6)                          ; 0B5A4  3d7c80000000  flags
    lea.l   $ba10(pc), a0                           ; 0B5AA  41fa0464  pilha_de_corpos_a
    move.l  a0, $2(a6)                              ; 0B5AE  2d480002  manipulador
    move.b  #$2, $9(a6)                             ; 0B5B2  1d7c00020009  ordem_de_desenho
    move.b  #$1, $d(a6)                             ; 0B5B8  1d7c0001000d
    move.b  #$91, $b(a6)                            ; 0B5BE  1d7c0091000b  paleta
    move.w  #$1560, $2c(a6)                         ; 0B5C4  3d7c1560002c  x_base
    move.w  #$1008, $30(a6)                         ; 0B5CA  3d7c10080030  z_base
    move.w  #$12f8, $34(a6)                         ; 0B5D0  3d7c12f80034  y_base
    lea.l   $d1a8(pc), a0                           ; 0B5D6  41fa1bd0  script_0D1A8
    move.l  a0, $28(a6)                             ; 0B5DA  2d480028  script
    clr.b   $23(a6)                                 ; 0B5DE  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 0B5E2  1d7c00010024  duracao_do_passo
    jsr     aloca_paleta                            ; 0B5E8  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    lea.l   $40(a6), a6                             ; 0B5EE  4dee0040  vel_x
    move.w  #$8000, $0(a6)                          ; 0B5F2  3d7c80000000  flags
    lea.l   $bac2(pc), a0                           ; 0B5F8  41fa04c8  pilha_de_corpos_serpentes
    move.l  a0, $2(a6)                              ; 0B5FC  2d480002  manipulador
    move.b  #$2, $9(a6)                             ; 0B600  1d7c00020009  ordem_de_desenho
    move.b  #$1, $d(a6)                             ; 0B606  1d7c0001000d
    move.b  #$90, $b(a6)                            ; 0B60C  1d7c0090000b  paleta
    move.w  #$1560, $2c(a6)                         ; 0B612  3d7c1560002c  x_base
    move.w  #$1008, $30(a6)                         ; 0B618  3d7c10080030  z_base
    move.w  #$12f8, $34(a6)                         ; 0B61E  3d7c12f80034  y_base
    lea.l   $d1b2(pc), a0                           ; 0B624  41fa1b8c  script_0D1B2
    move.l  a0, $28(a6)                             ; 0B628  2d480028  script
    clr.b   $23(a6)                                 ; 0B62C  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 0B630  1d7c00010024  duracao_do_passo
    jsr     aloca_paleta                            ; 0B636  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    lea.l   $40(a6), a6                             ; 0B63C  4dee0040  vel_x
    move.w  #$8000, $0(a6)                          ; 0B640  3d7c80000000  flags
    lea.l   $b934(pc), a0                           ; 0B646  41fa02ec
    move.l  a0, $2(a6)                              ; 0B64A  2d480002  manipulador
    rts                                             ; 0B64E  4e75
