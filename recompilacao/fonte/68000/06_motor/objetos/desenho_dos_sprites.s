* Golden Axe (Sega System 16B): Desenho: quadro, zoom, recorte e registro de sprite do hardware
* $040C4 a $0458D

* Le a tabela de quadros $61320.
quadro_para_sprite:
    moveq   #$0,d0                                      ; 040C4
    move.w  $6(a6),d0                                   ; 040C6 quadro
    add.l   d0,d0                                       ; 040CA
    movea.l d0,a0                                       ; 040CC
    adda.l  a0,a0                                       ; 040CE
    move.l  #$61320,d2                                  ; 040D0
    adda.l  d2,a0                                       ; 040D6
    adda.l  d0,a0                                       ; 040D8
    moveq   #$0,d1                                      ; 040DA
    move.w  (a0)+,d1                                    ; 040DC
    movea.l (a0),a1                                     ; 040DE
    add.l   d2,d1                                       ; 040E0
    movea.l d1,a0                                       ; 040E2
    rts                                                 ; 040E4

sub_040E6:
    lea.l   $e604.w,a0                                  ; 040E6
    movea.l a0,a1                                       ; 040EA
    move.w  $e602.w,d0                                  ; 040EC
    bmi.b   loc_04132                                   ; 040F0
loc_040F2:
    movea.l a0,a1                                       ; 040F2
    addq.w  #$6,a1                                      ; 040F4
    subq.w  #$1,d0                                      ; 040F6
    bcs.b   loc_04132                                   ; 040F8
    movea.l a0,a2                                       ; 040FA
    move.w  d0,d1                                       ; 040FC
    move.w  (a0),d2                                     ; 040FE
    move.b  $4(a0),d3                                   ; 04100
loc_04104:
    cmp.w   (a1),d2                                     ; 04104
    bcs.b   loc_04118                                   ; 04106
    bne.b   loc_04110                                   ; 04108
    cmp.b   $4(a1),d3                                   ; 0410A
    bcc.b   loc_04118                                   ; 0410E
loc_04110:
    movea.l a1,a2                                       ; 04110
    move.w  (a1),d2                                     ; 04112
    move.b  $4(a1),d3                                   ; 04114
loc_04118:
    addq.w  #$6,a1                                      ; 04118
    dbra    d1,loc_04104                                ; 0411A
    move.l  (a2),d2                                     ; 0411E
    move.w  $4(a2),d3                                   ; 04120
    move.l  (a0),(a2)                                   ; 04124
    move.w  $4(a0),$4(a2)                               ; 04126
    move.l  d2,(a0)+                                    ; 0412C
    move.w  d3,(a0)+                                    ; 0412E
    bra.b   loc_040F2                                   ; 04130
loc_04132:
    move.l  #$ffffffff,(a1)+                            ; 04132
    move.w  #$ffff,(a1)                                 ; 04138
    rts                                                 ; 0413C

sub_0413E:
    bsr.b   sub_04192                                   ; 0413E
    moveq   #$0,d1                                      ; 04140
    move.b  $d(a6),d1                                   ; 04142
    andi.b  #$3,d1                                      ; 04146
    lsl.w   #$6,d1                                      ; 0414A
    move.b  d0,(a0,d1.w)                                ; 0414C
    rts                                                 ; 04150

* Altura e largura depois do zoom.
dimensoes_do_quadro:
    bsr.b   sub_04198                                   ; 04152
    moveq   #$0,d1                                      ; 04154
    move.b  $d(a6),d1                                   ; 04156
    andi.b  #$3,d1                                      ; 0415A
    cmpi.b  #$1,d1                                      ; 0415E
    bne.b   loc_0418A                                   ; 04162
    movea.w $e600.w,a1                                  ; 04164
    move.w  $30(a6),d2                                  ; 04168 z_base
    lsl.w   #$1,d2                                      ; 0416C
    btst.b  #$7,$d(a6)                                  ; 0416E
    beq.b   loc_04178                                   ; 04174
    addq.w  #$1,d2                                      ; 04176
loc_04178:
    move.w  d2,(a1)+                                    ; 04178
    move.w  $34(a6),(a1)+                               ; 0417A y_base
    move.b  $8(a6),(a1)                                 ; 0417E numero_do_slot
    addq.w  #$6,$e600.w                                 ; 04182
    addq.w  #$1,$e602.w                                 ; 04186
loc_0418A:
    lsl.w   #$6,d1                                      ; 0418A
    move.b  d0,(a0,d1.w)                                ; 0418C
    rts                                                 ; 04190

sub_04192:
    lea.l   $eb00.w,a0                                  ; 04192
    bra.b   loc_0419C                                   ; 04196

sub_04198:
    lea.l   $ea00.w,a0                                  ; 04198
loc_0419C:
    moveq   #$0,d0                                      ; 0419C
    move.b  $8(a6),d0                                   ; 0419E numero_do_slot
    adda.w  d0,a0                                       ; 041A2
    moveq   #-$1,d1                                     ; 041A4
    move.b  d1,(a0)                                     ; 041A6
    move.b  d1,$40(a0)                                  ; 041A8
    move.b  d1,$80(a0)                                  ; 041AC
    move.b  d1,$c0(a0)                                  ; 041B0
    rts                                                 ; 041B4

sub_041B6:
    move.b  $e(a6),d0                                   ; 041B6
    lea.l   loc_60000.l,a2                              ; 041BA
    moveq   #$0,d1                                      ; 041C0
    moveq   #$0,d6                                      ; 041C2
    moveq   #$0,d7                                      ; 041C4
    move.b  (a0)+,d1                                    ; 041C6
    move.b  d1,d6                                       ; 041C8
    lsl.w   #$5,d1                                      ; 041CA
    adda.w  d1,a2                                       ; 041CC
    andi.w  #$1f,d0                                     ; 041CE
    beq.b   loc_041D8                                   ; 041D2
    move.b  (a2,d0.w),d6                                ; 041D4
loc_041D8:
    move.b  (a0)+,d7                                    ; 041D8
    move.w  d7,d3                                       ; 041DA
    add.w   d7,d7                                       ; 041DC
    subq.w  #$1,d7                                      ; 041DE
    moveq   #$40,d1                                     ; 041E0
    sub.w   d0,d1                                       ; 041E2
    mulu.w  d1,d7                                       ; 041E4
    add.w   d0,d0                                       ; 041E6
    add.w   d0,d0                                       ; 041E8
    andi.w  #$3f,d0                                     ; 041EA
    sub.w   d0,d7                                       ; 041EE
    addi.w  #$3f,d7                                     ; 041F0
    asr.w   #$6,d7                                      ; 041F4
    addq.w  #$1,d7                                      ; 041F6
    rts                                                 ; 041F8

* Ancora: centro em X e base em Y.
desenha_base_centro:
    bsr.w   dimensoes_do_quadro                         ; 041FA Altura e largura depois do zoom.
    bsr.w   quadro_para_sprite                          ; 041FE Le a tabela de quadros $61320.
    bsr.w   sub_041B6                                   ; 04202
    move.w  $14(a6),d0                                  ; 04206 z
    subi.w  #$1000,d0                                   ; 0420A
    move.w  d0,d1                                       ; 0420E
    asr.w   #$2,d1                                      ; 04210
    sub.w   d1,d0                                       ; 04212
    add.w   $18(a6),d0                                  ; 04214 y
    subi.w  #$1000,d0                                   ; 04218
    add.w   $ecfa.w,d0                                  ; 0421C
    sub.w   $ed28.w,d0                                  ; 04220
    move.w  d0,d1                                       ; 04224
    sub.w   d6,d1                                       ; 04226
    tst.w   d0                                          ; 04228
    bmi.w   oculta_sprite                               ; 0422A
    bra.w   loc_042FE                                   ; 0422E

* Ancora: centro em X e topo em Y.
desenha_topo_centro:
    bsr.w   dimensoes_do_quadro                         ; 04232 Altura e largura depois do zoom.
    bsr.w   quadro_para_sprite                          ; 04236 Le a tabela de quadros $61320.
    bsr.w   sub_041B6                                   ; 0423A
    move.w  $14(a6),d0                                  ; 0423E z
    subi.w  #$1000,d0                                   ; 04242
    move.w  d0,d1                                       ; 04246
    asr.w   #$2,d1                                      ; 04248
    sub.w   d1,d0                                       ; 0424A
    add.w   $18(a6),d0                                  ; 0424C y
    subi.w  #$1000,d0                                   ; 04250
    add.w   $ecfa.w,d0                                  ; 04254
    sub.w   $ed28.w,d0                                  ; 04258
    move.w  d0,d1                                       ; 0425C
    add.w   d6,d0                                       ; 0425E
    tst.w   d0                                          ; 04260
    bmi.w   oculta_sprite                               ; 04262
    bra.w   loc_042FE                                   ; 04266

* Ancora: lado do sprite em X e centro em Y.
desenha_lado:
    bsr.w   dimensoes_do_quadro                         ; 0426A Altura e largura depois do zoom.
    bsr.w   quadro_para_sprite                          ; 0426E Le a tabela de quadros $61320.
    bsr.w   sub_041B6                                   ; 04272
    move.w  $14(a6),d0                                  ; 04276 z
    subi.w  #$1000,d0                                   ; 0427A
    move.w  d0,d1                                       ; 0427E
    asr.w   #$2,d1                                      ; 04280
    sub.w   d1,d0                                       ; 04282
    add.w   $18(a6),d0                                  ; 04284 y
    subi.w  #$1000,d0                                   ; 04288
    add.w   $ecfa.w,d0                                  ; 0428C
    sub.w   $ed28.w,d0                                  ; 04290
    move.w  d0,d1                                       ; 04294
    asr.w   #$1,d6                                      ; 04296
    subx.w  d6,d1                                       ; 04298
    add.w   d6,d0                                       ; 0429A
    tst.w   d0                                          ; 0429C
    bmi.w   oculta_sprite                               ; 0429E
    move.w  $10(a6),d2                                  ; 042A2 x
    subi.w  #$1000,d2                                   ; 042A6
    add.w   $ecf8.w,d2                                  ; 042AA
    add.w   $ed20.w,d2                                  ; 042AE
    addi.w  #$c0,d2                                     ; 042B2
    move.w  d2,d4                                       ; 042B6
    btst.b  #$7,$c(a6)                                  ; 042B8 direcao(b7)/costas(b4)
    bne.b   loc_042C2                                   ; 042BE
    sub.w   d7,d2                                       ; 042C0
loc_042C2:
    bra.w   loc_04318                                   ; 042C2

* Ancora: centro em X e em Y.
desenha_centro:
    bsr.w   dimensoes_do_quadro                         ; 042C6 Altura e largura depois do zoom.
    bsr.w   quadro_para_sprite                          ; 042CA Le a tabela de quadros $61320.
    bsr.w   sub_041B6                                   ; 042CE
    move.w  $14(a6),d0                                  ; 042D2 z
    subi.w  #$1000,d0                                   ; 042D6
    move.w  d0,d1                                       ; 042DA
    asr.w   #$2,d1                                      ; 042DC
    sub.w   d1,d0                                       ; 042DE
    add.w   $18(a6),d0                                  ; 042E0 y
    subi.w  #$1000,d0                                   ; 042E4
    add.w   $ecfa.w,d0                                  ; 042E8
    sub.w   $ed28.w,d0                                  ; 042EC
    move.w  d0,d1                                       ; 042F0
    asr.w   #$1,d6                                      ; 042F2
    subx.w  d6,d1                                       ; 042F4
    add.w   d6,d0                                       ; 042F6
    tst.w   d0                                          ; 042F8
    bmi.w   oculta_sprite                               ; 042FA
loc_042FE:
    move.w  $10(a6),d2                                  ; 042FE x
    subi.w  #$1000,d2                                   ; 04302
    add.w   $ecf8.w,d2                                  ; 04306
    add.w   $ed20.w,d2                                  ; 0430A
    addi.w  #$c0,d2                                     ; 0430E
    move.w  d2,d4                                       ; 04312
    asr.w   #$1,d7                                      ; 04314
    subx.w  d7,d2                                       ; 04316
loc_04318:
    cmpi.w  #$200,d2                                    ; 04318
    bcc.w   oculta_sprite                               ; 0431C
    add.w   d7,d4                                       ; 04320
    cmpi.w  #$b9,d4                                     ; 04322
    bcs.w   oculta_sprite                               ; 04326
    move.b  $0.w(a6),d4                                 ; 0432A flags
    move.b  $ec18.w,d5                                  ; 0432E controle_de_video
    btst.b  #$6,d5                                      ; 04332
    beq.b   loc_0433C                                   ; 04336
    eori.b  #$2,d4                                      ; 04338
loc_0433C:
    moveq   #$0,d7                                      ; 0433C
    btst.b  #$0,d4                                      ; 0433E
    beq.b   loc_0434C                                   ; 04342
    subq.w  #$2,a1                                      ; 04344
    adda.w  d3,a1                                       ; 04346
    bset.b  #$8,d7                                      ; 04348
loc_0434C:
    cmpi.w  #$e0,d1                                     ; 0434C
    bge.w   oculta_sprite                               ; 04350
    tst.w   d1                                          ; 04354
    bpl.b   loc_04372                                   ; 04356
    move.w  d1,d6                                       ; 04358
    moveq   #$0,d1                                      ; 0435A
    btst.b  #$6,d5                                      ; 0435C
    bne.b   loc_04372                                   ; 04360
    neg.w   d6                                          ; 04362
    mulu.w  d3,d6                                       ; 04364
    btst.b  #$1,d4                                      ; 04366
    beq.b   loc_04370                                   ; 0436A
    suba.w  d6,a1                                       ; 0436C
    bra.b   loc_04372                                   ; 0436E
loc_04370:
    adda.w  d6,a1                                       ; 04370
loc_04372:
    cmpi.w  #$e0,d0                                     ; 04372
    bmi.b   loc_04398                                   ; 04376
    move.w  d0,d6                                       ; 04378
    move.w  #$e0,d0                                     ; 0437A
    sub.w   d0,d6                                       ; 0437E
    btst.b  #$6,d5                                      ; 04380
    beq.b   loc_04398                                   ; 04384
    mulu.w  d3,d6                                       ; 04386
    btst.b  #$1,d4                                      ; 04388
    beq.b   loc_04392                                   ; 0438C
    suba.w  d6,a1                                       ; 0438E
    bra.b   loc_043A0                                   ; 04390
loc_04392:
    adda.w  d6,a1                                       ; 04392
    bra.w   loc_043AA                                   ; 04394
loc_04398:
    btst.b  #$1,d4                                      ; 04398
    beq.w   loc_043AA                                   ; 0439C
loc_043A0:
    adda.w  (a0),a1                                     ; 043A0
    neg.w   d3                                          ; 043A2
    bra.w   loc_043AA                                   ; 043A4
    dc.w    $7E00                                       ; 043A8
loc_043AA:
    bset.b  #$3,$0.w(a6)                                ; 043AA flags
    moveq   #$0,d6                                      ; 043B0
    move.b  $8(a6),d6                                   ; 043B2 numero_do_slot
    lsl.l   #$4,d6                                      ; 043B6
    dc.w    $DC7C,$F400                                 ; 043B8 add.w #$f400, d6
    movea.w d6,a0                                       ; 043BC
    move.b  d0,(a0)+                                    ; 043BE
    move.b  d1,(a0)+                                    ; 043C0
    move.w  d2,(a0)+                                    ; 043C2
    asr.w   #$1,d3                                      ; 043C4
    dc.w    $C67C,$00FF                                 ; 043C6 and.w #$ff, d3
    or.w    d7,d3                                       ; 043CA
    move.w  d3,(a0)+                                    ; 043CC
    move.l  a1,d0                                       ; 043CE
    lsr.l   #$1,d0                                      ; 043D0
    move.w  d0,(a0)+                                    ; 043D2
    move.l  d0,d1                                       ; 043D4
    swap    d1                                          ; 043D6
    ori.b   #$f0,d1                                     ; 043D8
    move.b  d1,(a0)+                                    ; 043DC
    move.b  $9(a6),d0                                   ; 043DE ordem_de_desenho
    lsl.w   #$6,d0                                      ; 043E2
    or.b    $a(a6),d0                                   ; 043E4
    move.b  d0,(a0)+                                    ; 043E8
    moveq   #$0,d0                                      ; 043EA
    move.b  $e(a6),d0                                   ; 043EC
    beq.b   loc_043FC                                   ; 043F0
    andi.w  #$1f,d0                                     ; 043F2
    move.w  d0,d1                                       ; 043F6
    lsl.w   #$5,d1                                      ; 043F8
    add.w   d1,d0                                       ; 043FA
loc_043FC:
    move.w  d0,(a0)                                     ; 043FC
    rts                                                 ; 043FE

* Marca o registro de sprite como escondido.
oculta_sprite:
    bclr.b  #$3,$0.w(a6)                                ; 04400 flags
    moveq   #$0,d6                                      ; 04406
    move.b  $8(a6),d6                                   ; 04408 numero_do_slot
    lsl.w   #$4,d6                                      ; 0440C
    dc.w    $DC7C,$F400                                 ; 0440E add.w #$f400, d6
    movea.w d6,a0                                       ; 04412
    clr.l   $0.w(a0)                                    ; 04414
    cmpi.b  #$1,$d(a6)                                  ; 04418
    bne.b   loc_04438                                   ; 0441E
    lea.l   $ea00.w,a0                                  ; 04420
    moveq   #$0,d0                                      ; 04424
    move.b  $8(a6),d0                                   ; 04426 numero_do_slot
    tst.b   $40(a0,d0.w)                                ; 0442A
    bmi.b   loc_04438                                   ; 0442E
    subq.w  #$6,$e600.w                                 ; 04430
    subq.w  #$1,$e602.w                                 ; 04434
loc_04438:
    bra.w   sub_04198                                   ; 04438

sub_0443C:
    bclr.b  #$3,$0.w(a6)                                ; 0443C flags
    moveq   #$0,d6                                      ; 04442
    move.b  $8(a6),d6                                   ; 04444 numero_do_slot
    lsl.w   #$4,d6                                      ; 04448
    dc.w    $DC7C,$F800                                 ; 0444A add.w #$f800, d6
    movea.w d6,a0                                       ; 0444E
    clr.l   $0.w(a0)                                    ; 04450
    bra.w   sub_04192                                   ; 04454

* Variante com prioridade de fundo.
desenha_no_fundo:
    bsr.w   sub_0413E                                   ; 04458
    bsr.w   quadro_para_sprite                          ; 0445C Le a tabela de quadros $61320.
    bsr.w   sub_041B6                                   ; 04460
    move.w  $14(a6),d0                                  ; 04464 z
    subi.w  #$1000,d0                                   ; 04468
    move.w  d0,d1                                       ; 0446C
    asr.w   #$2,d1                                      ; 0446E
    sub.w   d1,d0                                       ; 04470
    add.w   $18(a6),d0                                  ; 04472 y
    subi.w  #$1000,d0                                   ; 04476
    add.w   $ecfa.w,d0                                  ; 0447A
    sub.w   $ed28.w,d0                                  ; 0447E
    move.w  d0,d1                                       ; 04482
    sub.w   d6,d1                                       ; 04484
    tst.w   d0                                          ; 04486
    bmi.w   sub_0443C                                   ; 04488
    move.w  $10(a6),d2                                  ; 0448C x
    subi.w  #$1000,d2                                   ; 04490
    add.w   $ecf8.w,d2                                  ; 04494
    add.w   $ed20.w,d2                                  ; 04498
    addi.w  #$c0,d2                                     ; 0449C
    move.w  d2,d4                                       ; 044A0
    asr.w   #$1,d7                                      ; 044A2
    subx.w  d7,d2                                       ; 044A4
    cmpi.w  #$200,d2                                    ; 044A6
    bcc.w   sub_0443C                                   ; 044AA
    add.w   d7,d4                                       ; 044AE
    cmpi.w  #$b9,d4                                     ; 044B0
    bcs.w   sub_0443C                                   ; 044B4
    move.b  $0.w(a6),d4                                 ; 044B8 flags
    move.b  $ec18.w,d5                                  ; 044BC controle_de_video
    btst.b  #$6,d5                                      ; 044C0
    beq.b   loc_044CA                                   ; 044C4
    eori.b  #$2,d4                                      ; 044C6
loc_044CA:
    moveq   #$0,d7                                      ; 044CA
    btst.b  #$0,d4                                      ; 044CC
    beq.b   loc_044DA                                   ; 044D0
    subq.w  #$2,a1                                      ; 044D2
    adda.w  d3,a1                                       ; 044D4
    bset.b  #$8,d7                                      ; 044D6
loc_044DA:
    cmpi.w  #$e0,d1                                     ; 044DA
    bge.w   sub_0443C                                   ; 044DE
    tst.w   d1                                          ; 044E2
    bpl.b   loc_04500                                   ; 044E4
    move.w  d1,d6                                       ; 044E6
    moveq   #$0,d1                                      ; 044E8
    btst.b  #$6,d5                                      ; 044EA
    bne.b   loc_04500                                   ; 044EE
    neg.w   d6                                          ; 044F0
    mulu.w  d3,d6                                       ; 044F2
    btst.b  #$1,d4                                      ; 044F4
    beq.b   loc_044FE                                   ; 044F8
    suba.w  d6,a1                                       ; 044FA
    bra.b   loc_04500                                   ; 044FC
loc_044FE:
    adda.w  d6,a1                                       ; 044FE
loc_04500:
    cmpi.w  #$e0,d0                                     ; 04500
    bmi.b   loc_04526                                   ; 04504
    move.w  d0,d6                                       ; 04506
    move.w  #$e0,d0                                     ; 04508
    sub.w   d0,d6                                       ; 0450C
    btst.b  #$6,d5                                      ; 0450E
    beq.b   loc_04526                                   ; 04512
    mulu.w  d3,d6                                       ; 04514
    btst.b  #$1,d4                                      ; 04516
    beq.b   loc_04520                                   ; 0451A
    suba.w  d6,a1                                       ; 0451C
    bra.b   loc_0452E                                   ; 0451E
loc_04520:
    adda.w  d6,a1                                       ; 04520
    bra.w   loc_0453C                                   ; 04522
loc_04526:
    btst.b  #$1,d4                                      ; 04526
    beq.w   loc_0453C                                   ; 0452A
loc_0452E:
    adda.w  (a0),a1                                     ; 0452E
    neg.w   d3                                          ; 04530
    dc.w    $C67C,$00FF                                 ; 04532 and.w #$ff, d3
    bra.w   loc_0453C                                   ; 04536
    dc.w    $7E00                                       ; 0453A
loc_0453C:
    bset.b  #$3,$0.w(a6)                                ; 0453C flags
    moveq   #$0,d6                                      ; 04542
    move.b  $8(a6),d6                                   ; 04544 numero_do_slot
    lsl.l   #$4,d6                                      ; 04548
    dc.w    $DC7C,$F800                                 ; 0454A add.w #$f800, d6
    movea.w d6,a0                                       ; 0454E
    move.b  d0,(a0)+                                    ; 04550
    move.b  d1,(a0)+                                    ; 04552
    move.w  d2,(a0)+                                    ; 04554
    asr.b   #$1,d3                                      ; 04556
    or.w    d7,d3                                       ; 04558
    move.w  d3,(a0)+                                    ; 0455A
    move.l  a1,d0                                       ; 0455C
    lsr.l   #$1,d0                                      ; 0455E
    move.w  d0,(a0)+                                    ; 04560
    move.l  d0,d1                                       ; 04562
    swap    d1                                          ; 04564
    ori.b   #$f0,d1                                     ; 04566
    move.b  d1,(a0)+                                    ; 0456A
    move.b  $9(a6),d0                                   ; 0456C ordem_de_desenho
    lsl.w   #$6,d0                                      ; 04570
    or.b    $a(a6),d0                                   ; 04572
    move.b  d0,(a0)+                                    ; 04576
    moveq   #$0,d0                                      ; 04578
    move.b  $e(a6),d0                                   ; 0457A
    beq.b   loc_0458A                                   ; 0457E
    andi.w  #$1f,d0                                     ; 04580
    move.w  d0,d1                                       ; 04584
    lsl.w   #$5,d1                                      ; 04586
    add.w   d1,d0                                       ; 04588
loc_0458A:
    move.w  d0,(a0)                                     ; 0458A
    rts                                                 ; 0458C
