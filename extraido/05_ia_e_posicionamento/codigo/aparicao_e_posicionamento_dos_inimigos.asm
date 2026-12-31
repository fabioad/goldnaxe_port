; ====================================================================================================
; Golden Axe (Sega System 16B) - Aparicao dos inimigos, reforcos e limites do chao
; ROM do 68000: $0C0DA a $0C38F
; A6 = objeto em execucao; campos e variaveis identificados aparecem nos comentarios.
; ====================================================================================================

; --------------------------------------------------------------------------------
sub_0C0DA:
    lea.l   $cdb2(pc), a0                           ; 0C0DA  41fa0cd6
    move.w  $10(a6), d0                             ; 0C0DE  302e0010  x
    sub.w   $ed32.w, d0                             ; 0C0E2  9078ed32  camera_x
    add.w   $ed3c.w, d0                             ; 0C0E6  d078ed3c
    bra.w   sub_0C348                               ; 0C0EA  6000025c

; --------------------------------------------------------------------------------
sub_0C0EE:
    lea.l   $cdb2(pc), a0                           ; 0C0EE  41fa0cc2
    move.w  $10(a6), d0                             ; 0C0F2  302e0010  x
    sub.w   $ed32.w, d0                             ; 0C0F6  9078ed32  camera_x
    add.w   $ed3c.w, d0                             ; 0C0FA  d078ed3c
    cmpi.w  #$32a0, d0                              ; 0C0FE  0c4032a0
    bcs.b   loc_0C12A                               ; 0C102  6526
    cmpi.w  #$3310, d0                              ; 0C104  0c403310
    bcc.b   loc_0C12A                               ; 0C108  6420
    move.w  #$1310, d0                              ; 0C10A  303c1310
    move.w  #$1320, d1                              ; 0C10E  323c1320
    move.w  #$1060, d6                              ; 0C112  3c3c1060
    move.w  d6, $14(a6)                             ; 0C116  3d460014  z
    move.w  d6, $30(a6)                             ; 0C11A  3d460030  z_base
    move.w  d6, $1e(a6)                             ; 0C11E  3d46001e
    move.w  d1, $54(a6)                             ; 0C122  3d410054  altura_do_chao
    bra.w   loc_0C15A                               ; 0C126  60000032
loc_0C12A:
    bsr.w   sub_0C348                               ; 0C12A  6100021c
    move.w  d6, $14(a6)                             ; 0C12E  3d460014  z
    move.w  d6, $30(a6)                             ; 0C132  3d460030  z_base
    move.w  d6, $1e(a6)                             ; 0C136  3d46001e
loc_0C13A:
    moveq   #$0, d0                                 ; 0C13A  7000
    move.l  d0, $18(a6)                             ; 0C13C  2d400018  y
    move.w  d0, $34(a6)                             ; 0C140  3d400034  y_base
    move.w  d0, $20(a6)                             ; 0C144  3d400020
    move.w  d0, $54(a6)                             ; 0C148  3d400054  altura_do_chao
    jsr     colisao_cenario                         ; 0C14C  4eb90000c42c  Compara com o mapa de alturas.
    move.w  $10(a6), d0                             ; 0C152  302e0010  x
    move.w  $54(a6), d1                             ; 0C156  322e0054  altura_do_chao
loc_0C15A:
    move.w  d0, $10(a6)                             ; 0C15A  3d400010  x
    move.w  d0, $2c(a6)                             ; 0C15E  3d40002c  x_base
    move.w  d0, $1c(a6)                             ; 0C162  3d40001c
    move.w  d1, $18(a6)                             ; 0C166  3d410018  y
    move.w  d1, $34(a6)                             ; 0C16A  3d410034  y_base
    move.w  d1, $20(a6)                             ; 0C16E  3d410020
    rts                                             ; 0C172  4e75

; --------------------------------------------------------------------------------
sub_0C174:
    move.w  $10(a6), d0                             ; 0C174  302e0010  x
    move.w  d0, $2c(a6)                             ; 0C178  3d40002c  x_base
    move.w  d0, $1c(a6)                             ; 0C17C  3d40001c
    move.w  $14(a6), d0                             ; 0C180  302e0014  z
    move.w  d0, $30(a6)                             ; 0C184  3d400030  z_base
    move.w  d0, $1e(a6)                             ; 0C188  3d40001e
    bra.b   loc_0C13A                               ; 0C18C  60ac

; --------------------------------------------------------------------------------
sub_0C18E:
    lea.l   $c400.w, a6                             ; 0C18E  4df8c400
    move.w  #$f, d0                                 ; 0C192  303c000f
loc_0C196:
    tst.b   $0(a6)                                  ; 0C196  4a2e0000  flags
    bne.b   loc_0C1A2                               ; 0C19A  6606
    tst.b   $80(a6)                                 ; 0C19C  4a2e0080  objeto_acoplado
    beq.b   loc_0C1B0                               ; 0C1A0  670e
loc_0C1A2:
    lea.l   $100(a6), a6                            ; 0C1A2  4dee0100  acoplado.objeto_acoplado
    dbra    d0, loc_0C196                           ; 0C1A6  51c8ffee
    move.w  #$0, ccr                                ; 0C1AA  44fc0000
    rts                                             ; 0C1AE  4e75
loc_0C1B0:
    addq.w  #$1, $ed5a.w                            ; 0C1B0  5278ed5a  inimigos_vivos
    bsr.w   limpa_slot                              ; 0C1B4  61000112  Zera os dois objetos do inimigo.
    move.w  #$8000, $0(a6)                          ; 0C1B8  3d7c80000000  flags
    bsr.w   cria_registro_de_ia                     ; 0C1BE  61000146  Registro de 10 bytes em $ED60.
    move.w  #$1, ccr                                ; 0C1C2  44fc0001
    rts                                             ; 0C1C6  4e75

; --------------------------------------------------------------------------------
; Usa a tabela $38EF6.
aparicao_bonus:
    lea.l   $38ef6.l, a0                            ; 0C1C8  41f900038ef6
    bra.b   loc_0C1F6                               ; 0C1CE  6026

; --------------------------------------------------------------------------------
sub_0C1D0:
    btst.b  #$0, $ec26.w                            ; 0C1D0  08380000ec26
    beq.b   aparicao_fase                           ; 0C1D6  6718
    cmpi.b  #$2, $eccd.w                            ; 0C1D8  0c380002eccd  numero_da_demo
    bcs.b   aparicao_fase                           ; 0C1DE  6510
    lea.l   $38f0c.l, a0                            ; 0C1E0  41f900038f0c
    clr.w   $ed5a.w                                 ; 0C1E6  4278ed5a  inimigos_vivos
    move.l  a0, $ed56.w                             ; 0C1EA  21c8ed56
    rts                                             ; 0C1EE  4e75

; --------------------------------------------------------------------------------
; Usa a tabela $38EE2.
aparicao_fase:
    lea.l   $38ee2.l, a0                            ; 0C1F0  41f900038ee2
loc_0C1F6:
    moveq   #$0, d0                                 ; 0C1F6  7000
    move.w  d0, $ed5a.w                             ; 0C1F8  31c0ed5a  inimigos_vivos
    move.b  $ed4a.w, d0                             ; 0C1FC  1038ed4a  fase
    add.w   d0, d0                                  ; 0C200  d040
    add.w   d0, d0                                  ; 0C202  d040
    move.l  (a0, d0.w), d0                          ; 0C204  20300000
    move.l  d0, $ed56.w                             ; 0C208  21c0ed56
    rts                                             ; 0C20C  4e75

; --------------------------------------------------------------------------------
; Dois esqueletos nos lados da tela.
aparicao_reforco:
    move.w  #$80, d7                                ; 0C20E  3e3c0080
    bsr.b   sub_0C218                               ; 0C212  6104
    move.w  #$c0, d7                                ; 0C214  3e3c00c0

; --------------------------------------------------------------------------------
sub_0C218:
    lea.l   $c400.w, a6                             ; 0C218  4df8c400
    move.w  #$f, d0                                 ; 0C21C  303c000f
loc_0C220:
    tst.b   $0(a6)                                  ; 0C220  4a2e0000  flags
    bne.b   loc_0C22C                               ; 0C224  6606
    tst.b   $80(a6)                                 ; 0C226  4a2e0080  objeto_acoplado
    beq.b   loc_0C236                               ; 0C22A  670a
loc_0C22C:
    lea.l   $100(a6), a6                            ; 0C22C  4dee0100  acoplado.objeto_acoplado
    dbra    d0, loc_0C220                           ; 0C230  51c8ffee
    rts                                             ; 0C234  4e75
loc_0C236:
    addq.w  #$1, $ed5a.w                            ; 0C236  5278ed5a  inimigos_vivos
    bsr.w   limpa_slot                              ; 0C23A  6100008c  Zera os dois objetos do inimigo.
    move.w  #$8000, $0(a6)                          ; 0C23E  3d7c80000000  flags
    move.w  $ed32.w, d0                             ; 0C244  3038ed32  camera_x
    add.w   d7, d0                                  ; 0C248  d047
    move.w  d0, $10(a6)                             ; 0C24A  3d400010  x
    move.w  d0, $2c(a6)                             ; 0C24E  3d40002c  x_base
    move.w  d0, $1c(a6)                             ; 0C252  3d40001c
    bsr.w   sub_0C0EE                               ; 0C256  6100fe96
    move.w  $30(a6), d0                             ; 0C25A  302e0030  z_base
    move.w  d0, $14(a6)                             ; 0C25E  3d400014  z
    move.w  d0, $30(a6)                             ; 0C262  3d400030  z_base
    move.w  d0, $1e(a6)                             ; 0C266  3d40001e
    jsr     sub_26B1E                               ; 0C26A  4eb900026b1e
    bra.w   cria_registro_de_ia                     ; 0C270  60000094

; --------------------------------------------------------------------------------
; Cria objetos cujo X de camera ja foi atingido.
aparicao_le_tabela:
    movea.l $ed56.w, a5                             ; 0C274  2a78ed56
    move.w  $ed32.w, d0                             ; 0C278  3038ed32  camera_x
    cmp.w   (a5)+, d0                               ; 0C27C  b05d
    bcs.b   loc_0C29C                               ; 0C27E  651c
    lea.l   $c400.w, a6                             ; 0C280  4df8c400
    move.w  #$f, d0                                 ; 0C284  303c000f
loc_0C288:
    tst.b   $0(a6)                                  ; 0C288  4a2e0000  flags
    bne.b   loc_0C294                               ; 0C28C  6606
    tst.b   $80(a6)                                 ; 0C28E  4a2e0080  objeto_acoplado
    beq.b   loc_0C29E                               ; 0C292  670a
loc_0C294:
    lea.l   $100(a6), a6                            ; 0C294  4dee0100  acoplado.objeto_acoplado
    dbra    d0, loc_0C288                           ; 0C298  51c8ffee
loc_0C29C:
    rts                                             ; 0C29C  4e75
loc_0C29E:
    addi.l  #$c, $ed56.w                            ; 0C29E  06b80000000ced56
    addq.w  #$1, $ed5a.w                            ; 0C2A6  5278ed5a  inimigos_vivos
    bsr.b   limpa_slot                              ; 0C2AA  611c  Zera os dois objetos do inimigo.
    move.w  #$8000, $0(a6)                          ; 0C2AC  3d7c80000000  flags
    move.w  (a5)+, $10(a6)                          ; 0C2B2  3d5d0010  x
    move.w  (a5)+, $14(a6)                          ; 0C2B6  3d5d0014  z
    move.w  (a5)+, $74(a6)                          ; 0C2BA  3d5d0074  parametro_de_aparicao
    movea.l (a5), a0                                ; 0C2BE  2055
    jsr     (a0)                                    ; 0C2C0  4e90
    bsr.b   cria_registro_de_ia                     ; 0C2C2  6142  Registro de 10 bytes em $ED60.
    bra.w   aparicao_le_tabela                      ; 0C2C4  6000ffae

; --------------------------------------------------------------------------------
; Zera os dois objetos do inimigo.
limpa_slot:
    movea.l a6, a0                                  ; 0C2C8  204e
    move.w  #$3f, d0                                ; 0C2CA  303c003f
    moveq   #$0, d1                                 ; 0C2CE  7200
    move.b  $8(a6), d2                              ; 0C2D0  142e0008  numero_do_slot
    move.b  $88(a6), d3                             ; 0C2D4  162e0088  acoplado.numero_do_slot
loc_0C2D8:
    move.l  d1, (a0)+                               ; 0C2D8  20c1
    dbra    d0, loc_0C2D8                           ; 0C2DA  51c8fffc
    move.b  d2, $8(a6)                              ; 0C2DE  1d420008  numero_do_slot
    move.b  #$2, $9(a6)                             ; 0C2E2  1d7c00020009  ordem_de_desenho
    move.b  #$1, $d(a6)                             ; 0C2E8  1d7c0001000d
    move.b  #$80, $c(a6)                            ; 0C2EE  1d7c0080000c  direcao(b7)/costas(b4)
    move.b  d3, $88(a6)                             ; 0C2F4  1d430088  acoplado.numero_do_slot
    move.b  #$2, $89(a6)                            ; 0C2F8  1d7c00020089  acoplado.ordem_de_desenho
    move.b  #$1, $8d(a6)                            ; 0C2FE  1d7c0001008d
    rts                                             ; 0C304  4e75

; --------------------------------------------------------------------------------
; Registro de 10 bytes em $ED60.
cria_registro_de_ia:
    lea.l   $ed60.w, a4                             ; 0C306  49f8ed60  registros_de_ia
    moveq   #$0, d0                                 ; 0C30A  7000
    move.b  $8(a6), d0                              ; 0C30C  102e0008  numero_do_slot
    move.b  d0, d1                                  ; 0C310  1200
    subq.w  #$8, d0                                 ; 0C312  5140
    andi.w  #$1e, d0                                ; 0C314  0240001e
    move.w  d0, d2                                  ; 0C318  3400
    add.w   d0, d0                                  ; 0C31A  d040
    add.w   d0, d0                                  ; 0C31C  d040
    add.w   d2, d0                                  ; 0C31E  d042
    adda.w  d0, a4                                  ; 0C320  d8c0
    clr.l   (a4)                                    ; 0C322  4294
    move.b  d1, (a4)                                ; 0C324  1881
    move.w  a4, $38(a6)                             ; 0C326  3d4c0038  registro_de_ia
    lsr.w   #$1, d2                                 ; 0C32A  e24a
    andi.w  #$7, d2                                 ; 0C32C  02420007
    move.b  d2, $f(a6)                              ; 0C330  1d42000f  fase_de_decisao
    rts                                             ; 0C334  4e75

; --------------------------------------------------------------------------------
; Z minimo e maximo do trecho.
limites_do_chao:
    lea.l   $cd4a(pc), a0                           ; 0C336  41fa0a12
    bsr.b   sub_0C342                               ; 0C33A  6106
    move.w  d6, d7                                  ; 0C33C  3e06
    lea.l   $ccfa(pc), a0                           ; 0C33E  41fa09ba

; --------------------------------------------------------------------------------
sub_0C342:
    moveq   #$0, d0                                 ; 0C342  7000
    move.w  $ed3c.w, d0                             ; 0C344  3038ed3c

; --------------------------------------------------------------------------------
sub_0C348:
    cmp.w   $6(a0), d0                              ; 0C348  b0680006
    bls.b   loc_0C352                               ; 0C34C  6304
    addq.l  #$6, a0                                 ; 0C34E  5c88
    bra.b   sub_0C348                               ; 0C350  60f6
loc_0C352:
    move.w  $2(a0), d6                              ; 0C352  3c280002
    move.b  $4(a0), d2                              ; 0C356  14280004
    beq.b   loc_0C36C                               ; 0C35A  6710
    ext.w   d2                                      ; 0C35C  4882
    move.b  $5(a0), d1                              ; 0C35E  12280005
    ext.w   d1                                      ; 0C362  4881
    sub.w   (a0), d0                                ; 0C364  9050
    muls.w  d1, d0                                  ; 0C366  c1c1
    divs.w  d2, d0                                  ; 0C368  81c2
    add.w   d0, d6                                  ; 0C36A  dc40
loc_0C36C:
    rts                                             ; 0C36C  4e75

; --------------------------------------------------------------------------------
sub_0C36E:
    lea.l   $38ea4.l, a0                            ; 0C36E  41f900038ea4
    moveq   #$0, d1                                 ; 0C374  7200
    move.b  $ed4a.w, d1                             ; 0C376  1238ed4a  fase
    add.w   d1, d1                                  ; 0C37A  d241
    move.w  (a0, d1.w), d1                          ; 0C37C  32301000
    adda.w  d1, a0                                  ; 0C380  d0c1
    moveq   #$0, d1                                 ; 0C382  7200
    move.b  $ed44.w, d1                             ; 0C384  1238ed44
    add.w   d1, d1                                  ; 0C388  d241
    move.w  (a0, d1.w), d1                          ; 0C38A  32301000
    rts                                             ; 0C38E  4e75
