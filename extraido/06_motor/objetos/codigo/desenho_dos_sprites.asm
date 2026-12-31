; ====================================================================================================
; Golden Axe (Sega System 16B) - Desenho: quadro, zoom, recorte e registro de sprite do hardware
; ROM do 68000: $040C4 a $0458D
; A6 = objeto em execucao; campos e variaveis identificados aparecem nos comentarios.
; ====================================================================================================

; --------------------------------------------------------------------------------
; Le a tabela de quadros $61320.
quadro_para_sprite:
    moveq   #$0, d0                                 ; 040C4  7000
    move.w  $6(a6), d0                              ; 040C6  302e0006  quadro
    add.l   d0, d0                                  ; 040CA  d080
    movea.l d0, a0                                  ; 040CC  2040
    adda.l  a0, a0                                  ; 040CE  d1c8
    move.l  #$61320, d2                             ; 040D0  243c00061320
    adda.l  d2, a0                                  ; 040D6  d1c2
    adda.l  d0, a0                                  ; 040D8  d1c0
    moveq   #$0, d1                                 ; 040DA  7200
    move.w  (a0)+, d1                               ; 040DC  3218
    movea.l (a0), a1                                ; 040DE  2250
    add.l   d2, d1                                  ; 040E0  d282
    movea.l d1, a0                                  ; 040E2  2041
    rts                                             ; 040E4  4e75

; --------------------------------------------------------------------------------
sub_040E6:
    lea.l   $e604.w, a0                             ; 040E6  41f8e604
    movea.l a0, a1                                  ; 040EA  2248
    move.w  $e602.w, d0                             ; 040EC  3038e602
    bmi.b   loc_04132                               ; 040F0  6b40
loc_040F2:
    movea.l a0, a1                                  ; 040F2  2248
    addq.w  #$6, a1                                 ; 040F4  5c49
    subq.w  #$1, d0                                 ; 040F6  5340
    bcs.b   loc_04132                               ; 040F8  6538
    movea.l a0, a2                                  ; 040FA  2448
    move.w  d0, d1                                  ; 040FC  3200
    move.w  (a0), d2                                ; 040FE  3410
    move.b  $4(a0), d3                              ; 04100  16280004
loc_04104:
    cmp.w   (a1), d2                                ; 04104  b451
    bcs.b   loc_04118                               ; 04106  6510
    bne.b   loc_04110                               ; 04108  6606
    cmp.b   $4(a1), d3                              ; 0410A  b6290004
    bcc.b   loc_04118                               ; 0410E  6408
loc_04110:
    movea.l a1, a2                                  ; 04110  2449
    move.w  (a1), d2                                ; 04112  3411
    move.b  $4(a1), d3                              ; 04114  16290004
loc_04118:
    addq.w  #$6, a1                                 ; 04118  5c49
    dbra    d1, loc_04104                           ; 0411A  51c9ffe8
    move.l  (a2), d2                                ; 0411E  2412
    move.w  $4(a2), d3                              ; 04120  362a0004
    move.l  (a0), (a2)                              ; 04124  2490
    move.w  $4(a0), $4(a2)                          ; 04126  356800040004
    move.l  d2, (a0)+                               ; 0412C  20c2
    move.w  d3, (a0)+                               ; 0412E  30c3
    bra.b   loc_040F2                               ; 04130  60c0
loc_04132:
    move.l  #$ffffffff, (a1)+                       ; 04132  22fcffffffff
    move.w  #$ffff, (a1)                            ; 04138  32bcffff
    rts                                             ; 0413C  4e75

; --------------------------------------------------------------------------------
sub_0413E:
    bsr.b   sub_04192                               ; 0413E  6152
    moveq   #$0, d1                                 ; 04140  7200
    move.b  $d(a6), d1                              ; 04142  122e000d
    andi.b  #$3, d1                                 ; 04146  02010003
    lsl.w   #$6, d1                                 ; 0414A  ed49
    move.b  d0, (a0, d1.w)                          ; 0414C  11801000
    rts                                             ; 04150  4e75

; --------------------------------------------------------------------------------
; Altura e largura depois do zoom.
dimensoes_do_quadro:
    bsr.b   sub_04198                               ; 04152  6144
    moveq   #$0, d1                                 ; 04154  7200
    move.b  $d(a6), d1                              ; 04156  122e000d
    andi.b  #$3, d1                                 ; 0415A  02010003
    cmpi.b  #$1, d1                                 ; 0415E  0c010001
    bne.b   loc_0418A                               ; 04162  6626
    movea.w $e600.w, a1                             ; 04164  3278e600
    move.w  $30(a6), d2                             ; 04168  342e0030  z_base
    lsl.w   #$1, d2                                 ; 0416C  e34a
    btst.b  #$7, $d(a6)                             ; 0416E  082e0007000d
    beq.b   loc_04178                               ; 04174  6702
    addq.w  #$1, d2                                 ; 04176  5242
loc_04178:
    move.w  d2, (a1)+                               ; 04178  32c2
    move.w  $34(a6), (a1)+                          ; 0417A  32ee0034  y_base
    move.b  $8(a6), (a1)                            ; 0417E  12ae0008  numero_do_slot
    addq.w  #$6, $e600.w                            ; 04182  5c78e600
    addq.w  #$1, $e602.w                            ; 04186  5278e602
loc_0418A:
    lsl.w   #$6, d1                                 ; 0418A  ed49
    move.b  d0, (a0, d1.w)                          ; 0418C  11801000
    rts                                             ; 04190  4e75

; --------------------------------------------------------------------------------
sub_04192:
    lea.l   $eb00.w, a0                             ; 04192  41f8eb00
    bra.b   loc_0419C                               ; 04196  6004

; --------------------------------------------------------------------------------
sub_04198:
    lea.l   $ea00.w, a0                             ; 04198  41f8ea00
loc_0419C:
    moveq   #$0, d0                                 ; 0419C  7000
    move.b  $8(a6), d0                              ; 0419E  102e0008  numero_do_slot
    adda.w  d0, a0                                  ; 041A2  d0c0
    moveq   #$ff, d1                                ; 041A4  72ff
    move.b  d1, (a0)                                ; 041A6  1081
    move.b  d1, $40(a0)                             ; 041A8  11410040
    move.b  d1, $80(a0)                             ; 041AC  11410080
    move.b  d1, $c0(a0)                             ; 041B0  114100c0
    rts                                             ; 041B4  4e75

; --------------------------------------------------------------------------------
sub_041B6:
    move.b  $e(a6), d0                              ; 041B6  102e000e
    lea.l   $60000.l, a2                            ; 041BA  45f900060000
    moveq   #$0, d1                                 ; 041C0  7200
    moveq   #$0, d6                                 ; 041C2  7c00
    moveq   #$0, d7                                 ; 041C4  7e00
    move.b  (a0)+, d1                               ; 041C6  1218
    move.b  d1, d6                                  ; 041C8  1c01
    lsl.w   #$5, d1                                 ; 041CA  eb49
    adda.w  d1, a2                                  ; 041CC  d4c1
    andi.w  #$1f, d0                                ; 041CE  0240001f
    beq.b   loc_041D8                               ; 041D2  6704
    move.b  (a2, d0.w), d6                          ; 041D4  1c320000
loc_041D8:
    move.b  (a0)+, d7                               ; 041D8  1e18
    move.w  d7, d3                                  ; 041DA  3607
    add.w   d7, d7                                  ; 041DC  de47
    subq.w  #$1, d7                                 ; 041DE  5347
    moveq   #$40, d1                                ; 041E0  7240
    sub.w   d0, d1                                  ; 041E2  9240
    mulu.w  d1, d7                                  ; 041E4  cec1
    add.w   d0, d0                                  ; 041E6  d040
    add.w   d0, d0                                  ; 041E8  d040
    andi.w  #$3f, d0                                ; 041EA  0240003f
    sub.w   d0, d7                                  ; 041EE  9e40
    addi.w  #$3f, d7                                ; 041F0  0647003f
    asr.w   #$6, d7                                 ; 041F4  ec47
    addq.w  #$1, d7                                 ; 041F6  5247
    rts                                             ; 041F8  4e75

; --------------------------------------------------------------------------------
; Ancora: centro em X e base em Y.
desenha_base_centro:
    bsr.w   dimensoes_do_quadro                     ; 041FA  6100ff56  Altura e largura depois do zoom.
    bsr.w   quadro_para_sprite                      ; 041FE  6100fec4  Le a tabela de quadros $61320.
    bsr.w   sub_041B6                               ; 04202  6100ffb2
    move.w  $14(a6), d0                             ; 04206  302e0014  z
    subi.w  #$1000, d0                              ; 0420A  04401000
    move.w  d0, d1                                  ; 0420E  3200
    asr.w   #$2, d1                                 ; 04210  e441
    sub.w   d1, d0                                  ; 04212  9041
    add.w   $18(a6), d0                             ; 04214  d06e0018  y
    subi.w  #$1000, d0                              ; 04218  04401000
    add.w   $ecfa.w, d0                             ; 0421C  d078ecfa
    sub.w   $ed28.w, d0                             ; 04220  9078ed28
    move.w  d0, d1                                  ; 04224  3200
    sub.w   d6, d1                                  ; 04226  9246
    tst.w   d0                                      ; 04228  4a40
    bmi.w   oculta_sprite                           ; 0422A  6b0001d4
    bra.w   loc_042FE                               ; 0422E  600000ce

; --------------------------------------------------------------------------------
; Ancora: centro em X e topo em Y.
desenha_topo_centro:
    bsr.w   dimensoes_do_quadro                     ; 04232  6100ff1e  Altura e largura depois do zoom.
    bsr.w   quadro_para_sprite                      ; 04236  6100fe8c  Le a tabela de quadros $61320.
    bsr.w   sub_041B6                               ; 0423A  6100ff7a
    move.w  $14(a6), d0                             ; 0423E  302e0014  z
    subi.w  #$1000, d0                              ; 04242  04401000
    move.w  d0, d1                                  ; 04246  3200
    asr.w   #$2, d1                                 ; 04248  e441
    sub.w   d1, d0                                  ; 0424A  9041
    add.w   $18(a6), d0                             ; 0424C  d06e0018  y
    subi.w  #$1000, d0                              ; 04250  04401000
    add.w   $ecfa.w, d0                             ; 04254  d078ecfa
    sub.w   $ed28.w, d0                             ; 04258  9078ed28
    move.w  d0, d1                                  ; 0425C  3200
    add.w   d6, d0                                  ; 0425E  d046
    tst.w   d0                                      ; 04260  4a40
    bmi.w   oculta_sprite                           ; 04262  6b00019c
    bra.w   loc_042FE                               ; 04266  60000096

; --------------------------------------------------------------------------------
; Ancora: lado do sprite em X e centro em Y.
; Nenhuma referencia a esta rotina foi encontrada na ROM.
desenha_lado:
    bsr.w   dimensoes_do_quadro                     ; 0426A  6100fee6  Altura e largura depois do zoom.
    bsr.w   quadro_para_sprite                      ; 0426E  6100fe54  Le a tabela de quadros $61320.
    bsr.w   sub_041B6                               ; 04272  6100ff42
    move.w  $14(a6), d0                             ; 04276  302e0014  z
    subi.w  #$1000, d0                              ; 0427A  04401000
    move.w  d0, d1                                  ; 0427E  3200
    asr.w   #$2, d1                                 ; 04280  e441
    sub.w   d1, d0                                  ; 04282  9041
    add.w   $18(a6), d0                             ; 04284  d06e0018  y
    subi.w  #$1000, d0                              ; 04288  04401000
    add.w   $ecfa.w, d0                             ; 0428C  d078ecfa
    sub.w   $ed28.w, d0                             ; 04290  9078ed28
    move.w  d0, d1                                  ; 04294  3200
    asr.w   #$1, d6                                 ; 04296  e246
    subx.w  d6, d1                                  ; 04298  9346
    add.w   d6, d0                                  ; 0429A  d046
    tst.w   d0                                      ; 0429C  4a40
    bmi.w   oculta_sprite                           ; 0429E  6b000160
    move.w  $10(a6), d2                             ; 042A2  342e0010  x
    subi.w  #$1000, d2                              ; 042A6  04421000
    add.w   $ecf8.w, d2                             ; 042AA  d478ecf8
    add.w   $ed20.w, d2                             ; 042AE  d478ed20
    addi.w  #$c0, d2                                ; 042B2  064200c0
    move.w  d2, d4                                  ; 042B6  3802
    btst.b  #$7, $c(a6)                             ; 042B8  082e0007000c  direcao(b7)/costas(b4)
    bne.b   loc_042C2                               ; 042BE  6602
    sub.w   d7, d2                                  ; 042C0  9447
loc_042C2:
    bra.w   loc_04318                               ; 042C2  60000054

; --------------------------------------------------------------------------------
; Ancora: centro em X e em Y.
desenha_centro:
    bsr.w   dimensoes_do_quadro                     ; 042C6  6100fe8a  Altura e largura depois do zoom.
    bsr.w   quadro_para_sprite                      ; 042CA  6100fdf8  Le a tabela de quadros $61320.
    bsr.w   sub_041B6                               ; 042CE  6100fee6
    move.w  $14(a6), d0                             ; 042D2  302e0014  z
    subi.w  #$1000, d0                              ; 042D6  04401000
    move.w  d0, d1                                  ; 042DA  3200
    asr.w   #$2, d1                                 ; 042DC  e441
    sub.w   d1, d0                                  ; 042DE  9041
    add.w   $18(a6), d0                             ; 042E0  d06e0018  y
    subi.w  #$1000, d0                              ; 042E4  04401000
    add.w   $ecfa.w, d0                             ; 042E8  d078ecfa
    sub.w   $ed28.w, d0                             ; 042EC  9078ed28
    move.w  d0, d1                                  ; 042F0  3200
    asr.w   #$1, d6                                 ; 042F2  e246
    subx.w  d6, d1                                  ; 042F4  9346
    add.w   d6, d0                                  ; 042F6  d046
    tst.w   d0                                      ; 042F8  4a40
    bmi.w   oculta_sprite                           ; 042FA  6b000104
loc_042FE:
    move.w  $10(a6), d2                             ; 042FE  342e0010  x
    subi.w  #$1000, d2                              ; 04302  04421000
    add.w   $ecf8.w, d2                             ; 04306  d478ecf8
    add.w   $ed20.w, d2                             ; 0430A  d478ed20
    addi.w  #$c0, d2                                ; 0430E  064200c0
    move.w  d2, d4                                  ; 04312  3802
    asr.w   #$1, d7                                 ; 04314  e247
    subx.w  d7, d2                                  ; 04316  9547
loc_04318:
    cmpi.w  #$200, d2                               ; 04318  0c420200
    bcc.w   oculta_sprite                           ; 0431C  640000e2
    add.w   d7, d4                                  ; 04320  d847
    cmpi.w  #$b9, d4                                ; 04322  0c4400b9
    bcs.w   oculta_sprite                           ; 04326  650000d8
    move.b  $0(a6), d4                              ; 0432A  182e0000  flags
    move.b  $ec18.w, d5                             ; 0432E  1a38ec18  controle_de_video
    btst.b  #$6, d5                                 ; 04332  08050006
    beq.b   loc_0433C                               ; 04336  6704
    eori.b  #$2, d4                                 ; 04338  0a040002
loc_0433C:
    moveq   #$0, d7                                 ; 0433C  7e00
    btst.b  #$0, d4                                 ; 0433E  08040000
    beq.b   loc_0434C                               ; 04342  6708
    subq.w  #$2, a1                                 ; 04344  5549
    adda.w  d3, a1                                  ; 04346  d2c3
    bset.b  #$8, d7                                 ; 04348  08c70008
loc_0434C:
    cmpi.w  #$e0, d1                                ; 0434C  0c4100e0
    bge.w   oculta_sprite                           ; 04350  6c0000ae
    tst.w   d1                                      ; 04354  4a41
    bpl.b   loc_04372                               ; 04356  6a1a
    move.w  d1, d6                                  ; 04358  3c01
    moveq   #$0, d1                                 ; 0435A  7200
    btst.b  #$6, d5                                 ; 0435C  08050006
    bne.b   loc_04372                               ; 04360  6610
    neg.w   d6                                      ; 04362  4446
    mulu.w  d3, d6                                  ; 04364  ccc3
    btst.b  #$1, d4                                 ; 04366  08040001
    beq.b   loc_04370                               ; 0436A  6704
    suba.w  d6, a1                                  ; 0436C  92c6
    bra.b   loc_04372                               ; 0436E  6002
loc_04370:
    adda.w  d6, a1                                  ; 04370  d2c6
loc_04372:
    cmpi.w  #$e0, d0                                ; 04372  0c4000e0
    bmi.b   loc_04398                               ; 04376  6b20
    move.w  d0, d6                                  ; 04378  3c00
    move.w  #$e0, d0                                ; 0437A  303c00e0
    sub.w   d0, d6                                  ; 0437E  9c40
    btst.b  #$6, d5                                 ; 04380  08050006
    beq.b   loc_04398                               ; 04384  6712
    mulu.w  d3, d6                                  ; 04386  ccc3
    btst.b  #$1, d4                                 ; 04388  08040001
    beq.b   loc_04392                               ; 0438C  6704
    suba.w  d6, a1                                  ; 0438E  92c6
    bra.b   loc_043A0                               ; 04390  600e
loc_04392:
    adda.w  d6, a1                                  ; 04392  d2c6
    bra.w   loc_043AA                               ; 04394  60000014
loc_04398:
    btst.b  #$1, d4                                 ; 04398  08040001
    beq.w   loc_043AA                               ; 0439C  6700000c
loc_043A0:
    adda.w  (a0), a1                                ; 043A0  d2d0
    neg.w   d3                                      ; 043A2  4443
    bra.w   loc_043AA                               ; 043A4  60000004
    dc.w    $7E00                                       ; 043A8
loc_043AA:
    bset.b  #$3, $0(a6)                             ; 043AA  08ee00030000  flags
    moveq   #$0, d6                                 ; 043B0  7c00
    move.b  $8(a6), d6                              ; 043B2  1c2e0008  numero_do_slot
    lsl.l   #$4, d6                                 ; 043B6  e98e
    add.w   #$f400, d6                              ; 043B8  dc7cf400
    movea.w d6, a0                                  ; 043BC  3046
    move.b  d0, (a0)+                               ; 043BE  10c0
    move.b  d1, (a0)+                               ; 043C0  10c1
    move.w  d2, (a0)+                               ; 043C2  30c2
    asr.w   #$1, d3                                 ; 043C4  e243
    and.w   #$ff, d3                                ; 043C6  c67c00ff
    or.w    d7, d3                                  ; 043CA  8647
    move.w  d3, (a0)+                               ; 043CC  30c3
    move.l  a1, d0                                  ; 043CE  2009
    lsr.l   #$1, d0                                 ; 043D0  e288
    move.w  d0, (a0)+                               ; 043D2  30c0
    move.l  d0, d1                                  ; 043D4  2200
    swap    d1                                      ; 043D6  4841
    ori.b   #$f0, d1                                ; 043D8  000100f0
    move.b  d1, (a0)+                               ; 043DC  10c1
    move.b  $9(a6), d0                              ; 043DE  102e0009  ordem_de_desenho
    lsl.w   #$6, d0                                 ; 043E2  ed48
    or.b    $a(a6), d0                              ; 043E4  802e000a
    move.b  d0, (a0)+                               ; 043E8  10c0
    moveq   #$0, d0                                 ; 043EA  7000
    move.b  $e(a6), d0                              ; 043EC  102e000e
    beq.b   loc_043FC                               ; 043F0  670a
    andi.w  #$1f, d0                                ; 043F2  0240001f
    move.w  d0, d1                                  ; 043F6  3200
    lsl.w   #$5, d1                                 ; 043F8  eb49
    add.w   d1, d0                                  ; 043FA  d041
loc_043FC:
    move.w  d0, (a0)                                ; 043FC  3080
    rts                                             ; 043FE  4e75

; --------------------------------------------------------------------------------
; Marca o registro de sprite como escondido.
oculta_sprite:
    bclr.b  #$3, $0(a6)                             ; 04400  08ae00030000  flags
    moveq   #$0, d6                                 ; 04406  7c00
    move.b  $8(a6), d6                              ; 04408  1c2e0008  numero_do_slot
    lsl.w   #$4, d6                                 ; 0440C  e94e
    add.w   #$f400, d6                              ; 0440E  dc7cf400
    movea.w d6, a0                                  ; 04412  3046
    clr.l   $0(a0)                                  ; 04414  42a80000
    cmpi.b  #$1, $d(a6)                             ; 04418  0c2e0001000d
    bne.b   loc_04438                               ; 0441E  6618
    lea.l   $ea00.w, a0                             ; 04420  41f8ea00
    moveq   #$0, d0                                 ; 04424  7000
    move.b  $8(a6), d0                              ; 04426  102e0008  numero_do_slot
    tst.b   $40(a0, d0.w)                           ; 0442A  4a300040
    bmi.b   loc_04438                               ; 0442E  6b08
    subq.w  #$6, $e600.w                            ; 04430  5d78e600
    subq.w  #$1, $e602.w                            ; 04434  5378e602
loc_04438:
    bra.w   sub_04198                               ; 04438  6000fd5e

; --------------------------------------------------------------------------------
sub_0443C:
    bclr.b  #$3, $0(a6)                             ; 0443C  08ae00030000  flags
    moveq   #$0, d6                                 ; 04442  7c00
    move.b  $8(a6), d6                              ; 04444  1c2e0008  numero_do_slot
    lsl.w   #$4, d6                                 ; 04448  e94e
    add.w   #$f800, d6                              ; 0444A  dc7cf800
    movea.w d6, a0                                  ; 0444E  3046
    clr.l   $0(a0)                                  ; 04450  42a80000
    bra.w   sub_04192                               ; 04454  6000fd3c

; --------------------------------------------------------------------------------
; Variante com prioridade de fundo.
desenha_no_fundo:
    bsr.w   sub_0413E                               ; 04458  6100fce4
    bsr.w   quadro_para_sprite                      ; 0445C  6100fc66  Le a tabela de quadros $61320.
    bsr.w   sub_041B6                               ; 04460  6100fd54
    move.w  $14(a6), d0                             ; 04464  302e0014  z
    subi.w  #$1000, d0                              ; 04468  04401000
    move.w  d0, d1                                  ; 0446C  3200
    asr.w   #$2, d1                                 ; 0446E  e441
    sub.w   d1, d0                                  ; 04470  9041
    add.w   $18(a6), d0                             ; 04472  d06e0018  y
    subi.w  #$1000, d0                              ; 04476  04401000
    add.w   $ecfa.w, d0                             ; 0447A  d078ecfa
    sub.w   $ed28.w, d0                             ; 0447E  9078ed28
    move.w  d0, d1                                  ; 04482  3200
    sub.w   d6, d1                                  ; 04484  9246
    tst.w   d0                                      ; 04486  4a40
    bmi.w   sub_0443C                               ; 04488  6b00ffb2
    move.w  $10(a6), d2                             ; 0448C  342e0010  x
    subi.w  #$1000, d2                              ; 04490  04421000
    add.w   $ecf8.w, d2                             ; 04494  d478ecf8
    add.w   $ed20.w, d2                             ; 04498  d478ed20
    addi.w  #$c0, d2                                ; 0449C  064200c0
    move.w  d2, d4                                  ; 044A0  3802
    asr.w   #$1, d7                                 ; 044A2  e247
    subx.w  d7, d2                                  ; 044A4  9547
    cmpi.w  #$200, d2                               ; 044A6  0c420200
    bcc.w   sub_0443C                               ; 044AA  6400ff90
    add.w   d7, d4                                  ; 044AE  d847
    cmpi.w  #$b9, d4                                ; 044B0  0c4400b9
    bcs.w   sub_0443C                               ; 044B4  6500ff86
    move.b  $0(a6), d4                              ; 044B8  182e0000  flags
    move.b  $ec18.w, d5                             ; 044BC  1a38ec18  controle_de_video
    btst.b  #$6, d5                                 ; 044C0  08050006
    beq.b   loc_044CA                               ; 044C4  6704
    eori.b  #$2, d4                                 ; 044C6  0a040002
loc_044CA:
    moveq   #$0, d7                                 ; 044CA  7e00
    btst.b  #$0, d4                                 ; 044CC  08040000
    beq.b   loc_044DA                               ; 044D0  6708
    subq.w  #$2, a1                                 ; 044D2  5549
    adda.w  d3, a1                                  ; 044D4  d2c3
    bset.b  #$8, d7                                 ; 044D6  08c70008
loc_044DA:
    cmpi.w  #$e0, d1                                ; 044DA  0c4100e0
    bge.w   sub_0443C                               ; 044DE  6c00ff5c
    tst.w   d1                                      ; 044E2  4a41
    bpl.b   loc_04500                               ; 044E4  6a1a
    move.w  d1, d6                                  ; 044E6  3c01
    moveq   #$0, d1                                 ; 044E8  7200
    btst.b  #$6, d5                                 ; 044EA  08050006
    bne.b   loc_04500                               ; 044EE  6610
    neg.w   d6                                      ; 044F0  4446
    mulu.w  d3, d6                                  ; 044F2  ccc3
    btst.b  #$1, d4                                 ; 044F4  08040001
    beq.b   loc_044FE                               ; 044F8  6704
    suba.w  d6, a1                                  ; 044FA  92c6
    bra.b   loc_04500                               ; 044FC  6002
loc_044FE:
    adda.w  d6, a1                                  ; 044FE  d2c6
loc_04500:
    cmpi.w  #$e0, d0                                ; 04500  0c4000e0
    bmi.b   loc_04526                               ; 04504  6b20
    move.w  d0, d6                                  ; 04506  3c00
    move.w  #$e0, d0                                ; 04508  303c00e0
    sub.w   d0, d6                                  ; 0450C  9c40
    btst.b  #$6, d5                                 ; 0450E  08050006
    beq.b   loc_04526                               ; 04512  6712
    mulu.w  d3, d6                                  ; 04514  ccc3
    btst.b  #$1, d4                                 ; 04516  08040001
    beq.b   loc_04520                               ; 0451A  6704
    suba.w  d6, a1                                  ; 0451C  92c6
    bra.b   loc_0452E                               ; 0451E  600e
loc_04520:
    adda.w  d6, a1                                  ; 04520  d2c6
    bra.w   loc_0453C                               ; 04522  60000018
loc_04526:
    btst.b  #$1, d4                                 ; 04526  08040001
    beq.w   loc_0453C                               ; 0452A  67000010
loc_0452E:
    adda.w  (a0), a1                                ; 0452E  d2d0
    neg.w   d3                                      ; 04530  4443
    and.w   #$ff, d3                                ; 04532  c67c00ff
    bra.w   loc_0453C                               ; 04536  60000004
    dc.w    $7E00                                       ; 0453A
loc_0453C:
    bset.b  #$3, $0(a6)                             ; 0453C  08ee00030000  flags
    moveq   #$0, d6                                 ; 04542  7c00
    move.b  $8(a6), d6                              ; 04544  1c2e0008  numero_do_slot
    lsl.l   #$4, d6                                 ; 04548  e98e
    add.w   #$f800, d6                              ; 0454A  dc7cf800
    movea.w d6, a0                                  ; 0454E  3046
    move.b  d0, (a0)+                               ; 04550  10c0
    move.b  d1, (a0)+                               ; 04552  10c1
    move.w  d2, (a0)+                               ; 04554  30c2
    asr.b   #$1, d3                                 ; 04556  e203
    or.w    d7, d3                                  ; 04558  8647
    move.w  d3, (a0)+                               ; 0455A  30c3
    move.l  a1, d0                                  ; 0455C  2009
    lsr.l   #$1, d0                                 ; 0455E  e288
    move.w  d0, (a0)+                               ; 04560  30c0
    move.l  d0, d1                                  ; 04562  2200
    swap    d1                                      ; 04564  4841
    ori.b   #$f0, d1                                ; 04566  000100f0
    move.b  d1, (a0)+                               ; 0456A  10c1
    move.b  $9(a6), d0                              ; 0456C  102e0009  ordem_de_desenho
    lsl.w   #$6, d0                                 ; 04570  ed48
    or.b    $a(a6), d0                              ; 04572  802e000a
    move.b  d0, (a0)+                               ; 04576  10c0
    moveq   #$0, d0                                 ; 04578  7000
    move.b  $e(a6), d0                              ; 0457A  102e000e
    beq.b   loc_0458A                               ; 0457E  670a
    andi.w  #$1f, d0                                ; 04580  0240001f
    move.w  d0, d1                                  ; 04584  3200
    lsl.w   #$5, d1                                 ; 04586  eb49
    add.w   d1, d0                                  ; 04588  d041
loc_0458A:
    move.w  d0, (a0)                                ; 0458A  3080
    rts                                             ; 0458C  4e75
